# Decompiler drops a stack-slot return value when the call goes through `JSR d16(A5)`

Draft issue for NationalSecurityAgency/ghidra. Ghidra 12.3, macOS, language `68000:BE:32:Macintosh` (also reproduces with `68000:BE:32:CPU32`).

## Summary

A function returns a 1-byte value in a stack slot that the caller pushed and cleared before the call (the Lisa Pascal / classic Mac Pascal FUNCTION convention). Its prototype uses custom storage `schar callee(void)`, return in `Stack[0x4]:1`, stack purge 0. When the call is a direct `JSR callee`, the caller decompiles correctly. When the same call goes through a jump-table entry addressed as `JSR d16(A5)`, with A5 known from the register context, the call is shown without an output: the caller's later use of the slot sees the value it pushed (0), and dependent branches are removed as unreachable.

## Files

- `stackslot.s`: source (GNU as, `m68k-elf-as -m68000`), linked with `-Ttext=0x1000 -Tdata=0x2000`.
- `stackslot.elf`: the linked binary.
- `StackSlotRepro.java`: sets the A5 context (0x2100 over 0x1000–0x11ff), creates the jump-table thunk at 0x2200 (`JMP callee`), gives `callee` its stack-slot prototype and prints the decompiled callers.

## Steps

1. Import `stackslot.elf` (default ELF loader; with the Macintosh language the symbols are not imported, so the script finds the functions by address).
2. Let auto-analysis finish, then run `StackSlotRepro.java`.

## Expected

```c
void caller_a5_jt(void)
{
  schar local_6;
  local_6 = callee();
  DAT_00002002 = local_6;
  return;
}
```

## Actual

```c
void caller_a5_jt(void)          /* JSR 0x100(A5) -> 0x2200: JMP callee */
{
  callee();
  DAT_00002002 = 0;
  return;
}

void caller_a5_jt_test(void)     /* same call, then TST.B (SP)+ / BEQ */
{
  callee();                      /* "Removing unreachable block (ram,0x00001102)" */
  return;
}
```

For comparison, these decompile correctly in the same program:

| Caller | Call | Result use | Output |
|---|---|---|---|
| `caller_pop_to_global` | `JSR callee` | `MOVE.B (SP)+,abs` | correct |
| `caller_test` | `JSR callee` | `TST.B (SP)+` | correct |
| `caller_pop_to_reg` | `JSR callee` | `MOVE.B (SP)+,D0` | correct |
| `caller_via_thunk` | `JSR thunk` (`JMP callee`) | `MOVE.B (SP)+,abs` | correct |
| `caller_case` | `JSR callee`, then a CASE jump table | `MOVE.B (SP)+,abs` | correct |
| `caller_a5_store` | `JSR callee` | `MOVE.B (SP)+,d16(A5)` | correct |
| `caller_a5_jt` | `JSR 0x100(A5)` | `MOVE.B (SP)+,d16(A5)` | **result dropped** |
| `caller_a5_jt_test` | `JSR 0x100(A5)` | `TST.B (SP)+` | **result dropped, branch removed** |

The thunk at 0x2200 is recognised (`isThunk() == true`, thunked function `callee`, signature `schar callee(void)`, return `Stack[0x4]:1`), and the call has a `COMPUTED_CALL` reference to it.

## What does not help

- Replacing the reference with a user-defined `UNCONDITIONAL_CALL`.
- A `CALL` flow override on the `JSR`.

## Workaround

A `CALL_OVERRIDE_UNCONDITIONAL` reference from the `JSR` to the thunk makes the decompiler treat it as a direct call, and the result is recovered.

## Context

Found while annotating Epyx *Winter Games* (1985, Lisa Pascal), where every inter-segment call goes through the A5 jump table. There it showed at the `ReadMouseStick` call in the Ski Jump code (the result is a joystick direction byte) and made a whole branch disappear. Adding the `CALL_OVERRIDE_UNCONDITIONAL` reference to all 82 jump-table call sites whose callee returns in a stack slot fixed it. The remaining jump-table calls without output pop their result into a location that is never read afterwards, so the decompiler drops those results correctly.
