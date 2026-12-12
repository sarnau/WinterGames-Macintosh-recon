{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - the mouse used as a joystick: CODE 10 (346 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_10.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_10.c). It is meant to compile
  to the same control flow, order of evaluation and memory accesses. It was put through
  the game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D- $R- $X-, and $SC+ for ReadMouseStick; tools/make_unit_test.py): all three routines
  come out byte-for-byte the game's, apart from the fields the linker fills in. Same
  conventions as the other files in this folder (see Results.pas for the compiler model).

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 203 lines
  compiled without errors, 3 of 3 routines identical with no allowance, and the object
  file byte for byte the same as the first run's. The routines fill all 342 bytes of CODE
  10.

  The mouse is kept near the screen centre (256, 170). ReadMouseStick reports a direction
  when it has moved more than 32 pixels and puts it back. Used by the events' input
  routines (docs/events.md, "ReadMouseStick").

  What is original, because the machine code fixes it:
    - the procedures, every constant and the order of statements;
    - the Cmd-. test: three nested IFs (plain branches, 0x7c-0x9e). BAND on zero-extended
      LongInts; in the second the constant is loaded first (0x8e), which the compiler
      does for BAND(message, $FF): it swaps the operands (a test unit shows BAND($FF,
      message) loading message first);
    - (adx > 32) OR (ady > 32): Scc with an early stop (0xe2-0xf2), so $SC+;
    - adx > ady (CMP.W D6,D5), not ady < adx;
    - ReadMouseStick's result is assigned in three places and not at all when the direction
      equals the last one reported (docs/original_bugs.md 3.3);
    - registers: D4 = dy, D5 = ady, D6 = adx, D7 = dir; LINK 16 = pt 4 + dy, dx 4 + adx,
      ady 4 + dir 1 + moved 1 + 2 bytes no code uses (declared as unused), in that order
      (the names of one list are placed in reverse). dx lives in the frame although dy has
      a register.
  What is ours: the local names and the comments.
  ============================================================================================ }

{ ---- declared elsewhere, shown for reference ------------------------------------------------ }
(*
CONST cmdKey = $0100;  everyEvent = -1;
VAR   theEvent: EventRecord;         { A5-20: what -20, message -18, modifiers -6 }
      eventDone: BOOLEAN;            { A5-509: Cmd-. aborts the event }
      lastStickDir: 0..4;            { A5-1169 }
FUNCTION  GetOSEvent(mask: INTEGER; VAR evt: EventRecord): BOOLEAN;   { CODE 1:0x32e glue }
PROCEDURE SetCrsrPin(VAR r: Rect);                                    { CODE 4:0x85a }
PROCEDURE SetMousePos(h, v: INTEGER);                                 { CODE 4:0x86c }
*)

{ ------------------------------------------------------------------------------------------
  PinMouseAroundCenter, 10:0x0000. Confine the cursor to a box of +-dh, +-dv around the
  centre. Frame: r A6-8.
  ------------------------------------------------------------------------------------------ }
PROCEDURE PinMouseAroundCenter(dh, dv: INTEGER);
VAR
  r: Rect;
BEGIN
  SetRect(r, 256 - dh, 170 - dv, 256 + dh, 170 + dv);      { 0x30 }
  SetCrsrPin(r)                                             { 0x36 }
END;

{ ------------------------------------------------------------------------------------------
  ResetMouseStick, 10:0x0040.
  ------------------------------------------------------------------------------------------ }
PROCEDURE ResetMouseStick;
BEGIN
  PinMouseAroundCenter(40, 40);                             { 0x4c }
  SetMousePos(256, 170);                                    { 0x58 }
  lastStickDir := 0                                         { 0x5c }
END;

{$SC+}
{ ------------------------------------------------------------------------------------------
  ReadMouseStick, 10:0x0064. 1 up, 2 down, 3 right, 4 left, 0 none or button. Edge-triggered:
  the same direction twice reports nothing new. Frame: pt A6-4, dx A6-8, moved A6-14.
  ------------------------------------------------------------------------------------------ }
FUNCTION ReadMouseStick: SignedByte;
VAR
  pt: Point;               { A6-4 }
  dx, dy: INTEGER;         { A6-8, D4 }
  ady, adx: INTEGER;       { D5, D6 }
  dir: -128..127;          { D7 }
  moved: BOOLEAN;          { A6-14 }
  unused: INTEGER;         { A6-16: in the frame, never used }
BEGIN
  IF GetOSEvent(everyEvent, theEvent) THEN                  { 0x7c: takes the event off the
                                                              queue }
    IF BAND(theEvent.modifiers, cmdKey) <> 0 THEN           { 0x8c }
      IF BAND(theEvent.message, $FF) = ORD('.') THEN        { 0x9e }
        eventDone := TRUE;                                  { 0xa0 }
  moved := FALSE;                                           { 0xa6 }
  GetMouse(pt);                                             { 0xae }
  dx := pt.h - 256;                                         { 0xb8 }
  adx := dx;                                                { 0xbc }
  dy := pt.v - 170;                                         { 0xc8 }
  ady := dy;                                                { 0xca }
  IF dx < 0 THEN adx := -adx;                               { 0xcc }
  IF dy < 0 THEN ady := -ady;                               { 0xd8 }
  IF (adx > 32) OR (ady > 32) THEN                          { 0xe2 }
  BEGIN
    moved := TRUE;                                          { 0xf4 }
    IF adx > ady THEN                                       { 0xfa: a tie is vertical }
      IF dx > 0 THEN dir := 3 ELSE dir := 4                 { 0xfe }
    ELSE
      IF dy > 0 THEN dir := 2 ELSE dir := 1;                { 0x10c }
    IF dir <> lastStickDir THEN                             { 0x116 }
    BEGIN
      lastStickDir := dir;                                  { 0x11c }
      ReadMouseStick := dir                                 { 0x120 }
    END                                                     { else: result not assigned }
  END
  ELSE
    ReadMouseStick := 0;                                    { 0x126 }
  IF Button THEN                                            { 0x12c }
  BEGIN
    ReadMouseStick := 0;                                    { 0x132 }
    moved := TRUE                                           { 0x136 }
  END;
  IF moved THEN                                             { 0x13c }
    SetMousePos(256, 170)                                   { 0x14a: back to the centre }
END;
