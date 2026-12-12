{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - Hot Dog freestyle aerials, CODE 14 (1926 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_14.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_14.c). It is meant to compile to
  the same control flow, order of evaluation and memory accesses. It was put through the
  game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D- $R- $X-, $SC+ from HotDogDrawFrame on; tools/make_unit_test.py, which splits the
  unit over two slots): all nine routines come out byte-for-byte the game's, apart from the
  fields the linker fills in.

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 474 lines
  compiled without errors, 9 of 9 routines identical with no allowance, and the object
  file byte for byte the same as the first run's. The routines fill all 1926 bytes of CODE
  14.

  What the compiler showed:
    - early exits are EXIT(routine): `IF flipRequest THEN EXIT(HotDogDrawFrame)` compiles
      to the game's `BEQ over; BRA end`; a plain IF around the rest gives one inverted branch;
    - WITH registers (in a routine that has register variables) go to nesting levels: the
      WITHs that open at the same depth share one. A level gets a register only if one of
      its WITHs needs one, a pointer or a field reached through an outer WITH
      (`WITH player DO WITH motion`); a WITH that names a global in full (`WITH player`,
      `WITH ev.hotdog`) then uses that register too, and is absolute otherwise. The level
      with more field references gets A4, the other A3 (a tie goes to the outer level), a
      third level frame temps. References made through a WITH that names a global in full
      do not count. That explains HotDogDrawFrame: its hotdog WITH is
      `WITH ev DO WITH ev.hotdog`, so its nine references do not weigh, and the inner level
      (motion.y.vel, anim: 4) beats the outer one (motion: 2) for A4. Written
      `WITH ev DO WITH hotdog`, the outer level weighs 11 and the registers come out
      swapped. In HotDogStepStunt the record `series` is `WITH aser^^` (A3), not a pointer
      variable, which would keep a frame slot;
    - `releaseState` is -128..127 like its neighbours: a 0..255 field takes a word in an
      unpacked record and would move the stunt counters;
    - the right operand is evaluated first: `ev.hotdog.points + base`;
    - `nextTick := tick + BAND(aser^^.delay, $FF)`: the game zero-extends `delay` with the
      code of a BAND, not with the plain byte load of `tick + aser^^.delay`;
    - locals are laid out from the top of the frame down in declaration order, register
      variables included; HotDogDrawFrame and HotDogReadKeys have frame room no code uses,
      declared as unused.

  What is original, because the machine code fixes it:
    - the procedures, their parameters, results and calling order;
    - every constant, every global and field accessed, and the order of statements;
    - which variables live in registers (D4-D7, A3, A4) and which in the frame;
    - WITH statements: the compiler loads the record address into A3/A4 once
      (`lea a5@(-942),a3`); where it addresses fields absolutely, the source had no WITH, or
      named the field fully inside one;
    - the coordinates of player sit in a sub-record motion at offset 0 (inferred: Biathlon.pas
      explains it), so the coordinate WITH at 0xca is WITH player DO WITH motion: saveUnder
      and anim come through WITH player, a global, and are addressed absolutely;
    - nested IFs versus AND/OR: a full boolean AND/OR leaves an Scc / AND.B sequence in this
      compiler's output, nested IFs are plain branches.
  Inferred, not certain: the order of CASE arms (written in the order the bodies appear in the
  code, on the assumption that the compiler emits them in source order).
  What is ours: every name (CODE 14 has no MacsBug names and the segment has no resource name),
  the type and constant names, and the comments.

  Conventions
    Addresses are CODE 14 offsets. Globals are A5-relative (see docs/globals.md).
    Fixed-point motion values are 16.16 and the code reads and writes their halves as words,
    so the original type was a record of two INTEGERs (called Fix16 here) rather than a LongInt.
    BAND is the inline bitwise AND of Lisa/MPW Pascal; the compiled code is a 32-bit AND.L of the
    zero-extended operand.
  ============================================================================================ }

