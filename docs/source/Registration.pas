{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - player registration, name and flag: CODE 19
  (1066 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_19.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_19.c). It is meant to compile
  to the same control flow, order of evaluation and memory accesses. It was put through
  the game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D- $R- $X-; tools/make_unit_test.py, test unit Regist): all four routines come out
  byte-for-byte the game's, apart from the fields the linker fills in. Same conventions
  as the other files in this folder (see Results.pas for the compiler model).

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 301 lines
  compiled without errors, 4 of 4 routines identical with no allowance, and the object
  file byte for byte the same as the first run's. The routines fill all 1062 bytes of CODE
  19.

  State 2. DLOG/DITL 302 live in the Flags file: 1 Done, 2 More Flags, 3 "Player #1",
  4 the name (editText), 5..13 nine flag pictures. PICT 301..309 are page 1 and 310..318
  page 2; flag n is PICT 300 + n and plays anthem n - 1.

  What is original, because the machine code fixes it:
    - the procedures, every constant and the order of statements;
    - Unhighlight and HighlightItem are nested in RunRegistration: they get the static link
      (`movel fp,sp@-`) and reach sel, page and hiliteBox through it (A4 in Unhighlight,
      A3 in HighlightItem, which passes it on to Unhighlight);
    - BlockMove(@s, @name, 20) with `@` computed into A0 (0x312) - the name is copied as a
      block, after the length was cut to 19 by hand;
    - string constants: 'EPX' fits a long and is stored with one `movel` (0x10);
      'Contestant' and the country table are copied by their own size;
    - the CASE on itemHit: SUBQ chain with arms 2, 1 and OTHERWISE in that order (0x1c2);
    - LINK sizes: EnterRegistration 256 = tmp; RunRegistration 550, in declaration order
      from the top (register variables keep a frame slot, the names of one list are
      placed in reverse): done 2, len 2, itemHit 2, textHandle 4, itemHandle 4, i 2,
      itemType 2, box 8, hiliteBox 8, page 2, sel 1 (+1 pad), countries 256, s 256. The
      WITH register A4 is not counted;
    - GetResource('PICT', page + i): the code loads i (D7) and adds page to it (0x222).
      The compiler starts with the right operand, as it does for comparisons; i + page
      compiles the other way round;
  Reconstruction choices, each confirmed by the byte-identical recompile:
    - itemHit (A6-6) is also the item number in the "More Flags" loop; the source reused it.
  What is ours: the names except those in docs/symbols.json, and the comments.
  ============================================================================================ }

{ ---- declared elsewhere, shown for reference ------------------------------------------------ }
(*
CONST ST_SEQUENCER = 1;  patXor = 10;
VAR   players: ARRAY [1..8] OF PlayerRec;  numPlayers: -128..127;     { A5-842, A5-515 }
      competing: BOOLEAN;  pendingStates: StateSet;                   { A5-510, A5-514 }
      curDialog: DialogPtr;  overlayRefNum: INTEGER;  sndTable: Handle;   { -506, -500, -334 }
*)

{ ------------------------------------------------------------------------------------------
  EnterRegistration, 19:0x0000. Player 1 is preset as "Contestant" of EPX (the Epyx flag);
  practice mode keeps that and skips the dialog. Frame: tmp A6-256. A4 = WITH players[1].
  ------------------------------------------------------------------------------------------ }
PROCEDURE EnterRegistration;
VAR
  tmp: Str255;
BEGIN
  WITH players[1] DO                                        { 0x6: A4 }
  BEGIN
    flag := 9;                                              { 0xa }
    country := 'EPX';                                       { 0x10 }
    tmp := 'Contestant';                                    { 0x18 }
    BlockMove(@tmp, @name, 20)                              { 0x36 }
  END;
  IF NOT competing THEN                                     { 0x3a }
  BEGIN
    numPlayers := 1;                                        { 0x44 }
    SetState(ST_SEQUENCER)                                  { 0x4e }
  END
  ELSE
  BEGIN
    sndTable := GetResource('SndT', 100);                   { 0x60 }
    SetSoundTable(sndTable);                                { 0x68 }
    overlayRefNum := OpenResFile('Flags');                  { 0x74 }
    OpenGameDialog(302, TRUE)                               { 0x80 }
  END
END;

{ ------------------------------------------------------------------------------------------
  RunRegistration, 19:0x0186. Up to eight players each type a name and click a flag; Done
  with an empty name ends. Frame: s A6-550, countries A6-294, sel A6-37 (selected flag
  1..18, 0 = none), page A6-36 (301 or 310), hiliteBox A6-34, box A6-26, itemType A6-18,
  itemHandle A6-14, textHandle A6-10, itemHit A6-6. D5 = done, D6 = len, D7 = i;
  A4 = WITH players[numPlayers].
  ------------------------------------------------------------------------------------------ }
