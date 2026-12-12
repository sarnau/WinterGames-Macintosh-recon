{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - results, world records and medals: CODE 21
  (1914 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_21.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_21.c). It is meant to compile
  to the same control flow, order of evaluation and memory accesses. It was put through
  the game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D- $R- $X-; tools/make_unit_test.py, test unit Results): all three routines come out
  byte-for-byte the game's, apart from the fields the linker fills in and one
  register-save difference: V3.76 uses D3 as scratch without saving it, the game's code
  generator saves it. Companion of the event files in this folder, same conventions.

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 341 lines
  compiled without errors, 3 of 3 routines identical (2 with the saved D3), and the object
  file byte for byte the same as the first run's. The routines fill all 1914 bytes of CODE
  21.

  Three entry points through the jump table: CheckWorldRecords (state 5, after an event),
  ComputeMedalStandings (state 14, after the last event), and RunResultsDialog (shown in
  both states by RunState).

  What is original, because the machine code fixes it:
    - the procedures, their calling order, every constant, global and field accessed, and
      the order of statements;
    - which variables live in registers and which in the frame. Some frame slots are the
      compiler's own: the limit of a FOR loop whose bound is not a constant (A6-186,
      A6-4, A6-1630), the 256-byte result of a string FUNCTION (A6-1886, FormatScore) and
      the results of %_CAT (A6-1116, -1372, -1628). The LINK size counts register
      variables and these temps (ComputeMedalStandings 4 = limit 2 + D7 2); D3 is a
      compiler temporary in the packed-array arithmetic, not a variable;
    - FOR loops with a variable bound end with `addqw #1; bvs` (overflow exit) and compare
      against the limit temp at the bottom;
    - WITH statements: the compiler loads the record address into A3/A4 once;
    - set membership: `x IN [...]` is a range check and a BTST into a set constant in the
      literal pool. The two sets differ: CheckWorldRecords uses [8, 10..12] (byte $1D at
      0x1b6), RunResultsDialog [8, 10..12, 14] ($5D at 0x772), where 14 is the final
      standings (points, higher is better);
    - packed arrays: medals is a PACKED ARRAY [0..2] OF 0..15 (two per byte, the low
      nibble first). Even a constant index is computed at run time (`moveq #0,d0; ...`):
      index expressions are not folded;
    - a string FUNCTION result is copied out with a 64-long loop; a Str19 or Str3 is
      assigned to a Str255 by copying its own size (20 bytes, 4 bytes);
    - AND/OR of BOOLEAN variables (no comparisons) is evaluated in full with AND.B/OR.B,
      without an early stop (0x378). Comparisons usually stop early with Scc, but not
      always: Animation.pas GetListEntry evaluates `(i > last) OR (i < 0)` in full;
    - GOTO: in RunResultsDialog the wait loop is left by a branch past its own end (0x70e);
      a structured exit would test Button in the loop condition. It is written
      BEGIN GOTO 1; END: the empty statement after the GOTO keeps the compiler from
      folding `BEQ over; BRA 1` into one BNE, which it does for a plain THEN GOTO 1;
    - the order of the declarations: locals are placed from the top of the frame down in
      declaration order, the names of one list in reverse, and register variables keep a
      slot of their own; registers are handed out in source order (D4 first when there
      are four). CheckWorldRecords has one byte at A6-183 that no code uses;
    - the operands of the wait loop: deadline > TickCount. The compiler evaluates the
      right operand first, so TickCount is called before deadline is loaded (0x6fa), and
      item := j + base loads base first (0x4f4).
  Reconstruction choices, each confirmed by the byte-identical recompile:
    - which register variable is which where the code reuses one: D6 holds "higher is
      better" and then "this row is used"; A6-54 is the loop index and then ModalDialog's
      itemHit. Lisa Pascal gives each variable its own location, so the source reused the
      variables.
  What is ours: every name (CODE 21 has no MacsBug names), the type and constant names,
  and the comments.

  Conventions
    Addresses are CODE 21 offsets. Globals are A5-relative (see docs/globals.md). Literal
    pools lie in the reverse order of use: 0x1a4 'New World Record', 0x1b6 the set, 0x1b8
    'SndT'; 0x268 'SndT'; 0x764 eight spaces, 0x76e 'PICT', 0x772 the set, 0x774 'Flags'.
  ============================================================================================ }

