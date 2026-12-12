// Print the decompiled C of the named functions (arguments: function names, or name:pattern to
// print only lines containing pattern). Read-only.
//@category WinterGames
import ghidra.app.decompiler.*;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;

public class WGShowDecomp extends GhidraScript {
  public void run() throws Exception {
    DecompInterface d = new DecompInterface();
    d.openProgram(currentProgram);
    for (String arg : getScriptArgs()) {
      String name = arg, pat = null;
      int c = arg.indexOf(':');
      if (c > 0) { name = arg.substring(0, c); pat = arg.substring(c + 1); }
      for (Function f : currentProgram.getFunctionManager().getFunctions(true)) {
        if (!f.getName().equals(name) || f.isThunk()) continue;
        DecompileResults r = d.decompileFunction(f, 60, monitor);
        println("==== " + f.getName() + " @ " + f.getEntryPoint());
        if (r.getDecompiledFunction() == null) { println("decompile failed: " + r.getErrorMessage()); continue; }
        for (String line : r.getDecompiledFunction().getC().split("\n"))
          if (pat == null || line.contains(pat)) println(line);
      }
    }
  }
}
