{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - the judges' score panel: CODE 9 (608 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_9.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_9.c). It is meant to compile
  to the same control flow, order of evaluation and memory accesses. It was put through
  the game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D- $R- $X-; tools/make_unit_test.py): both routines come out byte-for-byte the game's,
  apart from the fields the linker fills in and the TST.B V3.76 adds before copying a
  value parameter (DrawStringAt's s), which the game's compiler never has. Same
  conventions as the other files in this folder (see Results.pas for the compiler model).

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 214 lines
  compiled without errors, 2 of 2 routines identical (1 with the TST.B allowance), and the
  object file byte for byte the same as the first run's. The routines fill all 604 bytes
  of CODE 9.

  ShowJudgesScores is the only entry in the jump table. Hot Dog calls it with
  (score, 20, 100) and Figure and Free Skating with (base, 286, 58) (docs/events.md §6).
  It draws a panel of eight judges, gives each a score near the base with a little noise,
  and returns the rounded mean.

  What is original, because the machine code fixes it:
    - the procedures, every constant, the order of statements and of evaluation;
    - the noise: BAND(BSR(Random, 5), 3) - 1, so -1..+2, written before base: the code
      computes it first (0x17c); BAND and BSR take zero-extended
      LongInts (`clrl; ... movew d1,d0` builds ORD4 of the INTEGER result, 0x17c);
    - FOR loops with constant bounds compare at the bottom; k is a byte (`addqb`, `cmpib`);
    - the judges' string: a constant is assigned to a Str255 by copying the literal's
      26 bytes, pad byte included (0xe2); s[0] := CHR(3) and s[k] := s[k + 3] work on
      the length byte and characters directly;
    - registers: D4 = y (a value parameter copied to a register, not counted by LINK),
      D5 = k, D6 = score, D7 = j. LINK 276 = k 2 + ticks 4 + total 2 + j, score 4 + r 8
      + s 256, in that order (register variables keep a frame slot; the names of one
      list are placed in reverse).
  Reconstruction choices, each confirmed by the byte-identical recompile:
    - D7 is the judge index and then holds the mean (0x20a). Lisa Pascal gives each
      variable its own location, so the source reused j for it.
  What is ours: the names except ShowJudgesScores and DrawStringAt (Ghidra names, kept for
  docs/symbols.json; events.md calls it JudgeScore), and the comments.

  Conventions: addresses are CODE 9 offsets. Literal pool at 0x23c: 'Total', then the
  26-byte judges' string at 0x242.
  ============================================================================================ }

{ ---- declared elsewhere, shown for reference ------------------------------------------------ }
(*
VAR  screenPort: GrafPort;  white: Pattern;               { A5-314, A5-954 }
PROCEDURE Delay(numTicks: LongInt; VAR finalTicks: LongInt);            { CODE 1:0x146 }
PROCEDURE ShowMainPage;                                                 { CODE 4:0x2a }
PROCEDURE DrawScore(value: LongInt; kind: SignedByte; h, v: INTEGER);    { CODE 4:0x532 }
PROCEDURE PlaySound(n: INTEGER);                                        { CODE 3:0x4e }
*)

{ ------------------------------------------------------------------------------------------
  DrawStringAt, 9:0x0000. Value string parameter: the address is pushed and the callee copies
  256 bytes into its frame (A6-256).
  ------------------------------------------------------------------------------------------ }
PROCEDURE DrawStringAt(s: Str255; h, v: INTEGER);
BEGIN
  MoveTo(h, v);                                             { 0x1c }
  DrawString(s)                                             { 0x22 }
END;

{ ------------------------------------------------------------------------------------------
  ShowJudgesScores, 9:0x002c. Frame: s A6-276, r A6-20, total A6-8, ticks A6-6.
  ------------------------------------------------------------------------------------------ }
FUNCTION ShowJudgesScores(base, y, maxScore: INTEGER): INTEGER;
VAR
  k: -128..127;            { D5 }
  ticks: LongInt;          { A6-6 }
  total: INTEGER;          { A6-8 }
  score, j: INTEGER;       { D6, D7 }
  r: Rect;                 { A6-20 }
  s: Str255;               { A6-276 }
BEGIN
  Delay(10, ticks);                                         { 0x40 }
  ShowMainPage;                                             { 0x44 }
  SetPort(@screenPort);                                     { 0x4e }
  SetRect(r, 20, y, 492, y + 40);                           { 0x66 }
  FillRect(r, white);                                       { 0x70 }
  PenSize(2, 2);                                            { 0x7a }
  FrameRect(r);                                             { 0x80 }
  InsetRect(r, 3, 3);                                       { 0x8e }
  PenSize(1, 1);                                            { 0x98 }
  r.right := r.left + 50;                                   { 0xa2 }
  InsetRect(r, 2, 2);                                       { 0xb2: 25..71 }
  FOR j := 0 TO 7 DO                                        { 0xb4: the eight judge boxes }
  BEGIN
    FrameRect(r);                                           { 0xbc }
    OffsetRect(r, 50, 0)                                    { 0xc8 }
  END;
  r.right := 17;                                            { 0xd2: left is 425 here, so r is
                                                              empty and the Total box is not
                                                              framed (original_bugs.md 1.8) }
  FrameRect(r);                                             { 0xdc: draws nothing }
  total := 0;                                               { 0xde }
  s := 'URSYUGFRGITASUIGDRUSACAN';                          { 0xe2 }
  FOR j := 0 TO 7 DO                                        { 0xf4 }
  BEGIN
    s[0] := CHR(3);                                         { 0xfe: the first three letters }
    DrawStringAt(s, j * 50 + 38, y + 18);                   { 0x11c }
    FOR k := 1 TO 22 DO                                     { 0x120: shift the rest left }
      s[k] := s[k + 3]                                      { 0x13e }
  END;
  DrawStringAt('Total', 440, y + 18);                       { 0x162 }
  FOR j := 0 TO 7 DO                                        { 0x166 }
  BEGIN
    IF base > 0 THEN                                        { 0x16c }
      IF base < maxScore THEN                               { 0x176 }
        score := BAND(BSR(Random, 5), 3) + base - 1         { 0x19c: computed as LongInt }
      ELSE
        score := maxScore                                   { 0x1a0: no noise at the cap }
    ELSE
      score := 0;                                           { 0x1a6 }
    IF score < 0 THEN score := 0;                           { 0x1a8 }
    IF score > maxScore THEN score := maxScore;             { 0x1ae: base max-1 + 2 }
    total := total + score;                                 { 0x1b8 }
    DrawScore(score, 8, j * 50 + 38, y + 32);               { 0x1d8: kind 8 = "x.y" }
    IF score > 0 THEN                                       { 0x1dc }
    BEGIN
      PlaySound(1);                                         { 0x1e4 }
      Delay(15, ticks)                                      { 0x1f0 }
    END
  END;
  j := (total + 4) DIV 8;                                   { 0x206: the rounded mean }
  DrawScore(j, 8, 444, y + 32);                             { 0x220 }
  PlaySound(1);                                             { 0x228 }
  ShowJudgesScores := j                                     { 0x22c }
END;
