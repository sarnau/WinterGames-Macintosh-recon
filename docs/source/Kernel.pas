{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985) - the kernel: CODE 4, the compiled Pascal parts
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_4.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_4.c). It is meant to compile
  to the same control flow, order of evaluation and memory accesses. The whole unit was
  put through the game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update (in
  LisaEm, with {$D-} {$R-} {$X-}, and {$SC+} from Append2Digits on): all 22 Pascal
  routines come out byte-for-byte the game's, apart from the fields the linker fills in
  (see docs/architecture.md).
  Same conventions as the other files in this folder (see Results.pas for the compiler
  model).

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 707 lines
  compiled without errors, 22 of 22 routines identical with no allowance, and the object
  file byte for byte the same as the first run's. Since then StopInt carries its own name
  and $D+, so its 10-byte MacsBug name STOPINT is compiled too (709 lines, 22 of 22
  identical, StopInt 30 bytes with the name). Kernel.a rebuilds all 4170 bytes of CODE 4,
  these routines included.

  CODE 4 also holds hand-written assembly: page switching, the gap-zone allocators, the
  sprite blitter, SetCrsrPin, SetMousePos and MoveActor. The whole segment, those parts
  included, is in Kernel.a, an assembler source that re-assembles to the original bytes.
  This file has the compiled routines, in code order, as one unit ("Kernel" is our name).
  Its INTERFACE part declares the segment's 30 jump-table entries, assembly ones included
  (EXTERNAL in the implementation); so SetState, called by EndOfTurn before its body, needs
  no FORWARD.

  What is original, because the machine code fixes it:
    - the statements, constants and their order; the MacsBug name STOPINT, which follows
      the RTS of the routine at 0x0 (0x14): the routine is StopInt (Ghidra
      StopPageFlipper), compiled with $D+ alone so the compiler writes the name;
    - FormatScore's helpers AppendChar, AppendDigit and Append2Digits are nested in it:
      they take a static link (FormatScore pushes A6) and reach its string at link-256;
      Lisa Pascal places nested routines before their parent (0x32e..0x3ee);
    - FormatScore reads single bytes and the low word of its parameter (A6+11..13), which
      is therefore a LongWords record, not a LongInt: a LongInt parameter would be kept in
      a register (D7) and read there;
    - BOOLEAN conditions joined with OR evaluate both sides (GetSpriteFrame 0x21a: sgt, slt,
      or.b); with AND they stop early (Append2Digits 0x3ac, EndOfTurn 0x9d6), which is the
      compiler option {$SC+} (short-circuit): it is switched on somewhere between
      GetSpriteFrame and Append2Digits, placed here just before Append2Digits;
    - EXIT(...) where a test branches over a lone BRA to the epilogue (DisposeSpriteSet
      0x274, EndOfTurn 0x9b8 and 0x9de), and at the end of a THEN block (RunSequencer 0xc24);
    - WHILE flipRequest DO; with an empty body (EndOfTurn 0x95a: test, BEQ out, BRA back);
    - SetEventMask is the inline interface routine (MOVE.W (SP)+,SysEvtMask: 0x96c);
    - CASE arms are written in code order, taken to be source order (as in the event
      files); RunState's states 5 and 14 share one arm (both table entries point at 0xc90);
    - ReleaseAllVEIN takes an INTEGER parameter that it never reads (CloseEventOverlay
      passes its own baseID);
    - GetSpriteFrame returns @frameUnpackBuf, the address of a SpatPtr global, as the
      Handle of an unpacked frame (0x24e). Its second WITH is nested in the first: A4 still
      holds list^^, so the compiler keeps the frame's address at A6-8 (0x230);
    - the WITHs follow the register rule found with the events (docs/architecture.md):
      WITH levels share one register per depth, the heavier level gets A4, and a WITH
      that names a global in full uses its level's register only when another WITH at
      that depth needs one. In GetSpriteFrame, A3 holds the register variable h, so the
      lighter level (h^^) goes to the frame. In BeginTurn, `WITH screenPort` is loaded
      into A4 (0xf6e) because `WITH players[curPlayer]`, a computed address, opens at the
      same depth;
    - UnpackSpriteFrame's pointers are field addresses, @h^^.hOff and @h^^.data: the
      compiler computes those in A0 (0x1a2..0x1cc), where @h^^ alone would be copied
      directly;
    - the order of the local variables: the compiler places them downward in declaration
      order, the names of one list in reverse (src, dst: Ptr gives dst above src);
    - BAND on zero-extended LongInts (`clrl; movew; andl`), as in the other segments:
      UnpackSpriteFrame 0x180 and 0x1ec, GetSpriteFrame 0x234;
    - LINK sizes, with register variables counted (a BOOLEAN takes 1 byte: BeginTurn 14 =
      r 8, better 1, higherWins 1, rgn 4). Three frames have room no code uses, declared
      here as a variable named unused at the place the frame needs: 2 bytes at the top of
      UnpackSpriteFrame's, SetState's 8 bytes, and 2 bytes at the bottom of WaitForStart's.
      Their real names and types are unknown (perhaps leftovers of removed code).
  What is ours: the names except those in docs/symbols.json and docs/globals.md, and the
  comments. Offset comments point at the instruction that completes the statement.
  ============================================================================================ }

