{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985) - the main program and its Pascal utility unit:
  CODE 1, the compiled Pascal parts
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_1.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_1.c). It is meant to compile
  to the same control flow, order of evaluation and memory accesses. It was put through
  the game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D- $R- $X-, $SC+ from WaitTicksOrInput on; tools/make_unit_test.py, the unit as WGUtil
  and the program with --program as WGMain): all five routines come out byte-for-byte the
  game's, apart from the fields the linker fills in and the TST.B V3.76 adds before
  copying a value parameter. The test program keeps its globals in a unit of their own,
  as the game does: the main program's own global area is empty (LINK A5,#0). Same
  conventions as the other files in this folder (see Results.pas for the compiler model).

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 227 lines for
  WGUtil, 143 for the globals unit and 194 for WGMain compiled without errors, 5 of 5
  routines identical (2 with the TST.B allowance), and the object file byte for byte the
  same as the first run's. MainSegment.a rebuilds all 2386 bytes of CODE 1, these routines
  included.

  CODE 1 also holds Apple's trap glue and Pascal runtime and Epyx's assembly routines. The
  whole segment, those parts included, is in MainSegment.a, an assembler source that
  re-assembles to the original bytes. This file has the five routines that were compiled
  from Pascal: the main program body (1:0x0004) and, at 1:0x07a2..0x093e,
  WaitTicksOrInput, CopyAltPageToScreen, LoadPicFile and ClearBothPages. The linker put
  those four after the assembly routines, apart from the main program, so they were a
  separate compilation unit. This file shows both units, the unit first; its name is
  unknown and "WGUtil" is ours.

  What is original, because the machine code fixes it:
    - the statements, constants and their order; the program ends by rebooting the Mac
      (Restart), so the runtime's end sequence after it is never reached;
    - randSeed := BXOR($1D872B41, TickCount) (0x2e). The compiler evaluates the right
      operand first: TickCount is popped into D0 and the constant loaded into D1;
    - the value given to MaxMem's VAR parameter: maxMemResult is set to $10000 first and
      then passed (0x5e-0x70), although MaxMem only writes it;
    - recordsRefNum receives Eject's result (0xb2): an unrelated INTEGER global used to
      hold a result nobody reads;
    - WaitTicksOrInput leaves its loop with a GOTO: the test jumps past the UNTIL straight
      to the flush (0x7ce). It is written THEN BEGIN GOTO 1; END: the compiler then keeps
      `BEQ over; BRA 1` as here, where a plain THEN GOTO 1 becomes one BNE. Its AND stops
      early (Scc, then BGE past the second test): $SC+. gotEvent is declared first
      (A6-1), deadline second (A6-6);
    - CopyAltPageToScreen computes 342 * 64 at run time (moveq #64; muls #342; ext.l):
      the compiler does not fold a constant product, and loads the right operand first.
      64 * 342 compiles to MOVE.W #342; ASL.W #6 instead;
    - LoadPicFile's frame: the copy of name 256, refNum 2, count 4, procs 52 (= 314) plus
      the register variables err (D7) 2, pic (A4) 4 and src (A3) 4 give LINK -324. The 2
      bytes at A6-258 are unused, where err's slot would be. err is assigned three times
      and never read;
    - EnsureAltScreen is assembly and does not keep the Pascal convention: when the
      alternate page is already there (the normal case, after its relaunch) it returns
      with a bare RTS and leaves pageOpt on the stack. Main runs with that stray word
      until the end; harmless, because Main addresses nothing through SP and never
      returns (docs/original_bugs.md 3.4);
    - ClearBothPages copies its Pattern value parameter (8 bytes, passed by address) into
      the frame (LINK -8).
  What is ours: the names except those in docs/symbols.json and docs/globals.md, and the
  comments. Offset comments point at the instruction that completes the statement.
  ============================================================================================ }