{ ---- declared elsewhere (shared units / main program), shown for reference ------------------ }
(*
CONST
  ST_SEQUENCER = 1;  ST_FINAL = 14;
  SND_RECORD = 18;  SND_FINAL = 21;
  DLOG_RESULTS = 777;
  everyEvent = -1;

TYPE
  LongWords   = RECORD CASE INTEGER OF
                  0: (all: LongInt);
                  2: (b0, b1, b2, b3: -128..127)           { b3 = the low byte }
                END;
  PlayerRec   = RECORD                                     { 36 bytes }
                  best, score: LongWords;                  { +0, +4 }
                  name: Str19;                             { +8 }
                  country: Str3;                           { +28 }
                  flag: -128..127;                         { +32: PICT 300+flag, anthem flag-1 }
                  pad: -128..127;
                  medals: PACKED ARRAY [0..2] OF 0..15     { +34: gold, silver, bronze }
                END;
  WorldRecord = RECORD score: LongInt; name: Str19; country: Str3 END;   { 28 bytes }
  RecordsFile = ARRAY [8..13] OF WorldRecord;              { by event state }
  RankEntry   = RECORD player: INTEGER; score: LongInt END;   { 6 bytes }

VAR  { A5 globals used here }
  players: ARRAY [1..8] OF PlayerRec;   numPlayers: 1..8;
  gameState, lastEvent: 0..14;   showResults: BOOLEAN;
  curDialog: DialogPtr;   overlayRefNum: INTEGER;   sndTable: Handle;
  screenPort: GrafPort;
*)

{ ------------------------------------------------------------------------------------------
  CheckWorldRecords, 21:0x0000 - called by SetState for state 5. Make the better attempt
  each player's result, check it against the event's world record, and announce and save
  a new one. Frame: higher A6-184, recs A6-182, r A6-8; FOR limit A6-186. D4 = setRecord,
  D5 = better, D6 = holder, D7 = p; A4 = WITH players[p], A3 = WITH players[holder].
  ------------------------------------------------------------------------------------------ }
PROCEDURE CheckWorldRecords;
VAR
  r: Rect;                      { A6-8 }
  setRecord, better: BOOLEAN;   { D4, D5 }
  holder, p: INTEGER;           { D6, D7 }
  recs: RecordsFile;            { A6-182 }
  unused: -128..127;            { A6-183: in the frame, never used }
  higher: BOOLEAN;              { A6-184 }
BEGIN
  sndTable := GetResource('SndT', 100);                     { 0x12 }
  SetSoundTable(sndTable);                                  { 0x1c }
  higher := lastEvent IN [8, 10..12];                       { 0x20: judged events; set at
                                                              0x1b6 }
  showResults := FALSE;                                     { 0x48 }
  SetPort(@screenPort);                                     { 0x52 }
  OpenRecordsFile(@recs);                                   { 0x5a }
  holder := 0;                                              { 0x5e }
  FOR p := 1 TO numPlayers DO                               { 0x60 }
    WITH players[p] DO                                      { 0x7a: A4 }
    BEGIN
      better := best.all > score.all;                       { 0x84 }
      IF better = higher THEN                               { 0x8a: the better attempt; for
                                                              times also on a tie }
        score := best;                                      { 0x90 }
      better := score.all > recs[lastEvent].score;          { 0xaa }
      IF better = higher THEN                               { 0xb0: for times score <=
                                                              record: a tie takes it }
      BEGIN
        holder := p;                                        { 0xb6 }
        WITH players[holder] DO                             { 0xc2: A3 }
        BEGIN
          recs[lastEvent].score := score.all;               { 0xd4 }
          recs[lastEvent].name := name;                     { 0xf2: 5 longs }
          recs[lastEvent].country := country                { 0x106 }
        END
      END
    END;
  setRecord := FALSE;                                       { 0x118 }
  IF holder <> 0 THEN                                       { 0x11a }
  BEGIN
    setRecord := TRUE;                                      { 0x11e }
    PlaySound(SND_RECORD);                                  { 0x124 }
    SetRect(r, 40, 70, 467, 170);                           { 0x13c }
    FillRect(r, white);                                     { 0x146 }
    FrameRect(r);                                           { 0x14c }
    MoveTo(180, 90);                                        { 0x156 }
    DrawString('New World Record');                         { 0x15c }
    MoveTo(60, 130);                                        { 0x166 }
    DrawRecordLine(recs, lastEvent)                         { 0x170: value parameter, `pea`;
                                                              the callee copies it }
  END;
  IF setRecord THEN                                         { 0x174 }
    WaitTicksOrInput(TRUE, 600);                            { 0x180 }
  StopSound;                                                { 0x184 }
  CloseRecordsFile(@recs, setRecord);                       { 0x190: rewritten if set }
  UnloadSeg(@CloseRecordsFile)                              { 0x19a: CODE 20 }
