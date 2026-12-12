// Type the code-segment bytes that are neither function bodies nor data, from docs/code_gaps.json:
// MacsBug procedure names with their literal-size word, Pascal string literals, alignment pads,
// Pascal set constants, two parameter records, and comments on unreachable instructions.
// Each site's bytes are checked before anything is cleared; instructions are never touched.
// Pass "dry" to only check.
//@category WinterGames
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.data.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import com.google.gson.*;
import java.io.*;
import java.util.*;

public class WGCodeGaps extends GhidraScript {
  CategoryPath CAT = new CategoryPath("/WinterGames");
  boolean dry;
  int done = 0, bad = 0;

  File projectDir() {   // the copy run_ghidra_script runs lives in ~/ghidra_scripts
    return new File(currentProgram.getExecutablePath()).getParentFile().getParentFile().getParentFile();
  }

  Address at(String s) {
    String[] p = s.split(":");
    return toAddr(((long) Integer.parseInt(p[0]) << 16) + Long.decode(p[1]));
  }

  int u8(Address a) throws Exception { return getByte(a) & 0xff; }

  boolean printable(int c) { return c >= 0x20 && c < 0x7f; }

  DataType macsBugType() {
    DataTypeManager dtm = currentProgram.getDataTypeManager();
    DataType t = dtm.getDataType(CAT, "MacsBugName");
    if (t != null) return t;
    StructureDataType s = new StructureDataType(CAT, "MacsBugName", 0, dtm);
    s.add(new ArrayDataType(CharDataType.dataType, 8, 1), "name", "procedure name, first character with the high bit set");
    s.add(WordDataType.dataType, "literalSize", "bytes of literal data (strings, sets, constants) that follow");
    s.setDescription("Lisa Pascal $D+ procedure trailer after RTS / JMP (A0): MacsBug name and literal-pool size");
    return dtm.addDataType(s, DataTypeConflictHandler.KEEP_HANDLER);
  }

  DataType initZoneType() {
    DataTypeManager dtm = currentProgram.getDataTypeManager();
    DataType t = dtm.getDataType(CAT, "InitZoneParams");
    if (t != null) return t;
    StructureDataType s = new StructureDataType(CAT, "InitZoneParams", 0, dtm);
    s.add(PointerDataType.dataType, "startPtr", null);
    s.add(PointerDataType.dataType, "limitPtr", null);
    s.add(ShortDataType.dataType, "cMoreMasters", null);
    s.add(PointerDataType.dataType, "pGrowZone", null);
    s.setDescription("Parameter block of _InitZone (Inside Macintosh II-29)");
    return dtm.addDataType(s, DataTypeConflictHandler.KEEP_HANDLER);
  }

  DataType vblType() {
    DataTypeManager dtm = currentProgram.getDataTypeManager();
    List<DataType> found = new ArrayList<>();
    dtm.findDataTypes("VBLTask", found);
    for (DataType d : found) if (d.getLength() == 14) return d;
    StructureDataType s = new StructureDataType(CAT, "VBLTask", 0, dtm);
    s.add(PointerDataType.dataType, "qLink", null);
    s.add(ShortDataType.dataType, "qType", null);
    s.add(PointerDataType.dataType, "vblAddr", null);
    s.add(ShortDataType.dataType, "vblCount", null);
    s.add(ShortDataType.dataType, "vblPhase", null);
    return dtm.addDataType(s, DataTypeConflictHandler.KEEP_HANDLER);
  }

  DataType named(String t) {
    t = t.trim();
    if (t.endsWith("]")) {
      int i = t.lastIndexOf('[');
      DataType b = named(t.substring(0, i));
      int n = Integer.decode(t.substring(i + 1, t.length() - 1));
      return new ArrayDataType(b, n, b.getLength());
    }
    switch (t) {
      case "byte": return ByteDataType.dataType;
      case "char": return CharDataType.dataType;
      case "uchar": return UnsignedCharDataType.dataType;
      case "VBLTask": return vblType();
      case "InitZoneParams": return initZoneType();
    }
    List<DataType> found = new ArrayList<>();
    currentProgram.getDataTypeManager().findDataTypes(t, found);
    return found.isEmpty() ? null : found.get(0);
  }