{ ---- declared elsewhere, shown for reference ------------------------------------------------ }
(*
VAR  maxMemResult: LongInt;                   { A5-4 }
     recordsRefNum: INTEGER;                  { A5-502 }
     pendingStates: StateSet;                 { A5-514 }
     showResults, quitFlag: BOOLEAN;          { A5-511, A5-89 }
     watchCursor: Cursor;                     { A5-88 }
     theEvent: EventRecord;                   { A5-20 }
     screenPort, altPort: GrafPort;           { A5-314, A5-206 }

  CODE 1 assembly (MainSegment.a):
PROCEDURE EnsureAltScreen(pageOpt: INTEGER);          { 1:0x692 }
PROCEDURE Restart;                                    { 1:0x154 }
PROCEDURE SetDeskPattern(VAR pat: Pattern);           { 1:0x772 }
PROCEDURE GetPicBytesProc(dataPtr: Ptr; byteCount: INTEGER);   { 1:0x782 }
  other segments, through the jump table:
PROCEDURE Setup;                                      { CODE 2:0x3e }
PROCEDURE SetState(s: StateID);                     { CODE 4:0xa46 }
PROCEDURE RunState;                                   { CODE 4:0xc3a }
PROCEDURE StopInt;                                    { CODE 4:0x000, Ghidra StopPageFlipper }
PROCEDURE ShowAltPage;                                { CODE 4:0x01e }
PROCEDURE ShowMainPage;                               { CODE 4:0x02a }
PROCEDURE StopSound;                                  { CODE 3:0x018 }
PROCEDURE StopSoundDriver;                            { CODE 3:0x12c }
*)

{ ------------------------------------------------------------------------------------------
  Unit 1: the utility unit, 1:0x07a2 ("WGUtil", our name). The main program and the event
  segments call its routines through the jump table.
  ------------------------------------------------------------------------------------------ }
UNIT WGUtil;

INTERFACE

USES MemTypes, QuickDraw, OSIntf, ToolIntf;   { Lisa Workshop Macintosh interfaces }

PROCEDURE WaitTicksOrInput(flush: BOOLEAN; ticks: INTEGER);
PROCEDURE CopyAltPageToScreen;
PROCEDURE LoadPicFile(name: Str255);
PROCEDURE ClearBothPages(pat: Pattern);

IMPLEMENTATION

{ WaitTicksOrInput, 1:0x07a2. Wait until a mouse-down or key-down is pending or ticks have
  passed; ticks = 0 waits for input only. The event is left in the queue unless flush. }
{$SC+}
PROCEDURE WaitTicksOrInput(flush: BOOLEAN; ticks: INTEGER);
LABEL 1;
VAR
  gotEvent: BOOLEAN;        { A6-1 }
  deadline: LongInt;        { A6-6 }
BEGIN
  deadline := TickCount + ticks;                            { 0x7b2 }
  REPEAT
    IF (deadline < TickCount) AND (ticks <> 0) THEN         { 0x7cc: TickCount first }
    BEGIN
      GOTO 1;                                               { 0x7ce }
    END;
    gotEvent := OSEventAvail(10, theEvent)                  { 0x7de: mDownMask + keyDownMask,
                                                              a literal: 2 + 8 would be
                                                              computed at run time }
  UNTIL gotEvent;                                           { 0x7e6 }
1:
  IF flush THEN
    FlushEvents(everyEvent, 0)                              { 0x7f6 }
END;

{ CopyAltPageToScreen, 1:0x07fe. The whole alternate video page onto the main one:
  64 bytes per row, 342 rows. }
PROCEDURE CopyAltPageToScreen;
BEGIN
  BlockMove(altPort.portBits.baseAddr, screenPort.portBits.baseAddr, 342 * 64)  { 0x814 }
END;

{ LoadPicFile, 1:0x081c. Draw a background picture file (a bare PICT in the data fork)
  into the alternate page, then copy it to the main page. The picture data are read into
  the main screen buffer, which is not shown at that moment, and DrawPicture reads them
  back through GetPicBytesProc and the pointer in ApplScratch ($A78). }
PROCEDURE LoadPicFile(name: Str255);
TYPE
  PtrPtr = ^Ptr;
VAR                         { name: the value-parameter copy at A6-256 }
  err: OSErr;               { D7; A6-258..-257 unused }
  refNum: INTEGER;          { A6-260 }
  count: LongInt;           { A6-264 }
  procs: QDProcs;           { A6-316 }
  pic: Handle;              { A4 }
  src: PtrPtr;              { A3 }