UNIT Kernel;

INTERFACE

USES MemTypes, QuickDraw, OSIntf, ToolIntf, WGUtil;

{ ---- shared declarations (main program and units), shown for reference -------------------- }
(*
CONST
  ST_MAIN_MENU = 0;  ST_SEQUENCER = 1;  ST_REGISTRATION = 2;  ST_EVENT_SELECT = 3;
  ST_RECORDS = 4;  ST_RESULTS = 5;  ST_VOLUME = 6;  ST_OPENING = 7;  ST_HOT_DOG = 8;
  ST_BIATHLON = 9;  ST_FIGURE = 10;  ST_SKI_JUMP = 11;  ST_FREE = 12;  ST_BOBSLED = 13;
  ST_FINAL = 14;
TYPE
  StateID = 0..14;   StateSet = SET OF 0..15;
  LongWords = RECORD CASE INTEGER OF                      { see Results.pas }
                0: (all: LongInt);
                1: (hi, lo: INTEGER);
                2: (b0, b1, b2, b3: -128..127)            { b3 = the low byte; variant 1
                                                            is added here }
              END;
  PlayerRec = RECORD best, score: LongWords; name: Str19; country: Str3; ... END;   { 36 }
  ResList   = ^^RECORD last: INTEGER; items: ARRAY [0..0] OF Handle END;
  SpatFrame = RECORD hOff, vOff, words, rows: INTEGER;     { words bit 15: PackBits data }
                     data: ARRAY [0..0] OF INTEGER END;
  SpatPtr = ^SpatFrame;  SpatHandle = ^SpatPtr;
  SpriteSavePtr = Ptr;     { first byte (words-1) < 0: nothing saved; HotDog.pas uses
                             this name, the other events write Ptr }
  Fix16 = RECORD int, frac: INTEGER END;
  VeinAxis = RECORD accel, vel, vmin, vmax, pos, pmin, pmax: Fix16 END;
  Motion = RECORD x, y: VeinAxis END;                      { 56 bytes, a VEIN resource }
  MotionPtr = ^Motion;  MotionHandle = ^MotionPtr;
  GameObject = RECORD motion: Motion; saveUnder: ARRAY [0..1] OF SpriteSavePtr;
                      anim: AnimState END;
VAR  { A5 globals used here; docs/globals.md }
  players: ARRAY [1..8] OF PlayerRec;                      { A5-842 }
  attempt, attemptsPerEvent, curPlayer, numPlayers: -128..127;   { -518, -517, -516, -515 }
  pendingStates: StateSet;  compMode: 0..2;                { -514, -512 }
  showResults, competing, eventDone: BOOLEAN;              { -511, -510, -509 }
  gameState, lastEvent: StateID;                         { -508, -507 }
  curDialog: DialogPtr;  overlayRefNum: INTEGER;           { -506, -500 }
  frameUnpackBuf: SpatPtr;  player: GameObject;                { -498, -416 }
  sndTable, animSet, spriteSet: Handle / ResList;          { -334, -330, -326 }
  savedCrsrPin: Rect;  screenPort, altPort: GrafPort;      { -322, -314, -206 }
  quitFlag: BOOLEAN;  watchCursor: Cursor;  theEvent: EventRecord;   { -89, -88, -20 }
  shownPage, flipRequest: BOOLEAN;                          { -1150, -1149 }
*)

PROCEDURE ShowAltPage;                                          { 4:0x01e, assembly }
PROCEDURE DisposHandleAnyZone(h: Handle);                       { 4:0x0e2, assembly }
PROCEDURE DisposPtrAnyZone(p: Ptr);                             { 4:0x100, assembly }
PROCEDURE EndOfTurn;                                            { 4:0x956 }
PROCEDURE FillPatternBlock(area: Ptr);                          { 4:0x810, assembly }
PROCEDURE CloseEventOverlay(baseID: INTEGER);                   { 4:0xd34 }
PROCEDURE RunState;                                             { 4:0xc3a }
FUNCTION  GetDetachedResource(theType: ResType; theID: INTEGER): Handle;   { 4:0x130, asm }
PROCEDURE InitActor(limtID, veinID, anim: INTEGER);             { 4:0xdec }
PROCEDURE OpenGameDialog(dlogID: INTEGER; clear: BOOLEAN);      { 4:0x90e }
PROCEDURE SetState(s: StateID);                               { 4:0xa46 }
PROCEDURE InitGapZone;                                          { 4:0x036, assembly }
PROCEDURE GetVEIN(VAR m: Motion; id: INTEGER);             { 4:0x2aa }
PROCEDURE BeginTurn;                                            { 4:0xe48 }
PROCEDURE ShowMainPage;                                         { 4:0x02a, assembly }
FUNCTION  NewHandleGapFirst(logicalSize: Size): Handle;                { 4:0x078, assembly }
FUNCTION  NewPtrGapFirst(logicalSize: Size): Ptr;                      { 4:0x0a8, assembly }
PROCEDURE MemFullDeath;                                         { 4:0x11e, assembly }
PROCEDURE RestoreSpriteBackgrounds(save: SpriteSavePtr);        { 4:0x6aa, assembly }
FUNCTION  FormatScore(score: LongWords; kind: StateID): Str255; { 4:0x3ee }
PROCEDURE SetMousePos(h, v: INTEGER);                           { 4:0x86c, assembly: read
                                                                  as one Point }
