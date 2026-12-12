# Winter Games (Mac, 1985): sound and music (`SndT`)

All addresses are CODE-segment offsets as in the address comments of the sources in
[source/](source/) (relative to the code start, i.e. resource offset + 4). "A5+N" is a jump-table slot.

Tools and outputs:

* `tools/sndt.py` decodes the resources and renders WAVs. Run it with
  `python3 -I tools/sndt.py [--loops N] [--maxsec S] [ids…]`.
* `extracted/sound/SndT_<id>.txt` is the listing (entry table, decoded streams, subroutines,
  unreferenced bytes).
* `extracted/sound/SndT_<id>.wav` holds all entries in table order with 0.75 s gaps.
  `SndT_<id>_<nn>.wav` holds one entry each. Both are 8-bit unsigned mono at 22254 Hz.
* `extracted/sound/wave_CODE3_0460.bin` and `tables_CODE3.txt` hold the waveform and the
  pitch table. `wave_CODE3_0460_loop.wav` is the bare waveform played as a tone.

Confidence: **high** for the byte-code format, command semantics, timing and the
game-side synth. These were read directly from CODE 3. **Medium** for the exact sound of
"music" entries, because they are rendered by the ROM four-tone synthesizer and my model
of it is an approximation (see Caveats).

## 1. Architecture

The driver is hand-written assembly. A reconstructed source that re-assembles to the same bytes is [source/SoundDriver.a](source/SoundDriver.a) (generated and checked by `tools/reasm.py`).

The whole player lives in **CODE 3** (1528 bytes). It has five jump-table entries:

| Slot | Entry | Function |
|---|---|---|
| A5+354 | CODE3+0x0CA | **Init** (called once from CODE2+0xAC). Builds a VBL task element at 0x14E, `vblAddr` = 0x258, and links it **by hand** at the head of the VBL queue (`VBLQueue.qHead` at 0x162, interrupts masked, 0xD6–0xEC). Sets all four `soundNWave` pointers of the FTSoundRec at 0x192 to the waveform at 0x460. Issues a synchronous `_Write` to the Sound Driver (refNum −4 at PB+24) with a 6-byte buffer at 0x18C: `ftMode (=1)` plus a pointer to the FTSoundRec, with duration 0. It then copies the driver's VBL routine address from low-memory `SoundVBL.vblAddr` (0x270) into state+36, and sets `SoundActive` (0x27E) = 0xFF. |
| A5+362 | CODE3+0x12C | **Shutdown**: `_VRemove` of its VBL element, then `_KillIO` on refNum −4. Called from CODE1+0x98. |
| A5+370 | CODE3+0x000 | **SetBank(h: Handle)**: `HLock`s the SndT handle and stores the master pointer in state+0. All offsets inside SndT are relative to this pointer. |
| A5+378 | CODE3+0x04E | **Play(n: INTEGER)**. If `SdVolume` (0x260) & 7 = 0 it returns at once, so volume 0 means "no sound". Otherwise it clears VIA `vBufB` bit 7 (`vSndEnb`, active low) at 0xEFE1FE, reads table word `n & 31` and starts entry n (see §2). |
| A5+386 | CODE3+0x018 | **Stop**: counter = 0xFF while it works, FT duration = 0, `SoundActive` = 0, mode = effect, synth = wave routine, data pointer → 0x4C (an 0xFF byte), then counter = 1. The next tick therefore reads the 0xFF end byte and writes one final buffer at rate 0. |

The player state block is at CODE3+0x5C0 (`a2`):

| Off | Size | Meaning |
|---|---|---|
| 0 | L | pointer to the locked SndT data (base for all offsets) |
| 4 | W | wave mode: phase integer (low byte). Noise mode: 16-bit LFSR |
| 6 | W | wave mode: phase fraction. Noise mode: last output sample |
| 8 | L | current rate (8.16 fixed, only the low 24 bits matter) |
| 12 | L | per-tick rate slide (added to +8 every tick) |
| 16 | L | waveform pointer (always CODE3+0x460) |
| 20 | L | stream pointer |
| 24 | B | tick counter; 0xFF = stopped/idle |
| 25 | B | sample AND-mask ("volume/timbre") |
| 26 | B | per-tick mask delta (added to +25 every tick) |
| 27 | B | transpose (semitones, added to the note index) |
| 28 | B | mode: 1 = music (four-tone), 0 = effect |
| 32 | L | synth routine called each tick: 0x3D0 = wave, 0x41A = noise, or the ROM four-tone routine (music) |
| 36 | L | saved ROM four-tone VBL routine (from 0x270) |
| 40 | L | return address for CALL (one level only) |

