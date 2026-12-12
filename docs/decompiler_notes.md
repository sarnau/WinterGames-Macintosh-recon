# Decompiler notes

`tools/ghidra/WGDecompHealth.java list` reports 28 of the 235 functions with a warning, an `in_stack_*` read or an `unaff_*` register. Each one has been checked. None hides a missing prototype or wrong flow: they fall into the three groups below. Section 4 describes the Ghidra 12.3 limitations met on the way and how each is worked around; none is left open. Ghidra's informational notes "This is an inlined function" and "Function: … replaced with injection" are not counted (they come from the `AddClamp` call fixup).

## 1. Pascal runtime and main program (stack effect depends on data)

| Function | Address | Why |
|---|---|---|
| `%_BEGIN_main`, `Main` | 1:0x0000, 1:0x0004 | The main program builds the globals frame with `LINK A5` and `SUBA A5@(16),SP`, so it reads the runtime-built frame above SP (`in_stack`). |
| `%_BEGIN` | 1:0x03e4 | `%_BEGIN` clears SP+16 and saves SP+4 into the caller's frame by design. |
| `%_INIT` | 1:0x03f8 | Pops its return address, `UNLK A5`, pushes it back: the SP effect depends on the frame size. |
| `__CAT` | 1:0x040c | `%_CAT` takes N strings and removes 6+4N bytes. The prototype is the 3-string form used in CODE 21; the one 2-string call (15:0x0110) has a call-site override. |
| `__UNION`, `__DIFF`, `__ADJ` | 1:0x0592, 1:0x05e2, 1:0x0626 | Pascal set operators move the return address by the set size and return with `MOVEA (SP)+,SP`. |
| `FormatScore` | 4:0x03ee | Its result slot is a `Str255` that its nested procedures write through `parentFrame`; the callee keeps one `in_stack` read of it. Callers read `*FormatScore(score, state)`. |
| `ReadMouseStick` | 10:0x0064 | On the "direction unchanged" path the FUNCTION result is never assigned: the routine relies on the caller having cleared the result slot (`CLR.B -(SP)`). |

## 2. Uninitialised reads in the original program

These are real: the compiled code reads a register variable before any path has set it. What each one does at run time (mostly nothing) is worked out in [original_bugs.md](original_bugs.md).

| Function | Address | What |
|---|---|---|
| `MaxFrameBufSize` | 5:0x0118 | The running maximum in D5 is never initialised (only D7 is cleared). |
| `SkateReadKeys` (GETJOY) | 7:0x0c4c | `CASE key OF` with no `OTHERWISE`: an unmatched keyDown stores the stale `dir` (D7) into `keyCur`. |
| `RunEventSelect` | 12:0x008c | `CASE item OF` with no `OTHERWISE`: for items outside 1..8, D7 keeps its previous value. |
| `HotDogPlayRun` | 14:0x05a8 | The tick in D6 goes to `HotDogDrawFrame` on the first pass before the first `TickCount`. |
| `BiathlonScore` | 15:0x0c60 | `MOVE.W D7,A6@(-6)` stores a D7 that was never set. |
| `OpeningInit` | 18:0x0000 | D4/D5 are set only inside `CASE i OF 0..5`; the range-check fall-through cannot happen, but Ghidra cannot prove it. |
| `OpeningParade`, `OpeningRunParade` | 18:0x0246, 18:0x05a6 | Loop-carried values (frame tick, stage deadline) that are always set before use on the paths that use them. |

## 3. Benign warnings

- `FSRead`, `FSWrite` (1:0x01b4, 1:0x01b8): each sets a flag and branches into a shared body; Ghidra correctly removes the other branch ("Removing unreachable block").
- `InitGapZone`, `NewHandleGapFirst`, `NewPtrGapFirst`, `GetDetachedResource`, `LoadIndexedResSet`: they jump to the no-return `MemFullDeath` on failure.
- `MemFullDeath` (4:0x011e): `_SysError` followed by a deliberate `BRA *`.
- `_I_MUL4`, `%I_DIV4`: the result shares the stack slot of the first argument (the routine overwrites it), which Ghidra accepts with a warning.

## 4. Ghidra 12.3 limitations and their workarounds

**Stack-slot results of jump-table calls (`ReadMouseStick` in `SkiJumpStepPhase`, 17:0x08a6).** The call at 17:0x08b0 goes through the jump table (`JSR d16(A5)` to a `JMP` thunk). Ghidra 12.3 drops the 1-byte stack-slot result of such calls: the high p-code `CALL` has no output, the caller sees the pushed 0 and the branch on it is removed as unreachable. A minimal reproduction and an issue text are in `extracted/ghidra/repro/` (`stackslot.s`, `stackslot.elf`, `StackSlotRepro.java`, `ISSUE.md`). Workaround, applied by `WGApplyProtos.java` from the `_callRefs` table in `docs/asm_protos.json`: a `CALL_OVERRIDE_UNCONDITIONAL` reference from each of the 82 jump-table call sites whose callee returns in a stack slot to the real callee. The decompiler then treats the call as direct and keeps the result (`sStack_6 = jt_ReadMouseStick(); ev.skijump.stickDir = sStack_6;`). The 11 jump-table calls that still show no output (in `OpenEventOverlay`, `OpeningParade`, `OpenRecordsFile`, `CloseRecordsFile`) pop their result into a stack slot or register that is never read: dead results, dropped correctly.

**`AddClamp` outputs in `MoveActor` (4:0x0886).** The `BSR` helper `AddClamp` returns D0 but also updates D4 (hit-min/hit-max flags) and A1 (the advanced pointer), and stores D0 back at A1-12. Custom storage can model only one output, and marking the helper inline does not help (Ghidra hard-inlines a branching body only once per caller; `MoveActor` calls it four times). Workaround: `WGCallFixups.java` installs a call fixup `WG_AddClamp` as a program specification extension (stored in the program, not in the Ghidra installation). The fixup is p-code that replaces each `BSR` with the helper's exact semantics, including the `SP += 4` that drops the pushed return address. `MoveActor` now decompiles completely, with both `NEG.L` bounce blocks.

**Switch labels from jump-table overrides (`OpeningInit`, 18:0x0064, and the other CASE tables).** With a jump-table override the decompiler derives case labels from the destination list alone: `OpeningInit` showed i = 0..2 as `default` and i = 3..5 as `case 6`. Once `WGFixCaseTables.java` has disassembled the cases, typed the table and fixed the function body, Ghidra recovers all ten Pascal CASE tables itself, and better: it switches on the real variable (`gameState`, `state`, `ev.hotdog.curStunt`) with every label, so enum names show in the cases. The script therefore no longer writes overrides and removes old ones. Only the sound engine's command dispatch (`SoundVBLTask`, not a Pascal CASE) keeps its override from `WGCodeData.java`.

**Register locals defined by an OS trap.** Committing a register variable whose value comes from an A-line trap (for example the `Handle` returned by `NewHandle`) adds a register WRITE reference to the trap instruction. That reference displaces the `CALLOTHER_OVERRIDE_CALL` that binds the trap to its MacTraps stub, and the trap decompiles as `__m68k_trap(0xa122)` again. `WGApplyLocals.java` refuses such variables. The File Manager glue routines name their parameter blocks through typed stack variables instead (`IOParamPB`, `FileParamPB`, `VolumeParamPB`, `CntrlParamPB`), which never touch the trap.
