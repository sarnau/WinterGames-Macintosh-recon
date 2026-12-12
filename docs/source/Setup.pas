{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - one-time setup: CODE 2 (270 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_2.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_2.c). It is meant to compile
  to the same control flow, order of evaluation and memory accesses. It was put through
  the game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D- $R- $X-, $D+ for SetupInt alone; tools/make_unit_test.py, test unit SetupSeg): all
  three routines come out byte-for-byte the game's, apart from the fields the linker fills
  in, SetupInt with its MacsBug name. Same conventions as the other files in this folder (see Results.pas for the compiler model).

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 196 lines
  compiled without errors, 3 of 3 routines identical with no allowance, and the object
  file byte for byte the same as the first run's. Since then SetupInt carries its own
  name and $D+, so its 10-byte MacsBug name SETUPINT is compiled too (198 lines, 3 of 3
  identical, SetupInt 42 bytes with the name). The routines are 244 of CODE 2's 266 bytes;
  the rest is the assembly routine ResetWMgrPort (22 bytes) in SetupTail.a, which
  re-assembles to them (tools/reasm.py tools/reasm_specs/code2.json ... --verify). So all of
  CODE 2 is covered.

  Main (CODE 1) calls Setup once and then unloads the segment. Setup opens the two screen
  ports, shows the title picture for up to 20 seconds, starts the sound driver (CODE 3,
  SoundDriver.a) and the page-flip VBL task.

  What is original, because the machine code fixes it:
    - the procedures, every constant and the order of statements; SetupInt comes after
      Setup in the code, so SetupInt needs a FORWARD declaration;
    - the one MacsBug name, SETUPINT, at 0xea. A MacsBug name follows the RTS of the routine
      it names (CODE 4's STOPINT at 4:0x14 follows the routine at 4:0x0), so SETUPINT is
      the routine at 2:0xca (Ghidra StartPageFlipper), not the routine at 2:0x0 as
      docs/architecture.md and docs/function_notes.json had it (both corrected; the CODE 7
      names follow the same rule). The compiler writes the first 8 letters of a procedure's
      name, so the developer's name began with SetupInt; the source uses it and switches
      $D+ on for this one routine, so the compiler writes the name as the game has it.
      "INT" is the VBL interrupt task: SETUPINT installs it, STOPINT removes it;
    - ResetWMgrPort (2:0xf4) is assembly, linked in after SETUPINT's name: no LINK, low-memory
      globals by absolute address. It is declared EXTERNAL here, with its code in a comment;
    - `@x` for the port addresses and InstallFlipVBL's arguments (`lea ...; movel a0`), PEA
      for GetCrsrPin's VAR parameter and for SetCursor's 68-byte value parameter;
    - watchCursor := h^^ copies the 68-byte Cursor with a 17-long loop (0x6e);
    - LINK sizes: Setup 10 = cursor 4 (A4) + cdef 4 (A3) and 2 bytes no code uses;
      InitScreenPorts 8 with no frame access at all; SetupInt 0. The unused room
      is declared as variables named unused (their real names and types are unknown).
  What is ours: the names except those in docs/symbols.json, and the comments.

  Offset comments, as in the other files, point at the instruction that completes the
  statement (the store, the call); a copy loop is given by its start.
  ============================================================================================ }

{ ---- declared elsewhere, shown for reference ------------------------------------------------ }
(*
VAR  screenPort, altPort: GrafPort;  frontPort, backPort: GrafPtr;  { A5-314, -206, -94, -98 }
     dkGrayPat: Pattern;                                           { A5-986 }
     savedCrsrPin: Rect;  watchCursor: Cursor;                     { A5-322, A5-88 }
     quitFlag: BOOLEAN;  numPlayers, curPlayer: 0..255;             { A5-89, -515, -516 }
     pendingStates: StateSet;                                      { A5-514 }
     shownPage, flipRequest: BOOLEAN;                              { A5-1150, A5-1149 }
FUNCTION  GetAltScreenBase: Ptr;                          { CODE 1:0x684: ScrnBase XOR $8000 }
PROCEDURE ClearBothPages(VAR pat: Pattern);               { CODE 1:0x8fa }
PROCEDURE GetCrsrPin(VAR r: Rect);                        { CODE 1:0x940 }
PROCEDURE LoadPicFile(name: Str255);                      { CODE 1:0x81c }
PROCEDURE InstallFlipVBL(request, page: Ptr);             { CODE 1:0x6ea }
PROCEDURE StartSoundDriver;                               { CODE 3:0xca }
PROCEDURE WaitTicksOrInput(flush: BOOLEAN; ticks: INTEGER);   { CODE 1:0x7a2 }
PROCEDURE HNoPurge(h: Handle);                            { CODE 1:0x126: Pascal glue for the
                                                            trap, through the jump table }
*)

