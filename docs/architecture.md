# Winter Games (Mac, Epyx 1985): program architecture

Scope: how the program is put together (segments, control flow, files, rendering,
input, globals). Not covered here: sound format (CODE 3 / `SndT`), sprite and
animation resources (`SPat/SPIN/ANIN/ASer/VEIN/LIMT`), and per-event gameplay and
scoring. Those are documented separately.

Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

Notation: `CODE n:0xADDR` is a code-relative offset (resource offset − 4), the same
as in `extracted/disasm/CODE_n.s`. Globals are written `A5-n`. Anything not verified
directly from code is marked **(guess)**. Routine names are mine unless marked
"MacsBug name". Those are the 8-character procedure names that the compiler left after
a routine's RTS, 19 in all: the 16 skating routines in CODE 7, SETUPINT in CODE 2,
STOPINT in CODE 4 and Apple's `%INITHEAP` in CODE 1. In Ghidra the routines have
descriptive names (`StartPageFlipper`, `SkateReadKeys`) and the 18 MacsBug names of the
compiled routines stay on their addresses as secondary labels (the third element of an
entry in `docs/function_notes.json`, applied by `WGApplyFunctionNames.java`);
`%INITHEAP` is the function's own name. The Pascal sources use the MacsBug names as the
routine names (`SetupInt`, `StopInt`, `GETJOY`) and compile those routines with `{$D+}`,
so the names come out as the game has them. The full list of names is in
`docs/symbols.json`, where those 18 entries are `[name, MacsBug name]`.

Toolchain: the runtime in CODE 1 uses Lisa Pascal names (`%_CAT`, `%I_MUL4`,
`IDIVMOD`, `%INITHEAP`), and the code uses Pascal sets and `jmp (a0)` epilogues. The
program was therefore compiled with the **Lisa Workshop Pascal** compiler, with
assembler helpers for the blitter, the sound engine and the VBL handlers.

This was checked against the Pascal systems of the time (Macintosh Pascal 1.0 and 2.0,
Lightspeed Pascal 1.0 and 2.0, THINK Pascal 4.5; extracted to `extracted/compilers/`):

* **Date.** The application was created on 24 Oct 1985 (MFS catalog). Lightspeed Pascal
  1.0's files are dated Aug 1986, and the later versions are newer still.
* **Macintosh Pascal** is an interpreter. It cannot build a stand-alone application.
* **Runtime names.** The runtime that Lightspeed Pascal links into programs (`MacPasLib`,
  `DA PasLib`; `Runtime.lib` in 2.0, built into THINK Pascal 4.5) uses its own names:
  `_CONCAT`, `_MUL4`, `_DIV4`, `_SUNI`, `_SDIF`. None of them has `%_CAT` or `%I_MUL4`.
* **Identical bytes.** Winter Games' runtime and glue routines occur byte for byte in
  CODE 1 of two programs built with the Lisa Workshop: Apple's ResEdit (Jan 1986) and the
  Lightspeed Pascal 1.0 application itself. Examples: `%_CAT`, `IDIVMOD`, `NumToString`,
  the `%_BEGIN`/`%_END` stubs, `FlushVol`, `FSDelete`; also `%_SING` and `%_UNION` in
  ResEdit, and `%I_MUL4`, `%I_DIV4` and the file glue in the Lightspeed application.
  `%_ADJ` and `%INITHEAP` match neither, which suggests a different library release.
  `tools/compiler_fingerprint.py` prints the table.
* **The library source.** Apple's Lisa source release (Computer History Museum, 2023)
  contains the Pascal runtime library: `LIBS/LIBPL/PASSET.TEXT` (`%_SING`, `%_UNION`,
  `%_DIFF`, `%_ADJ`), `PASTRING.TEXT` (`%_CAT`) and `OS/PASMATH.TEXT` (`%I_MUL4`,
  `%I_DIV4`, `IDIVMOD`). The bodies of `%I_MUL4`, `%I_DIV4`, `IDIVMOD`, `%_SING` and
  `%_ADJ` in CODE 1 match that source instruction for instruction (taking `ADD.W #1` in
  the source as assembled to `ADDQ`). `%_CAT`, `%_UNION` and `%_DIFF` differ by two later
  edits in the released files: a `tst.b` ("make resident in case it is in code seg") on
  each string in `%_CAT` and on the second set in `%_UNION`/`%_DIFF`, and in
  `%_UNION`/`%_DIFF` loops counted with `dbra` where the game's copies use `subq`/`bpl`.
  The packaging differs too: the game's `%_CAT`, `%I_MUL4` and `IDIVMOD` carry MacsBug
  entry and exit code and names, and its math routines are separate modules (no
  `%I_MOD4` is linked in), whereas PASMATH.TEXT has them as labels in one `.PROC`. The
  game was therefore linked with an earlier library. The CODE 1 names follow Apple's (`%I_DIV4` and
  `IDIVMOD` were earlier called `IDIVMOD` and `DivMod32` here).
* **A compile in the real compiler.** Lisa Workshop 3.0 (Pascal Compiler V3.26 of
  10 July 1984, MC68000 Code Generator V3.16 of 12 July 1984) was installed in the LisaEm
  emulator (`extracted/lisaem/`), and DisposeSpriteSet (4:0x264) was compiled from
  Kernel.pas, with the types declared locally and DisposHandleAnyZone `EXTERNAL`
  (`extracted/lisaem/test/wgtest2.text`). Results:
  - The options must be `{$D-}` (no MacsBug name after the RTS, as in the game) and
    `{$X-}` (no Lisa OS stack-expansion probe; with the default `$X+` every procedure
    with locals starts with `TST.W -4100(A7)`, which the game's code never does).
    `{$R-}` is needed for the `items[i]` access, which the game does not range-check.
  - With those options the procedure is 70 bytes, the same as in the game, and the
    object file places its two references to DisposHandleAnyZone at offsets 0x2A and
    0x3A, where the game's two `JSR` displacements are. The first 18 bytes (LINK -6,
    `MOVEM.L D6-D7/A4`, the parameter in A4, the NIL test, `BNE.S`/`BRA.S` for EXIT)
    are identical to the game's. The same register assignment (n in D6, i in D7, the
    FOR limit stored at A6-6) shows up in the rest.
  - All 70 bytes are identical to the game's 4:0x264..0x2A9, apart from the two `JSR`
    displacements, which are `0000` in the object file until the linker fills them in
    (`extracted/lisaem/test/wgtest2.DISPOSES.bin`). That includes every branch the code
    generator shortened (`602A`, `6012`, `6906`, `6FE8`) and the epilogue.
  - The first attempt gave a garbled block. The cause was an emulator bug, now fixed in
    the local LisaEm patch: LisaEm's 68000 core kept one shared field for the
    index-register byte of an instruction's source and destination operands. So
    `MOVE.W 0(A0,D0.W),0(A1,D1.W)` read its source through D1 instead of D0. The code
    generator compacts its buffer after branch shortening with exactly that instruction,
    so every word was copied back onto itself.
    (`extracted/lisaem/test/wgtest2.DISPOSES.garbled.bin` is the old output.)
  - A straight-line test procedure with no branches compiles as the conventions in
    Results.pas predict (`LINK A6,#0`, push, `JSR`, `CLR.L -(A7)` for NIL, `JSR`,
    `UNLK`, `MOVE.L (A7)+,(A7)`, `RTS`).
  So for this routine the reconstruction is a byte-for-byte proof: Lisa Pascal 3.26 with
  `{$D-} {$R-} {$X-}` turns the Kernel.pas source into the game's code.

