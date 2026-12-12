// Report, per CODE segment, the bytes that are not part of a function or typed data:
// undefined bytes, instructions outside every function, and defined data. Read-only.
// Pass "list" to print every gap with its bytes and the code units around it.
// A run of stray instructions whose first one has a pre-comment starting "Unreachable" counts as
// explained dead code (WGCodeGaps.java writes those comments), not as insnOutsideFn.
//@category WinterGames
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.mem.*;
import java.util.*;

public class WGCoverage extends GhidraScript {
  public void run() throws Exception {
    Listing l = currentProgram.getListing();
    boolean list = getScriptArgs().length > 0 && getScriptArgs()[0].equals("list");
    long tU = 0, tI = 0, tD = 0, tAll = 0, tDead = 0;
    for (MemoryBlock b : currentProgram.getMemory().getBlocks()) {
      if (!b.isExecute() || b.getStart().getOffset() < 0x10000 || b.getStart().getOffset() >= 0x200000) continue;
      long seg = b.getStart().getOffset() >> 16;
      AddressSet body = new AddressSet();
      for (Function f : currentProgram.getFunctionManager().getFunctions(new AddressSet(b.getStart(), b.getEnd()), true)) body.add(f.getBody());
      long undef = 0, insOut = 0, data = 0, dead = 0, runLen = 0;
      List<String> ranges = new ArrayList<>();
      Address a = b.getStart(), rs = null;
      String kind = null;
      while (a != null && a.compareTo(b.getEnd()) <= 0) {
        CodeUnit cu = l.getCodeUnitAt(a);
        if (cu == null) { a = a.next(); continue; }
        String k;
        if (cu instanceof Instruction) k = body.contains(a) ? null : "insn";
        else if (((Data) cu).isDefined()) k = "data";
        else k = "undef";
        int len = cu.getLength();
        if ("undef".equals(k)) undef += len; else if ("data".equals(k)) data += len;
        if (!Objects.equals(k, kind)) {
          if ("insn".equals(kind)) { if (isDead(rs)) { dead += runLen; kind = "dead"; } else insOut += runLen; }
          runLen = 0;
          if (kind != null && !kind.equals("data") && !kind.equals("dead")) {
            ranges.add(kind + " " + Long.toHexString(rs.getOffset() & 0xffff) + "-" + Long.toHexString(a.getOffset() - 1 & 0xffff));
            if (list) detail(seg, kind, rs, a.previous());
          }
          rs = a; kind = k;
        }
        if ("insn".equals(k)) runLen += len;
        a = cu.getMaxAddress().next();
      }
      if ("insn".equals(kind)) { if (isDead(rs)) { dead += runLen; kind = "dead"; } else insOut += runLen; }
      if (kind != null && !kind.equals("data") && !kind.equals("dead")) {
        ranges.add(kind + " " + Long.toHexString(rs.getOffset() & 0xffff) + "-" + Long.toHexString(b.getEnd().getOffset() & 0xffff));
        if (list) detail(seg, kind, rs, b.getEnd());
      }
      tU += undef; tI += insOut; tD += data; tDead += dead; tAll += b.getSize();
      println("CODE " + seg + " size=" + b.getSize() + " undef=" + undef + " insnOutsideFn=" + insOut + " deadCode=" + dead + " data=" + data
          + (ranges.isEmpty() ? "" : "  " + String.join(", ", ranges.subList(0, Math.min(12, ranges.size()))) + (ranges.size() > 12 ? " …" : "")));
    }
    println("WG_COVERAGE total=" + tAll + " undef=" + tU + " insnOutsideFn=" + tI + " deadCode=" + tDead + " data=" + tD);
  }

  String where(CodeUnit cu) {
    if (cu == null) return "-";
    Function f = getFunctionContaining(cu.getAddress());
    String fn = f != null ? f.getName() : (cu instanceof Data && ((Data) cu).isDefined() ? "data:" + ((Data) cu).getDataType().getName() : "?");
    return fn + " " + Long.toHexString(cu.getAddress().getOffset() & 0xffff) + " " + cu.toString();
  }

  void detail(long seg, String kind, Address s, Address e) throws Exception {
    int n = (int) (e.getOffset() - s.getOffset() + 1);
    byte[] bs = new byte[Math.min(n, 48)];
    currentProgram.getMemory().getBytes(s, bs);
    StringBuilder h = new StringBuilder();
    for (byte x : bs) h.append(String.format("%02x", x & 0xff));
    Listing l = currentProgram.getListing();
    println(String.format("GAP %d:%04x-%04x %s n=%d bytes=%s%s | before: %s | after: %s", seg, s.getOffset() & 0xffff, e.getOffset() & 0xffff,
        kind, n, h, n > 48 ? "…" : "", where(l.getCodeUnitBefore(s)), where(l.getCodeUnitAfter(e))));
  }

  boolean isDead(Address a) {
    String c = currentProgram.getListing().getComment(CommentType.PRE, a);
    return c != null && c.startsWith("Unreachable");
  }
}
