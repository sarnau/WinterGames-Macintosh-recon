{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - Ski Jump, CODE 17 (2934 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_17.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_17.c). It is meant to compile to
  the same control flow, order of evaluation and memory accesses. It was put through the
  game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D- $R- $X-, $SC+ from SkiJumpDrawFrame on; tools/make_unit_test.py, which splits the unit
  over two slots): all 21 routines come out byte-for-byte the game's, apart from the fields
  the linker fills in. Companion of HotDog.pas (CODE 14), same conventions.

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 619 lines
  compiled without errors, 21 of 21 routines identical with no allowance, and the object
  file byte for byte the same as the first run's. The routines fill all 2930 bytes of CODE
  17.

  What the compiler showed:
    - AND/OR: with $SC+ an OR compiles to Scc and stops early when the first operand
      decides (0x4cc, DrawFrame, SkiJumpScore);
    - SkiJumpFlight's landing test, two plain branches to the corrections, is two nested
      IFs whose THEN part ends with EXIT(SkiJumpFlight); the corrections follow them. EXIT
      also gives the other `BEQ over; BRA end` tests;
    - WITH on a global loads A4 only when it is nested in another WITH: `WITH player DO
      WITH motion` (0xf4, 0x3d8); saveUnder and anim come through WITH player and are
      addressed absolutely;
    - the right operand is evaluated first: `x.pos.int + xOff`, `distAccum +
      flightSpeed.all`, `score.lo + dist * 3`, `hudNextTick < TickCount` (TickCount is
      called before the field is read), `newCursor <> oldCursor`, `oldCursor <> cursor`;
    - byte fields are -128..127: `screen` and the frac of Fix8 included, since a 0..255
      field takes a word in an unpacked record. -808 is an unused byte field;
    - locals are laid out from the top of the frame down in declaration order, register
      variables included (they keep frame slots), which fixed the declaration order of
      SkiJumpDrawFrame, SkiJumpUpdateDistance and SkiJumpScore; SkiJumpScore has 2 bytes no
      code uses, declared as unused;
    - Fix16 is a variant record with `all` (whole-constant MOVE.L stores); the shared
      declarations now use that form, which compiles to the same code elsewhere.

  What is original, because the machine code fixes it:
    - the procedures, their parameters, results and calling order;
    - every constant, every global and field accessed, and the order of statements;
    - which variables live in registers (D5-D7; A4 is only ever a WITH temp) and which in
      the frame, and the order of the declarations (see above);
    - the order of CASE arms.
  What is ours: every name (CODE 17 has no MacsBug names: each string literal follows the
  RTS of the procedure that uses it directly), the type and constant names, and the comments.

  Conventions
    Addresses are CODE 17 offsets. Globals are A5-relative (see docs/globals.md).
    Fix16 (16.16 motion values) is written here as a variant record: the code reads and writes
    the halves as words (HotDog.pas) and also stores whole constants with one MOVE.L (0x3f2,
    0x7ba), which a plain record of two INTEGERs would not allow.
    BAND / BXOR / BSR are the inline bit operations of Lisa/MPW Pascal; the compiled code
    zero-extends a word operand and uses AND.L / EOR.L / LSR.L.
  ============================================================================================ }

