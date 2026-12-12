// Export A-line trap call sites (trap_tools/trap_sites.tsv) and the /Macintosh types the
// stub generator expects (trap_tools/dtm_types.tsv), next to this script.
//@category WinterGames
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import ghidra.program.model.data.*;
import java.io.*;
public class WGExportTrapSites extends GhidraScript {

  /** Project folder: the program was imported from <project>/extracted/ghidra/WinterGames.elf.
   *  (run_ghidra_script runs a copy in ~/ghidra_scripts, so script-relative paths do not work.) */
  File projectDir() {
    File elf = new File(currentProgram.getExecutablePath());
    return elf.getParentFile().getParentFile().getParentFile();
  }
  public void run() throws Exception {
    File dir = new File(projectDir(), "tools/ghidra/trap_tools");
    DataTypeManager dtm = currentProgram.getDataTypeManager();
    CategoryPath mac = new CategoryPath("/Macintosh");
    if (dtm.getDataType("/Macintosh/Boolean") == null)
      dtm.addDataType(new TypedefDataType(mac, "Boolean", UnsignedCharDataType.dataType, dtm), DataTypeConflictHandler.KEEP_HANDLER);
    if (dtm.getDataType("/Macintosh/Point") == null) {
      StructureDataType pt = new StructureDataType(mac, "Point", 0, dtm);
      pt.add(ShortDataType.dataType, "v", null); pt.add(ShortDataType.dataType, "h", null);
      dtm.addDataType(pt, DataTypeConflictHandler.KEEP_HANDLER);
    }
    try (PrintWriter w = new PrintWriter(new File(dir, "dtm_types.tsv"))) {
      for (String p : new String[]{"/Macintosh/Boolean", "/Macintosh/Point"}) {
        DataType d = dtm.getDataType(p);
        w.println(p + "\t" + d.getLength() + "\t" + d.getClass().getSimpleName() + "\t");
      }
    }
    int n = 0;
    try (PrintWriter w = new PrintWriter(new File(dir, "trap_sites.tsv"))) {
      for (Instruction i : currentProgram.getListing().getInstructions(true)) {
        if ((i.getByte(0) & 0xF0) != 0xA0) continue;
        int word = ((i.getByte(0) & 0xFF) << 8) | (i.getByte(1) & 0xFF);
        Function f = getFunctionContaining(i.getAddress());
        StringBuilder prev = new StringBuilder();
        Instruction p = i.getPrevious();
        for (int k = 0; k < 6 && p != null; k++, p = p.getPrevious()) {
          if (prev.length() > 0) prev.append(" || ");
          prev.append(String.format("%08x=%s", p.getAddress().getOffset(), p.toString()));
          boolean flow = !p.getFlowType().isFallthrough() || p.getFlowType().isCall();
          if (flow) { prev.append(" ;FLOW"); break; }
        }
        w.println(String.format("%08x\t%04X\t%s\t%s", i.getAddress().getOffset(), word, f == null ? "" : f.getName(true), prev));
        n++;
      }
    }
    println("trap sites " + n);
  }
}