**Tick.** The VBL task (0x258) runs every vertical retrace (`vblCount` is reset to 1 at
0x25C). That is about 60.15 Hz, and each tick produces exactly **370 samples**, one
sound-buffer's worth. All durations are in ticks. There is no tempo command, so tempo is
fixed in the data (for example 24 ticks ≈ 0.40 s per beat in the anthems).

## 2. Resource layout

```
+0   word entry[0..N-1]     N = (lowest offset)/2 ; Play(n) uses entry[n & 31]
       bit 15 = 1 : MUSIC stream at offset (w & 0x7FFF)   (four-tone, 3 notes per step)
       bit 15 = 0 : EFFECT stream at offset w             (one voice, game synth)
+2N  byte-code streams, subroutines
```

The bit-15 test and the mode setup are at 0x86–0xBE. A music start does not reset the
mask, slide or transpose. An effect start resets mask = 0xFF, slide = 0, mask delta = 0,
transpose = 0 and mode = 0. Both set counter = 1, so the first event is read on the next
tick.

| id | entries | kinds |
|---|---|---|
| 100 | 22 | all MUSIC |
| 300 | 10 | all EFFECT |
| 400 | 6 | #0 MUSIC, #1–5 EFFECT |
| 502 | 4 | all EFFECT |
| 600 | 3 | all EFFECT |
| 601 | 3 | all EFFECT |
| 700 | 8 | #0 MUSIC, #1–7 EFFECT |

### Note byte (both modes): routine CODE3+0x2BA

```
bits 7-4 octave O (0..7)   bits 3-0 semitone S (0..11 = C..B, 12 = rest/rate 0, 13-15 = see caveats)
rate = PitchTable[S + transpose] >> (7 - O)          (8.16 fixed phase increment per sample)
freq = rate/65536 * 22254.5/256 Hz
```

`PitchTable` (CODE3+0x560) holds 24 longs: C through B over two octaves, at "octave 7" pitch
(C = 0x00604B78 → 8370.9 Hz). This gives O=0,S=0 = **C2 (65.4 Hz)** and O=2,S=9 = A4 = 440 Hz.
The table is equal-tempered and tuned to A440. The full table is in `extracted/sound/tables_CODE3.txt`.

## 3. MUSIC streams (bit 15 set): four-tone synthesizer

Each tick in music mode runs CODE3+0x1C4 (when counter ≠ 0xFF):

1. Decrement the counter. When it reaches 0, read the next record (0x1EE):

| Bytes | Meaning |
|---|---|
| `FF` | end. Counter = 0xFF, mode = 0, `SoundActive` = 0; no further output (0x238). |
| `85 n` | jump back: ptr = addr(0x85) − 2·n (0x1FA). Used as an endless repeat. |
| `n1 n2 n3 d` | sound1Rate = note(n1), sound2Rate = note(n2), sound3Rate = **sound4Rate** = note(n3), FT duration = 0xFFFF, counter = d (0x20C–0x2B2) |

2. When the counter reaches **2**, all four rates are set to 0 (0x1CA–0x1EA). This gives a
   built-in 2-tick articulation gap: a note with d ≥ 3 sounds for d−2 ticks and is then
   silent for 2. With d ≤ 2 there is no gap.
3. Call the saved ROM four-tone routine (`jsr (state+32)` at 0x3C4). The game drives the
   Sound Driver's four-tone generator from its own VBL task instead of letting the driver
   time it.

Voice 3 is written to both sound3 and sound4. Both phases start at 0 with equal rates, so
voices 3 and 4 stay identical and **voice 3 (the melody in most tunes) has double weight**.
All four voices use the same 256-byte waveform at CODE3+0x460. There are no other commands
in music mode: transpose, mask and slide do not apply. One exception: a transpose left
over from a previous effect is still applied by 0x2BA.