* **All of Kernel.pas in the real compiler.** `tools/make_kernel_test.py` builds a
  version of Kernel.pas the compiler accepts on its own (`extracted/lisaem/test/kernel.text`
  and the include files `kb1`–`kb3`; `kernel_head.text` stands in for the Mac interface
  units). `tools/compare_lisa_obj.py` compares each procedure with CODE 4, masking only
  what the linker fills in.
  - **Lisa Pascal 3.26 (Workshop 3.0) is not Epyx's compiler.** It has no `BAND` and no
    functions returning a string, so the test needed an external `BAND` and had to leave
    out FormatScore and DrawScore. 9 of 17 procedures came out identical. Where they
    differed, 3.26 also jumped to a jump where the game branches straight to the target
    (BeginTurn), and copied a record destination-first where the game computes the
    source first (GetVEIN).
  - **The Workshop 3.9 update (Lisa Pascal V3.76 of 5 April 1985, code generator V3.65 of
    20 March 1985) is.** The 1986 Lisa Workshop Supplement describes it as "a new
    Post-3.0 Pascal compiler" for Macintosh development. Its disks are from bitsavers
    (`extracted/workshop39/download/`); the update was installed with its own exec script
    (`workshop-profile.dc42`, saved right after as `workshop-profile.installed39.dc42`;
    the 3.0 state is `workshop-profile.before39.dc42`). It has `BAND` (compiled inline as
    `CLR.L; MOVE.W; AND.L #`, as in the game) and string function results, and it gets
    BeginTurn's branch and GetVEIN's copy order right.
  - **All 22 Pascal procedures of Kernel.pas compile byte-for-byte to the game's
    code** (`kernel.obj`, `kernel.lst`), apart from the fields the linker fills in
    (calls and global offsets). The 30 globals they use each meet one game address.
    StopPageFlipper is the kernel's one routine with a MacsBug name, so `{$D+}` was on
    for it alone. Kernel.pas calls it StopInt, the name the compiler wrote, and switches
    `{$D+}` on around it, so the test compiles the name too and the compare includes it
    (Setup.pas does the same for SetupInt, StartPageFlipper in Ghidra).
    With the right compiler, at first 13 matched. The other 9 needed source changes that
    the machine code supports but static analysis had not pinned down:
    - **the short-circuit `AND` is a compiler option:** with `{$SC+}`, V3.76 compiles
      `(t = 0) AND blankZero` and `(attempt <= attemptsPerEvent) AND competing` to the
      game's `Scc D0; Bcc skip; AND ...,D0`. GetSpriteFrame, earlier in the segment,
      evaluates both sides of its `OR`, so the option is switched on between it and
      Append2Digits;
    - **the order of local variables:** the compiler places them downward in
      declaration order, but the names of one list in reverse (`src, dst: Ptr` puts dst
      above src). This fixed CloseEventOverlay, WaitForStart and UnpackSpriteFrame;
    - **frames with room nothing uses:** SetState's `LINK A6,#-8`, 2 bytes in
      UnpackSpriteFrame and 2 in WaitForStart. Declared as variables named `unused`; the
      real names and types are unknown;
    - **pointers to fields:** `@h^^.hOff` and `@frameUnpackBuf^.data` are computed in A0
      (`MOVEA.L (A3),A0; ADDQ.L #8,A0`), as in UnpackSpriteFrame; `@h^^` alone and
      `POINTER(ORD(h^) + 8)` are not. So frameUnpackBuf is a `SpatPtr`, not a `Ptr`;
    - **a nested `WITH`:** in GetSpriteFrame, `WITH h^^` sits inside `WITH list^^`.
      A4 still holds `list^^`, so the compiler keeps the frame's address at A6-8, which
      had looked like a local variable;
    - **FormatScore takes a `LongWords` record, not a `LongInt`:** a `LongInt` parameter
      is kept in a register, while the game reads the bytes from the stack. The callers
      in the other segments now pass `score` instead of `score.all` (the same 4 bytes);
    - **BeginTurn** compares `higherWins = better`, not `better = higherWins`.
  - **Mistakes in the reconstruction that the compiler found, now fixed in
    docs/source:** Pascal ignores case, so the type `GameState` clashed with the variable
    `gameState` (the type is now `StateID`). Parameters named like their type
    (`VAR motion: Motion`, `size: Size`) and the variable `limtHandle: LimtHandle` were
    renamed. Parameters and results declared as `-128..127` are now `SignedByte`, since
    Pascal allows no anonymous type there.
  - Still open: 3.26 looks only at the first 8 characters of a name, so for example
    `BiathlonInit` and `BiathlonMain` collide; the test renames them automatically.
    Whether V3.76 has the same limit was not tested.
  - **CODE 5 (Overlay.pas) also compiles to the game's code, all six routines.**
    `tools/make_unit_test.py` makes a test unit of a file that is only routines: it adds
    the kernel test's types, globals and traps and a per-file head
    (`extracted/lisaem/test/overlay_head.text`: CODE 5's own types, other segments'
    routines as EXTERNAL). The source needed three changes: OpenEventOverlay declares its
    integers before `free, grow`, MaxFrameBufSize has 6 unused bytes in its frame and
    tests `size > max`. One instruction cannot come from the source: V3.76 puts a
    `TST.B (A0)` before it copies a value parameter (a 256-byte string here), and the
    game's compiler never does, in any segment. A test unit shows it for every type of
    value parameter and with every option tried (`$R`, `$X`, `$OV`, `$D`). So the
    game's code generator was not exactly V3.65; `compare_lisa_obj.py` takes the
    instruction out before comparing and says so.
  - **CODE 6 (Animation.pas) compiles to the game's code too, all eight routines.** It
    showed that AnimState and the ASer series are `PACKED` records, that the series'
    flag byte is not called `flags` (inside `WITH anim, aser^^` the name means the
    animation's), that StepAnimation's A3 is a `WITH aser^^`, that the anim and motion
    parameters are `VAR`, and that `{$SC+}` is switched on between GetListEntry and
    StepAnimation. The ping-pong flip is `BXOR(flags, ANIM_FORWARD + ANIM_BACKWARD)`:
    a sum of constants compiles to `CLR.L D1; MOVE.W #3,D1`, a plain 3 to `MOVEQ`.
    The shared test header changed with it, and the Kernel still compiles 22 of 22.
  - **CODE 10 (MouseStick.pas) compiles to the game's code, all three routines.**
    ReadMouseStick needed the declaration order of its locals (with 2 unused bytes at
    the end of the frame), `adx > ady` instead of `ady < adx`, and `BAND(message, $FF)`:
    for a LongInt variable and a constant the compiler loads the constant first, so the
    order in the code is the reverse of the source. The comparisons in CODE 4, 5, 6 and
    10 show one rule: between two registers the compiler compares into the right
    operand's register, so the operand order of the source is visible in the code.
  - **CODE 13 (VolumeDialog.pas) and CODE 22 (WorldRecords.pas) compile to the game's
    code**, all three and both routines. VolumeDialog matched as reconstructed.
    WorldRecords needed its locals in another order, and the never-used address at
    A6-184 turned out to be a `WITH recs[event]` whose body uses no field: the compiler
    keeps that address in the frame, where a pointer variable would have gone to A4.
  - **CODE 9 (Judges.pas) and CODE 2 (Setup.pas) compile to the game's code**, both
    and all three routines. Judges needed its locals in another order and the noise
    term written before `base` (`BAND(BSR(Random, 5), 3) + base - 1`); Setup only
    needed the unused frame room declared.
  - **CODE 20 (RecordsFile.pas) and CODE 12 (EventSelect.pas) compile to the game's
    code**, all four and all three routines. Both needed their locals in another order;
    OpenRecordsFile's buffer is a pointer to the records (`buf^[9].score`), which also
    removes a cast Lisa Pascal would not accept; EventSelect's check-box variation is
    `checkBoxProc + 4`, which compiles the way the game has it where a plain 5 does not.
  - **A second code-generator difference:** V3.65 uses D3 as a scratch register for a
    packed-field store (StartCompetition) without saving it, though D3 belongs to the
    caller under the Pascal convention. The game's code generator saves it. The compare
    tool adds D3 to V3.76's register masks where that is the only difference, and says
    so.
  - **CODE 19 (Registration.pas) and CODE 21 (Results.pas) compile to the game's code**,
    all four and all three routines, nested procedures included. Both needed their
    locals in another order; that settles a note in Results.pas, which had found no
    single declaration order for its three frames. Operand order follows one rule: the
    compiler evaluates the right operand first, so `page + i` loads i and adds page, and
    `deadline > TickCount` calls TickCount first. Results' wait loop is left with
    `IF Button THEN BEGIN GOTO 1; END`: with the empty statement after the GOTO the
    compiler keeps the game's `BEQ over; BRA 1`, which it folds into one BNE for a plain
    `THEN GOTO 1` (a test unit with six ways of writing it showed this).
  - **CODE 1's Pascal (Main.pas) compiles to the game's code**: the four routines of
    the utility unit and the main program. The program was compiled as a PROGRAM that
    USES a unit holding the globals, as in the game, whose main program has no globals
    of its own (`LINK A5,#0`). Three source changes: `{$SC+}` and `BEGIN GOTO 1; END` in
    WaitTicksOrInput, `342 * 64` for the screen size (the right operand is loaded
    first, and a constant product is not folded), and `BXOR($1D872B41, TickCount)`.
  - **CODE 18 (Opening.pas) compiles to the game's code**, all five routines. Besides
    locals in another order, `{$SC+}` and three swapped operands, the parade record's
    `stage` and `pad` turned out to be `-128..127` in an unpacked record: a `0..255`
    field takes a word there, and a PACKED record stores the byte through a register
    instead of the game's `CLR.B`. The two MoveActor masks are sums of constants
    (`$20 + $10`), the form that compiles to the game's `CLR.L; MOVE.W`.
  - **shownPage is a BOOLEAN** in every source now; Kernel.pas and Setup.pas had it as
    a byte (`:= 1`, `:= 0`), the events test it as a BOOLEAN. The code is the same; the
    Kernel and Setup were recompiled and still match.
  - **CODE 14 (HotDog.pas) compiles to the game's code**, all nine routines. The
    early returns are `EXIT(routine)`, which compiles to the game's `BEQ over; BRA end`.
    A WITH on a global record loads an address register only when it is nested in
    another WITH (`WITH player DO WITH motion`); in HotDogStepStunt, `series` is
    `WITH aser^^`, not a pointer variable. The compiler gives registers to nesting levels:
    WITHs that open at the same depth share one, the level whose WITHs name more fields
    gets A4, the other A3, and further levels get frame temps. HotDogDrawFrame first came
    out with A3 and A4 swapped. The skating and Bobsled tests later showed that the
    references made through a WITH that names a global in full (`WITH ev.hotdog`) do not
    count toward the weight. Written that way, the hotdog WITH no longer outweighs
    the inner level, and the routine matches too. The unit is too big for one disk slot:
    `tools/make_unit_test.py` now puts the routines into a second file that the main
    file includes.
  - **CODE 17 (SkiJump.pas) compiles to the game's code**, all 21 routines. The landing
    test that looked like an AND compiling to plain branches is two nested IFs whose THEN
    part ends with `EXIT(SkiJumpFlight)`. The rest are the rules already known: `{$SC+}`
    for the ORs, `WITH player DO WITH motion` where the game loads a register, the
    right operand first (`hudNextTick < TickCount`), byte fields as `-128..127`, and
    locals in frame order. Fix16 is now a variant record with `all` in the shared
    declarations; the Opening, recompiled with it, still matches. The object file
    abbreviates routine names to 8 letters, and SkiJumpInit and SkiJumpInRun share
    theirs, so `tools/compare_lisa_obj.py` now keeps the full names for `--alias`.
  - **CODE 15 (Biathlon.pas) compiles to the game's code**, all 19 routines, with the
    rules already found. BiathlonStepFrame runs inside `WITH ev.biathlon DO`: a WITH on a
    global record addresses its fields absolutely, but the WITHs nested in it (heart,
    player) then get address registers. Its `series` is `WITH aser^^` in a frame temp,
    which frees D4 for the copied parameter `tick`. `BAND(x, 65535)` is needed where the
    game zero-extends: `$FFFF` is the INTEGER -1. A parameter called `label` had to
    become `caption` (a reserved word), and the generator now needs a split over two
    slots for this unit too.
  - **CODE 7 (FigureSkating.pas) compiles to the game's code**, all 16 routines. It is
    the one segment compiled with `{$D+}` throughout, which is why it kept its MacsBug
    names (`tools/make_unit_test.py --names`); Setup and the kernel had it on for one
    routine each (SetupInt, StopInt). It settled when a WITH on a global gets an
    address register: only in a routine with register variables, and only when the
    WITH shares its nesting level with one that needs a register (a pointer, or a field
    reached through an outer WITH). A lone `WITH player` stays absolute however often it
    is used; `WITH player, motion` loads player.motion alone. `IF c THEN GOTO 1`
    compiles to one conditional branch; the game's `b!c over; bra` is
    `IF c THEN BEGIN GOTO 1 END`. UNOFFS needs `VAR p: UNIV Ptr` for its typed pointers.
  - **CODE 8 and 16 (Bobsled.pas) compile to the game's code**, all 12 routines, with
    the rules already found: `{$SC+}`, frames in declaration order (BobsledRun's locals,
    which its six local procedures reach through the static link, one per line), unused
    frame room declared, and the right operand first. The typed resource handles need
    casts (`TrakHandle(GetDetachedResource(...))`), which compile to no code. With this,
    every Pascal routine of the game has been through the compiler, and all of them
    match.
  - **The WITH register rule, complete** (from the skating, Bobsled and Hot Dog tests):
    only a routine with register variables puts WITH records in A3/A4; elsewhere a
    pointer WITH uses a frame temp and a global WITH is absolute. Registers go to
    nesting levels, the WITHs at one depth sharing one. A level gets a register only if
    one of its WITHs needs it (a pointer, or a field reached through an outer WITH); a
    WITH that names a global in full then shares it, and is absolute otherwise
    (`WITH player, motion` loads only player.motion). The level with more field
    references, counted wherever they occur, gets A4, the other A3, a tie going to the
    outer level; references through a WITH that names a global in full do not count; a
    third level gets frame temps. Register variables that are pointers (a Handle local,
    a copied pointer parameter) take A3/A4 first. Kernel.pas, recompiled with all the
    shared declarations as they now are, is still 22 of 22 identical, and its WITHs fit
    the rule: in BeginTurn, `WITH screenPort` uses A4 only because
    `WITH players[curPlayer]` opens at the same depth.
* **Every segment recompiled (12 Dec 2026).** `tools/recompile_all.sh OUTDIR` rebuilds all
  test units from `docs/source`, compiles them in LisaEm and compares each with the game:
  all 150 Pascal routines in 20 units come out identical (Kernel 22, Overlay 6,
  Animation 8, MouseStick 3, VolumeDialog 3, WorldRecords 2, Judges 2, Setup 3,
  RecordsFile 4, EventSelect 3, Registration 4, Results 3, WGUtil 4, the main program 1,
  Opening 5, Hot Dog 9, Ski Jump 21, Biathlon 19, Figure Skating 16, Bobsled 12). The
  object files and listings are in `extracted/lisaem/test/`.
  A second full rebuild the same evening, after the assembly heads of CODE 7 and CODE 8
  were added, confirmed it:
  - every unit compiled without errors;
  - all 150 routines are identical: 138 differ only in the words the linker fills in,
    7 match once the `TST.B` that V3.76 adds is removed, and 5 once D3 is saved;
  - all 21 object files are byte-identical to the first run's;
  - the five assembly sources (MainSegment.a 2386, Kernel.a 4170, SoundDriver.a 1524,
    FigureSkatingHead.a 1438, BobsledHead.a 406 bytes) re-assemble to the 9924 original
    bytes (`tools/reasm.py tools/reasm_specs/codeN.json OUT --verify`). A sixth,
    SetupTail.a (ResetWMgrPort, the 22 bytes at the end of CODE 2), was added after the
    rebuild and verifies too, which makes 9946 bytes.

  LisaEm quit by itself once, between Hot Dog and Ski Jump, and left no crash report.
  After a restart, `recompile_all.sh OUTDIR skijump biathlon skating bobsled` did the
  rest. A stalled run shows as `extracted/lisaem/paste.txt` left unread.
* **The whole game linked from its sources (12 Dec 2026).** `tools/link_game.py` does
  what the Lisa linker and the segment converter did. It produces all 23 CODE resources,
  each byte-identical to the game, and a disk image identical to
  `Winter Games (unprotected).dc42`
  (`extracted/rebuild/Winter Games (rebuilt).dc42`). It:
  - lays each segment out from the compiled objects (`extracted/lisaem/test/*.obj`) and
    the six assembly sources. Elsewhere the routines are laid end to end, and each one
    must start where its source's banner says. In CODE 1, 3 and 4 the assembly source
    spans the segment, and the compiled routines replace their part of it;
  - emulates the game's compiler where V3.76 differs: it drops the parameter-copy
    `TST.B`, and saves D3 in a routine whose instructions write D3. That picks exactly
    the 5 routines;
  - fills every call from its name: PC-relative within a segment, and through the jump
    table between segments (the opcode turns into the `d16(A5)` form). It finds names in
    the banners, the assembly labels, the test's own declarations (for names the test
    shortened to 8 letters), and the `[name, MacsBug name]` pairs of `docs/symbols.json`;
  - turns each unit-relative global offset into an A5 offset by name. It computes each
    test unit's layout from its declarations, as Lisa Pascal allocates them: each VAR
    declaration takes the space below the last, with its names in ascending order, and a
    byte-sized value may sit at an odd address. It then takes the name's A5 offset from
    `docs/globals.json` and the QuickDraw globals. Two kinds of reference point outside
    their variable. `LEA` of `players`, an `ARRAY [1..8]`, takes the address of element
    0, 36 bytes below. A set operation takes the address just past the set;
  - builds CODE 0 and each segment's 4-byte header.

  Two inputs are not in the sources. The jump table's order is the linker's choice, so it
  is taken once from the game into `tools/link/jumptable.txt`. The A5 offsets are those of
  `docs/globals.json`. Two globals have other names there (`limtRes` is `limtHandle`,
  `dkGrayPat` is QuickDraw's `dkGray`), and `players` is listed at its element 0. The
  link found one stale name: Main.pas still called `StopInt` by its old name
  StopFlipper. It now uses `StopInt`, and the recompiled main program is identical again.
* **Who wrote CODE 1 and CODE 4.** `tools/classify_code.py` takes every routine of the two
  segments and lists: whether its Pascal source compiles to it; where its bytes occur
  in programs built by others (ResEdit, the Lightspeed Pascal 1.0 application, and
  Lightspeed's libraries MacTraps, MacPasLib and DA PasLib), with the link-time words
  masked; the names MacTraps gives to the bytes, from its NAME and XDEF resources; and
  the calling convention. The result, which accounts for every byte:

| | CODE 1 (2386 bytes) | CODE 4 (4170 bytes) |
|---|---|---|
| Lisa Pascal, compiled (verified by recompiling) | 616: the main program, WGUtil's 4 routines | 2902: 22 routines |
| Apple's trap glue | 794: `0xca`–`0x3e4` | none |
| Apple's Pascal runtime (PASLIB) | 672: `0x3e4`–`0x684` | none |
| Epyx's assembly | 304: `0x684`–`0x7a2`, `GetCrsrPin` | 1268: `0x1e`–`0x172`, `0x56e`–`0x90e` |
| C | none | none |

  - **The trap glue is Apple's.** 26 of the 28 glue pieces occur byte for byte in
    Lightspeed's MacTraps, which is a copy of Apple's glue, and MacTraps names them:
    `MAXMEM`, `NEWHANDLE`, ..., `FSOPEN`, `OSEVENTAVAIL`, `SETSOUNDVOL`, `GETSOUNDVOL`
    (the 26th is the shared MemErr tail). The other two are Apple's as well:
    `COMPACTMEM` is the same code, but where MacTraps ends it with a `JMP` to the shared
    tail, the game's copy runs into the tail after a `NOP` (the modules are linked in
    another order). `NumToString` occurs whole in ResEdit and the Lightspeed
    application; MacTraps has a variant that clears the selector with `MOVE.W #0`
    where the game has `CLR.W`. The routine at `1:0x154` (ROMBase+10) was thought to be Epyx's own, but
    MacTraps names it `RESTART`; it is now called `Restart`. Glue that ResEdit and the
    Lightspeed application do not call (`MaxMem`, `OSEventAvail`, `GetOSEvent`, the
    sound volume pair, `Restart`) occurs only in MacTraps.
  - **The runtime is Lisa PASLIB** (see "The library source" above). `%_ADJ` and
    `%INITHEAP` occur in none of the other programs; `%_SING` and `%_UNION` occur only in
    ResEdit, and `%I_MUL4` only in Lightspeed.
  - **CODE 4 has no library code.** None of its routines occurs in another program.
  - **Assembly and compiled code differ in ways the compiler never shows.** Across all 150
    compiled routines, Lisa Pascal saves only D3-D7/A2-A4, allocating registers downward
    from D7 and A4. It never uses `DBF`, `MULU`, `MOVEM` to load parameters or
    `MOVEM.W (An)+`, and it never calls a helper that takes its arguments in registers.
    Epyx's assembly does all of these: the blitter saves D2-D7/A2-A4, loads its
    parameters with `MOVEM.L 12(A6)`, multiplies with `MULU` and loops with `DBF`;
    `MoveActor` calls `AddClamp` with its arguments in registers. The few such
    instructions outside CODE 1 and CODE 4 are all in assembly as well: `UNOFFS` in
    CODE 7 and the head of CODE 8. Their sources, [source/FigureSkatingHead.a](source/FigureSkatingHead.a)
    and [source/BobsledHead.a](source/BobsledHead.a), re-assemble to the original bytes
    (1438 and 406 bytes). The last piece, ResetWMgrPort at the end of CODE 2 (2:0xf4,
    22 bytes after SetupInt's MacsBug name), is in [source/SetupTail.a](source/SetupTail.a),
    which re-assembles to those 22 bytes. So every piece of assembly in the game outside
    the copy-protection loader has a source that rebuilds it.
  - **No C.** The Mac C compilers of 1985 left it to the caller to pop the arguments.
    No call anywhere in the game into CODE 1 or CODE 4 is followed by a stack
    adjustment. Every routine that takes stack parameters pops them itself (the Pascal
    convention), and every runtime routine is a Lisa PASLIB routine. The only
    `ADDQ.L #4,SP` near a return is in the copy-protection loader (CODE 21494/17886),
    where it follows an `UNLK` and drops a return address on purpose.
  The test sources go to the Lisa through the disk image, not the keyboard:
  `tools/lisa_slots.py` overwrites the pages of "slot" files (copies of
  `QD/graftypes.text` from Workshop disk 9, 13 KB each) in place, and reads new files
  (listing, object file) back out. The rule it needs, from Apple's ProFile driver
  (`SOURCE-PROFILEASM.TEXT`): on a checksummed page, the XOR of the 20 tag bytes and the
  512 data bytes is zero.

> Disassembly caveat: the listings in `extracted/disasm/` are linear sweeps. They lose
> instruction alignment after odd-length inline strings. Examples: `CODE 7:12dc`,
> `15:e54` and `17:b2c` are listed as garbage. Use
> `python3 -I tools/disasm_at.py extracted/resources/WinterGames/CODE <seg> <hexoff>`
> to re-disassemble from a known entry point.

---

## 1. Segment map

| Seg | Size | Purpose | Main routines |
|---|---|---|---|
| 21494 | 1036 | Copy-protection loader (first jump-table entry before decryption) | `0034` LoaderMain, `02f4` HookExceptionVectors, `0380` PatchLineAVector, `01c2` LoaderFailure, `03b0` XOR/LCG decryptor (decrypts CODE 17886), `03e6` EjectBothDrives |
| 17886 | 2148 | Raw-nibble disk check, called by the loader | (see protection notes) |
| 23210 | 13 | Key 0xDF274B15 and length 0x3A0 (= jump-table size 928) for the jump-table XOR | data only |
| 1 | 2390 | Main program + Pascal runtime + OS/Toolbox glue + screen/picture utilities | `0004` Main, `0692` EnsureAltScreen, `06ea` InstallFlipVBL, `081c` LoadPicFile, `07fe` CopyAltPageToScreen, `08fa` ClearBothPages, `07a2` WaitTicksOrInput, File Manager glue `015e`–`02ea`, `034a` SetSoundVol |
| 2 | 270 | One-time setup: ports, title screen, start sound and page-flip | `0000` InitScreenPorts, `003e` Setup, `00ca` StartPageFlipper (MacsBug name SETUPINT) |
| 3 | 1528 | Sound driver (four-tone synth via `.Sound` + VBL) | `0000` SetSoundTable, `0018` StopSound, `004e` PlaySound(n), `00ca` StartSoundDriver, `012c` StopSoundDriver |
| 4 | 4174 | **Kernel:** game state machine, menu, memory zones, sprite blitter, actor motion, status bar, score formatting | `0a46` SetState, `0c3a` RunState, `0bb4` RunSequencer, `0b16` RunMainMenu, `0956` EndOfTurn, `0e48` BeginTurn, `0fc6` WaitForStart, `0d34` CloseEventOverlay, `0dec` InitActor, `056e`/`06de`/`06aa` sprite draw and restore, `0886` MoveActor, `03ee` FormatScore, `0036` InitGapZone, `0078`/`00a8` allocators, `0000` STOPINT (MacsBug name) |
| 5 | 732 | Overlay loader | `01a6` OpenEventOverlay(baseID, bigLists, name), `009c` LoadSpriteSet (SPIN→SPat), `017c` LoadAnimSet (ANIN→ASer) |
| 6 | 806 | Animation sequencer + LIMT ground profile | `003a` SetAnimation, `0084` StepAnimation, `01dc` CurrentAnimFrame, `0254` LoadLIMT, `029e` GroundHeightAt |
| 7 | 4892 | **Figure Skating + Free Skating** (states 10 and 12) | MacsBug names: `059e` ISKATE, `12dc` TSKATE (run), `07be` FINSKATE, `0c4c` GETJOY, `0d56` CHECKJOY, `1064` SCORING, `11fa` DOTIMER, `1292` ACTIONLO(OP), `0812` SHOWMAN, `0660` SHOWTIME, `0f7e` SEQUENCE, … `0024`–`059d` = move tables |
| 8 | 2812 | **Bobsled** run | `0abe` BobsledMain, `0a2c` BobsledRun, `08da` PlayRun, `0296` DrawFrame, `050c` ReadInput, `0196` Cleanup |
| 9 | 608 | Judges' score panel (Hot Dog, Skating) | `002c` ShowJudgesScores (strings "Total", judge countries `URS YUG FRG ITA SUI GDR USA CAN`) |
| 10 | 346 | Mouse-as-joystick | `0040` ResetMouseStick, `0064` ReadMouseStick, `0000` PinMouseAroundCenter |
| 11 | 4 | Empty segment (header only) | – |
| 12 | 632 | Competition setup / event select (DLOG 301) | `001a` StartCompetition(mode, compete), `0000` EnterEventSelect, `008c` RunEventSelect |
| 13 | 208 | Sound-volume dialog (DLOG 440) | `0000` Enter, `008c` Run |
| 14 | 1930 | **Hot Dog** | `0000` Init, `075c` Main, `05a8` PlayRun, `0054` DrawFrame, `0214` ReadKeys, `0614` Score, `003c` Cleanup |
| 15 | 3772 | **Biathlon** | `0000` Init, `0e54` Main, `0840` LoadSection, `0b0e` SkiSection, `05d2` Shooting, `0c60` Score, `004a` Cleanup |
| 16 | 300 | **Bobsled** init only (unloaded right after use) | `0000` BobsledInit |
| 17 | 2934 | **Ski Jump** | `0000` Init, `0b2c` Main, `0296` ShowHill, `030e` FlightView, `08fa` Play, `0936` Score, `0058` Cleanup |
| 18 | 1840 | **Opening Ceremony** | `0000` OpeningInit, `06f4` OpeningMain, `0246` Parade, `01f2` Cleanup |
| 19 | 1066 | Player registration: name and flag (DLOG 302 in `Flags`) | `0000` EnterRegistration, `0186` RunRegistration |
| 20 | 684 | World Records file I/O + record-line drawing + event names | `0062` OpenRecordsFile, `0000` CloseRecordsFile(write, buf), `0172` DrawRecordLine |
| 21 | 1918 | World-record check, medal standings, results/medal dialog (DLOG 777) | `0000` CheckWorldRecords, `01bc` ComputeMedalStandings, `026c` RunResultsDialog |
| 22 | 338 | "See World Records" screen | `0000` EnterWorldRecords, `0078` RunWorldRecords |

### Who calls whom (summary)

* **CODE 1 Main** calls CODE 2 (setup, then unloaded), CODE 4 (state machine) and CODE 3 (shutdown).
* **CODE 4 SetState / RunState** is the only dispatcher. It calls each state's Enter or Run
  routine through the jump table (two jump tables in code, `4:0a94` and `4:0c60`). After
  each Run it does `UnloadSeg` on segments 17, 7, 15, 14, 8, 12, 18, 21, 19, 22, 13 and 6,
  so only one event's code stays resident. CODE 5 is unloaded at every RunState entry.
  Event Init routines unload CODE 5 themselves after `OpenEventOverlay`. Lisa Pascal
  reconstructions: [source/Overlay.pas](source/Overlay.pas) (CODE 5),
  [source/Animation.pas](source/Animation.pas) (CODE 6), [source/MouseStick.pas](source/MouseStick.pas) (CODE 10).
* Event segments (7, 8, 14, 15, 17, 18) call the shared services: CODE 4 (sprites, actor
  motion, status bar, EndOfTurn), CODE 5 (overlay load), CODE 6 (animation, LIMT),
  CODE 3 (sounds), CODE 10 (mouse stick), CODE 9 (judges) and CODE 1 (pictures).
* CODE 21 and 22 call CODE 20 (records file). CODE 12, 13, 19, 21 and 22 use CODE 4's
  dialog helper `4:090e`.

```mermaid
flowchart TD
  L[CODE 21494 loader] -->|GetResource CODE 17886, call| P[CODE 17886 nibble check]
  L -->|decrypt JT with CODE 23210 key| M[CODE 1 Main]
  M --> S2[CODE 2 Setup: ports, Title.Pic, sound, VBL flip]
  M -->|SetState 1 / loop RunState| K[CODE 4 state machine]
  K -->|state 0| MM[Main menu DLOG 300 - CODE 4]
  K -->|state 1| SQ[Sequencer - CODE 4]
  K -->|state 2| R19[Registration - CODE 19 + Flags file]
  K -->|state 3| E12[Event select - CODE 12]
  K -->|state 4| W22[World records - CODE 22]
  K -->|state 5 / 14| R21[Records + medal results - CODE 21]
  K -->|state 6| V13[Volume - CODE 13]
  K -->|state 7| O18[Opening ceremony - CODE 18]
  K -->|state 8| H14[Hot Dog - CODE 14]
  K -->|state 9| B15[Biathlon - CODE 15]
  K -->|state 10, 12| S7[Figure / Free skating - CODE 7]
  K -->|state 11| J17[Ski Jump - CODE 17]
  K -->|state 13| BS[Bobsled - CODE 16 init, CODE 8 run]
  W22 --> F20[CODE 20 World Records file]
  R21 --> F20
  H14 & B15 & S7 & J17 & BS & O18 --> SV[Shared services: CODE 4 sprites/turns, 5 overlay, 6 anim, 3 sound, 10 mouse, 9 judges, 1 pics]
```

---

## 2. Startup sequence

1. **Finder launches the app.** Before decryption, the first jump-table entry points to
   **CODE 21494** (loader).
2. **CODE 21494:0034 LoaderMain**:
   * `02f4` HookExceptionVectors writes the ROM reset address `0x40000A` into vectors
     0x08, 0x0C, 0x10, 0x14, 0x18, 0x1C, 0x2C, 0x70 and 0xBC (bus error, address error,
     illegal instruction, …, Line-F, level-4 interrupt, TRAP #15). Any debugger break or
     crash therefore reboots the Mac (anti-debugging).
   * `0008` reads ROM byte `0x400009` to tell the ROM versions apart. `0380` may write
     `jmp 0x40000A` over the code that the Line-A vector (`0x28`) points to. On a stock
     Mac that code is the ROM trap dispatcher, so the write does nothing; a debugger that
     has patched the Line-A vector into RAM is overwritten with a reset (see
     [protection.md](protection.md)).
   * It loads `CODE 17886` (ID 0x45DE from its own constant at `0026`), locks it and
     calls it with `d0` = code pointer and `d1` = mode.
   * On failure (`d0 = 0`) it ejects the disk, shows the "unauthorized copy" dialog
     (DITL 9525), waits for a disk-insert event (`what = 7`) and retries (`01c2`).
     Mode 3 ejects and reboots.
   * On success it releases the protection resource and runs a stub copied into a new
     handle. The stub releases the loader's own resource and returns.
   * Execution then continues through the now-decrypted jump table at `CODE 1:0000`.
     `21494:03b0` is a byte-wise XOR decryptor (generator constant `0x5A6B7C8D`,
     arguments d0 = length, d1 = key, d2 = address). The loader sets up its arguments at
     `0x104`–`0x10C` to decrypt **CODE 17886** before calling it; the crack removed the call
     and stores CODE 17886 already decrypted, which is why nothing references `0x3b0`. The
     jump table is decrypted by a second routine inside CODE 17886 (`0x286`, constant
     `0x1A2B3C4D`), see [protection.md](protection.md).
3. **CODE 1:0000** runs the Pascal runtime start, then `1:065a` %INITHEAP and MoreMasters.
   It calls `InitGraf(@thePort)` with QuickDraw globals at A5-1072…A5-946, seeds
   `randSeed := TickCount xor 0x1D872B41`, then calls InitFonts, FlushEvents,
   InitWindows, InitMenus, InitDialogs and TEInit.
4. **`1:0692` EnsureAltScreen(-55):** if `CurPageOption` (0x936) is not −55, the app
   flushes volumes and **re-`_Launch`es itself** with page option −55. A negative value
   means "alternate screen + alternate sound buffer". The game needs the second video
   page.
5. **CODE 2:003e Setup**:
   * Clears the quit flag and player counters, saves `CrsrPin`, loads `CURS 4` (watch)
     into A5-88 and sets it.
   * **InitScreenPorts** (`2:0000`): resets WMgrPort and GrayRgn to the full screen, opens two
     GrafPorts (`screenPort` A5-314, `altPort` A5-206), and points
     `altPort.portBits.baseAddr` at `ScrnBase xor 0x8000` (the alternate video page,
     `1:0684`). It then clears both pages to dkGray.
   * Makes `CDEF 0` non-purgeable. This is needed later, when the event-select buttons
     are turned into checkboxes.
   * `LoadPicFile("Title.Pic")`, then waits 1200 ticks (20 s) or a click/key.
   * `3:00ca` StartSoundDriver, then `2:00ca` StartPageFlipper (MacsBug name **SETUPINT**;
     a MacsBug name follows the routine it names) installs the page-flip VBL task (`1:06ea`).
   * Reconstructions: [source/Setup.pas](source/Setup.pas) (CODE 2) and the assembly source
     [source/SoundDriver.a](source/SoundDriver.a) (CODE 3).
6. Back in Main (`1:005e`): `maxMemResult := MaxMem(…)` (stored, never checked), then the pending-state set
   `A5-514 := [7]` (Opening Ceremony), `A5-511 := false`, `SetState(1)`.
7. **Main loop** (`1:0086`): `repeat RunState until quitFlag (A5-89)`. The Opening
   Ceremony therefore plays automatically at boot, followed by the main menu.
8. **Quit** (`1:0090`): STOPINT (remove the VBL), StopSound, StopSoundDriver, show the
   main page, then `_Eject` the default volume and **jump to ROMBase+10 (reboot)**
   (`1:0154`). "Leave Winter Games" does not return to the Finder.
9. Reconstructions of CODE 1: [source/Main.pas](source/Main.pas) (the main program and
   the Pascal utility unit) and [source/MainSegment.a](source/MainSegment.a) (the whole
   segment as an assembler source that re-assembles to the original bytes: trap glue,
   Pascal runtime, the assembly routines).

---

## 3. Game state machine and menu flow (CODE 4)

`A5-508` holds the current state. `SetState(s)` (`4:0a46`) shows the watch cursor and
the main page, clears both pages to gray and calls the state's **Enter** routine.
`RunState` (`4:0c3a`) calls the state's **Run** routine and then unloads segments.

| State | Meaning | Enter (`4:0a94` table) | Run (`4:0c60` table) |
|---|---|---|---|
| 0 | Main menu | `4:0a2e` opens DLOG 300 | `4:0b16` RunMainMenu |
| 1 | Sequencer | – | `4:0bb4` RunSequencer |
| 2 | Player registration | `19:0000` | `19:0186` |
| 3 | Event select | `12:0000` (DLOG 301) | `12:008c` |
| 4 | See World Records | `22:0000` | `22:0078` |
| 5 | Results after an event | `21:0000` CheckWorldRecords | `21:026c` RunResultsDialog |
| 6 | Volume | `13:0000` (DLOG 440) | `13:008c` |
| 7 | Opening Ceremony | `18:0000` | `18:06f4` |
| 8 | Hot Dog | `14:0000` | `14:075c` |
| 9 | Biathlon | `15:0000` | `15:0e54` |
| 10 | Figure Skating | `7:059e` | `7:12dc` |
| 11 | Ski Jump | `17:0000` | `17:0b2c` |
| 12 | Free Skating | `7:059e` (uses SndT 601) | `7:12dc` |
| 13 | Bobsled | `16:0000`, then UnloadSeg 16 | `8:0abe` |
| 14 | Final standings | `21:01bc` ComputeMedalStandings | `21:026c` |

Event-state order 8–13 is the same as the button order in DITL 301, the order of the
World Records file and the order used by `FormatScore`.

**Main menu** (`4:0b16`): `ModalDialog` on DLOG 300. Item 1 is the title statText and
is ignored.

| Item | Button | Action |
|---|---|---|
| 2 | Compete in ALL Events | `StartCompetition(0, true)` |
| 3 | Compete in SOME Events | `StartCompetition(1, true)` |
| 4 | Compete in ONE Event | `StartCompetition(2, true)` |
| 5 | Practice ONE Event | `StartCompetition(2, false)` |
| 6 | See World Records | `SetState(4)` |
| 7 | Opening Ceremony | `SetState(7)` |
| 8 | Adjust Sound Volume | `SetState(6)` |
| 9 | Leave Winter Games | `quitFlag := true` |

**StartCompetition(mode, compete)** (`12:001a`):

* Stores the mode in A5-512 and the compete flag in A5-510.
* Clears every player's medal counters.
* Sets the pending set `A5-514 := [2, 3]` (registration, then event select) and calls
  `SetState(1)`.

**RunEventSelect** (`12:008c`):

* ALL: `pending := [7..14]` (opening, all six events, final standings).
* ONE: hides OK (moves it to 1000,1000), and the first event clicked is the one played.
* SOME: changes the event buttons to checkboxes (sets the high byte of `contrlDefProc`, the
  variation code, to 5: check box 1 plus bit 2, which has no documented use) and starts with `pending := [14]`. Each tick adds or removes the event.
* When competing with a non-empty set, Opening (7) is added. Cancel empties the set.
* In ALL mode the dialog that state 3's Enter opened is never disposed (original_bugs.md 2.10).

Lisa Pascal reconstructions: [source/EventSelect.pas](source/EventSelect.pas) (CODE 12),
[source/Registration.pas](source/Registration.pas) (CODE 19) and
[source/VolumeDialog.pas](source/VolumeDialog.pas) (CODE 13). In the volume dialog, clicking
the selected volume turns its button off (original_bugs.md 1.9).

**Registration** (`19:0186`): each player types a name (cut to 19 characters) and clicks
one of 18 flags, 9 per page ("More Flags" switches between PICT 301 and 310). A player who
clicks no flag gets the last one on the page: Epyx (9) or Brazil (18). Done with an empty
name ends the registration; with no players the pending set is emptied.

**RunSequencer** (`4:0bb4`): if A5-511 ("show results") is set, it calls `SetState(5)`.
Otherwise it takes the lowest state left in the pending set, removes it from the set
(Pascal set runtime `1:0550/05e2/0626`) and calls `SetState` with it. When the set is
empty it calls `SetState(0)` (main menu).

**Practice mode** (19:0000): a single player "Contestant" from country "EPX"
(flag index 9) is set up without the registration dialog.

### Event turn structure (same in every event)

Each event's Run routine has this shape (for example Hot Dog `14:075c`):

```
eventDone := false            ; A5-509
repeat
  BeginTurn        (4:0e48)   ; keep the best attempt, clear the score, draw status bar: name / country / best
  <event setup + play loop>   ; e.g. 4:0fc6 WaitForStart blinks the bar until click/key
  <event scoring>
  EndOfTurn        (4:0956)
until eventDone
<event cleanup → CloseEventOverlay>
```

`EndOfTurn` (`4:0956`):

* Waits for any pending page flip, then sets `lastEvent (A5-507) := state`.
* Restores `SysEvtMask` to −17. Skating changes it to 30 to receive key-up events.
* If A5-509 was set (Cmd-. or finished), it calls `SetState(1)`.
* **Competing:** waits 600 ticks, then `curPlayer++` (A5-516). When all players
  (A5-515) have had their turn, `curPlayer := 1` and `attempt++` (A5-518) up to the
  attempt count (A5-517). Attempts are **3** for Hot Dog, Ski Jump and Bobsled and
  **1** otherwise (set constant at `5:02d2`). After the last attempt it sets
  `eventDone` and `showResults`, then calls `SetState(1)`. The sequencer then runs
  state 5 (results / world records) before the next event.
* **Practice:** shows DLOG 900 "Do you want to practice again?". "No" ends the event.

Reconstructions of CODE 4: [source/Kernel.pas](source/Kernel.pas) (the compiled Pascal:
state machine, menu, sequencer, turns, score formatting, sprite-set and VEIN helpers) and
[source/Kernel.a](source/Kernel.a) (the whole segment as an assembler source that
re-assembles to the original bytes, with the hand-written page switching, gap-zone
allocators, sprite blitter and `MoveActor`).

---

## 4. Files, overlays and backgrounds

All files are opened by name on the default volume, which is the game disk.

| File | Opened by | How |
|---|---|---|
| `Title.Pic` | `2:009a` | LoadPicFile |
| `Opening`, `Opening.pic` | `18:0000` | OpenEventOverlay(100, true, …), LoadPicFile |
| `HotDog`, `HotDog.pic` | `14:0000` | OpenEventOverlay(300, true, …), LoadPicFile |
| `Biathlon` | `15:0000` | OpenEventOverlay(400, true, …) + `Sect 400` (course sections) |
| `Bshoot.pic`, `Bdown.pic`, `Bup.pic`, `Bflat.pic` | `15:0840` | chosen per course section by its `Sect` 400 type: 0 flat, 1 uphill, 2 downhill, 3 range (`15:0864`) |
| `Skate`, `Skate.pic` | `7:059e` | OpenEventOverlay(600, false, …); Free Skating swaps in `SndT 601` |
| `SkiJump`, `SkiJump.pic`, `SkiJump2.pic` | `17:0000`, `17:0296`, `17:030e` | OpenEventOverlay(700, true, …); hill view / flight view |
| `BobSled`, `BobSled.pic` | `16:0000`, `8:0ac6` | OpenEventOverlay(502, true, …) + SPIN 500/501, `Part 500..504`, `Trak 500`, `Sled` |
| `Flags` | `19:006c`, `21:026c` | `OpenResFile`; DLOG/DITL 302 and PICT 301–318 (18 flags, 9 per page; "More Flags" switches between 301 and 310) |
| `World Records` | CODE 20 | data fork, 168 bytes (see §7) |

Country codes in flag order (`19:03ea`): USA FRA GBR URS CAN MEX JPN HOL EPX FRG AUT
ITA ESP DEN AUS NOR IRL BRA.

**OpenEventOverlay(baseID, bigLists, name)** (`5:01a6`):

1. `InitGapZone` (`4:0036`) creates a heap zone in the **10880-byte gap between the end of
   the alternate video page and the start of the main screen**:
   `(ScrnBase + 21888) xor 0x8000`, which is 0x77C80…0x7A700 on a 512K Mac. Its zone
   pointer is kept in `ApplScratch+4` (0xA7C).
2. `OpenResFile(name)`, which goes to A5-500. The overlay file is now first in the
   resource search chain.
3. `SPIN baseID` with its SPat frames, which goes to A5-326 (sprite set, `5:009c`). It
   then allocates the frame-unpack buffer (A5-498) and two sprite restore lists
   (A5-360 and A5-356, one per video page). Each list is a buffer of the largest
   save-under size in bytes (the MaxFrameBufSize result) when `bigLists` is true, otherwise 10 bytes.
4. `ANIN baseID` with its ASer, which goes to A5-330 (animation set, `5:017c`).
5. `SndT baseID`, detached and locked, goes to A5-334 and is handed to the sound driver
   (`3:0000`). The SndT resources (100, 300, 400, 502, 600, 601, 700) live in the
   **application** file, not in the overlay.
6. Initialises the event clock (A5-338 := TickCount), `curPlayer := 1`, `attempt := 1` and
   the attempt count.

Allocations try the gap zone first, then the application heap (`4:0078` NewHandle,
`4:00a8` NewPtr; NewPtr also tries the system heap). On failure the game calls
`SysError(-108)`.

`CloseEventOverlay(baseID)` (`4:0d34`): stops sound and frees the restore lists, the
sprite and animation sets, the SndT and the unpack buffer. It releases all `VEIN`
resources (`4:02dc`), calls `CloseResFile(A5-500)` and resets both ports' clip rects.

**LoadPicFile(name)** (`1:081c`): backgrounds are bare PICT v1 data forks (picSize,
frame 0,0,342,512, `11 01` …).

1. Shows the **alternate** page.
2. Reads the 10-byte header into a handle and forces `picFrame := altPort.portRect`.
3. Reads up to 21888 bytes of picture data into the **hidden main screen buffer**, used
   as scratch memory.
4. Calls `DrawPicture` into `altPort`, with a custom `getPicProc` (`1:0782`) that reads
   sequentially from a pointer kept in `ApplScratch` (0xA78).
5. Copies the alternate page to the main screen with `BlockMove`, 21888 bytes
   (`1:07fe`). Both pages then hold the background.

---

## 5. Rendering: hardware page flipping

* The game uses the Mac's **two hardware video pages**. `screenPort` (A5-314) draws to
  the main screen and `altPort` (A5-206) to the alternate page at `ScrnBase xor 0x8000`.
  No offscreen bitmap is used; all composition happens directly in screen RAM.
* **VBL page flipper** (`1:06ea`, installed by `2:00ca`): a VBL task added directly to
  the VBL queue (0x162) with interrupts masked. On every tick, if `flipRequest`
  (A5-1149) is set, it clears it, toggles `shownPage` (A5-1150, bit 0) and sets or
  clears **VIA `vBufA` bit 6 (vPage2)** at `VIA+0x1E00`. `4:001e` and `4:002a` force the
  alternate or main page. `STOPINT` (`4:0000`) removes the task.
* **Frame loop** (pattern from `14:0054`; the other events are the same):
  * Skip the frame if a flip is still pending or `TickCount < nextFrame` (A5-338).
    This gives at most one frame per tick.
  * Pick the hidden page: `backPort` (A5-98) is the page not shown and `frontPort`
    (A5-94) is the other one.
  * Restore the backgrounds saved under that page's sprites (`4:06aa`, using restore
    list A5-360[page]).
  * Draw the sprites with save-under (`4:056e`): a hand-written word-shifting mask/OR
    blitter that writes straight into the page's bitmap and records the overwritten
    words.
  * Set `flipRequest := 1`.
* The status bar is drawn at (0,327)–(300,342) on the main page and copied to the
  alternate page with `CopyBits` (`4:0e48`). The clip regions of both ports then
  exclude it. `WaitForStart` (`4:0fc6`) blinks the bar with `InverRect` every 40 ticks.
* QuickDraw is used only for text, score boxes and dialogs. Patterns are the QuickDraw
  globals (white A5-954, black A5-962, gray A5-970, ltGray A5-978, dkGray A5-986).
  `4:0810` fills rectangles from the pattern in low-mem 0xA3C, which is set by `1:0772`.

---

## 6. Input model

* **Event polling** uses `GetOSEvent` and `OSEventAvail` (`1:032e`, `1:0312`) into the
  EventRecord at A5-20. Skating calls `GetNextEvent`. No menu bar and no windows are
  used. Every menu is a modal dialog.
* **Cmd-period** (keyDown with cmdKey and `'.'`) sets `eventDone` (A5-509) and aborts the
  event. It is checked in `10:0064`, `14:0214` and `7:0c4c`.
* **Mouse as joystick** (`10:0064`, used by Biathlon, Ski Jump and the bobsled frame
  loop):
  * The cursor is pinned to ±40 px around (256,170) (`10:0000`) and recentred after
    each read (`4:086c` writes MTemp, RawMouse, Mouse and CrsrNew).
  * A displacement over 32 px returns 1 = up, 2 = down, 3 = right or 4 = left, and only
    when the direction changes (last value in A5-1169).
  * The mouse button returns 0 and counts as "fire".
* **Direct mouse:** Biathlon aiming (`15:05d2`) and Bobsled steering (`8:08da`) use
  `GetMouse`. Ski Jump and Bobsled use `Button`.
* **Keyboard:**
  * Skating `GETJOY` (`7:0c4c`) is an 8-way joystick on **Q W E / A D / Z X C** (plus
    S). It works in upper and lower case and uses key-up events (SysEvtMask = 30).
  * Hot Dog (`14:0214`) uses the trick keys **A, C, D, E, Q, Z** (codes 8, 5, 7, 6, 3, 4
    in A5-937). Only a key-up of one of these six keys counts as a stunt release; other key-ups are ignored (`14:028a`, the set at `14:032e`). The take-off itself is automatic.
  * `WaitForStart` and `WaitTicksOrInput` accept any mouseDown or keyDown.

---

## 7. World Records file (168 bytes)

Code: `20:0062` OpenRecordsFile, `20:0000` CloseRecordsFile, `20:0172` DrawRecordLine,
`21:0000` CheckWorldRecords.

* The file is called `World Records`, with type and creator `????`/`????`. The refNum is
  kept in A5-502.
* **Opening:** if `GetFInfo` fails, the file is deleted and recreated, then filled with
  zeros. Records 1 (Biathlon) and 5 (Bobsled) get the score `0x00633B09` = **99:59.9**.
  The file is written, then reopened and read (168 bytes).
* **Closing:** `SetFPos(start)`, `FSWrite(168)`, `FSClose`, then `FlushVol` if the file
  changed.

The layout is **6 records × 28 bytes**, indexed by `state − 8`:

| # | Event | Better |
|---|---|---|
| 0 | Hot Dog | higher |
| 1 | Biathlon | lower (time) |
| 2 | Figure Skating | higher |
| 3 | Ski Jump | higher |
| 4 | Free Skating | higher |
| 5 | Bobsled | lower (time) |

Which events are "higher is better" comes from the set byte 0x1D at `21:01b6` and
`4:0fc4` (states 8, 10, 11 and 12).

Each record:

| Off | Size | Field |
|---|---|---|
| +0 | 4 | score (longint, encoding below) |
| +4 | 20 | holder name, Str19 (copied from player +8) |
| +24 | 4 | country, Str3 (e.g. `\3USA`, copied from player +28) |

Score encoding, from `FormatScore` (`4:03ee`):

* **Hot Dog, Figure Skating, Free Skating:** the low byte is tenths, shown as `x.y`.
* **Ski Jump:** the low word is tenths, shown as `ddd.d`.
* **Biathlon, Bobsled:** packed time `00 MM SS t`, shown as `MM:SS.t`.
* **State 14 (medal standings, not stored):** the low byte is medal points.

The shipped `World Records` file is all zeros. With that file, the time events show
00:00.0 and can never be beaten. The file only gets the 99:59.9 defaults when it is
recreated. The unprotected image writes 99:59.9 for Biathlon and 99:58.9 for Bobsled
(below the 99:59.0 a crashed run is stored as).

---

## 8. Key A5 globals

The complete, typed list with the Ghidra names (including every per-event variable) is in [globals.md](globals.md). Corrections from that pass: A5-360/-356 and A5-352 are fields of the main object at A5-416 (save-under pointers and animation state), A5-494 is a second 78-byte object (Ski Jump posture icon), and Figure Skating and Ski Jump reuse player slot 0 (+30 tick, +35 byte).

QuickDraw globals: A5-1072 randSeed, A5-1068 screenBits, A5-1054 arrow, A5-986 dkGray,
A5-978 ltGray, A5-970 gray, A5-962 black, A5-954 white, A5-946 thePort.

| A5- | Size | Meaning |
|---|---|---|
| 1202…1174 | | Pascal runtime variables (cleared by %INITHEAP `1:065a`) |
| 1169 | 1 | last mouse-stick direction (CODE 10) |
| 1168…1158 | | LIMT state: handle (‑1158), segment index (‑1160), current/next points (‑1168/‑1164) |
| 1154 | 4 | Opening-ceremony parade buffer handle (498 bytes) |
| 1150 | 1 | shownPage (bit 0) – toggled by the flip VBL |
| 1149 | 1 | flipRequest – set by the frame loop, cleared by the VBL |
| 942…862 | | event-private variables (union reused by each event). E.g. ‑942 is the event resource handle (`Sect`/`Trak`) or Hot Dog state, ‑938…‑918 are bobsled `Part` handles and the 2nd sprite set |
| 860 | 8 | Skating pattern (StuffHex) |
| 842 | 9×36 | **player table**, players 1…8 at A5-842+36·i (slot 0 unused). See below |
| 518 | 1 | current attempt |
| 517 | 1 | attempts per event (1 or 3) |
| 516 | 1 | current player |
| 515 | 1 | number of players |
| 514 | 2 | **pending-state set** (Pascal `set of 0..15`; high byte = states 8–15) |
| 512 | 1 | competition mode: 0 ALL, 1 SOME, 2 ONE |
| 511 | 1 | showResults – the sequencer runs state 5 next |
| 510 | 1 | compete (true) or practice (false) |
| 509 | 1 | eventDone / abort (Cmd-.) |
| 508 | 1 | **current game state** (0–14) |
| 507 | 1 | last event state (used by results and records) |
| 506 | 4 | current DialogPtr |
| 502 | 2 | World Records refNum |
| 500 | 2 | overlay resource-file refNum |
| 498 | 4 | sprite-frame unpack buffer |
| 416 | 56 | main actor's motion, a `VEIN` record loaded by `4:02aa`: x axis then y axis, each `accel, vel, vmin, vmax, pos, pmin, pmax` (16.16). So x.vel ‑412, x.pos ‑400, y.vel ‑384, y.pos ‑372 (`Motion` in [source/Kernel.pas](source/Kernel.pas); `MoveActor` `4:0886`) |
| 360, 356 | 4+4 | sprite restore lists for page 0 and page 1 |
| 352 | ~14 | animation-state record (CODE 6) |
| 338 | 4 | event clock / next-frame tick |
| 334 | 4 | current SndT handle |
| 330 | 4 | animation set (ANIN/ASer list) |
| 326 | 4 | sprite set (SPIN/SPat list) |
| 322 | 8 | saved CrsrPin rect |
| 314 | 108 | `screenPort` GrafPort. ‑312 = portBits.baseAddr, ‑298 = portRect, ‑286 = clipRgn |
| 206 | 108 | `altPort` GrafPort (alternate video page). ‑204 = baseAddr, ‑190 = portRect, ‑102 = grafProcs |
| 98 | 4 | backPort (page being drawn) |
| 94 | 4 | frontPort (page shown) |
| 89 | 1 | quit flag |
| 88 | 68 | watch Cursor (`CURS 4`) |
| 20 | 16 | EventRecord (‑20 what, ‑18 message, ‑6 modifiers) |
| 4 | 4 | MaxMem result at startup |

**Player record (36 bytes):**

| Off | Size | Field |
|---|---|---|
| +0 | 4 | score, best so far across attempts |
| +4 | 4 | score, current attempt / event result. CheckWorldRecords merges +0 into +4. In state 14 it holds medal points |
| +8 | 20 | name, Str19 |
| +28 | 4 | country, Str3 |
| +32 | 1 | flag index (0–17) |
| +34 | 2 | packed medal counters: gold, silver, bronze (4 bits each) |

Medal points are computed as gold × 5 + silver × 3 + bronze (`21:01bc`).

---

## 9. Low-memory and hardware use (summary)

* 0x0824 ScrnBase (alternate page = ScrnBase xor 0x8000), 0x0936 CurPageOption.
* 0x0162 VBL queue header, written directly. 0x01D4 VIA base, with `vBufA` bit 6 used
  for page select.
* 0x0260 SdVolume and VIA sound bits (`1:0356`).
* 0x0A78 and 0x0A7C ApplScratch: picture read pointer and gap-zone pointer. 0x0A3C is
  used as the current fill pattern.
* 0x0828, 0x082C, 0x0830 and 0x08CE (mouse position + CrsrNew), and 0x0834 CrsrPin.
* 0x0144 SysEvtMask. 0x02AE ROMBase (reboot on quit).
