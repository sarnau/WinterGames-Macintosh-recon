// Set up an imported WinterGames.elf (from tools/build_ghidra_elf.py) for analysis.
// Import the ELF with the default ELF loader (no language override), then run this script.
//  1. switch to 68000:BE:32:Macintosh (decodes A-line traps by name), compiler spec int16
//  2. set A5 = 0x200000 on all code so jsr (n,A5) resolves through the jump table
//  3. disassemble/create functions at every symbol and jump-table target
//  4. run auto-analysis
//  5. add references for A5-relative operands where constant propagation lost A5
//     (e.g. Lisa Pascal main, which executes LINK A5)
//@category WinterGames
import ghidra.app.script.GhidraScript;
import ghidra.program.model.lang.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.address.*;
import ghidra.program.model.mem.*;
import ghidra.program.model.symbol.*;
import ghidra.program.model.scalar.Scalar;
import ghidra.program.util.DefaultLanguageService;
import java.math.BigInteger;

public class WinterGamesSetup extends GhidraScript {
  static final long A5 = 0x200000, JT = 0x200020, JTLEN = 928;

  public void run() throws Exception {
    Language lang = DefaultLanguageService.getLanguageService().getLanguage(new LanguageID("68000:BE:32:Macintosh"));
    currentProgram.setLanguage(lang, new CompilerSpecID("int16"), true, monitor);

    Register a5 = currentProgram.getRegister("A5");
    ProgramContext ctx = currentProgram.getProgramContext();
    AddressSet code = new AddressSet();
    for (MemoryBlock b : currentProgram.getMemory().getBlocks())
      if (b.getName().startsWith(".code")) {
        code.add(b.getStart(), b.getEnd());
        ctx.setValue(a5, b.getStart(), b.getEnd(), BigInteger.valueOf(A5));
      }
    ctx.setValue(a5, toAddr(A5), toAddr(A5 + 0x3bf), BigInteger.valueOf(A5));

    for (long a = JT; a < JT + JTLEN; a += 8) { createWord(toAddr(a)); disassemble(toAddr(a + 2)); }
    for (Symbol s : currentProgram.getSymbolTable().getAllSymbols(false)) {
      Address a = s.getAddress();
      if (!code.contains(a)) continue;
      if (getInstructionAt(a) == null) disassemble(a);
      if (getFunctionAt(a) == null) createFunction(a, null);
    }
    for (long a = JT + 2; a < JT + JTLEN; a += 8) {
      Instruction i = getInstructionAt(toAddr(a));
      if (i == null || i.getFlows().length == 0) continue;
      Address t = i.getFlows()[0];
      if (getInstructionAt(t) == null) disassemble(t);
      if (getFunctionAt(t) == null) createFunction(t, null);
      if (getFunctionAt(toAddr(a)) == null) createFunction(toAddr(a), null);
    }
    currentProgram.getSymbolTable().addExternalEntryPoint(toAddr(0x10000));
    analyzeAll(currentProgram);

    ReferenceManager rm = currentProgram.getReferenceManager();
    int added = 0;
    for (Instruction i : currentProgram.getListing().getInstructions(code, true)) {
      String m = i.getMnemonicString();
      if (m.equals("link.w") || m.equals("unlk")) continue;
      for (int op = 0; op < i.getNumOperands(); op++) {
        Object[] objs = i.getOpObjects(op);
        boolean hasA5 = false; Scalar disp = null;
        for (Object o : objs) { if (a5.equals(o)) hasA5 = true; if (o instanceof Scalar) disp = (Scalar) o; }
        if (!hasA5 || objs.length != 2 || disp == null) continue;
        boolean have = false;
        for (Reference r : i.getOperandReferences(op)) if (r.getToAddress().isMemoryAddress()) have = true;
        if (have) continue;
        boolean call = m.startsWith("jsr") || m.startsWith("jmp");
        RefType rt = call ? RefType.UNCONDITIONAL_CALL : (m.startsWith("lea") || m.startsWith("pea") ? RefType.DATA : RefType.READ);
        rm.addMemoryReference(i.getAddress(), toAddr(A5 + disp.getSignedValue()), rt, SourceType.ANALYSIS, op);
        added++;
      }
    }
    println("functions: " + currentProgram.getFunctionManager().getFunctionCount() + ", A5 refs added: " + added);
  }
}
