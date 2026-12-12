{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - the Opening Ceremony: CODE 18 (1836 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_18.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_18.c). It is meant to compile
  to the same control flow, order of evaluation and memory accesses. It was put through
  the game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D- $R- $X-, $SC+ from OpeningParade on; tools/make_unit_test.py): all five routines
  come out byte-for-byte the game's, apart from the fields the linker fills in and one
  register-save difference: V3.76 uses D3 as scratch in OpeningRunParade without saving
  it, the game's code generator saves it. Companion of the five event files in this
  folder, same conventions.

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 380 lines
  compiled without errors, 5 of 5 routines identical (1 with the saved D3), and the object
  file byte for byte the same as the first run's. The routines fill all 1836 bytes of CODE
  18.

  The ceremony: the flag bearer (player, ASer/VEIN/LIMT 100) runs in from the right on
  the LIMT 100 floor (stage 0). When MoveActor reports a limit, he switches to animation 1
  for 120 ticks (stage 1; MoveActor keeps him at the limit). Then three marchers walk in (marchers 3..5, VEIN 140..142, stage 2,
  360 ticks), and finally three more run across in a loop (marchers 0..2, VEIN 130, stage 3).
  A click or a key ends it. The state of the parade is kept in a 498-byte relocatable block
  (paradeBuf, A5-1154), not in the event area.

  What is original, because the machine code fixes it:
    - the procedures, their parameters, results and calling order. OpeningParade is a
      FUNCTION (result byte at A6+12, cleared at 0x24e) with a LongInt parameter that it
      never reads; the caller passes its tick count;
    - every constant, every global and field accessed, and the order of statements;
    - which variables live in registers and which in the frame, and the order of the
      declarations: locals are placed from the top of the frame down in declaration
      order, the names of one list in reverse, register variables keep a slot of their
      own and get their registers in source order. OpeningInit 14 = animNo, vein, size,
      page, i (+1 pad), h. OpeningParade has frame room no code uses (A6-2 and
      A6-17..-20), OpeningRunParade 2 bytes; they are declared as unused. D3 in OpeningRunParade only
      holds a Random result while D0-D2/A0 are stacked (0x62c): a compiler temporary;
    - ParadeRec is an unpacked record whose stage and pad are -128..127: a 0..255 field
      takes a word there, and a PACKED record stores stage through a register instead of
      CLR.B (0x194);
    - operand order: the compiler evaluates the right operand first. The flag bearer is
      drawn at y.pos.int + jitterV (jitterV is loaded first, 0x2f6), and deadline <= now
      compares into now's register (0x5da);
    - WITH statements: the compiler loads the record address into A3/A4 once and puts
      further WITH temps in the frame when both registers are taken. `WITH player,
      motion` loads A3 and then the same address into A4 (0x2e2: `lea a5@(-416),a3;
      lea a3@,a4`; Motion is the first field of GameObject); `WITH marchers[i], motion`
      does the same with A4 and A6-30 (0x34e);
    - AND/OR versus nested IFs: AND evaluates into a byte with Scc and stops early once
      the first operand decides ($SC+); nested IFs are plain branches;
    - IF with an empty THEN and an ELSE: a test that goes to the ELSE on false and a lone
      `bra` past it on true (0x2be, 0x366, 0x4cc). `IF NOT (...)` would not compile to
      that;
    - set membership: `i IN [0..2]` compiles to a range check and a BTST into a set
      constant in the literal pool (0x114 with the set at 0x1dc; 0x500 with the set at
      0x5a4);
    - new deadlines and nextTick values call TickCount again instead of reusing the
      tick count already in a register (0x5f2, 0x616, 0x64a, 0x6c8);
  Reconstruction choices, each confirmed by the byte-identical recompile:
    - GameObject.motion (see Biathlon.pas), confirmed again by the double load at 0x2e2;
    - the meaning of the MoveActor result bits tested here (48 = $30 at 0x45c, 33 = $21 at
      0x520). Both masks are loaded into a register with CLR/MOVE.W instead of an
      immediate AND: the form a sum of constants compiles to, so they are written
      $20 + $10 and $20 + $01. Their names are unknown.
  What is ours: every name (CODE 18 has no MacsBug names), the type and constant names,
  and the comments.

  Conventions
    Addresses are CODE 18 offsets. Globals are A5-relative (see docs/globals.md). BAND is
    the inline AND.L of Lisa/MPW Pascal on operands loaded without sign extension. The
    literal pool of OpeningInit lies in the reverse order of use: 0x1d8 'ManT', 0x1dc the
    set [0..2], 0x1de 'Opening.pic', 0x1ea 'Opening'. OpeningParade's pool is its set
    [0..2] at 0x5a4.
  ============================================================================================ }