## 4. EFFECT streams (bit 15 clear): one voice, game's own synth

Each tick in effect mode runs CODE3+0x27C:

1. Decrement the counter. If it is not 0, skip to step 3. If it is 0, interpret commands
   (0x288) until a note, a raw rate or an end is reached.
2. Command table. The dispatch is at 0x2E8 and uses **only the low nibble** of bytes
   0x80–0xFE; 0xFF is tested first.

| Byte | Len | Handler | Effect |
|---|---|---|---|
| `00`–`7F` | 2 | 0x2A6 | **NOTE** `nn dd`: rate = note(nn) (transposed), counter = dd. Ends the scan. |
| `80` | 4 | 0x33C | **SLIDE** `80 hh mm ll`: per-tick rate delta = 0x00hhmmll. Only 24 bits are used, so `FF F8 00` = −0x800. Unit is 1/65536 of a wave step per sample, per tick (pitch sweep). |
| `81` | 4 | 0x398 | **RAWRATE** `81 hh ll dd`: rate = 0x0000hhll (fraction only), counter = dd. Ends the scan. In noise mode this is the noise clock (rate·22254/65536 Hz). In wave mode it gives a sub-87 Hz tone. |
| `82` | 2 | 0x34A | **SLIDE OFF** (operand byte ignored) |
| `83` | 2 | 0x354 | **MASK** = operand: every output sample is ANDed with it. 0xFF = full. Other values act as crude volume and timbre (bit-crush). |
| `84` | 2 | 0x35C | **MASKDELTA** = operand, added to the mask every tick (wraps), for envelope or sweep effects |
| `85` | 2 | 0x364 | **LOOP** `85 n`: ptr = addr(0x85) − 2·n. Unconditional, so it repeats forever. |
| `86` | 1 | 0x294 | **END** (same as FF) |
| `87` | 2 | 0x372 | **SYNTH**: operand ≠ 0 selects the noise routine 0x41A and seeds the LFSR with 0x57A8. Operand 0 selects the wave routine 0x3D0. |
| `88` | 4 | 0x322 | **CALL** `88 xx hh ll`: return address = after the operand, ptr = base + 0xhhll (absolute SndT offset). Only one level. `xx` is skipped (always 00). |
| `89` | 1 | 0x334 | **RETURN** to the saved address |
| `8A` | 2 | 0x31A | **TRANSPOSE** = operand (semitones added to S) |
| `8B`–`8F`, `FF` | 1 | 0x294 | **END**: counter = 0xFF, rate = 0, slide = 0, one final (silent) buffer is written |
| `90`–`FE` | – | – | aliased to `80`+(low nibble). Not used in the data. |

3. Every tick (0x3AC): rate += slide, mask += mask delta. Then the synth routine is called:
   * **Wave, 0x3D0.** The 8.16 phase accumulator advances by the rate. The output is
     `wave[phase_int] & mask`. It writes 370 samples into the hardware sound buffer
     (`SoundBase` 0x266, high byte of every word, stride 2): first 330 samples starting at
     buffer sample 40, then 40 samples at buffer sample 0. The phase carries over between
     ticks.
   * **Noise, 0x41A.** A 16-bit accumulator advances by the low word of the rate. On each
     carry the LFSR shifts left, and on carry-out it is XORed with 0x1D87. The output is
     `lfsr_low & mask`, held between clocks (sample and hold).

## 5. Sound Driver usage and volume

* **Synth mode.** Music uses **four-tone** (`ftMode` = 1, FTSoundRec at CODE3+0x192, all
  waves → CODE3+0x460). Effects do **not** use the driver: the game writes the sound buffer
  directly from its own VBL task. Square-wave and free-form modes are not used.
* **Waveform.** 256 unsigned bytes at CODE3+0x460, extracted to
  `extracted/sound/wave_CODE3_0460.bin`. It is a smooth fundamental with strong 2nd and 3rd
  harmonic content (range 0x00–0xFE). Byte 0x1D is **0xF3**, inside a run of FE/FC values.
  This looks like a data typo and causes a small glitch; it is kept as is.
