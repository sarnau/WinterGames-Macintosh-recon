{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - the sound volume dialog: CODE 13 (208 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_13.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_13.c). It is meant to compile
  to the same control flow, order of evaluation and memory accesses. It was put through
  the game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D- $R- $X-; tools/make_unit_test.py): all three routines come out byte-for-byte the game's, apart from the
  fields the linker fills in. Same conventions as the other files in this folder (see Results.pas for the compiler model).

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 184 lines
  compiled without errors, 3 of 3 routines identical with no allowance, and the object
  file byte for byte the same as the first run's. The routines fill all 204 bytes of CODE
  13.

  State 6. DITL 440: 1 OK, 2..9 radio buttons for volume 0..7, 10 the title.

  What is original, because the machine code fixes it:
    - the procedures, every constant and the order of statements;
    - UpdateVolumeRadios is nested in RunVolumeDialog: it is called with the static link
      (`movel fp,sp@-`) and reaches itemHit, itemHandle, itemType, box and last through it
      (A4);
    - LINK 18 = itemHit 2 + itemHandle 4 + itemType 2 + box 8 + last 2;
    - RunVolumeDialog returns to state 0, the main menu (`clrw`, 0xc2).
  Not fixed by the code (both forms compile to these bytes):
    - `IF itemHit = 1 THEN EXIT(UpdateVolumeRadios)`: the code is `bne` over a lone `bra` to
      the end (0x2a), which an empty THEN with an ELSE would also give; this file uses EXIT.
  What is ours: the names except those in docs/symbols.json, and the comments.

  Bug: clicking the radio button that is already on turns it off (docs/original_bugs.md
  1.9).
  ============================================================================================ }

{ ---- declared elsewhere, shown for reference ------------------------------------------------ }
(*
CONST ST_MAINMENU = 0;  ST_VOLUME = 6;
VAR   curDialog: DialogPtr;                                           { A5-506 }
PROCEDURE GetSoundVol(VAR level: INTEGER);                            { CODE 1:0x3c6 }
PROCEDURE SetSoundVol(level: INTEGER);                                { CODE 1:0x34a }
*)

{ ------------------------------------------------------------------------------------------
  EnterVolumeDialog, 13:0x0000.
  ------------------------------------------------------------------------------------------ }
PROCEDURE EnterVolumeDialog;
BEGIN
  gameState := ST_VOLUME;                                   { 0x4 }
  OpenGameDialog(440, TRUE)                                 { 0x12 }
END;

{ ------------------------------------------------------------------------------------------
  RunVolumeDialog, 13:0x008c. Frame: itemHit A6-2, itemHandle A6-6, itemType A6-8,
  box A6-16, last A6-18 (the radio button that is on, 0 = none).
  ------------------------------------------------------------------------------------------ }
PROCEDURE RunVolumeDialog;
VAR
  itemHit: INTEGER;
  itemHandle: Handle;
  itemType: INTEGER;
  box: Rect;
  last: INTEGER;

  { UpdateVolumeRadios, 13:0x001a. A4 = static link. }
  PROCEDURE UpdateVolumeRadios;
  BEGIN
    IF itemHit = 1 THEN EXIT(UpdateVolumeRadios);           { 0x24: OK }
    SetSoundVol(itemHit - 2);                               { 0x36 }
    GetDItem(curDialog, itemHit, itemType, itemHandle, box);    { 0x4e }
    SetCtlValue(ControlHandle(itemHandle), 1);              { 0x58 }
    IF last <> 0 THEN                                       { 0x5a: also when last = itemHit,
                                                              which turns the new one off }
    BEGIN
      GetDItem(curDialog, last, itemType, itemHandle, box); { 0x74 }
      SetCtlValue(ControlHandle(itemHandle), 0)             { 0x7c }
    END;
    last := itemHit                                         { 0x7e }
  END;

BEGIN
  last := 0;                                                { 0x90 }
  GetSoundVol(itemHit);                                     { 0x98 }
  itemHit := itemHit + 2;                                   { 0x9c: its radio button }
  UpdateVolumeRadios;                                       { 0xa2 }
  REPEAT
    ModalDialog(NIL, itemHit);                              { 0xac }
    UpdateVolumeRadios                                      { 0xb0 }
  UNTIL itemHit = 1;                                        { 0xb4 }
  DisposDialog(curDialog);                                  { 0xc0 }
  SetState(ST_MAINMENU)                                     { 0xc4 }
END;
