// Lisa Pascal callee-pops epilogues end in  MOVEA.L (SP)+,An ; ADDQ/ADDA/LEA #n,SP ; JMP (An)
// or MOVEA.L (SP),An ; ADDA.W #n,SP ; JMP (An), or MOVEM.L (SP)+,An/... ; JMP (An) (asm glue)
// (also MOVE.L (SP)+,(SP) ; RTS variants are fine). Ghidra decodes that JMP (An) as an indirect
// jump ("Could not recover jumptable"); this marks every such JMP with a RETURN flow override.
// Pass "dry" to only list them.
//@category WinterGames
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;

public class WGFixPascalReturns extends GhidraScript {
  /** true if the instruction's destination (last operand) is address register An */
  boolean writesAn(Instruction p, int an) {
    int n = p.getNumOperands();
    if (n == 0) return false;
    String dst = p.getDefaultOperandRepresentation(n - 1);
    return dst.equals("A" + an) && !p.getMnemonicString().toLowerCase().startsWith("cmp");
  }

  public void run() throws Exception {
    boolean dry = getScriptArgs().length > 0 && getScriptArgs()[0].equals("dry");
    int fixed = 0, already = 0;
    for (Instruction i : currentProgram.getListing().getInstructions(true)) {
      long a = i.getAddress().getOffset();
      if (a < 0x10000 || a >= 0x200000) continue;
      int w = ((i.getByte(0) & 0xff) << 8) | (i.getByte(1) & 0xff);
      if ((w & 0xfff8) != 0x4ed0) continue;                  // JMP (An)
      int an = w & 7;
      // look back up to 4 instructions for MOVEA.L (SP)+,An  (0x205f | an<<9)
      boolean pop = false;
      Instruction p = i.getPrevious();
      // within the same function, back to its entry: asm glue pops the return address first
      // (MOVEA.L (SP)+,A1 ; ... ; JMP (A1)); stop at another instruction that writes An
      Function fn = getFunctionContaining(i.getAddress());
      for (int k = 0; k < 60 && p != null; k++, p = p.getPrevious()) {
        if (fn != null && !fn.getBody().contains(p.getAddress())) break;
        int pw = ((p.getByte(0) & 0xff) << 8) | (p.getByte(1) & 0xff);
        if (pw == (0x205f | (an << 9))) { pop = true; break; }          // MOVEA.L (SP)+,An
        if (pw == (0x2057 | (an << 9)) && k <= 2) { pop = true; break; } // MOVEA.L (SP),An ; ADDA #n,SP
        if (pw == 0x4cdf && k == 0) {                                     // MOVEM.L (SP)+,<list> ; JMP (An)
          int mask = ((p.getByte(2) & 0xff) << 8) | (p.getByte(3) & 0xff);
          // lowest register in the list receives the return address; An must be it
          int low = Integer.numberOfTrailingZeros(mask);
          if (low == 8 + an) { pop = true; break; }
        }
        if (k >= 4 && writesAn(p, an)) break;
        if (k < 4 && (p.getFlowType().isJump() || p.getFlowType().isTerminal())) break;
      }
      if (!pop) continue;
      if (i.getFlowOverride() == FlowOverride.RETURN) { already++; continue; }
      Function f = getFunctionContaining(i.getAddress());
      println((dry ? "would fix " : "fixed ") + i.getAddress() + " in " + (f == null ? "-" : f.getName()));
      if (!dry) i.setFlowOverride(FlowOverride.RETURN);
      fixed++;
    }
    println("WG_PASCAL_RETURNS " + (dry ? "candidates=" : "fixed=") + fixed + " already=" + already);
  }
}
