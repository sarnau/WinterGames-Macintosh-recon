// Type the data that lives inside CODE segments, and make functions of orphan code.
// - Pascal strings: every undefined run in a code segment that parses as length-prefixed
//   printable strings becomes char[len+1] data (length byte included).
// - Named tables and records (sound driver, skating move graph, mini-map path, ...).
// - Orphan code that is entered indirectly (VBL tasks) becomes functions.
// - Labels inside the assembly heads of CODE 7 and CODE 8 (move-graph records, frame and
//   transition lists, branch targets), read from tools/reasm_specs/code7.json and code8.json,
//   the specs of docs/source/FigureSkatingHead.a and BobsledHead.a. A spec label is skipped
//   where a function starts or the address already carries that name; the others are added
//   as secondary labels, so names like skateMoveGraph stay primary.
//@category WinterGames
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.data.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.mem.*;
import ghidra.program.model.symbol.*;
import com.google.gson.*;
import java.io.*;

public class WGCodeData extends GhidraScript {
  Listing l;

  Address at(int seg, int off) { return toAddr(((long) seg << 16) + off); }

  void data(int seg, int off, DataType t, String name, String comment) throws Exception {
    Address a = at(seg, off);
    l.clearCodeUnits(a, a.add(t.getLength() - 1), false);
    l.createData(a, t);
    if (name != null) createLabel(a, name, true, SourceType.USER_DEFINED);
    if (comment != null) setPlateComment(a, comment);
  }

  File projectDir() {   // the copy run_ghidra_script runs lives in ~/ghidra_scripts
    return new File(currentProgram.getExecutablePath()).getParentFile().getParentFile().getParentFile();
  }

  /** Secondary labels from a reasm spec (keys are hex offsets in CODE seg). */
  int specLabels(int seg) throws Exception {
    File f = new File(projectDir(), "tools/reasm_specs/code" + seg + ".json");
    JsonObject labels = JsonParser.parseReader(new FileReader(f)).getAsJsonObject()
        .getAsJsonObject("labels");
    SymbolTable st = currentProgram.getSymbolTable();
    int n = 0;
    for (String k : labels.keySet()) {
      Address a = at(seg, Integer.parseInt(k, 16));
      String name = labels.get(k).getAsString();
      if (getFunctionAt(a) != null || st.getSymbol(name, a, null) != null) continue;
      createLabel(a, name, false, SourceType.USER_DEFINED);
      n++;
    }
    return n;
  }

  DataType bytes(int n) { return new ArrayDataType(ByteDataType.dataType, n, 1); }

  /** A /WinterGames struct from globals_spec.py when WGApplyGlobals has created it, else n bytes. */
  DataType typed(String name, int n) {
    DataType t = currentProgram.getDataTypeManager().getDataType("/WinterGames/" + name);
    return t != null && t.getLength() == n ? t : bytes(n);
  }

  void func(int seg, int off, String name, String comment) throws Exception {
    Address a = at(seg, off);
    if (l.getInstructionAt(a) == null) new DisassembleCommand(a, null, true).applyTo(currentProgram, monitor);
    Function f = getFunctionAt(a);
    if (f == null) f = createFunction(a, name);
    else f.setName(name, SourceType.USER_DEFINED);
    if (f != null && comment != null) f.setComment(comment);
  }

  boolean printable(byte[] b) {
    for (byte x : b) if (x < 32 || x > 126) return false;
    return true;
  }

