// Sets equates from docs/enums.json ("equates" section): constants that no single type can name, such as
// sound numbers. PlaySound (3:0x004e) plays from whichever SndT bank is loaded, so its parameter cannot
// carry one enum; instead each push of a sound number gets the name from that event's bank enum.
// Site format: ["seg:0xoff", operandIndex, "EnumName", "VALUE_NAME"]. The decompiler shows equates set on
// the instruction operand that produces the constant.
//@category WinterGames
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.*;
import ghidra.program.model.scalar.Scalar;
import ghidra.program.model.symbol.*;
import com.google.gson.*;
import java.io.*;
import java.nio.file.*;

public class WGApplyEquates extends GhidraScript {
  public void run() throws Exception {
    File json = new File(System.getProperty("user.home"), "Downloads/Winter Games/docs/enums.json");
    String[] args = getScriptArgs();
    if (args.length > 0) json = new File(args[0]);
    else {
      File p = new File(currentProgram.getExecutablePath()).getParentFile();     // .../extracted/ghidra
      if (p != null && p.getParentFile() != null && p.getParentFile().getParentFile() != null)
        json = new File(p.getParentFile().getParentFile(), "docs/enums.json");
    }
    JsonObject root2 = JsonParser.parseString(new String(Files.readAllBytes(json.toPath()))).getAsJsonObject();
    JsonObject enums = root2.getAsJsonObject("enums");
    JsonArray sites = root2.getAsJsonObject("apply").getAsJsonObject("equates").getAsJsonArray("sites");
    EquateTable et = currentProgram.getEquateTable();
    Listing l = currentProgram.getListing();
    int set = 0, bad = 0;
    for (JsonElement se : sites) {
      JsonArray s = se.getAsJsonArray();
      String[] k = s.get(0).getAsString().split(":");
      Address a = toAddr((Long.parseLong(k[0]) << 16) + Long.decode(k[1]));
      int op = s.get(1).getAsInt();
      String en = s.get(2).getAsString(), name = s.get(3).getAsString();
      if (!enums.has(en) || !enums.getAsJsonObject(en).getAsJsonObject("values").has(name)) { println("unknown " + en + "." + name); bad++; continue; }
      long value = enums.getAsJsonObject(en).getAsJsonObject("values").get(name).getAsLong();
      Instruction in = l.getInstructionAt(a);
      if (in == null) {
        l.clearCodeUnits(a, a, false);
        new DisassembleCommand(a, null, true).applyTo(currentProgram, monitor);
        in = l.getInstructionAt(a);
      }
      Scalar sc = in == null ? null : in.getScalar(op);
      if (sc == null) {
        for (int i = 0; in != null && i < in.getNumOperands() && sc == null; i++) if (in.getScalar(i) != null) { op = i; sc = in.getScalar(i); }
      }
      if (sc == null || sc.getValue() != value) { println("no scalar " + value + " at " + a + " (" + in + ")"); bad++; continue; }
      for (Equate old : et.getEquates(a, op)) old.removeReference(a, op);
      Equate eq = et.getEquate(name);
      if (eq == null) eq = et.createEquate(name, value);
      else if (eq.getValue() != value) { println("equate " + name + " exists with value " + eq.getValue()); bad++; continue; }
      eq.addReference(a, op);
      set++;
    }
    println("WG_EQUATES set=" + set + " bad=" + bad);
  }
}
