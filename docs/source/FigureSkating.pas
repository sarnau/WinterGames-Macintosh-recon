{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - Figure Skating and Free Skating: CODE 7 (4888 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_7.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_7.c). It is meant to compile to
  the same control flow, order of evaluation and memory accesses. It was put through the
  game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D+ $R- $X- $SC+; tools/make_unit_test.py --names, split over two slots): all 16 routines
  come out byte-for-byte the game's, MacsBug names included, apart from the fields the
  linker fills in. None of them needs either code-generator allowance (no TST.B, no D3).
  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 702 lines
  compiled without errors, 16 of 16 routines identical, and the object file byte for byte
  the same as the first run's. With FigureSkatingHead.a for 0x000-0x59d, all 4888 bytes
  of CODE 7 now come from source. Companion of HotDog.pas, SkiJump.pas, Biathlon.pas and
  Bobsled.pas.

  What the compiler showed:
    - $D+: this is the one segment compiled with it. That is why it kept its MacsBug names,
      and with $D+ the routine lengths and names come out as in the game;
    - UNOFFS takes `VAR p: UNIV Ptr`: a plain `VAR p: Ptr` refuses the typed pointers
      passed to it (frameList, transPtr, curMove, nextMove);
    - a WITH on a global gets an address register only when it shares its nesting level
      with a WITH that needs one (a pointer, or a field reached through an outer WITH),
      and only in a routine that has register variables. So SHOWMAN has
      `WITH player, motion` (A4 = player.motion, player itself is not loaded), SETPTRS
      `WITH curMove^, player, motion` (A4 = curMove^, A3 = player.motion), and PREACTION
      and DOTIMER run inside `WITH ev.skating DO`, so that `WITH player` (PREACTION) and
      `WITH clock` sit at one level, whose register both use;
    - `IF n < 0 THEN GOTO 1` compiles to a direct `blt`; the game's `bge over; bra` is
      `IF n < 0 THEN BEGIN GOTO 1 END` (SCORING);
    - the right operand is evaluated first: `pressed >= limit`, `d = dir`,
      `prev = queueFrame`, `nextClockTick <= TickCount`, `base < floor`;
    - locals are laid out from the top of the frame down in declaration order, register
      variables included (a byte register variable takes one byte), but the names of one
      list (`srcA, dstA, srcB, dstB`) from the last up. PREACTION has 2 bytes no code uses.

  This segment is the only one that kept its MacsBug names: each routine is followed by its
  name (8 characters, the first with bit 7 set) and the size of its literal pool. So the
  PROCEDURE NAMES HERE ARE THE DEVELOPER'S OWN. MacsBug cuts names to 8 characters;
  PREACTIO and ACTIONLO are written out here as PREACTION and ACTIONLOOP; the compiler writes
  only the first 8 characters, so the rest of each name is ours. The Ghidra name of each routine is given in its header.

  What is original, because the machine code fixes it:
    - the procedures, their parameters, results and calling order; all are at the outer
      level (no static links). They appear here in code order, which is taken to be the
      source order; SETPTRS and SHOWMAN are called before they are defined and are
      declared FORWARD (a FORWARD declaration emits no code);
    - every constant, every global and field accessed, and the order of statements;
    - which variables live in registers and which in the frame;
    - WITH statements: the compiler loads the record address into A3/A4 once. Where a field is addressed absolutely inside a WITH, the source named
      it in full (`player.motion` in SHOWMAN and SETPTRS, `ev.skating.clock.all` in DOTIMER);
      see above for when a WITH on a global loads a register at all;
    - AND/OR versus nested IFs: AND/OR evaluate into a byte with Scc and stop early once
      the first operand decides; ANDI.W #1 follows when a BOOLEAN variable is ORed in
      (SHOWMAN 0x878); nested IFs are plain branches;
    - the address operator: `@x` is computed into A0 and pushed (`lea ...,a0; movel a0`),
      where a VAR parameter, or a value parameter larger than 4 bytes, is pushed with PEA
      (the callee copies the latter: CODE 20 DrawRecordLine copies its 168-byte record).
      DrawSprite is assembly, so whether its BitMap is VAR or value cannot be told; it is
      written as a plain argument, as for CopyBits. That tells `StuffHex(@table, ...)` and
      `UNOFFS(@field, ...)` apart from the PEA arguments;
    - the move graph: its records are reached with `lea pc@(record)`, which is how the
      compiler takes the address of a procedure. The graph (0x24-0x59d) was therefore
      assembled with labels, which the Pascal code declares as EXTERNAL procedures and uses
      with @. UNOFFS (0x0) is assembly too (MOVEM of the parameters, PC-relative LEA);
    - GOTO: in SHOWMAN a branch out of the WHILE to the statement after it (0xa9e), in
      SETPTRS a branch back to the start of the procedure (0xef6), and in SCORING two
      loops left from the middle (0x10d0, 0x1126). No structured statement compiles to
      these;
    - EXIT(proc): a test that branches over a lone `bra` to the procedure end (GETJOY
      0xc66, DOTIMER 0x1204, SCORING 0x1070). In CHECKJ0 both branches of the inner IF end
      in a `bra` to the end, which leaves the loop: EXIT as well;
    - the compiler threads branches: a branch that would land on another branch goes to
      its target directly (CHECKJ0 0xc0e, SEQUENCE 0x1008), but not through the
      back-branch of a WHILE (SEQUENCE 0x100e stops at 0x1034);
  Reconstruction choices, each confirmed by the byte-identical recompile:
    - the order of CASE arms (code order). In GETJOY it is
      Q W E A S D Z X C, the keyboard layout;
    - the order of operands where the code evaluates the right one first: a byte operand
      that has to be extended is loaded before the word it is added to or subtracted from
      (SHOWMAN 0x8ba-0x8f2), and TickCount is called before the global it is compared with
      (DOTIMER 0x1208, ACTIONLOOP 0x12ae);
    - GameObject.motion (see Biathlon.pas): GetVEIN copies 56 bytes;
    - the extent of ev: globals.md shows that A5-842..-807 (Ghidra's players[0]) is really
      the tail of the event area, so endTick (A5-812) and frame (A5-807) are declared as
      fields of SkatingVars here.
  What is ours: the names of variables, types, constants and move-graph labels, and the
  comments.

  Conventions
    Addresses are CODE 7 offsets. Globals are A5-relative (see docs/globals.md). BAND /
    BOR / BSR / BSL are the inline bit operations of Lisa/MPW Pascal (AND.L / OR.L / LSR.L /
    LSL.L on operands loaded without sign extension: `clrl d0; moveb x,d0`). The author
    uses BAND(x, $FF) to read a signed byte as 0..255. Literal pools lie in the reverse
    order of use (ISKATE: 0x636 'VEIN', 0x63a hex, 0x64c 'Skate.pic', 0x656 'SndT',
    0x65a 'Skate').
  ============================================================================================ }