{ ---- declared elsewhere (shared units / main program), shown for reference ------------------ }
(*
CONST
  { game states and event constants: docs/enums.json }
  OVL_HOT_DOG       = 300;     { overlay base ID: LIMT/VEIN/ANIN/SPIN/SndT 300 }
  HDP_WAIT_START = 0; HDP_IN_RUN = 1; HDP_RAMP = 2; HDP_LAUNCH = 3;
  HDP_AIRBORNE   = 4; HDP_LANDED = 5; HDP_CRASHED = 6;
  HDS_NONE = 0; HDS_POSE_Q = 3; HDS_POSE_Z = 4; HDS_POSE_C = 5; HDS_POSE_E = 6;
  HDS_SOMERSAULT_D = 7; HDS_SOMERSAULT_A = 8;
  HDR_HELD = 0; HDR_BAD_RELEASE = 1; HDR_CLEAN_RELEASE = 2; HDR_OVER_HELD = 3;
  SND300_STUNT_POSE_ZE = 2; SND300_BAD_RELEASE = 3; SND300_STUNT_POSE_QC = 4;
  SND300_STUNT_SOMERSAULT = 5; SND300_CHEER = 6; SND300_LANDING = 7;
  SND300_RUN_START = 8; SND300_CRASH = 9;
  MV_Y_AT_MAX = $0002; MV_X_AT_MAX = $0020; MV_X_ONLY = $0400; MV_Y_ONLY = $0800;

TYPE
  Fix16      = RECORD int, frac: INTEGER END;                        { 16.16 fixed }
  VeinAxis   = RECORD accel, vel, vmin, vmax, pos, pmin, pmax: Fix16 END;
  ASerSeries = PACKED RECORD initFlags, delay: 0..255; last: INTEGER;
                      data: ARRAY [0..0] OF -128..127 END;
  ASerPtr    = ^ASerSeries;  ASerHandle = ^ASerPtr;
  AnimState  = PACKED RECORD nextTick: LongInt; aser: ASerHandle; cursor, flags: 0..255;
                      spin: SpinHandle END;
  Motion     = RECORD x, y: VeinAxis END;               { the 56 bytes MoveActor works on }
  GameObject = RECORD motion: Motion; saveUnder: ARRAY [0..1] OF SpriteSavePtr;
                      anim: AnimState END;
  HotDogVars = RECORD                                                 { ev.hotdog, A5-942 }
                 points:       INTEGER;                               { -942 }
                 phase:        -128..127;                             { -940; ext.w + signed compares }
                 atMarker:     BOOLEAN;                               { -939 }
                 curStunt:     -128..127;                             { -938; ext.w + signed compares }
                 queuedStunt:  -128..127;                             { -937; ext.w }
                 releaseState: -128..127;                             { -936; a byte: 0..255 would take
                                                                        a word in this record }
                 stuntCount:   ARRAY [3..8] OF -128..127              { -934..-929 }
               END;

VAR  { A5 globals used here }
  player: GameObject;            animSet: AninHandle;   spriteSet: SpinHandle;
  ev: RECORD CASE INTEGER OF ... 8: (hotdog: HotDogVars) ... END;
  players: ARRAY [1..8] OF PlayerRec;   curPlayer: 1..8;    eventDone: BOOLEAN;
  theEvent: EventRecord;   nextFrameTick: LongInt;   flipRequest, shownPage: BOOLEAN;
  screenPort, altPort: GrafPort;   backPort, frontPort: GrafPtr;
*)

{ CODE 14. Entry points through the jump table: HotDogInit and HotDogMain (jt_count = 2). }

{ ------------------------------------------------------------------------------------------
  HotDogInit, 14:0x0000 - called by SetState when the state becomes ST_HOT_DOG.
  ------------------------------------------------------------------------------------------ }
PROCEDURE HotDogInit;
BEGIN
  OpenEventOverlay(OVL_HOT_DOG, TRUE, 'HotDog');            { 0x04: 300, TRUE, @'HotDog' }
  LoadPicFile('HotDog.pic');                                { 0x14 }
  UnloadSeg(@OpenEventOverlay)                              { 0x1c: frees CODE 5 again }
END;

{ ------------------------------------------------------------------------------------------
  HotDogCleanup, 14:0x003c
  ------------------------------------------------------------------------------------------ }
