{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - competition setup and event select: CODE 12
  (632 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_12.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_12.c). It is meant to compile
  to the same control flow, order of evaluation and memory accesses. It was put through
  the game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D- $R- $X-, $SC+ from RunEventSelect on; tools/make_unit_test.py, test unit EventSel):
  all three routines come out byte-for-byte the game's, apart from the fields the linker
  fills in and one register-save difference: V3.76 uses D3 as scratch in StartCompetition
  without saving it, the game's code generator saves it. Same conventions as the other
  files in this folder (see Results.pas for the compiler model).

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 248 lines
  compiled without errors, 3 of 3 routines identical (1 with the saved D3), and the object
  file byte for byte the same as the first run's. The routines fill all 628 bytes of CODE
  12.

  Jump table: EnterEventSelect (state 3 Enter), StartCompetition (called by the main menu
  in CODE 4), RunEventSelect (state 3 Run). DITL 301: 1 OK, 2 Cancel, 3..8 the events in
  state order (Hot Dog .. Bobsled), 9 the "Select Event" title. DLOG 301 is invisible
  until ShowWindow.

  What is original, because the machine code fixes it:
    - the procedures, every constant and the order of statements;
    - sets: pendingStates is a SET OF 0..15 in one word, element n = bit n. Constant sets
      are word constants ([2, 3] = 12, [7..14] = $7F80, [14] = $4000); adding the constant
      [7] is an inline OR (0x258); adding or removing [event] calls the set runtime in
      CODE 1 (%_SING, %_UNION or %_DIFF, %_ADJ);
    - BAND/BOR/BSL on zero-extended LongInts (0x116, 0x228); the 5 is a sum of constants,
      checkBoxProc + 4: a plain 5 compiles to MOVEQ, the sum to CLR.L; MOVE.W #5 as here;
    - the CASE on itemHit: a jump table at 0x168 (base 0x166) with arms in the order
      1..2, 3, 4, 8, 6, 5, 7 and no OTHERWISE (docs/original_bugs.md 2.8);
    - medals[m] := 0 on the packed nibble array, read-modify-write with D3 as a compiler
      temporary (0x36-0x62);
    - (pendingStates <> []) AND competing: Scc with an early stop (0x24c-0x256), the
      short-circuit option $SC+;
    - LINK sizes, in declaration order (register variables keep a frame slot):
      StartCompetition 4 = m, p; RunEventSelect 26 = itemHit 2 + value 2 + itemHandle 4 +
      itemType 2 + box 8 + l 4 + done, event 2 + 2 bytes no code uses.
  Reconstruction choices, each confirmed by the byte-identical recompile:
    - in SOME mode the FOR loop over the buttons uses itemHit (A6-2) as its variable; the
      source reused it;
    - the "ALL" branch: the rest of the procedure is its ELSE (`braw` to the end, 0xac).
  What is ours: the local names and the comments.

  Bugs: in ALL mode the dialog that EnterEventSelect opened is never disposed
  (docs/original_bugs.md 2.10).
  ============================================================================================ }

{ ---- declared elsewhere, shown for reference ------------------------------------------------ }
(*
CONST ST_SEQUENCER = 1;  ST_EVENTSELECT = 3;  checkBoxProc = 1;
      MODE_ALL = 0;  MODE_SOME = 1;  MODE_ONE = 2;
TYPE  StateSet = SET OF 0..15;
VAR   compMode: 0..2;  competing: BOOLEAN;  pendingStates: StateSet;   { A5-512, -510, -514 }
      curDialog: DialogPtr;                                           { A5-506 }
      players: ARRAY [1..8] OF PlayerRec;                             { A5-842; see Results.pas }
PROCEDURE OpenGameDialog(id: INTEGER; erase: BOOLEAN);                { CODE 4:0x90e }
PROCEDURE SetState(s: StateID);                                     { CODE 4:0xa46 }
*)

{ ------------------------------------------------------------------------------------------
  EnterEventSelect, 12:0x0000.
  ------------------------------------------------------------------------------------------ }
PROCEDURE EnterEventSelect;
BEGIN
  gameState := ST_EVENTSELECT;                              { 0x4 }
  OpenGameDialog(301, TRUE)                                 { 0x12 }
END;

{ ------------------------------------------------------------------------------------------
  StartCompetition, 12:0x001a - from the main menu: (0, TRUE) ALL, (1, TRUE) SOME,
  (2, TRUE) ONE, (2, FALSE) practice. D3 = compiler temporary, D6 = m, D7 = p.
  ------------------------------------------------------------------------------------------ }
PROCEDURE StartCompetition(mode: SignedByte; compete: BOOLEAN);
VAR
  m: -128..127;            { D6 }
  p: INTEGER;              { D7 }
