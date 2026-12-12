# Copy protection and the 4am crack

Addresses are `CODE <id>:0x<offset>`, with the offset counted from the start of the code, which is resource offset 4. That matches `extracted/disasm/CODE_<id>.s`. One exception: CODE 17886 is entered at resource offset 0. Its first word pair `4EFA 0324` is a `JMP` to code offset 0x322, which the disassembly prints as a bogus segment header.

## Overview

The protection has three parts:

| Resource | Size | Role |
|---|---|---|
| CODE 21494 | 1036 | **Loader.** It is jump-table entry 0, so the Segment Loader runs it first. It is the only entry that is not encrypted. |
| CODE 17886 | 2148 | **Disk check and jump-table decryptor.** The loader decrypts it at run time. In the crack it is stored already decrypted. |
| CODE 23210 | 13 | **Key block.** It holds 8 bytes that replace jump-table entry 0, followed by the real jump-table length (`0x3A0`). |

The other 115 jump-table entries in CODE 0 are XOR-encrypted. Until the check passes, the application has no usable entry points into CODE 1–22.

## Startup sequence

1. **Segment Loader → CODE 21494.** At `0x34` the loader reads its parameter block at `0x26`:
   `CODE id = 0x45DE (17886)`, `mode = 4`, `key = 0x99ED6AA0`, `drive = 4`, `0x508F`.
2. **ROM check** (`0x08`): the loader reads the byte at `$400009`, inside the ROM. If it is `$FF`, the disk check runs in mode 5; otherwise it runs in mode 3. Mode 5 drives the Lisa floppy controller's shared RAM at `$FCC0xx`, so it is almost certainly the **Mac XL / MacWorks** path. Mode 3 is the normal Mac IWM path.
3. The loader runs `GetResource('CODE', 17886)`, then `HLock` (`0xD0`–`0xFA`).
4. **Decrypt CODE 17886** (`0x104`–`0x10C`): the loader sets `d0` = size, `d1` = key and `d2` = pointer. It then *should* call the byte-wise decryptor at `0x3B0`, which uses additive constant `0x5A6B7C8D` and `EOR.B`. **In the crack, this call is replaced by two `NOP`s** (`4E71 4E71` at `0x10A`), because CODE 17886 ships already decrypted.
5. The loader calls CODE 17886 at resource offset 0 with `d5` = mode (`0x11A` → `0x1E`). If it returns 0, the loader ejects both drives (`0x3E6`, which calls `_Eject` for drives 1 and 2) and loops on `0x1C2`. That routine shows DLOG 20623, which uses DITL 9525: *"This is an unauthorized copy. Please insert the original disk into any available drive…"*. The loop waits for a disk-inserted event (`what == 7`) and retries.
6. On success the return value in `d0` is **the address to continue at**. `0x290` pushes it, copies an 18-byte stub (`0x2DC`) into a fresh handle and jumps to the copy. The stub runs `ReleaseResource` on the loader segment, disposes of itself and `RTS`es to the pushed address. That address is the decrypted jump-table entry 0, which calls `LoadSeg(1)` and enters CODE 1 at `0x0000` (`main`).

The loader also patches low-memory trap/exception vectors around the check (`0x2F4`, `0x380`). It stores `$40000A` (a ROM `JMP` target) into the vectors listed at `0x328`: `$08`, `$0C`, `$10`, `$14`, `$18`, `$1C`, `$2C`, `$70` and `$BC`. These are the bus error, address error, illegal instruction and other 68000 exception vectors. `$40000A` is the ROM's restart entry, so any fault during the check reboots the machine. That defeats a debugger catching the fault.

Before loading CODE 17886, `0x380` copies `JMP $40000A` over the code that the **line-A vector (`$28`) points to**. This is skipped in mode 5. On a stock Mac that code is the ROM trap dispatcher, so the write does nothing. But if a debugger such as MacsBug has hooked line-A traps with RAM code, the hook is overwritten and the next trap reboots the machine. This is an anti-debugging trick.

## The disk check (CODE 17886)

The entry point is at `0x322`. It allocates a buffer, then branches on mode:

- **Mode 5 (Mac XL/Lisa)** at `0x382`–`0x3D6`. It reads a block with `PBRead` (`0xB0`, trap `$A002`) after writing values into the Lisa FDC shared memory at `$FCC0E1` and `$FCC0E3`, via `0x30E`. It then sets custom sync/mark bytes `D5 AA DE AA` via `0x68E`. Finally it checks a tag word against an expected value.
- **Mode 3 (Mac IWM)** at `0x3DA`–`0x64A`:
  - `0x6DE` → `0x730` sends a `_Control` call to the floppy driver, then a `_Read` of one 512-byte sector. Before the read, it temporarily replaces the low-memory vector at `$022E` with a hook at `0x79A`/`0x7AC`. The hook reads **raw bytes straight from the IWM data register** (`(a4)`, polling `(a5)` for the ready bit) into the buffer. So the check sees the raw nibble stream rather than decoded sector data.
  - It scans the raw buffer for the 4-byte marker `AB CD EF EF` (`0x448`). It then decodes the following fields with a **4-and-4 nibble decoder** (`0x1F2`, which keeps every second bit of a 16-bit pair). It also checks a 16-bit ID against an expected value (`fp-14`).
  - Over a full revolution it records which logical "sector numbers" 0–84 appear (`0x4F6`–`0x5F0`), in an 85-byte table. It requires **at least 60 distinct ones** (`0x630`: `cmpi.w #60`). A normal 400K GCR track has 8–12 sectors, so a copy made with a standard disk duplicator cannot reproduce this custom-formatted track.
