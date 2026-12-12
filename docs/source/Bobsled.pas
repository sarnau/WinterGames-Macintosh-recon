{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - Bobsled: CODE 16 (300 bytes, setup) and CODE 8
  (2812 bytes, run)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_16.s, CODE_8.s) and checked statement by statement
  against it and against the Ghidra decompile (extracted/ghidra/decomp/CODE_16.c, CODE_8.c).
  It is meant to compile to the same control flow, order of evaluation and memory accesses.
  It was put through the game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in
  LisaEm (options $D- $R- $X- $SC+; tools/make_unit_test.py, split over two slots): all 12
  routines, BobsledInit in CODE 16 and the 11 in CODE 8, come out byte-for-byte the game's,
  apart from the fields the linker fills in. In BobsledDrawFrame the game also saves D3,
  the code generator difference described in docs/architecture.md. The full rebuild of
  12 Dec 2026 (tools/recompile_all.sh) confirmed it: 600 lines compiled without errors,
  12 of 12 routines identical, and the object file byte for byte the same as the first
  run's. With BobsledHead.a for 0x000-0x195, all 2808 bytes of CODE 8 now come from
  source; BobsledInit is CODE 16's only routine. Companion of HotDog.pas,
  SkiJump.pas and Biathlon.pas, same conventions.

  What the compiler showed:
    - $SC+ for the whole unit;
    - the frames: locals are laid out from the top down in declaration order, register
      variables included, but the names of one list from the last up. BobsledRun's locals,
      which its local procedures reach through the static link, are therefore declared one
      per line. BobsledDrawFrame's frame has 12 bytes no code uses, declared as unused
      (A6-18..-11, -34, -38); BobsledPlayRun's order is clockChanged, oldX, moveFlags,
      mouse, oldY;
    - the right operand is evaluated first: `y.pos.int + centreIdx`,
      `centreIdx + 6 * curSeverity` (sled^ is loaded before the multiply), `curSeverity * 3`;
    - the typed handles need casts: `TrakHandle(GetDetachedResource(...))`,
      `DisposHandleAnyZone(Handle(...))`. The casts compile to no code.

  What is original, because the machine code fixes it:
    - the procedures, their parameters, results and calling order, and the nesting: six
      procedures (0x50c, 0x66e, 0x760, 0x7fc, 0x816, 0x8da) are local to BobsledRun. Each
      gets the static link as its only argument and reaches BobsledRun's frame through it
      (A4; A3 in BobsledPlayRun, A0 in BobsledNextSegment); the siblings pass the same link on (`movel fp@(8),sp@-`).
      So the state of a run (segment, frame, loop counters, pictures, severity, steering,
      clocks) is local to BobsledRun, not in ev.bobsled;
    - every constant, every global and field accessed, and the order of statements;
    - which variables live in registers and which in the frame. The LINK size counts the
      register variables (BobsledReadInput: 4 + 2 in the frame + D4 4, D5 2, D6 4, D7 2 = 18;
      a byte variable in a register takes a 2-byte slot, BobsledInit); a WITH temp in the
      frame counts too (BobsledPlayRun 16). D3 in BobsledDrawFrame is saved but only holds
      a Random result while D0-D2 are stacked (0x382): a compiler temporary;
    - WITH statements: the compiler loads the record address into A3/A4 once; where it
      addresses fields absolutely, the source had no WITH, or named the field fully inside
      one. When both address registers are taken, the inner WITH goes to the frame
      (BobsledPlayRun 0x9cc: A4 = player, A6-16 = player.motion, `movel a4,fp@(-16)`);
    - AND/OR versus nested IFs: AND evaluates into a byte with Scc and stops early when the
      first operand decides; nested IFs are plain branches;
    - EXIT(proc): a test that branches over a lone `bra` to the procedure end (0x398, 0x8f8),
      or a `bra` to the end as the last statement of an IF part (0x888);
    - GOTO: in BobsledPlayRun the IF inside the WHILE ends with a branch past the loop
      (0xa08 -> 0xa0c); no structured statement compiles to that, so the source had a GOTO;
    - constant expressions are not folded: $10000 shifted right by 1 at 0x5f4 and 0x608.
  Reconstruction choices, each confirmed by the byte-identical recompile:
    - GameObject.motion (see Biathlon.pas). Confirmed here by size: GetVEIN (CODE 4:0x2aa)
      copies exactly 56 bytes, the two axes, into the record it is given (0x770), and
      BobsledPlayRun opens `WITH player, motion` (0x9cc);
    - the order of CASE arms (code order). In BobsledLoadSegment
      that gives the order 0, 2, 1, 3/4.
  What is ours: every name (CODE 8 and 16 have no MacsBug names), the type and constant
  names, and the comments.

  CODE 8 starts with hand-written assembly: a 20-byte variable block (0x00-0x13,
  miniMapVars in Ghidra: the path pointer at +0, the curve flag at +18), the
  mini-map routines MiniMapResetPath 0x14, MiniMapStartSegment 0x20 and MiniMapPlotAndStep
  0x78, and their path table (0xfe-0x195). They use MOVEM, DIVS and direct screen writes
  and were not compiled from Pascal; they are declared EXTERNAL below and described in
  docs/events.md ("Mini-map"). Their source is BobsledHead.a, which re-assembles to the
  bytes 0x000-0x195 (tools/reasm.py tools/reasm_specs/code8.json ... --verify).

  Conventions
    Addresses are CODE 8 offsets unless marked 16:. Globals are A5-relative (see
    docs/globals.md). Fix16 is a variant record, as in SkiJump.pas. BAND / BSR / BSL are the
    inline bit operations of Lisa/MPW Pascal (AND.L / LSR.L / LSL.L on the zero-extended
    operand). The literal pool after each procedure lies in the reverse order of use
    (16:0x114 'Sled', 0x118 'Trak', 0x11c 'Part', 0x120 'BobSled').
  ============================================================================================ }