{ ---- declared elsewhere (shared units / main program), shown for reference ------------------ }
(*
CONST
  OVL_OPENING = 100;           { 'Opening': ASer/ANIN/VEIN/LIMT/ManT 100.. }
  SND_ANTHEM = 20;
  ST_SEQUENCER = 1;
  everyEvent = -1;

TYPE
  Fix16      = RECORD CASE INTEGER OF 0: (all: LongInt); 1: (int, frac: INTEGER) END;
  VeinAxis   = RECORD accel, vel, vmin, vmax, pos, pmin, pmax: Fix16 END;
  Motion     = RECORD x, y: VeinAxis END;          { 56 bytes: GetVEIN, MoveActor }
  AnimState  = PACKED RECORD nextTick: LongInt; aser: Handle; cursor, flags: 0..255;
                      spin: Handle END;            { 14 bytes }
  GameObject = RECORD motion: Motion; saveUnder: ARRAY [0..1] OF Ptr; anim: AnimState END;
  StrideTable = ARRAY [0..23] OF -128..127;        { 'ManT' 100: 24 of its 26 bytes }
  StrideHandle = ^^StrideTable;
  ParadeRec  = RECORD                              { 498 bytes, NewHandle }
                 marchers: ARRAY [0..5] OF GameObject;  { 0..2 runners, 3..5 walkers }
                 stage:    -128..127;              { +468 }
                 pad:      -128..127;
                 jitterH, jitterV: INTEGER;        { +470, +472: shake of the flag bearer }
                 strides:  StrideTable             { +474 }
               END;
  ParadeHandle = ^^ParadeRec;

VAR  { A5 globals used here }
  player: GameObject;            { A5-416: the flag bearer }
  paradeBuf: ParadeHandle;       { A5-1154 }
  animSet, spriteSet: Handle;    eventDone, flipRequest, shownPage: BOOLEAN;
  nextFrameTick: LongInt;        theEvent: EventRecord;
  screenPort, altPort: GrafPort;   backPort, frontPort: GrafPtr;
*)

{ ------------------------------------------------------------------------------------------
  OpeningInit, 18:0x0000 - called by SetState when the state becomes 7.
  Frame: size A6-6, h A6-14. D4 = vein, D5 = animNo, D6 = page, D7 = i (a byte);
  A3 = WITH paradeBuf^^, A4 = WITH marchers[i].
  ------------------------------------------------------------------------------------------ }
PROCEDURE OpeningInit;
VAR
  vein, animNo: INTEGER;     { D4, D5; animNo, because anim is a field of
                               GameObject and hidden inside the WITH }
  size: INTEGER;             { A6-6 }
  page: INTEGER;             { D6 }
  i: -128..127;              { D7 }
  h: Handle;                 { A6-14 }