* **Volume (0–7 dialog).** DITL 440, handled in CODE 13, calls SetSoundVol glue at CODE1+0x34A
  (A5+274) with item−2. That glue does one of three things:
  * With new ROMs (`ROM85` ≥ 0) it issues `_Control` csCode 2 on refNum −4.
  * With the 64K ROM it stores `SdVolume` (0x260) and writes the VIA port A bits 0–2
    (0xEFFFFE).
  * On a machine whose ROM byte 0x400009 ≠ 0xFF it writes 0xFCDD81 instead.
  
  GetSoundVol is at CODE1+0x3C6. The player itself only checks `SdVolume & 7 == 0` (mute).
  The amplitude is scaled by the hardware. The renderer assumes volume 7.

## 6. Which code plays what

Event dispatch is at CODE4+0xA90, indexed by event number (A5−508). Menu events 8–13 match
the "Select Event" dialog order: Hot Dog, Biathlon, Figure Skating, Ski Jump, Free Skating,
Bobsled. Each event segment loads its own SndT through CODE5+0x1A6 (A5+634, which takes the
resource id as an argument) and CODE5+0x272 (`GetResource('SndT', id)` → A5+370).
CODE4+0xFC6 (A5+586) is the "press button to start" screen. It plays **entry #0**, blinks a
rectangle until a click or key, and then stops the sound.

| SndT | Loaded by | Event / screen | Entries and call sites |
|---|---|---|---|
| **100** | CODE18 (Opening), CODE19 (Flags), CODE21, CODE22 | anthems and ceremonies | #0–#17: **national anthems**. Index = flag PICT 301+i (Flags file): 0 USA, 1 France, 2 Great Britain, 3 CCCP, 4 Canada, 5 Mexico, 6 Japan, 7 Netherlands, 8 Epyx, 9 Germany, 10 Austria, 11 Italy, 12 Spain, 13 Denmark, 14 Australia, 15 Norway, 16 Ireland, 17 Brazil. The countries are those of the flag pictures (`images/contact_flags.png`). The code plays #(n−1) for the flag in PICT 300+n ([source/Registration.pas](source/Registration.pas) 0x168); #0, #1, #2 and #4 were also checked by recognising the decoded melodies (Star-Spangled Banner, Marseillaise, God Save the Queen, O Canada). Played in CODE19+0x176 (country select, country−1) and CODE21+0x728 (medal results, winner's country−1). #18 is played by CODE21+0x124 (New World Record). #19 is played by CODE22+0xA2 (See World Records; loops). #20 is played by CODE18+0x70A (Opening Ceremony). #21 is played by CODE21+0x2CC only when event = 14 (final overall standings), for 600 ticks before the winner's anthem. |
| **300** | CODE14 | Hot Dog | #0: start-screen loop (CODE4+0xFC6 via CODE14+0x5D6). #1: two-tick blip, played by the shared score routine CODE9+0x2C (CODE9+0x1E4/0x228). #2/#4/#5: CODE14+0x3F8/0x3E2/0x3EE (switch on trick). #3: 0x4C6. #6: 0x634 and 0x750. #7/#9: 0x1CC/0x1DE. #8: 0x5E4. |
| **400** | CODE15 | Biathlon | #0 MUSIC: start screen (CODE15+0xA06). #1: 0x794. #4: 0x500. #5: 0xAEA. #2 and #3 are never played: CODE 15 plays only #0 (through `WaitForStart`), #1 heartbeat, #4 shot and #5 ski push, and no shared routine it calls plays from this table. |
| **502** | CODE16 (load) / CODE8 (run) | Bobsled | #0: start screen (CODE8+0xA3A), a looping sequence. #1: curve rumble, at the start of every curve segment (CODE8+0x732). #2: straight-run noise, on the first straight after a curve (0x74E) and at the start of the run (0xA6A). #3: crash, when the sled has been on the rim for more than 4 passes (CODE8+0x2E6). |
| **600** | CODE7+0x5A6 | Figure Skating (event 10) | #0 = `FF` (silent, start screen CODE7+0x78E). #1 = blip (CODE9 score tally). #2: the skating routine music, monophonic effect stream, about 60 s (CODE7+0x796). |
| **601** | CODE7+0x5C8 (if event = 12) | Free Skating | same layout as 600. #2 is the long free-skate music, about 119 s. |
| **700** | CODE17 | Ski Jump | #0 MUSIC: start screen (CODE17+0xB50). #1: 0x902. #2: 0x40C. #3: 0x7B6. #4: 0x7FE. #5: 0x45C. #6/#7: 0x9F4/0x9EA (#7 if the distance exceeds 615 tenths, 61.5 m). #1 in-run, #2 take-off, #3 landing, #4 crash, #5 missed take-off, #6/#7 result. |