BEGIN
  IF FSOpen(name, 0, refNum) = noErr THEN                   { 0x846 }
  BEGIN
    ShowAltPage;                                            { 0x84a }
    SetPort(@altPort);                                      { 0x854 }
    SetStdProcs(procs);                                     { 0x85a }
    procs.getPicProc := @GetPicBytesProc;                   { 0x860 }
    count := 10;                                            { 0x866: the picture header }
    pic := NewHandle(count);                                { 0x874 }
    HLock(pic);                                             { 0x878 }
    err := FSRead(refNum, count, pic^);                     { 0x88c }
    HUnlock(pic);                                           { 0x890 }
    PicHandle(pic)^^.picFrame := altPort.portRect;          { 0x89e }
    src := POINTER($A78);                                   { 0x8a0: ApplScratch }
    src^ := screenPort.portBits.baseAddr;                   { 0x8a6 }
    count := 21888;                                         { 0x8aa: 64 * 342 }
    HideCursor;                                             { 0x8b2 }
    err := FSRead(refNum, count, src^);                     { 0x8c4 }
    altPort.grafProcs := @procs;                            { 0x8ca }
    DrawPicture(PicHandle(pic), altPort.portRect);          { 0x8d4 }
    altPort.grafProcs := NIL;                               { 0x8d6 }
    DisposHandle(pic);                                      { 0x8dc }
    err := FSClose(refNum);                                 { 0x8ea }
    CopyAltPageToScreen                                     { 0x8ec }
  END
END;

{ ClearBothPages, 1:0x08fa. Erase both video pages with pat and make it the desk pattern. }
PROCEDURE ClearBothPages(pat: Pattern);
BEGIN
  SetPort(@screenPort);                                     { 0x910 }
  BackPat(pat);                                             { 0x916 }
  EraseRect(screenPort.portRect);                           { 0x91c }
  SetPort(@altPort);                                        { 0x924 }
  BackPat(pat);                                             { 0x92a }
  EraseRect(altPort.portRect);                              { 0x930 }
  SetDeskPattern(pat)                                       { 0x936 }
END;

END.  { WGUtil }

{ ------------------------------------------------------------------------------------------
  Unit 2: the main program, 1:0x0004 (after the JSR to %_BEGIN at 0x0000). Its global
  declarations, the units it uses and the EXTERNAL declarations of the assembly routines
  are summarised in the reference block at the top.
  ------------------------------------------------------------------------------------------ }
PROGRAM WinterGames;

USES MemTypes, QuickDraw, OSIntf, ToolIntf, WGUtil { and the game's other units };

BEGIN
  MoreMasters;                                              { 0x16 }
  InitGraf(@thePort);                                       { 0x20 }
  randSeed := BXOR($1D872B41, TickCount);                   { 0x30 }
  InitFonts;                                                { 0x34 }
  FlushEvents(everyEvent, 0);                               { 0x3e }
  InitWindows;                                              { 0x40 }
  InitMenus;                                                { 0x42 }
  InitDialogs(NIL);                                         { 0x46 }
  TEInit;                                                   { 0x48 }
  EnsureAltScreen(-55);                                     { 0x4e: relaunches unless the
                                                              alternate page is there; on
                                                              return -55 stays on the stack }
  Setup;                                                    { 0x52: CODE 2 }
  UnloadSeg(@Setup);                                        { 0x5c }
  maxMemResult := $10000;                                   { 0x5e }
  maxMemResult := MaxMem(maxMemResult);                     { 0x70 }
  pendingStates := [ST_OPENING];                            { 0x74: [7] }
  showResults := FALSE;                                     { 0x7a }
  SetState(ST_SEQUENCER);                                   { 0x82: 1 }
  REPEAT
    RunState                                                { 0x86 }
  UNTIL quitFlag;                                           { 0x8e }
  StopInt;                                                  { 0x90 }
  StopSound;                                                { 0x94 }
  StopSoundDriver;                                          { 0x98 }
  ShowMainPage;                                             { 0x9c }
  InitCursor;                                               { 0xa0 }
  SetCursor(watchCursor);                                   { 0xa6 }
  recordsRefNum := Eject(NIL, 0);                           { 0xb2: the default volume }
  Restart                                                   { 0xb6: never returns }
END.
