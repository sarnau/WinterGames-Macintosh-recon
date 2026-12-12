{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - the "See World Records" screen: CODE 22
  (338 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_22.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_22.c). It is meant to compile
  to the same control flow, order of evaluation and memory accesses. It was put through
  the game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D- $R- $X-; tools/make_unit_test.py): both routines come out byte-for-byte the game's, apart from the
  fields the linker fills in. Same conventions as the other files in this folder (see Results.pas for the compiler model, RecordsFile.pas for CODE 20).

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 199 lines
  compiled without errors, 2 of 2 routines identical with no allowance, and the object
  file byte for byte the same as the first run's. The routines fill all 334 bytes of CODE
  22.

  State 4. SetState calls EnterWorldRecords and RunState calls RunWorldRecords.

  What is original, because the machine code fixes it:
    - the procedures, every constant and the order of statements;
    - GetResource's type is pushed as a 4-byte value from the literal pool
      (`movel pc@(0x74)`); SetCursor's Cursor (68 bytes) is a value parameter passed by
      address;
    - UnloadSeg(@CloseRecordsFile) takes the address of its jump-table entry (`lea a5@(898)`);
    - FOR event := 8 TO 13 with a byte variable (`addqb`, `cmpib #13`);
    - the address of recs[event] is stored in a frame slot (A6-184) in each pass and never
      used: a WITH recs[event] whose body uses no field. The compiler keeps that WITH's
      address in the frame; a pointer variable assigned the same address would be put
      in A4. LINK 184 = row 2 + event 2 (D6, D7) + recs 168 + r 8 + the WITH 4, in that
      order.
  What is ours: the local names and the comments.

  Conventions: addresses are CODE 22 offsets. Literal pools: 0x66 'World Records',
  0x74 'SndT'; 0x14a 'OK'.
  ============================================================================================ }

{ ---- declared elsewhere, shown for reference ------------------------------------------------ }
(*
CONST ST_SEQUENCER = 1;  SND_RECORDS = 19;
VAR   sndTable: Handle;  screenPort: GrafPort;  white: Pattern;  watchCursor: Cursor;
      { A5-334, -314, -954, -88 }
*)

{ ------------------------------------------------------------------------------------------
  EnterWorldRecords, 22:0x0000. Draw the empty panel and its title; show the watch while the
  file is read. Frame: r A6-8.
  ------------------------------------------------------------------------------------------ }
PROCEDURE EnterWorldRecords;
VAR
  r: Rect;
BEGIN
  sndTable := GetResource('SndT', 100);                     { 0x10 }
  SetSoundTable(sndTable);                                  { 0x18 }
  SetPort(@screenPort);                                     { 0x22 }
  SetRect(r, 40, 40, 467, 245);                             { 0x38 }
  FillRect(r, white);                                       { 0x42 }
  FrameRect(r);                                             { 0x48 }
  MoveTo(200, 60);                                          { 0x52 }
  DrawString('World Records');                              { 0x58 }
  InitCursor;                                               { 0x5a }
  SetCursor(watchCursor)                                    { 0x60 }
END;

{ ------------------------------------------------------------------------------------------
  RunWorldRecords, 22:0x0078. Read the file, list the six records with the records tune,
  draw an OK button and wait for a click or key. Frame: WITH temp A6-184, r A6-180,
  recs A6-172. D6 = row, D7 = event.
  ------------------------------------------------------------------------------------------ }
PROCEDURE RunWorldRecords;
VAR
  row: INTEGER;            { D6 }
  event: -128..127;        { D7 }
  recs: RecordsFile;       { A6-172 }
  r: Rect;                 { A6-180 }
BEGIN
  OpenRecordsFile(@recs);                                   { 0x86 }
  CloseRecordsFile(@recs, FALSE);                           { 0x92: read only }
  UnloadSeg(@CloseRecordsFile);                             { 0x9c: CODE 20 }
  PlaySound(SND_RECORDS);                                   { 0xa2: loops }
  row := 0;                                                 { 0xa6 }
  FOR event := 8 TO 13 DO                                   { 0xa8 }
    WITH recs[event] DO                                     { 0xbc: address at A6-184,
                                                              no field is used }
    BEGIN
      MoveTo(55, row * 20 + 100);                           { 0xd0 }
      DrawRecordLine(recs, event);                          { 0xd8 }
      row := row + 1                                        { 0xdc }
    END;
  SetRect(r, 150, 220, 200, 240);                           { 0xfa }
  FrameRoundRect(r, 8, 8);                                  { 0x108 }
  MoveTo(168, 234);                                         { 0x112 }
  DrawString('OK');                                         { 0x118: only a picture of a
                                                              button: any click or key will do }
  InitCursor;                                               { 0x11a }
  WaitTicksOrInput(TRUE, 0);                                { 0x122: 0 = no time limit }
  StopSound;                                                { 0x126 }
  HUnlock(sndTable);                                        { 0x12e }
  HPurge(sndTable);                                         { 0x136 }
  SetState(ST_SEQUENCER)                                    { 0x13e }
END;