PROCEDURE HotDogCleanup;
BEGIN
  UnloadSeg(@ShowJudgesScores);                             { 0x40: CODE 9, the judges' panel }
  CloseEventOverlay(OVL_HOT_DOG)                            { 0x48 }
END;

{$SC+}
{ ------------------------------------------------------------------------------------------
  HotDogDrawFrame, 14:0x0054 - one animation frame: draw the skier on the back page, ask the
  flip VBL to show it, then move the skier (X, then Y) and handle the kicker and the landing.
  Returns TRUE when the X move was clamped at the right edge (VEIN 300 x.pmax = 470).
  Frame: moveFlags A6-4, savedPort A6-8, the WITH temp for aser^^ A6-20. D7 = page, D6 = newAnim.
  A3 holds motion and ev.hotdog, A4 motion.y.vel and anim: the hotdog WITH names
  `ev.hotdog` in full, so its references do not count for A4 (see the header).
  ------------------------------------------------------------------------------------------ }
FUNCTION HotDogDrawFrame(tick: LongInt; doMove: BOOLEAN): BOOLEAN;
VAR
  unused1:   INTEGER;        { frame room no code uses }
  moveFlags: INTEGER;
  savedPort: GrafPtr;
  page:      INTEGER;        { D7 }
  newAnim:   -128..127;      { D6, byte: ext.w before the push at 0x1f8 }
  unused2:   LongInt;
BEGIN
  HotDogDrawFrame := FALSE;                                 { 0x5c }
  IF flipRequest THEN EXIT(HotDogDrawFrame);                { 0x60 }
  IF tick < nextFrameTick THEN EXIT(HotDogDrawFrame);       { 0x6a }
    BEGIN
      nextFrameTick := tick + 1;                            { 0x78 }
      GetPort(savedPort);
      IF shownPage THEN                                     { 0x88 }
      BEGIN
        backPort := @screenPort;  frontPort := @altPort;  page := 0
      END
      ELSE
      BEGIN
        backPort := @altPort;  frontPort := @screenPort;  page := 1
      END;
      SetPort(backPort);
      RestoreSpriteBackgrounds(player.saveUnder[page]);    { 0xc6 }
      { 0xca loads @player.motion into A3 for the two coordinates. saveUnder and anim come
        through WITH player, a global, and are addressed absolutely }
      WITH player DO WITH motion DO                         { 0xca: lea a5@(-416),a3 }
        DrawSpriteSaveUnder(y.pos.int, x.pos.int, saveUnder[page],
                            CurrentAnimFrame(anim)^, backPort^.portBits);   { 0xf8 }
      flipRequest := TRUE;                                  { 0xfc }
      SetPort(savedPort);

      IF doMove THEN                                        { 0x108 }
      BEGIN
        moveFlags := MV_X_ONLY;                             { 0x110 }
        MoveActor(player.motion, moveFlags);
        IF BAND(moveFlags, MV_X_AT_MAX) <> 0 THEN           { 0x122 }
          HotDogDrawFrame := TRUE;

        WITH ev DO WITH ev.hotdog DO                        { 0x138: lea a5@(-942),a3;
                                                              `ev.hotdog`, not `hotdog` }
        BEGIN
          IF GroundHeightAt(player.motion) THEN             { 0x142: LIMT 300 ground trigger }
            IF phase < HDP_AIRBORNE THEN                    { 0x14a }
            BEGIN
              phase := phase + 1;                           { 0x152 }
              IF phase = HDP_LAUNCH THEN                    { 0x15e: the kicker }
                WITH player DO WITH motion.y.vel DO         { 0x166: lea a5@(-384),a4 }
                BEGIN
                  frac := 0;  int := -5                     { vy := -5.0 px/tick }
                END
            END;

          moveFlags := MV_Y_ONLY;                           { 0x172 }
          MoveActor(player.motion, moveFlags);
          IF (phase = HDP_AIRBORNE) AND (BAND(moveFlags, MV_Y_AT_MAX) <> 0) THEN   { 0x184 }
          BEGIN                                             { touched the slope }
            WITH player DO WITH anim, aser^^ DO             { 0x1a2: A4, temp A6-20 }
              IF data[cursor] = 0 THEN                      { 0x1bc: upright frame }
              BEGIN
                phase := HDP_LANDED;
                PlaySound(SND300_LANDING);
                newAnim := 10                               { landing animation }
              END
              ELSE
              BEGIN
                phase := HDP_CRASHED;                       { 0x1d4 }
                PlaySound(SND300_CRASH);
                IF curStunt >= HDS_SOMERSAULT_D THEN newAnim := 2 ELSE newAnim := 1   { 0x1e2 }
              END;
            releaseState := HDR_HELD;                       { 0x1f0 }
            SetAnimation(player.anim, newAnim, animSet, spriteSet)   { 0x204 }
          END
        END
      END
    END
END;

{ ------------------------------------------------------------------------------------------
  HotDogReadKeys, 14:0x0214 - keyboard while airborne. A key-down queues a stunt; a key-up of
  a stunt key is the release, judged against the release window (atMarker).
  D7 = key.
  ------------------------------------------------------------------------------------------ }
PROCEDURE HotDogReadKeys;
CONST
  releaseKeys = [65, 67, 68, 69, 81, 90];  { 'A','C','D','E','Q','Z': the set constant at
                                             0x032e..0x0339, tested over 0..95 at 0x028a }
VAR
  key:    INTEGER;           { D7 }
  unused: LongInt;           { frame room no code uses }
BEGIN
  IF ev.hotdog.phase <> HDP_AIRBORNE THEN EXIT(HotDogReadKeys);       { 0x21a }
  IF NOT GetOSEvent(mDownMask + keyDownMask + keyUpMask, theEvent) THEN { 0x226: mask 26 }
    EXIT(HotDogReadKeys);
    BEGIN
      IF BAND(theEvent.modifiers, cmdKey) <> 0 THEN         { 0x240 }
        IF BAND(theEvent.message, charCodeMask) = 46 THEN   { 0x250: Cmd-. aborts }
          eventDone := TRUE;
      IF eventDone THEN EXIT(HotDogReadKeys);               { 0x268 }
      BEGIN
        key := BAND(theEvent.message, $5F);                 { 0x272: upper case }
        CASE theEvent.what OF                               { 0x27a; no OTHERWISE; arms in code order }
          keyUp:                                            { 4, body at 0x28a }
            IF key IN releaseKeys THEN                      { 0x28a }
              IF (ev.hotdog.releaseState = HDR_HELD) AND ev.hotdog.atMarker THEN   { 0x2a8 }
                ev.hotdog.releaseState := HDR_CLEAN_RELEASE
              ELSE
              BEGIN
                ev.hotdog.releaseState := HDR_BAD_RELEASE;  { 0x2be }
                ev.hotdog.points := ev.hotdog.points - 14
              END;
          keyDown:                                          { 3, body at 0x2d2 }
            CASE key OF                                     { 0x2d2; arms in this order: }
              81 {Q}: ev.hotdog.queuedStunt := HDS_POSE_Q;          { 0x2f4 }
              65 {A}: ev.hotdog.queuedStunt := HDS_SOMERSAULT_A;    { 0x2fc }
              90 {Z}: ev.hotdog.queuedStunt := HDS_POSE_Z;          { 0x304 }
              69 {E}: ev.hotdog.queuedStunt := HDS_POSE_E;          { 0x30c }
              68 {D}: ev.hotdog.queuedStunt := HDS_SOMERSAULT_D;    { 0x314 }
              67 {C}: ev.hotdog.queuedStunt := HDS_POSE_C;          { 0x31c }
              OTHERWISE ev.hotdog.queuedStunt := HDS_NONE           { 0x324 }
            END
        END
      END
    END
END;

{ ------------------------------------------------------------------------------------------
  HotDogStepStunt, 14:0x033a - one step of the skier animation. At the end of a series it
  starts the queued stunt; at a hold marker it loops (key held) or continues (key released).
  D6 = tick (copied from the parameter), D7 = step, A4 = WITH anim, A3 = WITH aser^^.
  ------------------------------------------------------------------------------------------ }
PROCEDURE HotDogStepStunt(tick: LongInt);
VAR
  step: INTEGER;             { D7 }
BEGIN
  WITH player DO WITH anim, aser^^ DO                       { 0x346: anim in A4, aser^^ in A3 }
  BEGIN
    IF tick < nextTick THEN EXIT(HotDogStepStunt);          { 0x350 }
    BEGIN
      IF BAND(flags, $80) <> 0 THEN step := 2 ELSE step := 1;   { 0x358: (frame, ticks) pairs }
      cursor := cursor + step;                              { 0x374 }

      IF cursor > last THEN                         { 0x382: end of the series }
        IF ev.hotdog.phase = HDP_AIRBORNE THEN              { 0x392 }
        BEGIN
          ev.hotdog.curStunt := ev.hotdog.queuedStunt;      { 0x39c }
          SetAnimation(player.anim, ev.hotdog.curStunt, animSet, spriteSet);
          CASE ev.hotdog.curStunt OF                        { 0x3ba: table at 0x3d4; no OTHERWISE }
            HDS_POSE_Q, HDS_POSE_C:             PlaySound(SND300_STUNT_POSE_QC);     { 0x3e0 }
            HDS_SOMERSAULT_D, HDS_SOMERSAULT_A: PlaySound(SND300_STUNT_SOMERSAULT); { 0x3ea }
            HDS_POSE_Z, HDS_POSE_E:             PlaySound(SND300_STUNT_POSE_ZE)      { 0x3f4 }
          END;
          ev.hotdog.atMarker := FALSE;                      { 0x3fc }
          IF ev.hotdog.curStunt <> HDS_NONE THEN            { 0x400 }
            ev.hotdog.stuntCount[ev.hotdog.curStunt] := ev.hotdog.stuntCount[ev.hotdog.curStunt] + 1;
          ev.hotdog.queuedStunt := HDS_NONE                 { 0x426 }
        END
        ELSE
          cursor := last;                           { 0x42c: hold the last frame }

      IF ev.hotdog.atMarker THEN                            { 0x432: we are on the marker }
        IF (ev.hotdog.releaseState = HDR_HELD) OR (ev.hotdog.releaseState = HDR_OVER_HELD) THEN  { 0x43a }
        BEGIN
          cursor := cursor + data[cursor];          { 0x44e: jump back = hold / spin again }
          IF ev.hotdog.curStunt < HDS_SOMERSAULT_D THEN     { 0x46a }
            ev.hotdog.releaseState := HDR_OVER_HELD
          ELSE
            ev.hotdog.stuntCount[ev.hotdog.curStunt] := ev.hotdog.stuntCount[ev.hotdog.curStunt] + 1
        END
        ELSE
        BEGIN
          cursor := cursor + 1;                             { 0x49c: step over the marker }
          IF ev.hotdog.releaseState = HDR_CLEAN_RELEASE THEN   { 0x4aa }
            cursor := cursor + step
          ELSE
            PlaySound(SND300_BAD_RELEASE);                  { 0x4c2 }
          ev.hotdog.releaseState := HDR_HELD                { 0x4ca }
        END;

      ev.hotdog.atMarker := FALSE;                          { 0x4ce }
      IF cursor + step < last THEN                  { 0x4d2 }
        IF data[cursor + step] < 0 THEN             { 0x4e2: next entry is a marker }
          ev.hotdog.atMarker := TRUE;

      IF step = 2 THEN                                      { 0x4f8 }
        nextTick := tick + data[cursor + 1]
      ELSE
        nextTick := tick + BAND(aser^^.delay, $FF)          { 0x516: re-reads the handle }
    END
  END
END;

{ ------------------------------------------------------------------------------------------
  HotDogSetupRun, 14:0x053c - before each jump.
  ------------------------------------------------------------------------------------------ }
PROCEDURE HotDogSetupRun;
VAR
  stunt: 3..8;               { D7, byte }
BEGIN
  RestoreSpriteBackgrounds(player.saveUnder[1]);           { 0x542 }
  RestoreSpriteBackgrounds(player.saveUnder[0]);
  CopyAltPageToScreen;                                      { 0x552 }
  InitActor(300, 300, 9);                                   { 0x556: LIMT 300, VEIN 300, in-run anim }
  ev.hotdog.releaseState := HDR_HELD;                       { 0x566 }
  ev.hotdog.phase := HDP_WAIT_START;
  ev.hotdog.curStunt := HDS_NONE;
  ev.hotdog.queuedStunt := HDS_NONE;
  ev.hotdog.points := 0;                                    { 0x576 }
  FOR stunt := 3 TO 8 DO ev.hotdog.stuntCount[stunt] := 0;  { 0x57a }
  FlushEvents(everyEvent, 0);                               { 0x590: INLINE $201F,$A032 }
  SetEventMask(mDownMask + keyDownMask + keyUpMask)         { 0x59a: INLINE $31DF,$0144; 26,
                                                              so key-ups are delivered }
END;

{ ------------------------------------------------------------------------------------------
  HotDogPlayRun, 14:0x05a8 - the jump: until Cmd-. or 7 frames held at the right edge.
  D6 = now, D7 = framesAtRightEdge.
  ------------------------------------------------------------------------------------------ }
PROCEDURE HotDogPlayRun;
VAR
  now:               LongInt;      { D6 }
  framesAtRightEdge: INTEGER;      { D7 }
BEGIN
  framesAtRightEdge := 0;                                   { 0x5b0 }
  shownPage := TRUE;                                        { 0x5b2 }
  REPEAT
    { 'now' is not set before the first pass: see docs/original_bugs.md, 2.6 }
    IF HotDogDrawFrame(now, ev.hotdog.phase <> HDP_WAIT_START) THEN   { 0x5b8 }
      framesAtRightEdge := framesAtRightEdge + 1;
    IF ev.hotdog.phase = HDP_WAIT_START THEN                { 0x5d0 }
    BEGIN
      WaitForStart;
      ev.hotdog.phase := HDP_IN_RUN;
      PlaySound(SND300_RUN_START)
    END;
    HotDogReadKeys;                                         { 0x5e8 }
    now := TickCount;
    HotDogStepStunt(now)                                    { 0x5f4 }
  UNTIL eventDone OR (framesAtRightEdge > 6)                { 0x5f8 }
END;

{ ------------------------------------------------------------------------------------------
  HotDogScore, 14:0x0614 - base score from the stunts, plus the deductions, through the
  judges. D4 = total, D5 = stunt, D6 = flips, D7 = base; poses A6-10, extraKinds A6-6,
  count A6-2, finalTicks A6-18.
  ------------------------------------------------------------------------------------------ }
PROCEDURE HotDogScore;
VAR
  count:      INTEGER;
  base:       INTEGER;       { D7 }
  extraKinds: INTEGER;
  flips:      INTEGER;       { D6 }
  poses:      INTEGER;
  stunt:      3..8;          { D5 }
  total:      INTEGER;       { D4 }
  finalTicks: LongInt;
BEGIN
  IF eventDone THEN EXIT(HotDogScore);                      { 0x61c }
  BEGIN
    IF ev.hotdog.phase <> HDP_CRASHED THEN                  { 0x626 }
    BEGIN
      PlaySound(SND300_CHEER);                              { 0x630 }
      poses := 0;  flips := 0;  extraKinds := 0;  total := 0;  base := 0;   { 0x638 }
      FOR stunt := 3 TO 8 DO                                { 0x646 }
      BEGIN
        count := ev.hotdog.stuntCount[stunt];
        IF count > 0 THEN
        BEGIN
          IF total > 0 THEN extraKinds := extraKinds + 1;   { a second, third ... kind }
          total := total + ev.hotdog.stuntCount[stunt];     { 0x668: indexes the array again }
          IF stunt < HDS_SOMERSAULT_D THEN poses := poses + count
                                      ELSE flips := flips + count
        END
      END;

      IF total = 1 THEN                                     { 0x692 }
      BEGIN
        IF flips = 0 THEN base := 62 ELSE base := 72
      END
      ELSE IF total > 1 THEN                                { 0x6a4 }
      BEGIN
        IF (poses > 0) AND (flips > 0) THEN                 { 0x6aa }
          base := 100
        ELSE IF extraKinds > 0 THEN                         { 0x6be }
        BEGIN
          IF flips >= 2 THEN base := 100 ELSE base := 96
        END
        ELSE
        BEGIN
          IF flips >= 2 THEN base := 92 ELSE base := 87     { 0x6d2 }
        END
      END
      ELSE
        base := 0;                                          { 0x6e0 }

      ev.hotdog.points := ev.hotdog.points + base;          { 0x6e2 }
      IF ev.hotdog.points > 100 THEN ev.hotdog.points := 100;
      IF ev.hotdog.points < 0 THEN ev.hotdog.points := 0;
      Delay(45, finalTicks)                                 { 0x704 }
    END
    ELSE
      ev.hotdog.points := 0;                                { 0x712 }

    { The result goes into the low byte of the player's attempt score (+7, inside the LongInt
      at +4): score.b3 of its LongWords. The address is computed before the call
      (0x716-0x724). }
    players[curPlayer].score.b3 := ShowJudgesScores(ev.hotdog.points, 20, 100);   { 0x736 }
    IF ev.hotdog.points >= 90 THEN                          { 0x744: the final score, }
      PlaySound(SND300_CHEER)                               { not the base }
  END
END;

{ ------------------------------------------------------------------------------------------
  HotDogMain, 14:0x075c - called by RunState while the state is ST_HOT_DOG.
  ------------------------------------------------------------------------------------------ }
PROCEDURE HotDogMain;
VAR
  unused: LongInt;           { in the frame, never used }
BEGIN
  eventDone := FALSE;                                       { 0x760 }
  REPEAT
    BeginTurn;                                              { 0x764: next player / attempt }
    HotDogSetupRun;
    HotDogPlayRun;
    HotDogScore;
    EndOfTurn                                               { 0x774: Practice dialog etc. }
  UNTIL eventDone;
  HotDogCleanup                                             { 0x77e }
END;