PROCEDURE SetCrsrPin(VAR r: Rect);                              { 4:0x85a, assembly }
PROCEDURE DrawScore(score: LongInt; kind: StateID; h, v: INTEGER);   { 4:0x532 }
FUNCTION  GetSpriteFrame(list: ResList; frame: INTEGER): Handle;       { 4:0x206 }
PROCEDURE WaitForStart;                                         { 4:0xfc6 }
PROCEDURE StopInt;                                              { 4:0x000, MacsBug STOPINT }
PROCEDURE DisposeSpriteSet(list: ResList);                      { 4:0x264 }
PROCEDURE MoveActor(VAR m: Motion; VAR flags: INTEGER);    { 4:0x886, assembly }
PROCEDURE DrawSprite(v, h: INTEGER; area: Ptr; frame: Ptr;
                     VAR bits: BitMap);                         { 4:0x6de, assembly }
PROCEDURE DrawSpriteSaveUnder(v, h: INTEGER; save: SpriteSavePtr; frame: Ptr;
                              VAR bits: BitMap);                { 4:0x56e, assembly }

IMPLEMENTATION

{ other segments, through the jump table: InstallFlipVBL (1:0x6ea), GetAltScreenBase
  (1:0x684), WaitTicksOrInput, ClearBothPages (CODE 1), PlaySound, StopSound (CODE 3),
  SetAnimation, LoadLIMT, StepAnimation (CODE 6), LoadSpriteSet (CODE 5), the Enter.../
  Run... routines of CODE 7, 8, 12-19, 21, 22. }

PROCEDURE ShowAltPage;                     EXTERNAL;
PROCEDURE ShowMainPage;                    EXTERNAL;
PROCEDURE InitGapZone;                     EXTERNAL;
FUNCTION  NewHandleGapFirst;               EXTERNAL;
FUNCTION  NewPtrGapFirst;                  EXTERNAL;
PROCEDURE DisposHandleAnyZone;             EXTERNAL;
PROCEDURE DisposPtrAnyZone;                EXTERNAL;
PROCEDURE MemFullDeath;                    EXTERNAL;
FUNCTION  GetDetachedResource;             EXTERNAL;
PROCEDURE DrawSpriteSaveUnder;             EXTERNAL;
PROCEDURE RestoreSpriteBackgrounds;        EXTERNAL;
PROCEDURE DrawSprite;                      EXTERNAL;
PROCEDURE FillPatternBlock;                EXTERNAL;
PROCEDURE SetCrsrPin;                      EXTERNAL;
PROCEDURE SetMousePos;                     EXTERNAL;
PROCEDURE MoveActor;                       EXTERNAL;

{ ------------------------------------------------------------------------------------------
  StopInt, 4:0x0000 (Ghidra StopPageFlipper). Remove the page-flip VBL task and show the
  main page (called when the game quits). The name is the developer's: its MacsBug name
  STOPINT follows the RTS (0x14), so this one routine was compiled with $D+.
  ------------------------------------------------------------------------------------------ }
{$D+}
PROCEDURE StopInt;
BEGIN
  InstallFlipVBL(NIL, NIL);                                 { 0x8 }
  ShowMainPage                                              { 0xc }
END;
{$D-}

{ ------------------------------------------------------------------------------------------
  UnpackSpriteFrame, 4:0x0172 (not in the jump table). Unpack a PackBits sprite frame into
  frameUnpackBuf: the 8-byte header is copied, then image and mask are unpacked, n bytes
  each. A3 = h (the parameter), A4 = WITH.
  ------------------------------------------------------------------------------------------ }
PROCEDURE UnpackSpriteFrame(h: SpatHandle);
VAR
  unused: INTEGER;          { A6-2: in the frame, never used }
  n: INTEGER;               { D7 }
  src, dst: Ptr;            { A6-12, A6-8 }
