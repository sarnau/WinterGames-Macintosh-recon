// Name the remaining FUN_ functions from docs/function_notes.json ("seg:0xoff": [name, description]).
// The description is put in front of the existing function (plate) comment; jump-table thunks
// that still carry an automatic name are renamed jt_<name>.
//@category WinterGames
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import com.google.gson.*;
import java.io.*;
import java.util.*;

public class WGApplyFunctionNames extends GhidraScript {

  /** Project folder: the program was imported from <project>/extracted/ghidra/WinterGames.elf.
   *  (run_ghidra_script runs a copy in ~/ghidra_scripts, so script-relative paths do not work.) */
  File projectDir() {
    File elf = new File(currentProgram.getExecutablePath());
    return elf.getParentFile().getParentFile().getParentFile();
  }
  public void run() throws Exception {
    File in = new File(projectDir(), "docs/function_notes.json");
    String[] args = getScriptArgs();
    if (args.length > 0) in = new File(args[0]);
    JsonObject root = JsonParser.parseReader(new FileReader(in)).getAsJsonObject();
    int renamed = 0, thunks = 0, missing = 0;
    for (Map.Entry<String, JsonElement> e : root.entrySet()) {
      if (e.getKey().startsWith("_")) continue;
      String[] k = e.getKey().split(":");
      long addr = (Long.parseLong(k[0]) << 16) + Long.decode(k[1]);
      JsonArray v = e.getValue().getAsJsonArray();
      String name = v.get(0).getAsString(), desc = v.get(1).getAsString();
      Function f = getFunctionAt(toAddr(addr));
      if (f == null) { println("no function at " + e.getKey()); missing++; continue; }
      String old = f.getName();
      if (!old.equals(name)) { f.setName(name, SourceType.USER_DEFINED); renamed++; }
      if (v.size() > 2) {   // original MacsBug symbol, kept as a secondary label
        String orig = v.get(2).getAsString().replace('%', '_');
        boolean has = false;
        for (Symbol s : currentProgram.getSymbolTable().getSymbols(f.getEntryPoint())) if (s.getName().equals(orig)) has = true;
        if (!has) currentProgram.getSymbolTable().createLabel(f.getEntryPoint(), orig, SourceType.IMPORTED);
      }
      // the description replaces any earlier one; generated convention lines are kept
      StringBuilder c = new StringBuilder(desc);
      if (f.getComment() != null)
        for (String line : f.getComment().split("\n"))
          if (line.startsWith("Lisa Pascal:") || line.startsWith("asm: ")) c.append("\n").append(line);
      f.setComment(c.toString());
      for (Function t : currentProgram.getFunctionManager().getFunctions(true)) {
        if (!t.isThunk() || t.getThunkedFunction(false) != f) continue;
        if (t.getSymbol().getSource() == SourceType.USER_DEFINED && !t.getName().contains("FUN_")
            && !t.getName().equals("jt_" + old)) continue;
        t.setName("jt_" + name, SourceType.USER_DEFINED);
        thunks++;
      }
    }
    int left = 0;
    for (Function f : currentProgram.getFunctionManager().getFunctions(true))
      if (f.getName().startsWith("FUN_") && f.getEntryPoint().getOffset() < 0x200000) { left++; println("still unnamed: " + f.getName()); }
    println("WG_FUNCTION_NAMES renamed=" + renamed + " thunks=" + thunks + " missing=" + missing + " still_unnamed=" + left);
  }
}
