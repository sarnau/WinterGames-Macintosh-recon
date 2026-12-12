{ ============================================================================================
  Winter Games (Epyx, Macintosh, 1985/86) - the animation stepper and the LIMT floor: CODE 6
  (806 bytes)
  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

  A RECONSTRUCTION in Lisa Pascal, not the original source. It was written from the
  disassembly (extracted/disasm/CODE_6.s) and checked statement by statement against it and
  against the Ghidra decompile (extracted/ghidra/decomp/CODE_6.c). It is meant to compile
  to the same control flow, order of evaluation and memory accesses. It was put through
  the game's compiler, Lisa Pascal V3.76 of the Workshop 3.9 update, in LisaEm (options
  $D- $R- $X-, and $SC+ from StepAnimation on; tools/make_unit_test.py): all eight
  routines come out byte-for-byte the game's, apart from the fields the linker fills in.
  Same conventions as the other files in this folder (see Results.pas for the compiler
  model, SkiJump.pas for the types).

  The full rebuild of 12 Dec 2026 (tools/recompile_all.sh) confirmed it: 256 lines
  compiled without errors, 8 of 8 routines identical with no allowance, and the object
  file byte for byte the same as the first run's. The routines fill all 802 bytes of CODE
  6.

  The ASer series, the AnimState record and the LIMT polyline are described in
  docs/animation_formats.md; the types are those of SkiJump.pas.

  What is original, because the machine code fixes it:
    - the procedures, every constant and the order of statements;
    - flag tests are BAND on zero-extended LongInts (`clrl; moveb; andiw #255; movew; andl`)
      and BXOR for the ping-pong flip (0x15a);
    - OR of two comparisons: StepAnimation's uses Scc with an early stop (0x104), but
      GetListEntry's `(i > last) OR (i < 0)` is evaluated in full, with no branch between
      the two tests (0x12-0x1c): the option $SC+ (short-circuit) is switched on between
      the two, placed here just before StepAnimation;
    - AnimState and the ASer series are PACKED records: cursor and flags are bytes at +8
      and +9, the series' data starts at +4. The series' first byte is not named flags:
      inside WITH anim, aser^^ (StepAnimation here, Biathlon 0xa66) `flags` is the
      animation's (A4+9) while `last` and `data` are the series' (A3);
    - StepAnimation's A3 is the WITH for aser^^, not a variable (it takes no room in the
      frame, unlike CurrentAnimFrame's p); its `last` and delay are still read through
      aser^^ written out, which the compiler reloads;
    - the ping-pong flip is BXOR(flags, ANIM_FORWARD + ANIM_BACKWARD): a sum of constants
      is folded to a word (clrl, movew #3: 0x154), a plain 3 would be moveq;
    - the anim and motion parameters are VAR (the callers pass player.anim, player.motion
      or a WITH's motion): A4 is loaded at the WITH, after the other parameters;
    - StepAnimation compares cur > limit (CMP.W D7,D5), not limit < cur;
    - StepAnimation: EXIT is a branch over a lone `braw` to the end (0x9c); `last` and the
      delay are read through anim.aser^^, the data bytes through the register pointer p (A3);
    - GroundHeightAt assigns its result directly (`clrb fp@(12)`, 0x2a6, and 0x2d4) and
      computes the height in LongInt: %I_MUL4, then %I_DIV4 (0x2f2, 0x306);
    - LINK: GetListEntry 0; CurrentAnimFrame 6 = frame 2 + p 4; GroundHeightAt 6 = px 2
      + py 4; StepAnimation 6 = limit, step, cur. A value parameter copied to a register
      (D7 = i, D4 = tick) is not counted.
  Reconstruction choices, each confirmed by the byte-identical recompile:
    - `cursor := 0` goes through D0 (`moveq #0,d0; moveb d0`, 0x62), as for a subrange
      constant (the compile reproduces it).
  What is ours: the names except those in docs/symbols.json (GetListEntry is ours), and
  the comments.
  ============================================================================================ }

{ ---- declared elsewhere, shown for reference ------------------------------------------------ }
(*
TYPE  LimtProfile = ARRAY [0..0] OF Point;               { (v, h) pairs, h ascending }
      LimtHandle  = ^^LimtProfile;
VAR   limtCurPt, limtNextPt: Point;   limtSegIndex: INTEGER;   limtRes: LimtHandle;
                                                         { A5-1168, -1164, -1160, -1158 }
FUNCTION GetSpriteFrame(list: ResList; frame: INTEGER): Handle;    { CODE 4:0x206 }
*)

CONST
  ANIM_FORWARD = $01;  ANIM_BACKWARD = $02;     { the low bits of AnimState.flags }

{ ------------------------------------------------------------------------------------------
  GetListEntry, 6:0x0000. Item i of a list built by LoadIndexedResSet (CODE 5), NIL if i is
  out of range. D7 = i; A4 = WITH list^^.
  ------------------------------------------------------------------------------------------ }
FUNCTION GetListEntry(list: ResList; i: INTEGER): Handle;
BEGIN
  WITH list^^ DO                                            { 0x10: A4 }
    IF (i > last) OR (i < 0) THEN                           { 0x12 }
      GetListEntry := NIL                                   { 0x1e }
    ELSE
      GetListEntry := items[i]                              { 0x28 }
END;

{ ------------------------------------------------------------------------------------------
  SetAnimation, 6:0x003a. Start animation animIndex. A4 = WITH anim.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SetAnimation(VAR anim: AnimState; animIndex: INTEGER; aninList, spinList: ResList);
BEGIN
  WITH anim DO                                              { 0x40: A4; VAR: the callers
                                                              push the address with PEA }
  BEGIN
    spin := spinList;                                       { 0x44 }
    aser := ASerHandle(GetListEntry(aninList, animIndex));  { 0x58 }
    nextTick := TickCount;                                  { 0x60: the first step is due }
    cursor := 0;                                            { 0x64 }
    flags := aser^^.initFlags                               { 0x74 }
  END
END;

{$SC+}
{ ------------------------------------------------------------------------------------------
  StepAnimation, 6:0x0084. Advance the cursor when the step is due. D4 = tick, D5 = limit,
  D6 = step, D7 = cur; A4 = WITH anim, A3 = WITH aser^^.
  ------------------------------------------------------------------------------------------ }
PROCEDURE StepAnimation(VAR anim: AnimState; tick: LongInt);
VAR
  limit, step, cur: INTEGER;  { D5, D6, D7 }
BEGIN
  WITH anim, aser^^ DO                                      { 0x90: A4, A3 }
  BEGIN
    IF tick < nextTick THEN EXIT(StepAnimation);            { 0x9a }
    limit := aser^^.last;                                   { 0xa8 }
    cur := cursor;                                          { 0xb4 }
    step := 1;                                              { 0xb6 }
    IF BAND(flags, $80) <> 0 THEN step := 2;                { 0xcc: (frame, ticks) pairs }
    IF BAND(flags, $01) <> 0 THEN                           { 0xe4: forward }
      cur := cur + step
    ELSE IF BAND(flags, $02) <> 0 THEN                      { 0xfe: backward }
      cur := cur - step;
    IF (cur < 0) OR (cur > limit) THEN                      { 0x102: past an end }
      IF BAND(flags, $04) <> 0 THEN                         { 0x124: wrap }
        IF cur < 0 THEN cur := limit ELSE cur := 0
      ELSE IF BAND(flags, $08) <> 0 THEN                    { 0x146: ping-pong }
      BEGIN
        flags := BXOR(flags, ANIM_FORWARD + ANIM_BACKWARD); { 0x15c: reverse; the sum
                                                              is folded to a word: clrl,
                                                              movew #3 }
        IF cur < 0 THEN cur := step ELSE cur := limit - step
      END
      ELSE
        cur := cursor;                                      { 0x178: hold }
    IF data[cur] < 0 THEN                                   { 0x17a: a jump, not re-checked }
      cur := cur + data[cur];                               { 0x186 }
    IF BAND(flags, $80) <> 0 THEN                           { 0x19c }
      nextTick := data[cur + 1] + tick                      { 0x1ac: the pair's duration,
                                                              signed }
    ELSE
      nextTick := BAND(aser^^.delay, $FF) + tick;           { 0x1ca }
    cursor := cur                                           { 0x1cc }
  END
END;

{ ------------------------------------------------------------------------------------------
  CurrentAnimFrame, 6:0x01dc. The sprite for the cursor's frame number. D7 = frame;
  A3 = p, A4 = WITH anim.
  ------------------------------------------------------------------------------------------ }
FUNCTION CurrentAnimFrame(VAR anim: AnimState): Handle;
VAR
  frame: INTEGER;          { D7 }
  p: ASerPtr;              { A3 }
BEGIN
  WITH anim DO                                              { 0x1e4: A4 }
  BEGIN
    p := aser^;                                             { 0x1ec }
    frame := p^.data[cursor];                               { 0x1fc }
    CurrentAnimFrame := GetSpriteFrame(spin, frame)         { 0x20a }
  END
END;

{ ------------------------------------------------------------------------------------------
  SelectLIMTSegment, 6:0x0218. Points i and i+1 become the current segment.
  ------------------------------------------------------------------------------------------ }
PROCEDURE SelectLIMTSegment(i: INTEGER);
BEGIN
  limtCurPt := limtRes^^[i];                             { 0x228 }
  limtNextPt := limtRes^^[i + 1];                        { 0x23c }
  limtSegIndex := i + 2                                     { 0x248: the next point to load }
END;

{ ------------------------------------------------------------------------------------------
  LoadLIMT, 6:0x0254.
  ------------------------------------------------------------------------------------------ }
PROCEDURE LoadLIMT(id, startIndex: INTEGER);
BEGIN
  limtRes := LimtHandle(GetResource('LIMT', id));        { 0x264 }
  LoadResource(Handle(limtRes));                         { 0x26c }
  HNoPurge(Handle(limtRes));                             { 0x272 }
  SelectLIMTSegment(startIndex)                             { 0x27a }
END;

{ ------------------------------------------------------------------------------------------
  ReleaseLIMT, 6:0x0288.
  ------------------------------------------------------------------------------------------ }
PROCEDURE ReleaseLIMT;
BEGIN
  IF limtRes <> NIL THEN                                 { 0x28c }
    HPurge(Handle(limtRes))                              { 0x296 }
END;

{ ------------------------------------------------------------------------------------------
  GroundHeightAt, 6:0x029e. Move along the polyline to the object's x and write the floor
  height into y.pmax. TRUE if a new segment was entered. No end-of-list check. D6 = px,
  D7 = py; A4 = WITH m (the callers pass player.motion or a WITH's motion).
  ------------------------------------------------------------------------------------------ }
FUNCTION GroundHeightAt(VAR m: Motion): BOOLEAN;
VAR
  px: INTEGER;             { D6 }
  py: LongInt;             { D7 }
BEGIN
  GroundHeightAt := FALSE;                                  { 0x2a6 }
  WITH m DO                                                 { 0x2aa: A4 }
  BEGIN
    px := x.pos.int;                                        { 0x2ae }
    WHILE px > limtNextPt.h DO                              { 0x2b2 }
    BEGIN
      limtCurPt := limtNextPt;                              { 0x2b8 }
      limtNextPt := limtRes^^[limtSegIndex];                { 0x2ca }
      limtSegIndex := limtSegIndex + 1;                     { 0x2d0 }
      GroundHeightAt := TRUE                                { 0x2d4 }
    END;
    py := ORD4(px - limtCurPt.h) * (limtNextPt.v - limtCurPt.v);    { 0x2f6 }
    py := py DIV (limtNextPt.h - limtCurPt.h) + limtCurPt.v;  { 0x312 }
    y.pmax.int := py                                        { 0x314 }
  END
END;
