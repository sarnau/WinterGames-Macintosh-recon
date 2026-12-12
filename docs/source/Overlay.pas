{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - the event overlay loader: CODE 5 (732 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_5.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_5.c). It is meant to compile
  to the same control flow, order of evaluation and memory accesses. It was put through
  the game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (with
  options $D- $R- $X-, tools/make_unit_test.py): all six routines come out byte-for-byte the
  game's, apart from the fields the linker fills in and one instruction. V3.76 tests the
  source of every value parameter it copies (TST.B (A0) before OpenEventOverlay copies s);
  the game's compiler never does, in any segment, so its code generator differs there.
  Same conventions as the other files in this folder (see Results.pas for the compiler
  model).

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 237 lines
  compiled without errors, 6 of 6 routines identical (1 with the TST.B allowance), and the
  object file byte for byte the same as the first run's. The routines fill all 728 bytes
  of CODE 5.

  Every event's Init calls OpenEventOverlay(baseID, bigLists, fileName), for example
  Hot Dog (300, TRUE, 'HotDog') at CODE 14:0x10. It opens the event's resource file and
  loads the sprite list (SPIN -> SPat), the animation list (ANIN -> ASer) and the sound
  bank (docs/animation_formats.md §1).

  What is original, because the machine code fixes it:
    - the procedures, every constant and the order of statements;
    - parameter order: OpenEventOverlay(baseID, bigLists, fileName) - the first parameter
      is pushed first (CODE 14:0x4-0xc); docs/architecture.md had the reverse and is
      corrected;
    - the lists: the index resource starts with the number of ids n; the list built in
      memory starts with n - 1, the last index, which is what GetListEntry (CODE 6) and
      MaxFrameBufSize compare against;
    - LoadIndexedResSet reads its own result slot back (0x4c, 0x72). Written here as
      `ResList(LoadIndexedResSet)^^`: Lisa Pascal accepts the function name as a variable
      in its own body there (the compile confirms it), which standard Pascal does not;
    - sizes in LongInt where the code extends (`extl`) and calls %I_MUL4;
    - gameState IN [8, 11, 13]: range check and BTST into the set word at 0x2d2 ($2900);
    - registers and LINK: LoadIndexedResSet 18 = idx^ WITH temp 4 + limit 2 + D6 2 + D7 2
      + A3 4 + A4 4; OpenEventOverlay 270 = s 256 + grow 4 + free 4 + D5 2 + D6 2 + D7 2 (D4 =
      baseID, a value parameter copied to a register, is not counted); SpriteSetHelper 0
      (A3, A4 = WITH);
    - the order of the local variables (the compiler places them downward in declaration
      order, the names of one list in reverse): OpenEventOverlay's integers come first,
      then free, grow; MaxFrameBufSize's frame has 6 bytes no code uses before its FOR
      limit, declared here as unused;
    - MaxFrameBufSize compares size > max (CMP.W D7,D5), not max < size.
  Reconstruction choices, each confirmed by the byte-identical recompile:
    - LoadIndexedResSet's A3 holds the new list and then each item handle; the source reused
      the variable. A6-16 holds idx^ and is read once: a WITH kept in the frame because A3
      and A4 are taken;
    - free := MaxMem(grow) (A6-270) is never read.
  What is ours: the names except those in docs/symbols.json, and the comments.

  Bug: MaxFrameBufSize never initialises max; it clears size instead
  (docs/original_bugs.md 2.5).
  ============================================================================================ }

