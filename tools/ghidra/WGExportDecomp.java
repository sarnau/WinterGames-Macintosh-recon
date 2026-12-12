// Export the decompiled C of every function to extracted/ghidra/decomp/CODE_n.c (one file per
// segment), each function headed by its address, size, prototype, purge, callers and plate comment.
//@category WinterGames
import ghidra.app.decompiler.*;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.io.*;
import java.util.*;

public class WGExportDecomp extends GhidraScript {

  /** Project folder: the program was imported from <project>/extracted/ghidra/WinterGames.elf.
   *  (run_ghidra_script runs a copy in ~/ghidra_scripts, so script-relative paths do not work.) */
  File projectDir() {
    File elf = new File(currentProgram.getExecutablePath());
    return elf.getParentFile().getParentFile().getParentFile();
  }
  public void run() throws Exception {
    File root = projectDir();
    File dir = new File(root, "extracted/ghidra/decomp");
    dir.mkdirs();
    DecompInterface d = new DecompInterface();
    d.openProgram(currentProgram);
    Map<Long, PrintWriter> files = new TreeMap<>();
    Map<Function, Function> thunkOf = new HashMap<>();
    for (Function t : currentProgram.getFunctionManager().getFunctions(true))
      if (t.isThunk()) thunkOf.put(t.getThunkedFunction(false), t);
    int n = 0;
    for (Function f : currentProgram.getFunctionManager().getFunctions(true)) {
      long a = f.getEntryPoint().getOffset();
      if (a < 0x10000 || a >= 0x200000 || f.isThunk()) continue;
      long seg = a >> 16;
      PrintWriter w = files.get(seg);
      if (w == null) { w = new PrintWriter(new File(dir, "CODE_" + seg + ".c")); files.put(seg, w); }
      Set<String> callers = new TreeSet<>();
      List<Function> tg = new ArrayList<>();
      tg.add(f);
      if (thunkOf.containsKey(f)) tg.add(thunkOf.get(f));
      for (Function x : tg)
        for (Reference r : getReferencesTo(x.getEntryPoint())) {
          Function c = getFunctionContaining(r.getFromAddress());
          if (c != null && !c.isThunk()) callers.add(c.getName());
        }
      int p = f.getStackPurgeSize();
      w.println("// ===== " + f.getName() + " @ " + f.getEntryPoint() + " (CODE " + seg + ":0x" + Long.toHexString(a & 0xffff)
          + ") size=" + f.getBody().getNumAddresses() + " purge=" + (p == Function.UNKNOWN_STACK_DEPTH_CHANGE ? "?" : p)
          + (f.hasCustomVariableStorage() ? " storage=custom" : "") + " callers=" + callers);
      w.println("// proto: " + f.getSignature().getPrototypeString() + "  ret@" + f.getReturn().getVariableStorage()
          + (f.getParameterCount() == 0 ? "" : "  params@" + Arrays.toString(Arrays.stream(f.getParameters()).map(x -> x.getName() + "=" + x.getVariableStorage()).toArray())));
      DecompileResults r = d.decompileFunction(f, 60, monitor);
      w.println(r.getDecompiledFunction() != null ? r.getDecompiledFunction().getC() : "/* decompile failed: " + r.getErrorMessage() + " */");
      n++;
    }
    for (PrintWriter w : files.values()) w.close();
    println("WG_EXPORT_DECOMP functions=" + n + " files=" + files.size() + " dir=" + dir);
  }
}
