# Winter Games for the Macintosh (Epyx, 1985): analysis

This is a reverse-engineering analysis of `Winter Games (4am crack).dc42`. Everything here was extracted or generated from that single disk image.

Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon

## The game at a glance

- **Product:** Epyx *Winter Games* for the 128K/512K Macintosh. The title screen credits "by Action Graphics, © 1985 Epyx, Inc.". The code was built on 24 Oct 1985; its credit string names Alan McNeil as programmer.
- **Compiler:** Lisa Workshop Pascal V3.76, the "Post-3.0" compiler of Apple's Workshop 3.9 update (1985). 19 MacsBug procedure names are still embedded in the code (the 16 skating routines, Apple's `%INITHEAP`, `SETUPINT` and `STOPINT`); the Pascal sources use them as the routine names and switch `{$D+}` on for those routines, so the compiler writes the names back as the game has them.
- **Disk:** 400K MFS disk with System 2.0 and MiniFinder. Quitting reboots the machine instead of returning to the Finder.
- **Events:**
  - Hot Dog aerials: keyboard stunts, 8 judges.
  - Biathlon: mouse-wiggle skiing, pulse-driven aiming, +5 s per missed shot.
  - Figure Skating and Free Skating: QWE/ASD/ZXC keyboard "joystick", spins and jumps.
  - Ski Jump: score is 3 × metres plus style.
  - Bobsled: mouse steering on a decoded 26-segment track.
  - There is also an Opening Ceremony, and the game plays 18 national anthems, one per flag.
- **Players and scoring:** up to 8 players, each with one of 18 flags; one of the flags is an "Epyx" joke flag. Medals score 5/3/1 points.
- **Engine:**
  - It draws straight into the Mac's two hardware video pages and flips them in a vertical-blank (VBL) task.
  - Sprites use a custom masked blitter with a save-under buffer.
  - Sprite animation is driven by resource tables (`ASer`, `VEIN`, `LIMT`).
  - Music uses the Sound Driver's four-tone synth; sound effects are written directly into the hardware sound buffer.
- **Copy protection:**
  - The jump table is encrypted.
  - A disk check reads raw nibbles and looks for a custom track with 60 or more sector IDs.
  - It has anti-debugger tricks and a separate code path for the Mac XL/Lisa.
  - The 4am crack consists of one changed branch plus storing the check code already decrypted.
- **Notable bug:** the World Records file on this disk is all zeros. A time counts as a record only if it is ≤ the stored one, which is 0:00.0, so **Biathlon and Bobsled records can never be set**. Two independent analyses found this. The unprotected image fixes it by writing default records into those two slots: the game's own 99:59.9 for Biathlon and 99:58.9 for Bobsled. Bobsled gets the lower value because a crashed run is stored as 99:59.0, which would beat the game's default, so the first Bobsled event would set a record even if every run crashed. That and twenty more bugs and quirks are in [docs/original_bugs.md](docs/original_bugs.md).

## Unprotected disk image

`Winter Games (unprotected).dc42` is a clean build. The jump table is stored decrypted, the three protection CODE segments, the "unauthorized copy" dialog and the four hidden mastering files are removed. The World Records file gets default times of 99:59.9 for Biathlon and 99:58.9 for Bobsled (pass `--keep-records` to skip this). Everything else is byte-identical. Regenerate it with:

```bash
python3 tools/build_unprotected.py "Winter Games (4am crack).dc42" "Winter Games (unprotected).dc42"
```