{ ---- declared elsewhere, shown for reference ------------------------------------------------ }
(*
TYPE  IndexRes   = RECORD count: INTEGER; ids: ARRAY [0..0] OF INTEGER END;       { SPIN, ANIN }
      IndexHandle = ^^IndexRes;
      ResList    = ^^RECORD last: INTEGER; items: ARRAY [0..0] OF Handle END;
      SpatFrame  = RECORD hOff, vOff, words, rows: INTEGER;              { bit 15 of words
                     data: ARRAY [0..0] OF INTEGER END;                  = packed; Kernel }
      SpatPtr    = ^SpatFrame;  SpatHandle = ^SpatPtr;
VAR   overlayRefNum: INTEGER;  frameUnpackBuf: SpatPtr;                 { A5-500, A5-498 }
      spriteSet, animSet: ResList;  sndTable: Handle;                 { A5-326, -330, -334 }
      player: GameObject;                                             { A5-416; saveUnder at
                                                                        A5-360, -356 }
      nextFrameTick: LongInt;  curPlayer, attempt, attemptsPerEvent: -128..127;
                                                         { A5-338, -516, -518, -517 }
FUNCTION  NewHandleGapFirst(logicalSize: Size): Handle;         { CODE 4:0x78 }
FUNCTION  NewPtrGapFirst(logicalSize: Size): Ptr;               { CODE 4:0xa8 }
FUNCTION  GetDetachedResource(t: ResType; id: INTEGER): Handle;   { CODE 4:0x130 }
PROCEDURE MemFullDeath;                                  { CODE 4:0x11e: SysError(-108) }
PROCEDURE InitGapZone;                                   { CODE 4:0x36 }
*)

{ ------------------------------------------------------------------------------------------
  LoadIndexedResSet, 5:0x0000. Read the index resource (indexType, id), load each listed
  itemType resource detached, and return a handle to the list of their handles. NIL if the
  index is missing. Frame: idx^ A6-16 (WITH), limit A6-18. D6 = i, D7 = n; A3 = h,
  A4 = idx.
  ------------------------------------------------------------------------------------------ }
FUNCTION LoadIndexedResSet(indexType, itemType: ResType; id: INTEGER): ResList;
VAR
  i, n: INTEGER;           { D6, D7 }
  h: Handle;               { A3 }
  idx: IndexHandle;        { A4 }
BEGIN
  idx := IndexHandle(GetResource(indexType, id));           { 0x14 }
  IF idx = NIL THEN                                         { 0x18 }
    LoadIndexedResSet := NIL                                { 0x1a }
  ELSE
  BEGIN
    WITH idx^^ DO                                           { 0x22: frame temp A6-16 }
      n := count;                                           { 0x2a }
    h := NewHandleGapFirst(n * 4 + 2);                      { 0x3c }
    n := n - 1;                                             { 0x3e }
    IF h = NIL THEN MemFullDeath;                           { 0x44 }
    LoadIndexedResSet := ResList(h);                        { 0x48 }
    ResList(LoadIndexedResSet)^^.last := n;                 { 0x52: reads the result slot }
    FOR i := 0 TO n DO                                      { 0x54 }
    BEGIN
      h := GetDetachedResource(itemType, idx^^.ids[i]);     { 0x70 }
      ResList(LoadIndexedResSet)^^.items[i] := h            { 0x7c }
    END;
    ReleaseResource(Handle(idx))                            { 0x8c }
  END
END;

{ ------------------------------------------------------------------------------------------
  LoadSpriteSet, 5:0x009c. Frame: list A6-4.
  ------------------------------------------------------------------------------------------ }
FUNCTION LoadSpriteSet(id: INTEGER): ResList;
VAR
  list: ResList;
BEGIN
  list := LoadIndexedResSet('SPIN', 'SPat', id);            { 0xb2 }
  LoadSpriteSet := list                                     { 0xb6 }
END;

{ ------------------------------------------------------------------------------------------
  SpriteSetHelper, 5:0x00cc. Save-under size of sprite i: one extra word per row, both
  planes, plus an 8-byte header. A3 = WITH list^^, A4 = WITH items[i]^^.
  ------------------------------------------------------------------------------------------ }