{ ---- declared elsewhere (shared units / main program), shown for reference ------------------ }
(*
CONST
  ST_FIGURESKATE = 10;  ST_FREESKATE = 12;        { gameState }
  FMT_CLOCK = 9;                                   { DrawScore kind 'M:SS.t' }
  OVL_SKATE = 600;  SND_START = 2;                 { SndT 600 'Skate'; 601 = Free Skating music }
  keyDown = 3;  keyUp = 4;  cmdKey = $100;  charCodeMask = $FF;

TYPE
  Fix16      = RECORD CASE INTEGER OF 0: (all: LongInt); 1: (int, frac: INTEGER) END;
  LongWords  = RECORD CASE INTEGER OF
                 0: (all: LongInt);
                 1: (hi, lo: INTEGER);
                 2: (b0, mins, secs, tenths: -128..127)               { a time or a clock }
               END;
  VeinAxis   = RECORD accel, vel, vmin, vmax, pos, pmin, pmax: Fix16 END;
  Motion     = RECORD x, y: VeinAxis END;          { 56 bytes: GetVEIN, MoveActor }
  GameObject = RECORD motion: Motion; saveUnder: ARRAY [0..1] OF Ptr; anim: AnimState END;
  SpriteRectRec = RECORD colsMinus1, rowsMinus1, patternRow: INTEGER; screenAddr: Ptr END;
  PlayerRec  = RECORD best, score: LongWords; ... END;               { 36 bytes; score.tenths
                                                                       (+7) = the mark 0..58 }
  SkateFrameStep  = RECORD sprite, ticks: -128..127 END;             { sprite -1 ends a list }
  SkateFrames     = ARRAY [0..99] OF SkateFrameStep;                 { bounds ours }
  SkateTransition = RECORD
                      dir, minFrame, maxFrame, queueFrame: -128..127; { dir -1 ends the list;
                                                                        maxFrame exclusive;
                                                                        queueFrame -1 = now }
                      target: INTEGER;                               { offset from 0x24 }
                      startFrame, pad: -128..127
                    END;
  SkateMove       = RECORD                                           { 14 bytes }
                      frameListOff, transListOff: INTEGER;           { offsets from 0x24 }
                      vein, targetSpeed, category, penalty,
                      action, reqRevs: -128..127;
                      nextMoveOff: INTEGER;
                      nextStartFrame, pad: -128..127
                    END;

  SkatingVars = RECORD                                                { ev.skating, A5-942 }
                  lastMotionTick:  LongInt;                           { -942 }
                  nextClockTick:   LongInt;                           { -938 }
                  transPtr:        ^SkateTransition;                  { -934 }
                  frameList:       ^SkateFrames;                      { -930 }
                  curMove:         ^SkateMove;                        { -926 }
                  nextMove:        ^SkateMove;                        { -922 }
                  clock:           LongWords;                         { -918; counts down }
                  unused1:         INTEGER;                           { -914 }
                  reqRevs, nextStartFrame, revCount, targetSpeed,
                  queueFrame, falls, stumbles, curCategory,
                  elemCount, landPressTime, airTicks,
                  unused2:         -128..127;                         { -912 .. -901 }
                  elements:        ARRAY [0..39] OF -128..127;        { -900; categories done }
                  landThreshold:   ARRAY [0..7] OF -128..127;         { -860; by category }
                  keyCur, keyPrev: -128..127;                         { -852, -851: dir | $10 }
                  lastSprite:      ARRAY [0..1] OF -128..127;         { -850; per page }
                  scrollSpeed:     -128..127;                         { -848 }
                  timeUp:          BOOLEAN;                           { -847 }
                  spriteScratch:   SpriteRectRec;                     { -846; written, never read }
                  unused3:         ARRAY [0..11] OF INTEGER;          { -836 }
                  endTick:         LongInt;                           { -812 }
                  unused4:         -128..127;                         { -808 }
                  frame:           -128..127                          { -807; into frameList^ }
                END;

VAR  { A5 globals used here }
  player: GameObject;            { A5-416: the skater; y = height above the ice in a jump }
  spriteSet: SpinHandle;   sndTable: Handle;   gameState: 0..14;
  ev: RECORD CASE INTEGER OF ... 10: (skating: SkatingVars) ... END;
  players: ARRAY [1..8] OF PlayerRec;   curPlayer: 1..8;    eventDone: BOOLEAN;
  flipRequest, shownPage: BOOLEAN;   nextFrameTick: LongInt;   theEvent: EventRecord;
  screenPort, altPort: GrafPort;   backPort, frontPort: GrafPtr;
  { QuickDraw globals: white A5-954, screenBits.bounds A5-1062 }
*)