The full list of changes is in [protection.md](docs/protection.md#unprotected-build).

## Ghidra

The Ghidra project `Winter Games/` (next to this README) contains `WinterGames.elf`, built from the unprotected image and already analysed. Its address layout:

- **CODE n:** code offset `X` is at address `(n << 16) + X`. For example, `CODE 7:0x12dc` is at `0x000712dc`.
- **A5 world:** A5 = `0x200000`. Globals sit below it, and the jump table at `A5+0x20` is stored in its loaded form (`JMP` to the target).
- **Low-memory globals** are labelled at `0x0000`–`0x0FFF`.
- **Language:** `68000:BE:32:Macintosh`, so A-line traps show up by name (`_InitGraf` and so on).
- **Names:** all 235 functions have names (no `FUN_` left; `docs/symbols.json` holds the base names). Functions named after the MacsBug pass have a one-line description in their plate comment, from `docs/function_notes.json`. The 18 routines whose MacsBug names survive in the original build (the 16 skating routines such as `CHECKJ0`, `GETJOY` and `SETPTRS`, plus `SETUPINT` and `STOPINT`) got descriptive names such as `SkateApplyTransition`, `SkateReadKeys` and `StartPageFlipper`; the MacsBug name stays on the address as a secondary label (from the third element in `function_notes.json`; `symbols.json` records it beside the name as `["StartPageFlipper", "SETUPINT"]`, and `build_ghidra_elf.py` passes only the name to the ELF so it stays primary), as does `UNOFFS`, the name written after that routine. The 19th MacsBug name, Apple's `%INITHEAP`, is the function's own name. Each jump-table call shows up as a call to a `jt_<name>` thunk.
- **Prototypes:** every function has one, stored as custom storage with the purge size set.
  - Lisa Pascal routines: arguments pushed left to right, the callee pops them, a function's result sits in a stack slot above its arguments. 70 of them have real parameter names and types (`Str255*`, `GameObject*`, `SpinList**`, `parentFrame` for a nested procedure's static link, …) from [docs/param_types.json](docs/param_types.json).
  - Assembly routines (Toolbox glue, Pascal runtime, sprite blitter, memory zones, sound engine, mini-map): 67 hand-derived prototypes with stack or register storage in [docs/asm_protos.json](docs/asm_protos.json). Register side effects that Ghidra cannot express are in each comment. Where a routine overwrites one of its arguments with the result (`_I_MUL4`, `IDIVMOD`) the result shares the argument's stack slot, so callers read `IDIVMOD(MUL4(a, b), c)`; `FormatScore` returns the address of its `Str255` result slot (`*FormatScore(score, state)`). The same file holds two flow overrides, one call-site signature (the only two-string `%_CAT`), the 82 jump-table call references (`_callRefs`) and a few instruction comments. `AddClamp`, a `BSR` helper with three register outputs, is modelled by a call fixup (`WGCallFixups.java`): injected p-code with its exact semantics, so `MoveActor` decompiles in full.
  - Callee-pops epilogues (`MOVEA.L (SP)+,An … JMP (An)` and the glue variants) carry a RETURN flow override. Without these, callers lost track of the stack (`puVar[-8]` arithmetic). Pascal CASE tables are disassembled and typed; Ghidra then recovers the switches itself, on the real variable and with every label.