FUNCTION SpriteSetHelper(list: ResList; i: INTEGER): INTEGER;
BEGIN
  WITH list^^ DO                                            { 0xd8: A3 }
    WITH SpatHandle(items[i])^^ DO                          { 0xe4: A4 }
      SpriteSetHelper := (BAND(words, $7FFF) + 1) * rows * 2 + 8   { 0x108 }
END;

{ ------------------------------------------------------------------------------------------
  MaxFrameBufSize, 5:0x0118. The same computation inline, over all sprites. Frame: limit
  A6-14. D5 = max (never initialised), D6 = i, D7 = size; A4 = WITH list^^, A3 = WITH
  items[i]^^.
  ------------------------------------------------------------------------------------------ }
FUNCTION MaxFrameBufSize(list: ResList): INTEGER;
VAR
  max, i, size: INTEGER;   { D5, D6, D7 }
  unused: ARRAY [1..3] OF INTEGER;   { A6-12: in the frame, never used }
BEGIN
  size := 0;                                                { 0x120: max was meant,
                                                              original_bugs.md 2.5 }
  WITH list^^ DO                                            { 0x126: A4 }
    FOR i := 0 TO last DO                                   { 0x128 }
    BEGIN
      WITH SpatHandle(items[i])^^ DO                        { 0x138: A3 }
        size := (BAND(words, $7FFF) + 1) * rows * 2 + 8;   { 0x15c }
      IF size > max THEN max := size                        { 0x15e }
    END;
  MaxFrameBufSize := max                                    { 0x16e }
END;

{ ------------------------------------------------------------------------------------------
  LoadAnimSet, 5:0x017c.
  ------------------------------------------------------------------------------------------ }
FUNCTION LoadAnimSet(id: INTEGER): ResList;
BEGIN
  LoadAnimSet := LoadIndexedResSet('ANIN', 'ASer', id)      { 0x192 }
END;

{ ------------------------------------------------------------------------------------------
  OpenEventOverlay, 5:0x01a6. Frame: s A6-256 (the copied name), grow A6-266, free A6-270.
  D4 = baseID (copied by the prologue), D5 = n, D6 = maxSize, D7 = i.
  ------------------------------------------------------------------------------------------ }
PROCEDURE OpenEventOverlay(baseID: INTEGER; bigLists: BOOLEAN; s: Str255);
VAR
  n, maxSize, i: INTEGER;   { D5, D6, D7 }
  free, grow: Size;         { A6-270, A6-266 }
BEGIN
  InitGapZone;                                              { 0x1c2 }
  grow := -8192;                                            { 0x1c6 }
  free := MaxMem(grow);                                     { 0x1d8: never used }
  overlayRefNum := OpenResFile(s);                          { 0x1e4 }
  spriteSet := LoadSpriteSet(baseID);                         { 0x1f0 }
  maxSize := MaxFrameBufSize(spriteSet);                    { 0x1fe }
  frameUnpackBuf := SpatPtr(NewPtrGapFirst(maxSize * 2 + 20));   { 0x212 }
  IF bigLists THEN n := maxSize                             { 0x21c }
  ELSE n := 10;                                             { 0x220 }
  FOR i := 0 TO 1 DO                                        { 0x222: one per video page }
  BEGIN
    player.saveUnder[i] := NewPtrGapFirst(n);               { 0x242 }
    player.saveUnder[i]^ := -1                              { 0x252: empty }
  END;
  animSet := LoadAnimSet(baseID);                             { 0x266 }
  sndTable := GetDetachedResource('SndT', baseID);            { 0x276 }
  SetSoundTable(sndTable);                                  { 0x27e }
  nextFrameTick := TickCount;                               { 0x286 }
  curPlayer := 1;                                           { 0x28a }
  attempt := 1;                                             { 0x290 }
  IF gameState IN [8, 11, 13] THEN                          { 0x296: Hot Dog, Ski Jump,
                                                              Bobsled }
    attemptsPerEvent := 3                                   { 0x2b8 }
  ELSE
    attemptsPerEvent := 1                                   { 0x2c0 }
END;
