// players[] is PlayerSlot[9] (union rec/tmp). Slot 0 is event scratch: Skating (CODE 7) and Ski Jump
// (CODE 17) keep a frame byte at +35, which overlaps rec.medals[1]. Pin every "rec.medals" access in
// those segments to the tmp variant with a decompiler union facet (as WGForceEventUnion does for ev).
// Indexed accesses to real players never reach medals in these segments.
//@category WinterGames
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.address.*;
import ghidra.program.model.data.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.pcode.*;
import ghidra.program.model.symbol.SourceType;
import java.util.*;

public class WGForcePlayerSlot extends GhidraScript {
  Union ev;

  DataType unionRelated(Varnode vn) {
    if (vn == null || vn.getHigh() == null) return null;
    DataType dt = vn.getHigh().getDataType();
    if (dt instanceof TypeDef) dt = ((TypeDef) dt).getBaseDataType();
    DataType inner = dt;
    if (inner instanceof Pointer) inner = ((Pointer) inner).getDataType();
    else if (inner instanceof PartialUnion) inner = ((PartialUnion) inner).getParent();
    if (inner instanceof TypeDef) inner = ((TypeDef) inner).getBaseDataType();
    if (inner != null && inner.isEquivalent(ev)) return dt;
    HighSymbol sym = vn.getHigh().getSymbol();
    if (sym == null) return null;
    DataType sdt = sym.getDataType();
    if (sdt instanceof TypeDef) sdt = ((TypeDef) sdt).getBaseDataType();
    return sdt != null && sdt.isEquivalent(ev) ? sdt : null;
  }

  /** Mirrors ForceUnionAction.determineFacet: returns {op, slot, parentDt} or null. */
  Object[] facet(PcodeOp op) {
    if (op == null) return null;
    int slot;
    DataType parent;
    if (op.getOpcode() == PcodeOp.PTRSUB) {
      parent = unionRelated(op.getInput(0));
      if (parent != null) {
        slot = 0;
        if (op.getInput(1).getOffset() == 0) {
          do {
            Varnode out = op.getOutput();
            PcodeOp next = out.getLoneDescend();
            if (next == null) break;
            slot = next.getSlot(out);
            op = next;
          } while (op.getOpcode() == PcodeOp.PTRSUB && op.getInput(1).getOffset() == 0);
        }
        return new Object[]{op, slot, parent};
      }
      parent = unionRelated(op.getOutput());
      if (parent != null) {
        Varnode out = op.getOutput();
        PcodeOp rd = out.getLoneDescend();
        if (rd != null && rd.getOpcode() != PcodeOp.MULTIEQUAL && rd.getOpcode() != PcodeOp.INDIRECT)
          return new Object[]{rd, rd.getSlot(out), parent};
        return new Object[]{op, -1, parent};
      }
      return null;
    }
    for (slot = 0; slot < op.getNumInputs(); slot++) {
      parent = unionRelated(op.getInput(slot));
      if (parent != null) {
        if (op.getOpcode() == PcodeOp.SUBPIECE && slot == 0 && !(parent instanceof Pointer)) slot = -1;
        return new Object[]{op, slot, parent};
      }
    }
    parent = unionRelated(op.getOutput());
    return parent == null ? null : new Object[]{op, -1, parent};
  }

  void collect(ClangNode n, List<ClangFieldToken> out) {
    if (n instanceof ClangFieldToken) out.add((ClangFieldToken) n);
    for (int i = 0; i < n.numChildren(); i++) collect(n.Child(i), out);
  }

  public void run() throws Exception {
    ev = (Union) currentProgram.getDataTypeManager().getDataType("/WinterGames/PlayerSlot");
    Map<String, Integer> ord = new HashMap<>();
    for (DataTypeComponent c : ev.getComponents()) ord.put(c.getFieldName(), c.getOrdinal());
    Object[][] segs = {{7, "tmp"}, {17, "tmp"}};
    DecompInterface d = new DecompInterface();
    d.toggleSyntaxTree(true);
    d.openProgram(currentProgram);
    int totalWritten = 0;
    for (Object[] s : segs) {
      long base = ((Integer) s[0]).longValue() << 16;
      String want = (String) s[1];
      int field = ord.get(want);
      int written = 0, wrongLeft = 0, unfixable = 0;
      for (Function f : currentProgram.getFunctionManager().getFunctions(new AddressSet(toAddr(base), toAddr(base + 0xffff)), true)) {
        for (int pass = 0; pass < 8; pass++) {
          DecompileResults r = d.decompileFunction(f, 60, monitor);
          if (!r.decompileCompleted()) break;
          HighFunction hf = r.getHighFunction();
          List<ClangFieldToken> toks = new ArrayList<>();
          collect(r.getCCodeMarkup(), toks);
          int changed = 0;
          wrongLeft = 0;
          Set<String> done = new HashSet<>();
          for (ClangFieldToken t : toks) {
            DataType comp = t.getDataType();
            if (comp == null || !comp.isEquivalent(ev)) continue;
            if (t.getText().equals(want)) continue;
            int ti = toks.indexOf(t);
            if (ti + 1 >= toks.size() || !toks.get(ti + 1).getText().equals("medals")) continue;
            wrongLeft++;
            Object[] fc = facet(t.getPcodeOp());
            if (fc == null) { unfixable++; continue; }
            PcodeOp op = (PcodeOp) fc[0];
            int slot = (Integer) fc[1];
            DynamicHash h = new DynamicHash(op, slot, hf);
            if (h.getAddress() == Address.NO_ADDRESS) { unfixable++; continue; }
            String key = h.getAddress() + ":" + h.getHash();
            if (!done.add(key)) continue;
            HighFunctionDBUtil.writeUnionFacet(f, (DataType) fc[2], field, h.getAddress(), h.getHash(), true, SourceType.USER_DEFINED);
            changed++;
          }
          written += changed;
          if (changed == 0) break;
        }
      }
      totalWritten += written;
      println("CODE " + s[0] + " -> players[].tmp" + ": facets written " + written + ", unfixable " + unfixable);
    }
    d.dispose();
    println("WG_FORCE_PLAYERSLOT facets=" + totalWritten);
  }
}