BEGIN
  OpenEventOverlay(OVL_OPENING, TRUE, 'Opening');           { 0x14 }
  LoadPicFile('Opening.pic');                               { 0x1c }
  InitActor(100, 100, 0);                                   { 0x2a: the flag bearer }
  paradeBuf := ParadeHandle(NewHandle(498));               { 0x36 }
  HLock(Handle(paradeBuf));                                 { 0x42 }
  WITH paradeBuf^^ DO                                       { 0x4a: A3 }
  BEGIN
    FOR i := 0 TO 5 DO                                      { 0x4c }
    BEGIN
      CASE i OF                                             { 0x52: jump table 0x68 }
        0, 1, 2:                                            { 0x74: runners }
          BEGIN
            size := SpriteSetHelper(spriteSet, 20) + 32;    { 0x88 }
            animNo := 3;
            vein := 130
          END;
        3, 4, 5:                                            { 0x94: walkers }
          BEGIN
            size := SpriteSetHelper(spriteSet, 23) + 32;    { 0xa8 }
            animNo := 4;
            vein := i - 3 + 140                             { 0xb8: 140..142 }
          END
      END;
      WITH marchers[i] DO                                   { 0xc2: A4 }
      BEGIN
        FOR page := 0 TO 1 DO                               { 0xc6 }
        BEGIN
          saveUnder[page] := NewPtrGapFirst(size);          { 0xe2: index computed and saved
                                                              before the call }
          saveUnder[page]^ := -1                            { 0xee: empty save-under }
        END;
        SetAnimation(anim, animNo, animSet, spriteSet);     { 0x108: A4+64, D5 }
        GetVEIN(motion, vein);                              { 0x110: `movel a4` }
        IF i IN [0..2] THEN                                 { 0x114: set at 0x1dc }
        BEGIN
          motion.x.pos.int := motion.x.pos.int - i * 8;     { 0x140: 8 px apart }
          motion.y.pos.int := motion.y.pos.int - i * 8;     { 0x150 }
          motion.y.vel.frac := BAND(Random, -4096);         { 0x168: random fraction }
          motion.x.vel.frac := BAND(Random, -4096);         { 0x180 }
          anim.cursor := i                                  { 0x186: out of step }
        END
      END
    END;
    stage := 0;                                             { 0x194 }
    jitterH := 0;                                           { 0x198 }
    jitterV := 0;
    h := GetResource('ManT', 100);                          { 0x1aa }
    strides := StrideHandle(h)^^;                           { 0x1bc: 6 longs }
    ReleaseResource(h)                                      { 0x1c6 }
  END;
  HUnlock(Handle(paradeBuf))                                { 0x1cc }
END;

{ ------------------------------------------------------------------------------------------
  OpeningCleanup, 18:0x01f2 - called by OpeningMain only. D6 = page, D7 = i (a byte);
  A4 = WITH paradeBuf^^.
  ------------------------------------------------------------------------------------------ }
PROCEDURE OpeningCleanup;
VAR
  page: INTEGER;             { D6 }
  i: -128..127;              { D7 }
BEGIN
  WITH paradeBuf^^ DO                                       { 0x1fe: A4 }
    FOR i := 0 TO 5 DO                                      { 0x200 }
      FOR page := 0 TO 1 DO                                 { 0x204 }
        DisposPtrAnyZone(marchers[i].saveUnder[page]);      { 0x21a }
  DisposHandle(Handle(paradeBuf));                          { 0x232 }
  CloseEventOverlay(100)                                    { 0x23a }
END;

{$SC+}
{ ------------------------------------------------------------------------------------------
  OpeningParade, 18:0x0246 - one frame: wait for the flip, erase and draw everybody on the
  back page, step the flag bearer and the marchers. TRUE when the flag bearer's motion
  reports one of the limit bits $30 (he has reached his place).
  Frame: n A6-4 (cursor, then move flags), newSegment A6-21, WITH temps A6-26 .. -38.
  D4 = tick, D5 = t, D6 = page, D7 = i (a byte); A3/A4 = WITH temps.
  ------------------------------------------------------------------------------------------ }
FUNCTION OpeningParade(now: LongInt): BOOLEAN;   { now is not used }
VAR
  unused1: INTEGER;          { A6-2: in the frame, never used }
  n: INTEGER;                { A6-4 }
  tick, t: LongInt;          { D4, D5 }
  page: INTEGER;             { D6 }
  i: -128..127;              { D7 }
  unused2: LongInt;          { A6-20: in the frame, never used }
  newSegment: BOOLEAN;       { A6-21: written, never read }
