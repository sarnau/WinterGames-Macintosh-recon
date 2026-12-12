{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - the World Records file: CODE 20 (684 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_20.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_20.c). It is meant to compile
  to the same control flow, order of evaluation and memory accesses. It was put through
  the game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D- $R- $X-; tools/make_unit_test.py, test unit RecFile): all four routines come out
  byte-for-byte the game's, apart from the fields the linker fills in and the TST.B
  V3.76 adds before copying a value parameter, which the game's compiler never has. Same
  conventions as the other files in this folder (see Results.pas for the compiler model).

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 233 lines
  compiled without errors, 4 of 4 routines identical (2 with the TST.B allowance), and the
  object file byte for byte the same as the first run's. The routines fill all 680 bytes
  of CODE 20.

  Jump table: CloseRecordsFile, OpenRecordsFile, DrawRecordLine. Callers: CODE 21
  (CheckWorldRecords) and CODE 22 (RunWorldRecords). The file is 168 bytes: six 28-byte
  records (score, name, country), indexed by event state - 8 (docs/events.md §6).

  What is original, because the machine code fixes it:
    - the procedures, every constant and the order of statements. Every File Manager result
      goes into D7 (err); only GetFInfo's is tested;
    - parameters: a value parameter larger than 4 bytes is passed by address, like a VAR
      one (`pea`), and the callee copies it into its frame: DrawRecordLine copies the whole
      168-byte RecordsFile (0x17a) and DrawStringInField its Str255 (0x13a). A value
      parameter copied into a register (A3 = buf, D7 = event) is not counted by LINK;
    - the clearing loop: FOR i := 0 TO count, inclusive, so it clears 169 bytes
      (0xb2-0xc8; see the latent bug below). The limit is the low word of count (A6-4),
      copied to a limit temp (A6-30);
    - the CASE in DrawRecordLine: a jump table indexed by event - 8 (0x19e), arms in the
      order 9, 8, 11, 13, 10, 12 (the literal pool runs in reverse of that order); no
      OTHERWISE. String constants are assigned by copying the literal's own size;
    - LINK sizes, in declaration order (register variables keep a frame slot):
      CloseRecordsFile 6 = err 2 + count 4; OpenRecordsFile 30 = err 2 + count 4 + info
      16 + i 2 + p 4 + the FOR limit 2; DrawRecordLine 428 = recs 168 (the copy) + pt 4 +
      title 256;
    - OpenRecordsFile's buf is a pointer to the RecordsFile: the two time records are set
      with MOVE.L #...,28(A3) and 140(A3), buf^[9].score and buf^[13].score (the callers
      pass @recs, which fits any pointer type).
  Latent bug: the extra cleared byte lies past the 168-byte buffer. In both callers it is
  an unused frame slot (CODE 21 A6-14, CODE 22 A6-4), so it has no effect
  (docs/original_bugs.md 2.9).
  What is ours: the names except those in docs/symbols.json, and the comments.

  Conventions: addresses are CODE 20 offsets. Literal pools: 0x124 'World Records',
  0x132 '????' (creator and type); 0x266 the six event names.
  ============================================================================================ }

{ ---- declared elsewhere, shown for reference ------------------------------------------------ }
(*
CONST fsFromStart = 1;
TYPE  WorldRecord = RECORD score: LongInt; name: Str19; country: Str3 END;   { 28 bytes }
      RecordsFile = ARRAY [8..13] OF WorldRecord;           { 8 Hot Dog, 9 Biathlon,
                                                              10 Figure, 11 Ski Jump,
                                                              12 Free, 13 Bobsled }
      RecordsPtr  = ^RecordsFile;
VAR   recordsRefNum: INTEGER;                               { A5-502 }
{ File Manager glue in CODE 1: FSOpen 0x15e, FSRead 0x1b4, FSWrite 0x1b8, FSClose 0x198,
  GetFInfo 0x200, FlushVol 0x25e, Create 0x280, FSDelete 0x2c4, SetFPos 0x2ea }
PROCEDURE DrawScore(value: LongInt; kind: SignedByte; h, v: INTEGER);    { CODE 4:0x532 }
*)

{ ------------------------------------------------------------------------------------------
  CloseRecordsFile, 20:0x0000. Write the buffer back if asked, close, and flush the volume.
  Frame: count A6-6. D7 = err.
  ------------------------------------------------------------------------------------------ }
PROCEDURE CloseRecordsFile(buf: Ptr; write: BOOLEAN);
VAR
  err: OSErr;              { D7 }
  count: LongInt;          { A6-6 }
