// Derive and apply Lisa Pascal prototypes to WinterGames.elf functions.
//
// Lisa Pascal calling convention (68000):
//   caller: [push result slot, 2 or 4 bytes, functions only] push args left-to-right, JSR
//   callee: LINK A6,#-n ... UNLK A6; MOVEA.L (SP)+,An; ADD #N,SP; JMP (An)   (callee pops N arg bytes)
//           variants: UNLK; RTS (N=0)  |  UNLK; MOVE.L (SP)+,(SP); RTS (N=4)
//   inside: last arg at (8,A6) ... first arg at (8+N-size,A6); result slot at (8+N,A6)
//   VAR params and anything larger than 4 bytes are passed as 4-byte pointers.
//
// Arg slot sizes come from the callee's own accesses to (8..8+N-1,A6); gaps are filled with
// 4-byte slots where aligned, else 2-byte slots. A byte access marks a BOOLEAN/CHAR (byte in
// the high half of a word slot). The result slot exists only if the code writes (8+N,A6).
// Prototypes use custom storage: param at A6 offset d is stack offset d-4 at entry.
//
// Args: "dry" = report only (printed to the console). An optional second arg is a file path
// (no spaces) that receives the report.
//@category WinterGames
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import ghidra.program.model.address.*;
import ghidra.program.model.data.*;
import ghidra.program.model.lang.Register;
import ghidra.program.model.scalar.Scalar;
import ghidra.program.model.symbol.SourceType;
import ghidra.program.model.mem.MemoryBlock;
import java.util.*;
import java.io.*;

public class WinterGamesPascalProtos extends GhidraScript {

  static int sizeOf(String mnem) {
    if (mnem.endsWith(".b")) return 1;
    if (mnem.endsWith(".w")) return 2;
    if (mnem.endsWith(".l")) return 4;
    return 0;
  }

  /** returns popped arg bytes, or -1 if no Pascal epilogue found */
  int argBytes(Function f) {
    int found = -1;
    for (Instruction i : currentProgram.getListing().getInstructions(f.getBody(), true)) {
      if (!i.getMnemonicString().equals("unlk")) continue;
      Instruction a = i.getNext(); if (a == null) continue;
      String m = a.getMnemonicString(), s = a.toString();
      int n = -1;
      if (m.equals("rts")) n = 0;
      else if (s.startsWith("move.l (SP)+,(SP)")) {
        Instruction b = a.getNext(); if (b != null && b.getMnemonicString().equals("rts")) n = 4;
      } else if (s.startsWith("movea.l (SP)+,A")) {
        Instruction b = a.getNext(); if (b == null) continue;
        String bs = b.toString();
        if (b.getMnemonicString().equals("jmp")) n = 0;
        else {
          Scalar sc = b.getScalar(0);
          if (sc == null) for (Object o : b.getOpObjects(0)) if (o instanceof Scalar) sc = (Scalar) o;
          Instruction c = b.getNext();
          if (sc != null && c != null && c.getMnemonicString().equals("jmp")
              && (bs.startsWith("addq") || bs.startsWith("adda") || bs.startsWith("lea")) && bs.endsWith(",SP"))
            n = (int) sc.getSignedValue();
        }
      }
      if (n >= 0) { if (found >= 0 && found != n) return -2; found = n; }
    }
    return found;
  }

