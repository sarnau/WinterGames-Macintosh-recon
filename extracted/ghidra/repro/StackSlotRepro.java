// Minimal case for a Ghidra decompiler issue: a 1-byte FUNCTION result returned in a stack slot the
// caller pushed and cleared (Lisa Pascal convention). Run on stackslot.elf (68000, from stackslot.s).
// Gives `callee` the prototype "schar callee(void)" with the return in Stack[0x4]:1 and purge 0,
// then prints the decompiled callers.
//@category WinterGames
import ghidra.app.decompiler.*;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.data.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.SourceType;
import java.util.*;

public class StackSlotRepro extends GhidraScript {
  public void run() throws Exception {
    Function callee = fn("callee");
    callee.updateFunction(null,
        new ReturnParameterImpl(SignedCharDataType.dataType, new VariableStorage(currentProgram, 4, 1), true, currentProgram),
        new ArrayList<ParameterImpl>(), Function.FunctionUpdateType.CUSTOM_STORAGE, true, SourceType.USER_DEFINED);
    callee.setStackPurgeSize(0);
    println("callee: " + callee.getSignature().getPrototypeString() + " ret@" + callee.getReturn().getVariableStorage()
        + " purge=" + callee.getStackPurgeSize());
    // A5-relative variants: A5 = 0x2100 over the code, jump-table entry at A5+0x100 (0x2200)
    boolean a5 = true; // stackslot.elf has the jump-table entry at 0x2200
    a5 = currentProgram.getMemory().getShort(toAddr(0x2200)) == (short) 0x4ef9;
    if (a5) {
      ghidra.program.model.lang.Register r = currentProgram.getRegister("A5");
      currentProgram.getProgramContext().setValue(r, toAddr(0x1000), toAddr(0x11ff), java.math.BigInteger.valueOf(0x2100));
      fn("jt_callee");
      for (String n : new String[]{"caller_a5_store", "caller_a5_jt", "caller_a5_jt_test"}) { Function f = fn(n); clearListing(f.getBody()); disassemble(f.getEntryPoint()); ghidra.app.cmd.function.CreateFunctionCmd.fixupFunctionBody(currentProgram, f, monitor); }
    }
    DecompInterface d = new DecompInterface();
    d.openProgram(currentProgram);
    for (String n : new String[]{"caller_pop_to_global", "caller_test", "caller_pop_to_reg", "caller_via_thunk", "caller_case", "caller_a5_store", "caller_a5_jt", "caller_a5_jt_test"}) {
      Function f = fn(n);
      DecompileResults r = d.decompileFunction(f, 30, monitor);
      println("==== " + n + "\n" + r.getDecompiledFunction().getC());
    }
    d.dispose();
  }

  // Addresses from stackslot.s linked at 0x1000 (used when the loader dropped the ELF symbols).
  static final java.util.Map<String, Long> AT = java.util.Map.ofEntries(java.util.Map.entry("caller_pop_to_global", 0x1000L), java.util.Map.entry("caller_test", 0x1014L), java.util.Map.entry("caller_pop_to_reg", 0x102eL), java.util.Map.entry("caller_via_thunk", 0x1044L), java.util.Map.entry("caller_case", 0x1058L), java.util.Map.entry("thunk", 0x10acL), java.util.Map.entry("callee", 0x10b0L), java.util.Map.entry("caller_a5_store", 0x10d0L), java.util.Map.entry("caller_a5_jt", 0x10e2L), java.util.Map.entry("caller_a5_jt_test", 0x10f4L), java.util.Map.entry("jt_callee", 0x2200L));

  Function fn(String name) throws Exception {
    for (Function f : currentProgram.getFunctionManager().getFunctions(true))
      if (f.getName().equals(name)) return f;
    for (ghidra.program.model.symbol.Symbol sy : currentProgram.getSymbolTable().getSymbols(name))
      if (getFunctionAt(sy.getAddress()) != null) return getFunctionAt(sy.getAddress());
    ghidra.program.model.address.Address a = toAddr(AT.get(name));
    Function f = getFunctionAt(a);
    if (f == null) { disassemble(a); f = createFunction(a, name); }
    else f.setName(name, SourceType.USER_DEFINED);
    return f;
  }
}