BEGIN
  OpeningParade := FALSE;                                   { 0x24e }
  WHILE flipRequest DO                                      { 0x252: wait for the VBL flip }
    ;
  IF shownPage THEN                                         { 0x25a }
  BEGIN
    backPort := @screenPort;  frontPort := @altPort;  page := 0
  END
  ELSE
  BEGIN
    backPort := @altPort;  frontPort := @screenPort;  page := 1
  END;
  SetPort(backPort);                                        { 0x28a; no GetPort/SetPort pair }
  WITH paradeBuf^^ DO                                       { 0x290: A3 }
    IF stage >= 2 THEN                                      { 0x292 }
      FOR i := 5 DOWNTO 0 DO                                { 0x29a: erase in reverse order }
        WITH marchers[i] DO                                 { 0x2a6: A4 }
          IF (i <= 2) AND (stage < 3) THEN                  { 0x2aa: Scc; runners not in yet }
          ELSE
            RestoreSpriteBackgrounds(saveUnder[page]);      { 0x2c8 }
  RestoreSpriteBackgrounds(player.saveUnder[page]);         { 0x2de }
  WITH player, motion, paradeBuf^^ DO                       { 0x2e2: A3, A4, A6-26 }
    DrawSpriteSaveUnder(y.pos.int + jitterV, x.pos.int + jitterH, saveUnder[page],
                        CurrentAnimFrame(anim)^, backPort^.portBits);   { 0x32c }
  WITH paradeBuf^^ DO                                       { 0x334: A3 }
    IF stage >= 2 THEN                                      { 0x336 }
      FOR i := 0 TO 5 DO                                    { 0x33e }
        WITH marchers[i], motion DO                         { 0x34a: A4, A6-30 }
          IF (i <= 2) AND (stage < 3) THEN                  { 0x352: Scc }
          ELSE
            DrawSpriteSaveUnder(y.pos.int, x.pos.int, saveUnder[page],
                                CurrentAnimFrame(anim)^, backPort^.portBits);   { 0x396 }
  flipRequest := TRUE;                                      { 0x3a2 }
  t := TickCount;                                           { 0x3ac }
  WITH player DO                                            { 0x3ae: A3 }
  BEGIN
    n := anim.cursor;                                       { 0x3ba }
    StepAnimation(anim, t);                                 { 0x3c4 }
    WITH paradeBuf^^ DO                                     { 0x3cc: A4 }
      IF anim.cursor <> n THEN                              { 0x3d6: a new frame }
        IF stage >= 2 THEN                                  { 0x3dc: animation 2, he shakes }
        BEGIN
          jitterH := BAND(Random, 3) - 2;                   { 0x3fa: -2..1 }
          jitterV := BAND(Random, 3) - 1                    { 0x414: -1..2 }
        END
        ELSE
          WITH motion.x.pos, paradeBuf^^ DO                 { 0x41a: A6-34, A6-38 }
            int := int - strides[n];                        { 0x44a: a whole stride left,
                                                              ManT, animation_formats.md }
    n := $400;                                              { 0x44c }
    MoveActor(motion, n);                                   { 0x458: `movel a3` }
    IF BAND(n, $20 + $10) <> 0 THEN                         { 0x45c }
      OpeningParade := TRUE;                                { 0x46e }
    SelectLIMTSegment(0);                                   { 0x476 }
    newSegment := GroundHeightAt(motion);                   { 0x482 }
    n := $800;                                              { 0x486 }
    MoveActor(motion, n)                                    { 0x492 }
  END;
  WITH paradeBuf^^ DO                                       { 0x49a: A3 }
    IF stage >= 2 THEN                                      { 0x49c: `bltw` past the last
                                                              statement }
    BEGIN
      FOR i := 0 TO 5 DO                                    { 0x4a6 }
        WITH marchers[i] DO                                 { 0x4b4: A4 }
          IF (i <= 2) AND (stage < 3) THEN                  { 0x4b8: Scc }
          ELSE
          BEGIN
            StepAnimation(anim, t);                         { 0x4d6 }
            n := 0;                                         { 0x4da }
            IF i >= 3 THEN n := $800;                       { 0x4de }
            tick := nextFrameTick;                          { 0x4ea }
            WHILE tick < t DO                               { 0x4ee: one step per 3 ticks }
            BEGIN
              MoveActor(motion, n);                         { 0x4f8 }
              tick := tick + 3                              { 0x4fc }
            END;
            IF i IN [0..2] THEN                             { 0x500: set at 0x5a4 }
              IF BAND(n, $20 + $01) <> 0 THEN               { 0x520: off the screen }
              BEGIN
                GetVEIN(motion, 130);                       { 0x538: run across again }
                motion.x.pos.int := motion.x.pos.int - i * 8;   { 0x548 }
                motion.y.pos.int := motion.y.pos.int - i * 8;   { 0x558 }
                motion.y.vel.frac := BAND(Random, -4096);   { 0x570 }
                motion.x.vel.frac := BAND(Random, -4096)    { 0x588 }
              END
          END;
      nextFrameTick := tick                                 { 0x596: the last marcher's;
                                                              original_bugs.md 4 }
    END