  /** Clear [a, a+len) (whole code units, so a straddling string goes too) and put dt there. */
  boolean place(Address a, DataType dt, int len, String what) throws Exception {
    AddressSet r = new AddressSet(a, a.add(len - 1));
    if (currentProgram.getListing().getInstructions(r, true).hasNext()) {
      println("  " + what + " " + a + ": instructions in range, skipped"); bad++; return false;
    }
    if (dry) { println("  ok " + what + " " + a + " len=" + len); done++; return true; }
    clearListing(a, a.add(len - 1));
    createData(a, dt);
    done++;
    return true;
  }

  void eol(Address a, String c) {
    if (!dry && c != null && !c.isEmpty()) setEOLComment(a, c);
  }

  void label(Address a, String n) throws Exception {
    if (dry || n == null) return;
    Symbol s = getSymbolAt(a);
    if (s != null && s.getName().equals(n)) return;
    createLabel(a, n, true, SourceType.USER_DEFINED);
  }

  /** A zero byte at an odd address right after a literal pads it to a word boundary. */
  void padAfter(Address end) throws Exception {
    if ((end.getOffset() & 1) == 1 && u8(end) == 0) {
      CodeUnit cu = currentProgram.getListing().getCodeUnitContaining(end);
      boolean free = cu == null || (cu instanceof Data && (!((Data) cu).isDefined() || cu.getMinAddress().compareTo(end) < 0
          || ((Data) cu).getDataType() instanceof AbstractStringDataType));
      if (free && place(end, UnsignedCharDataType.dataType, 1, "pad")) eol(end, "pad");
    }
  }

  public void run() throws Exception {
    dry = getScriptArgs().length > 0 && getScriptArgs()[0].equals("dry");
    File spec = new File(projectDir(), "docs/code_gaps.json");
    JsonObject root = JsonParser.parseReader(new FileReader(spec)).getAsJsonObject();
    for (JsonElement e : root.getAsJsonArray("sites")) {
      JsonObject s = e.getAsJsonObject();
      Address a = at(s.get("at").getAsString());
      String kind = s.get("kind").getAsString();
      String name = s.has("name") ? s.get("name").getAsString() : null;
      String comment = s.has("comment") ? s.get("comment").getAsString() : null;
      switch (kind) {
        case "macsbug": {
          int c0 = u8(a);
          boolean ok = c0 >= 0xa0 && printable(c0 & 0x7f);
          StringBuilder nm = new StringBuilder().append((char) (c0 & 0x7f));
          for (int i = 1; i < 8 && ok; i++) { int c = u8(a.add(i)); ok = printable(c); nm.append((char) c); }
          if (!ok) { println("  macsbug " + a + ": not a name"); bad++; break; }
          int lit = (u8(a.add(8)) << 8) | u8(a.add(9));
          if (place(a, macsBugType(), 10, "macsbug"))
            eol(a, "MacsBug name " + nm.toString().trim() + ", " + lit + " literal bytes follow");
          break;
        }
        case "pstring": {
          int n = u8(a);
          boolean ok = n > 0;
          for (int i = 1; i <= n && ok; i++) ok = printable(u8(a.add(i)));
          if (!ok) { println("  pstring " + a + ": not a Pascal string"); bad++; break; }
          if (place(a, new ArrayDataType(CharDataType.dataType, n + 1, 1), n + 1, "pstring")) padAfter(a.add(n + 1));
          break;
        }
        case "pad": {
          if (u8(a) != 0) { println("  pad " + a + ": not zero"); bad++; break; }
          if (place(a, UnsignedCharDataType.dataType, 1, "pad")) eol(a, "pad");
          break;
        }
        case "set": {
          if (place(a, new ArrayDataType(ByteDataType.dataType, 2, 1), 2, "set")) { label(a, name); eol(a, comment); }
          break;
        }
        case "struct":
        case "bytes": {
          DataType dt = named(s.get("type").getAsString());
          if (dt == null) { println("  " + a + ": unknown type " + s.get("type")); bad++; break; }
          if (place(a, dt, dt.getLength(), kind)) { label(a, name); eol(a, comment); }
          break;
        }
        case "dead": {
          Instruction ins = getInstructionAt(a);
          if (ins == null || getFunctionContaining(a) != null) { println("  dead " + a + ": not a stray instruction"); bad++; break; }
          if (!dry) setPreComment(a, comment);
          done++;
          break;
        }
        default:
          println("  " + a + ": unknown kind " + kind); bad++;
      }
    }
    println("WG_CODE_GAPS " + (dry ? "checked" : "applied") + "=" + done + " bad=" + bad);
  }
}