BEGIN
  IF write THEN                                             { 0x6 }
  BEGIN
    err := SetFPos(recordsRefNum, fsFromStart, 0);          { 0x18 }
    count := 168;                                           { 0x1e }
    err := FSWrite(recordsRefNum, count, buf)               { 0x34 }
  END;
  err := FSClose(recordsRefNum);                            { 0x40 }
  IF write THEN                                             { 0x46 }
    err := FlushVol(NIL, 0)                                 { 0x52 }
END;

{ ------------------------------------------------------------------------------------------
  OpenRecordsFile, 20:0x0062. Open the file and read it into buf; the caller closes it. If
  GetFInfo fails, the file is created first with the two time records at 99:59.9 and every
  other record 0. Frame: info A6-22, count A6-6, FOR limit A6-30. D6 = i, D7 = err;
  A3 = buf, A4 = p.
  ------------------------------------------------------------------------------------------ }
PROCEDURE OpenRecordsFile(buf: RecordsPtr);
VAR
  err: OSErr;              { D7 }
  count: LongInt;          { A6-6 }
  info: FInfo;             { A6-22 }
  i: INTEGER;              { D6 }
  p: Ptr;                  { A4 }
BEGIN
  err := GetFInfo('World Records', 0, info);                { 0x7a }
  count := 168;                                             { 0x80 }
  IF err <> 0 THEN                                          { 0x88 }
  BEGIN
    err := FSDelete('World Records', 0);                    { 0x94 }
    err := Create('World Records', 0, '????', '????');      { 0xaa }
    p := Ptr(buf);                                          { 0xb0 }
    FOR i := 0 TO count DO                                  { 0xb2: 169 bytes, one too many }
    BEGIN
      p^ := 0;                                              { 0xbc }
      p := POINTER(ORD(p) + 1)                              { 0xbe }
    END;
    { the time records, Biathlon (+28) and Bobsled (+140): $00633B09 = 99:59.9 }
    buf^[9].score := $00633B09;                             { 0xca }
    buf^[13].score := $00633B09;                            { 0xd2 }
    err := FSOpen('World Records', 0, recordsRefNum);       { 0xe6 }
    CloseRecordsFile(Ptr(buf), TRUE)                        { 0xf2: write it, close it }
  END;
  err := FSOpen('World Records', 0, recordsRefNum);         { 0x102 }
  err := FSRead(recordsRefNum, count, Ptr(buf))             { 0x114 }
END;

{ ------------------------------------------------------------------------------------------
  DrawStringInField, 20:0x0136. Draw s at the pen and move the pen on to the next field,
  fieldWidth pixels from where s started. Frame: s A6-256, gap A6-258.
  ------------------------------------------------------------------------------------------ }
PROCEDURE DrawStringInField(s: Str255; fieldWidth: INTEGER);
VAR
  gap: INTEGER;
BEGIN
  gap := fieldWidth - StringWidth(s);                       { 0x158 }
  DrawString(s);                                            { 0x160 }
  Move(gap, 0)                                              { 0x168 }
END;

{ ------------------------------------------------------------------------------------------
  DrawRecordLine, 20:0x0172. One line of the records table at the pen: event, name,
  country, score. Frame: recs A6-168 (the copied parameter), pt A6-172, title A6-428.
  D7 = event; A4 = WITH recs[event].
  ------------------------------------------------------------------------------------------ }
PROCEDURE DrawRecordLine(recs: RecordsFile; event: SignedByte);
VAR
  pt: Point;               { A6-172 }
  title: Str255;           { A6-428 }
BEGIN
  CASE event OF                                             { 0x190 }
     9: title := 'Biathlon';                                { 0x1b2 }
     8: title := 'Hot Dog';                                 { 0x1c2 }
    11: title := 'Ski Jump';                                { 0x1d0 }
    13: title := 'Bobsled';                                 { 0x1e0 }
    10: title := 'Figure Skating';                          { 0x1ee }
    12: title := 'Free Skating'                             { 0x200 }
  END;
  WITH recs[event] DO                                       { 0x21c: A4 }
  BEGIN
    DrawStringInField(title, 100);                          { 0x228 }
    DrawStringInField(name, 160);                           { 0x234 }
    DrawStringInField(country, 90);                         { 0x240 }
    GetPen(pt);                                             { 0x248 }
    DrawScore(score, event, pt.h, pt.v)                     { 0x256 }
  END
END;