END;

{ ------------------------------------------------------------------------------------------
  ComputeMedalStandings, 21:0x01bc - called by SetState for state 14. Each player's result
  becomes 5 x gold + 3 x silver + bronze. FOR limit A6-4; D3 = compiler temporary, D7 = p;
  A4 = WITH players[p].
  ------------------------------------------------------------------------------------------ }
PROCEDURE ComputeMedalStandings;
VAR
  p: INTEGER;                { D7 }
BEGIN
  sndTable := GetResource('SndT', 100);                     { 0x1ce }
  SetSoundTable(sndTable);                                  { 0x1d8 }
  lastEvent := ST_FINAL;                                    { 0x1dc }
  FOR p := 1 TO numPlayers DO                               { 0x1e2 }
    WITH players[p] DO                                      { 0x1fa: A4 }
    BEGIN
      best.all := 0;                                        { 0x1fe }
      score.all := 0;                                       { 0x200 }
      score.b3 := medals[0] * 5 + medals[1] * 3 + medals[2] { 0x252: the low byte; at most
                                                              6 x 5 = 30 }
    END
END;

{ ------------------------------------------------------------------------------------------
  RunResultsDialog, 21:0x026c - called by RunState in states 5 and 14. Rank the players,
  award the medals (state 5), fill DLOG 777 (three podium flags, eight rows of score, name,
  country and the G, S, B and points counts separated by eight spaces), wait, play the
  winner's anthem, and run the dialog.
  Frame: rank A6-48 (origin A6-54), i A6-54, base A6-50, x A6-62, y A6-58, greater A6-64,
  less A6-65, tmp A6-72, box A6-88, itemType A6-80, itemHandle A6-78, s A6-856, a A6-600,
  b A6-344, deadline A6-860; compiler temps below. D4 = item, D5 = m (a byte), D6 = test,
  D7 = j; A4 = WITH.
  ------------------------------------------------------------------------------------------ }
PROCEDURE RunResultsDialog;
LABEL 1;
VAR
  rank: ARRAY [1..8] OF RankEntry;   { A6-48 }
  i, item, base: INTEGER;    { A6-54, D4, A6-50 }
  x, y: LongInt;             { A6-62, A6-58 }
  m: -128..127;              { D5 }
  less, greater: BOOLEAN;    { A6-65, A6-64 }
  test: BOOLEAN;             { D6 }
  tmp: RankEntry;            { A6-72 }
  j: INTEGER;                { D7 }
  itemHandle: Handle;        { A6-78 }
  itemType: INTEGER;         { A6-80 }
  box: Rect;                 { A6-88 }
  s, a, b: Str255;           { A6-856, A6-600, A6-344 }
  deadline: LongInt;         { A6-860 }