  int pascalStrings() throws Exception {
    Memory mem = currentProgram.getMemory();
    int n = 0;
    for (MemoryBlock blk : mem.getBlocks()) {
      long s0 = blk.getStart().getOffset();
      if (!blk.isExecute() || s0 < 0x10000 || s0 >= 0x200000) continue;
      Address a = blk.getStart();
      while (a.compareTo(blk.getEnd()) < 0) {
        CodeUnit cu = l.getCodeUnitAt(a);
        boolean free = cu instanceof Data && (!((Data) cu).isDefined()
            || ((Data) cu).getDataType() instanceof Undefined
            || ((Data) cu).getDataType() instanceof PascalString255DataType);   // retype an earlier run's strings
        if (!free) { a = (cu == null ? a : cu.getMaxAddress()).next(); continue; }
        int len = mem.getByte(a) & 0xff;
        if (len >= 2 && a.add(len).compareTo(blk.getEnd()) <= 0) {
          byte[] b = new byte[len];
          mem.getBytes(a.add(1), b);
          boolean clear = true;
          for (int i = 1; i <= len; i++) {
            CodeUnit c = l.getCodeUnitAt(a.add(i));
            if (c instanceof Instruction) { clear = false; break; }
            if (c instanceof Data && ((Data) c).isDefined() && !(((Data) c).getDataType() instanceof Undefined)
                && !(((Data) c).getDataType() instanceof PascalString255DataType) && c.getAddress().compareTo(a) > 0) { clear = false; break; }
          }
          if (clear && printable(b)) {
            l.clearCodeUnits(a, a.add(len), false);
            // fixed-size char[len+1] (length byte included): the decompiler cannot handle the
            // dynamic PascalString255 type when code indexes into the string
            l.createData(a, new ArrayDataType(CharDataType.dataType, len + 1, 1));
            n++;
            a = a.add(len + 1);
            continue;
          }
        }
        a = a.next();
      }
    }
    return n;
  }