- **Globals:** the A5 world is fully typed and named, with 42 globals, 45 structs and unions and 36 enums under `/WinterGames`, including the resource and file formats (`SpatFrame`, `SpinList`, `ASerSeries`, `AninList`, `VeinRec`, `LimtProfile`, `SectCourse`, `SndTBank`, `TrakSegment`, `PartFrame`, `SledTable`, `RecordsFile`) the skating move graph (`SkateMove`, `SkateTransition`, `SkateFrameStep`) and the runtime records: the sprite save-under and erase records (`SpriteSaveRec`, `SpriteRectRec`), the Opening Ceremony buffer (`ParadeBuf`), CODE 3's sound driver and channel state (`SoundDriverState`, `SoundChannel`), and the File Manager parameter blocks (`IOParamPB`, `FileParamPB`, `VolumeParamPB`, `CntrlParamPB`), so the glue routines read `pb.ioNamePtr = fileName; PBOpenSync(&pb)`. Loaders, handles and struct fields use them, so code reads `(*anim->aser)->data[anim->cursor]` rather than byte offsets. Shared state has plain names (`gameState`, `curPlayer`, `players[9]`, `screenPort`, `qd.white`, …). The main actor `player` and the second object `iconObject` are `GameObject` records (VEIN motion axes, restore lists, animation state). The event-private area at A5-942 is the union `ev`, with one variant per event (`ev.skijump.style`, `ev.biathlon.pulse32`, …). Decompiler union facets pin each event segment to its own variant. `players` starts at A5-842, which is Lisa Pascal's virtual origin of `array[1..8]`: slot 0 is not a player but the tail of the event area. Skating and Ski Jump keep a deadline tick and a frame byte there. The element type is the union `PlayerSlot {rec, tmp}`, and `WGForcePlayerSlot.java` pins those two segments to `players[0].tmp.deadlineTick` / `players[0].tmp.frame`. The names and meanings are listed in [docs/globals.md](docs/globals.md).
- **Enums:** [docs/enums.json](docs/enums.json) defines 36 enums with 282 values, each with the code addresses that justify it: game states, event numberings, dialog items, countries, the sound numbers of each event's sound bank, per-event phases and stunts, skating directions and categories, the `MoveActor` flag bits. They type 14 parameters, 1 return value, 5 globals, 22 struct fields and 6 locals, so the code reads `SetState(ST_EVENT_SELECT)`, `case ST_HOT_DOG:` and `ev.hotdog.phase == HDP_AIRBORNE`. `PlaySound` serves every bank, so sound numbers are equates on the 30 push instructions instead (`jt_PlaySound(SND300_STUNT_POSE_QC)`, `WGApplyEquates.java`).
- **Locals:** [docs/locals.json](docs/locals.json) names 435 local variables and types 11 parameter blocks in 145 functions (`now`, `nextTick`, `savedPort`, `frame`, `moveFlags`, `framesAtRightEdge`, …). Every rename was checked against the code before and after. The sprite blitters use `freeze` entries: all their temporaries are committed at once, then renamed, because single renames re-split their registers. Not named on purpose: registers reused for unrelated values and copy-loop temporaries. Committing a register that an OS trap defines displaces the trap's stub binding, so `WGApplyLocals.java` refuses those; the trap glue routines get typed stack variables for their parameter blocks instead.
- **Data in code:** sound tables, the skating move graph, the mini-map path and variables, CASE tables and Pascal string literals are typed data. Every other byte of the 34,096 bytes of code is classified in [docs/code_gaps.json](docs/code_gaps.json) and typed by `WGCodeGaps.java`: 19 MacsBug procedure names with their literal-pool size word (`MacsBugName`), the remaining Pascal strings and alignment pads, six Pascal set constants (`setThreeAttemptEvents`, `setScoreEvents_Records`, … so a test reads `setThreeAttemptEvents[…] & 1 << (state & 7)`), the `InstallFlipVBL` task record (`VBLTask`), the `_InitZone` parameter block (`InitZoneParams`), and an empty string. `WGCoverage.java` reports 0 undefined bytes and 0 stray instructions; the only code outside functions is 32 bytes of unreachable instructions (Main's tail, an unused glue entry, three `UNLK/RTS` pairs that only exist so MacsBug finds a name), each with an "Unreachable" comment.
- **Decompiler health:** 207 of 235 functions decompile without warnings or unresolved registers (`WGDecompHealth.java`). The 28 that remain are explained in [docs/decompiler_notes.md](docs/decompiler_notes.md): the Pascal runtime's data-dependent stack moves, genuine uninitialised-variable reads in the original code (their effects are in [docs/original_bugs.md](docs/original_bugs.md)) and benign no-return warnings. No decompiler limitation is left open. The four met on the way have workarounds: call-override references at the 82 jump-table calls whose stack-slot result Ghidra dropped (a minimal reproduction and an issue text for the Ghidra project are in `extracted/ghidra/repro/`), the `AddClamp` call fixup, native switch recovery instead of jump-table overrides, and typed parameter blocks instead of register locals at trap sites.
- **Toolbox traps:** all 461 A-line call sites are bound to 112 typed stubs in a synthetic `MacTraps` block at `0xF00000`, through `CALLOTHER_OVERRIDE_CALL` references. The decompiler therefore shows named calls with typed arguments, such as `MacTraps::GetResource('SndT', 100)` and `MacTraps::CopyBits(...)`, instead of `__m68k_trap(...)`. The signatures come from the Retro68 Multiversal definitions. The generator and trap database (`tools/ghidra/trap_tools/`) and `WGApplyMacTrapStubs.java` are copied from the Spaceward Ho 3.0.1 analysis. Manual stubs were added for `_OSEventAvail`, `_GetOSEvent` and `_InitZone`.

To rebuild it, first build the ELF:

```bash
python3 tools/build_ghidra_elf.py "Winter Games (unprotected).dc42" extracted/ghidra docs/symbols.json
```

The ELF carries only the routine names from `symbols.json`; the MacsBug names recorded beside them become secondary labels in step 8.

Import `extracted/ghidra/WinterGames.elf` with Ghidra's default ELF loader (no language override), then run these Ghidra scripts from `tools/ghidra/` in order:

1. `WinterGamesSetup.java`
2. `WinterGamesPascalProtos.java` (pass `dry` to see the derived prototypes without applying them)
3. `WGSoundProtos.java`
4. `WGFixPascalReturns.java` (RETURN overrides on callee-pops epilogues; `dry` lists them), then `WGFixCaseTables.java` (Pascal CASE tables: cases, table data, function bodies)
5. `WGCodeData.java` (data in code segments, orphan code as functions, and the labels of the CODE 7 and CODE 8 assembly heads from `tools/reasm_specs/code7.json` and `code8.json`), then `WGCallFixups.java` (the `AddClamp` call fixup), then `WGCodeGaps.java` (the remaining bytes, from `docs/code_gaps.json`; pass `dry` to only check)
6. `WGApplyProtos.java` (assembly prototypes from `docs/asm_protos.json`), then `WGApplyProtos.java docs/param_types.json` (Pascal parameter names and types). Run the first one after `globals_spec.py`/`WGApplyGlobals.java` (step 9) if the struct types do not exist yet, and run it twice: Ghidra clears Main's unreachable tail once `Restart` becomes no-return, and the second run puts that code back.
7. `WGExportTrapSites.java`, then `python3 gen_trap_stubs.py trap_db.json trap_sites.tsv dtm_types.tsv trap_stubs.json` inside `trap_tools/`, then `WGApplyMacTrapStubs.java`
8. `WGApplyFunctionNames.java` (descriptions and the names given after the ELF's `symbols.json`)
9. `python3 tools/ghidra/globals_spec.py` (writes `docs/globals.json` and `docs/globals.md`), then `WGApplyGlobals.java`, then `WGForceEventUnion.java` and `WGForcePlayerSlot.java`
10. `WGApplyLocals.java` (local variable names and types, from `docs/locals.json`), then `WGApplyEquates.java` (sound-number equates from `docs/enums.json`)

Read-only checks and exports: `WGDecompHealth.java` (pass `list` for each function with problems), `WGCoverage.java` (code-segment bytes outside functions or data; pass `list` for every gap with its bytes and neighbours), `WGExportDecomp.java`, which writes `extracted/ghidra/decomp/CODE_n.c`, and `WGShowDecomp.java name[:text]`, which prints one function's C (optionally only the lines containing `text`).

## Documents (`docs/`)

- `function_notes.json`: names and one-line descriptions of the functions named after the MacsBug pass (merged into `symbols.json`; the third element, the MacsBug name, is there too as `[name, MacsBug name]`).
- `asm_protos.json`, `param_types.json`: prototypes for the assembly routines, and parameter names and types for the Pascal routines.
- `globals.md`: every A5 global with its Ghidra name, type and meaning, including the per-event variables.
- `enums.json`: the enums with values, comments, evidence and where they are applied; `locals.json`: local variable names, parameter-block stack variables and enum retypes.
- `code_gaps.json`: the classification of the code bytes outside functions and typed data (names, strings, pads, sets, records, dead code).
- `decompiler_notes.md`: the functions that still decompile imperfectly, and the Ghidra limitations with their workarounds.
- `source/HotDog.pas`: a Lisa Pascal reconstruction of the Hot Dog event (CODE 14), every statement tied to its code address and checked against the disassembly.
- `source/SkiJump.pas`: the same for the Ski Jump event (CODE 17).
- `source/Biathlon.pas`: the same for the Biathlon event (CODE 15).
- `source/Bobsled.pas`: the same for the Bobsled event (CODE 16 and CODE 8).
- `source/FigureSkating.pas`: the same for Figure and Free Skating (CODE 7), under the developer's own procedure names.
- `source/Opening.pas`: the same for the Opening Ceremony (CODE 18).
- `source/Results.pas`: the same for the results, world records and medals (CODE 21).
- `source/Judges.pas`, `source/RecordsFile.pas`, `source/WorldRecords.pas`: the judges' panel (CODE 9), the World Records file (CODE 20) and the records screen (CODE 22).
- `source/EventSelect.pas`, `source/Registration.pas`, `source/VolumeDialog.pas`: competition setup and event select (CODE 12), player registration (CODE 19) and the volume dialog (CODE 13).
- `source/Overlay.pas`, `source/Animation.pas`, `source/MouseStick.pas`: the event overlay loader (CODE 5), the animation stepper and LIMT floor (CODE 6) and the mouse joystick (CODE 10).
- `source/Main.pas`: the main program and its Pascal utility unit (CODE 1). `source/MainSegment.a`: all of CODE 1 as an assembler source, including Apple's trap glue and Pascal runtime; it re-assembles to the original bytes.
- `source/Kernel.pas`: the kernel (CODE 4): state machine, menu, turns, score formatting. `source/Kernel.a`: all of CODE 4 as an assembler source, including the hand-written sprite blitter, memory allocators and `MoveActor`; it re-assembles to the original bytes.
- `source/Setup.pas`: the one-time setup (CODE 2). `source/SoundDriver.a`: the sound driver (CODE 3), which is assembly; the reconstructed source re-assembles to the original bytes (`tools/reasm.py tools/reasm_specs/code3.json docs/source/SoundDriver.a --verify`, needs `m68k-elf-as`).
- `source/FigureSkatingHead.a`, `source/BobsledHead.a` and `source/SetupTail.a`: the assembly at the start of CODE 7 (`UNOFFS` and the skating move graph, laid out record by record) and CODE 8 (the mini-map state, its three routines and its path), and at the end of CODE 2 (`ResetWMgrPort`, after SetupInt and its MacsBug name). All three re-assemble to the original bytes; the Pascal sources declare these pieces `EXTERNAL`.
- `original_bugs.md`: bugs and quirks in Epyx's own code, with disassembly evidence and their effect on play.

| File | Contents |
|---|---|
| [disk_and_files.md](docs/disk_and_files.md) | DiskCopy/MFS container, file list, PICT and SPat formats |
| [protection.md](docs/protection.md) | Loader, disk check, jump-table cipher, how the crack works |
| [architecture.md](docs/architecture.md) | Segment map, state machine, startup, rendering, input, globals, records file |
| [animation_formats.md](docs/animation_formats.md) | SPIN/ANIN/ASer/VEIN/LIMT/ManT/Sect formats and the sprite engine |
| [events.md](docs/events.md) | Per-event controls, physics, scoring, medals, records, randomness |
| [strategy.md](docs/strategy.md) | How each event works, how it is scored, and the best strategy for a top score, checked against the sources; lists where events.md is wrong |
| [sound.md](docs/sound.md) | SndT music/effect format, synth, waveform, which sound is used where |
| [symbols.json](docs/symbols.json) | 242 named routines (`seg:offset` → name, or `[name, MacsBug name]` for the 18 compiled routines whose MacsBug name survives) |

## Extracted and generated data (`extracted/`)

| Path | Contents |
|---|---|
| `files/` | Every file on the disk: data and resource forks, `catalog.json`, raw `disk.img`, boot blocks |
| `resources/<File>/<TYPE>/` | Every resource as a `.bin` file, plus `index.json` |
| `decrypted/CODE_0_decrypted.bin` | Jump table after decryption |
| `disasm/` | Annotated 68000 disassembly of every CODE segment, and `jumptable.txt` |
| `images/screens/`, `images/flags/`, `images/icons/` | Backgrounds, flags and icons as PNG, with contact sheets |
| `images/sprites/` | 254 sprites as transparent PNGs, per-event contact sheets, `sprites.json` |
| `anim/` | Parsed animation tables (JSON) and 27 animated GIFs |
| `sound/` | Listings and 22 kHz WAV renders of all 7 SndT resources and their 56 entries |
| `events/` | Bobsled track data and the overlay map PNG, biathlon course |
| `text_resources.txt` | Text of every dialog, alert and string resource |

## Tools (`tools/`)

The tools are Python 3; they need Pillow, and `disasm.py` also needs `m68k-elf-objdump`. Run them in this order to regenerate everything:

```bash
python3 tools/mfs_extract.py "Winter Games (4am crack).dc42" extracted/files
```

```bash
cd extracted/files && for f in *.rsrc; do python3 ../../tools/rsrc.py "$f" "../resources/${f%.rsrc}"; done
```

Then run the remaining tools: `pict.py`, `spat.py`, `decrypt_jt.py`, `disasm.py`, `dump_text.py`, `anim.py`, `sndt.py` and the event decoders (`bobsled_track.py`, `decode_biathlon_sect.py`, `skate_moves.py`). The usage line for each is in its docstring.

`recompile_all.sh OUTDIR [UNIT ...]` rebuilds every test unit from `docs/source`, compiles it in LisaEm (which must be running at the Workshop prompt) and compares it with the game; all 150 Pascal routines come out identical. The last full rebuild (12 December 2026) compiled all 20 units without errors. 138 routines differ only in the words the linker fills in, 7 match once the `TST.B` that V3.76 adds is removed, and 5 once D3 is saved. The five assembly sources (CODE 1, 3, 4 and the heads of CODE 7 and 8) re-assemble to the 9924 original bytes; a sixth, for ResetWMgrPort, the 22-byte tail of CODE 2, was added after that rebuild and verifies too. If LisaEm stops during a run (it quit once, leaving `extracted/lisaem/paste.txt` unread), restart it and pass the remaining unit names. `classify_code.py` sorts every routine of CODE 1 and CODE 4 into compiled Pascal, Apple's trap glue (named from Lightspeed's MacTraps), Apple's Pascal runtime and Epyx's assembly (see `docs/architecture.md`, "Who wrote CODE 1 and CODE 4").

`link_game.py [OUT.dc42]` links the whole game from the sources, as the Lisa linker did. It works from the object files in `extracted/lisaem/test/` and the six assembly sources, and fills in every call and global by name. All 23 CODE resources come out byte-identical to the game, and the image it writes (`extracted/rebuild/Winter Games (rebuilt).dc42`) is identical to `Winter Games (unprotected).dc42`. It needs two inputs that are not in the sources: the jump table's order (`tools/link/jumptable.txt`) and the globals' A5 offsets (`docs/globals.json`). See `docs/architecture.md`, "The whole game linked from its sources".
`compiler_fingerprint.py` compares the Pascal runtime in CODE 1 with other programs' code. It is the evidence that the game was built with the Lisa Workshop Pascal compiler and not Lightspeed or Macintosh Pascal (see `docs/architecture.md`).

`reasm.py` turns an assembly CODE segment into a commented Motorola-syntax source from a spec in `tools/reasm_specs/` and checks that it re-assembles to the original bytes (needs `m68k-elf-as` and `m68k-elf-objcopy`). Specs exist for CODE 1, 3 and 4, for the assembly heads of CODE 7 (written by `tools/make_skate_spec.py`, which walks the move graph) and CODE 8, and for the tail of CODE 2. A spec may cover part of a segment only; the region kind `off:BASE` writes words that are offsets from BASE as `DC.W Target-Base`. Where GNU as would pick a different encoding (the CASE dispatch `JMP *+2(PC,D0.W)`, `AND.L #imm,Dn` in its register form, A-traps with flag bits), the bytes are kept as `DC.W` with the instruction in a comment.

`extracted/lisaem/` holds the setup for compiling with the real Lisa Workshop, now updated to 3.9 (Pascal V3.76, the game's compiler):
- a LisaEm 1.2.7 build (`LisaEm.app`) with local patches (`lisaem-1.2.7-local.patch`):
  - a CPU fix: an instruction with an indexed source and an indexed destination (`MOVE.W 0(A0,D0.W),0(A1,D1.W)`) used the destination's index register for both. The Workshop code generator compacts its output with that instruction, so without the fix every routine with shortened branches came out garbled;
  - `$LISAEM_NEXT_FLOPPY` names a file holding the disk image path for File > Insert diskette, so no dialog appears;
  - `$LISAEM_PASTE_FILE` names a file whose text is typed into the Lisa once it appears;
  - ^C in that text sends Apple-C, the end-of-file key;
  - without the skin, the window shrinks to the Lisa screen;
  - `$LISAEM_PASTE_BURST=N` types N keys per cycle (4 gives about 55 characters a second);
  - `$LISAEM_NO_APP_NAP` keeps macOS from throttling the emulator when its window is hidden or the screen is locked;
- the Lisa boot ROM (`lisa_boot_rom_H.rom`, the 341-0175-H and 341-0176-H halves interleaved) and `lisaem.conf`;
- the Workshop disks (`workshop/`, writable copies in `work/`);
- the emulated hard disk with the Workshop installed (`workshop-profile.dc42`; saved as `workshop-profile.installed.dc42` after installing 3.0, `workshop-profile.before39.dc42` before the 3.9 update and `workshop-profile.installed39.dc42` after it). The 3.9 update disks are in `extracted/workshop39/` (from bitsavers, `download/` untouched);
- the test sources and results (`test/`): `wgtest2.DISPOSES.bin` is the compiled DisposeSpriteSet, identical to the game's code apart from the two JSR displacements the linker fills in. `kernel.text` with `kb1`–`kb3.text` is all of Kernel.pas as the compiler accepts it (built by `tools/make_kernel_test.py`; on the Lisa `kbN.text` goes into slot gN and `kernel.text`, which includes the slots, into g6); `kernel.obj` and `kernel.lst` are its object file and listing from V3.76; `tools/compare_lisa_obj.py` finds all 22 procedures identical. `overlay.text`, `overlay.obj` and `overlay.lst` are the same for CODE 5 (Overlay.pas, all 6 identical), built by `tools/make_unit_test.py Overlay docs/source/Overlay.pas`. `animation.*`, `mousestick.*`, `volumedialog.*`, `wrscreen.*`, `judges.*`, `setupseg.*`, `recfile.*`, `eventsel.*`, `regist.*`, `results.*`, `opening.*`, `hotdog.*` and `skijump.*` are the same for CODE 6, 10, 13, 22, 9, 2, 20, 12, 19, 21, 18, 14 and 17; Hot Dog and Ski Jump are too big for one slot, so `hotdog_1.text` and `skijump_1.text`, with the routines, go into slot g1 and the main file includes them. Ski Jump's routines need `--alias` for each 8-letter name (SKIJUMPI=SkiJumpInit, SKIJUM21=SkiJumpInRun, ...), in the order of the source. For CODE 1, `wgutil.*` is the utility unit and `wgmain.*` the main program, built with `tools/make_unit_test.py --program`; it USES `wgglob.text`, a unit with the globals compiled first from slot g5. A program's object file starts with a header block of its own; `wgmain.obj` is that block followed by the module block, and `tools/compare_lisa_obj.py --at WGMAIN=0x0` compares it with CODE 1 at offset 0.

Files go to and from the Lisa through the disk image, while LisaEm runs, with `tools/lisa_slots.py`:
- `put` overwrites the pages of "slot" files in place. The slots are `g1.text`–`g6.text` on the hard disk, copies of `QD/graftypes.text` from Workshop disk 9 with room for 13 KB each; `slots.json` lists their pages.
- `get` saves every file that changed since a copy of the image, such as a compiler listing or object file.
- Do both while the Lisa waits at a prompt. Pascal compiles and generates code in one go; give it a list file to see all errors at once.

`tools/compare_lisa_obj.py` compares each procedure in an object file with the game's code segment (`-v` shows the differing words). It allows for the two places where the game's code generator differs from V3.65, and reports each time it does: V3.65 puts a `TST.B (A0)` before copying a value parameter, and it uses D3 as scratch without saving it.

## Confidence and caveats

- Everything was derived by static analysis. **The game was never run in an emulator.** Only the Lisa Workshop compiler was, to compile Kernel.pas with the game's compiler, Lisa Pascal V3.76: all 22 of its Pascal procedures came out byte-for-byte identical to the game's code, with the options `{$D-} {$R-} {$X-}` and `{$SC+}` (short-circuit `AND`) (see `docs/architecture.md`, "A compile in the real compiler"). Overlay.pas (CODE 5) matches too, all 6 routines; there the only difference is one instruction the game's code generator never emits. Animation.pas (CODE 6) matches, all 8, MouseStick.pas (CODE 10), all 3, VolumeDialog.pas (CODE 13), all 3, WorldRecords.pas (CODE 22), both, Judges.pas (CODE 9), both, Setup.pas (CODE 2), all 3, RecordsFile.pas (CODE 20), all 4, EventSelect.pas (CODE 12), all 3, Registration.pas (CODE 19), all 4, Results.pas (CODE 21), all 3, Main.pas (CODE 1), all 5, the main program included, and Opening.pas (CODE 18), all 5. Of the events, HotDog.pas (CODE 14) has all 9 identical, SkiJump.pas (CODE 17) has all 21 identical, Biathlon.pas (CODE 15) all 19, FigureSkating.pas (CODE 7, both skating events) all 16, and Bobsled.pas (CODE 8 and 16) all 12. So every Pascal routine of the game has been compiled, and all of them match.
- Several parts are firmly established:
  - The protection and the jump-table decryption: all 116 entries decrypt to valid stubs.
  - The image and sprite formats: every resource decodes exactly.
  - The animation formats.
  - The bobsled track: the decoded path lies on the drawn map.
- The sound format is solid. How the music actually sounds depends on the ROM's four-tone routine, which is not in the project; `docs/sound.md` §8 gives the evidence that the renders play at the right pitch.
- The event rules in `docs/events.md` were checked against the reconstructed sources while `docs/strategy.md` was written; the gameplay findings there are read from the code, not tested by playing.
- What the code cannot settle is stated as an open point in the individual documents.