{ ---- declared elsewhere (shared units / main program), shown for reference ------------------ }
(*
CONST
  { game states and event constants: docs/enums.json }
  ST_SKI_JUMP  = 11;           { game state; also FormatScore's kind: 'XX.X' }
  OVL_SKI_JUMP = 700;          { overlay base ID: LIMT/VEIN/ANIN/SPIN/SndT 700 }
  SJP_IN_RUN = 0; SJP_MISSED_TAKE_OFF = 1; SJP_TAKE_OFF = 2; SJP_FLIGHT = 3;
  SJP_LANDED = 4; SJP_CRASHED = 6;
  WOB_UP = 0; WOB_DOWN = 1; WOB_RIGHT = 2; WOB_LEFT = 3; WOB_NONE = 4;
  STICK_NONE = 0; STICK_UP = 1; STICK_DOWN = 2; STICK_RIGHT = 3; STICK_LEFT = 4;
  SND700_IN_RUN = 1; SND700_TAKE_OFF = 2; SND700_LANDING = 3; SND700_CRASH = 4;
  SND700_MISSED_TAKE_OFF = 5; SND700_RESULT = 6; SND700_RESULT_LONG_JUMP = 7;
  MV_Y_AT_MAX = $0002; MV_X_AT_MAX = $0020; MV_X_ONLY = $0400; MV_Y_ONLY = $0800;

TYPE
  Fix16      = RECORD CASE INTEGER OF                                 { 16.16 fixed }
                 0: (all: LongInt);
                 1: (int, frac: INTEGER)
               END;
  Fix8       = RECORD CASE INTEGER OF                                 { 8.8 fixed }
                 0: (all: INTEGER);                                   { added to a LongInt }
                 1: (int, frac: -128..127)          { int: cmpi.b, signed; a 0..255 frac
                                                      would take a word in this record }
               END;
  LongWords  = RECORD CASE INTEGER OF                                 { a score }
                 0: (all: LongInt);
                 1: (hi, lo: INTEGER)
               END;
  VeinAxis   = RECORD accel, vel, vmin, vmax, pos, pmin, pmax: Fix16 END;
  ASerSeries = PACKED RECORD initFlags, delay: 0..255; last: INTEGER;
                      data: ARRAY [0..0] OF -128..127 END;
  ASerPtr    = ^ASerSeries;  ASerHandle = ^ASerPtr;
  AnimState  = PACKED RECORD nextTick: LongInt; aser: ASerHandle; cursor, flags: 0..255;
                      spin: SpinHandle END;
  Motion     = RECORD x, y: VeinAxis END;               { the 56 bytes MoveActor works on }
  GameObject = RECORD motion: Motion;
                      saveUnder: ARRAY [0..1] OF Ptr;  { Ptr = ^SignedByte: init code stores
                                                         one byte through it (0x2b4) }
                      anim: AnimState END;
  PlayerRec  = RECORD best, score: LongWords; ... END;               { 36 bytes }

  SkiJumpVars = RECORD                                                { ev.skijump, A5-942 }
                  hudNextTick:     LongInt;                           { -942 }
                  flightMoveTick:  LongInt;                           { -938 }
                  distAccum:       LongInt;                           { -934 }
                  flightSpeed:     Fix8;                              { -930 }
                  screen:          -128..127;   { -928; only = 0 / = 1; a byte, so not 0..255 }
                  phase:           -128..127;   { -927; ext.w at the CASE }
                  wobbleDir:       -128..127;   { -926; ext.w }
                  attemptDone:     BOOLEAN;                           { -925 }
                  wobbleAmount:    -128..127;   { -924; tested < 0 }
                  wobblePenalty:   -128..127;   { -923; tested > 0 }
                  style:           -128..127;   { -922; tested < 0 }
                  stickDir:        -128..127;   { -921; ext.w }
                  latchedDir:      -128..127;   { -920; ext.w }
                  floorSegChanged: BOOLEAN;                           { -919 }
                  onFloor:         BOOLEAN;                           { -918 }
                                                { -917 never used: alignment of the array? }
                  iconDirty:       ARRAY [0..1] OF BOOLEAN;           { -916 }
                  hudSaveBuf:      ARRAY [0..101] OF SignedByte;
                                   { -914..-813: the size is inferred. The next field used is
                                     at -812, and the save-under of sprite 48 needs 86 bytes.
                                     globals_spec.py reads it as 72 bytes that spill past ev }
                  flightEnd:       LongInt;     { -812 }
                  unused:          -128..127;   { -808, never used }
                  posture:         -128..127    { -807; ext.w }
                END;
  { The last two fields lie inside players[0], the virtual origin of players: ARRAY [1..8] at
    A5-842, so the Ghidra layout shows them as players[0].tmp.deadlineTick and
    players[0].tmp.frame. The source can't have said players[0] (out of range); they were
    event fields. }

VAR  { A5 globals used here }
  player:     GameObject;        { A5-416, the jumper }
  iconObject: GameObject;        { A5-438 saveUnder, A5-430 anim: the posture icon; only
                                   saveUnder and anim are used }
  animSet: AninHandle;   spriteSet: SpinHandle;
  ev: RECORD CASE INTEGER OF ... 11: (skijump: SkiJumpVars) ... END;
  players: ARRAY [1..8] OF PlayerRec;   curPlayer: 1..8;    eventDone: BOOLEAN;
  flipRequest, shownPage: BOOLEAN;
  screenPort, altPort: GrafPort;   backPort, frontPort: GrafPtr;
*)

{ CODE 17. Entry points through the jump table: SkiJumpInit and SkiJumpMain (jt_count = 2). }

{ ------------------------------------------------------------------------------------------
  SkiJumpInit, 17:0x0000 - called by SetState when the state becomes ST_SKI_JUMP.
  D7 = page.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpInit;
VAR
  page: INTEGER;             { D7 }
BEGIN
  SetDeskPattern(white);                                    { 0x06 }
  OpenEventOverlay(OVL_SKI_JUMP, TRUE, 'SkiJump');          { 0x0e: 700, TRUE, @'SkiJump' }
  FOR page := 0 TO 1 DO                                     { 0x1e }
    iconObject.saveUnder[page] := NewPtrGapFirst(10)        { 0x34: a 10-byte erase record;
                                                              the element address is computed
                                                              and saved before the call }
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpCleanup, 17:0x0058
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpCleanup;
VAR
  page: INTEGER;             { D7 }
BEGIN
  CloseEventOverlay(OVL_SKI_JUMP);                          { 0x5e }
  FOR page := 0 TO 1 DO                                     { 0x66 }
    DisposPtrAnyZone(iconObject.saveUnder[page])            { 0x76 }
END;

{$SC+}
{ ------------------------------------------------------------------------------------------
  SkiJumpDrawFrame, 17:0x0088 - one frame: wait for the flip VBL, draw the jumper on the back
  page (in the flight view also the HUD frame, the posture icon and the latched-direction
  icon), ask for a flip, then move the jumper (X, the LIMT floor, Y).
  Returns TRUE when the X move was clamped at x.pmax: the end of the in-run screen, or the
  end of the flight screen.
  Frame: savedPort A6-12, moveFlags A6-6. D7 = page, D6 = yOff, D5 = xOff.
  ------------------------------------------------------------------------------------------ }
FUNCTION SkiJumpDrawFrame: BOOLEAN;
VAR
  page:      INTEGER;        { D7 }
  yOff:      INTEGER;        { D6 }
  moveFlags: INTEGER;
  xOff:      INTEGER;        { D5 }
  savedPort: GrafPtr;
BEGIN
  SkiJumpDrawFrame := FALSE;                                { 0x90 }
  WHILE flipRequest DO ;                                    { 0x94: spin until the VBL flipped }
  GetPort(savedPort);                                       { 0x9c }
  IF shownPage THEN                                         { 0xa2 }
  BEGIN
    backPort := @screenPort;  frontPort := @altPort;  page := 0
  END
  ELSE
  BEGIN
    backPort := @altPort;  frontPort := @screenPort;  page := 1
  END;
  SetPort(backPort);                                        { 0xce }

  yOff := 0;  xOff := 0;                                    { 0xd4 }
  IF ev.skijump.phase = SJP_FLIGHT THEN                     { 0xd8 }
  BEGIN
    yOff := 7;  xOff := 1
  END;
  RestoreSpriteBackgrounds(player.saveUnder[page]);         { 0xf0 }
  { 0xf4 loads @player.motion into A4 for the two coordinates. saveUnder and anim come
    through WITH player, a global, and are addressed absolutely }
  WITH player DO WITH motion DO                            { 0xf4: lea a5@(-416),a4 }
    DrawSpriteSaveUnder(y.pos.int - yOff, x.pos.int + xOff, saveUnder[page],
                        CurrentAnimFrame(anim)^, backPort^.portBits); { 0x12a }

  IF ev.skijump.screen = 1 THEN                             { 0x12e: flight view }
  BEGIN
    { HUD frame, sprite 48 at (v 256, h 352). Its save-under goes to hudSaveBuf and is never
      restored (docs/globals.md) }
    DrawSpriteSaveUnder(256, 352, @ev.skijump.hudSaveBuf,
                        GetSpriteFrame(spriteSet, 48)^, backPort^.portBits);  { 0x160 }
    IF ev.skijump.iconDirty[page] THEN                      { 0x164 }
    BEGIN
      ev.skijump.iconDirty[page] := FALSE;                  { 0x16e }
      FillPatternBlock(iconObject.saveUnder[page]);         { 0x182: erase the old icon }
      DrawSprite(38, 384, iconObject.saveUnder[page],
                 CurrentAnimFrame(iconObject.anim)^, backPort^.portBits)      { 0x1b0 }
    END;
    { latched mouse direction, icons 49..53. hudSaveBuf is passed as the erase record too }
    DrawSprite(121, 384, @ev.skijump.hudSaveBuf,
               GetSpriteFrame(spriteSet, ev.skijump.latchedDir + 49)^, backPort^.portBits)  { 0x1e4 }
  END;
  flipRequest := TRUE;                                      { 0x1e8 }
  SetPort(savedPort);

  { In the flight view the jumper is held still until flightMoveTick (0x1f4) }
  IF (ev.skijump.phase <> SJP_FLIGHT) OR (TickCount > ev.skijump.flightMoveTick) THEN
  BEGIN
    moveFlags := MV_X_ONLY;                                 { 0x212 }
    MoveActor(player.motion, moveFlags);
    IF BAND(moveFlags, MV_X_AT_MAX) <> 0 THEN               { 0x224 }
      SkiJumpDrawFrame := TRUE;
    IF GroundHeightAt(player.motion) THEN                   { 0x23a: new LIMT segment }
      ev.skijump.floorSegChanged := TRUE;
    moveFlags := MV_Y_ONLY;                                 { 0x24e }
    MoveActor(player.motion, moveFlags)
  END;
  { Read on both paths: when the move was skipped moveFlags is unset (docs/original_bugs.md
    2.1, no visible effect) }
  ev.skijump.onFloor := BAND(moveFlags, MV_Y_AT_MAX) <> 0   { 0x260 }
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpRestoreSprites, 17:0x027e
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpRestoreSprites;
BEGIN
  RestoreSpriteBackgrounds(player.saveUnder[1]);            { 0x282 }
  RestoreSpriteBackgrounds(player.saveUnder[0])
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpShowHill, 17:0x0296 - before each jump: the in-run screen and a fresh state.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpShowHill;
VAR
  page: INTEGER;             { D7 }
BEGIN
  LoadPicFile('SkiJump.pic');                               { 0x29c }
  FOR page := 0 TO 1 DO                                     { 0x2a4 }
    iconObject.saveUnder[page]^ := -1;                      { 0x2b4: erase record empty }
  InitActor(700, 700, 0);                                   { 0x2c0: LIMT 700, VEIN 700, anim 0 }
  ev.skijump.screen := 0;                                   { 0x2ce }
  ev.skijump.phase := SJP_IN_RUN;
  ev.skijump.distAccum := 0;
  ev.skijump.flightSpeed.int := 60;                         { 0x2da: 60.0 }
  ev.skijump.flightSpeed.frac := 0;
  ev.skijump.wobbleDir := WOB_NONE;                         { 0x2e4 }
  ev.skijump.wobbleAmount := 0;
  ev.skijump.wobblePenalty := 0;
  ev.skijump.style := 20;                                   { 0x2f2 }
  ev.skijump.floorSegChanged := FALSE
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpFlightView, 17:0x030e - the jumper left the in-run screen: switch to the close-up.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpFlightView;
VAR
  page: INTEGER;             { D7 }
BEGIN
  SkiJumpRestoreSprites;                                    { 0x314 }
  LoadPicFile('SkiJump2.pic');                              { 0x31c }
  InitActor(701, 701, 1);                                   { 0x32c }
  FOR page := 0 TO 1 DO                                     { 0x330 }
  BEGIN
    iconObject.saveUnder[page]^ := -1;                      { 0x340 }
    ev.skijump.iconDirty[page] := TRUE                      { 0x348 }
  END;
  SetAnimation(iconObject.anim, 2, animSet, spriteSet);     { 0x366 }
  ev.skijump.screen := 1;                                   { 0x36a }
  ev.skijump.phase := SJP_FLIGHT;
  ev.skijump.flightEnd := TickCount + 180;                  { 0x382: 3 s of flight }
  ev.skijump.flightMoveTick := ev.skijump.flightEnd - 10;   { 0x386: re-reads flightEnd }
  ev.skijump.hudNextTick := 0;                              { 0x392 }
  ev.skijump.posture := 0;
  ev.skijump.floorSegChanged := FALSE;
  ev.skijump.latchedDir := STICK_NONE;
  ResetMouseStick                                           { 0x3a2 }
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpInRun, 17:0x03ba - phase 0. The button anywhere, while x is in 379..425, jumps.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpInRun;
BEGIN
  IF ev.skijump.floorSegChanged THEN                        { 0x3c0 }
    StepAnimation(player.anim, $7FFFFFFF);                  { 0x3d0: step now, whatever tick }
  ev.skijump.floorSegChanged := FALSE;                      { 0x3d4 }
  WITH player DO WITH motion DO                             { 0x3d8: lea a5@(-416),a4 }
    IF x.pos.int > 378 THEN                                 { 0x3dc }
      IF x.pos.int > 425 THEN                               { 0x3e4: past the lip }
      BEGIN
        ev.skijump.phase := SJP_MISSED_TAKE_OFF;            { 0x3ec }
        x.accel.all := -$2000                               { 0x3f2: -0.125, slows down }
      END
      ELSE IF Button THEN                                   { 0x3fa }
      BEGIN
        ev.skijump.phase := SJP_TAKE_OFF;                   { 0x402 }
        PlaySound(SND700_TAKE_OFF);
        y.accel.all := $1E00;                               { 0x410: gravity 0.117 }
        y.vel.all := -$1C000                                { 0x418: up at 1.75 px/frame }
      END
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpTakeOffAir, 17:0x0426 - phase 2. From the top of the arc on, every frame sets
  the airborne animation 1.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpTakeOffAir;
BEGIN
  IF player.motion.y.vel.int >= 0 THEN                      { 0x42a }
    SetAnimation(player.anim, 1, animSet, spriteSet)        { 0x440 }
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpMissedTakeOff, 17:0x0448 - phase 1: ends the attempt when the jumper lands.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpMissedTakeOff;
BEGIN
  IF ev.skijump.onFloor THEN                                { 0x44c }
  BEGIN
    ev.skijump.attemptDone := TRUE;                         { 0x452 }
    PlaySound(SND700_MISSED_TAKE_OFF)
  END
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpLatchStickDir, 17:0x0464 - a mouse flick latches a direction. A flick the opposite
  way clears it and re-centres the mouse.
  latched A6-4, stick A6-2: in the frame, not in registers.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpLatchStickDir;
VAR
  latched, stick: INTEGER;
BEGIN
  IF ev.skijump.stickDir = STICK_NONE THEN                  { 0x468 }
    EXIT(SkiJumpLatchStickDir);
  IF ev.skijump.latchedDir = STICK_NONE THEN                { 0x470 }
    ev.skijump.latchedDir := ev.skijump.stickDir
  ELSE
  BEGIN
    latched := ev.skijump.latchedDir - 1;                   { 0x47e }
    stick := ev.skijump.stickDir - 1;                       { 0x48a }
    IF BXOR(latched, stick) = 1 THEN                        { 0x496: 0/1 up/down, 2/3 right/left }
    BEGIN
      ev.skijump.latchedDir := STICK_NONE;                  { 0x4ac }
      ResetMouseStick
    END
    ELSE
      ev.skijump.latchedDir := ev.skijump.stickDir          { 0x4b6 }
  END
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpCorrectWobble, 17:0x04c0 - the latched direction against the wobble: -3 if
  opposite, +2 if the same, 0 if across. D7 and D6 are each used for two things.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpCorrectWobble;
VAR
  delta, rel: INTEGER;       { D7, D6 }
BEGIN
  SkiJumpLatchStickDir;                                     { 0x4c8 }
  IF (ev.skijump.wobbleDir = WOB_NONE) OR (ev.skijump.latchedDir = STICK_NONE) THEN   { 0x4cc }
    EXIT(SkiJumpCorrectWobble);
  delta := ev.skijump.latchedDir - 1;                       { 0x4e2: stick 1..4 -> 0..3 }
  rel := ev.skijump.wobbleDir;                              { 0x4ec }
  rel := BXOR(delta, rel);                                  { 0x4f4: 0 same, 1 opposite }
  CASE rel OF                                               { 0x500; arms in code order }
    0: delta := 2;                                          { 0x50a }
    1: delta := -3;                                         { 0x50e }
    OTHERWISE delta := 0                                    { 0x512 }
  END;
  ev.skijump.wobbleAmount := ev.skijump.wobbleAmount + delta;   { 0x514 }
  IF ev.skijump.wobbleAmount < 0 THEN                       { 0x520 }
  BEGIN
    ev.skijump.wobbleAmount := 0;
    ev.skijump.wobbleDir := WOB_NONE
  END;
  IF ev.skijump.wobbleAmount > 123 THEN                     { 0x530: also snaps the 124 that }
    ev.skijump.wobbleAmount := 120                          { SkiJumpApplyWobble allows }
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpMarkIconsDirty, 17:0x0546
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpMarkIconsDirty;
BEGIN
  ev.skijump.iconDirty[0] := TRUE;                          { 0x54a }
  ev.skijump.iconDirty[1] := TRUE
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpUpdatePosture, 17:0x055a - posture level 0..4 from the wobble amount; the jumper and
  the icon show frame base[wobbleDir] + level. D7 = newCursor, D6 = oldCursor.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpUpdatePosture;
VAR
  newCursor, oldCursor: INTEGER;   { D7, D6 }
BEGIN
  ev.skijump.posture := 0;                                  { 0x562 }
  IF ev.skijump.wobbleAmount >= 15 THEN                     { 0x566 }
    ev.skijump.posture := (ev.skijump.wobbleAmount - 15) DIV 28 + 1;   { 0x56e }
  IF ev.skijump.posture <> 0 THEN                           { 0x584 }
  BEGIN
    CASE ev.skijump.wobbleDir OF                            { 0x58a; arms in code order }
      WOB_UP:    newCursor := 0;                            { 0x5a0 }
      WOB_DOWN:  newCursor := 8;                            { 0x5a4 }
      WOB_RIGHT: newCursor := 4;                            { 0x5a8 }
      WOB_LEFT:  newCursor := 12;                           { 0x5ac }
      OTHERWISE  newCursor := 0                             { 0x5b0 }
    END;
    newCursor := newCursor + ev.skijump.posture             { 0x5b2 }
  END
  ELSE
    newCursor := 0;                                         { 0x5bc }
  oldCursor := player.anim.cursor;                          { 0x5be: 0..255 }
  player.anim.cursor := newCursor;                          { 0x5c8 }
  iconObject.anim.cursor := newCursor;                      { 0x5cc }
  IF newCursor <> oldCursor THEN                            { 0x5d0 }
    SkiJumpMarkIconsDirty
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpUpdateDistance, 17:0x05e0 - one flight frame of distance, drag and wobble
  deduction; every 10 ticks the distance goes into the player's score and the HUD.
  Frame: distRect A6-12. D7 = penalty, D6 = drag, D5 = shifted; A4 is the WITH temp.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpUpdateDistance;
VAR
  penalty:  INTEGER;         { D7 }
  drag:     INTEGER;         { D6 }
  distRect: Rect;
  shifted:  INTEGER;         { D5 }
BEGIN
  IF ev.skijump.flightSpeed.int > 28 THEN                   { 0x5e8 }
  BEGIN
    ev.skijump.distAccum := ev.skijump.distAccum + ev.skijump.flightSpeed.all;   { 0x5f0 }
    penalty := ev.skijump.posture - 1;                      { 0x5fe }
    IF penalty < 0 THEN                                     { 0x608: balanced (amount < 15) }
    BEGIN
      penalty := 0;                                         { 0x60c }
      IF ev.skijump.wobblePenalty > 0 THEN                  { 0x60e: a wobble just ended }
      BEGIN
        ev.skijump.style := ev.skijump.style - ev.skijump.wobblePenalty;   { 0x614 }
        IF ev.skijump.style < 0 THEN ev.skijump.style := 0;
        ev.skijump.wobblePenalty := 0;                      { 0x630 }
        ev.skijump.wobbleDir := WOB_NONE;
        ev.skijump.wobbleAmount := 0
      END
    END
    ELSE IF ev.skijump.wobblePenalty < penalty THEN         { 0x640: worst level - 1 }
      ev.skijump.wobblePenalty := penalty;
    drag := 14;                                             { 0x64e }
    IF ev.skijump.posture > 0 THEN                          { 0x650 }
      drag := penalty * 2 + 15;                             { 0x656: 15/17/19/21 }
    ev.skijump.flightSpeed.all := ev.skijump.flightSpeed.all - drag   { 0x660 }
  END;

  IF ev.skijump.hudNextTick < TickCount THEN                { 0x66a }
  BEGIN
    ev.skijump.hudNextTick := TickCount + 10;               { 0x678 }
    shifted := BSR(ev.skijump.distAccum, 8);                { 0x686: LSR.L, kept as a word }
    players[curPlayer].score.lo := shifted DIV 26;          { 0x68e: tenths of a metre }
    SetPort(backPort);                                      { 0x6a8 }
    SetRect(distRect, 424, 127, 488, 136);
    FillRect(distRect, black);                              { 0x6cc }
    TextMode(patBic);                                       { 0x6d2: 11 }
    DrawScore(players[curPlayer].score.all, ST_SKI_JUMP, 424, 136);   { 0x6f2 }
    WITH backPort^ DO                                       { 0x6f6: movea a5@(-98),a4 }
      CopyBits(portBits, frontPort^.portBits, distRect, distRect, srcCopy, NIL);   { 0x712 }
    TextMode(patOr)                                         { 0x718: 9 }
  END
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpApplyWobble, 17:0x0722 - while fast enough: start a wobble in a "random" direction
  and let it grow by one per frame up to 124.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpApplyWobble;
BEGIN
  IF ev.skijump.flightSpeed.int <= 44 THEN                  { 0x726 }
    EXIT(SkiJumpApplyWobble);
  IF ev.skijump.wobbleDir = WOB_NONE THEN                   { 0x730 }
    ev.skijump.wobbleDir := BAND(TickCount, 3);             { 0x738: the only randomness }
  IF ev.skijump.wobbleAmount < 124 THEN                     { 0x744 }
    ev.skijump.wobbleAmount := ev.skijump.wobbleAmount + 1
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpFlight, 17:0x075c - phase 3. Until 3 s have passed and the speed is 40 or less:
  balance, distance, wobble. Then land: balanced (frame 0) = good landing, else a crash.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpFlight;
BEGIN
  { Two plain branches to the corrections: nested IFs whose THEN part ends with an EXIT.
    TickCount, the right operand, is called first }
  IF ev.skijump.flightEnd <= TickCount THEN                 { 0x760 }
    IF ev.skijump.flightSpeed.int <= 40 THEN                { 0x76e }
  BEGIN
    IF player.anim.cursor = 0 THEN                          { 0x778: 0..255 }
    BEGIN
      ev.skijump.phase := SJP_LANDED;                       { 0x784 }
      SetAnimation(player.anim, 5, animSet, spriteSet);
      SetAnimation(iconObject.anim, 6, animSet, spriteSet); { 0x7ae }
      PlaySound(SND700_LANDING);
      player.motion.x.accel.all := $2000;                   { 0x7ba: +0.125 }
      player.motion.x.vmax.all := $20000                    { 0x7c2: 2.0 }
    END   { the THEN part jumps straight to the procedure end (0x7ca): its branch to the
            EXIT below is chained through to the EXIT's target }
    ELSE
    BEGIN
      ev.skijump.phase := SJP_CRASHED;                      { 0x7cc }
      SetAnimation(player.anim, 3, animSet, spriteSet);
      SetAnimation(iconObject.anim, 4, animSet, spriteSet); { 0x7f6 }
      PlaySound(SND700_CRASH);
      ev.skijump.style := ev.skijump.style - 18;            { 0x802 }
      IF ev.skijump.style < 0 THEN ev.skijump.style := 0;
      player.motion.x.accel.all := -640                     { 0x81a: -0.0098 }
    END;
    EXIT(SkiJumpFlight)                                     { 0x822 }
  END;
  SkiJumpCorrectWobble;                                     { 0x824 }
  SkiJumpUpdatePosture;
  SkiJumpUpdateDistance;
  SkiJumpApplyWobble
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpRunOut, 17:0x0838 - phases 4 and 6: step both animations. A crash ends the attempt
  when the jumper stops; a good landing ends it at the screen edge (SkiJumpPlay).
  D7 = ticks, D6 = oldCursor; A4 = WITH temp.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpRunOut;
VAR
  ticks:     LongInt;        { D7 }
  oldCursor: INTEGER;        { D6 }
BEGIN
  ticks := TickCount;                                       { 0x840 }
  StepAnimation(player.anim, ticks);                        { 0x84c }
  WITH player.anim.aser^^ DO                                { 0x850: A4 = aser^, set even when }
    IF ev.skijump.floorSegChanged THEN                      { 0x856   the flag is clear }
      player.anim.cursor := last;                           { 0x85c: low byte of last }
  WITH iconObject.anim DO                                   { 0x862: lea a5@(-430),a4 }
  BEGIN
    oldCursor := cursor;                                    { 0x866: 0..255 }
    StepAnimation(iconObject.anim, ticks);                  { 0x876 }
    IF oldCursor <> cursor THEN                             { 0x87a }
      SkiJumpMarkIconsDirty
  END;
  IF ev.skijump.phase = SJP_CRASHED THEN                    { 0x88a }
    IF player.motion.x.vel.all = 0 THEN                     { 0x892 }
      ev.skijump.attemptDone := TRUE
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpStepPhase, 17:0x08a6 - every frame: read the mouse stick, run the phase.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpStepPhase;
BEGIN
  ev.skijump.stickDir := ReadMouseStick;                    { 0x8ac: CODE 10 }
  CASE ev.skijump.phase OF                                  { 0x8b4: table at 0x8cc, 0..6;
                                                              no OTHERWISE; 5 has no arm }
    SJP_IN_RUN:              SkiJumpInRun;                  { 0x8da }
    SJP_MISSED_TAKE_OFF:     SkiJumpMissedTakeOff;          { 0x8e0 }
    SJP_TAKE_OFF:            SkiJumpTakeOffAir;             { 0x8e6 }
    SJP_FLIGHT:              SkiJumpFlight;                 { 0x8ec }
    SJP_LANDED, SJP_CRASHED: SkiJumpRunOut                  { 0x8f2 }
  END
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpPlay, 17:0x08fa - the frame loop of one jump.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpPlay;
BEGIN
  PlaySound(SND700_IN_RUN);                                 { 0x8fe }
  REPEAT
    ev.skijump.attemptDone := eventDone;                    { 0x906: Cmd-. (set elsewhere) }
    SkiJumpStepPhase;                                       { 0x90c }
    IF SkiJumpDrawFrame THEN                                { 0x912: reached x.pmax }
      IF ev.skijump.screen = 0 THEN                         { 0x91a }
        SkiJumpFlightView
      ELSE
        ev.skijump.attemptDone := TRUE                      { 0x926 }
  UNTIL ev.skijump.attemptDone                              { 0x92c }
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpScore, 17:0x0936 - the "Ski Jump Score" box; total = 3 x distance + 10 x style,
  in tenths. Frame: box A6-16, score A6-8; A6-272 is the compiler's Str255 temporary for
  FormatScore's result. D7 = dist. LINK -272 is 2 bytes more than these (270): presumably
  padding that keeps the Str255 temporary long-aligned.
  The literal pool lies in the reverse order of use (0xada ' Total Points' ... 0xb1c).
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpScore;
VAR
  dist:   INTEGER;           { D7 }
  unused: INTEGER;           { frame room no code uses }
  score:  LongWords;
  box:    Rect;
BEGIN
  IF eventDone OR (ev.skijump.phase = SJP_MISSED_TAKE_OFF) THEN   { 0x93c: a missed take-off }
    EXIT(SkiJumpScore);                                     { keeps the attempt score of 0 }
  ev.skijump.hudNextTick := 0;                              { 0x956 }
  SkiJumpUpdateDistance;                                    { 0x95a: one more frame of distance
                                                              if the speed is above 28; with
                                                              hudNextTick 0 it always rewrites
                                                              score.lo and redraws the HUD }
  flipRequest := FALSE;                                     { 0x95e }
  ShowMainPage;
  SetPort(@screenPort);                                     { 0x966 }
  SetRect(box, 36, 50, 230, 175);                           { 0x982 }
  InsetRect(box, -4, -4);
  FillRect(box, white);                                     { 0x99a }
  FrameRect(box);
  InsetRect(box, 2, 2);                                     { 0x9ae }
  PenSize(2, 2);
  FrameRect(box);
  PenSize(1, 1);                                            { 0x9c8 }
  score.all := 0;                                           { 0x9ca }
  dist := BSR(ev.skijump.distAccum, 8);                     { 0x9ce: LSR.L, kept as a word }
  dist := dist DIV 26;                                      { 0x9d6: tenths of a metre }
  IF dist > 615 THEN                                        { 0x9e0: over 61.5 m }
    PlaySound(SND700_RESULT_LONG_JUMP)
  ELSE
    PlaySound(SND700_RESULT);                               { 0x9f0 }
  MoveTo(75, 73);                                           { 0x9f8 }
  DrawString('Ski Jump Score');
  score.lo := dist;                                         { 0xa08 }
  MoveTo(46, 98);
  DrawString('Distance - ');                                { 0xa16 }
  DrawString(FormatScore(score, ST_SKI_JUMP));              { 0xa28 }
  DrawString(' meters');
  score.lo := dist * 3;                                     { 0xa34 }
  MoveTo(46, 118);
  DrawString(FormatScore(score, ST_SKI_JUMP));              { 0xa54 }
  DrawString(' Distance Points');
  MoveTo(50, 138);                                          { 0xa60 }
  score.lo := ev.skijump.style * 10;                        { 0xa6a }
  DrawString(FormatScore(score, ST_SKI_JUMP));              { 0xa84 }
  DrawString(' Style Points');
  MoveTo(46, 158);                                          { 0xa90 }
  score.lo := score.lo + dist * 3;                          { 0xa9a }
  DrawString(FormatScore(score, ST_SKI_JUMP));              { 0xab4 }
  DrawString(' Total Points');
  players[curPlayer].score.all := score.all                 { 0xac0: the attempt score }
END;

{ ------------------------------------------------------------------------------------------
  SkiJumpMain, 17:0x0b2c - called by RunState while the state is ST_SKI_JUMP.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SkiJumpMain;
BEGIN
  eventDone := FALSE;                                       { 0xb30 }
  REPEAT
    BeginTurn;                                              { 0xb34: next player / attempt }
    SkiJumpShowHill;
    FlushEvents(everyEvent, 0);                             { 0xb3c: INLINE $201F,$A032 }
    { The first frame, drawn before the start: it already moves the jumper one step on the
      in-run. Its result (end of screen reached) lands in eventDone, in practice FALSE }
    eventDone := SkiJumpDrawFrame;                          { 0xb46 }
    WaitForStart;                                           { 0xb50 }
    SkiJumpPlay;
    SkiJumpScore;                                           { 0xb58 }
    EndOfTurn;                                              { 0xb5c }
    CopyAltPageToScreen                                     { 0xb60 }
  UNTIL eventDone;
  SkiJumpCleanup                                            { 0xb6a }
END;
