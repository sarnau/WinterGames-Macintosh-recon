// Recover Lisa Pascal CASE jump tables that Ghidra's switch analysis missed:
//   cmpi.w #max,Dn ; ... ; move.w (table,PC,Dn.w),Dn ; jmp (d8,PC,Dn.w)
// The table follows the JMP and holds (max+1) word offsets relative to the JMP's PC base,
// i.e. the address of its extension word (jmp+2) plus d8.
// Adds COMPUTED_JUMP references from the JMP to every case, disassembles the cases, labels the
// table and its entries, and re-derives the function body.
//@category WinterGames
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.app.cmd.function.CreateFunctionCmd;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.data.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.scalar.Scalar;
import ghidra.program.model.symbol.*;
import java.util.*;

public class WGFixCaseTables extends GhidraScript {
  /**
   * No jump-table override: once the cases are disassembled, the table is typed and the body includes
   * the cases, the decompiler recovers these tables itself, and it does better than an override. It
   * switches on the real variable (gameState, state, ev.hotdog.curStunt) instead of index*2, and labels
   * every case. With an override it labels from the destinations only and merges cases (OpeningInit
   * showed i=0..2 as "default" and i=3..5 as "case 6"). This removes an override an earlier run wrote.
   */
  void writeOverride(Function f, Instruction jmp, List<Address> targets) {
    SymbolTable st = currentProgram.getSymbolTable();
    String want = "jmp_" + String.format("%08x", jmp.getAddress().getOffset());
    for (Symbol s : st.getChildren(f.getSymbol()))
      if (s.getSymbolType() == SymbolType.NAMESPACE && s.getName().equals("override"))
        for (Symbol c : st.getChildren(s)) if (c.getName().equals(want)) c.delete();
  }

  public void run() throws Exception {
    Listing l = currentProgram.getListing();
    ReferenceManager rm = currentProgram.getReferenceManager();
    int tables = 0, added = 0, overrides = 0;
    List<Instruction> jumps = new ArrayList<>();
    for (Instruction i : l.getInstructions(true)) {
      long a = i.getAddress().getOffset();
      if (a < 0x10000 || a >= 0x200000) continue;
      if ((i.getByte(0) & 0xff) == 0x4e && (i.getByte(1) & 0xff) == 0xfb) jumps.add(i);   // jmp (d8,PC,Xn)
    }
    for (Instruction jmp : jumps) {
      Instruction mv = jmp.getPrevious();
      if (mv == null || !mv.getMnemonicString().toLowerCase().startsWith("move.w") || (mv.getByte(1) & 0x3f) != 0x3b) continue;
      Address table = jmp.getMaxAddress().next();      // the table follows the JMP
      // find the bound: nearest earlier cmpi.w #N
      int max = -1;
      Instruction p = mv;
      for (int k = 0; k < 8 && p != null; k++, p = p.getPrevious()) {
        if (p.getMnemonicString().toLowerCase().startsWith("cmpi.w")) {
          Object[] o = p.getOpObjects(0);
          if (o.length > 0 && o[0] instanceof Scalar) { max = (int) ((Scalar) o[0]).getValue(); break; }
        }
      }
      if (max < 0 || max > 256) { println("no bound for " + jmp.getAddress()); continue; }
      Function f = getFunctionContaining(jmp.getAddress());
      Address base = jmp.getAddress().add(2 + jmp.getByte(3));
      List<Address> targets = new ArrayList<>();
      for (int c = 0; c <= max; c++) {
        short off = getShort(table.add(2L * c));
        targets.add(base.add(off));
      }
      boolean redo = false;
      for (Address t : targets) if (f == null || !f.getBody().contains(t) || l.getInstructionAt(t) == null) redo = true;
      Set<Address> want = new HashSet<>(targets), have = new HashSet<>();
      for (Reference r : jmp.getReferencesFrom()) if (r.getReferenceType().isComputed()) have.add(r.getToAddress());
      if (!have.isEmpty() && !have.equals(want)) redo = true;     // references from an earlier, wrong run
      if (!redo) {
        if (f != null) { writeOverride(f, jmp, targets); overrides++; }
        continue;
      }
      // remove what an earlier run may have left: computed refs and case_ labels
      for (Reference r : jmp.getReferencesFrom()) if (r.getReferenceType().isComputed()) rm.delete(r);
      String prefix = "case_" + Long.toHexString(jmp.getAddress().getOffset()) + "_";
      for (Symbol s : currentProgram.getSymbolTable().getSymbols(new AddressSet(jmp.getAddress(), jmp.getAddress().add(0x400)), SymbolType.LABEL, true))
        if (s.getName().startsWith(prefix)) s.delete();
      tables++;
      // table data
      l.clearCodeUnits(table, table.add(2L * (max + 1) - 1), false);
      l.createData(table, new ArrayDataType(ShortDataType.dataType, max + 1, 2));
      createLabel(table, "caseTable_" + Long.toHexString(table.getOffset()), true, SourceType.USER_DEFINED);
      setEOLComment(table, "Pascal CASE table: " + (max + 1) + " word offsets from " + base);
      int c = 0;
      for (Address t : targets) {
        if (l.getInstructionAt(t) == null) {
          CodeUnit cu = l.getCodeUnitContaining(t);
          if (cu instanceof Data) l.clearCodeUnits(t, t, false);
          new DisassembleCommand(t, null, true).applyTo(currentProgram, monitor);
        }
        rm.addMemoryReference(jmp.getAddress(), t, RefType.COMPUTED_JUMP, SourceType.USER_DEFINED, Reference.MNEMONIC);
        Symbol s = getSymbolAt(t);
        if (s == null || s.getSource() == SourceType.DEFAULT) createLabel(t, "case_" + Long.toHexString(jmp.getAddress().getOffset()) + "_" + c, false, SourceType.USER_DEFINED);
        c++;
        added++;
      }
      if (f != null) {
        CreateFunctionCmd.fixupFunctionBody(currentProgram, f, monitor);
        writeOverride(f, jmp, targets);
      }
      println("CASE at " + jmp.getAddress() + " in " + (f == null ? "-" : f.getName()) + ": " + (max + 1) + " cases, table " + table);
    }
    println("WG_CASE_TABLES redone=" + tables + " refs=" + added + " checked(already correct)=" + overrides);
  }
}