- **Result** (`0x662`–`0x684`): if the flag at `fp-162` is clear, the check returns 0 (failure). Otherwise it continues to the **jump-table decryptor** at `0x286`:
  1. `GetResource('CODE', 23210)`. The ID is the word at `0x826`, which is `0x5AAA`.
  2. If the resource size is odd, only its first 8 bytes are block-moved to `A5 + CurJTOffset` (low-memory `$934`). The jump-table length is the long at offset 8, which is `0x3A0` = 928 bytes = 116 entries.
  3. The decryptor runs over the jump table, XORing 32-bit longs with key `0x99ED6A4B` and constant `0x1A2B3C4D` (`0x82A`).
  4. It returns `A5 + CurJTOffset + 2`, the executable part of entry 0.

### The crack

At `CODE 17886:0x666` the original code was presumably `BEQ.W 0x672` (`6700 000A`). The crack changed it to `6000 000A`, an unconditional `BRA.W`. Success is now forced whatever the disk check found. That edit, together with storing CODE 17886 already decrypted and NOPing the loader's decrypt call, makes up the 4am crack.

The branch at `0x65E` (`6600 0002`, a `BNE` to the very next instruction) looks like an original retry loop for up to 2 passes that was also neutralised. Whether the original code was like that is unverified.

## Key-stream generator

Both decryptors use the same generator. Here `d1` is the state and `swap` exchanges the 16-bit halves:

```
d2 = swap(d1); d3 = swap(d1) & 0xFFFF0000
d1 = ((d1 + d2) & 0xFFFF) + d3
d1 = swap(d1) + CONST            ; CONST = 0x5A6B7C8D (loader, EOR.B) / 0x1A2B3C4D (JT, EOR.L)
```

`tools/decrypt_jt.py` reimplements it. Run on this disk, all 116 decrypted entries are valid `MOVE.W #seg,-(SP); _LoadSeg` stubs. The output is `extracted/decrypted/CODE_0_decrypted.bin`.

## Hidden files

Four invisible files (Finder flags `$D900`) were created on 24 and 31 Oct 1985. That is after the application was built (resource `epyx` 0 reads *"Winter Games 10/24/85 - programmer: Alan McNeil"*). They have garbage names: `/)J0`, `I™•¢`, `PT;f` and `feSR`. Each is exactly 512 bytes in one allocation block. Two are all zeroes; two hold PackBits-looking bitmap data. None of the decoded code references them by name.

They are most likely mastering artefacts of the duplication or protection process, or placeholders that reserve blocks on the protected track. That is a guess and is not verified.

## Unprotected build

`Winter Games (unprotected).dc42` is produced by `tools/build_unprotected.py` from the 4am image. It removes every trace of the protection:

| Change | Detail |
|---|---|
| CODE 0 | Jump table stored decrypted. Entry 0 is `LoadSeg(1)` at offset 0, so the Segment Loader enters the game's own `main` directly, exactly as the decryptor's return address would. |
| Removed CODE 21494, 17886, 23210 | The loader, the disk check/decryptor and the key block. No other code references them. |
| Removed DLOG 20623 / DITL 9525 | The "This is an unauthorized copy" dialog, used only by the loader. |
| Removed `/)J0`, `I™•¢`, `PT;f`, `feSR` | The four invisible 512-byte mastering files. No code opens them, and their names are unusable garbage. |
| `World Records` (bug fix, not protection) | The shipped file is all zeros, so the Biathlon and Bobsled records read 0:00.0, and a time only counts as a record when it is ≤ the stored value (`CODE 21:0x009E`–`0x00B4`). Those two records could never be set. The build writes `0x00633B09` (99:59.9) at +28 (Biathlon), which is what `CODE 20:0x00CA` writes when the game creates the file itself, and `0x00633A09` (99:58.9) at +140 (Bobsled). The game's own Bobsled default would be 99:59.9 too, but a crashed run is stored as 99:59.0 (`CODE 8:0x09AA`) and would beat it (see `original_bugs.md`, 1.2). Apart from that one byte the file matches a freshly created one. `--keep-records` skips this step. |
| Volume | 23 files instead of 27; 13 free blocks instead of 6. The tags of freed sectors are zeroed and the DiskCopy checksums are recomputed. |

What stays unchanged:

- **Every other file is byte-identical** (only `WinterGames` and `World Records` differ), and so is every other resource, including its attributes and names.
- The resource fork serializer is verified by round-tripping the original fork byte-for-byte before any change is made.
- The game's own `_Eject` + reboot on quit, and the ROM-version check in CODE 1's sound-volume code, are normal game behaviour, not protection, and are left as they are. CODE 11, a 4-byte empty segment that no jump-table entry references, is original and also left in place.

The build has been checked statically only; it has not been booted in an emulator.