BEGIN
  WITH h^^ DO
    n := BAND(words, $7FFF) * rows * 2;                     { 0x19e: %I_MUL4, then ASL #1 }
  src := @h^^.hOff;                                         { 0x1a2 }
  dst := @frameUnpackBuf^.hOff;                             { 0x1aa }
  BlockMove(src, dst, 8);                                   { 0x1ba }
  src := @h^^.data;                                         { 0x1c2 }
  dst := @frameUnpackBuf^.data;                             { 0x1cc }
  UnpackBits(src, dst, n);                                  { 0x1da: the image }
  UnpackBits(src, dst, n);                                  { 0x1e6: the mask }
  WITH frameUnpackBuf^ DO
    words := BAND(words, $7FFF)                             { 0x1f8: no longer packed }
END;

{ ------------------------------------------------------------------------------------------
  GetSpriteFrame, 4:0x0206. Frame number frame of a sprite set; an out-of-range number
  gives frame 0. A packed frame is unpacked into frameUnpackBuf, and @frameUnpackBuf is
  returned as its Handle. D7 = frame (the parameter), A3 = h, A4 = WITH list^^.
  ------------------------------------------------------------------------------------------ }
FUNCTION GetSpriteFrame(list: ResList; frame: INTEGER): Handle;
VAR
  h: SpatHandle;            { A3 }
BEGIN
  WITH list^^ DO
  BEGIN
    IF (frame > last) OR (frame < 0) THEN                   { 0x222: both evaluated }
      frame := 0;                                           { 0x224 }
    h := SpatHandle(items[frame]);                          { 0x22a }
    WITH h^^ DO                                             { 0x230: A4 is taken, so the
                                                              address goes to A6-8 }
      IF BAND(words, $FFFF8000) <> 0 THEN                   { 0x246 }
      BEGIN
        UnpackSpriteFrame(h);                               { 0x24a }
        h := @frameUnpackBuf                                { 0x252 }
      END
  END;
  GetSpriteFrame := Handle(h)                               { 0x254 }
END;

{ ------------------------------------------------------------------------------------------
  DisposeSpriteSet, 4:0x0264. Dispose every frame of a sprite or animation set, then the
  list. D6 = n, D7 = i, A4 = list (the parameter); FOR limit A6-6.
  ------------------------------------------------------------------------------------------ }
PROCEDURE DisposeSpriteSet(list: ResList);
VAR
  n, i: INTEGER;            { D6, D7 }
BEGIN
  IF list = NIL THEN
    EXIT(DisposeSpriteSet);                                 { 0x274 }
  n := list^^.last;                                         { 0x278 }
  FOR i := 0 TO n DO                                        { 0x294: bvs at 0x292 }
    DisposHandleAnyZone(list^^.items[i]);                   { 0x28c }
  DisposHandleAnyZone(Handle(list))                         { 0x29c }
END;

{ ------------------------------------------------------------------------------------------
  GetVEIN, 4:0x02aa. Copy VEIN resource id (the starting motion: 14 longs) into motion.
  The resource is neither released nor detached.
  ------------------------------------------------------------------------------------------ }
PROCEDURE GetVEIN(VAR m: Motion; id: INTEGER);
VAR
  h: Handle;                { A6-4 }
BEGIN
  h := GetResource('VEIN', id);                             { 0x2ba }
  m := MotionHandle(h)^^                               { 0x2ce: 14 longs }
END;

{ ------------------------------------------------------------------------------------------
  ReleaseAllVEIN, 4:0x02dc (not in the jump table). Release every loaded VEIN resource
  without loading the others. baseID is never read. D6 = n, D7 = i, A4 = h; FOR limit
  A6-10.
  ------------------------------------------------------------------------------------------ }
PROCEDURE ReleaseAllVEIN(baseID: INTEGER);
VAR
  n, i: INTEGER;            { D6, D7 }
  h: Handle;                { A4 }
BEGIN
  SetResLoad(FALSE);                                        { 0x2e6 }
  n := CountResources('VEIN');                              { 0x2f0 }
  FOR i := 1 TO n DO                                        { 0x312: bvs at 0x310 }
  BEGIN
    h := GetIndResource('VEIN', i);                         { 0x304 }
    IF h <> NIL THEN
      ReleaseResource(h)                                    { 0x30c }
  END;
  SetResLoad(TRUE)                                          { 0x31c }
END;

{ ------------------------------------------------------------------------------------------
  FormatScore, 4:0x03ee. A score as text, by event: kind 9 and 13 (time) 'M:SS.t' with a
  blank for a leading zero; 11 (Ski Jump, from the low word) 'NNN.N', the hundreds as two
  digits with a blank; 8, 10 and 12 (points, from the low byte) 'NN.N'; 14 (medal
  points, the low byte) 'NN'; any other kind ''. s at A6-256; D5..D7 = the Ski Jump digits.
  ------------------------------------------------------------------------------------------ }
FUNCTION FormatScore(score: LongWords; kind: StateID): Str255;
VAR
  s: Str255;                { A6-256 }
  hundreds, tens, ones: INTEGER;   { D7, D6, D5: of the low word, which is the
                                     distance in tenths: '12' '3' '.' '4' }

  { AppendChar, 4:0x032e. len is -128..127 in D7 (move.b, ext.w). }
  PROCEDURE AppendChar(ch: CHAR);
  VAR
    len: -128..127;         { D7 }
  BEGIN
    len := ORD(s[0]);                                       { 0x348 }
    len := len + 1;                                         { 0x350 }
    s[len] := ch;                                           { 0x35a }
    s[0] := CHR(len)                                        { 0x368 }
  END;

  { AppendDigit, 4:0x0378. }
  PROCEDURE AppendDigit(d: INTEGER);
  BEGIN
    AppendChar(CHR(d + 48))                                 { 0x38a }
  END;

  { Append2Digits, 4:0x0396. Two digits; with blankZero a leading 0 becomes a blank. }
{$SC+}
  PROCEDURE Append2Digits(n: INTEGER; blankZero: BOOLEAN);
  VAR
    t: INTEGER;             { D7 }
  BEGIN
    t := n DIV 10;                                          { 0x3a6 }
    IF (t = 0) AND blankZero THEN                           { 0x3b2: stops early }
      AppendChar(' ')                                       { 0x3bc }
    ELSE
      AppendDigit(t);                                       { 0x3c8 }
    AppendDigit(n MOD 10)                                   { 0x3e0 }
  END;

BEGIN { FormatScore }
  s := '';                                                  { 0x3f6 }
  CASE kind OF                                              { 0x414: table 0x418, no
                                                              OTHERWISE }
    ST_BIATHLON, ST_BOBSLED:
      BEGIN
        Append2Digits(score.b1, TRUE);                      { 0x434: minutes }
        AppendChar(':');                                    { 0x43e }
        Append2Digits(score.b2, FALSE);                     { 0x44e: seconds }
        AppendChar('.');                                    { 0x458 }
        AppendDigit(score.b3)                               { 0x466: tenths }
      END;
    ST_SKI_JUMP:
      BEGIN
        hundreds := score.lo DIV 100;                       { 0x478 }
        tens := score.lo DIV 10 MOD 10;                     { 0x48e }
        ones := score.lo MOD 10;                            { 0x49e }
        Append2Digits(hundreds, TRUE);                      { 0x4a8 }
        AppendDigit(tens);                                  { 0x4b0 }
        AppendChar('.');                                    { 0x4ba }
        AppendDigit(ones)                                   { 0x4c2 }
      END;
    ST_HOT_DOG, ST_FIGURE, ST_FREE:
      BEGIN
        Append2Digits(score.b3 DIV 10, TRUE);               { 0x4dc }
        AppendChar('.');                                    { 0x4e6 }
        AppendDigit(score.b3 MOD 10)                        { 0x4fe }
      END;
    ST_FINAL:
      Append2Digits(score.b3, TRUE)                         { 0x512 }
  END;
  FormatScore := s                                          { 0x524 }
END;

{ ------------------------------------------------------------------------------------------
  DrawScore, 4:0x0532. Draw FormatScore(score, kind) at (h, v) in the current port. s at
  A6-256; A6-512 is the compiler's temporary for the function result.
  ------------------------------------------------------------------------------------------ }
PROCEDURE DrawScore(score: LongInt; kind: StateID; h, v: INTEGER);
VAR
  s: Str255;                { A6-256 }
BEGIN
  s := FormatScore(LongWords(score), kind);                            { 0x552: copied from A6-512 }
  MoveTo(h, v);                                             { 0x55c }
  DrawString(s)                                             { 0x562 }
END;

{ ------------------------------------------------------------------------------------------
  OpenGameDialog, 4:0x090e. Show the main page and open dialog dlogID on it, optionally on
  a gray background.
  ------------------------------------------------------------------------------------------ }
PROCEDURE OpenGameDialog(dlogID: INTEGER; clear: BOOLEAN);
BEGIN
  flipRequest := FALSE;                                     { 0x912 }
  ShowMainPage;                                             { 0x916 }
  SetCrsrPin(savedCrsrPin);                                 { 0x91e }
  SetPort(@screenPort);                                     { 0x928 }
  IF clear THEN
  BEGIN
    BackPat(gray);                                          { 0x934 }
    EraseRect(screenPort.portRect)                          { 0x93a }
  END;
  curDialog := GetNewDialog(dlogID, NIL, WindowPtr(-1));    { 0x94a }
  InitCursor                                                { 0x94e }
END;

{ ------------------------------------------------------------------------------------------
  EndOfTurn, 4:0x0956. After a run: next player, next attempt, or the end of the event
  (in practice mode the Practice dialog 900 asks whether to go again). item at A6-2.
  ------------------------------------------------------------------------------------------ }
PROCEDURE EndOfTurn;
VAR
  item: INTEGER;            { A6-2 }
BEGIN
  WHILE flipRequest DO ;                                    { 0x960: wait for the flip }
  lastEvent := gameState;                                   { 0x962 }
  SetEventMask(everyEvent - keyUpMask);                     { 0x96c: -17 }
  FlushEvents(everyEvent, 0);                               { 0x978 }
  IF eventDone THEN
    SetState(ST_SEQUENCER)                                  { 0x984 }
  ELSE
  BEGIN
    IF competing THEN
      WaitTicksOrInput(TRUE, 600);                          { 0x99a: 10 s or input }
    ShowMainPage;                                           { 0x99e }
    curPlayer := curPlayer + 1;                             { 0x9aa }
    IF curPlayer <= numPlayers THEN
      EXIT(EndOfTurn);                                      { 0x9b8 }
    curPlayer := 1;                                         { 0x9ba }
    attempt := attempt + 1;                                 { 0x9c8 }
    IF (attempt <= attemptsPerEvent) AND competing THEN
      EXIT(EndOfTurn);                                      { 0x9de }
    IF competing THEN
    BEGIN
      eventDone := TRUE;                                    { 0x9e6 }
      showResults := TRUE                                   { 0x9ec }
    END
    ELSE
    BEGIN
      OpenGameDialog(900, FALSE);                           { 0x9fa: Practice }
      ModalDialog(NIL, item);                               { 0xa04 }
      DisposDialog(curDialog);                              { 0xa0a }
      HideCursor;                                           { 0xa0c }
      eventDone := item <> 1                                { 0xa18: 1 = again }
    END;
    IF eventDone THEN
      SetState(ST_SEQUENCER)                                { 0xa26 }
  END
END;

{ ------------------------------------------------------------------------------------------
  EnterMainMenu, 4:0x0a2e (not in the jump table).
  ------------------------------------------------------------------------------------------ }
PROCEDURE EnterMainMenu;
BEGIN
  gameState := ST_MAIN_MENU;                                { 0xa32 }
  OpenGameDialog(300, TRUE)                                 { 0xa3e: DLOG 300, the menu }
END;

{ ------------------------------------------------------------------------------------------
  SetState, 4:0x0a46. Enter state s: reset the screen and call the state's Enter/Init
  routine. State 1 (the sequencer) has none.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SetState(s: StateID);
VAR
  unused: Rect;             { A6-8: in the frame, never used }
BEGIN
  curPlayer := 0;                                           { 0xa4a }
  FlushEvents(everyEvent, 0);                               { 0xa56 }
  SetCursor(watchCursor);                                   { 0xa5c }
  ShowMainPage;                                             { 0xa5e }
  SetPort(@screenPort);                                     { 0xa68 }
  gameState := s;                                           { 0xa6a }
  ClearBothPages(gray);                                     { 0xa74 }
  CASE s OF                                                 { 0xa90: table 0xa94 }
    ST_MAIN_MENU:     EnterMainMenu;                        { 0xab2 }
    ST_SEQUENCER:     ;                                     { 0xab8 }
    ST_EVENT_SELECT:  EnterEventSelect;                     { 0xaba: CODE 12 }
    ST_REGISTRATION:  EnterRegistration;                    { 0xac0: CODE 19 }
    ST_RECORDS:       EnterWorldRecords;                    { 0xac6: CODE 22 }
    ST_RESULTS:       CheckWorldRecords;                    { 0xacc: CODE 21 }
    ST_FINAL:         ComputeMedalStandings;                { 0xad2: CODE 21 }
    ST_VOLUME:        EnterVolumeDialog;                    { 0xad8: CODE 13 }
    ST_OPENING:       OpeningInit;                          { 0xade: CODE 18 }
    ST_SKI_JUMP:      SkiJumpInit;                          { 0xae4: CODE 17 }
    ST_HOT_DOG:       HotDogInit;                           { 0xaea: CODE 14 }
    ST_BOBSLED:       BEGIN
                        BobsledInit;                        { 0xaf0: CODE 16 }
                        UnloadSeg(@BobsledInit)             { 0xafa }
                      END;
    ST_FREE:          SkateInit;                            { 0xafe: CODE 7 }
    ST_FIGURE:        SkateInit;                            { 0xb04: CODE 7 }
    ST_BIATHLON:      BiathlonInit                          { 0xb0a: CODE 15 }
  END
END;

{ ------------------------------------------------------------------------------------------
  RunMainMenu, 4:0x0b16 (not in the jump table). The main-menu dialog (DLOG 300). item at
  A6-2.
  ------------------------------------------------------------------------------------------ }
PROCEDURE RunMainMenu;
VAR
  item: INTEGER;            { A6-2 }
BEGIN
  REPEAT
    ModalDialog(NIL, item)                                  { 0xb20 }
  UNTIL item <> 1;                                          { 0xb28 }
  DisposDialog(curDialog);                                  { 0xb2e }
  CASE item OF                                              { 0xb44: table 0xb48 }
    9: quitFlag := TRUE;                                    { 0xb58 }
    7: SetState(ST_OPENING);                                { 0xb64 }
    6: SetState(ST_RECORDS);                                { 0xb6e }
    5: StartCompetition(2, FALSE);                          { 0xb7a: practice one event }
    2: StartCompetition(0, TRUE);                           { 0xb86: all events }
    3: StartCompetition(1, TRUE);                           { 0xb94: some events }
    4: StartCompetition(2, TRUE);                           { 0xba2: one event }
    8: SetState(ST_VOLUME)                                  { 0xbac }
  END
END;

{ ------------------------------------------------------------------------------------------
  RunSequencer, 4:0x0bb4 (not in the jump table). State 1: the results if due, else the
  lowest pending state, else the main menu. D7 = s.
  ------------------------------------------------------------------------------------------ }
PROCEDURE RunSequencer;
VAR
  s: -128..127;             { D7: clr.b, addq.b, cmpi.b }
BEGIN
  IF showResults THEN
    SetState(ST_RESULTS)                                    { 0xbc4 }
  ELSE
  BEGIN
    IF pendingStates <> [] THEN                             { 0xbd2 }
      FOR s := 0 TO 14 DO                                   { 0xc28 }
        IF s IN pendingStates THEN                          { 0xbf6 }
        BEGIN
          pendingStates := pendingStates - [s];             { 0xc1a: %_SING, %_DIFF, %_ADJ }
          SetState(s);                                      { 0xc20 }
          EXIT(RunSequencer)                                { 0xc24 }
        END;
    SetState(ST_MAIN_MENU)                                  { 0xc30 }
  END
END;

{ ------------------------------------------------------------------------------------------
  RunState, 4:0x0c3a. One step of the current state (the main loop calls it until quitFlag),
  then unload the state segments.
  ------------------------------------------------------------------------------------------ }
PROCEDURE RunState;
BEGIN
  UnloadSeg(@LoadSpriteSet);                                { 0xc44: CODE 5 }
  CASE gameState OF                                         { 0xc5c: table 0xc60 }
    ST_MAIN_MENU:     RunMainMenu;                          { 0xc7e }
    ST_SEQUENCER:     RunSequencer;                         { 0xc84 }
    ST_EVENT_SELECT:  RunEventSelect;                       { 0xc8a: CODE 12 }
    ST_RESULTS, ST_FINAL:
                      RunResultsDialog;                     { 0xc90: CODE 21, one arm }
    ST_REGISTRATION:  RunRegistration;                      { 0xc96: CODE 19 }
    ST_RECORDS:       RunWorldRecords;                      { 0xc9c: CODE 22 }
    ST_VOLUME:        RunVolumeDialog;                      { 0xca2: CODE 13 }
    ST_OPENING:       OpeningMain;                          { 0xca8: CODE 18 }
    ST_SKI_JUMP:      SkiJumpMain;                          { 0xcae: CODE 17 }
    ST_HOT_DOG:       HotDogMain;                           { 0xcb4: CODE 14 }
    ST_BOBSLED:       BobsledMain;                          { 0xcba: CODE 8 }
    ST_FREE:          SkateMain;                            { 0xcc0: CODE 7 }
    ST_FIGURE:        SkateMain;                            { 0xcc6: CODE 7 }
    ST_BIATHLON:      BiathlonMain                          { 0xccc: CODE 15 }
  END;
  UnloadSeg(@SkiJumpMain);                                  { 0xcd6: CODE 17 }
  UnloadSeg(@SkateMain);                                    { 0xcde: CODE 7 }
  UnloadSeg(@BiathlonMain);                                 { 0xce6: CODE 15 }
  UnloadSeg(@HotDogMain);                                   { 0xcee: CODE 14 }
  UnloadSeg(@BobsledMain);                                  { 0xcf6: CODE 8 }
  UnloadSeg(@RunEventSelect);                               { 0xcfe: CODE 12 }
  UnloadSeg(@OpeningMain);                                  { 0xd06: CODE 18 }
  UnloadSeg(@RunResultsDialog);                             { 0xd0e: CODE 21 }
  UnloadSeg(@RunRegistration);                              { 0xd16: CODE 19 }
  UnloadSeg(@RunWorldRecords);                              { 0xd1e: CODE 22 }
  UnloadSeg(@RunVolumeDialog);                              { 0xd26: CODE 13 }
  UnloadSeg(@StepAnimation)                                 { 0xd2e: CODE 6 }
END;

{ ------------------------------------------------------------------------------------------
  CloseEventOverlay, 4:0x0d34. Free what an event loaded and close its overlay file.
  Save-under buffers below the alternate screen buffer are heap blocks and are disposed;
  those in the gap zone are left. r at A6-10, D7 = i.
  ------------------------------------------------------------------------------------------ }
PROCEDURE CloseEventOverlay(baseID: INTEGER);
VAR
  i: INTEGER;               { D7 }
  r: Rect;                  { A6-10 }
BEGIN
  StopSound;                                                { 0xd3a }
  FOR i := 0 TO 1 DO                                        { 0xd7e }
  BEGIN
    IF ORD(player.saveUnder[i]) < ORD(GetAltScreenBase) THEN   { 0xd5e: the element
                                                              address first }
      DisposPtrAnyZone(Ptr(player.saveUnder[i]));           { 0xd6c }
    player.saveUnder[i] := NIL                              { 0xd78 }
  END;
  DisposeSpriteSet(spriteSet);                              { 0xd88 }
  DisposeSpriteSet(animSet);                                { 0xd90 }
  HUnlock(sndTable);                                        { 0xd98 }
  HPurge(sndTable);                                         { 0xda0 }
  ReleaseAllVEIN(baseID);                                   { 0xda8 }
  DisposPtrAnyZone(Ptr(frameUnpackBuf));                    { 0xdb0 }
  CloseResFile(overlayRefNum);                              { 0xdb8 }
  SetPort(@screenPort);                                     { 0xdc0 }
  r := screenPort.portRect;                                 { 0xdcc }
  ClipRect(r);                                              { 0xdd2 }
  SetPort(@altPort);                                        { 0xdda }
  ClipRect(r)                                               { 0xde0 }
END;

{ ------------------------------------------------------------------------------------------
  InitActor, 4:0x0dec. Start the player object: animation anim, motion VEIN veinID, floor
  LIMT limtID, empty save-under buffers. D7 = i.
  ------------------------------------------------------------------------------------------ }
PROCEDURE InitActor(limtID, veinID, anim: INTEGER);
VAR
  i: INTEGER;               { D7 }
BEGIN
  IF animSet <> NIL THEN
    SetAnimation(player.anim, anim, animSet, spriteSet);    { 0xe08: VAR, pea }
  GetVEIN(player.motion, veinID);                           { 0xe14 }
  LoadLIMT(limtID, 0);                                      { 0xe1e }
  FOR i := 0 TO 1 DO                                        { 0xe38 }
    player.saveUnder[i]^ := -1                              { 0xe32: a byte store }
END;

{ ------------------------------------------------------------------------------------------
  BeginTurn, 4:0x0e48. Before a run: keep the player's best attempt, then draw the status
  bar (name, country, best so far) on both pages and clip both ports above it. Biathlon
  and Bobsled are timed (lower wins); the set literal at 0xfc4 ($1D00) lists the events
  where the higher score wins.
  r at A6-8; D6 = better, D7 = higherWins, A3 = rgn, A4 = WITH.
  ------------------------------------------------------------------------------------------ }
PROCEDURE BeginTurn;
VAR
  r: Rect;                  { A6-8 }
  better, higherWins: BOOLEAN;   { D6, D7 }
  rgn: RgnHandle;           { A3 }
BEGIN
  ShowMainPage;                                             { 0xe50 }
  shownPage := TRUE;                                        { 0xe54 }
  higherWins := gameState IN [ST_HOT_DOG, ST_FIGURE, ST_SKI_JUMP, ST_FREE];   { 0xe7e }
  WITH players[curPlayer] DO
  BEGIN
    IF attempt = 1 THEN
      IF higherWins THEN
        best.all := 0                                       { 0xe9e }
      ELSE
        best.all := $00633B09                               { 0xea2: 99:59.9 }
    ELSE
    BEGIN
      better := best.all < score.all;                       { 0xeb4 }
      IF higherWins = better THEN
        best := score                                       { 0xeba }
    END;
    score.all := 0                                          { 0xebe }
  END;
  SetPort(@altPort);                                        { 0xec8 }
  ClipRect(altPort.portRect);                               { 0xece }
  SetPort(@screenPort);                                     { 0xed6 }
  ClipRect(screenPort.portRect);                            { 0xedc }
  SetRect(r, 0, 327, 300, 342);                             { 0xef0: the status bar }
  FillRect(r, black);                                       { 0xefa }
  TextMode(11);                                             { 0xf00 }
  MoveTo(10, 339);                                          { 0xf0a }
  DrawString(players[curPlayer].name);                      { 0xf1e }
  MoveTo(180, 339);                                         { 0xf28 }
  DrawString(players[curPlayer].country);                   { 0xf3c }
  IF attempt > 1 THEN
    DrawScore(players[curPlayer].best.all, gameState, 240, 339);   { 0xf64 }
  TextMode(9);                                              { 0xf6c }
  WITH screenPort DO                                        { 0xf6e: lea a5@(-314),a4, the
                                                              register of the players WITH }
    CopyBits(portBits, altPort.portBits, r, r, srcCopy, NIL);   { 0xf86: to the other page }
  SetPort(@screenPort);                                     { 0xf8e }
  rgn := NewRgn;                                            { 0xf94 }
  RectRgn(rgn, r);                                          { 0xf9c }
  DiffRgn(screenPort.clipRgn, rgn, rgn);                    { 0xfa6 }
  SetClip(rgn);                                             { 0xfaa }
  SetPort(@altPort);                                        { 0xfb2 }
  SetClip(rgn);                                             { 0xfb6 }
  DisposRgn(rgn)                                            { 0xfba }
END;

{ ------------------------------------------------------------------------------------------
  WaitForStart, 4:0x0fc6. Play sound 0 and blink the status bar (every 40 ticks) until a
  mouse-down or key-down is pending; the event stays in the queue. r at A6-14, port at
  A6-122; D6 = next, D7 = inverted.
  ------------------------------------------------------------------------------------------ }
PROCEDURE WaitForStart;
VAR
  next: LongInt;            { D6 }
  inverted: BOOLEAN;        { D7 }
  r: Rect;                  { A6-14 }
  port: GrafPort;           { A6-122 }
  unused: INTEGER;          { A6-124: in the frame, never used }
BEGIN
  PlaySound(0);                                             { 0xfd0 }
  SetRect(r, 0, 327, 300, 342);                             { 0xfe6 }
  OpenPort(@port);                                          { 0xfee }
  SetPort(@port);                                           { 0xff6 }
  next := TickCount;                                        { 0xffc }
  inverted := FALSE;                                        { 0xffe }
  REPEAT
    IF next < TickCount THEN                                { 0x1006 }
    BEGIN
      InvertRect(r);                                        { 0x100c }
      next := next + 40;                                    { 0x1010 }
      inverted := NOT inverted                              { 0x1018 }
    END
  UNTIL OSEventAvail(10, theEvent);                         { 0x102a: mouse-down, key-down }
  IF inverted THEN
    InvertRect(r);                                          { 0x1034 }
  ClosePort(@port);                                         { 0x103c }
  StopSound                                                 { 0x103e }
END;

END.  { Kernel }
