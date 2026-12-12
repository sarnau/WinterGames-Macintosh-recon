{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - Biathlon, CODE 15 (3772 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_15.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_15.c). It is meant to compile to
  the same control flow, order of evaluation and memory accesses. It was put through the
  game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D- $R- $X- $SC+; tools/make_unit_test.py, which splits the unit over two slots): all 19
  routines come out byte-for-byte the game's, apart from the fields the linker fills in.
  Companion of HotDog.pas and SkiJump.pas, same conventions.

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 706 lines
  compiled without errors, 19 of 19 routines identical (1 with the TST.B allowance), and
  the object file byte for byte the same as the first run's. The routines fill all 3768
  bytes of CODE 15.

  What the compiler showed:
    - $SC+ for the whole unit: the ANDs and ORs stop early (0x436, 0xe9c, BiathlonMain);
    - BiathlonStepFrame runs inside `WITH ev.biathlon DO`. The record is a global, so its
      fields are still addressed absolutely, but the WITHs nested in it (heart, player)
      get address registers, as the game's code has them. Its `series` is
      `WITH aser^^`, which with A3 and A4 taken lives in the frame temp A6-20; as a
      pointer variable it took D4 from `tick`. The crosshair WITH in
      BiathlonCheckTargetHit and the anim WITH in BiathlonSkiStroke are nested for the
      same reason;
    - the right operand is evaluated first: `h + StringWidth(caption)`, `h + gap`,
      `left + width`, `mouse.v + y.pos.int`, `tick + 115200 DIV pulse32`, `pushPower +
      pushInc`, `x.vel.all + boost`, `misses * 50`, and `6 * 16 + 32` (loads 16, multiplies
      by 6);
    - `BAND(boost, 65535)`: written $FFFF the constant is the INTEGER -1;
    - locals are laid out from the top of the frame down in declaration order, register
      variables included; frame room no code uses is declared as unused (DrawHUDLabel 4,
      LoadSection 32, SkiSection 2, Score 2 bytes);
    - `label` is a reserved word in Pascal: the caption parameter is called caption. The
      EXIT at 0x5e2 had ended up inside a comment.

  What is original, because the machine code fixes it:
    - the procedures, their parameters, results and calling order, and the nesting of
      BiathlonCheckTargetHit inside BiathlonFireShot (it gets a static link, 0x528);
    - every constant, every global and field accessed, and the order of statements;
    - which variables live in registers and which in the frame, and the order of the
      declarations (see above). A value parameter that the compiler copies into a register
      (D5 in DrawHUDNumber, D4 in StepFrame) takes no frame slot;
    - WITH statements: the compiler loads the record address into A3/A4 once; where it
      addresses fields absolutely, the source had no WITH, or named the field fully inside one.
      A procedure without register variables keeps the WITH address in the frame instead
      (0x60, 0x2a4, 0x4f8);
    - AND/OR versus nested IFs: this compiler evaluates AND/OR into a byte with Scc and stops
      early when the first operand decides; nested IFs are plain branches. When a BOOLEAN
      variable is ORed with an Scc result, ANDI.W #1 normalises the byte (0xe9c; also
      CODE 14:0x606, CODE 17:0x94c);
    - EXIT(proc): a test that branches over a lone `bra` to the procedure end (0x5e8, 0xc76);
      at 0x4d6 the EXIT is the last statement of an IF body inside the FOR loop;
    - constant expressions are not folded: 6 * 16 + 32 at 0x39e is computed at run time.
  Inferred, not certain:
    - GameObject.motion. Two routines load the address of player twice, into two registers
      (here 0x664: lea a5@(-416),a3; lea a3@,a4; also CODE 18:0x2e2), and reach the coordinates
      through one register and saveUnder/anim through the other. That is what
      `WITH player, motion DO` compiles to when x and y sit in a record at offset 0 of
      GameObject. MoveActor and GroundHeightAt touch only those first 56 bytes
      (CODE 4:0x886, CODE 6:0x29e). The same layout explains why Hot Dog and Ski Jump address
      saveUnder and anim absolutely inside their coordinate WITHs;
    - targetsUp as a PACKED ARRAY OF BOOLEAN rather than a SET: each store masks the new value
      with 1 and merges it into the byte (0x476-0x490, 0x9bc-0x9d6), which is a packed-element
      assignment; a set difference or union would have no value operand;
    - the order of CASE arms (code order, assumed to be source order).
  What is ours: every name (CODE 15 has no MacsBug names), the type and constant names, and
  the comments.

  Conventions
    Addresses are CODE 15 offsets. Globals are A5-relative (see docs/globals.md).
    Fix16 (16.16 motion values) is a variant record, as in SkiJump.pas.
    BAND / BSR are the inline bit operations of Lisa/MPW Pascal; the compiled code
    zero-extends a word operand and uses AND.L / LSR.L.
    The literal pool after each procedure lies in the reverse order of use, as in CODE 17
    (0x3c 'Sect' before 0x40 'Biathlon'; 0x3e8 'Pulse' ... 0x404 'Speed').
  ============================================================================================ }

