// Rename and retype decompiler local variables from docs/locals.json (or the file given as the
// first argument): {"seg:0xoff": {"name": "<function>", "locals": {"<current decompiler name>":
// ["newName", "type" or null]}}}. All keys of a function are resolved from one decompile, then committed with HighFunctionDBUtil. Types as in WGApplyProtos (basics, program types,
// "T*", arrays "T[n]"). A name that is not found (already renamed, or the decompiler output
// changed) is reported and skipped.
//@category WinterGames
import ghidra.app.decompiler.*;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.data.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.pcode.*;
import ghidra.program.model.symbol.SourceType;
import com.google.gson.*;
import java.io.*;
import java.util.*;

public class WGApplyLocals extends GhidraScript {

  /** Project folder: the program was imported from <project>/extracted/ghidra/WinterGames.elf.
   *  (run_ghidra_script runs a copy in ~/ghidra_scripts, so script-relative paths do not work.) */
  File projectDir() {
    File elf = new File(currentProgram.getExecutablePath());
    return elf.getParentFile().getParentFile().getParentFile();
  }

  Map<String, DataType> byName = new HashMap<>();

  DataType type(String t) {
    t = t.trim();
    if (t.endsWith("*")) {
      DataType b = type(t.substring(0, t.length() - 1));
      return b == null ? null : new PointerDataType(b, 4, currentProgram.getDataTypeManager());
    }
    if (t.endsWith("]")) {
      int i = t.lastIndexOf('[');
      DataType b = type(t.substring(0, i));
      int n = Integer.decode(t.substring(i + 1, t.length() - 1));
      return b == null ? null : new ArrayDataType(b, n, b.getLength());
    }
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
      Iterator<DataType> it = currentProgram.getDataTypeManager().getAllDataTypes();
      while (it.hasNext()) {
        DataType d = it.next();
        if (!(d instanceof Pointer) && !(d instanceof Array)) byName.putIfAbsent(d.getName(), d);
      }
    }
    return byName.get(t);
  }

  /** Identity of a decompiler variable that survives renumbering: storage + first-use address. */
  String id(HighSymbol sym) {
    HighVariable hv = sym.getHighVariable();
    String pc = "";
    if (hv != null && hv.getRepresentative() != null && hv.getRepresentative().getPCAddress() != null)
      pc = hv.getRepresentative().getPCAddress().toString();
    return sym.getStorage() + "@" + pc + "/" + sym.getSize();
  }

  public void run() throws Exception {
    File in = new File(projectDir(), "docs/locals.json");
    if (getScriptArgs().length > 0) {
      in = new File(getScriptArgs()[0]);
      if (!in.isAbsolute()) in = new File(projectDir(), getScriptArgs()[0]);
    }
    JsonObject root = JsonParser.parseReader(new FileReader(in)).getAsJsonObject();
    DecompInterface d = new DecompInterface();
    d.openProgram(currentProgram);
    int done = 0, missing = 0, failed = 0;
    for (Map.Entry<String, JsonElement> e : root.entrySet()) {
      if (e.getKey().startsWith("_")) continue;
      String[] k = e.getKey().split(":");
      Function f = getFunctionAt(toAddr((Long.parseLong(k[0]) << 16) + Long.decode(k[1])));
      if (f == null) { println("no function at " + e.getKey()); failed++; continue; }
      JsonObject fo = e.getValue().getAsJsonObject();
      if (fo.has("stackVars")) {
        // Explicit typed stack variables [offset, type, name]: anything overlapping is removed first.
        // Stack storage never adds references to trap instructions, so this is safe for trap glue.
        for (JsonElement se : fo.getAsJsonArray("stackVars")) {
          JsonArray sv = se.getAsJsonArray();
          int off = Integer.decode(sv.get(0).getAsString());
          DataType dt = type(sv.get(1).getAsString());
          String nm = sv.get(2).getAsString();
          if (dt == null) { println("  " + f.getName() + ": unknown type " + sv.get(1)); failed++; continue; }
          for (Variable v : f.getLocalVariables()) {
            if (!v.isStackVariable()) continue;
            int vo = v.getStackOffset();
            if (vo < off + dt.getLength() && off < vo + v.getLength()) f.removeVariable(v);
          }
          try {
            f.addLocalVariable(new LocalVariableImpl(nm, dt, off, currentProgram, SourceType.USER_DEFINED), SourceType.USER_DEFINED);
            done++;
          } catch (Exception ex) { println("  " + f.getName() + "." + nm + ": " + ex.getMessage()); failed++; }
        }
        if (!fo.has("locals") && !fo.has("retype")) continue;
      }
      if (fo.has("retype")) {
        // {"name": "Type"}: retype an already named local (enum types from docs/enums.json)
        HighFunction hr = d.decompileFunction(f, 60, monitor).getHighFunction();
        for (Map.Entry<String, JsonElement> rt : fo.getAsJsonObject("retype").entrySet()) {
          DataType dt = type(rt.getValue().getAsString());
          HighSymbol hit = null;
          if (hr != null) {
            Iterator<HighSymbol> it = hr.getLocalSymbolMap().getSymbols();
            while (it.hasNext()) { HighSymbol sy = it.next(); if (sy.getName().equals(rt.getKey())) hit = sy; }
          }
          if (dt == null || hit == null) { println("  " + f.getName() + ": retype " + rt.getKey() + (dt == null ? " unknown type" : " not found")); missing++; continue; }
          if (hit.getSize() != dt.getLength()) { println("  " + f.getName() + ": retype " + rt.getKey() + " size " + hit.getSize() + " != " + dt.getLength()); missing++; continue; }
          try { HighFunctionDBUtil.updateDBVariable(hit, null, dt, SourceType.USER_DEFINED); done++; }
          catch (Exception ex) { println("  " + f.getName() + ": retype " + rt.getKey() + ": " + ex.getMessage()); failed++; }
        }
        if (!fo.has("locals")) continue;
      }
      JsonObject locals = fo.getAsJsonObject("locals");
      if (e.getValue().getAsJsonObject().has("freeze") && e.getValue().getAsJsonObject().get("freeze").getAsBoolean()) {
        // Register-heavy code: committing one temporary re-splits the others. Commit ALL current
        // locals at once (fixing the split), then rename the database variables directly.
        HighFunction hf = d.decompileFunction(f, 60, monitor).getHighFunction();
        if (hf == null) { println("decompile failed: " + f.getName()); failed++; continue; }
        HighFunctionDBUtil.commitLocalNamesToDatabase(hf, SourceType.USER_DEFINED);
        Map<String, Variable> vars = new HashMap<>();
        for (Variable var : f.getLocalVariables()) vars.put(var.getName(), var);
        for (Map.Entry<String, JsonElement> lv : locals.entrySet()) {
          JsonArray v = lv.getValue().getAsJsonArray();
          String newName = v.get(0).getAsString();
          Variable var = vars.get(lv.getKey());
          if (var == null) { if (!vars.containsKey(newName)) { println("  " + f.getName() + ": no local " + lv.getKey()); missing++; } continue; }
          try {
            var.setName(newName, SourceType.USER_DEFINED);
            DataType dt = v.size() > 1 && !v.get(1).isJsonNull() ? type(v.get(1).getAsString()) : null;
            if (dt != null && dt.getLength() == var.getLength()) var.setDataType(dt, SourceType.USER_DEFINED);
            done++;
          } catch (Exception ex) { println("  " + f.getName() + "." + lv.getKey() + ": " + ex.getMessage()); failed++; }
        }
        continue;
      }
      // Resolve every key from ONE decompile: committing a variable renumbers the remaining
      // decompiler temporaries (iVar4 -> iVar3), so names must not be looked up after a commit.
      HighFunction h = d.decompileFunction(f, 60, monitor).getHighFunction();
      if (h == null) { println("decompile failed: " + f.getName()); failed++; continue; }
      Map<String, HighSymbol> syms = new HashMap<>();
      Iterator<HighSymbol> it = h.getLocalSymbolMap().getSymbols();
      while (it.hasNext()) { HighSymbol sy = it.next(); syms.put(sy.getName(), sy); }
      // Phase 1: identify each key in this decompile by storage + first-use address, because a
      // commit renumbers the remaining temporaries (iVar4 -> iVar3) and can re-merge them.
      Map<String, String> ident = new LinkedHashMap<>();
      Map<String, JsonArray> spec = new LinkedHashMap<>();
      for (Map.Entry<String, JsonElement> lv : locals.entrySet()) {
        JsonArray v = lv.getValue().getAsJsonArray();
        String newName = v.get(0).getAsString();
        HighSymbol sym = syms.get(lv.getKey());
        if (sym == null && lv.getKey().startsWith("local_")) {   // same stack slot shown as xStack_N
          String suffix = "Stack_" + lv.getKey().substring(6);
          for (Map.Entry<String, HighSymbol> se : syms.entrySet())
            if (se.getKey().endsWith(suffix) && se.getKey().length() <= suffix.length() + 2) sym = se.getValue();
        }
        if (sym == null) {
          if (!syms.containsKey(newName)) { println("  " + f.getName() + ": no local " + lv.getKey()); missing++; }
          continue;
        }
        if (sym.isParameter()) { println("  " + f.getName() + ": " + lv.getKey() + " is a parameter, skipped"); continue; }
        ident.put(lv.getKey(), id(sym));
        spec.put(lv.getKey(), v);
      }
      // Phase 2: commit one at a time, finding the variable again by its identity.
      for (Map.Entry<String, String> en : ident.entrySet()) {
        JsonArray v = spec.get(en.getKey());
        String newName = v.get(0).getAsString();
        DataType dt = v.size() > 1 && !v.get(1).isJsonNull() ? type(v.get(1).getAsString()) : null;
        if (v.size() > 1 && !v.get(1).isJsonNull() && dt == null) println("  " + f.getName() + "." + en.getKey() + ": unknown type " + v.get(1));
        HighFunction h2 = d.decompileFunction(f, 60, monitor).getHighFunction();
        HighSymbol sym = null;
        int hits = 0;
        Iterator<HighSymbol> it2 = h2.getLocalSymbolMap().getSymbols();
        while (it2.hasNext()) { HighSymbol sy = it2.next(); if (en.getValue().equals(id(sy))) { sym = sy; hits++; } }
        if (sym == null || hits > 1) { println("  " + f.getName() + "." + en.getKey() + ": lost after earlier commits (" + hits + " matches)"); missing++; continue; }
        // A register variable first defined by an A-line trap: committing it adds a register WRITE
        // reference on the trap instruction, which displaces the CALLOTHER_OVERRIDE_CALL that binds
        // the trap to its MacTraps stub (the trap then decompiles as __m68k_trap). Never commit those.
        if (sym.getStorage().isRegisterStorage() && sym.getHighVariable() != null
            && sym.getHighVariable().getRepresentative() != null && sym.getHighVariable().getRepresentative().getPCAddress() != null) {
          Instruction di = currentProgram.getListing().getInstructionAt(sym.getHighVariable().getRepresentative().getPCAddress());
          if (di != null && (di.getByte(0) & 0xF0) == 0xA0) {
            println("  " + f.getName() + "." + en.getKey() + ": defined by a trap at " + di.getAddress() + ", skipped (would unbind the trap)");
            missing++; continue;
          }
        }
        try {
          if (dt != null && sym.getSize() != dt.getLength()) {
            println("  " + f.getName() + "." + en.getKey() + ": size " + sym.getSize() + " != " + dt.getName() + ", name only");
            dt = null;
          }
          HighFunctionDBUtil.updateDBVariable(sym, newName, dt, SourceType.USER_DEFINED);
          done++;
        } catch (Exception ex) {
          println("  " + f.getName() + "." + en.getKey() + ": " + ex.getMessage());
          failed++;
        }
      }
    }
    println("WG_LOCALS renamed=" + done + " missing=" + missing + " failed=" + failed);
  }
}
