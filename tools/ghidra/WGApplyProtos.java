// Apply function prototypes from a JSON spec (default docs/asm_protos.json; pass another path,
// e.g. docs/param_types.json, as the first argument). Keys are "seg:0xoff" (CODE n at n<<16).
//
// Two entry kinds:
//  - full storage (asm routines): {"name", "params": [[name, type, storage], ...],
//      "ret": null | [type, storage], "purge": N, "noreturn": bool, "comment": "..."}
//    storage = "stack:OFF:SIZE" (OFF from SP at entry, return address at 0) or "reg:D0", "reg:D0w", "reg:A1" ...
//  - retype only (Pascal routines): {"name", "params": [[name, type], ...], "ret": type | null}
//    keeps each parameter's existing custom storage; a type whose size differs is refused.
// Types: C basics (char uchar schar short ushort long ulong bool void), program types by name
// (Handle, Ptr, Rect, GameObject, ...), and pointers "T*".
//@category WinterGames
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.data.*;
import ghidra.program.model.lang.Register;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.SourceType;
import com.google.gson.*;
import java.io.*;
import java.util.*;

public class WGApplyProtos extends GhidraScript {

  /** Project folder: the program was imported from <project>/extracted/ghidra/WinterGames.elf.
   *  (run_ghidra_script runs a copy in ~/ghidra_scripts, so script-relative paths do not work.) */
  File projectDir() {
    File elf = new File(currentProgram.getExecutablePath());
    return elf.getParentFile().getParentFile().getParentFile();
  }

  Map<String, DataType> byName = new HashMap<>();
  Set<String> missingTypes = new TreeSet<>();

  DataType basic(String t) {
    DataTypeManager dtm = currentProgram.getDataTypeManager();
    switch (t) {
      case "char": return CharDataType.dataType;
      case "uchar": return UnsignedCharDataType.dataType;
      case "schar": return SignedCharDataType.dataType;
      case "short": return SignedWordDataType.dataType;
      case "ushort": return WordDataType.dataType;
      case "long": return SignedDWordDataType.dataType;
      case "ulong": return DWordDataType.dataType;
      case "bool": return BooleanDataType.dataType;
      case "void": return VoidDataType.dataType;
    }
    if (byName.isEmpty()) {
      Iterator<DataType> it = dtm.getAllDataTypes();
      while (it.hasNext()) {
        DataType d = it.next();
        if (d instanceof Pointer || d instanceof Array) continue;
        // prefer the user's/our categories over the generic ones on duplicates
        byName.putIfAbsent(d.getName(), d);
      }
    }
    DataType d = byName.get(t);
    if (d != null) return d;
    switch (t) {   // fallbacks when the program has no such type
      case "Ptr": return new PointerDataType(VoidDataType.dataType, 4, dtm);
      case "Handle": return new PointerDataType(new PointerDataType(VoidDataType.dataType, 4, dtm), 4, dtm);
      case "Fixed": case "ResType": return SignedDWordDataType.dataType;
      case "Str255": {   // Pascal string: length byte + 255 chars
        DataType s = new TypedefDataType(new CategoryPath("/Macintosh/Toolbox"), "Str255",
            new ArrayDataType(UnsignedCharDataType.dataType, 256, 1), dtm);
        s = dtm.addDataType(s, DataTypeConflictHandler.KEEP_HANDLER);
        byName.put("Str255", s);
        return s;
      }
    }
    missingTypes.add(t);
    return null;
  }

  DataType type(String t) {
    t = t.trim();
    if (t.endsWith("*")) {
      DataType base = type(t.substring(0, t.length() - 1));
      return base == null ? null : new PointerDataType(base, 4, currentProgram.getDataTypeManager());
    }
    return basic(t);
  }

  VariableStorage storage(String s, int size) throws Exception {
    String[] p = s.split(":");
    if (p[0].equals("stack")) return new VariableStorage(currentProgram, Integer.decode(p[1]), Integer.decode(p[2]));
    if (p[0].equals("reg")) {
      Register r = currentProgram.getRegister(p[1]);
      if (r == null) throw new IllegalArgumentException("no register " + p[1]);
      return new VariableStorage(currentProgram, r);
    }
    throw new IllegalArgumentException("bad storage " + s);
  }