  public void run() throws Exception {
    boolean dry = getScriptArgs().length > 0 && getScriptArgs()[0].equals("dry");
    String outPath = getScriptArgs().length > 1 ? getScriptArgs()[1] : null;
    Register a6 = currentProgram.getRegister("A6");
    StringBuilder rep = new StringBuilder();
    int applied = 0, skipped = 0, funcs = 0, withResult = 0;
    Map<String, Integer> why = new TreeMap<>();
    DataType W = new WordDataType(), L = new DWordDataType(), B = new ByteDataType(), V = VoidDataType.dataType;
    DataType SI = new ShortDataType(), LI = new LongDataType(), BO = new BooleanDataType(), PTR = new PointerDataType();

    for (Function f : currentProgram.getFunctionManager().getFunctions(true)) {
      if (f.isThunk()) continue;
      MemoryBlock blk = currentProgram.getMemory().getBlock(f.getEntryPoint());
      if (blk == null || !blk.getName().startsWith(".code")) continue;
      funcs++;
      int n = argBytes(f);
      if (n < 0) { skipped++; why.merge(n == -2 ? "inconsistent epilogues" : "no Pascal epilogue", 1, Integer::sum); continue; }
      if (n % 2 != 0 || n > 64) { skipped++; why.merge("odd/huge arg size", 1, Integer::sum); continue; }

      // collect (d,A6) accesses
      TreeMap<Integer, Integer> acc = new TreeMap<>();   // offset -> max size
      Set<Integer> isAddr = new HashSet<>();               // used via lea/pea or as pointer base
      int resSize = 0;
      for (Instruction i : currentProgram.getListing().getInstructions(f.getBody(), true)) {
        String m = i.getMnemonicString();
        if (m.equals("link.w") || m.equals("unlk")) continue;
        for (int op = 0; op < i.getNumOperands(); op++) {
          Object[] objs = i.getOpObjects(op);
          boolean hasA6 = false; Scalar d = null;
          for (Object o : objs) { if (a6.equals(o)) hasA6 = true; if (o instanceof Scalar) d = (Scalar) o; }
          if (!hasA6 || d == null || objs.length != 2) continue;
          int off = (int) d.getSignedValue();
          if (off < 8) continue;
          int sz = sizeOf(m);
          if (m.startsWith("lea") || m.startsWith("pea")) { isAddr.add(off); sz = 0; }
          if (m.startsWith("movea.l")) sz = 4;
          if (off >= 8 + n) {           // result slot (written by the function)
            if (op == i.getNumOperands() - 1 && sz > 0) resSize = Math.max(resSize, off - (8 + n) + sz);
            continue;
          }
          if (sz > 0) acc.merge(off, sz, Math::max);
          else acc.putIfAbsent(off, 0);
        }
      }
      // carve [8, 8+n) into slots
      List<int[]> slots = new ArrayList<>(); // {offset, size, kind 1=byte 2=word 4=long 0=unknown}
      int p = 8, end = 8 + n;
      while (p < end) {
        Integer sz = acc.get(p);
        Integer lo = acc.get(p + 1);     // byte accessed at odd offset (rare)
        int slot, kind;
        if (sz != null && sz == 4 && p + 4 <= end) { slot = 4; kind = 4; }
        else if (sz != null && (sz == 2 || sz == 1)) {
          // word slot, unless the next word looks like the low half of a long access
          slot = 2; kind = sz;
        } else if (sz != null && sz == 0) { slot = (p + 4 <= end && !acc.containsKey(p + 2)) ? 4 : 2; kind = 0; }
        else {
          // unaccessed: take 4 if the next accessed offset allows, else 2
          Integer nxt = acc.ceilingKey(p + 1);
          int room = (nxt == null ? end : Math.min(end, nxt)) - p;
          slot = room >= 4 ? 4 : 2; kind = 0;
        }
        if (lo != null && slot == 2 && sz == null) kind = 1;
        slots.add(new int[]{p, slot, kind});
        p += slot;
      }
      if (resSize > 4) resSize = 4;
      if (resSize == 3) resSize = 4;

      // Pascal declaration order = highest offset first
      Collections.reverse(slots);
      List<ParameterImpl> params = new ArrayList<>();
      StringBuilder sig = new StringBuilder();
      int idx = 1;
      for (int[] s : slots) {
        DataType dt;
        if (s[1] == 4) dt = isAddr.contains(s[0]) ? L : (s[2] == 4 ? LI : L);
        else dt = s[2] == 1 ? BO : (s[2] == 2 ? SI : W);
        int stackOff = s[0] - 4;          // A6+8 == SP+4 at entry
        String name = "p" + idx++;
        VariableStorage vs;
        if (s[2] == 1) {   // byte in high half of word slot
          vs = new VariableStorage(currentProgram, stackOff, 1);
        } else vs = new VariableStorage(currentProgram, stackOff, dt.getLength());
        params.add(new ParameterImpl(name, dt, vs, currentProgram));
        if (sig.length() > 0) sig.append(", ");
        sig.append(name + ":" + dt.getName() + "@" + s[0]);
      }
      DataType rdt = V;
      VariableStorage rvs = VariableStorage.VOID_STORAGE;
      if (resSize > 0) {
        withResult++;
        rdt = resSize == 1 ? BO : (resSize == 2 ? SI : LI);
        rvs = new VariableStorage(currentProgram, 8 + n - 4, rdt.getLength());
      }
      rep.append(String.format("%s %-28s args=%2d  (%s)%s%n", f.getEntryPoint(), f.getName(), n, sig,
          resSize > 0 ? " : " + rdt.getName() + "@" + (8 + n) : ""));
      if (dry) continue;
      try {
        ReturnParameterImpl ret = new ReturnParameterImpl(rdt, rvs, true, currentProgram);
        f.updateFunction(null, ret, params, Function.FunctionUpdateType.CUSTOM_STORAGE, true, SourceType.ANALYSIS);
        f.setStackPurgeSize(n);
        f.setCallingConvention("__stdcall");   // label only; storage stays custom
        f.setComment((f.getComment() == null ? "" : f.getComment() + "\n") +
            "Lisa Pascal: callee pops " + n + " arg bytes" + (resSize > 0 ? ", result slot (" + resSize + " bytes) at A6+" + (8 + n) : ""));
        applied++;
      } catch (Exception e) {
        why.merge("apply failed: " + e.getClass().getSimpleName() + " " + e.getMessage(), 1, Integer::sum);
        skipped++;
      }
    }
    // FSRead (CODE 1:0x01b4) is a 2-instruction entry that branches into FSWrite's body,
    // so it has no epilogue of its own: give it FSWrite's signature.
    Function w = getFunctionAt(toAddr(0x101b8)), r = getFunctionAt(toAddr(0x101b4));
    if (!dry && w != null && r != null) {
      List<ParameterImpl> ps = new ArrayList<>();
      for (Parameter q : w.getParameters()) ps.add(new ParameterImpl(q.getName(), q.getDataType(), q.getVariableStorage(), currentProgram));
      r.updateFunction(null, new ReturnParameterImpl(w.getReturnType(), w.getReturn().getVariableStorage(), true, currentProgram),
          ps, Function.FunctionUpdateType.CUSTOM_STORAGE, true, SourceType.ANALYSIS);
      r.setStackPurgeSize(w.getStackPurgeSize());
      r.setCallingConvention("__stdcall");
      r.setComment("Lisa Pascal: callee pops 10 arg bytes, result slot (2 bytes) at A6+18 (shares FSWrite's body, D1=false selects _Read)");
      applied++;
    }
    String sum = String.format("functions %d, prototypes %s %d (with result %d), skipped %d %s",
        funcs, dry ? "derived" : "applied", dry ? funcs - skipped : applied, withResult, skipped, why);
    println(sum);
    if (dry) println(rep.toString());
    if (outPath != null) try (PrintWriter out = new PrintWriter(outPath)) { out.println(sum); out.print(rep); }
  }
}