{ ---- declared elsewhere (shared units / main program), shown for reference ------------------ }
(*
CONST
  { game states and event constants: docs/enums.json }
  ST_BOBSLED = 13;             { FormatScore kind: 'M:SS.t' }
  OVL_BOBSLED = 502;           { overlay opened: 'BobSled', SPIN/SndT 502 }
  OVL_BOBSLED_CLOSE = 500;     { ID passed to CloseEventOverlay }
  BP_FINISH = 0; BP_STRAIGHT = 1; BP_STRAIGHT_ALT = 2; BP_CURVE_POS = 3; BP_CURVE_NEG = 4;
  BC_NONE = 0; BC_AT_MAX_INDEX = 1; BC_AT_INDEX_0 = 2;
  SND502_CURVE_RUMBLE = 1; SND502_STRAIGHT_RUN = 2; SND502_CRASH = 3;
  everyEvent = -1;  cmdKey = $100;  charCodeMask = $FF;

TYPE
  Fix16      = RECORD CASE INTEGER OF 0: (all: LongInt); 1: (int, frac: INTEGER) END;
  LongWords  = RECORD CASE INTEGER OF
                 0: (all: LongInt);
                 1: (hi, lo: INTEGER);
                 2: (b0, mins, secs, tenths: -128..127)               { a race time }
               END;
  VeinAxis   = RECORD accel, vel, vmin, vmax, pos, pmin, pmax: Fix16 END;
  Motion     = RECORD x, y: VeinAxis END;          { 56 bytes: GetVEIN, MoveActor }
  GameObject = RECORD motion: Motion; saveUnder: ARRAY [0..1] OF Ptr; anim: AnimState END;
  SpriteRectRec = RECORD colsMinus1, rowsMinus1, patternRow: INTEGER; screenAddr: Ptr END;
  PlayerRec  = RECORD best, score: LongWords; ... END;               { 36 bytes }

  TrakSegment = RECORD partType, count: -128..127 END;               { 'Trak' 500 }
  TrakList    = ARRAY [0..25] OF TrakSegment;  TrakHandle = ^^TrakList;
  PartFrame   = RECORD picA, picB, severity, unused: -128..127 END;  { 'Part' 500..504 }
  PartList    = ARRAY [0..9] OF PartFrame;     PartHandle = ^^PartList;   { bounds ours }
  SledPos     = RECORD dx, dy, frame, steerGain: -128..127 END;
  SledTable   = RECORD                                                { 'Sled' 500 }
                  centreIdx, maxIdx: INTEGER;                         { 16, 32 }
                  pos: ARRAY [0..32] OF SledPos
                END;
  SledHandle  = ^^SledTable;

  BobsledVars = RECORD                                                { ev.bobsled, A5-942 }
                  trak:             TrakHandle;                       { -942 }
                  parts:            ARRAY [0..4] OF PartHandle;       { -938; by part type }
                  chuteSpritesA:    SpinHandle;                       { -918; SPIN 501 }
                  chuteSpritesB:    SpinHandle;                       { -914; SPIN 502 }
                  markerSave:       ARRAY [0..1] OF Ptr;              { -910; erase records }
                  speedIconSave:    ARRAY [0..1] OF Ptr;              { -902 }
                  sled:             SledHandle;                       { -894 }
                  sledIndex:        INTEGER;                          { -890; 0..32 }
                  rimTicks:         INTEGER;                          { -888 }
                  crashSide:        0..2;                             { -886; BC_*: 0 = none,
                                                                        else +8 gives crash
                                                                        sprite 9 or 10 }
                  onFinishStraight: BOOLEAN;                          { -885 }
                  inCurve:          BOOLEAN;                          { -884 }
                  runOver:          BOOLEAN                           { -883 }
                END;

VAR  { A5 globals used here }
  player: GameObject;            { A5-416: the sled; x = along the track, y = across }
  spriteSet: SpinHandle;
  ev: RECORD CASE INTEGER OF ... 13: (bobsled: BobsledVars) ... END;
  players: ARRAY [1..8] OF PlayerRec;   curPlayer: 1..8;    eventDone: BOOLEAN;
  flipRequest, shownPage: BOOLEAN;   nextFrameTick: LongInt;   theEvent: EventRecord;
  screenPort, altPort: GrafPort;   backPort, frontPort: GrafPtr;
*)