{ ---- assembly in this segment --------------------------------------------------------------- }
PROCEDURE UNOFFS(offPtr: Ptr; VAR p: UNIV Ptr); EXTERNAL;   { 0x0: p := @Rec024 + offPtr^ }

{ Labels in the move graph (0x24-0x59d), used only with @. The names are ours. UNOFFS and the
  move graph are in FigureSkatingHead.a, which re-assembles to the bytes 0x000-0x59d
  (tools/make_skate_spec.py, then tools/reasm.py tools/reasm_specs/code7.json ... --verify). }
PROCEDURE Rec024; EXTERNAL;    { standing pose; the base of every offset }
PROCEDURE Rec3EA; EXTERNAL;    { stumbled spin exit, camel-spin unwind (frames as 0x404) }
PROCEDURE Rec4AE; EXTERNAL;    { stumbled spin exit, sit-spin unwind (frames as 0x4c8) }
PROCEDURE Rec524; EXTERNAL;    { landing without a key press: then the fall at 0x104 }
PROCEDURE Rec536; EXTERNAL;    { backward-take-off jump, stumbled landing }
PROCEDURE Rec54A; EXTERNAL;    { backward-take-off jump, clean landing }
PROCEDURE Rec578; EXTERNAL;    { forward-take-off jump, clean landing }
PROCEDURE Rec586; EXTERNAL;    { forward-take-off jump, stumbled landing }

{$SC+}
{ ------------------------------------------------------------------------------------------
  ISKATE, 0x059e (Ghidra SkateInit) - called by SetState for both skating states.
  D7 = i; A4 = h (a register variable: counted in LINK -6 with D7).
  ------------------------------------------------------------------------------------------ }
PROCEDURE ISKATE;
VAR
  i: INTEGER;                { D7 }
  h: Handle;                 { A4 }
BEGIN
  OpenEventOverlay(OVL_SKATE, FALSE, 'Skate');              { 0x5b0 }
  IF gameState = ST_FREESKATE THEN                          { 0x5b4 }
  BEGIN
    ReleaseResource(sndTable);                              { 0x5c0 }
    sndTable := GetResource('SndT', 601);                   { 0x5cc: the Free Skating music }
    SetSoundTable(sndTable)                                 { 0x5d6 }
  END;
  LoadPicFile('Skate.pic');                                 { 0x5de }
  SetDeskPattern(white);                                    { 0x5e6 }
  StuffHex(@ev.skating.landThreshold, '0000005C7A507400');  { 0x5f4: categories 3..6 }
  FOR i := 0 TO 4 DO                                        { 0x5f6 }
    h := GetResource('VEIN', i * 3 + 600);                  { 0x60c: preload 600, 603 .. 612;
                                                              h is not used }
  ev.skating.lastSprite[0] := -1;                           { 0x618 }
  ev.skating.lastSprite[1] := -1
END;