  public void run() throws Exception {
    l = currentProgram.getListing();
    DataTypeManager dtm = currentProgram.getDataTypeManager();

    // ---- orphan code entered indirectly
    func(1, 0x72a, "FlipVBLTask", "VBL task installed by InstallFlipVBL: if flipRequest is set, clears it, "
        + "toggles shownPage and switches the VIA page-select bit (vBufA bit 6)");

    // ---- CODE 3 sound driver data
    data(3, 0x14e, typed("SoundDriverState", 0x76), "soundDriverState", "Sound driver state: VBL task record (VBLTask at +0, "
        + "vblAddr +6) and the Sound Driver parameter block / free-form synth buffer header used by "
        + "StartSoundDriver, StopSound and the VBL engine");
    data(3, 0x4c, UnsignedCharDataType.dataType, "soundEmptyStream",
        "Empty sound stream (end marker): StopSound points the channel here");
    data(3, 0x2fa, new ArrayDataType(ShortDataType.dataType, 16, 2), "soundOpTable",
        "Sound VBL engine: per-command code offsets (-0x66 = unused)");
    data(3, 0x460, new ArrayDataType(bytes(64), 4, 64), "soundWaveforms",
        "Four 64-sample 8-bit waveforms (0x80 = silence) for the four-tone synthesizer");
    data(3, 0x560, new ArrayDataType(DWordDataType.dataType, 24, 4), "soundFreqTable",
        "Note table: 24 16.16 fixed-point phase increments (two octaves, semitone steps)");
    data(3, 0x5c0, typed("SoundChannel", 0x34), "soundChannelState", "Sound engine channel state (current SndT entry, "
        + "pointers, counters) shared by PlaySound, StopSound and the VBL engine");

    // ---- CODE 7 skating move graph (decoded by tools/skate_moves.py, docs/events.md §3)
    data(7, 0x24, bytes(0x59e - 0x24), "skateMoveGraph", "Figure/Free Skating move graph: 14-byte move "
        + "records, 8-byte transitions and (sprite,ticks) frame lists. Decoded by tools/skate_moves.py; "
        + "see docs/events.md 'Move-graph format'");

    // ---- CODE 3 sound VBL engine (installed as a VBL task at 3:0xce; four-tone path at 0x1c4)
    func(3, 0x3d0, "SynthWaveTone", "Sound engine: renders one VBL's worth of a channel into the sound buffer (SoundBase+80, "
        + "370 bytes, every other byte) from its 64-byte waveform, phase-accumulating by D1; volume mask D6b");
    func(3, 0x41a, "SynthNoise", "Sound engine: like SynthWaveTone but a 16-bit LFSR noise generator (feedback 0x1D87)");
    func(3, 0x258, "SoundVBLTask", "Sound VBL task: per tick steps the current SndT command list (notes via NoteToRate, "
        + "commands via soundOpTable), then calls the channel's synth routine (chan+32)");
    Function vbl = getFunctionAt(at(3, 0x258));
    Instruction disp = l.getInstructionAt(at(3, 0x2f8));          // jmp (a1) through soundOpTable
    if (vbl != null && disp != null) {
      java.util.LinkedHashSet<Address> tg = new java.util.LinkedHashSet<>();
      for (int c = 0; c < 16; c++) tg.add(at(3, 0x2fa + getShort(at(3, 0x2fa + 2 * c))));
      for (Address t : tg) {
        if (l.getInstructionAt(t) == null) {
          l.clearCodeUnits(t, t, false);
          new DisassembleCommand(t, null, true).applyTo(currentProgram, monitor);
        }
        if (getReferencesFrom(disp.getAddress()).length == 0 || java.util.Arrays.stream(getReferencesFrom(disp.getAddress())).noneMatch(r -> r.getToAddress().equals(t)))
          currentProgram.getReferenceManager().addMemoryReference(disp.getAddress(), t, RefType.COMPUTED_JUMP, SourceType.USER_DEFINED, 0);
      }
      ghidra.app.cmd.function.CreateFunctionCmd.fixupFunctionBody(currentProgram, vbl, monitor);
      new ghidra.program.model.pcode.JumpTable(disp.getAddress(), new java.util.ArrayList<>(tg), true, 0).writeOverride(vbl);
      setEOLComment(disp.getAddress(), "sound command dispatch: soundOpTable (3:0x2fa) offsets from 3:0x2fa; -0x66 = end of list (0x294)");
    }

    // ---- CODE 5: "SpriteSetHelper2" at 5:0x13c was a bogus function starting mid-loop in MaxFrameBufSize
    // (a linear sweep read the 'SPat' constant at 5:0xc4 as BSR.S 0x13c); MaxFrameBufSize owns 0x118-0x17b
    Function bogus5 = getFunctionAt(at(5, 0x13c));
    if (bogus5 != null) removeFunction(bogus5);
    for (Symbol sy : currentProgram.getSymbolTable().getSymbols(at(5, 0x13c)))
      if (sy.getSymbolType() == SymbolType.LABEL && sy.getName().equals("SpriteSetHelper2")) sy.delete();
    Function mfb = getFunctionAt(at(5, 0x118));
    if (mfb != null) ghidra.app.cmd.function.CreateFunctionCmd.fixupFunctionBody(currentProgram, mfb, monitor);

    // ---- CODE 8 mini-map variables (reached with LEA (0,PC); Ghidra had made a function of them)
    Function bogus = getFunctionAt(at(8, 0));
    if (bogus != null) removeFunction(bogus);
    StructureDataType mm = new StructureDataType(new CategoryPath("/WinterGames"), "MiniMapVars", 0);
    mm.add(PointerDataType.dataType, 4, "pathPtr", "next record in miniMapPath");
    mm.add(ShortDataType.dataType, 2, "x", "dot position, 7 fraction bits");
    mm.add(ShortDataType.dataType, 2, "y", null);
    mm.add(ShortDataType.dataType, 2, "dx", "per-step delta (straight) or curve centre");
    mm.add(ShortDataType.dataType, 2, "dy", null);
    mm.add(bytes(4), 4, "unused_c", null);
    mm.add(ShortDataType.dataType, 2, "curveFactor", null);
    mm.add(ByteDataType.dataType, 1, "curved", "nonzero: rotate instead of add");
    mm.add(ByteDataType.dataType, 1, "pad", null);
    DataType mmt = currentProgram.getDataTypeManager().addDataType(mm, DataTypeConflictHandler.REPLACE_HANDLER);
    data(8, 0, mmt, "miniMapVars", "Bobsled mini-map plotter variables (code-space, written by "
        + "MiniMapResetPath/MiniMapStartSegment/MiniMapPlotAndStep)");

    // ---- CODE 8 mini-map path, CODE 14 key table
    data(8, 0xfe, bytes(0x98), "miniMapPath", "Bobsled mini-map path: straight/curve segments read by "
        + "MiniMapStartSegment (start point, steps, curve centre and angular step)");
    data(14, 0x32e, bytes(12), "hotDogKeyTable", "Pascal set ['A','C','D','E','Q','Z']: the keys whose key-up HotDogReadKeys counts as a stunt release (tested at 14:0x028a)");

    int sl = specLabels(7) + specLabels(8);
    println("WG_CODE_DATA spec_labels=" + sl);

    int ps = pascalStrings();
    println("WG_CODE_DATA pascal_strings=" + ps);
  }
}