Because SndT 100 is the only bank loaded on non-event screens, anthems and ceremonies always
come from it.

## 7. Renderer model (`tools/sndt.py`)

* The VBL task is emulated tick by tick, at 370 samples per tick and 22254 Hz. Effects are
  bit-exact to the 68k routines (wave, noise, mask, slide, transpose, CALL/RETURN), except
  for the noise routine's accumulator, which uses `D0` without initialising or saving it (see Caveats).
* Music: each sample is `(w[φ1]+w[φ2]+w[φ3]+w[φ4]) >> 2`, with 8.16 phases. Voice 3 equals
  voice 4. The 2-tick gap is reproduced.
* `85` loops are followed `--loops` times (default 1, so the body plays twice), then
  playback stops. `--maxsec` caps each entry (default 120 s).
* After an END the Mac keeps replaying the last, constant buffer. The renderer ramps that DC
  level to 0x80 over 50 ms.

## 8. Caveats and open points

* **ROM four-tone details are assumed, not traced.** No ROM is in the project. I assumed the
  following: the four-tone routine runs at the full 22.25 kHz with 370 samples per tick, the
  rate is 16.16 with the integer part as the wave index, and the mix is the sum of four
  voices >> 2. If the ROM routine actually ran at half rate, music would sound an octave
  lower. Evidence against that: the game uses the same pitch table for its own 22 kHz synth,
  and with 22 kHz the anthems land at normal pitch (Star-Spangled Banner in B♭). The
  game's VBL also calls the ROM routine directly. Its interaction with the driver's own
  `SoundVBL` and with `SoundPtr` is not verified.
* **Loop quirk in SndT 300 #0.** `85 22` at 0x50 jumps to 0x0C, which is inside the entry
  table (bytes `01 0C 01 26 01 3A 01 4E`). Played as notes, that is a low C♯2 hum lasting
  12+38+58+78 ticks before the tune restarts at 0x14. The emulation reproduces this
  faithfully. By contrast, SndT 502
  `85 10` → 0x0C is legitimate: it skips the entry's one-time `84 E0 8A 02` setup.
* Semitone values 13–15 index past B into the second table octave. S + transpose ≥ 24
  reads past the table at 0x5C0, into the state block and then past the end of the
  segment. A negative transpose wraps to index 256 + S + t, up to 1 KB past the table. None
  of this occurs in the data (transposes used: 0, 2, 3, 7).
* Music records do not reset transpose. In theory a transpose left by an effect would carry
  over. It does not matter in practice, since music banks with `8A` commands are not mixed.
* Noise mode uses register D0 as its clock accumulator, which is neither initialised nor
  saved between ticks. On a tick that read the stream, D0 holds the last byte or rate read;
  on other ticks, whatever D0 held when the VBL Manager called the task. So the noise clock's
  phase restarts at an arbitrary value every tick, not only at the start. Only the LFSR (+4)
  and the held sample (+6) carry over.
* On a tick that reads a music record, the code also passes through the per-tick update, so
  slide and mask delta still change state +8 and +25. The four-tone routine ignores both,
  so this is inaudible.
* The anthem ↔ country mapping comes from the code (anthem n−1 plays for flag PICT 300+n)
  and the flag pictures PICT 301–318. Four tunes were also checked by melody.
* Effect roles in §6 for Biathlon, Bobsled and Ski Jump are read from the reconstructed
  sources ([source/](source/)), where each call has a named constant at its code address.
  Other roles are from code context; the call sites are certain.