{ ------------------------------------------------------------------------------------------
  SHOWTIME, 0x0660 (Ghidra SkateDrawClock) - the clock, drawn on the back page and copied
  to the front page. Frame: r A6-8, WITH temp A6-12.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SHOWTIME;
VAR
  r: Rect;
BEGIN
  SetPort(backPort);                                        { 0x668 }
  SetRect(r, 350, 301, 414, 310);                           { 0x67e }
  FillRect(r, white);                                       { 0x688 }
  DrawScore(ev.skating.clock.all, FMT_CLOCK, 350, 310);     { 0x69a }
  WITH backPort^ DO                                         { 0x69e: temp in the frame }
    CopyBits(portBits, frontPort^.portBits, r, r, srcCopy, NIL)    { 0x6c2 }
END;

{ ------------------------------------------------------------------------------------------
  PREACTION, 0x06d2 (MacsBug PREACTIO; Ghidra SkateSetupRun) - before each performance.
  D7 = i; A4 = WITH temp.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SETPTRS; FORWARD;                                 { 0x0dd0 }
PROCEDURE SHOWMAN; FORWARD;                                 { 0x0812 }

PROCEDURE PREACTION;
VAR
  i: INTEGER;                { D7 }
  unused: INTEGER;           { frame room no code uses }
BEGIN
  WITH ev.skating DO
  BEGIN
  IF ev.skating.lastSprite[0] <> -1 THEN                    { 0x6da: not the first player }
    WITH player DO                                          { 0x6e2: A4 }
    BEGIN
      FillPatternBlock(saveUnder[0]);                       { 0x6ea }
      FillPatternBlock(saveUnder[1])                        { 0x6f2 }
    END;
  CopyAltPageToScreen;                                      { 0x6f6 }
  FOR i := 0 TO 39 DO                                       { 0x6fa }
    ev.skating.elements[i] := 0;
  ev.skating.lastSprite[0] := -1;                           { 0x70e }
  ev.skating.lastSprite[1] := -1;
  GetVEIN(player.motion, 600);                              { 0x722: flat, no jump }
  ev.skating.frame := 0;                                    { 0x726 }
  ev.skating.scrollSpeed := 0;
  ev.skating.curCategory := 0;                              { 0x72e }
  ev.skating.elemCount := 0;
  ev.skating.falls := 0;                                    { 0x736 }
  ev.skating.stumbles := 0;
  ev.skating.keyCur := 0;                                   { 0x73e }
  ev.skating.keyPrev := 0;
  nextFrameTick := TickCount + 20;                          { 0x750 }
  ev.skating.curMove := @Rec024;                            { 0x758 }
  SETPTRS;                                                  { 0x75c }
  WITH clock DO                                             { 0x760: A4 }
  BEGIN
    secs := 0;                                              { 0x764 }
    tenths := 0;
    IF gameState = ST_FREESKATE THEN                        { 0x76c }
      mins := 2                                             { 0x774: 2:00.0 }
    ELSE
      mins := 1                                             { 0x77c: 1:00.0 }
  END;
  ev.skating.timeUp := FALSE;                               { 0x782 }
  SHOWTIME;                                                 { 0x786 }
  SHOWMAN;                                                  { 0x78a }
  WaitForStart;                                             { 0x78e }
  PlaySound(SND_START);                                     { 0x796 }
  ev.skating.lastMotionTick := TickCount;                   { 0x79e }
  ev.skating.nextClockTick := ev.skating.lastMotionTick + 6 { 0x7a8 }
  END
END;

{ ------------------------------------------------------------------------------------------
  FINSKATE, 0x07be (Ghidra SkateCleanup) - called by TSKATE only. D7 = i, A4 = h.
  ------------------------------------------------------------------------------------------ }
PROCEDURE FINSKATE;
VAR
  i: INTEGER;                { D7 }
  h: Handle;                 { A4 }
BEGIN
  CloseEventOverlay(400);                                   { 0x7ca: 400, not the 600 opened }
  UnloadSeg(@ShowJudgesScores);                             { 0x7d4: CODE 9 }
  FOR i := 0 TO 4 DO                                        { 0x7d6 }
  BEGIN
    h := GetResource('VEIN', i * 3 + 600);                  { 0x7ec }
    ReleaseResource(h)                                      { 0x7f2 }
  END
END;

{ ------------------------------------------------------------------------------------------
  SHOWMAN, 0x0812 (Ghidra SkateDrawFrame) - adjust the scroll speed, wait for the VBL flip,
  scroll the rink strip on the back page, draw the skater (and the shadow marker while in
  the air) when the sprite changed, then step the jump arc once per elapsed tick.
  Frame: savedPort A6-4, moveFlags A6-6, airborne A6-10, srcA A6-42, dstA A6-34, srcB A6-26,
  dstB A6-18. D4 = now, D5 = slowing (a byte), D6 = sprite (a byte), D7 = page; A4 = WITH.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SHOWMAN;
LABEL 1;
VAR
  savedPort: GrafPtr;
  moveFlags: INTEGER;
  page: INTEGER;             { D7 }
  sprite: -128..127;         { D6 }
  airborne: BOOLEAN;
  srcA, dstA, srcB, dstB: Rect;   { a list is laid out from its last name up: srcA lowest }
  slowing: BOOLEAN;          { D5 }
  now: LongInt;              { D4 }
BEGIN
  slowing := FALSE;                                         { 0x81a }
  IF ev.skating.targetSpeed <> 0 THEN                       { 0x81c }
  BEGIN
    IF ev.skating.scrollSpeed < ev.skating.targetSpeed THEN { 0x822: double up to it }
      ev.skating.scrollSpeed := ev.skating.scrollSpeed + ev.skating.scrollSpeed;   { 0x838 }
    IF ev.skating.scrollSpeed > ev.skating.targetSpeed THEN { 0x83e }
      ev.skating.scrollSpeed := ev.skating.targetSpeed;
    IF ev.skating.scrollSpeed = 0 THEN                      { 0x84e }
      ev.skating.scrollSpeed := 1
  END
  ELSE IF ev.skating.scrollSpeed > 0 THEN                   { 0x85c: target 0: halve }
  BEGIN
    ev.skating.scrollSpeed := BSR(ev.skating.scrollSpeed, 1);   { 0x868 }
    slowing := TRUE                                         { 0x86e: one more scroll at 0 }
  END;
  IF (ev.skating.scrollSpeed > 0) OR slowing THEN           { 0x870: Scc, ANDI.W #1 }
  BEGIN
    srcA := screenBits.bounds;                              { 0x888 }
    srcA.top := 0;                                          { 0x88c: the rink strip, }
    srcA.bottom := 41;                                      { 0x890: rows 0..40 }
    dstA := srcA;                                           { 0x89e }
    srcB := srcA;                                           { 0x8aa }
    dstB := srcA;                                           { 0x8b6 }
    srcA.left := srcA.left + ev.skating.scrollSpeed;        { 0x8c4: shift left by speed }
    dstA.right := dstA.right - ev.skating.scrollSpeed;      { 0x8d4 }
    srcB.right := srcB.left + ev.skating.scrollSpeed;       { 0x8e2: the strip that leaves }
    dstB.left := dstB.right - ev.skating.scrollSpeed        { 0x8f2: comes back on the right }
  END;
  sprite := ev.skating.frameList^[ev.skating.frame].sprite; { 0x902 }
  WHILE flipRequest DO                                      { 0x906: wait for the VBL flip }
    ;
  now := TickCount;                                         { 0x910 }
  GetPort(savedPort);                                       { 0x918 }
  IF shownPage THEN                                         { 0x91a }
  BEGIN
    backPort := @screenPort;  frontPort := @altPort;  page := 0
  END
  ELSE
  BEGIN
    backPort := @altPort;  frontPort := @screenPort;  page := 1
  END;
  SetPort(backPort);                                        { 0x94a }
  IF (ev.skating.scrollSpeed > 0) OR slowing THEN           { 0x94c: Scc, ANDI.W #1 }
  BEGIN
    CopyBits(frontPort^.portBits, backPort^.portBits, srcA, dstA, srcCopy, NIL);   { 0x978 }
    CopyBits(frontPort^.portBits, backPort^.portBits, srcB, dstB, srcCopy, NIL)    { 0x996 }
  END;
  IF sprite <> ev.skating.lastSprite[page] THEN             { 0x99c }
  BEGIN
    airborne := player.motion.y.accel.all <> 0;             { 0x9ac: a jump arc is running }
    IF airborne THEN                                        { 0x9b0 }
      DrawSprite(200, 255, @ev.skating.spriteScratch, GetSpriteFrame(spriteSet, 60)^,
                 backPort^.portBits);                      { 0x9de: the marker on the ice;
                                                              never erased by this record }
    FillPatternBlock(player.saveUnder[page]);               { 0x9ee }
    DrawSprite(player.motion.y.pos.int + 200, 255, player.saveUnder[page],
               GetSpriteFrame(spriteSet, sprite)^, backPort^.portBits);   { 0xa26 }
    IF airborne THEN                                        { 0xa2a }
      sprite := -1;                                         { 0xa30: redraw every frame }
    ev.skating.lastSprite[page] := sprite                   { 0xa36 }
  END;
  flipRequest := TRUE;                                      { 0xa3a }
  SetPort(savedPort);                                       { 0xa44 }
  WITH player, motion DO                                    { 0xa46: A4 = player.motion;
                                                              player itself is not loaded }
    IF y.accel.all <> 0 THEN                                { 0xa4a }
      WHILE now > ev.skating.lastMotionTick DO              { 0xa50: one step per tick }
      BEGIN
        moveFlags := $800;                                  { 0xa56 }
        MoveActor(player.motion, moveFlags);                { 0xa64 }
        ev.skating.lastMotionTick := ev.skating.lastMotionTick + 1;   { 0xa6e }
        ev.skating.airTicks := ev.skating.airTicks + 1;     { 0xa7a }
        IF BAND(moveFlags, 2) = 2 THEN                      { 0xa84: back on the ice }
        BEGIN
          GetVEIN(player.motion, 600);                      { 0xa9a: flat again }
          GOTO 1                                            { 0xa9e }
        END
      END;
1:
  ev.skating.lastMotionTick := now                          { 0xaa2 }
END;

{ ------------------------------------------------------------------------------------------
  CALCJEND, 0x0ab8 (Ghidra SkateChooseJumpLanding) - the landing of a jump, from the air
  time at the land key press. D5 = limit, D6 = pressed, D7 = backward.
  ------------------------------------------------------------------------------------------ }
PROCEDURE CALCJEND;
VAR
  limit, pressed, backward: INTEGER;   { D5, D6, D7 }
BEGIN
  ev.skating.frame := 0;                                    { 0xac0 }
  IF ev.skating.landPressTime = 0 THEN                      { 0xac4: no key pressed }
    ev.skating.curMove := @Rec524                           { 0xace: a fall follows }
  ELSE
  BEGIN
    backward := BAND(ev.skating.curCategory, 1);            { 0xae0: categories 3 and 5 }
    pressed := BAND(ev.skating.landPressTime, $FF);         { 0xaee }
    limit := BAND(ev.skating.landThreshold[ev.skating.curCategory], $FF);   { 0xb06 }
    IF pressed >= limit THEN                                { 0xb08: pressed late enough }
      IF backward = 0 THEN
        ev.skating.curMove := @Rec578                       { 0xb14 }
      ELSE
        ev.skating.curMove := @Rec54A                       { 0xb1e }
    ELSE
      IF backward = 0 THEN                                  { 0xb24 }
        ev.skating.curMove := @Rec586                       { 0xb2c }
      ELSE
        ev.skating.curMove := @Rec536                       { 0xb36 }
  END
END;

{ ------------------------------------------------------------------------------------------
  PROCJUMP, 0x0b4c (Ghidra SkateLatchLandPress) - in the air: the first new key press after
  the first air record stores the air time.
  ------------------------------------------------------------------------------------------ }
PROCEDURE PROCJUMP;
BEGIN
  IF ev.skating.revCount <> 0 THEN                          { 0xb50 }
    IF (ev.skating.landPressTime = 0) AND (BAND(ev.skating.keyPrev, $10) = 0)
       AND (BAND(ev.skating.keyCur, $10) <> 0) THEN         { 0xb56: Scc }
      ev.skating.landPressTime := ev.skating.airTicks;      { 0xb86 }
  ev.skating.keyPrev := ev.skating.keyCur                   { 0xb8c }
END;

{ ------------------------------------------------------------------------------------------
  CHECKJ0, 0x0ba0 (Ghidra SkateApplyTransition) - look up input d in the current move's
  transition list, from the cursor transPtr on; take the first match at once or queue it.
  D7 = d (the value parameter, copied to a register; not counted in LINK 0); A4 = WITH.
  ------------------------------------------------------------------------------------------ }
PROCEDURE CHECKJ0(d: INTEGER);
BEGIN
  d := BAND(d, 15);                                         { 0xbb6: drop the press bit }
  WHILE ev.skating.transPtr^.dir <> -1 DO                   { 0xbb8 }
  BEGIN
    WITH ev.skating.transPtr^ DO                            { 0xbc2: A4 }
      IF (d = dir) AND (minFrame <= ev.skating.frame)
         AND (ev.skating.frame < maxFrame) THEN             { 0xbc6: Scc }
      BEGIN
        IF queueFrame <> -1 THEN                            { 0xbec }
        BEGIN
          UNOFFS(@target, ev.skating.nextMove);             { 0xbfe: queued }
          ev.skating.queueFrame := queueFrame;              { 0xc02 }
          ev.skating.nextStartFrame := startFrame           { 0xc08 }
        END
        ELSE
        BEGIN
          UNOFFS(@target, ev.skating.curMove);              { 0xc1a: at once }
          ev.skating.frame := startFrame;                   { 0xc1e }
          SETPTRS                                           { 0xc24 }
        END;
        EXIT(CHECKJ0)                                       { 0xc0e, 0xc28 }
      END;
    ev.skating.transPtr := POINTER(ORD4(ev.skating.transPtr) + 8)   { 0xc30: the cursor
                                                              stays where the lookup ended }
  END
END;

{ ------------------------------------------------------------------------------------------
  GETJOY, 0x0c4c (Ghidra SkateReadKeys) - the keyboard as a joystick. D6 = key, D7 = dir
  (a byte; LINK -4 = the two register slots).
  ------------------------------------------------------------------------------------------ }
PROCEDURE GETJOY;
VAR
  key: INTEGER;              { D6 }
  dir: -128..127;            { D7 }
BEGIN
  IF NOT GetNextEvent(30, theEvent) THEN                    { 0xc5e: mouse and key events }
    EXIT(GETJOY);
  key := BAND(theEvent.message, charCodeMask);              { 0xc72 }
  IF BAND(theEvent.modifiers, cmdKey) <> 0 THEN             { 0xc7e }
    IF key = 46 THEN                                        { 0xc88: Cmd-. aborts }
      eventDone := TRUE;
  IF eventDone THEN                                         { 0xc94 }
    EXIT(GETJOY);
  CASE theEvent.what OF                                     { 0xc9e: no OTHERWISE }
    keyUp:                                                  { 0xcae }
      ev.skating.keyCur := BAND(ev.skating.keyCur, 15);     { released }
    keyDown:                                                { 0xcc2 }
      BEGIN
        CASE key OF                                         { no OTHERWISE: any other key
                                                              stores the unset D7,
                                                              original_bugs.md 1.4 }
          81, 113 { Q q }: dir := 5;                     { 0xd14 }
          87, 119 { W w }: dir := 1;                     { 0xd18 }
          69, 101 { E e }: dir := 9;                     { 0xd1c }
          65, 97  { A a }: dir := 4;                     { 0xd20 }
          83, 115 { S s }: dir := 4;                     { 0xd24: also left, 3.2 }
          68, 100 { D d }: dir := 8;                     { 0xd28 }
          90, 122 { Z z }: dir := 6;                     { 0xd2c }
          88, 120 { X x }: dir := 2;                     { 0xd30 }
          67, 99  { C c }: dir := 10                     { 0xd34 }
        END;
        ev.skating.keyCur := BOR(dir, 16)                   { 0xd40: pressed }
      END
  END
END;

{ ------------------------------------------------------------------------------------------
  CHECKJOY, 0x0d56 (Ghidra SkateHandleInput) - read the keys and act on a new press.
  ------------------------------------------------------------------------------------------ }
PROCEDURE CHECKJOY;
BEGIN
  GETJOY;                                                   { 0xd5a }
  IF (ev.skating.curCategory >= 3) AND (ev.skating.curCategory <= 6) THEN   { 0xd5e: Scc;
                                                              a jump }
    PROCJUMP                                                { 0xd74 }
  ELSE IF ev.skating.timeUp THEN                            { 0xd7a }
    CHECKJ0(15)                                             { 0xd84: every frame }
  ELSE
  BEGIN
    IF (BAND(ev.skating.keyPrev, $10) = 0) AND (BAND(ev.skating.keyCur, $10) <> 0) THEN
      CHECKJ0(ev.skating.keyCur);                           { 0xd8a: Scc; 0xdb8 }
    ev.skating.keyPrev := ev.skating.keyCur                 { 0xdbc }
  END
END;

{ ------------------------------------------------------------------------------------------
  SETPTRS, 0x0dd0 (Ghidra SkateEnterMove) - enter the move curMove^: start its jump arc,
  set the target speed, count the element and the penalty, run its action, and fetch its
  frame list, transition list and queued successor.
  A4 = WITH curMove^, A3 = WITH player.motion. Declared FORWARD before PREACTION.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SETPTRS;   { FORWARD above: the parameter list is not repeated }
LABEL 1;
BEGIN
1:
  WITH ev.skating.curMove^, player, motion DO               { 0xdd8: A4 = curMove^,
                                                              0xddc: A3 = player.motion }
  BEGIN
    IF (y.accel.all = 0) AND (vein <> 0) THEN        { 0xde0: Scc; no jump running }
      GetVEIN(player.motion, vein + 600);                   { 0xe02: the jump arc }
    ev.skating.targetSpeed := targetSpeed;                  { 0xe06 }
    IF category <> 0 THEN                                   { 0xe0c }
    BEGIN
      ev.skating.curCategory := category;                   { 0xe12 }
      ev.skating.elemCount := ev.skating.elemCount + 1      { 0xe20: started }
    END;
    IF penalty <> 0 THEN                                    { 0xe24 }
      IF penalty = 1 THEN                                   { 0xe2a }
        ev.skating.falls := ev.skating.falls + 1
      ELSE
        ev.skating.stumbles := ev.skating.stumbles + 1;     { 0xe48 }
    CASE action OF                                          { 0xe4c: jump table 0xe68;
                                                              no OTHERWISE }
      0: BEGIN                                              { 0xe74: take-off }
           ev.skating.revCount := 0;
           ev.skating.airTicks := 0;
           ev.skating.landPressTime := 0
         END;
      1: ev.skating.revCount := ev.skating.revCount + 1;    { 0xe84: one more revolution }
      2: BEGIN                                              { 0xe94: element completed }
           ev.skating.elements[ev.skating.elemCount - 1] := ev.skating.curCategory;
           IF (ev.skating.curCategory = 1) OR (ev.skating.curCategory = 2)
              OR (ev.skating.curCategory = 7) THEN          { 0xea6: Scc; a spin }
             IF ev.skating.revCount <> 7 THEN               { 0xec8 }
             BEGIN
               IF BAND(ev.skating.curCategory, 1) = 0 THEN  { 0xed0 }
                 ev.skating.curMove := @Rec3EA              { 0xee0: category 2, the sit
                                                              spin, gets the camel unwind:
                                                              original_bugs.md 1.6 }
               ELSE
                 ev.skating.curMove := @Rec4AE;             { 0xeea: categories 1 and 7 }
               ev.skating.curCategory := 0;                 { 0xef2 }
               GOTO 1                                       { 0xef6: enter the stumble }
             END;
           ev.skating.curCategory := 0                      { 0xefa }
         END;
      3: IF ev.skating.curCategory <> 0 THEN                { 0xf00: element given up }
         BEGIN
           ev.skating.elemCount := ev.skating.elemCount - 1;
           ev.skating.curCategory := 0
         END;
      4: BEGIN                                              { 0xf18: spin combination }
           ev.skating.curCategory := 7;
           ev.skating.revCount := 1
         END;
      5: ev.skating.endTick := TickCount + 30               { 0xf26: final pose }
    END;
    UNOFFS(@frameListOff, ev.skating.frameList);            { 0xf3a: `movel a4` }
    UNOFFS(@transListOff, ev.skating.transPtr);             { 0xf48: a4 + 2 }
    UNOFFS(@nextMoveOff, ev.skating.nextMove);              { 0xf56: a4 + 10 }
    ev.skating.reqRevs := reqRevs;                          { 0xf5a }
    ev.skating.nextStartFrame := nextStartFrame;            { 0xf60 }
    ev.skating.queueFrame := -1                             { 0xf66 }
  END
END;

{ ------------------------------------------------------------------------------------------
  SEQUENCE, 0x0f7e (Ghidra SkateAdvanceFrame) - the next frame of the current move, once
  its time is up; at the end of the list or at the queue frame, the next move.
  D6 = now, D7 = prev.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SEQUENCE;
VAR
  now: LongInt;              { D6 }
  prev: INTEGER;             { D7 }
BEGIN
  now := TickCount;                                         { 0xf8a }
  IF now >= nextFrameTick THEN                              { 0xf8c: `bltw` to the end }
  BEGIN
    prev := ev.skating.frame;                               { 0xf9a }
    ev.skating.frame := ev.skating.frame + 1;               { 0xfa4 }
    WHILE (prev = ev.skating.queueFrame)
          OR (ev.skating.frameList^[ev.skating.frame].sprite = -1) DO   { 0xfa8: Scc }
      IF ev.skating.revCount = ev.skating.reqRevs THEN      { 0xfcc }
        IF (ev.skating.curCategory = 1) OR (ev.skating.curCategory = 2)
           OR (ev.skating.curCategory = 7) THEN             { 0xfd6: Scc; a spin }
        BEGIN
          ev.skating.frame := 1;                            { 0xff8 }
          prev := 1;
          CHECKJ0(5)                                        { 0x1004: in both spin loops
                                                              input 5 is a fall }
        END
        ELSE
          ev.skating.revCount := 0                          { 0x100a }
      ELSE
      BEGIN
        ev.skating.curMove := ev.skating.nextMove;          { 0x1010 }
        ev.skating.frame := ev.skating.nextStartFrame;      { 0x1016 }
        prev := ev.skating.frame;                           { 0x1022 }
        IF ev.skating.nextStartFrame < 0 THEN               { 0x1024: end of a jump }
        BEGIN
          CALCJEND;                                         { 0x102a }
          prev := 99                                        { 0x102e }
        END;
        SETPTRS                                             { 0x1030 }
      END;
    nextFrameTick := now + ev.skating.frameList^[ev.skating.frame].ticks   { 0x104e }
  END
END;

{ ------------------------------------------------------------------------------------------
  SCORING, 0x1064 (Ghidra SkateScore) - the judges' base value from the completed
  elements, then the eight judges (CODE 9). Frame: i A6-2 (also the judges' result),
  count A6-20, figVal A6-28, freeVal A6-36, cap A6-40. D4 = cat, D5 = n, D6 = floor,
  D7 = base.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SCORING;
LABEL 1, 2;
VAR
  i:       INTEGER;
  base:    INTEGER;                                         { D7 }
  count:   ARRAY [0..7] OF INTEGER;                         { times each category scored }
  figVal:  ARRAY [0..7] OF -128..127;                       { points by category }
  freeVal: ARRAY [0..7] OF -128..127;
  floor:   INTEGER;                                         { D6 }
  cap:     INTEGER;
  n:       INTEGER;                                         { D5 }
  cat:     INTEGER;                                         { D4 }
BEGIN
  IF eventDone THEN                                         { 0x106c }
    EXIT(SCORING);
  StuffHex(@figVal, '00070706060B0B0C');                    { 0x1080 }
  StuffHex(@freeVal, '0003030202040405');                   { 0x108c }
  base := 0;                                                { 0x108e }
  FOR i := 0 TO 7 DO                                        { 0x1090: i in the frame }
    count[i] := 0;
  n := ev.skating.elemCount;                                { 0x10b2 }
  floor := n;                                               { 0x10b4 }
  IF floor < 0 THEN floor := 0;                             { 0x10b6 }
  IF gameState = ST_FIGURESKATE THEN                        { 0x10bc }
  BEGIN
    floor := floor * 4;                                     { 0x10c6: aslw #2 }
    WHILE TRUE DO                                           { 0x10ca }
    BEGIN
      n := n - 1;
      IF n < 0 THEN BEGIN GOTO 1 END;                       { 0x10cc: `bge`, then `bra` }
      cat := ev.skating.elements[n];                        { 0x10dc }
      IF count[cat] = 0 THEN                                { 0x10e2: each category once }
      BEGIN
        count[cat] := 1;                                    { 0x10ec }
        base := base + figVal[cat]                          { 0x10f8 }
      END
    END;
  1:
    base := base - ev.skating.stumbles * 2;                 { 0x1104 }
    base := base - ev.skating.falls * 7;                    { 0x1110 }
    cap := 60                                               { 0x1112 }
  END
  ELSE
  BEGIN
    floor := floor * 2;                                     { 0x111c: aslw #1 }
    WHILE TRUE DO                                           { 0x1120 }
    BEGIN
      n := n - 1;
      IF n < 0 THEN BEGIN GOTO 2 END;                       { 0x1122 }
      cat := ev.skating.elements[n];                        { 0x1132 }
      IF count[cat] < 3 THEN                                { 0x1138: up to three times }
      BEGIN
        count[cat] := count[cat] + 1;                       { 0x1144 }
        base := base + freeVal[cat]                         { 0x114e }
      END
    END;
  2:
    base := base - ev.skating.stumbles * 2;                 { 0x115a }
    base := base - ev.skating.falls * 5;                    { 0x1166 }
    cap := 60 - BSR(ev.skating.stumbles, 1) - BSL(ev.skating.falls, 1);   { 0x117e }
    IF cap < 0 THEN cap := 0                                { 0x1182 }
  END;
  IF base > cap THEN base := cap;                           { 0x118c }
  IF base < floor THEN base := floor;                       { 0x1196: a floor, applied
                                                              after the cap: original_bugs.md
                                                              1.3 }
  i := ShowJudgesScores(base, 286, 58);                     { 0x11a8: eight judges, 0..58 }
  players[curPlayer].score.tenths := i                      { 0x11be: low byte }
END;

{ ------------------------------------------------------------------------------------------
  DOTIMER, 0x11fa (Ghidra SkateUpdateClock) - count the clock down by a tenth every 6
  ticks; at 0:00.0 start the 10-second grace period. A4 = WITH clock.
  ------------------------------------------------------------------------------------------ }
PROCEDURE DOTIMER;
BEGIN
  IF ev.skating.timeUp THEN                                 { 0x1200 }
    EXIT(DOTIMER);
  WITH ev.skating DO
  IF ev.skating.nextClockTick <= TickCount THEN             { 0x1208: one tenth per call }
    WITH clock DO                                           { 0x1214: A4 }
    BEGIN
      ev.skating.nextClockTick := ev.skating.nextClockTick + 6;   { 0x121e }
      tenths := tenths - 1;                                 { 0x122a }
      IF tenths < 0 THEN                                    { 0x122e }
      BEGIN
        tenths := 9;                                        { 0x1234 }
        secs := secs - 1;
        IF secs < 0 THEN                                    { 0x1246 }
        BEGIN
          secs := 59;                                       { 0x124c }
          mins := mins - 1;
          IF mins < 0 THEN                                  { 0x125e }
          BEGIN
            ev.skating.clock.all := 0;                      { 0x1264: absolute, not A4 }
            ev.skating.timeUp := TRUE;                      { 0x1268 }
            ev.skating.endTick := TickCount + 600           { 0x127a }
          END
        END
      END
    END;
  SHOWTIME                                                  { 0x127e: every call while the
                                                              clock runs, including the one
                                                              that sets timeUp }
END;

{ ------------------------------------------------------------------------------------------
  ACTIONLOOP, 0x1292 (MacsBug ACTIONLO; Ghidra SkatePlayRun) - the performance. Frame:
  finished A6-1.
  ------------------------------------------------------------------------------------------ }
PROCEDURE ACTIONLOOP;
VAR
  finished: BOOLEAN;
BEGIN
  REPEAT
    SHOWMAN;                                                { 0x1296 }
    DOTIMER;                                                { 0x129a }
    CHECKJOY;                                               { 0x129e }
    SEQUENCE;                                               { 0x12a2 }
    finished := ev.skating.timeUp AND (TickCount > ev.skating.endTick)   { 0x12a6: Scc }
  UNTIL finished OR eventDone                               { 0x12c2 }
END;

{ ------------------------------------------------------------------------------------------
  TSKATE, 0x12dc (Ghidra SkateMain) - called by RunState for both skating states.
  ------------------------------------------------------------------------------------------ }
PROCEDURE TSKATE;
BEGIN
  eventDone := FALSE;                                       { 0x12e0 }
  REPEAT
    SetEventMask(30);                                       { 0x12e8: INLINE $31DF,$0144;
                                                              key-up events on, every turn }
    BeginTurn;                                              { 0x12ec }
    PREACTION;                                              { 0x12f0 }
    ACTIONLOOP;                                             { 0x12f4 }
    SCORING;                                                { 0x12f8 }
    EndOfTurn                                               { 0x12fc }
  UNTIL eventDone;                                          { 0x1300 }
  FINSKATE                                                  { 0x1306 }
END;