END;

{ ------------------------------------------------------------------------------------------
  OpeningRunParade, 18:0x05a6 - the ceremony loop and its stages, until a click or a key.
  D3 = compiler temporary, D4 = first, D5 = i (a byte), D6 = deadline, D7 = now.
  ------------------------------------------------------------------------------------------ }
PROCEDURE OpeningRunParade;
VAR
  first: BOOLEAN;            { D4 }
  i: -128..127;              { D5 }
  deadline, now: LongInt;    { D6, D7 }
  unused: INTEGER;           { in the frame, never used }
BEGIN
  first := TRUE;                                            { 0x5ae }
  REPEAT
    eventDone := OSEventAvail(10, theEvent);                { 0x5be: mDownMask + keyDownMask }
    now := TickCount;                                       { 0x5c6 }
    IF (paradeBuf^^.stage = 1) AND (deadline <= now) THEN   { 0x5ce: Scc; deadline is unset
                                                              until stage 1, see
                                                              original_bugs.md 4 }
    BEGIN
      paradeBuf^^.stage := 2;                               { 0x5ea: the walkers come in }
      nextFrameTick := TickCount + 10;                      { 0x5fa }
      FOR i := 3 TO 5 DO                                    { 0x5fe }
        paradeBuf^^.marchers[i].anim.nextTick := TickCount + 60 + BAND(Random, 31);   { 0x63c }
      deadline := TickCount + 360;                          { 0x64e }
      SetAnimation(player.anim, 2, animSet, spriteSet);     { 0x664 }
      GetVEIN(player.motion, 102);                          { 0x670 }
      player.saveUnder[1]^ := -1;                           { 0x678 }
      player.saveUnder[0]^ := -1                            { 0x680 }
    END;
    IF (paradeBuf^^.stage = 2) AND (deadline <= now) THEN   { 0x68a: Scc }
      paradeBuf^^.stage := 3;                               { 0x6a2: the runners too }
    IF OpeningParade(now) AND first THEN                    { 0x6b0: result byte tested,
                                                              then ANDed with D4 }
    BEGIN
      first := FALSE;                                       { 0x6b8 }
      paradeBuf^^.stage := 1;                               { 0x6c0: he has arrived }
      deadline := TickCount + 120;                          { 0x6ce }
      SetAnimation(player.anim, 1, animSet, spriteSet)      { 0x6e0 }
    END
  UNTIL eventDone                                           { 0x6e8 }
END;

{ ------------------------------------------------------------------------------------------
  OpeningMain, 18:0x06f4 - called by RunState while the state is 7.
  ------------------------------------------------------------------------------------------ }
PROCEDURE OpeningMain;
BEGIN
  eventDone := FALSE;                                       { 0x6f8 }
  FlushEvents(everyEvent, 0);                               { 0x704: INLINE $201F,$A032 }
  PlaySound(SND_ANTHEM);                                    { 0x70a }
  OpeningRunParade;                                         { 0x70e }
  OpeningCleanup;                                           { 0x712 }
  FlushEvents(everyEvent, 0);                               { 0x71e }
  SetState(ST_SEQUENCER)                                    { 0x724 }
END;
