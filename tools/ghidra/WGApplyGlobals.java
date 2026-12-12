// Name and type the application globals below A5 from docs/globals.json.
// Creates structs/unions under /WinterGames, clears the auto-created data in the A5 range,
// then lays down typed data with a primary label and an EOL comment at A5+off.
//@category WinterGames
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.data.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import com.google.gson.*;
import java.io.*;
import java.util.*;

public class WGApplyGlobals extends GhidraScript {

  /** Project folder: the program was imported from <project>/extracted/ghidra/WinterGames.elf.
   *  (run_ghidra_script runs a copy in ~/ghidra_scripts, so script-relative paths do not work.) */
  File projectDir() {
    File elf = new File(currentProgram.getExecutablePath());
    return elf.getParentFile().getParentFile().getParentFile();
  }
  static final long A5 = 0x200000L;
  DataTypeManager dtm;
  CategoryPath cat = new CategoryPath("/WinterGames");
  Map<String, DataType> made = new HashMap<>();

  DataType lookupType(String n) {
    if (made.containsKey(n)) return made.get(n);
    for (String p : new String[]{"/WinterGames/", "/Macintosh/Toolbox/", "/Macintosh/"}) {
      DataType d = dtm.getDataType(p + n);
      if (d != null) return d;
    }
    return null;
  }

  DataType type(String e) {
    e = e.trim();
    if (e.endsWith("]")) {
      int b = e.lastIndexOf('[');
      int n = Integer.parseInt(e.substring(b + 1, e.length() - 1));
      DataType el = type(e.substring(0, b));
      return new ArrayDataType(el, n, el.getLength(), dtm);
    }
    if (e.endsWith("*")) return new PointerDataType(type(e.substring(0, e.length() - 1)), 4, dtm);
    switch (e) {
      case "char": return CharDataType.dataType;
      case "schar": return SignedByteDataType.dataType;
      case "uchar": return UnsignedCharDataType.dataType;
      case "short": return ShortDataType.dataType;
      case "ushort": return UnsignedShortDataType.dataType;
      case "long": return LongDataType.dataType;
      case "ulong": return UnsignedLongDataType.dataType;
      case "bool": return lookupType("Boolean");
    }
    DataType d = lookupType(e);
    if (d == null) throw new IllegalArgumentException("unknown type " + e);
    return d;
  }

  public void run() throws Exception {
    dtm = currentProgram.getDataTypeManager();
    File in = new File(projectDir(), "docs/globals.json");
    String[] args = getScriptArgs();
    if (args.length > 0) in = new File(args[0]);
    JsonObject root = JsonParser.parseReader(new FileReader(in)).getAsJsonObject();

    if (lookupType("Fixed") == null)
      made.put("Fixed", dtm.addDataType(new TypedefDataType(cat, "Fixed", LongDataType.dataType, dtm), DataTypeConflictHandler.REPLACE_HANDLER));

    // structs and unions, in file order (later ones may use earlier ones)
    int nTypes = 0;
    for (Map.Entry<String, JsonElement> e : root.getAsJsonObject("types").entrySet()) {
      JsonObject t = e.getValue().getAsJsonObject();
      String kind = t.get("kind").getAsString();
      DataType dt;
      if (kind.equals("enum")) {
        EnumDataType en = new EnumDataType(cat, e.getKey(), t.get("size").getAsInt(), dtm);
        for (Map.Entry<String, JsonElement> v : t.getAsJsonObject("values").entrySet())
          en.add(v.getKey(), v.getValue().getAsLong());
        dt = en;
      } else if (kind.equals("union")) {
        UnionDataType u = new UnionDataType(cat, e.getKey(), dtm);
        for (JsonElement me : t.getAsJsonArray("members")) {
          JsonArray m = me.getAsJsonArray();
          u.add(type(m.get(1).getAsString()), m.get(0).getAsString(), m.size() > 2 ? m.get(2).getAsString() : null);
        }
        dt = u;
      } else {
        StructureDataType s = new StructureDataType(cat, e.getKey(), t.get("size").getAsInt(), dtm);
        for (JsonElement fe : t.getAsJsonArray("fields")) {
          JsonArray f = fe.getAsJsonArray();
          DataType ft = type(f.get(1).getAsString());
          s.replaceAtOffset(f.get(0).getAsInt(), ft, ft.getLength(), f.get(2).getAsString(),
              f.size() > 3 && !f.get(3).isJsonNull() ? f.get(3).getAsString() : null);
        }
        dt = s;
      }
      if (t.has("comment")) dt.setDescription(t.get("comment").getAsString());
      made.put(e.getKey(), dtm.addDataType(dt, DataTypeConflictHandler.REPLACE_HANDLER));
      nTypes++;
    }

    // globals
    Listing lst = currentProgram.getListing();
    SymbolTable st = currentProgram.getSymbolTable();
    long lo = Long.MAX_VALUE;
    JsonArray gs = root.getAsJsonArray("globals");
    for (JsonElement ge : gs) lo = Math.min(lo, ge.getAsJsonArray().get(0).getAsLong());
    lst.clearCodeUnits(toAddr(A5 + lo), toAddr(A5 - 1), false);
    int n = 0;
    for (JsonElement ge : gs) {
      JsonArray g = ge.getAsJsonArray();
      Address a = toAddr(A5 + g.get(0).getAsLong());
      DataType t = type(g.get(1).getAsString());
      String name = g.get(2).getAsString();
      lst.clearCodeUnits(a, a.add(t.getLength() - 1), false);
      lst.createData(a, t);
      for (Symbol s : st.getSymbols(a))
        if (s.getSource() != SourceType.IMPORTED && !s.getName().equals(name)) s.delete();
      Symbol s = st.createLabel(a, name, SourceType.USER_DEFINED);
      s.setPrimary();
      if (g.size() > 3 && !g.get(3).isJsonNull()) lst.setComment(a, CommentType.EOL, "A5" + g.get(0).getAsLong() + ": " + g.get(3).getAsString());
      n++;
    }
    println("WG_GLOBALS types=" + nTypes + " globals=" + n);
  }
}