BEGIN
  overlayRefNum := OpenResFile('Flags');                    { 0x27a }
  FlushEvents(everyEvent, 0);                               { 0x288: INLINE $201F,$A032 }
  OpenGameDialog(DLOG_RESULTS, TRUE);                       { 0x292 }
  test := lastEvent IN [8, 10..12, 14];                     { 0x296: higher is better }
  deadline := 0;                                            { 0x2bc }
  IF gameState = ST_FINAL THEN                              { 0x2c0 }
  BEGIN
    PlaySound(SND_FINAL);                                   { 0x2cc }
    deadline := TickCount + 600                             { 0x2dc }
  END;
  FOR i := 1 TO 8 DO                                        { 0x2e0: all eight slots }
    WITH rank[i] DO                                         { 0x2f0: A4 }
    BEGIN
      score := players[i].score.all;                        { 0x300 }
      player := i                                           { 0x306 }
    END;
  IF numPlayers > 1 THEN                                    { 0x316 }
    FOR i := numPlayers DOWNTO 2 DO                         { 0x320 }
      FOR j := 1 TO i - 1 DO                                { 0x32e: limit temp A6-1630 }
      BEGIN
        x := rank[i].score;                                 { 0x346 }
        y := rank[j].score;                                 { 0x352 }
        less := x < y;                                      { 0x364 }
        greater := x > y;                                   { 0x374 }
        IF (test AND greater) OR (NOT test AND less) THEN   { 0x378: AND.B/OR.B, in full }
        BEGIN                                               { not a stable sort: ties do not
                                                              keep player order,
                                                              original_bugs.md 1.7 }
          tmp := rank[i];                                   { 0x39e }
          rank[i] := rank[j];                               { 0x3b8 }
          rank[j] := tmp                                    { 0x3ca }
        END
      END;
  IF gameState <> ST_FINAL THEN                             { 0x3e6 }
    FOR m := 0 TO 2 DO                                      { 0x3ee }
      WITH players[rank[m + 1].player] DO                   { 0x408: A4 }
        medals[m] := medals[m] + 1;                         { 0x444: 4 bits, wraps at 16 }
  FOR i := 1 TO 8 DO                                        { 0x44e }
    WITH players[rank[i].player] DO                         { 0x46c: A4 }
    BEGIN
      test := numPlayers >= i;                              { 0x47e: this row is used }
      IF i <= 3 THEN                                        { 0x480: the podium flags }
      BEGIN
        item := i + 5;                                      { 0x48e: items 6..8 }
        GetDItem(curDialog, item, itemType, itemHandle, box);   { 0x4a2 }
        IF test THEN                                        { 0x4a4 }
          itemHandle := GetResource('PICT', flag + 300)     { 0x4bc }
        ELSE
          OffsetRect(box, 1000, 0);                         { 0x4cc: off the window }
        SetDItem(curDialog, item, itemType, itemHandle, box)    { 0x4e0 }
      END;
      base := i * 4 + 5;                                    { 0x4ea: items 9..40 }
      FOR j := 0 TO 3 DO                                    { 0x4ee }
      BEGIN
        item := j + base;                                   { 0x4fa }
        GetDItem(curDialog, item, itemType, itemHandle, box);   { 0x50e }
        IF NOT test THEN                                    { 0x510 }
        BEGIN
          OffsetRect(box, 1000, 0);                         { 0x522 }
          SetDItem(curDialog, item, itemType, itemHandle, box)  { 0x536 }
        END
        ELSE
        BEGIN
          GetIText(itemHandle, s);                          { 0x544 }
          CASE j OF                                         { 0x546: no OTHERWISE }
            0: s := FormatScore(score, lastEvent);          { 0x566: result temp A6-1886 }
            1: s := name;                                   { 0x586 }
            2: s := country;                                { 0x590 }
            3: BEGIN
                 NumToString(medals[0], a);                 { 0x5b8 }
                 NumToString(medals[1], s);                 { 0x5da }
                 b := CONCAT(a, '        ', s);             { 0x5f2, copied 0x600 }
                 NumToString(medals[2], s);                 { 0x624 }
                 a := CONCAT(b, '        ', s);             { 0x63c, copied 0x64a }
                 NumToString(medals[0] * 5 + medals[1] * 3 + medals[2], b);   { 0x6a6 }
                 s := CONCAT(a, '        ', b)              { 0x6be, copied 0x6cc }
               END
          END;
          SetIText(itemHandle, s)                           { 0x6da }
        END
      END
    END;
  ShowWindow(curDialog);                                    { 0x6f8 }
  WHILE deadline > TickCount DO                             { 0x6fa: state 14 only; deadline
                                                              is 0 in state 5 }
    IF Button THEN BEGIN GOTO 1; END;                       { 0x708 }
1:
  PlaySound(players[rank[1].player].flag - 1);              { 0x728: the winner's anthem, in
                                                              both states }
  ModalDialog(NIL, i);                                      { 0x732: itemHit in i }
  DisposDialog(curDialog);                                  { 0x738 }
  CloseResFile(overlayRefNum);                              { 0x73e }
  StopSound;                                                { 0x740 }
  HUnlock(sndTable);                                        { 0x748 }
  HPurge(sndTable);                                         { 0x750 }
  SetState(ST_SEQUENCER)                                    { 0x758 }
END;
