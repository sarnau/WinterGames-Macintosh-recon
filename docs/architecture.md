# Winter Games (Mac, Epyx 1985): program architecture

Scope: how the program is put together (segments, control flow, files, rendering,
input, globals). Not covered here: sound format (CODE 3 / `SndT`), sprite and
animation resources (`SPat/SPIN/ANIN/ASer/VEIN/LIMT`), and per-event gameplay and
scoring. Those are documented separately.

Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

Notation: `CODE n:0xADDR` is a code-relative offset (resource offset − 4), the same
as in the address comments of the sources in [source/](source/). Globals are written `A5-n`. Routine names are mine unless marked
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

## Toolchain

**Compiler.** Lisa Workshop Pascal **V3.76** of 5 April 1985 (code generator V3.65 of
20 March 1985), the "Post-3.0" compiler of Apple's Workshop 3.9 update, with
`{$D-} {$R-} {$X-}`: no MacsBug name after each routine, no range checks, no Lisa OS
stack-expansion probe. `{$SC+}` (short-circuit `AND`/`OR`) is switched on where the code
stops early. `{$D+}` is on for all of CODE 7 and for SetupInt and StopInt alone, which is
why exactly those routines kept their MacsBug names. The game's code generator differs
from V3.65 in two places: it never puts V3.65's `TST.B (A0)` before copying a value
parameter, and it saves D3 where V3.65 uses it as scratch for a packed-field store
(5 routines).

**Verification.** Every source in [source/](source/) is checked against the game:

* `tools/recompile_all.sh OUTDIR` builds a test unit of each Pascal source
  (`tools/make_kernel_test.py`, `tools/make_unit_test.py`), compiles it in LisaEm and
  compares each routine with the game (`tools/compare_lisa_obj.py`). All 150 Pascal
  routines in 20 units are identical: 138 apart from the words the linker fills in, 7
  once V3.76's `TST.B` is removed, 5 once D3 is saved. The object files and listings are
  in `extracted/lisaem/test/`.
* `tools/reasm.py tools/reasm_specs/codeN.json OUT --verify` re-assembles the six
  assembly sources (MainSegment.a 2386, Kernel.a 4170, SoundDriver.a 1524,
  FigureSkatingHead.a 1438, BobsledHead.a 406, SetupTail.a 22 bytes) to their 9946
  original bytes.
* `tools/link_game.py` does what the Lisa linker and segment converter did. It lays out
  each segment from the object files and the assembly, fills every call by name
  (PC-relative within a segment, through the jump table between segments) and every
  global by name, applies the two code-generator differences above, and builds CODE 0
  and the segment headers. All 23 CODE resources are byte-identical to the game. It then
  builds the resource forks of the game's eight files from their Rez sources (next item),
  and the disk image it writes (`extracted/rebuild/Winter Games (rebuilt).dc42`) is
  identical to `Winter Games (unprotected).dc42`. Two inputs are not in the sources: the jump table's
  order, the linker's choice (`tools/link/jumptable.txt`), and the globals' A5 offsets
  (`docs/globals.json`; `limtRes` is `limtHandle` there, `dkGrayPat` QuickDraw's `dkGray`,
  and `players` is listed at its element 0). Globals are laid out as Lisa Pascal
  allocates them: each VAR declaration below the last, its names in ascending order, a
  byte-sized value at any address. `LEA` of `players`, an `ARRAY [1..8]`, takes the
  address of element 0, 36 bytes below; a set operation takes the address just past the
  set.