{ ---- declared elsewhere (shared units / main program), shown for reference ------------------ }
(*
CONST
  { game states and event constants: docs/enums.json }
  ST_BIATHLON  = 9;            { game state; also FormatScore's kind: 'M:SS.t' }
  ST_SKI_JUMP  = 11;           { FormatScore kind 'XX.X' (used for the penalty tenths) }
  ST_FINAL_STANDINGS = 14;     { FormatScore kind: the low byte as an integer }
  OVL_BIATHLON = 400;          { overlay base ID: LIMT/VEIN/ANIN/SPIN/SndT 400 }
  BT_FLAT = 0; BT_UPHILL = 1; BT_DOWNHILL = 2; BT_SHOOTING_RANGE = 3;
  SND400_HEARTBEAT = 1; SND400_SHOT = 4; SND400_SKI_PUSH = 5;
  STICK_NONE = 0;
  MV_X_AT_MAX = $0020; MV_X_ONLY = $0400; MV_Y_ONLY = $0800;
  EVMASK_MOUSE_DOWN = 2;  everyEvent = -1;

TYPE
  Fix16      = RECORD CASE INTEGER OF                                 { 16.16 fixed }
                 0: (all: LongInt);
                 1: (int, frac: INTEGER)
               END;
  LongWords  = RECORD CASE INTEGER OF                                 { a score }
                 0: (all: LongInt);
                 1: (hi, lo: INTEGER);
                 2: (b0, mins, secs, tenths: -128..127)               { a race time; ext.w:
                                                                        signed }
               END;
  VeinAxis   = RECORD accel, vel, vmin, vmax, pos, pmin, pmax: Fix16 END;
  Motion     = RECORD x, y: VeinAxis END;                             { 56 bytes; see header }
  ASerSeries = PACKED RECORD initFlags, delay: 0..255; last: INTEGER;
                      data: ARRAY [0..0] OF -128..127 END;
  ASerPtr    = ^ASerSeries;  ASerHandle = ^ASerPtr;
  AnimState  = PACKED RECORD nextTick: LongInt; aser: ASerHandle; cursor, flags: 0..255;
                      spin: SpinHandle END;
  SpriteRectRec = RECORD colsMinus1, rowsMinus1, patternRow: INTEGER; screenAddr: Ptr END;
                                                { DrawSprite's 10-byte erase record }
  GameObject = RECORD motion:    Motion;
                      saveUnder: ARRAY [0..1] OF Ptr;  { Ptr = ^SignedByte: 0x4a6 stores one
                                                         byte through it }
                      anim:      AnimState
               END;
  PlayerRec  = RECORD best, score: LongWords; ... END;               { 36 bytes }
  SectCourse = RECORD                                                 { resource 'Sect' 400 }
                 lastIndex: INTEGER;                                  { 31 }
                 section:   ARRAY [0..31] OF INTEGER                  { BT_*; the bound is ours }
               END;
  SectPtr = ^SectCourse;  SectHandle = ^SectPtr;

  BiathlonVars = RECORD                                               { ev.biathlon, A5-942 }
                   sect:          SectHandle;                         { -942 }
                   heart:         RECORD                              { -938; a record of its own:
                                    anim: AnimState;                    one WITH reaches both
                                    save: ARRAY [0..1] OF SpriteRectRec fields (0x634) }
                                  END;                                { -938, -924 }
                   sectionType:   INTEGER;                            { -904; BT_* }
                   screenIndex:   INTEGER;                            { -902; 0..lastIndex }
                   rangeShots:    INTEGER;                            { -900 }
                   shotsLeft:     INTEGER;                            { -898 }
                   misses:        INTEGER;                            { -896 }
                   hits:          INTEGER;                            { -894 }
                   pulse32:       INTEGER;                            { -892; 32 x beats/min }
                   nextBeatTick:  LongInt;                            { -890 }
                   pushPower:     INTEGER;                            { -886 }
                   pushInc:       INTEGER;                            { -884 }
                   pushCap:       INTEGER;                            { -882; INTEGER, so the
                                                                        compare at 0x80a is signed }
                   speedBarRect:  Rect;                               { -880 }
                   scratchRect:   Rect;                               { -872 }
                   crosshair:     Point;                              { -864 }
                                                                      { -860..-857 never used }
                   targetsUp:     PACKED ARRAY [0..4] OF BOOLEAN      { -856; target k at
                                                                        h = 206 + 17k }
                 END;

VAR  { A5 globals used here }
  player: GameObject;            { A5-416: the skier; on the range, the sight }
  animSet: AninHandle;   spriteSet: SpinHandle;
  ev: RECORD CASE INTEGER OF ... 9: (biathlon: BiathlonVars) ... END;
  players: ARRAY [1..8] OF PlayerRec;   curPlayer: 1..8;    eventDone: BOOLEAN;
  flipRequest, shownPage: BOOLEAN;   nextFrameTick: LongInt;
  screenPort, altPort: GrafPort;   backPort, frontPort: GrafPtr;
  savedCrsrPin: Rect;   theEvent: EventRecord;
*)

{ CODE 15. Entry points through the jump table: BiathlonInit and BiathlonMain (jt_count = 2). }

{$SC+}
{ ------------------------------------------------------------------------------------------
  BiathlonInit, 15:0x0000 - called by SetState when the state becomes ST_BIATHLON.
  Frame: s A6-256.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonInit;
VAR
  s: Str255;
BEGIN
  NumToString(1, s);                                        { 0x0c: the result is never used }
  OpenEventOverlay(OVL_BIATHLON, TRUE, 'Biathlon');         { 0x1c: 400, TRUE, @'Biathlon' }
  ev.biathlon.sect := SectHandle(GetResource('Sect', 400)); { 0x2a }
  UnloadSeg(@OpenEventOverlay)                              { 0x36: lea a5@(634) = its jump-
                                                              table entry; unloads CODE 5 }
END;

{ ------------------------------------------------------------------------------------------
  BiathlonCleanup, 15:0x004a - called by BiathlonMain only.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonCleanup;
BEGIN
  ReleaseResource(Handle(ev.biathlon.sect));                { 0x52 }
  CloseEventOverlay(OVL_BIATHLON)                           { 0x58 }
END;

{ ------------------------------------------------------------------------------------------
  BiathlonDrawHUDLabel, 15:0x0060 - a caption, drawn on the front page and copied to the back
  page. caption is a value parameter: the callee copies it (0x64-0x72).
  Frame: caption copy A6-256, labelRect A6-268, WITH temp A6-272. A6-260..-257 are never used.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonDrawHUDLabel(caption: Str255; h, v: INTEGER);
VAR
  unused: LongInt;           { A6-260..-257, never used }
  labelRect: Rect;
BEGIN
  SetPort(frontPort);                                       { 0x78 }
  SetRect(labelRect, h, v - 9, h + StringWidth(caption), v + 3);   { 0xa4 }
  MoveTo(h, v);                                             { 0xae }
  DrawString(caption);
  WITH frontPort^ DO                                        { 0xb6: temp in the frame }
    CopyBits(portBits, backPort^.portBits, labelRect, labelRect, srcCopy, NIL)   { 0xda }
END;

{ ------------------------------------------------------------------------------------------
  BiathlonDrawHUDNumber, 15:0x00e4 - a number right-aligned in a white field of the given
  width, on the front page, copied to the back page.
  Frame: s A6-256, padded A6-512, field A6-522; the Str255 temporary for CONCAT at A6-780.
  D5 = v (the parameter, copied), D6 = gap, D7 = left; A4 is the WITH temp. The two 2-byte
  holes A6-514 and A6-524 are the slots of D6 and D7.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonDrawHUDNumber(value, h, v, width: INTEGER);
VAR
  s: Str255;
  padded: Str255;
  gap: INTEGER;              { D6 }
  field: Rect;
  left: INTEGER;             { D7 }
BEGIN
  NumToString(value, s);                                    { 0xfc: ext.l }
  padded := CONCAT('  ', s);                                { 0x110: %_CAT(2, ...); the first
                                                              string pushed comes first }
  gap := width - StringWidth(padded);                       { 0x12a }
  left := h + gap;                                          { 0x132 }
  SetPort(frontPort);                                       { 0x13e }
  SetRect(field, left, v - 9, left + width, v);             { 0x158 }
  FillRect(field, white);                                   { 0x162 }
  MoveTo(left, v);
  DrawString(padded);                                       { 0x16e }
  WITH frontPort^ DO                                        { 0x170: movea a5@(-94),a4 }
    CopyBits(portBits, backPort^.portBits, field, field, srcCopy, NIL)   { 0x18c }
END;

{ ------------------------------------------------------------------------------------------
  BiathlonDrawShotCounts, 15:0x019e
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonDrawShotCounts;
BEGIN
  BiathlonDrawHUDNumber(ev.biathlon.hits, 261, 318, 24);    { 0x1b2 }
  BiathlonDrawHUDNumber(ev.biathlon.misses, 300, 318, 24);  { 0x1c6 }
  BiathlonDrawHUDNumber(ev.biathlon.shotsLeft, 340, 318, 24)   { 0x1da }
END;

{ ------------------------------------------------------------------------------------------
  BiathlonDrawPulse, 15:0x01e2 - beats per minute.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonDrawPulse;
BEGIN
  BiathlonDrawHUDNumber(BSR(ev.biathlon.pulse32, 5), 420, 318, 36)   { 0x1ec: LSR.L #5 }
END;

{ ------------------------------------------------------------------------------------------
  BiathlonDrawSpeedBar, 15:0x0204 - black up to the speed, light gray for the rest, then
  copied to the back page. speedBarRect is left as it was; scratchRect ends as its copy.
  D7 = vel (LongInt, a 4-byte slot); A4 is the WITH temp. LINK -260 leaves 256 bytes that no
  instruction touches: presumably an unused Str255 variable.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonDrawSpeedBar;
VAR
  unused: Str255;            { assumed, see above }
  vel: LongInt;              { D7 }
BEGIN
  SetPort(frontPort);                                       { 0x210 }
  vel := player.motion.x.vel.all;                           { 0x212 }
  IF vel > player.motion.x.vmax.all THEN                    { 0x216 }
    vel := player.motion.x.vmax.all;
  vel := BAND(BSR(vel, 12), 127);                           { 0x220: 6.0 -> 96 px }
  ev.biathlon.speedBarRect.right := vel + 32;               { 0x22e }
  ev.biathlon.scratchRect.left := ev.biathlon.speedBarRect.right;   { 0x238 }
  FillRect(ev.biathlon.speedBarRect, black);                { 0x246 }
  FillRect(ev.biathlon.scratchRect, ltGray);                { 0x250 }
  ev.biathlon.speedBarRect.right := ev.biathlon.scratchRect.right;  { 0x252 }
  ev.biathlon.scratchRect := ev.biathlon.speedBarRect;      { 0x258 }
  InsetRect(ev.biathlon.scratchRect, -1, -1);               { 0x270: with the frame }
  WITH frontPort^ DO                                        { 0x272: movea a5@(-94),a4 }
    CopyBits(portBits, backPort^.portBits, ev.biathlon.scratchRect,
             ev.biathlon.scratchRect, srcCopy, NIL);        { 0x28e }
  ev.biathlon.scratchRect := ev.biathlon.speedBarRect       { 0x290 }
END;

{ ------------------------------------------------------------------------------------------
  BiathlonDrawElapsedTime, 15:0x02a4 - the player's race clock, drawn on the back page and
  copied to the front page. Frame: timeRect A6-8, WITH temp A6-12.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonDrawElapsedTime;
VAR
  timeRect: Rect;
BEGIN
  SetPort(backPort);                                        { 0x2ac }
  SetRect(timeRect, 174, 309, 238, 318);                    { 0x2c2 }
  FillRect(timeRect, white);                                { 0x2cc }
  DrawScore(players[curPlayer].score.all, ST_BIATHLON, 174, 318);  { 0x2ec }
  WITH backPort^ DO                                         { 0x2f0: temp in the frame }
    CopyBits(portBits, frontPort^.portBits, timeRect, timeRect, srcCopy, NIL)    { 0x314 }
END;

{ ------------------------------------------------------------------------------------------
  BiathlonDrawHUD, 15:0x031a - the status line of a new screen. Its own FrameRect (0x3ce)
  draws into frontPort, which the label and number calls before it have set. Frame: caption
  A6-256.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonDrawHUD;
VAR
  caption: Str255;
BEGIN
  caption := 'Speed';                                         { 0x31e: the only caption copied
                                                              into a variable first }
  BiathlonDrawHUDLabel(caption, 60, 304);                     { 0x336 }
  BiathlonDrawHUDLabel('Time', 184, 304);                   { 0x346 }
  BiathlonDrawHUDLabel('Hit', 268, 304);                    { 0x356 }
  BiathlonDrawHUDLabel('Miss', 300, 304);                   { 0x366 }
  BiathlonDrawHUDLabel('Shots', 340, 304);                  { 0x376 }
  BiathlonDrawHUDLabel('Pulse', 426, 304);                  { 0x386 }
  BiathlonDrawShotCounts;                                   { 0x38a }
  BiathlonDrawPulse;
  SetRect(ev.biathlon.speedBarRect, 32, 309, 6 * 16 + 32, 318);   { 0x3ae: not folded, so
                                                              presumably named constants }
  ev.biathlon.scratchRect := ev.biathlon.speedBarRect;      { 0x3b0 }
  InsetRect(ev.biathlon.scratchRect, -1, -1);
  FrameRect(ev.biathlon.scratchRect);                       { 0x3ce }
  ev.biathlon.scratchRect := ev.biathlon.speedBarRect;      { 0x3d0 }
  BiathlonDrawSpeedBar;                                     { 0x3dc }
  BiathlonDrawElapsedTime
END;

{ ------------------------------------------------------------------------------------------
  BiathlonFireShot, 15:0x04f8 - a mouse click on the range. Returns TRUE after the fifth
  shot at this range. Frame: the WITH temp of the miss branch, A6-4.
  ------------------------------------------------------------------------------------------ }
FUNCTION BiathlonFireShot: BOOLEAN;

  { ----------------------------------------------------------------------------------------
    BiathlonCheckTargetHit, 15:0x040a - nested in BiathlonFireShot, but uses nothing of it.
    The crosshair against the standing targets; a hit knocks the target down.
    Frame: targetRect A6-8. D7 = target; A4 is the WITH temp.
    ---------------------------------------------------------------------------------------- }
  FUNCTION BiathlonCheckTargetHit: BOOLEAN;
  VAR
    targetRect: Rect;
    target: INTEGER;         { D7 }
  BEGIN
    BiathlonCheckTargetHit := FALSE;                        { 0x412 }
    SetRect(targetRect, 206, 112, 221, 127);                { 0x42a: target 0 }
    WITH ev.biathlon DO WITH crosshair DO                   { 0x42c: lea a5@(-864),a4 }
      IF (v > 112) AND (v < 127) THEN                       { 0x430: Scc, stops after the
                                                              first test when it fails }
        FOR target := 0 TO 4 DO                             { 0x446 }
        BEGIN
          IF ev.biathlon.targetsUp[target] THEN             { 0x454: btst }
            IF PtInRect(ev.biathlon.crosshair, targetRect) THEN   { 0x464 }
            BEGIN
              BiathlonCheckTargetHit := TRUE;               { 0x46a }
              ev.biathlon.targetsUp[target] := FALSE;       { 0x470-0x490 }
              RestoreSpriteBackgrounds(player.saveUnder[1]);   { 0x496 }
              RestoreSpriteBackgrounds(player.saveUnder[0]);   { 0x49e }
              player.saveUnder[1]^ := -1;                   { 0x4a6: erase record empty }
              player.saveUnder[0]^ := -1;
              SetPort(@screenPort);                         { 0x4b8 }
              FillRect(targetRect, black);                  { 0x4c2: the target goes black }
              SetPort(@altPort);                            { 0x4ca }
              FillRect(targetRect, black);
              EXIT(BiathlonCheckTargetHit)                  { 0x4d6 }
            END;
          OffsetRect(targetRect, 17, 0)                     { 0x4e2 }
        END
  END;

BEGIN { BiathlonFireShot }
  PlaySound(SND400_SHOT);                                   { 0x500 }
  ev.biathlon.nextBeatTick := TickCount + 60;               { 0x50e: no beat for a second }
  ev.biathlon.rangeShots := ev.biathlon.rangeShots + 1;     { 0x512 }
  ev.biathlon.shotsLeft := ev.biathlon.shotsLeft - 1;       { 0x51c }
  IF BiathlonCheckTargetHit THEN                            { 0x52a }
    ev.biathlon.hits := ev.biathlon.hits + 1                { 0x532 }
  ELSE
    { the address of the player's time is put in the frame and never used: perhaps a miss
      once added its 5 s here, before the misses counter took over (BiathlonScore) }
    WITH players[curPlayer].score DO                        { 0x53e: temp A6-4 }
      ev.biathlon.misses := ev.biathlon.misses + 1;         { 0x554 }
  BiathlonFireShot := ev.biathlon.rangeShots >= 5;          { 0x55e: sge, neg.b }
  BiathlonDrawShotCounts                                    { 0x56c }
END;

{ ------------------------------------------------------------------------------------------
  BiathlonSetTerrainPush, 15:0x0574 - push power per frame and its cap for a section type;
  resets the stored power.
  The caps $A100 and $F100 are meant as fractions 0.63 and 0.94 (BiathlonSkiStroke adds the
  power to x.vel as an unsigned word), but the fields are INTEGERs and BiathlonStepFrame
  compares them signed (0x80a): both caps are negative. On flat ground and downhill the first
  frame of build-up already exceeds them and the power jumps to the cap; uphill the
  increment $A000 stays below the cap for one frame and wraps past $7FFF on the second,
  which is capped too (docs/original_bugs.md 1.5).
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonSetTerrainPush(terrain: INTEGER);
BEGIN
  CASE terrain OF                                           { 0x578: SUBQ chain; no OTHERWISE }
    BT_FLAT:                                                { 0x58c }
      BEGIN
        ev.biathlon.pushCap := -24320;                      { $A100 }
        ev.biathlon.pushInc := 3072                         { $0C00 }
      END;
    BT_UPHILL:                                              { 0x59a: once the climb starts }
      BEGIN
        ev.biathlon.pushCap := -24320;                      { $A100 }
        ev.biathlon.pushInc := -24576;                      { $A000 }
        player.motion.x.accel.all := -4096                  { 0x5a6: -$1000, drag -0.0625 }
      END;
    BT_DOWNHILL:                                            { 0x5b0 }
      BEGIN
        ev.biathlon.pushCap := -3840;                       { $F100 }
        ev.biathlon.pushInc := 7936                         { $1F00 }
      END;
    BT_SHOOTING_RANGE:                                      { 0x5be }
      BEGIN
        ev.biathlon.pushCap := 0;
        ev.biathlon.pushInc := 0
      END
  END;
  ev.biathlon.pushPower := 0                                { 0x5c6 }
END;

{ ------------------------------------------------------------------------------------------
  BiathlonStepFrame, 15:0x05d2 - one frame, once the VBL has shown the last one: draw the
  heart and the skier (on the range: the sight at the mouse) on the back page, ask for a
  flip, move the skier, count the pulse down, time the heartbeat, build up push power.
  Returns TRUE when the X move was clamped at x.pmax (512): the end of the screen.
  Frame: WITH temp for aser^^ A6-20, mouse A6-14, savedPort A6-8, h A6-4. D4 = tick (the
  parameter, copied), D5 = step, D6 = v, D7 = page. A3/A4 are WITH temps.
  ------------------------------------------------------------------------------------------ }
FUNCTION BiathlonStepFrame(tick: LongInt): BOOLEAN;
VAR
  page:      INTEGER;        { D7 }
  h:         INTEGER;        { also used for the move flags (one slot, A6-4) }
  savedPort: GrafPtr;
  v:         INTEGER;        { D6 }
  mouse:     Point;
  step:      INTEGER;        { D5 }
BEGIN
  BiathlonStepFrame := FALSE;                               { 0x5de }
  { 0x5e2: the last frame is not shown yet: nothing this pass }
  IF flipRequest THEN EXIT(BiathlonStepFrame);
  { The rest is inside WITH ev.biathlon, a global, so its fields are still addressed
    absolutely; but the WITHs nested in it get address registers (heart, player) }
  WITH ev.biathlon DO
  BEGIN
  GetPort(savedPort);                                       { 0x5f0 }
  IF shownPage THEN                                         { 0x5f2 }
  BEGIN
    backPort := @screenPort;  frontPort := @altPort;  page := 0
  END
  ELSE
  BEGIN
    backPort := @altPort;  frontPort := @screenPort;  page := 1
  END;
  SetPort(backPort);                                        { 0x622 }
  RestoreSpriteBackgrounds(player.saveUnder[page]);         { 0x630 }
  WITH heart DO                                             { 0x634: lea a5@(-938),a3 }
    DrawSprite(294, 490, @save[page], CurrentAnimFrame(anim)^,
               backPort^.portBits);                        { 0x660 }

  WITH player, motion DO                                    { 0x664: A3 = player,
                                                              A4 = player.motion (lea a3@,a4) }
  BEGIN
    IF ev.biathlon.sectionType = BT_SHOOTING_RANGE THEN     { 0x66a }
    BEGIN
      GetMouse(mouse);                                      { 0x676 }
      h := mouse.h;                                         { 0x678 }
      v := mouse.v + y.pos.int;                             { 0x67e: the sight drifts by y.pos }
      ev.biathlon.crosshair.h := h;                         { 0x688 }
      ev.biathlon.crosshair.v := v
    END
    ELSE
    BEGIN
      h := x.pos.int;                                       { 0x694 }
      v := y.pos.int
    END;
    DrawSpriteSaveUnder(v, h, saveUnder[page], CurrentAnimFrame(anim)^,
                        backPort^.portBits)                { 0x6c2 }
  END;
  flipRequest := TRUE;                                      { 0x6c6 }

  WITH player DO                                            { 0x6cc: lea a5@(-416),a3 again }
  BEGIN
    h := MV_X_ONLY;                                         { 0x6d0 }
    MoveActor(motion, h);                                   { 0x6dc: movel a3 = @motion }
    IF BAND(h, MV_X_AT_MAX) <> 0 THEN                       { 0x6e0 }
      BiathlonStepFrame := TRUE;
    IF ev.biathlon.sectionType <> BT_SHOOTING_RANGE THEN    { 0x6f6 }
      IF GroundHeightAt(motion) THEN                        { 0x702: next LIMT segment }
        IF ev.biathlon.sectionType = BT_UPHILL THEN         { 0x70a: the climb starts }
        BEGIN
          BiathlonSetTerrainPush(BT_UPHILL);                { 0x716 }
          SetAnimation(anim, 1, animSet, spriteSet)         { 0x72a: climbing stride }
        END;
    h := MV_Y_ONLY;                                         { 0x72e }
    MoveActor(motion, h)                                    { 0x73a }
  END;

  ev.biathlon.pulse32 := ev.biathlon.pulse32 - 1;           { 0x73e: resting }
  IF ev.biathlon.pulse32 < 1920 THEN                        { 0x748: 60 beats/min }
    ev.biathlon.pulse32 := 1920;
  IF tick >= ev.biathlon.nextBeatTick THEN                  { 0x756 }
  BEGIN
    ev.biathlon.nextBeatTick := tick + 115200 DIV ev.biathlon.pulse32;   { 0x76a: %I_DIV4 }
    WITH heart.anim DO                                      { 0x776: lea a5@(-938),a3 }
    BEGIN
      cursor := 0;                                          { 0x77c: restart the heart }
      nextTick := tick + 15                                 { 0x786 }
    END;
    IF ev.biathlon.sectionType = BT_SHOOTING_RANGE THEN     { 0x788 }
    BEGIN
      PlaySound(SND400_HEARTBEAT);                          { 0x794 }
      player.motion.y.pos.all := 0                          { 0x798: the sight snaps back }
    END
  END;

  IF ev.biathlon.sectionType <> BT_SHOOTING_RANGE THEN      { 0x79c }
    WITH player, anim, aser^^ DO                            { 0x7a4: A3 = player, A4 = anim,
                                                              aser^^ in the frame temp A6-20 }
    BEGIN
      IF BAND(flags, $80) <> 0 THEN                         { 0x7c2 }
        step := 2
      ELSE
        step := 1;                                          { 0x7d0 }
      IF cursor + step < last THEN                          { 0x7d2 }
        IF data[cursor + step] < 0 THEN                     { 0x7f4: the next frame pushes }
        BEGIN
          ev.biathlon.pushPower := ev.biathlon.pushPower + ev.biathlon.pushInc;   { 0x7fa }
          IF ev.biathlon.pushPower > ev.biathlon.pushCap THEN   { 0x80a: signed }
            ev.biathlon.pushPower := ev.biathlon.pushCap    { 0x810 }
        END
    END
  END
END;

{ ------------------------------------------------------------------------------------------
  BiathlonResetRunStats, 15:0x0820 - start of a run.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonResetRunStats;
BEGIN
  ev.biathlon.pulse32 := 1920;                              { 0x824: 60 beats/min }
  ev.biathlon.nextBeatTick := 0;
  ev.biathlon.shotsLeft := 20;                              { 0x82e: 4 ranges x 5 }
  ev.biathlon.misses := 0;
  ev.biathlon.hits := 0
END;

{ ------------------------------------------------------------------------------------------
  BiathlonLoadSection, 15:0x0840 - set up course screen screenIndex.
  Frame: picName A6-256. D6 = savedVel, D7 = i (both loops). LINK -294 is 32 bytes more
  than these need (256 + 4 + 2): an unused 32-byte variable, or padding.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonLoadSection;
VAR
  picName: Str255;
  savedVel: LongInt;         { D6 }
  i: INTEGER;                { D7: one variable for both loops, as only D6-D7 are saved }
  unused: ARRAY [0..15] OF INTEGER;   { 32 bytes no code uses }
BEGIN
  IF ev.biathlon.screenIndex = 0 THEN                       { 0x848 }
    BiathlonResetRunStats
  ELSE
  BEGIN
    RestoreSpriteBackgrounds(player.saveUnder[1]);          { 0x858 }
    RestoreSpriteBackgrounds(player.saveUnder[0])
  END;
  ev.biathlon.sectionType :=
    ev.biathlon.sect^^.section[ev.biathlon.screenIndex];    { 0x870 }
  CASE ev.biathlon.sectionType OF                           { 0x876: SUBQ chain; no OTHERWISE }
    BT_FLAT:           picName := 'Bflat.pic';              { 0x88a }
    BT_UPHILL:         picName := 'Bup.pic';                { 0x89a }
    BT_DOWNHILL:       picName := 'Bdown.pic';              { 0x8a8 }
    BT_SHOOTING_RANGE: picName := 'Bshoot.pic'              { 0x8b8 }
  END;
  LoadPicFile(picName);                                     { 0x8ca }
  IF ev.biathlon.screenIndex = ev.biathlon.sect^^.lastIndex THEN   { 0x8d8: last screen }
  BEGIN
    { the finish line, sprite 23, into the alternate page with the player's second erase
      record, which is then marked empty so that it is never restored }
    DrawSpriteSaveUnder(183, 333, player.saveUnder[1], GetSpriteFrame(spriteSet, 23)^,
                        altPort.portBits);                 { 0x8fe }
    player.saveUnder[1]^ := -1;                             { 0x906 }
    CopyAltPageToScreen                                     { 0x90a }
  END;
  savedVel := player.motion.x.vel.all;                      { 0x90e }
  IF ev.biathlon.sectionType = BT_UPHILL THEN               { 0x912 }
  BEGIN
    InitActor(401, 400, 0);                                 { 0x924: LIMT 401, the flat VEIN
                                                              400, anim 0 }
    BiathlonSetTerrainPush(BT_FLAT);                        { 0x92a: flat until the climb }
    player.motion.y.pos.int := 254                          { 0x92e }
  END
  ELSE
  BEGIN
    InitActor(ev.biathlon.sectionType + 400, ev.biathlon.sectionType + 400,
              ev.biathlon.sectionType);                     { 0x94e }
    BiathlonSetTerrainPush(ev.biathlon.sectionType)         { 0x956 }
  END;
  SetAnimation(ev.biathlon.heart.anim, 4, animSet, spriteSet);   { 0x96a }
  FOR i := 0 TO 1 DO                                        { 0x96e: the pages }
    ev.biathlon.heart.save[i].colsMinus1 := -1;          { 0x97c: a word, unlike the
                                                              byte stores through saveUnder }
  IF ev.biathlon.screenIndex <> 0 THEN                      { 0x98a: speed carries over }
    player.motion.x.vel.all := savedVel;
  BiathlonDrawHUD;                                          { 0x994 }
  FlushEvents(everyEvent, 0);                               { 0x9a0: INLINE $201F,$A032 }
  ResetMouseStick;                                          { 0x9a2 }
  IF ev.biathlon.sectionType = BT_SHOOTING_RANGE THEN       { 0x9a6 }
  BEGIN
    ev.biathlon.rangeShots := 0;                            { 0x9ae }
    FOR i := 0 TO 4 DO                                      { 0x9b2: the targets }
      ev.biathlon.targetsUp[i] := TRUE;                { 0x9b6-0x9d6 }
    SetCrsrPin(savedCrsrPin);                               { 0x9e4 }
    SetMousePos(248, 40)                                    { 0x9f0: h 248, v 40 }
  END;
  IF ev.biathlon.screenIndex = 0 THEN                       { 0x9f4 }
  BEGIN
    { the first frame, drawn before the start. Its result is popped into D0 and dropped:
      an IF with an empty THEN, whose branch to the next instruction the compiler left out
      (or a function called as a statement, if the compiler allowed it) }
    IF BiathlonStepFrame(TickCount) THEN ;                  { 0xa00 }
    WaitForStart                                            { 0xa06 }
  END
END;

{ ------------------------------------------------------------------------------------------
  BiathlonSkiStroke, 15:0x0a3a - a new mouse-stick direction: the pulse rises 1/32 of the way
  to 140, the stride moves on, and a stroke onto a push frame adds the stored push power.
  D6 = step, D7 = boost (LongInt); A4, A3 are WITH temps.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonSkiStroke;
VAR
  step: INTEGER;             { D6 }
  boost: LongInt;            { D7 }
BEGIN
  ev.biathlon.pulse32 := ev.biathlon.pulse32 + BSR(4480 - ev.biathlon.pulse32, 5);   { 0xa42 }
  IF ev.biathlon.sectionType <> BT_SHOOTING_RANGE THEN      { 0xa5c }
    WITH player DO WITH anim, aser^^ DO                     { 0xa66: A4 = player.anim,
                                                              A3 = aser^ }
    BEGIN
      IF BAND(flags, $80) <> 0 THEN                         { 0xa82 }
        step := 2
      ELSE
        step := 1;                                          { 0xa8a }
      cursor := cursor + step;                              { 0xa8c }
      IF cursor > last THEN                                 { 0xaa2 }
        cursor := 0;
      IF data[cursor] < 0 THEN                              { 0xab6: a push frame }
      BEGIN
        cursor := cursor + 1;                               { 0xabc: skip the marker }
        boost := ev.biathlon.pushPower;                     { 0xaca: ext.l }
        boost := BAND(boost, 65535);                        { 0xad4: unsigned 0..0.99 }
        player.motion.x.vel.all := player.motion.x.vel.all + boost;   { 0xadc }
        PlaySound(SND400_SKI_PUSH)                          { 0xaea }
      END;
      IF cursor > last THEN                                 { 0xaf6 }
        cursor := 0;
      ev.biathlon.pushPower := 0                            { 0xb02: every stroke spends it }
    END
END;

{ ------------------------------------------------------------------------------------------
  BiathlonSkiSection, 15:0x0b0e - the frame loop of one screen: skiing or shooting.
  D5 = clockCount, D6 = done, D7 = now; A4 is the WITH temp. LINK -10 is 2 bytes more than
  the three need (2 + 2 + 4), as in SkiJumpScore.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonSkiSection;
VAR
  clockCount: INTEGER;       { D5: tenths since the last pulse redraw }
  done: BOOLEAN;             { D6 }
  now: LongInt;              { D7; also used for pulse32^2 (0xc24) }
  unused: INTEGER;           { frame room no code uses }
BEGIN
  clockCount := 0;                                          { 0xb16 }
  REPEAT
    now := TickCount;                                       { 0xb1a }
    done := eventDone;                                      { 0xb1e }
    IF GetOSEvent(EVMASK_MOUSE_DOWN, theEvent) THEN         { 0xb2c }
      IF ev.biathlon.sectionType = BT_SHOOTING_RANGE THEN   { 0xb34 }
        done := BiathlonFireShot;                           { 0xb3e: TRUE after 5 shots }
    IF NOT done THEN                                        { 0xb44: eori.b #1 }
    BEGIN
      done := BiathlonStepFrame(now);                       { 0xb52 }
      WITH player.motion DO                                 { 0xb58: lea a5@(-416),a4 }
      BEGIN
        StepAnimation(player.anim, now);                    { 0xb62 }
        StepAnimation(ev.biathlon.heart.anim, now);         { 0xb6c }
        IF x.pos.int > 380 THEN                             { 0xb70: the finish }
          IF ev.biathlon.screenIndex = ev.biathlon.sect^^.lastIndex THEN   { 0xb82 }
            done := TRUE                                    { 0xb86 }
      END;
      IF now >= nextFrameTick THEN                          { 0xb88: the race clock }
        WITH players[curPlayer].score DO                    { 0xb9c: A4 }
        BEGIN
          nextFrameTick := nextFrameTick + 6;               { 0xba0: 1/10 s }
          tenths := tenths + 1;                             { 0xba4 }
          IF tenths > 9 THEN                                { 0xbb0 }
          BEGIN
            tenths := 0;                                    { 0xbb8 }
            secs := secs + 1;
            IF secs > 59 THEN                               { 0xbc8 }
            BEGIN
              secs := secs - 60;                            { 0xbd0 }
              mins := mins + 1
            END;
            IF ev.biathlon.sectionType <> BT_SHOOTING_RANGE THEN   { 0xbea: once a second }
              BiathlonDrawSpeedBar
          END;
          BiathlonDrawElapsedTime;                          { 0xbf6 }
          clockCount := clockCount + 1;                     { 0xbfa }
          IF clockCount >= 8 THEN                           { 0xbfc }
          BEGIN
            clockCount := 0;
            BiathlonDrawPulse                               { 0xc04 }
          END
        END
    END;
    IF ev.biathlon.sectionType = BT_SHOOTING_RANGE THEN     { 0xc08 }
    BEGIN
      { the sight drifts down at pulse^2 * 7/512 (16.16), reset on every heartbeat }
      now := ORD4(ev.biathlon.pulse32) * ev.biathlon.pulse32;   { 0xc20: %I_MUL4 }
      player.motion.y.vel.all := BSR(now, 7) + BSR(now, 8) + BSR(now, 9)   { 0xc38 }
    END
    ELSE IF ReadMouseStick <> STICK_NONE THEN               { 0xc44: tst.b, a new direction }
      BiathlonSkiStroke                                     { 0xc48 }
  UNTIL eventDone OR done                                   { 0xc4c: two BOOLEANs, no ANDI }
END;

{ ------------------------------------------------------------------------------------------
  BiathlonScore, 15:0x0c60 - the "Biathlon Score" box. The final time is the clock plus 5 s
  per miss, added to the player's time in place.
  Frame: box A6-16, score A6-8; A6-272 is the Str255 temporary for FormatScore. D7 = dist;
  A4 is the WITH temp. LINK -272 is 2 bytes more than these need, as in SkiJumpScore.
  The layout of the procedure is SkiJumpScore's: dist is declared and stored but never
  assigned here (docs/original_bugs.md 2.7).
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonScore;
VAR
  dist:   INTEGER;           { D7; never assigned }
  unused: INTEGER;           { frame room no code uses }
  score:  LongWords;
  box:    Rect;
BEGIN
  flipRequest := FALSE;                                     { 0xc68 }
  ShowMainPage;
  IF eventDone THEN                                         { 0xc70 }
    EXIT(BiathlonScore);
  SetPort(@screenPort);                                     { 0xc80 }
  SetRect(box, 36, 50, 230, 150);                           { 0xc96 }
  InsetRect(box, -4, -4);
  FillRect(box, white);                                     { 0xcae }
  FrameRect(box);
  InsetRect(box, 2, 2);                                     { 0xcc2 }
  PenSize(2, 2);
  FrameRect(box);
  PenSize(1, 1);                                            { 0xcdc }
  score.all := 0;                                           { 0xcde }
  MoveTo(75, 73);
  DrawString('Biathlon Score');                             { 0xcf0 }
  score.lo := dist;                                         { 0xcf2: an unset register }
  MoveTo(46, 98);
  DrawString('Total Time:');                                { 0xd04 }
  MoveTo(170, 98);
  DrawString(FormatScore(players[curPlayer].score, ST_BIATHLON));       { 0xd2e }
  score.tenths := ev.biathlon.misses;                       { 0xd30: the low byte only }
  MoveTo(46, 118);
  DrawString(FormatScore(score, ST_FINAL_STANDINGS));       { 0xd50: prints the low byte }
  DrawString(' Missed x 5');                                { 0xd56 }
  MoveTo(182, 118);                                         { 0xd60 }
  score.lo := ev.biathlon.misses * 50;                      { 0xd62: tenths of a second }
  DrawString(FormatScore(score, ST_SKI_JUMP));              { 0xd7c: 'XX.X' }
  MoveTo(150, 123);                                         { 0xd86 }
  LineTo(220, 123);
  WITH players[curPlayer].score DO                          { 0xda0: A4 }
    WHILE ev.biathlon.misses > 0 DO                         { 0xda4 }
    BEGIN
      secs := secs + 5;                                     { 0xdaa }
      ev.biathlon.misses := ev.biathlon.misses - 1;         { 0xdb6 }
      IF secs > 59 THEN                                     { 0xdc0 }
      BEGIN
        secs := secs - 60;                                  { 0xdc8 }
        mins := mins + 1
      END
    END;
  MoveTo(46, 143);                                          { 0xdec }
  DrawString('Total');
  MoveTo(170, 143);                                         { 0xdfc }
  DrawString(FormatScore(players[curPlayer].score, ST_BIATHLON))       { 0xe1c }
END;

{ ------------------------------------------------------------------------------------------
  BiathlonMain, 15:0x0e54 - called by RunState while the state is ST_BIATHLON.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BiathlonMain;
BEGIN
  eventDone := FALSE;                                       { 0xe58 }
  REPEAT
    BeginTurn;                                              { 0xe5c: next player }
    ev.biathlon.screenIndex := 0;                           { 0xe60 }
    REPEAT
      BiathlonLoadSection;                                  { 0xe64 }
      nextFrameTick := TickCount + 6;                       { 0xe70 }
      BiathlonSkiSection;                                   { 0xe74 }
      ReleaseLIMT;                                          { 0xe78 }
      ev.biathlon.screenIndex := ev.biathlon.screenIndex + 1   { 0xe7c }
    UNTIL eventDone OR (ev.biathlon.screenIndex > ev.biathlon.sect^^.lastIndex);   { 0xe86 }
    BiathlonScore;                                          { 0xea2 }
    EndOfTurn                                               { 0xea6 }
  UNTIL eventDone;                                          { 0xeaa }
  BiathlonCleanup                                           { 0xeb0 }
END;