{ CODE 8 assembly (see the header) }
PROCEDURE MiniMapResetPath;                         EXTERNAL;   { 0x14 }
PROCEDURE MiniMapStartSegment(steps, curved: INTEGER); EXTERNAL; { 0x20 }
PROCEDURE MiniMapPlotAndStep;                       EXTERNAL;   { 0x78 }

{ ==========================================================================================
  CODE 16. One entry point through the jump table: BobsledInit (jt_count = 1).
  ========================================================================================== }

{$SC+}
{ ------------------------------------------------------------------------------------------
  BobsledInit, 16:0x0000 - called by SetState when the state becomes ST_BOBSLED.
  D7 = part (a byte: clr.b / addq.b / cmpi.b), D6 = page, D5 = size.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BobsledInit;
VAR
  size, page: INTEGER;       { D5, D6 }
  part: -128..127;           { D7 }
BEGIN
  UnloadSeg(@LoadLIMT);                                     { 16:0x0e: CODE 6, no LIMT here }
  OpenEventOverlay(OVL_BOBSLED, TRUE, 'BobSled');           { 16:0x1c }
  ev.bobsled.chuteSpritesA := LoadSpriteSet(501);           { 16:0x26 }
  ev.bobsled.chuteSpritesB := spriteSet;                    { 16:0x2e: SPIN 502 of the overlay }
  spriteSet := LoadSpriteSet(500);                          { 16:0x3a: the sled sprites }
  FOR part := 0 TO 4 DO                                     { 16:0x42 }
    ev.bobsled.parts[part] := PartHandle(GetDetachedResource('Part', part + 500));   { 16:0x64: the
                                                              element address is computed
                                                              and saved before the call }
  ev.bobsled.trak := TrakHandle(GetDetachedResource('Trak', 500));    { 16:0x84 }
  ev.bobsled.sled := SledHandle(GetDetachedResource('Sled', 500));    { 16:0x96 }
  size := SpriteSetHelper(ev.bobsled.chuteSpritesA, 20);    { 16:0xa8: save-under size of
                                                              the steering marker }
  FOR page := 0 TO 1 DO                                     { 16:0xae }
  BEGIN
    ev.bobsled.markerSave[page] := NewPtrGapFirst(size);    { 16:0xc4 }
    size := 10;                                             { 16:0xd2: so markerSave[1] gets
                                                              10 bytes, not the marker's size;
                                                              harmless, DrawSprite writes a
                                                              10-byte erase record }
    ev.bobsled.speedIconSave[page] := NewPtrGapFirst(size)  { 16:0xe6 }
  END;
  SetDeskPattern(black);                                    { 16:0x100 }
  UnloadSeg(@OpenEventOverlay)                              { 16:0x10a: CODE 5 }
END;

{ ==========================================================================================
  CODE 8. One entry point through the jump table: BobsledMain (jt_count = 1).
  ========================================================================================== }

{ ------------------------------------------------------------------------------------------
  BobsledCleanup, 8:0x0196 - called by BobsledMain only. D6 = part (a byte), D7 = page.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BobsledCleanup;
VAR
  part: -128..127;           { D6 }
  page: INTEGER;             { D7 }
BEGIN
  CloseEventOverlay(OVL_BOBSLED_CLOSE);                     { 0x1a2: 500, not the 502 opened }
  DisposeSpriteSet(ev.bobsled.chuteSpritesA);               { 0x1aa }
  DisposeSpriteSet(ev.bobsled.chuteSpritesB);               { 0x1b2 }
  FOR part := 0 TO 4 DO                                     { 0x1b6 }
    DisposHandleAnyZone(Handle(ev.bobsled.parts[part]));          { 0x1c8 }
  DisposHandleAnyZone(Handle(ev.bobsled.trak));                   { 0x1d8 }
  DisposHandleAnyZone(Handle(ev.bobsled.sled));                   { 0x1e0 }
  FOR page := 0 TO 1 DO                                     { 0x1e4 }
  BEGIN
    DisposPtrAnyZone(ev.bobsled.markerSave[page]);          { 0x1f4 }
    DisposPtrAnyZone(ev.bobsled.speedIconSave[page])        { 0x204 }
  END;
  SetDeskPattern(gray)                                      { 0x214 }
END;

{ ------------------------------------------------------------------------------------------
  BobsledDrawHUD, 8:0x0220 - the run time, drawn on the back page and copied to the front
  page. Frame: timeRect A6-8, WITH temp A6-12.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BobsledDrawHUD;
VAR
  timeRect: Rect;
BEGIN
  SetPort(backPort);                                        { 0x228 }
  SetRect(timeRect, 376, 210, 431, 219);                    { 0x23e }
  FillRect(timeRect, white);                                { 0x248 }
  DrawScore(players[curPlayer].score.all, ST_BOBSLED, 376, 219);   { 0x268 }
  WITH backPort^ DO                                         { 0x26c: temp in the frame }
    CopyBits(portBits, frontPort^.portBits, timeRect, timeRect, srcCopy, NIL)    { 0x290 }
END;

{ ------------------------------------------------------------------------------------------
  BobsledDrawFrame, 8:0x0296 - place the sled across the chute (and run the crash rule),
  then, once the VBL has shown the last frame, draw the chute pieces, the sled, the
  speedometer icon and the steering marker on the back page and ask for a flip.
  Frame: sledFrame A6-36, v A6-32, scratch A6-28, savedPort A6-10. D4 = onRim (a byte),
  D5 = page, D6 = idx, D7 = h; A4/A3 are WITH temps. The register variables keep their
  slots (h -2, idx -4, page -6, onRim -30); A6-18..-11, -34 and -38 are never used.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BobsledDrawFrame(picA, picB, markerX: INTEGER);
VAR
  h:         INTEGER;       { D7 }
  idx:       INTEGER;       { D6 }
  page:      INTEGER;       { D5 }
  savedPort: GrafPtr;
  unused1:   ARRAY [0..3] OF INTEGER;   { A6-18..-11, never used }
  scratch:   SpriteRectRec; { erase record of the chute pieces, never used again }
  onRim:     BOOLEAN;       { D4 }
  v:         INTEGER;
  unused2:   INTEGER;       { A6-34 }
  sledFrame: INTEGER;
  unused3:   INTEGER;       { A6-38 }
BEGIN
  WITH ev.bobsled.sled^^ DO                                 { 0x29e: A4 = sled^ }
  BEGIN
    idx := player.motion.y.pos.int + centreIdx;             { 0x2a4 }
    onRim := FALSE;                                         { 0x2ac }
    IF idx <= 0 THEN                                        { 0x2ae }
    BEGIN
      idx := 0;  onRim := TRUE
    END;
    IF idx >= maxIdx THEN                                   { 0x2b6 }
    BEGIN
      idx := maxIdx;  onRim := TRUE
    END;
    IF onRim AND (ev.bobsled.crashSide = BC_NONE) THEN      { 0x2c2: Scc }
    BEGIN
      ev.bobsled.rimTicks := ev.bobsled.rimTicks + 1;       { 0x2d0 }
      IF ev.bobsled.rimTicks > 4 THEN                       { 0x2da: the fifth call on the rim }
      BEGIN
        PlaySound(SND502_CRASH);                            { 0x2e6 }
        player.motion.x.vmin.all := 0;                      { 0x2ea: may now stop }
        IF idx = 0 THEN                                     { 0x2ee }
          ev.bobsled.crashSide := BC_AT_INDEX_0
        ELSE
          ev.bobsled.crashSide := BC_AT_MAX_INDEX           { 0x2fa }
      END   { 0x2f8/0x300 jump straight to 0x306, past the outer ELSE (cf. CODE 7:0x1008) }
    END
    ELSE
      ev.bobsled.rimTicks := 0;                             { 0x302 }
    IF ev.bobsled.crashSide <> BC_NONE THEN                 { 0x306 }
      idx := centreIdx;                                     { 0x30c: drawn at the bottom }
    ev.bobsled.sledIndex := idx;                            { 0x30e }
    WITH pos[idx] DO                                        { 0x316: A3 = @pos[idx] }
    BEGIN
      sledFrame := frame;                                   { 0x320: the roll sprite }
      h := dx + 401;                                        { 0x32c }
      v := dy + 114                                         { 0x338 }
    END
  END;
  IF ev.bobsled.crashSide <> BC_NONE THEN                   { 0x33c }
  BEGIN
    sledFrame := ev.bobsled.crashSide + 8;                  { 0x34a: sprite 9 or 10 }
    h := h + BAND(Random, 3) - 2;                           { 0x368: shake }
    v := v - BAND(BSR(player.motion.x.vel.all, 12), Random) { 0x38e: more at speed }
  END;
  IF flipRequest THEN                                       { 0x392 }
    EXIT(BobsledDrawFrame);
  GetPort(savedPort);                                       { 0x3a0 }
  IF shownPage THEN                                         { 0x3a2 }
  BEGIN
    backPort := @screenPort;  frontPort := @altPort;  page := 0
  END
  ELSE
  BEGIN
    backPort := @altPort;  frontPort := @screenPort;  page := 1
  END;
  SetPort(backPort);                                        { 0x3d2 }
  FillPatternBlock(ev.bobsled.speedIconSave[page]);         { 0x3e0: erase last frame's }
  FillPatternBlock(ev.bobsled.markerSave[page]);            { 0x3f0 }
  WITH backPort^ DO                                         { 0x3f4: movea a5@(-98),a4 }
  BEGIN
    DrawSprite(57, 319, @scratch, GetSpriteFrame(ev.bobsled.chuteSpritesA, picA)^,
               portBits);                                  { 0x41c }
    DrawSprite(97, 351, @scratch, GetSpriteFrame(ev.bobsled.chuteSpritesB, picB)^,
               portBits);                                  { 0x444 }
    WITH player DO                                          { 0x448: lea a5@(-416),a3 }
    BEGIN
      DrawSpriteSaveUnder(v, h, saveUnder[page], GetSpriteFrame(spriteSet, sledFrame)^,
                          portBits);                       { 0x470 }
      h := BSR(motion.x.vel.all, 7);                        { 0x474: a3@(4) }
      h := h * 3;                                           { 0x47c }
      h := 430 - BSR(h, 3)                                  { 0x484: 430 - 192 x speed }
    END;
    DrawSprite(235, h, ev.bobsled.speedIconSave[page], GetSpriteFrame(spriteSet, 11)^,
               portBits);                                  { 0x4bc }
    DrawSprite(165, markerX + 400, ev.bobsled.markerSave[page],
               GetSpriteFrame(ev.bobsled.chuteSpritesA, 20)^, portBits)   { 0x4f0 }
  END;
  flipRequest := TRUE;                                      { 0x4f4 }
  SetPort(savedPort)
END;

{ ------------------------------------------------------------------------------------------
  BobsledRun, 8:0x0a2c - one run. Its local procedures share its frame.
  Frame (all A6-relative, reached by the local procedures through the static link):
    clockTick -4, now -8, frameIdx -10, curPart -11, segIndex -14, loopEnd -16,
    loopStart -18, loops -20, lastFrame -22, curPicB -24, curPicA -26, curSeverity -28,
    curSpare -30, steer -32 (-12 is padding after the byte). LINK -32, no registers.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BobsledRun;
VAR
  clockTick:   LongInt;
  now:         LongInt;
  frameIdx:    INTEGER;      { index into the current Part list }
  curPart:     -128..127;    { BP_*; ext.w }
  segIndex:    INTEGER;      { index into Trak }
  loopEnd:     INTEGER;
  loopStart:   INTEGER;
  loops:       INTEGER;
  lastFrame:   INTEGER;
  curPicB:     INTEGER;
  curPicA:     INTEGER;
  curSeverity: INTEGER;
  curSpare:    INTEGER;
  steer:       INTEGER;      { mouse h - 256, -18..18 }

  { ----------------------------------------------------------------------------------------
    BobsledReadInput, 8:0x050c - local to BobsledRun. Thrust along the track and the lateral
    velocity across the chute, from the line, the brake, the severity and the steering.
    Frame: centri A6-4, offCentre A6-18. D4 = steerTerm, D5 = dev, D6 = force,
    D7 = n (four uses: ideal index, |steer|, 3 x severity, shift count). A4 = static link.
    ---------------------------------------------------------------------------------------- }
  PROCEDURE BobsledReadInput;
  VAR
    centri: LongInt;
    steerTerm: LongInt;      { D4 }
    dev: INTEGER;            { D5 }
    force: LongInt;          { D6: thrust, then the pull to the centre }
    n: INTEGER;              { D7 }
    offCentre: INTEGER;      { A6-18, after the register slots }
  BEGIN
    n := ev.bobsled.sled^^.centreIdx + 6 * curSeverity;     { 0x51e: the ideal index. The
                                                              multiply is evaluated first,
                                                              but sled^ is loaded before it
                                                              (0x518): operand order is not
                                                              certain }
    dev := ev.bobsled.sledIndex - n;                        { 0x52a }
    IF dev < 0 THEN dev := -dev;                            { 0x532 }
    IF dev > 8 THEN dev := 8;                               { 0x53c }
    IF curSeverity = 0 THEN                                 { 0x544 }
      dev := dev + dev;                                     { 0x54a: add.w, not a multiply }
    force := 384;                                           { 0x54c }
    IF Button THEN force := -32;                            { 0x554: braking }
    IF ev.bobsled.crashSide <> BC_NONE THEN                 { 0x55c }
      player.motion.x.accel.all := -192                     { 0x562 }
    ELSE
      player.motion.x.accel.all :=
        force - BSR(dev * 144, 2) * BSR(player.motion.x.vel.all, 13);   { 0x56c: %I_MUL4 }
    n := steer;                                             { 0x590 }
    IF n < 0 THEN n := -n;
    steerTerm := ev.bobsled.sled^^.pos[n].steerGain;        { 0x5a8: ext.w, ext.l }
    IF steer < 0 THEN steerTerm := -steerTerm;              { 0x5b2 }
    offCentre := ev.bobsled.sled^^.centreIdx - ev.bobsled.sledIndex;   { 0x5c4 }
    force := 0;                                             { 0x5ce }
    IF offCentre > 2 THEN force := $10000;                  { 0x5d0 }
    IF offCentre < -2 THEN force := -$10000;                { 0x5de }
    IF offCentre = -1 THEN force := -BSR($10000, 1);        { 0x5ec: not folded }
    IF offCentre = 1 THEN force := BSR($10000, 1);          { 0x600 }
    n := curSeverity * 3;                                   { 0x612 }
    centri := player.motion.x.vel.all * n;                  { 0x626: %I_MUL4 }
    IF curSeverity = 0 THEN n := 3 ELSE n := 2;             { 0x62a }
    steerTerm := steerTerm * BSR(player.motion.x.vel.all, n);   { 0x644 }
    IF ev.bobsled.onFinishStraight THEN                     { 0x646 }
      player.motion.y.vel.all := BSL(force, 1)              { 0x650 }
    ELSE
      player.motion.y.vel.all := force + steerTerm + centri { 0x660: force + steerTerm is
                                                              summed first, then added to
                                                              centri loaded into D1 }
  END;

  { ----------------------------------------------------------------------------------------
    BobsledLoadSegment, 8:0x066e - local to BobsledRun. Trak entry segIndex: the part type,
    its repeat count, the frame loop and the last frame; starts the mini-map segment and
    plays the curve sounds. D6 = steps, D7 = curved; A4 = static link, A3 = WITH temp.
    ---------------------------------------------------------------------------------------- }
  PROCEDURE BobsledLoadSegment;
  VAR
    steps, curved: INTEGER;  { D6, D7 }
  BEGIN
    WITH ev.bobsled.trak^^[segIndex] DO                     { 0x686: A3 }
    BEGIN
      curPart := partType;                                  { 0x68a }
      loops := count                                        { 0x694 }
    END;
    curved := 0;                                            { 0x698 }
    frameIdx := 0;                                          { 0x69a }
    loopStart := 0;                                         { 0x69e }
    loopEnd := 20;                                          { 0x6a2: no loop }
    CASE curPart OF                                         { 0x6a8: SUBQ chain; no OTHERWISE;
                                                              arms in code order }
      BP_FINISH:                                            { 0x6c2 }
        BEGIN
          lastFrame := 7;
          ev.bobsled.onFinishStraight := TRUE
        END;
      BP_STRAIGHT_ALT:                                      { 0x6d0 }
        lastFrame := 7;
      BP_STRAIGHT:                                          { 0x6d8 }
        BEGIN
          loopStart := 0;  loopEnd := 3;  lastFrame := 3
        END;
      BP_CURVE_POS, BP_CURVE_NEG:                           { 0x6ea }
        BEGIN
          loopStart := 5;  loopEnd := 8;  lastFrame := 9;
          curved := 1
        END
    END;
    steps := lastFrame + 1 + (loops - 1) * (loopEnd - loopStart + 1);   { 0x6fe }
    MiniMapStartSegment(steps, curved);                     { 0x71e }
    IF ev.bobsled.crashSide = BC_NONE THEN                  { 0x722 }
    BEGIN
      IF curved = 1 THEN                                    { 0x728 }
      BEGIN
        PlaySound(SND502_CURVE_RUMBLE);                     { 0x732: every curve segment }
        ev.bobsled.inCurve := TRUE
      END;
      IF ev.bobsled.inCurve AND (curved = 0) THEN           { 0x73c: Scc }
      BEGIN
        PlaySound(SND502_STRAIGHT_RUN);                     { 0x74e }
        ev.bobsled.inCurve := FALSE
      END
    END
  END;

  { ----------------------------------------------------------------------------------------
    BobsledTrackSection, 8:0x0760 - local to BobsledRun. Start of a run: VEIN 500, empty
    erase records, the first segment, the first mini-map dot, the clock.
    D7 = page; A4 = static link.
    ---------------------------------------------------------------------------------------- }
  PROCEDURE BobsledTrackSection;
  VAR
    page: INTEGER;           { D7 }
  BEGIN
    ev.bobsled.inCurve := FALSE;                            { 0x76c }
    GetVEIN(player.motion, 500);                            { 0x778 }
    FOR page := 0 TO 1 DO                                   { 0x77c }
    BEGIN
      player.saveUnder[page]^ := -1;                        { 0x78c }
      ev.bobsled.markerSave[page]^ := -1;                   { 0x79c }
      ev.bobsled.speedIconSave[page]^ := -1                 { 0x7ac }
    END;
    segIndex := 0;                                          { 0x7b8 }
    frameIdx := 0;
    curPart := BP_STRAIGHT;                                 { 0x7c0: overwritten by
                                                              BobsledLoadSegment }
    curPicA := 0;                                           { 0x7c6 }
    curPicB := 0;
    ev.bobsled.rimTicks := 0;                               { 0x7ce }
    ev.bobsled.crashSide := BC_NONE;
    curSeverity := 0;                                       { 0x7d6 }
    ev.bobsled.onFinishStraight := FALSE;
    MiniMapResetPath;                                       { 0x7de }
    BobsledLoadSegment;                                     { 0x7e6 }
    MiniMapPlotAndStep;                                     { 0x7ea }
    BobsledDrawHUD                                          { 0x7ee }
  END;

  { ----------------------------------------------------------------------------------------
    BobsledNextSegment, 8:0x07fc - local to BobsledRun.
    ---------------------------------------------------------------------------------------- }
  PROCEDURE BobsledNextSegment;
  BEGIN
    segIndex := segIndex + 1;                               { 0x804 }
    BobsledLoadSegment                                      { 0x80c }
  END;

  { ----------------------------------------------------------------------------------------
    BobsledAdvanceFrame, 8:0x0816 - local to BobsledRun. The next Part frame: loop
    loopStart..loopEnd while loops lasts, then on to lastFrame; past it the next segment, or
    after the finish part the end of the run. A4 = static link, A3 = WITH temp.
    ---------------------------------------------------------------------------------------- }
  PROCEDURE BobsledAdvanceFrame;
  BEGIN
    IF (frameIdx = loopEnd) AND (loops > 0) THEN            { 0x822: Scc }
    BEGIN
      frameIdx := loopStart;                                { 0x838 }
      loops := loops - 1
    END
    ELSE
      frameIdx := frameIdx + 1;                             { 0x844 }
    IF (frameIdx = loopStart) AND (loops = 0) THEN          { 0x848: Scc; no pass left }
      frameIdx := loopEnd + 1;                              { 0x85e }
    IF frameIdx > lastFrame THEN                            { 0x868 }
      IF curPart <> BP_FINISH THEN                          { 0x872 }
        BobsledNextSegment                                  { 0x87c }
      ELSE
      BEGIN
        ev.bobsled.runOver := TRUE;                         { 0x882 }
        EXIT(BobsledAdvanceFrame)                           { 0x888 }
      END;
    WITH ev.bobsled.parts[curPart]^^[frameIdx] DO           { 0x8a2: A3 }
    BEGIN
      curPicA := picA;                                      { 0x8aa }
      curPicB := picB;                                      { 0x8b4 }
      curSpare := unused;                                   { 0x8be: never read }
      curSeverity := severity                               { 0x8c8 }
    END;
    MiniMapPlotAndStep                                      { 0x8cc }
  END;

  { ----------------------------------------------------------------------------------------
    BobsledPlayRun, 8:0x08da - local to BobsledRun. One pass of the run loop: once per tick,
    draw, advance the clock, read the controls, and integrate the motion one step per tick
    until the track position moves on.
    Frame: mouse A6-10, moveFlags A6-6, WITH temp A6-16. D5 = oldY, D6 = oldX,
    D7 = clockChanged; A3 = static link, A4 = WITH temp.
    ---------------------------------------------------------------------------------------- }
  PROCEDURE BobsledPlayRun;
  LABEL 1;
  VAR
    clockChanged: BOOLEAN;   { D7 }
    oldX:         INTEGER;   { D6 }
    moveFlags:    INTEGER;
    mouse:        Point;
    oldY:         INTEGER;   { D5 }
  BEGIN
    now := TickCount;                                       { 0x8ea }
    IF now < nextFrameTick THEN                             { 0x8f2 }
      EXIT(BobsledPlayRun);
    GetMouse(mouse);                                        { 0x900 }
    steer := mouse.h - 256;                                 { 0x902: the mouse is pinned to
                                                              256 +- 18 }
    BobsledDrawFrame(curPicA, curPicB, steer * 2);          { 0x91e: asl.w #1 }
    now := TickCount;                                       { 0x926 }
    clockChanged := FALSE;                                  { 0x92a }
    WHILE clockTick < now DO                                { 0x92c: 1/10 s per 6 ticks }
    BEGIN
      WITH players[curPlayer].score DO                      { 0x944: A4 }
      BEGIN
        tenths := tenths + 1;                               { 0x948 }
        clockChanged := TRUE;                               { 0x954 }
        IF tenths > 9 THEN                                  { 0x956 }
        BEGIN
          tenths := 0;                                      { 0x95e }
          secs := secs + 1;
          IF secs > 59 THEN                                 { 0x96e }
          BEGIN
            secs := secs - 60;                              { 0x976 }
            mins := mins + 1
          END
        END
      END;
      clockTick := clockTick + 6                            { 0x990 }
    END;
    IF ev.bobsled.crashSide <> BC_NONE THEN                 { 0x996 }
      players[curPlayer].score.all := $00633B00;            { 0x9aa: 99:59.0, every pass }
    IF clockChanged THEN                                    { 0x9b2 }
      BobsledDrawHUD;
    BobsledReadInput;                                       { 0x9be }
    WHILE nextFrameTick < now DO                            { 0x9c2: catch up, a step a tick }
      WITH player, motion DO                                { 0x9cc: A4 = player,
                                                              A6-16 = player.motion }
      BEGIN
        nextFrameTick := nextFrameTick + 1;                 { 0x9d4 }
        moveFlags := 0;                                     { 0x9d8 }
        oldX := x.pos.int;                                  { 0x9e0 }
        oldY := y.pos.int;                                  { 0x9e8: never used }
        MoveActor(motion, moveFlags);                       { 0x9f2: movel a4 = @motion }
        IF oldX <> x.pos.int THEN                           { 0x9fa: the next track frame }
        BEGIN
          BobsledAdvanceFrame;                              { 0xa04 }
          GOTO 1                                            { 0xa08: leaves the loop }
        END
      END;
  1:
    nextFrameTick := now + 1;                               { 0xa0c }
    IF player.motion.x.vel.all = 0 THEN                     { 0xa16: stopped (after a crash) }
      ev.bobsled.runOver := TRUE
  END;

BEGIN { BobsledRun }
  ResetMouseStick;                                          { 0xa30 }
  BobsledTrackSection;                                      { 0xa36: static link = own frame }
  WaitForStart;                                             { 0xa3a }
  ResetMouseStick;                                          { 0xa3e }
  PinMouseAroundCenter(18, 1);                              { 0xa4a: h +-18, v +-1 }
  nextFrameTick := TickCount;                               { 0xa52 }
  now := nextFrameTick;                                     { 0xa56 }
  clockTick := nextFrameTick + 2;                           { 0xa62 }
  PlaySound(SND502_STRAIGHT_RUN);                           { 0xa6a }
  REPEAT
    IF GetOSEvent(everyEvent, theEvent) THEN                { 0xa78 }
      IF BAND(theEvent.modifiers, cmdKey) <> 0 THEN         { 0xa80 }
        IF BAND(theEvent.message, charCodeMask) = 46 THEN   { 0xa90: Cmd-. aborts }
          eventDone := TRUE;
    ev.bobsled.runOver := eventDone;                        { 0xaa8 }
    BobsledPlayRun                                          { 0xab0 }
  UNTIL ev.bobsled.runOver                                  { 0xab4 }
END;

{ ------------------------------------------------------------------------------------------
  BobsledMain, 8:0x0abe - called by RunState while the state is ST_BOBSLED.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BobsledMain;
BEGIN
  eventDone := FALSE;                                       { 0xac2 }
  REPEAT
    LoadPicFile('BobSled.pic');                             { 0xaca }
    BeginTurn;                                              { 0xace: next player / run }
    BobsledRun;                                             { 0xad2 }
    StopSound;                                              { 0xad6 }
    EndOfTurn                                               { 0xada }
  UNTIL eventDone;                                          { 0xade }
  BobsledCleanup                                            { 0xae4 }
END;