  /** a stored type must fill its storage exactly; widen/narrow plain integers to fit */
  DataType fit(DataType dt, int size) {
    if (dt.getLength() == size) return dt;
    if (dt instanceof AbstractIntegerDataType || dt instanceof BooleanDataType || dt instanceof CharDataType)
      return AbstractIntegerDataType.getSignedDataType(size, currentProgram.getDataTypeManager());
    return null;
  }

  public void run() throws Exception {
    File in = new File(projectDir(), "docs/asm_protos.json");
    if (getScriptArgs().length > 0) {
      in = new File(getScriptArgs()[0]);
      if (!in.isAbsolute()) in = new File(projectDir(), getScriptArgs()[0]);
    }
    JsonObject root = JsonParser.parseReader(new FileReader(in)).getAsJsonObject();
    int kept = 0;
    // Code that only unreachable paths reach (after a noreturn call) is cleared by Ghidra when
    // noreturn is set; "_keepCode" puts it back: {"seg:0xoff": [functionName or "", comment]}
    if (root.has("_keepCode")) {
      for (Map.Entry<String, JsonElement> e : root.getAsJsonObject("_keepCode").entrySet()) {
        String[] k = e.getKey().split(":");
        Address a = toAddr((Long.parseLong(k[0]) << 16) + Long.decode(k[1]));
        JsonArray v = e.getValue().getAsJsonArray();
        Listing l = currentProgram.getListing();
        if (l.getInstructionAt(a) == null) {
          // drop data a string pass may have put on the freed bytes, up to the next instruction
          Address end = a;
          while (l.getInstructionContaining(end.add(1)) == null && end.subtract(a) < 0x40) end = end.add(1);
          l.clearCodeUnits(a, end, false);
          new ghidra.app.cmd.disassemble.DisassembleCommand(a, null, true).applyTo(currentProgram, monitor);
        }
        String name = v.get(0).getAsString();
        if (!name.isEmpty()) {
          Function f = getFunctionAt(a);
          if (f == null) f = createFunction(a, name);
          else f.setName(name, SourceType.USER_DEFINED);
        }
        setPlateComment(a, v.get(1).getAsString());
        kept++;
      }
    }
    int full = 0, retyped = 0, failed = 0, paramsSkipped = 0;
    for (Map.Entry<String, JsonElement> e : root.entrySet()) {
      if (e.getKey().startsWith("_")) continue;
      String[] k = e.getKey().split(":");
      long addr = (Long.parseLong(k[0]) << 16) + Long.decode(k[1]);
      Function f = getFunctionAt(toAddr(addr));
      JsonObject o = e.getValue().getAsJsonObject();
      if (f == null) { println("no function at " + e.getKey() + " (" + o.get("name").getAsString() + ")"); failed++; continue; }
      JsonArray ps = o.getAsJsonArray("params");
      boolean isFull = ps.size() == 0 ? o.has("purge") : ps.get(0).getAsJsonArray().size() == 3;
      try {
        String want = o.get("name").getAsString();
        if (!want.equals(f.getName())) {
          println("rename " + f.getName() + " -> " + want);
          f.setName(want, SourceType.USER_DEFINED);
          for (Function t : currentProgram.getFunctionManager().getFunctions(true))   // jump-table thunk names follow
            if (t.isThunk() && t.getThunkedFunction(false) == f && t.getName().startsWith("jt_"))
              t.setName("jt_" + want, SourceType.USER_DEFINED);
        }
        if (isFull) {
          List<ParameterImpl> params = new ArrayList<>();
          for (JsonElement pe : ps) {
            JsonArray a = pe.getAsJsonArray();
            VariableStorage vs = storage(a.get(2).getAsString(), 0);
            DataType dt = type(a.get(1).getAsString());
            if (dt == null || (dt = fit(dt, vs.size())) == null) throw new IllegalArgumentException("type " + a.get(1) + " does not fit " + vs);
            params.add(new ParameterImpl(a.get(0).getAsString(), dt, vs, currentProgram));
          }
          DataType rdt = VoidDataType.dataType;
          VariableStorage rvs = VariableStorage.VOID_STORAGE;
          if (o.has("ret") && !o.get("ret").isJsonNull()) {
            JsonArray r = o.getAsJsonArray("ret");
            rvs = storage(r.get(1).getAsString(), 0);
            rdt = type(r.get(0).getAsString());
            if (rdt == null || (rdt = fit(rdt, rvs.size())) == null) throw new IllegalArgumentException("ret type " + r.get(0) + " does not fit " + rvs);
          }
          f.updateFunction(null, new ReturnParameterImpl(rdt, rvs, true, currentProgram), params,
              Function.FunctionUpdateType.CUSTOM_STORAGE, true, SourceType.USER_DEFINED);
          f.setStackPurgeSize(o.get("purge").getAsInt());
          f.setCallingConvention("__stdcall");   // label only (storage is custom); avoids "Unknown calling convention"
          if (o.has("noreturn")) f.setNoReturn(o.get("noreturn").getAsBoolean());
          f.setInline(o.has("inline") && o.get("inline").getAsBoolean());   // inline: callers see its register side effects
          if (o.has("comment")) {
            String c = "asm: " + o.get("comment").getAsString();
            String old = f.getComment();
            if (old != null) old = old.replaceAll("(?m)^asm: .*\\n?", "").trim();
            f.setComment(old == null || old.isEmpty() ? c : old + "\n" + c);
          }
          full++;
        } else {
          Parameter[] cur = f.getParameters();
          if (cur.length != ps.size()) throw new IllegalArgumentException("has " + cur.length + " params, spec " + ps.size());
          List<ParameterImpl> params = new ArrayList<>();
          for (int i = 0; i < cur.length; i++) {
            JsonArray a = ps.get(i).getAsJsonArray();
            VariableStorage vs = cur[i].getVariableStorage();
            DataType dt = type(a.get(1).getAsString());
            String name = a.get(0).getAsString();
            if (dt == null || dt.getLength() != vs.size()) {
              println("  " + f.getName() + "." + name + ": " + a.get(1) + " does not fit " + vs + ", keeping " + cur[i].getDataType().getName());
              dt = cur[i].getDataType();
              paramsSkipped++;
            }
            params.add(new ParameterImpl(name, dt, vs, currentProgram));
          }
          Parameter r = f.getReturn();
          DataType rdt = r.getDataType();
          if (o.has("ret") && !o.get("ret").isJsonNull()) {
            DataType t = type(o.get("ret").getAsString());
            if (t != null && t.getLength() == r.getVariableStorage().size()) rdt = t;
            else println("  " + f.getName() + " ret: " + o.get("ret") + " does not fit " + r.getVariableStorage());
          }
          f.updateFunction(null, new ReturnParameterImpl(rdt, r.getVariableStorage(), true, currentProgram), params,
              Function.FunctionUpdateType.CUSTOM_STORAGE, true, SourceType.USER_DEFINED);
          retyped++;
        }
      } catch (Exception ex) {
        println("FAILED " + e.getKey() + " " + f.getName() + ": " + ex.getMessage());
        failed++;
      }
    }
    // "_flow": {"seg:0xoff": [FlowOverride name, comment]} for jumps that are really returns or tail calls
    int flows = 0;
    if (root.has("_flow")) {
      for (Map.Entry<String, JsonElement> e : root.getAsJsonObject("_flow").entrySet()) {
        String[] k = e.getKey().split(":");
        Instruction ins = getInstructionAt(toAddr((Long.parseLong(k[0]) << 16) + Long.decode(k[1])));
        JsonArray v = e.getValue().getAsJsonArray();
        if (ins == null) { println("no instruction at " + e.getKey()); continue; }
        ins.setFlowOverride(FlowOverride.valueOf(v.get(0).getAsString()));
        setEOLComment(ins.getAddress(), v.get(1).getAsString());
        flows++;
      }
    }
    // "_callOverrides": {"seg:0xoff": {"name", "ret", "params": [[name, type]...]}}: call-site signature
    // overrides (__stdcall, stack args in push order reversed, as the decompiler's "Override Signature")
    int calls = 0;
    if (root.has("_callOverrides")) {
      for (Map.Entry<String, JsonElement> e : root.getAsJsonObject("_callOverrides").entrySet()) {
        String[] k = e.getKey().split(":");
        Address call = toAddr((Long.parseLong(k[0]) << 16) + Long.decode(k[1]));
        Function cf = getFunctionContaining(call);
        if (cf == null) { println("no function containing " + e.getKey()); continue; }
        JsonObject o = e.getValue().getAsJsonObject();
        FunctionDefinitionDataType sig = new FunctionDefinitionDataType(o.get("name").getAsString());
        sig.setReturnType(o.get("ret").isJsonNull() ? VoidDataType.dataType : type(o.get("ret").getAsString()));
        List<ParameterDefinition> pd = new ArrayList<>();
        for (JsonElement pe : o.getAsJsonArray("params")) {
          JsonArray pa = pe.getAsJsonArray();
          pd.add(new ParameterDefinitionImpl(pa.get(0).getAsString(), type(pa.get(1).getAsString()), null));
        }
        sig.setArguments(pd.toArray(new ParameterDefinition[0]));
        sig.setCallingConvention("__stdcall");
        // writeOverride names its symbol prt_<addr>_<signature hash>: drop older ones for this call first
        String pre = "prt_" + Long.toHexString(call.getOffset()) + "_";
        for (ghidra.program.model.symbol.Symbol ns : currentProgram.getSymbolTable().getChildren(cf.getSymbol()))
          if (ns.getName().equals("override"))
            for (ghidra.program.model.symbol.Symbol c : currentProgram.getSymbolTable().getChildren(ns))
              if (c.getName().startsWith(pre)) c.delete();
        ghidra.program.model.pcode.HighFunctionDBUtil.writeOverride(cf, call, sig);
        calls++;
      }
    }
    // "_callRefs": {"seg:0xoff": "0xtarget"}: CALL_OVERRIDE_UNCONDITIONAL reference, so the decompiler
    // treats an indirect JSR d(A5) as a direct call to the target (works around a dropped stack-slot result)
    int callRefs = 0;
    if (root.has("_callRefs")) {
      ghidra.program.model.symbol.ReferenceManager rm = currentProgram.getReferenceManager();
      for (Map.Entry<String, JsonElement> e : root.getAsJsonObject("_callRefs").entrySet()) {
        if (e.getKey().startsWith("_")) continue;
        String[] k = e.getKey().split(":");
        Instruction ins = getInstructionAt(toAddr((Long.parseLong(k[0]) << 16) + Long.decode(k[1])));
        if (ins == null) { println("no instruction at " + e.getKey()); continue; }
        for (ghidra.program.model.symbol.Reference r : ins.getReferencesFrom()) rm.delete(r);
        rm.setPrimary(rm.addMemoryReference(ins.getAddress(), toAddr(Long.decode(e.getValue().getAsString())),
            ghidra.program.model.symbol.RefType.CALL_OVERRIDE_UNCONDITIONAL, SourceType.USER_DEFINED, 0), true);
        callRefs++;
      }
    }
    // "_comments": {"seg:0xoff": "pre-comment"} for decompiler limitations documented at the spot
    int notes = 0;
    if (root.has("_comments")) {
      for (Map.Entry<String, JsonElement> e : root.getAsJsonObject("_comments").entrySet()) {
        String[] k = e.getKey().split(":");
        setPreComment(toAddr((Long.parseLong(k[0]) << 16) + Long.decode(k[1])), e.getValue().getAsString());
        notes++;
      }
    }
    println("WG_APPLY_PROTOS callRefs=" + callRefs + " notes=" + notes + " calls=" + calls + " flows=" + flows + " kept=" + kept + " file=" + in.getName() + " full=" + full + " retyped=" + retyped + " failed=" + failed
        + " paramsKept=" + paramsSkipped + (missingTypes.isEmpty() ? "" : " missingTypes=" + missingTypes));
  }
}