PROCEDURE RunRegistration;
VAR
  done: BOOLEAN;           { D5 }
  len: INTEGER;            { D6 }
  itemHit: INTEGER;        { A6-6 }
  itemHandle, textHandle: Handle;   { A6-14, A6-10 }
  i: INTEGER;              { D7 }
  itemType: INTEGER;       { A6-18 }
  hiliteBox, box: Rect;    { A6-34, A6-26 }
  page: INTEGER;           { A6-36 }
  sel: -128..127;          { A6-37 }
  s, countries: Str255;    { A6-550, A6-294 }

  { Unhighlight, 19:0x00a0. Erase the frame around the selected flag. A4 = static link. }
  PROCEDURE Unhighlight;
  BEGIN
    IF sel <> 0 THEN                                        { 0xaa }
    BEGIN
      StopSound;                                            { 0xb0: the anthem }
      PenSize(3, 3);                                        { 0xbc }
      PenMode(patXor);                                      { 0xc2 }
      FrameRect(hiliteBox);                                 { 0xc8: on white, XOR erases it }
      sel := 0;                                             { 0xca }
      PenNormal                                             { 0xce }
    END
  END;

  { HighlightItem, 19:0x00d8. Frame flag picture item, select its flag and play its anthem.
    A3 = static link, A4 = WITH hiliteBox. }
  PROCEDURE HighlightItem(item: INTEGER);
  BEGIN
    IF sel <> 0 THEN Unhighlight;                           { 0xee }
    GetDItem(curDialog, item, itemType, itemHandle, hiliteBox);   { 0x106 }
    WITH hiliteBox DO                                       { 0x108 }
    BEGIN
      top := top - 4;                                       { 0x110 }
      left := left - 4;                                     { 0x118 }
      right := right + 3;                                   { 0x122 }
      bottom := bottom + 3                                  { 0x12c }
    END;
    PenSize(3, 3);                                          { 0x138 }
    WITH hiliteBox DO                                       { 0x13a }
    BEGIN
      bottom := bottom + 1;                                 { 0x144 }
      right := right + 1                                    { 0x14e }
    END;
    FrameRect(hiliteBox);                                   { 0x156 }
    sel := item - 4 + page - 301;                           { 0x168 }
    PlaySound(sel - 1)                                      { 0x176 }
  END;

BEGIN
  numPlayers := 0;                                          { 0x18e }
  page := 301;                                              { 0x192 }
  sel := 0;                                                 { 0x198 }
  countries := 'USAFRAGBRURSCANMEXJPNHOLEPXFRGAUTITAESPDENAUSNORIRLBRA';   { 0x19c }
  ShowWindow(curDialog);                                    { 0x1b0 }
  SetPort(curDialog);                                       { 0x1b6 }
  REPEAT
    ModalDialog(NIL, itemHit);                              { 0x1be }
    done := FALSE;                                          { 0x1c0 }
    CASE itemHit OF                                         { 0x1c2 }
      2: BEGIN                                              { 0x1d4: More Flags }
           Unhighlight;
           IF page = 301 THEN page := 310                   { 0x1da }
           ELSE page := 301;
           FOR i := 0 TO 8 DO                               { 0x1f0 }
           BEGIN
             itemHit := i + 4 + 1;                          { 0x1fa }
             GetDItem(curDialog, itemHit, itemType, itemHandle, box);   { 0x212 }
             HPurge(itemHandle);                            { 0x218 }
             itemHandle := GetResource('PICT', page + i);   { 0x22c }
             SetDItem(curDialog, itemHit, itemType, itemHandle, box);   { 0x244 }
             InvalRect(box)                                 { 0x24a }
           END
         END;
      1: BEGIN                                              { 0x258: Done }
           GetDItem(curDialog, 4, itemType, textHandle, box);   { 0x26c }
           GetIText(textHandle, s);                         { 0x276 }
           len := ORD(s[0]);                                { 0x286 }
           IF len <> 0 THEN                                 { 0x288 }
           BEGIN
             SetIText(textHandle, '');                      { 0x296 }
             IF sel = 0 THEN                                { 0x298: no flag chosen: the last
                                                              on the page, Epyx or Brazil }
               HighlightItem(13);                           { 0x2a4 }
             numPlayers := numPlayers + 1;                  { 0x2b0 }
             WITH players[numPlayers] DO                    { 0x2c2: A4 }
             BEGIN
               flag := sel;                                 { 0x2c6 }
               country[0] := CHR(3);                        { 0x2ce }
               FOR i := 1 TO 3 DO                           { 0x2d4 }
                 country[i] := countries[(sel - 1) * 3 + i];    { 0x2f4 }
               IF len > 19 THEN s[0] := CHR(19);            { 0x300 }
               BlockMove(@s, @name, 20)                     { 0x322 }
             END;
             Unhighlight;                                   { 0x328 }
             IF numPlayers >= 8 THEN                        { 0x32c }
               done := TRUE                                 { 0x334 }
             ELSE
             BEGIN                                          { "Player #n": the last character
                                                              becomes the next number }
               GetDItem(curDialog, 3, itemType, textHandle, box);   { 0x34c }
               GetIText(textHandle, s);                     { 0x356 }
               len := ORD(s[0]);                            { 0x366 }
               s[len] := CHR(numPlayers + 49);              { 0x378: '1' + numPlayers }
               SetIText(textHandle, s);                     { 0x384 }
               InvalRect(box)                               { 0x38a }
             END
           END
           ELSE
             done := TRUE                                   { 0x38e: empty name ends }
         END;
      OTHERWISE                                             { 0x392 }
        IF itemHit > 4 THEN HighlightItem(itemHit)          { 0x3a0: a flag }
    END;
    PenNormal                                               { 0x3a4 }
  UNTIL done;                                               { 0x3a6 }
  CloseResFile(overlayRefNum);                              { 0x3b0 }
  DisposDialog(curDialog);                                  { 0x3b6 }
  HideCursor;                                               { 0x3b8 }
  StopSound;                                                { 0x3ba }
  HUnlock(sndTable);                                        { 0x3c2 }
  HPurge(sndTable);                                         { 0x3ca }
  IF numPlayers = 0 THEN pendingStates := [];               { 0x3d4: nobody, no events }
  SetState(ST_SEQUENCER)                                    { 0x3dc }
END;