* Every other resource is written in Rez, Apple's resource language, in
  [source/resources/](source/resources/), one source per file, with the templates of
  `WinterGamesTypes.r` (Apple's own for DLOG, DITL, BNDL, FREF and ICN#).
  `tools/rez_game.py` compiles them with Apple's Rez and lays out each fork as the disk
  holds it; all eight come out byte for byte. The layout is the one input that is not a
  resource's content: the order of the map, the data and the names, and the bytes the
  Resource Manager left in the reserved fields (`tools/link/rsrc_layout.json`). The
  application's source reads the CODE resources from the linker's output.
* Test sources reach the Lisa through the disk image: `tools/lisa_slots.py` overwrites
  the pages of "slot" files (copies of `QD/graftypes.text` from Workshop disk 9, 13 KB
  each) in place and reads new files back. On a checksummed ProFile page the XOR of the
  20 tag bytes and the 512 data bytes is zero (Apple's `SOURCE-PROFILEASM.TEXT`). The
  compiler reads only the first 8 characters of a name; the test tools rename names that
  collide. LisaEm needs the local patch `extracted/lisaem/lisaem-1.2.7-local.patch`: its
  68000 core used the destination's index register for both operands of
  `MOVE.W 0(A0,D0.W),0(A1,D1.W)`, which the code generator uses to compact its output.

**How the compiler turns source into this code.** These rules explain why the sources
are written as they are; each was needed for an identical compile:

* Locals are placed downward in declaration order, register variables included, but the
  names of one list in reverse (`src, dst: Ptr` puts dst above src). Frame room no code
  uses is declared as a variable named `unused`. A variable reused for two purposes in
  the code (one register or slot) was one variable in the source, since Lisa Pascal gives
  each variable its own location.
* The right operand is evaluated first: `page + i` loads i and adds page,
  `deadline > TickCount` calls TickCount first, and between two registers the compiler
  compares into the right operand's register. Constant expressions are not folded
  (`342 * 64`, `6 * 16 + 32`); a sum of constants compiles to `CLR.L; MOVE.W`, a plain
  constant to `MOVEQ`. `$FFFF` is the INTEGER -1, so a zero-extending mask is
  `BAND(x, 65535)`.
* `IF c THEN GOTO 1` and `IF c THEN BEGIN GOTO 1 END` compile differently (one branch,
  or `b!c over; BRA`); an early return is `EXIT(routine)`, `BEQ over; BRA end`. Nested
  IFs give plain branches, a full `AND`/`OR` an `Scc`/`AND.B` sequence.
* A `0..255` field takes a word in an unpacked record, so byte fields there are
  `-128..127`; a PACKED record stores a byte through a register. AnimState and the ASer
  series are PACKED.
* **WITH and address registers.** Only a routine with register variables puts WITH
  records in A3/A4; elsewhere a pointer WITH uses a frame temp and a global WITH is
  absolute. Registers go to nesting levels, the WITHs at one depth sharing one. A level
  gets a register only if one of its WITHs needs it (a pointer, or a field reached
  through an outer WITH); a WITH that names a global in full then shares it, and is
  absolute otherwise (`WITH player, motion` loads only player.motion). The level with
  more field references gets A4, the other A3, a tie going to the outer level;
  references through a WITH that names a global in full do not count; a third level gets
  frame temps. Pointer register variables take A3/A4 first.
* `@h^^.hOff` is computed in A0 (`MOVEA.L (A3),A0; ADDQ.L #8,A0`); a `LongInt` value
  parameter is kept in a register, so FormatScore takes a `LongWords` record.

**Who wrote CODE 1 and CODE 4.** Every byte is accounted for:

| | CODE 1 (2386 bytes) | CODE 4 (4170 bytes) |
|---|---|---|
| Lisa Pascal, compiled (verified by recompiling) | 616: the main program, WGUtil's 4 routines | 2902: 22 routines |
| Apple's trap glue | 794: `0xca`–`0x3e4` | none |
| Apple's Pascal runtime (PASLIB) | 672: `0x3e4`–`0x684` | none |
| Epyx's assembly | 304: `0x684`–`0x7a2`, `GetCrsrPin` | 1268: `0x1e`–`0x172`, `0x56e`–`0x90e` |

* **The trap glue is Apple's.** 26 of the 28 glue pieces occur byte for byte in Apple's
  glue as shipped in MacTraps, which names them (`MAXMEM`, `NEWHANDLE`, …, `FSOPEN`,
  `OSEVENTAVAIL`, `SETSOUNDVOL`, `GETSOUNDVOL`, `RESTART`; the 26th is the shared MemErr
  tail). `COMPACTMEM` is the same code, running into that tail after a `NOP` instead of
  jumping to it; `NumToString` clears its selector with `CLR.W` where MacTraps has
  `MOVE.W #0`.
* **The runtime is Apple's Lisa PASLIB**, an earlier release than the one in Apple's Lisa
  source release (Computer History Museum, 2023). `%I_MUL4`, `%I_DIV4`, `IDIVMOD`,
  `%_SING` and `%_ADJ` match `LIBS/LIBPL/PASSET.TEXT` and `OS/PASMATH.TEXT` instruction
  for instruction. `%_CAT`, `%_UNION` and `%_DIFF` lack two later edits of the released
  files (a `tst.b` on each string or second set; `dbra` loops where the game's copies
  use `subq`/`bpl`). The game's `%_CAT`, `%I_MUL4` and `IDIVMOD` carry MacsBug entry and
  exit code and names, and its math routines are separate modules (no `%I_MOD4` is
  linked in).
* **Assembly and compiled code differ.** Lisa Pascal saves only D3-D7/A2-A4, allocating
  downward from D7 and A4; it never uses `DBF`, `MULU`, `MOVEM` to load parameters or
  `MOVEM.W (An)+`, and never calls a helper with register arguments. Epyx's assembly
  does all of these (the blitter saves D2-D7/A2-A4, loads its parameters with
  `MOVEM.L 12(A6)`, multiplies with `MULU` and loops with `DBF`; `MoveActor` calls
  `AddClamp` with register arguments). The only such code outside CODE 1 and 4 is also
  assembly, with its own source: the head of CODE 7 (`UNOFFS` and the move graph), the
  head of CODE 8 (the mini-map) and the tail of CODE 2 (`ResetWMgrPort`).
* **No C.** Every routine that takes stack parameters pops them itself (the Pascal
  convention); no call into CODE 1 or CODE 4 is followed by a stack adjustment.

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
