// Read-only decompiler health report: decompiles every function in the CODE segments and counts
// symptoms of wrong prototypes, flow or stack tracking. Pass "list" to print each bad function.
//@category WinterGames
import ghidra.app.decompiler.*;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import java.util.*;
import java.util.regex.*;

public class WGDecompHealth extends GhidraScript {
  static final String[][] SYMPTOMS = {
    {"fail", null},
    {"unrecovered", "UNRECOVERED_JUMPTABLE"},
    {"trap", "__m68k_trap\\("},
    {"in_stack", "\\bin_stack_[0-9a-f]+"},
    {"unaff", "\\bunaff_\\w+"},
    {"in_reg", "\\bin_(D|A)\\d\\w*"},
    {"stackptr", "\\*\\(\\w+ \\*\\)\\(puVar\\d+ \\+ -?0x[0-9a-f]+\\) = 0x[0-9a-f]{5,}"},   // pushed return addresses
    {"warning", "WARNING: (?!Switch is manually overridden|Globals starting|This is an inlined function|Function: \\w+ replaced with injection)"},
  };

  public void run() throws Exception {
    boolean list = getScriptArgs().length > 0 && getScriptArgs()[0].equals("list");
    DecompInterface d = new DecompInterface();
    d.openProgram(currentProgram);
    Map<String, Integer> fnCount = new LinkedHashMap<>(), hitCount = new LinkedHashMap<>();
    for (String[] s : SYMPTOMS) { fnCount.put(s[0], 0); hitCount.put(s[0], 0); }
    int total = 0, clean = 0;
    for (Function f : currentProgram.getFunctionManager().getFunctions(true)) {
      long a = f.getEntryPoint().getOffset();
      if (a < 0x10000 || a >= 0x200000 || f.isThunk()) continue;
      total++;
      DecompileResults r = d.decompileFunction(f, 60, monitor);
      List<String> bad = new ArrayList<>();
      if (r.getDecompiledFunction() == null) {
        bad.add("fail(" + r.getErrorMessage().replace('\n', ' ').trim() + ")");
        fnCount.merge("fail", 1, Integer::sum); hitCount.merge("fail", 1, Integer::sum);
      } else {
        String c = r.getDecompiledFunction().getC();
        for (String[] s : SYMPTOMS) {
          if (s[1] == null) continue;
          Matcher m = Pattern.compile(s[1]).matcher(c);
          int n = 0;
          while (m.find()) n++;
          if (n > 0) { bad.add(s[0] + "=" + n); fnCount.merge(s[0], 1, Integer::sum); hitCount.merge(s[0], n, Integer::sum); }
        }
      }
      if (bad.isEmpty()) clean++;
      else if (list) println(String.format("%-28s %s  %s", f.getName(), f.getEntryPoint(), String.join(" ", bad)));
    }
    StringBuilder sb = new StringBuilder("WG_DECOMP_HEALTH functions=" + total + " clean=" + clean);
    for (String k : fnCount.keySet()) sb.append(" ").append(k).append("=").append(fnCount.get(k)).append("fn/").append(hitCount.get(k));
    println(sb.toString());
  }
}