BEGIN
  compMode := mode;                                         { 0x22 }
  competing := compete;                                     { 0x28 }
  FOR p := 1 TO 8 DO                                        { 0x2e }
    FOR m := 0 TO 2 DO                                      { 0x32 }
      players[p].medals[m] := 0;                            { 0x62 }
  pendingStates := [2, 3];                                  { 0x74: registration, then event
                                                              select }
  SetState(ST_SEQUENCER)                                    { 0x7e }
END;

{$SC+}
{ ------------------------------------------------------------------------------------------
  RunEventSelect, 12:0x008c. Frame: itemHit A6-2, itemHandle A6-8, itemType A6-10,
  box A6-18. D4 = value, D5 = l, D6 = done, D7 = event.
  ------------------------------------------------------------------------------------------ }
PROCEDURE RunEventSelect;
VAR
  itemHit: INTEGER;        { A6-2 }
  value: INTEGER;          { D4 }
  itemHandle: Handle;      { A6-8 }
  itemType: INTEGER;       { A6-10 }
  box: Rect;               { A6-18 }
  l: LongInt;              { D5 }
  done: BOOLEAN;           { D6 }
  event: -128..127;        { D7: not set before the loop }
  unused: INTEGER;         { in the frame, never used }
BEGIN
  pendingStates := [];                                      { 0x94 }
  IF compMode = MODE_ALL THEN                               { 0x98 }
  BEGIN
    pendingStates := [7..14];                               { 0x9e: opening, six events,
                                                              final standings }
    SetState(ST_SEQUENCER)                                  { 0xa8: the dialog stays open,
                                                              original_bugs.md 2.10 }
  END
  ELSE
  BEGIN
    IF compMode = MODE_ONE THEN                             { 0xb0 }
    BEGIN
      GetDItem(curDialog, 1, itemType, itemHandle, box);    { 0xcc }
      MoveControl(ControlHandle(itemHandle), 1000, 1000)    { 0xda: OK out of sight }
    END
    ELSE
    BEGIN                                                   { SOME }
      pendingStates := [14];                                { 0xde }
      FOR itemHit := 3 TO 8 DO                              { 0xe4 }
      BEGIN
        GetDItem(curDialog, itemHit, itemType, itemHandle, box);   { 0x100 }
        IF itemType = ctrlItem + btnCtrl THEN               { 0x102 }
        BEGIN                                               { make it a check box: variation
                                                              5 = checkBoxProc 1 + bit 2 (4),
                                                              which has no documented use;
                                                              useWFont would be 8 }
          l := ORD(ControlHandle(itemHandle)^^.contrlDefProc);     { 0x110 }
          l := BOR(BAND(l, $00FFFFFF), BSL(checkBoxProc + 4, 24));         { 0x128 }
          ControlHandle(itemHandle)^^.contrlDefProc := Handle(l)   { 0x130 }
        END
      END
    END;
    done := FALSE;                                          { 0x140 }
    ShowWindow(curDialog);                                  { 0x146 }
    REPEAT
      ModalDialog(NIL, itemHit);                            { 0x14e }
      CASE itemHit OF                                       { 0x150 }
        1, 2: BEGIN                                         { 0x178: OK, Cancel }
                done := TRUE;
                event := 0;
                IF itemHit = 2 THEN                         { 0x17c }
                  pendingStates := []                       { 0x184 }
              END;
        3: event := 8;                                      { 0x18a: Hot Dog }
        4: event := 9;                                      { 0x18e: Biathlon }
        8: event := 13;                                     { 0x192: Bobsled }
        6: event := 11;                                     { 0x196: Ski Jump }
        5: event := 10;                                     { 0x19a: Figure Skating }
        7: event := 12                                      { 0x19e: Free Skating }
      END;
      IF event <> 0 THEN                                    { 0x1a0 }
      BEGIN
        GetDItem(curDialog, itemHit, itemType, itemHandle, box);   { 0x1ba }
        value := GetCtlValue(ControlHandle(itemHandle));    { 0x1c2 }
        IF value = 0 THEN                                   { 0x1c6 }
          pendingStates := pendingStates + [event]          { 0x1ec }
        ELSE
          pendingStates := pendingStates - [event];         { 0x214 }
        IF compMode = MODE_ONE THEN                         { 0x218 }
          done := TRUE                                      { 0x220: the first event clicked }
        ELSE
          SetCtlValue(ControlHandle(itemHandle), BAND(value + 1, 1))   { 0x238: toggle }
      END
    UNTIL done;                                             { 0x23c }
    DisposDialog(curDialog);                                { 0x244 }
    IF (pendingStates <> []) AND competing THEN             { 0x24e }
      pendingStates := pendingStates + [7];                 { 0x260: the Opening Ceremony }
    SetState(ST_SEQUENCER)                                  { 0x268 }
  END
END;