{ ------------------------------------------------------------------------------------------
  ResetWMgrPort, 2:0x00f4 - assembly:
        MOVE.L    WMgrPort,-(SP)        ; 2F38 09DE
        _InitPort
        MOVE.L    GrayRgn,-(SP)         ; 2F38 09EE
        MOVEA.L   WMgrPort,A0
        PEA       16(A0)                ; portRect
        _RectRgn
        RTS
  The Window Manager port and the gray region both become the full screen.
  ------------------------------------------------------------------------------------------ }
PROCEDURE ResetWMgrPort; EXTERNAL;

{ ------------------------------------------------------------------------------------------
  InitScreenPorts, 2:0x0000. Two GrafPorts, one per video page; the second draws into the
  alternate screen buffer.
  ------------------------------------------------------------------------------------------ }
PROCEDURE InitScreenPorts;
VAR
  unused: Rect;            { A6-8: in the frame, never used }
BEGIN
  ResetWMgrPort;                                            { 0x4 }
  frontPort := @screenPort;                                 { 0xc }
  backPort := @altPort;                                     { 0x14 }
  OpenPort(@screenPort);                                    { 0x1e }
  OpenPort(@altPort);                                       { 0x26 }
  altPort.portBits.baseAddr := GetAltScreenBase;            { 0x2e }
  ClearBothPages(dkGrayPat)                                 { 0x36 }
END;

PROCEDURE SetupInt; FORWARD;

{ ------------------------------------------------------------------------------------------
  Setup, 2:0x003e. A3 = cdef, A4 = cursor.
  ------------------------------------------------------------------------------------------ }
PROCEDURE Setup;
VAR
  cdef: Handle;            { A3 }
  cursor: CursHandle;      { A4 }
  unused: INTEGER;         { in the frame, never used }
BEGIN
  quitFlag := FALSE;                                        { 0x46 }
  numPlayers := 0;                                          { 0x4a }
  curPlayer := 0;                                           { 0x4e }
  GetCrsrPin(savedCrsrPin);                                 { 0x56 }
  pendingStates := [];                                      { 0x5a }
  cursor := GetCursor(4);                                   { 0x66: the watch }
  watchCursor := cursor^^;                                  { 0x68: 17 longs }
  ReleaseResource(Handle(cursor));                          { 0x78 }
  SetCursor(watchCursor);                                   { 0x7e }
  InitScreenPorts;                                          { 0x80 }
  cdef := GetResource('CDEF', 0);                           { 0x8e }
  HNoPurge(cdef);                                           { 0x92: kept for the check boxes
                                                              of the event select dialog }
  LoadPicFile('Title.Pic');                                 { 0x9a }
  WaitTicksOrInput(TRUE, 1200);                             { 0xa6: 20 s or a click or key }
  ShowCursor;                                               { 0xaa }
  StartSoundDriver;                                         { 0xac }
  SetupInt                                                  { 0xb0 }
END;

{ ------------------------------------------------------------------------------------------
  SetupInt, 2:0x00ca (Ghidra StartPageFlipper). Install the VBL task that shows the other
  video page when the frame loop asks for it. The name is the developer's: its MacsBug name
  SETUPINT follows the RTS (0xea), so this one routine was compiled with $D+.
  ------------------------------------------------------------------------------------------ }
{$D+}
PROCEDURE SetupInt;
BEGIN
  shownPage := FALSE;                                       { 0xce }
  flipRequest := FALSE;                                     { 0xd2 }
  InstallFlipVBL(@flipRequest, @shownPage)                  { 0xe2 }
END;
{$D-}
