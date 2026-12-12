# Winter Games (Mac, Epyx 1985): event rules, controls, physics and scoring

Scope: gameplay rules of the six events, plus scoring, medals and world records.
Program structure, sprite/animation formats and sound are documented in
`docs/architecture.md`, `docs/animation_formats.md` and `docs/sound.md`.

Notation:
- `CODE n:0xADDR` is a code-relative offset (resource offset − 4), as used in `extracted/disasm/CODE_n.s`.
- `A5-n` / `a5@(-n)` is a global variable.
- **(guess)** marks anything not read directly from code.
- Displacements in indexed addressing in the objdump listings (`a0@(22,%d0:w)`) are **hexadecimal**: `22` means +0x22 = +34.
- Times are in Mac ticks (1/60 s). "16.16" means a Fixed value.

For how to play each event for a top score, see [strategy.md](strategy.md). This file was corrected against the reconstructed sources on 12 Dec 2026, while that guide was written.

## 0. Common framework (all events)

### Event states and dispatch
`A5-508` is the state byte. The CODE 4 state machine dispatches as follows (`CODE 4:0xa94` Enter table, `CODE 4:0xc60` Run table):

| state | event | setup (Enter) | run |
|---|---|---|---|
| 8 | Hot Dog | CODE 14:0x0000 | CODE 14:0x075c |
| 9 | Biathlon | CODE 15:0x0000 | CODE 15:0x0e54 |
| 10 | Figure Skating | CODE 7:0x059e | CODE 7:0x12dc |
| 11 | Ski Jump | CODE 17:0x0000 | CODE 17:0x0b2c |
| 12 | Free Skating | CODE 7:0x059e | CODE 7:0x12dc |
| 13 | Bobsled | CODE 16:0x0000 (loads `Trak`/`Part`/`Sled`, then is unloaded) | CODE 8:0x0abe |

Other states: 7 is the opening ceremony (CODE 18; a Lisa Pascal reconstruction is in [source/Opening.pas](source/Opening.pas)). 5 is the per-event results and world-record check (CODE 21:0x0000, then CODE 21:0x026c). 14 is the final medal standings (CODE 21:0x01bc, then CODE 21:0x026c).

### Modes (main menu DLOG 300, `CODE 4:0xb48`)

| Menu item | Call | Event set `A5-514` |
|---|---|---|
| Compete in ALL | `StartCompetition(0,1)` | 0x7F80: opening ceremony, all six events, final standings (`CODE 12:0x009e`) |
| Compete in SOME | `StartCompetition(1,1)` | the chosen events + bit 14 (final standings) (`CODE 12:0x00de`) |
| Compete in ONE | `StartCompetition(2,1)` | the chosen event + bit 14 (final standings) |
| Practice ONE | `StartCompetition(2,0)` | one event |

The sequencer (`CODE 4:0xbb4`) runs the lowest set bit next and clears it.

**Practice** (`A5-510`=0):
- One player only, named "Contestant", with flag 9 = country code **EPX**, the Epyx "flag" (`CODE 19:0x0006-0x0036`).
- After every attempt, DLOG 900 "Do you want to practice again?" is shown (`CODE 4:0x9f4`).
- Practice never reaches states 5 or 14, so it awards no medals and sets no records.

### Players and rounds
- Up to 8 players (`A5-515`, `CODE 19:0x032c`). The registration code is in `CODE 19`.
- Player record: 36 bytes at `A5-842 + 36·p`, p = 1..8:

| off | size | field |
|---|---|---|
| +0 | 4 | best attempt so far in this event |
| +4 | 4 | current attempt score; after state 5, the final event result |
| +8 | 20 | name, Str19 (truncated to 19 chars, `CODE 19:0x0300`) |
| +28 | 4 | country code, Str3 (e.g. `\3USA`) |
| +32 | 1 | flag number 1..18 (PICT 300+n). It also selects the winner's anthem: sound n−1 (`CODE 21:0x0712`) |
| +34 | 1 | gold count (low nibble) and silver count (high nibble) |
| +35 | 1 | bronze count (low nibble) |

The 18 country codes are USA FRA GBR URS CAN MEX JPN HOL **EPX** FRG AUT ITA ESP DEN AUS NOR IRL BRA (`CODE 19:0x03ea`).

- **Number of attempts** (`A5-517`, `CODE 5:0x0296-0x02c0`): the Pascal set at `CODE 5:0x02d2` gives **3 attempts** to Hot Dog, Ski Jump and Bobsled, and **1** to Biathlon, Figure Skating and Free Skating.
- Turn order is round-robin: player 1..n, then the next round (`CODE 4:0x09a2-0x09d0`).
- **Best attempt counts.** `BeginTurn` (`CODE 4:0x0e48`) runs as follows:
  - In round 1 it sets `best` to 0 for higher-is-better events, or to `0x00633B09` (99:59.9) for time events.
  - In later rounds it keeps whichever of `best` and the previous attempt is better (`CODE 4:0x0e92-0x0ebe`).
  - It then clears `+4`.
  - After the last round, CODE 21:0x0040-0x0090 merges `best` into `+4` in the same way.
  - Bobsled is therefore decided by the **fastest** of 3 runs, not the sum.
- "Higher is better" is the Pascal set {8, 10, 11, 12} = Hot Dog, Figure, Ski Jump, Free (set byte 0x1D at `CODE 4:0x0fc4` and `CODE 21:0x01b6`). Biathlon and Bobsled are lower-is-better times.
- **Start of each attempt:** `WaitForStart` (`CODE 4:0x0fc6`) blinks the status bar every 40 ticks until any mouseDown or keyDown. It only peeks at the event (`OSEventAvail`), so the event stays queued and the event code reads it later (this matters in Hot Dog, §1).
- **Abort:** Cmd-. sets `A5-509` and aborts the event. Each event checks for it in its own event read (e.g. `CODE 10:0x007e`, `CODE 14:0x0240`, `CODE 8:0x0a80`).

### Score encoding and display (`FormatScore`, CODE 4:0x03ee)

| event | stored in +4 | shown as |
|---|---|---|
| Hot Dog, Figure, Free | judges' average in the low byte (0..100 or 0..58) | `x.y` (byte/10 "." byte mod 10), e.g. 9.6 or 5.8 |
| Ski Jump | points in tenths in the low word | `ddd.d` |
| Biathlon, Bobsled | packed time `00 MM SS t` | `M:SS.t` |
| state 14 (standings) | medal points in the low byte | integer |

### Mouse "joystick" (CODE 10), used by Biathlon (ski strokes) and Ski Jump (flight balance)
`ReadMouseStick` (CODE 10:0x0064, reconstructed in [source/MouseStick.pas](source/MouseStick.pas)) works as follows:
- It reads the mouse relative to the screen centre (h=256, v=170).
- If |dx| or |dy| > 32 px, it returns a direction: 1 up, 2 down, 3 right, 4 left. The axis is the larger of the two; ties go to vertical (`CODE 10:0x00e2-0x0114`).
- It then re-centres the cursor by writing the low-memory mouse variables (`CODE 4:0x086c`).
- It is **edge-triggered**: a direction is reported only if it differs from the last one reported (`A5-1169`, `CODE 10:0x0116`). Moving the same way twice does nothing, so a "stroke" is a change of direction.
- While the button is down it returns 0 (`CODE 10:0x012a`).
- `PinMouse(h,v)` (CODE 10:0x0000) confines the cursor to centre ± (h,v) through CrsrPin (`CODE 4:0x085a`).

Randomness: `randSeed` is seeded once from `TickCount XOR 0x1D872B41` (`CODE 1:0x0028`). The only `_Random` calls affecting results are in the judges' routine CODE 9; Bobsled and Opening use it for visual effects only. Biathlon and Bobsled results also depend on how fast the machine draws (§2, §5).

---

## 1. Hot Dog, freestyle aerials (CODE 14)

A Lisa Pascal reconstruction of the whole segment is in [source/HotDog.pas](source/HotDog.pas).

Entry points: setup `CODE 14:0x0000` (overlay `HotDog`, `HotDog.pic`), run `CODE 14:0x075c`, teardown `CODE 14:0x003c`. There are **3 jumps** per player and the best one counts (see §0).

### Flow
- `0x053c` per-jump init:
  - creates the skier actor (VEIN/ANIN 300, start animation 9 = in-run);
  - clears the phase `A5-940`, the stunt state (`A5-938` current stunt, `A5-937` queued stunt, `A5-936` release state) and the deduction accumulator `A5-942`;
  - clears the per-stunt counters `A5-937[3..8]`;
  - sets `SysEvtMask` to 26 (mouseDown, keyDown, keyUp), which **enables key-up events** (`0x059a`).
- `0x05a8` play loop. Phase 0 calls `WaitForStart`, then phase=1 and sound 8. Each loop runs `DrawFrame` (`0x0054`), `ReadKeys` (`0x0214`) and `StepStunt` (`0x033a`). The jump ends once `DrawFrame` has returned true 7 times (`0x05ce`, `0x05fe`: count > 6). `DrawFrame` returns `Move` result bit 0x20 from its X-only call (`0x0110-0x0132`): the skier's X position is clamped at VEIN 300's X pmax = 470. At a constant 5 px per frame from x = 0 that is every moved frame from the 95th on, so the run ends after the skier has spent 7 frames held at the right edge of the screen, after the landing or crash.
- **Phases** (`A5-940`):
  - 1–3: in-run and kicker. The phase advances each time `CODE 6:0x029e` (LIMT ground trigger) enters a new floor segment (`0x013c-0x0170`): phase 2 at x > 28, phase 3 at x > 70, phase 4 at x > 80 (LIMT 300 points (0,79) (28,95) (70,95) (80,220) (525,320)). On reaching phase 3 the vertical velocity is set to **−5.0 px/frame**: the launch (`0x015e-0x016e`).
  - **4: airborne.**
  - 5: clean landing.
  - 6: crash.
- Motion: VEIN 300. Horizontal speed is constant at 5.0 px per drawn frame. The vertical speed starts at +2.0, gravity is +0.25 px/frame², and the vertical speed is limited to ±8.
- **Frames, not ticks.** `DrawFrame` moves the skier at most once per tick (`nextFrameTick := tick + 1`, `0x78`, and only when no page flip is pending), so movement runs at 60 frames/s at most, slower if drawing takes longer. The stunt animations run on real ticks.
- **The flight is always the same:** airborne from moved frame 17 (x = 85) to touchdown at frame 80 (x = 400), **63 moved frames**, about 1.05 s at 60 frames/s. The apex is at frame 34 (x = 170).

### Controls (keyboard; only while airborne, phase 4, `0x021a`)
`GetOSEvent(mask 26)` (`0x0230`):

| key | stunt | ASer (via ANIN 300) | kind (pose or somersault from the scoring code, `0x0692`; the pose descriptions are read from the sprites) |
|---|---|---|---|
| Q | 3 | 303 | held pose, e.g. spread eagle |
| Z | 4 | 304 | held pose |
| C | 5 | 303 (same series as Q) | held pose |
| E | 6 | 306 | held pose / twist |
| D | 7 | 307 | **somersault** (rotation frames 4→7, loops) |
| A | 8 | 308 | **somersault**, the other direction (frames 9→5, loops) |

Key details:
- Keys are case-insensitive (`char & 0x5F`, `0x0272`). The mapping is at `0x02d2-0x0324`.
- Any other key cancels the queued stunt.
- A key-down only **queues** the stunt (`A5-937`). It starts when the current animation reaches its end (`0x038e-0x03fc`). When it starts, the stunt's counter `A5-937[n]` is incremented (`0x0400-0x0422`), and a sound plays: Q/C → 4, D/A → 5, Z/E → 2 (`0x03ba-0x03f4`).
- **A later key-down replaces the queued stunt** (`0x02d2-0x0324`). A second stunt key must be pressed after the first stunt has started (its sound).
- **Keys pressed before take-off wait in the queue** and are read once the skier is airborne. So does the click or key that started the run, because `WaitForStart` only peeks (`OSEventAvail`, CODE 4:0x102a). A stunt key used to start the run and released on the in-run therefore becomes a bad release (−14) in the air. For the same reason Cmd-. is only noticed while airborne.
- **Holding and releasing the key matters.** Each stunt series has a hold/loop marker (a negative ASer byte, e.g. `fe` in 303 and `fa` in 307/308). `StepStunt` (`0x0432-0x04f6`) handles the marker like this:
  - `A5-939` = "the next entry is the marker", which is the release window: the single animation step before the marker, **10 ticks** for every stunt (`0x04d2-0x04e2`). Counted from the stunt's sound, the windows are E 25–35, Q/C/Z 22–32, D 30–40 and A 37–47 ticks; the first safe landing frame comes at E 39, Z 40, Q/C 44, D 50, A 53. A held somersault adds 30 ticks per extra loop.
  - **Key still held** (`A5-936`=0) at the marker: the series jumps back, which holds the pose or does another rotation.
    - For somersaults (7, 8) every loop **increments the stunt counter again**, so each extra rotation counts as another stunt (`0x047a-0x0496`).
    - For poses (3–6) the state becomes 3 ("over-held").
  - **Key released during the window** (`A5-936`=0 and `A5-939`=1 at key-up): state 2. The series continues cleanly past the marker (`0x02b6`, `0x04aa-0x04bc`).
  - **Key released at any other time**, i.e. too early (a tap) or after a pose was over-held: state 1, **−14 points**, plus a 10-tick stumble frame (`A5-942 -= 14`, `0x02be-0x02cc`). Sound 3 plays when the series passes the marker (`0x04c2`).
- Only a key-up of one of the six stunt keys counts as a release: the Pascal set `['A','C','D','E','Q','Z']` at `0x032e` (tested at `0x028a`). Any other key-up is ignored. The key does not have to match the stunt in progress.

### Landing and crash
When the vertical motion reaches its lower (slope) limit while phase = 4 (motion flag bit 1, `0x0172-0x01a0`):
- **clean landing** if the current animation frame is **frame 0** (the upright pose): ASer data byte at the cursor = 0 (`0x01a2-0x01c0`). Result: phase 5, sound 7, landing animation 10;
- **crash** otherwise, i.e. you landed while a stunt was still in progress: phase 6, sound 9, crash animation 1 or 2 (2 if the last stunt was a somersault; ANIN entries 1/2 are both ASer 301) (`0x01d4-0x0206`).

### Scoring (`0x0614`)
- A crash (phase 6) scores **0** (`0x0626`, `0x0712`).
- Otherwise (sound 6), count over stunts 3..8:
  - `total` = number of stunts performed (including extra somersault rotations);
  - `flips` = count of stunts 7 and 8;
  - `poses` = count of stunts 3–6;
  - `kinds` = number of distinct stunt types minus 1.

| performance | base |
|---|---|
| no stunt | 0 |
| exactly 1 pose | 62 |
| exactly 1 somersault | 72 |
| ≥2 stunts, both poses and somersaults | 100 |
| ≥2 stunts, several kinds, flips ≥ 2 | 100 |
| ≥2 stunts, several kinds (all poses) | 96 |
| ≥2 of one kind, somersaults (flips ≥ 2) | 92 |
| ≥2 of one kind, poses | 87 |

(`0x0692-0x06e0`)

- `score = clamp(base + deductions, 0, 100)`, where the deductions are −14 per bad release (`0x06e2-0x0700`).
- Then `JudgeScore(score, y=20, max=100)` (CODE 9:0x002c, §6) returns the 8-judge average. It is stored in the low byte of `+4` (`0x0716-0x0740`) and shown as `x.y`. 100 is "10.0".
- A cheer (sound 6) plays if the final score (after deductions and clamping) is ≥ 90 (`0x0744` compares `A5-942`).

Two different clean stunts including at least one somersault give 100, and then all judges give exactly 10.0, because judges never exceed `max` (§6). But the flight is fixed at 63 moved frames, and the fastest 100 (D then E) needs 91 ticks from the first stunt's sound. **At 60 frames/s only one stunt fits**, so the practical maximum there is a single clean somersault, base 72 (7.2–7.3). A D held for one extra rotation (base 92) needs 80 ticks; E then Z (96) needs 83. These only fit if the machine draws slower than about 47 or 41 frames/s. See [strategy.md](strategy.md).

---

## 2. Biathlon (CODE 15)

A Lisa Pascal reconstruction of the whole segment is in [source/Biathlon.pas](source/Biathlon.pas).

Entry points: setup `CODE 15:0x0` (state 9; loads overlay file "Biathlon" and resource `Sect` 400 into global `A5-942`), run `CODE 15:0xe54`, teardown `CODE 15:0x4a`. No `_Random` call in this segment, so the event is fully deterministic.

### Course (`Sect` 400 "B-map")
Layout: `int16 lastIndex` (0x1F = 31), then 32 `int16` section types. The run loop goes through screens `A5-902` = 0..lastIndex (`CODE 15:0xe7c-0xea0`). Each type selects a background picture and a VEIN/LIMT set (`CODE 15:0x864-0x8c6`, `0x912-0x956`):

| type | picture | meaning |
|---|---|---|
| 0 | Bflat.pic | flat |
| 1 | Bup.pic | uphill |
| 2 | Bdown.pic | downhill |
| 3 | Bshoot.pic | shooting range |

Sequence: `F D U F D U F S | D U F D U F S | D U F D U F S | D U F D U F S | D U F`. That is 32 screens with 4 shooting ranges, on screens 7, 14, 21 and 28. Decoded data: `extracted/events/biathlon_course.json` (decoder: `tools/decode_biathlon_sect.py`).
- Moving to the next screen: the skier reaches X = 512, the VEIN X pmax (the `Move` result bit 0x20 = x.pos clamped at pmax; `CODE 15:0x6d0-0x6f4`). x.vel is kept across skiing screens, **but every range stops the skier**: the saved speed is put into VEIN 403's [0,0] range and clamped on the first range frame (`0x98a`, `0x6dc`), so the screen after a range starts from 0. On the shooting screen (VEIN 403, x.vel range [0,0]) the bit cannot be set; that section ends through the shots.
- Finish: on the last screen, the skier's x position goes above 380 (`CODE 15:0xb70-0xb86`). A finish-line sprite is drawn at (333,183) on that screen (`CODE 15:0x8d4-0x90a`).

### Controls
- **Skiing:** the mouse acts as a joystick (CODE 10+0x64, called at `CODE 15:0xc3e`). Each time the stroke direction changes (up, down, left or right, more than 32 px from the screen centre), you get one ski stroke and `CODE 15:0xa3a` runs. The routine is edge-triggered, so repeating the same direction does nothing. In practice you wiggle the mouse left/right (or up/down).
- **Shooting:** the crosshair follows the mouse. At the start of a range the mouse is warped to (h=248, v=40) and the skiing confinement (±40 px) is **lifted**: `SetCrsrPin` restores the full-screen rectangle saved at start-up (`CODE 15:0x9e4-0x9f0`, `Setup.pas` 0x56). A mouse click (`GetOSEvent` mouseDown, `CODE 15:0xb22-0xb42`) fires a shot. Strokes are not read on a range (`0xc44`).
- **Holding the mouse button stops all strokes** (the mouse stick returns 0 while it is down, CODE 10:0x12c).
- Cmd-. aborts the event (global abort flag `A5-509`). It is only detected by the mouse stick, so it is ignored on a range (the next `FlushEvents` discards it).

### Skiing physics
The stride animation also runs **on its own**: `StepAnimation` advances it every 10 ticks on flat and uphill, and by the per-frame tick counts downhill (6/6/40) (`CODE 15:0xb62`). It **waits at each push point**: the frame before a negative push marker (`Animation.pas` StepAnimation 6:0x17a). A push takes 5 strokes on flat (ASer 400), 4 downhill (ASer 402) and 3 on the climb (ASer 401); the auto-stride reaches a push point every 40, 52 and 20 ticks.

Each stroke (`CODE 15:0xa3a`):
1. Raises the pulse and advances the stride by one series step.
2. When the animation hits a "push" marker frame (a negative ASer entry), the accumulated push power `A5-886` is added to the skier's velocity `A5-412`. A stroke sound (5) plays and the power resets to 0 (`CODE 15:0xaae-0xb02`).

Push power builds up on every drawn frame while the *next* stride frame is the push frame: it grows by `inc` per frame up to `cap` (`CODE 15:0x7a4-0x810`). Every stroke spends or discards it (`CODE 15:0xb02`). The design was clearly a rhythm element (on flat ground full power would need about 13 frames before the push stroke), but the fields are 16-bit INTEGERs and the cap test is **signed** (`CODE 15:0x80a`, `ble`). The caps 0xA100 and 0xF100 are negative as INTEGERs, so the first frame of build-up already goes past the cap and the power jumps straight to it. In practice a push gives either nothing (no frame was drawn at the push point before the stroke) or the full cap (see [original_bugs.md](original_bugs.md) 1.5). Per-terrain values come from `CODE 15:0x574`, with drag taken from VEIN +0:

| terrain | inc/frame | cap | frames to full power (intended → actual) | drag (VEIN +0) |
|---|---|---|---|---|
| flat | 0x0C00 | 0xA100 (≈0.63) | ≈13.4 → 1 | −0x300 |
| uphill (climb) | 0xA000 | 0xA100 | ≈1 → 2 (0xA000 after one frame; the second wraps past 0x7FFF and is capped) | flat −0x300 until x > 256, then −0x1000, set by `0x5a6` once the climb starts |
| downhill | 0x1F00 | 0xF100 (≈0.94) | ≈7.8 → 1 | −0x200 |
| shooting | 0 | 0 | – | – |

Notes on the table:
- Velocity is 16.16 fixed-point, in pixels per drawn frame (MoveActor adds it once per frame). Frames are capped at one per tick by the page-flip flag (`CODE 15:0x5e2`), so the real-time speed depends on the machine.
- Uphill screens call `InitActor(401, 400, 0)`: LIMT 401 with the **flat** VEIN 400 (VEIN 401 is never loaded), and y.pos 254 (`CODE 15:0x912-0x92e`). They switch to the uphill push values, drag −0x1000 and the climbing stride (animation 1) when the skier enters LIMT 401's second segment at x > 256 (`0x6fe-0x72a`).
- Slopes do not pull the skier: downhill only has less drag and a bigger push. The y motion is cosmetic.
- Maximum velocity is 6.0 (VEIN +0x0C = 0x60000). The speed bar shows `min(v, vmax) >> 12` pixels, so at most 96 px (`CODE 15:0x204-0x234`, `0x392-0x3ae`).

### Pulse (heart rate)
`A5-892` stores 32 × bpm:
- Starts at 1920 (60 bpm) (`CODE 15:0x820`).
- Each stroke: `pulse += (4480 − pulse) >> 5` (`CODE 15:0xa42-0xa58`). The step becomes 0 once the gap is below 32, so the pulse stops at 4449, **139 bpm**.
- Each frame: `pulse −= 1`, with a floor of 1920 (`CODE 15:0x73e-0x754`). Recovering fully from 140 bpm takes about 2560 frames (about 43 s at 60 Hz).
- Heartbeats are scheduled every `115200 / pulse` ticks, i.e. 3600/bpm (`CODE 15:0x756-0x772`). On the range, every beat plays sound 1.
- The displayed "Pulse" value is `pulse >> 5` (`CODE 15:0x1e2`).

Pulse does **not** affect ski speed. It only affects aiming.

### Shooting
On a shooting screen, the targets bitmask `A5-856` gets 5 targets standing and the per-range shot counter `A5-900` is reset to 0 (`CODE 15:0x9ae-0x9de`).

- **Aim sway:** the crosshair is at (mouse h, mouse v + drift). The drift is the sight sprite's y offset (`A5-372`, `CODE 15:0x672-0x692`):
  - Every loop iteration, the drift speed `A5-384` is set to `pulse² × (1/128 + 1/256 + 1/512)` = `pulse² × 7/512` (`CODE 15:0xc10-0xc38`). That is ≈0.77 px/frame at 60 bpm and ≈4.2 px/frame at 140 bpm in 16.16 units.
  - The drift grows by the drift speed every frame and is **clamped to 0..120 px** (VEIN 403, Y pmin 0 / pmax 120).
  - The drift is reset to 0 on every heartbeat (`CODE 15:0x798`). Between beats the sight slides down about 0.77 × bpm px (46 px at 60 bpm, 107 px at 139).
  - Because each shot pushes the next beat back by 60 ticks (below), at a pulse above about 97 bpm the sight drifts to the 120 px clamp after a shot and **stays there**. With the mouse at the top of the screen (v 0–6) the parked sight is inside the targets' 113–126 band; see [strategy.md](strategy.md).
- **Firing** (`CODE 15:0x4f8`):
  - Plays sound 4.
  - Pushes the next heartbeat back to now+60 ticks.
  - Increments the shots fired at this range, and decrements the "Shots" counter `A5-898` (starts at 20 = 4 ranges × 5).
- **Hit test** (`CODE 15:0x40a`):
  - The crosshair v must satisfy 112 < v < 127.
  - It must also fall inside the rectangle of a standing target. Target k (k = 0..4) covers h = 206+17k .. 220+17k and v 113..126 (PtInRect is half-open), so the effective box is 15 × 14 px. The hit point is the sight's centre (SPat 430 anchor −18,−16).
  - A hit knocks the target down (it is painted black), and "Hit" `A5-894` += 1. Otherwise "Miss" `A5-896` += 1, **including a shot at a target already down** (`CODE 15:0x526-0x55a`).
- **Leaving the range:** you leave after exactly 5 shots (`CODE 15:0x55e`), so every range uses 5 rounds.

The status line shows Speed / Time / Hit / Miss / Shots / Pulse (`CODE 15:0x31a-0x386`; numbers at `0x19e`). The time is redrawn every tenth of a second, the speed bar only once a second (when the tenths wrap, and not on the range) and the pulse every 8 tenths (`CODE 15:0xbb0-0xc04`).

### Timing and scoring
- **Race clock:** a per-player record at `A5-842 + 36·player`, field +4 (bytes +1 minutes, +2 seconds, +3 tenths). It advances 1/10 s every 6 ticks during the whole run, including time spent on the ranges (`CODE 15:0xb88-0xbf6`), but **not while a screen loads**: after each load the clock reference restarts (`nextFrameTick := TickCount + 6`, `CODE 15:0xe70`).
- **Result window** (`CODE 15:0xc60`, title "Biathlon Score"):
  - "Total Time: m:ss.t"
  - "*n* Missed x 5" with "+50·n" tenths
  - "Total", where the final time is computed as the clock plus **5 s per miss**, adding 5 to the seconds once per miss with carry (`CODE 15:0xda4-0xde2`)
- The final time stays in the player record. Lower is better; medal ranking is in the shared scoring code.
- The run loop is `CODE 15:0xe54-0xeae`. After the finish, CODE 4+0x956 moves on to the next player.

Not found: no difficulty settings, no randomness and no cheat or debug code in CODE 15. The result is deterministic given the inputs, but depends on how fast the machine draws.

---

## 3. Figure Skating and Free Skating (CODE 7)

A Lisa Pascal reconstruction of the whole segment, under the developer's own procedure names, is in [source/FigureSkating.pas](source/FigureSkating.pas).

Both events run from the same segment. Event state byte `a5@(-508)` is 10 for Figure Skating and 12 for Free Skating. The segment keeps its MacsBug procedure names (an 8-character name follows each routine; the first byte has bit 7 set). Those names are used below.

The MacsBug names below are the developer's original symbols; Ghidra uses the descriptive names in the last column and keeps each original as a secondary label. The prose in this section uses the original names.

| Address | Name | Role | Ghidra name |
|---|---|---|---|
| CODE 7:0x0000 | UNOFFS | converts a 16-bit offset into a pointer at `0x24 + offset` (all move-table links use this) | `SkateResolveMoveOffset` |
| CODE 7:0x0024–0x059d | — | **move graph data**: records, frame lists and transition lists (decoded below) | `skateMoveGraph` |
| CODE 7:0x059e | ISKATE | event setup (jump-table entry A5+714) | `SkateInit` |
| CODE 7:0x0660 | SHOWTIME | draws the clock box | `SkateDrawClock` |
| CODE 7:0x06d2 | PREACTION | per-performance initialisation | `SkateSetupRun` |
| CODE 7:0x07be | FINSKATE | releases resources | `SkateCleanup` |
| CODE 7:0x0812 | SHOWMAN | scrolls the rink, draws the skater, steps the vertical-motion (VEIN) object | `SkateDrawFrame` |
| CODE 7:0x0ab8 | CALCJEND | picks the jump landing | `SkateChooseJumpLanding` |
| CODE 7:0x0b4c | PROCJUMP | registers the "land" key press while airborne | `SkateLatchLandPress` |
| CODE 7:0x0ba0 | CHECKJ0 | looks up an input in the current move's transition list | `SkateApplyTransition` |
| CODE 7:0x0c4c | GETJOY | keyboard "joystick" | `SkateReadKeys` |
| CODE 7:0x0d56 | CHECKJOY | input dispatcher | `SkateHandleInput` |
| CODE 7:0x0dd0 | SETPTRS | enters a move record and applies its side effects | `SkateEnterMove` |
| CODE 7:0x0f7e | SEQUENCE | frame sequencer | `SkateAdvanceFrame` |
| CODE 7:0x1064 | SCORING | computes the judges' base value | `SkateScore` |
| CODE 7:0x11fa | DOTIMER | countdown clock | `SkateUpdateClock` |
| CODE 7:0x1292 | ACTIONLOOP | main loop | `SkatePlayRun` |
| CODE 7:0x12dc | TSKATE | event run (A5+722) | `SkateMain` |

### Setup and flow
- ISKATE (CODE 7:0x59e) loads `Skate.pic` and sound 600 through CODE 5+0x1a6. For Free Skating (state 12) it releases the music handle `a5@(-334)` and loads **SndT 601** instead (CODE 7:0x5b4–0x5d6), so the two events have different music. It StuffHexes the jump-timing table into `a5@(-860)` (CODE 7:0x5f0) and preloads VEIN 600, 603, 606, 609 and 612 (CODE 7:0x5fa–0x616). The VEIN resources are vertical-motion profiles: 600 is flat, the others are jump arcs.
- TSKATE (CODE 7:0x12dc) sets `SysEvtMask` (0x144) to 30 (the `SetEventMask` inline) at the start of every turn, i.e. mouseDown, mouseUp, keyDown and keyUp. This turns on **key-up events and turns off auto-repeat**. Each player then runs: CODE 4+0xe48, PREACTION, ACTIONLOOP, SCORING, then CODE 4+0x956 (end of turn). The loop repeats until `a5@(-509)` (abort/finished) is set.
- PREACTION (CODE 7:0x6d2):
  - clears the element list `a5@(-900)` (40 bytes) and all counters;
  - starts on record 0x24 (standing pose);
  - starts the clock `a5@(-918)` = {min, sec, tenths} at **1:00.0 for Figure** and **2:00.0 for Free** (CODE 7:0x76c–0x77c).
- ACTIONLOOP (CODE 7:0x1292) repeats SHOWMAN → DOTIMER → CHECKJOY → SEQUENCE. It exits when time is up (`a5@(-847)`) and `TickCount > a5@(-812)`, or on abort (CODE 7:0x12a6–0x12cc).

### Controls (keyboard only; the mouse is ignored)
GETJOY (CODE 7:0xc4c) calls `GetNextEvent(mask 30)`.
- **Cmd-.** sets the abort flag `a5@(-509)` (CODE 7:0xc78–0xc8e).
- **keyUp** clears the "pressed" bit 0x10 of `a5@(-852)` (CODE 7:0xcae).
- **keyDown** maps upper- or lower-case letters to 4-bit joystick directions, with up=1, down=2, left=4, right=8 (CODE 7:0xcc2–0xd34):

```
 Q=5 (up-left)    W=1 (up)     E=9 (up-right)
 A=4 (left)       S=4 (left!)  D=8 (right)
 Z=6 (down-left)  X=2 (down)   C=10 (down-right)
```

`S` maps to 4, the same as `A`. This may be a bug, or it may be meant as a "centre" key; that is a guess. The stored value is `dir|0x10`.

CHECKJOY (CODE 7:0xd56) acts **only on a new press**: the previous state was released and the current state is pressed (`a5@(-851)` vs `a5@(-852)`). Because only one key state is kept, there is **no rollover**: a second key pressed while the first is still held is not a new press. Release each key before pressing the next. It then calls CHECKJ0(dir). There are two exceptions:
- While a jump is in the air (category `a5@(-905)` is 3–6), key presses go to PROCJUMP instead.
- After time is up (`a5@(-847)`), the pseudo-input **15** is fed every frame (CODE 7:0xd7a–0xd84).

### Move-graph format (data at CODE 7:0x24–0x59d; decoded by `tools/skate_moves.py`; offsets relative to 0x24)
**Record (14 bytes), read by SETPTRS at CODE 7:0xdd0–0xf66:**

| Bytes | Meaning |
|---|---|
| w0 | offset of the frame list: pairs of (sprite index, duration in ticks), ending with 0xFF |
| w2 | offset of the transition list |
| b4 | VEIN motion to start, `600+b4` (jump arc). Only starts when the motion object is idle |
| b5 | target scroll speed → `a5@(-909)` |
| b6 | element category. If non-zero: `a5@(-905)=b6` and the counter of elements started (`a5@(-904)`) is incremented (CODE 7:0xe0c–0xe20) |
| b7 | penalty: 1 → falls `a5@(-907)`++, 2 → stumbles `a5@(-906)`++ (CODE 7:0xe24–0xe48) |
| b8 | action 0–5 (jump table at CODE 7:0xe68), listed below |
| b9 | required repeat count → `a5@(-912)` |
| w10 | next record (queued) |
| b12 | start frame in the next record (−1 means "call CALCJEND") |

**Actions (b8):**
- 0: clear the revolution counter `a5@(-910)` and the air timers `a5@(-902)`/`a5@(-903)`.
- 1: `a5@(-910)++` (counts spin revolutions or jump air loops).
- 2: element completed. Its category is appended to the list `a5@(-900)`. For spins (categories 1, 2, 7) the exit is clean only if **`a5@(-910)==7`**; otherwise the move is redirected to a stumble exit (record 0x3ea or 0x4ae, penalty 2) (CODE 7:0xe94–0xefa). The exit is chosen by the parity of the category, which crosses the animations: the sit spin (2) gets the camel-spin unwind and the camel spin (1) the sit-spin unwind (docs/original_bugs.md 1.6).
- 3: element cancelled (fall): `a5@(-904)--`.
- 4: spin combination: category becomes 7 and `a5@(-910)=1`.
- 5: final pose; the event ends 30 ticks later (`a5@(-812)=Tick+30`, CODE 7:0xf26).

**Transition entry (8 bytes), read by CHECKJ0 at CODE 7:0xba0:**
- Fields: `dir`, `minFrame`, `maxFrame` (exclusive), `q`, `w target`, `startFrame`.
- The entry matches when `dir` equals the input and `minFrame ≤ current frame < maxFrame`.
- If `q == -1` the switch is immediate. Otherwise the target is queued and taken when the frame sequencer finishes frame `q` (`a5@(-908)`), which need not be the last frame of the stride or revolution.
- **Lockout:** CHECKJ0 keeps its search cursor in the transition list. A key with no matching entry leaves the cursor at the end of the list, and **every later key is ignored** until the move's frame list restarts (`0xc30`). Keys that do this: D while skating forward, A/S while skating backward, W in the sit spin.

The **frame within the skating stride when you press** decides between a clean take-off and a "wobbly" one (the wobbly variant inserts a 30-tick flailing frame and has penalty 2).

**SEQUENCE (CODE 7:0xf7e):**
- Advances one frame when `TickCount ≥ a5@(-338)`. The next deadline is `Tick + duration` (CODE 7:0x1038–0x104e).
- At the end of a list or at the queue frame:
  - if `revolutions == required`: spins (categories 1, 2, 7) are forced to take input 5 (CODE 7:0xfcc–0x1004). In both spin loops input 5 leads to a **fall**, so spinning 8 revolutions makes you fall.
  - otherwise it enters the queued or next record. A start frame below 0 runs CALCJEND (CODE 7:0x1010–0x1030).

**Sprite indices** go through SPIN 600: index 0 → SPat 657, 1–5 → 638–642, 6–0xC → 670–676, 0xD.. → 623.., 0x1B–0x28 → 602–615, 0x29/0x2A → 600/601, 0x2B–0x2E → 619–622, 0x2F–0x38 → 650–659, 0x39–0x3B → 616–618.

### Moves (decoded graph)
Move names are guesses from the sprites. The categories and their codes are certain.

| State / record | Keys | Result |
|---|---|---|
| Forward skating (0x40; strides 609–614, speed 7) | A/S (left) | 3-turn to backward (0xfe → 0x1a0) |
| | **E** (up-right) | forward-take-off jump, cat 4: 1¾ turns in the air, VEIN 609. *Guess: Axel* |
| | **C** (down-right) | forward-take-off jump, cat 6: 2¾ turns, VEIN 612. *Guess: double Axel* |
| | W, X, Q, Z | immediate fall (0xea) |
| | time up (15) | final kneeling pose (0x1aa, action 5) |
| Backward skating (0x1c4; 602–608, speed 8) | D (right) | turn back to forward (0x2be) |
| | **W** (up) | cat 1 spin. *Guess: Camel spin*; sprites 626–629 |
| | **X** (down) | cat 2 spin. *Guess: Sit spin*; sprites 633–636 |
| | **Q** (up-left) | backward-take-off jump, cat 3: 1¾ turns, VEIN 603 |
| | **Z** (down-left) | backward-take-off jump, cat 5: 2¾ turns, VEIN 606 |
| | E, C | fall (0x104) |
| | time up (15) | **fall** (0x104), so be skating forward when the clock runs out |
| Camel-spin loop (0x374, 4 frames per revolution) | A/S | exit (0x404, action 2) |
| | X | change to the sit spin = **combination, cat 7** (0x41c, action 4) |
| | any other key | fall |
| Sit-spin loop (0x454) | A/S | exit (0x4c8, action 2) |
| | X, Q, E, Z, C | fall (0x104) |
| | D | queued fall |
| | W | no entry: **lockout** (see above). Pressed in the 8th revolution it can leave the skater spinning until the grace period ends |

Spin rules:
- The exit is queued and takes effect at the end of the current revolution.
- Exiting at the end of the 7th counted revolution is clean. Exiting at any other count gives a stumble (penalty 2).
- Reaching 8 revolutions is a fall.
- The combination restarts the count at 2 when you enter the sit spin.

### Jumps (PROCJUMP CODE 7:0xb4c, CALCJEND CODE 7:0xab8)
- `a5@(-902)` counts ticks while the VEIN motion object is active (SHOWMAN CODE 7:0xa46–0xaa0) and is reset at take-off (action 0).
- During the air loop (after the first air record, `a5@(-910) ≠ 0`), the **first new key press** stores the elapsed ticks in `a5@(-903)`.
- When the air frames run out, CALCJEND decides the landing:
  - no press → record 0x524, followed by a **fall** (0x104, penalty 1);
  - press at a time **≥ threshold** → clean landing (0x578 / 0x54a, action 2);
  - press **earlier** than the threshold → stumbled landing (0x586 / 0x536, penalty 2).
- Thresholds in ticks, from `a5@(-860)` (CODE 7:0x63a): cat 3 = 92 (0x5C), cat 4 = 122 (0x7A), cat 5 = 80 (0x50), cat 6 = 116 (0x74).

The air loops are fixed frame lists (decoded by `tools/skate_moves.py`): the single jumps loop 7 frames of 13 ticks, the double jumps 11 frames of 7–8 ticks. The clean window is from the threshold to the end of the loop:

| Jump | Threshold | Air loop | Clean window at 60 frames/s |
|---|---|---|---|
| cat 3, Q backward single | 92 | 91 ticks | **none** |
| cat 4, E forward single | 122 | 121 ticks | **none** |
| cat 5, Z backward double | 80 | 83 ticks | ticks 80–83 |
| cat 6, C forward double | 116 | 113 ticks | **none** |

So at a steady 60 Hz only the backward double jump can land clean; the other three always stumble if a key is pressed. Each tick the loop runs late lengthens the air time, so on a slower machine they may become landable.

### Speed and display
SHOWMAN (CODE 7:0x812–0x87e) changes the scroll speed `a5@(-848)`:
- it **doubles** (minimum 1) until it reaches the record's target speed;
- it **halves** when the target is 0 (spins and falls);
- the background strips are shifted by that many pixels each frame with CopyBits.

### Timer (DOTIMER CODE 7:0x11fa)
- Ticks down in tenths of a second every 6 ticks (`a5@(-938)+=6`) and redraws the clock.
- When the clock passes 0:00.0 it sets `a5@(-847)=1` and `a5@(-812)=Tick+600`, i.e. a 10-second grace period to end the performance. The final pose shortens this to 30 ticks. Counted from the start, time is up after 3606 ticks (Figure) or 7206 ticks (Free).
- Speed (above) only scrolls the background; it plays no part in jumps or scoring.
- Cmd-. ends the programme with a score of 0.

### Scoring (SCORING CODE 7:0x1064)
- The element list `a5@(-900)[0..n-1]` holds completed elements; n = `a5@(-904)`.
- Per-category point tables (index = category 0..7) are StuffHexed from:
  - CODE 7:0x11e8, **Figure**: `00 07 07 06 06 0B 0B 0C`, i.e. spin 7, spin 7, back jump 6, forward jump 6, back 2¾ jump 11, forward 2¾ jump 11, combination 12;
  - CODE 7:0x11d6, **Free**: `00 03 03 02 02 04 04 05`.

**Figure Skating (state 10, CODE 7:0x10c4–0x1118):**
- base = sum of the table value for each **distinct** category performed (each element counts once);
- then −2 per stumble and −7 per fall;
- then capped at **60**.

All seven elements give exactly 7+7+6+6+11+11+12 = **60**. But see the floor rule below: any 15 elements also give 60.

**Free Skating (state 12, CODE 7:0x111a–0x118a):**
- each category scores up to **3 times**, at the Free value;
- then −2 per stumble and −5 per fall;
- then capped at `60 − stumbles/2 − 2·falls` (with a floor of 0).

One full set is worth 23, so three of each give 69 before the cap. Variety and repetition are rewarded over 2 minutes.

**Floor rule in both events (CODE 7:0x1196):** `base = max(base, k·n)`, with k = 4 for Figure and 2 for Free. n is the count of elements started, minus falls that happen *during* an element (action 3); a stumble keeps the element. The instruction is `cmp d7,d6; ble; move d6,d7`, and it comes **after** the cap (`0x118c`), so the floor overrides the cap and the deductions ([original_bugs.md](original_bugs.md) 1.3). Any **15 elements in Figure** (4·15 = 60) or **29 in Free** (2·29 = 58) therefore give a certain 5.8, however badly they were landed. See [strategy.md](strategy.md).

**Judges and result:**
- The base goes to **CODE 9+0x2c** (JudgeScore, called with base, y=286 and max=58; CODE 7:0x119c–0x11a8). Each of the 8 judges scores:
  - `base + (Random>>5 & 3) − 1` (i.e. −1..+2) when 0 < base < 58;
  - 58 when base ≥ 58;
  - 0 when base ≤ 0;
  - all clamped to 0..58.
- The result is the rounded average `(Σ+4) div 8`, displayed as tenths (maximum **5.8**). This is stored in the player record byte `a5@(-842) + player*36 + 7` (CODE 7:0x11b0–0x11be).
- The only randomness is the judges' noise (in CODE 9). CODE 7 itself has no `_Random`.

### Misc
- There are no cheat or debug paths in CODE 7.
- The 40-byte element list and the 8-bit counters have no bounds checks. With more than 40 elements the list overflows into neighbouring skating globals. That is reachable in Free Skating: a backward double jump takes at most about 167 ticks, so 2 minutes hold over 40 ([original_bugs.md](original_bugs.md) 2.4).

---

## 4. Ski Jump (CODE 17)

A Lisa Pascal reconstruction of the whole segment is in [source/SkiJump.pas](source/SkiJump.pas).

Entry points: setup `CODE 17:0x0000` (state 11; loads overlay file `SkiJump`, sprite set 700, allocates two scratch handles `a5@(-438)[0..1]`), run `CODE 17:0x0b2c`, teardown `CODE 17:0x0058`.
Jumps per competitor: **3** (Ski Jump is in the "3 rounds" set {Hot Dog, Ski Jump, Bobsled} at `CODE 5:0x2b8`). At the start of every attempt `CODE 4:0xe48` clears the attempt score (`record+4`). From round 2 onward it copies the previous attempt into `record+0` when that attempt beats it (higher is better here), so the event result is the **best of the 3 jumps** (`CODE 4:0xe92-0xebe`). The player record is 36 bytes at `a5@(-842) + 36*player`.

### Main loop and phases
`CODE 17:0x0b34` runs one attempt: per-attempt init (`0x0296`), draw, then the `0x08fa` loop, scoring (`0x0936`), and next player (`CODE 4:0x956`). This repeats until the abort or done flag `a5@(-509)` is set.
`0x08fa` loops once per displayed frame. The draw routine `0x0088` spins on the VBL page-flip flag `a5@(-1149)`, so the game runs at most 60 fps and slower when drawing takes longer. Each frame the loop reads the mouse "joystick" (`CODE 10+0x64` → `a5@(-921)`, at `0x08ac`) and dispatches on the phase byte `a5@(-927)` (`0x08b4`, jump table at `0x08cc`):

| phase | handler | meaning |
|---|---|---|
| 0 | `0x03ba` | in-run on `SkiJump.pic` (screen 1) |
| 1 | `0x0448` | missed take-off (went past the lip) |
| 2 | `0x0426` | take-off and airborne on screen 1 |
| 3 | `0x075c` | flight on the close-up screen `SkiJump2.pic` |
| 4 | `0x0838` | good landing (run-out animation) |
| 6 | `0x0838` | crash landing |

Init `0x0296`: loads `SkiJump.pic` and sprite set 700 (`0x02c0`). It sets phase=0, screen=0 (`a5@(-928)`), distance accumulator `a5@(-934)=0`, flight speed word `a5@(-930..-929) = 0x3C00` (60.0 in 8.8 fixed point), wobble direction `a5@(-926)=4` (none), wobble amount `a5@(-924)=0`, worst-wobble-level `a5@(-923)=0` and **style = 20** (`a5@(-922)`, `0x02f2`).

### Controls
- **In-run and take-off: mouse button.** The skier slides down the in-run automatically; nothing the player does changes the in-run speed. In phase 0, when the skier sprite's x (`obj@-416 +16`) is between 379 and 425 and the button is down, the jump starts (`0x03dc-0x0418`): phase 2, sound 2, vertical acceleration `y.accel = 0x1E00` (0.117) and vertical velocity `y.vel = -0x1C000` (−1.75 px/frame). Once x passes 425 the button no longer counts: phase becomes 1 (missed take-off, `0x03ec`) and `x.accel = -0x2000` (−0.125) slows the skier.
  - Where in the window you press does not matter: no code reads the press position. The button is sampled as a level, so holding it from the start jumps at the first legal pixel.
- **Flight: mouse "joystick" (balance).** When the skier leaves screen 1 (`0x0088` returns true → `0x0918`), `0x030e` switches to `SkiJump2.pic` and sets phase 3. It also starts the flight clock `a5@(-812) = TickCount+180` (`0x037c`) and re-centres the mouse (`CODE 10+0x40`).
  - **Wobble (`0x0722`):** while the speed high byte is above 44, a wobble direction is drawn whenever none is active: `a5@(-926) = TickCount & 3` (pseudo-random; 0=up, 1=down, 2=right, 3=left, matching joystick direction−1). The wobble amount `a5@(-924)` then grows by 1 per frame, up to 124.
  - **Direction latch (`0x0464`):** a mouse flick (>32 px from centre) latches a direction in `a5@(-920)`. Flicking the opposite direction clears the latch and re-centres the mouse (`0x04a2-0x04b0`).
  - **Correction (`0x04c0`):** each frame with a latched direction d, the amount changes by **−3** if d is opposite the wobble (`(d-1) XOR wobble == 1`), by **+2** if d is the same as the wobble, and by 0 otherwise (`0x04f4-0x051c`). When the amount drops below 0 the jumper is balanced again (wobble cleared to 4, `0x0526`). An amount above 123 is set back to 120 (`0x0530`); this also catches the 124 that the wobble growth allows, but only on frames with a latched direction.
  - **Posture level (`0x055a`):** `a5@(-807) = 0` if the amount is below 15, else `(amount-15)/28 + 1` (1..4). The sprite frame is `base[dir] + level`, with base 0/8/4/12 for up/down/right/left. Frame 0 is the balanced pose. The same frame index goes to both the big close-up jumper (`a5@(-352)`, frames 800-817) and the small attitude icon at the top right (`a5@(-430)`, `0x5c8-0x5cc`). The **icon** shows 4 distinct levels per direction; the jumper's sprites show only 2, so the icon is the better guide.
  - The HUD also shows the latched mouse direction (icons 2000-2004, `0x01b4`).
- **Landing:** automatic. There is no landing button.

### Flight physics and distance (`0x05e0`, every phase-3 frame, plus once more at `0x095a`)
- While the speed high byte is above 28: `dist += speed` (`0x05f0`), then `speed -= drag`. Drag is **14** when balanced and **15 + 2·(level−1)** when wobbling, i.e. 15/17/19/21 (`0x064e-0x0666`).
- **Landing trigger (`0x075c`):** two nested tests, so **both** must hold: `TickCount ≥ flight start + 180` (3 s) **and** the speed high byte is 40 or below (`0x760`, `0x76e`).
  - The speed limit takes about 300 frames even balanced, longer than 3 s at 60 frames/s, so the speed condition always comes last. The jump length therefore depends only on how balanced the jumper stays, **not on the frame rate**; a slower machine only gives more real time to react.
- **Distance shown:** `D = ((dist >> 8) / 26)` in **tenths of a metre** (`0x0686-0x0692`, `0x09ce-0x09da`). It is printed with format 11, which is "XX.X" (`CODE 4:0x46e`). It is written to `record+6` and refreshed every 10 ticks (`0x066a-0x06f2`).
  - A jump balanced on every frame gives D = 677, "67.7 meters". Holding posture 1 whenever wobbles can start gives 64.1 m; no input at all (a crash) about 49.9 m.

### Landing and crash rule (`0x075c`)
- At the landing trigger, if the current posture frame `a5@(-344)` is **0** (balanced, wobble amount below 15):
  - **Good landing:** phase 4, animations 5 and 6, sound 3 (`0x0784-0x07c2`).
  - The attempt ends when the jumper runs off screen (`0x0926`).
- Otherwise (`0x07cc-0x081a`):
  - **Crash:** phase 6, animations 3 and 4, sound 4.
  - **Style −18** (floored at 0).
  - The attempt ends when the jumper's velocity `a5@(-412)` reaches 0 (`0x088a-0x0898`).
- **Missed take-off (phase 1, `0x0448`):** ends with sound 5 once the flag `a5@(-918)` is set. That flag is the "Y at its maximum" bit of the skier's move result (`0x0260`), i.e. the skier has dropped onto the ground limit, not a sprite collision.
  - Scoring is skipped (`0x093c-0x0952`), so that jump scores 0, because the attempt score was cleared at `CODE 4:0xebe`.

### Style points
There are no judges and no call to `CODE 9+0x2c`. Style is one value from 0 to 20 that starts at 20:
- **Wobble deduction:** the worst posture level reached during each wobble, minus 1 (0..3), is kept in `a5@(-923)` (`0x0640-0x064a`). When the jumper is balanced again (posture 0) it is subtracted from style and reset to 0 (`0x060e-0x0630`). Small wobbles (level 1, amount < 43) cost nothing; a wobble that reaches the top level (amount ≥ 99) costs 3.
- **Crash:** −18 (`0x0802`).

### Score (`0x0936`, "Ski Jump Score" box)
All values are in tenths:
- Distance Points = `3·D` (`0x0a34`)
- Style Points = `10·style` (`0x0a6a`)
- **Total Points = 3·D + 10·style** (`0x0a9a`), stored as the attempt score in `record+4` (`0x0ace`)

In display units, **Total = 3 × metres + style (max 20)**. The maximum is 67.7 m with no deductions → 203.1 + 20.0 = **223.1**.

The result jingle is sound 7 if D > 615 (61.5 m), otherwise sound 6 (`0x09e0`).

### Randomness, cheats
- No `_Random` trap. The only randomness is the wobble direction `TickCount & 3` (`0x073a`).
- Command-period abort works through `a5@(-509)` (`0x0906`).
- No debug code or cheats found.

---

## 5. Bobsled (CODE 16 + CODE 8)

A Lisa Pascal reconstruction of both segments (all but the hand-written mini-map assembly) is in [source/Bobsled.pas](source/Bobsled.pas).

Entry points: `CODE 16:0x0000` loads the resources, then is unloaded. It loads:
- `Part` 500..504 → `A5-938[0..4]`;
- `Trak` 500 → `A5-942`;
- `Sled` 500 → `A5-894`;
- sprite lists: SPIN 500 (sled sprites) → `A5-326`, SPIN 501 (chute piece A) → `A5-918`, and the previously loaded SPIN 502 (chute piece B) → `A5-914`;
- per-page save buffers `A5-910[]` (steering marker) and `A5-902[]` (speedometer icon). The size variable is set to 10 inside the allocation loop, so only `A5-910[0]` gets the marker's size and `A5-910[1]` gets 10 bytes (`CODE 16:0x00d2`). This does no harm: the buffers hold 10-byte erase records.

Run: `CODE 8:0x0abe` (per attempt: `BeginTurn`, `0x0a2c` run, stop sound, `EndOfTurn`). The state of a run (segment, frame, loop counters, severity, steering, clocks) is kept in the frame of `0x0a2c`. The six routines from `0x050c` to `0x08da` are nested procedures that reach it through the static link. Cleanup: `CODE 8:0x0196`. There are **3 runs** per player and the fastest counts (§0).

Decoded data: `extracted/events/bobsled.json`. Track map rendering: `extracted/events/bobsled_track.png`. Decoder: `tools/bobsled_track.py`.

### Controls
- **Steering: horizontal mouse position.** After `WaitForStart`, the cursor is pinned to centre ±18 px horizontally and ±1 px vertically (`PinMouse(18,1)`, `CODE 8:0x0a42-0x0a4a`). On each pass of the run loop (one or more ticks, see Physics), `steer = mouse.h − 256` (−18..+18; probably −18..+17 if the pin rectangle's right edge is exclusive) (`CODE 8:0x08fc-0x090a`).
  - A marker under the chute view shows it at x = 400 + 2·steer (`CODE 8:0x04c0`).
  - The steering is proportional and absolute: hold the mouse off-centre to keep pushing. It is not a flick.
- **Mouse button = brake.** It replaces the +384 thrust term by −32 (`CODE 8:0x054c-0x055a`). It is read on every pass, so **holding the click that started the run brakes**.
- Cmd-. aborts (`CODE 8:0x0a6e-0x0aa8`).

### Track (`Trak` 500, `Part` 500–504)
**`Trak`** is 26 entries of `(part type, repeat)` bytes. `LoadSegment` is at `CODE 8:0x066e`, and the next segment is loaded at `CODE 8:0x07fc`.

**`Part` n** (type n = resource 500+n) is a list of 4-byte frames: `picA, picB, severity (signed), unused` (`CODE 8:0x088a-0x08c8`).
- picA and picB are sprite indices of the two background pieces drawn at (319,57) and (351,97) in the chute view (`CODE 8:0x03f8-0x0444`).
- `severity` is the curve strength −2..+2.

| type | frames | loop (repeat n) | meaning |
|---|---|---|---|
| 0 | 8 | none, last=7 | finish straight (the FINISH banner approaches, SPat 510–516): sets `A5-885` (no steering or centrifugal force), and the run ends after its last frame (`0x06c2`, `0x0882`) |
| 1 | 4 | frames 0–3 played n times (4n frames) | straight |
| 2 | 8 | none | straight under a spectator bridge (picA = SPat 500–507: the bridge approaches and passes overhead); used twice |
| 3 | 10 | sev 0, 4×+1, loop 4×+2 (n times), +1 | curve, severity + |
| 4 | 10 | same with −1/−2 | curve, severity − |

For curves, `0x06ea` sets loop = frames 5..8, last = 9, and the curve flag. The frame advance is at `0x0816`.
- Sound 1 plays at the start of every curve segment, so it replays between two curves in a row. Sound 2 plays on the first straight after a curve (`0x0728-0x0752`), and once when the run starts (`0x0a6a`). Neither plays after a crash.
- With n=0 the +2 part is skipped (6 frames). Each extra repeat adds 4 frames at full severity.

**The course** (358 frames in total; `bobsled.json` lists every frame's severity):

```
#  type  n  len  start  max sev        #  type  n  len  start  max sev
0  str   5   20     0    0            13 str   4   16   174    0
1  crv-  2   14    20   -2            14 alt   1    8   190    0
2  str   1    4    34    0            15 str   3   12   198    0
3  crv+  4   22    38   +2            16 crv+  7   34   210   +2
4  str   1    4    60    0            17 crv-  0    6   244   -1
5  crv-  0    6    64   -1            18 str   2    8   250    0
6  str   4   16    70    0            19 crv-  1   10   258   -2
7  crv+  1   10    86   +2            20 str   4   16   268    0
8  crv-  2   14    96   -2            21 alt   1    8   284    0
9  str   4   16   110    0            22 str   3   12   292    0
10 crv+  4   22   126   +2            23 crv-  4   22   304   -2
11 str   1    4   148    0            24 str   6   24   326    0
12 crv-  4   22   152   -2            25 fin   1    8   350    0
```

**Mini-map.** The moving dot on the map (left side of `Bobsled.png`) is driven by a path table in CODE 8 itself.
- The table is at `CODE 8:0x00fe-0x0195`: 76 words of 1/128-pixel coordinates.
- `0x0020` starts a segment:
  - a straight reads `(x0,y0,x1,y1)` and steps linearly over the segment's frame count;
  - a curve reads `(x0,y0, centre offset hi/lo bytes, angular step)` and is drawn by the Minsky circle algorithm at `0x00da`.
- `0x0078` XOR-plots the dot into both screen pages.
- The rendered path in `bobsled_track.png` matches the drawn track from START to FINISH. This confirms the Trak decoding.

### Physics (integration steps for the ticks spent drawing, `CODE 8:0x08ea-0x0a0c`)
The run loop is **not** frame-rate independent. One pass:
1. waits until `TickCount ≥ nextFrameTick`, reads the steering and draws (`0x8ea-0x920`);
2. samples `now := TickCount` after drawing (`0x926`) and advances the clock;
3. calls `ReadInput` once (`0x9be`);
4. runs integration steps `WHILE nextFrameTick < now` (+1 each), **leaving after the first step that changes the integer distance** (`0x9fa-0xa08`);
5. sets `nextFrameTick := now + 1` (`0xa0c`).

So a pass advances at most one track frame, makes at most as many steps as tick boundaries crossed while drawing, and lasts at least steps + 1 ticks. The real-time speed depends on how long the machine takes to draw. (With a draw shorter than one tick no step would run at all; that follows from the code and was not tested.)

The sled object is a VEIN 500 motion record (`CODE 4:0x0886` integrator), in 16.16 fixed point:
- **Longitudinal:** speed `A5-412` starts at 0.03125 and is clamped to [0.015625, 0.5] track units per step. Distance is `A5-400`.
  - Each time the integer distance changes, the track advances one Part frame (`0x09f6-0x0a04`).
  - At full speed a frame needs 2 steps, so a pass costs at least 3 ticks: at most about **20 track frames per second**.
- **Lateral:** position `A5-372` is clamped to ±16. Sled index = `16 + int(pos)` = 0..32 in the `Sled` table (`0x02a4`).

**`Sled` 500.**
- Header `(16 = centre index, 32 = max index)`, followed by 33 records `(dx, dy, frame, steerGain)`, one per position across the U-shaped chute.
- `(dx,dy)` is added to (401,114) to place the sled sprite, and `frame` (0..8) is the sled's roll sprite (`0x0312-0x0338`). The positions form a half-circle: index 0 and 32 are at the rim, 16 at the bottom.
- Column 4 (`steerGain`) is used **only as the steering response curve**, indexed by |steer| 0..18 (`0x059e-0x05bc`):
  `0 0 0 0 1 2 4 6 8 10 12 14 15 15 16 16 17 17 18`. This gives a ±3 px dead zone and saturates near 18 px.

**Once per pass, `ReadInput` (`CODE 8:0x050c`) computes:**
- `ideal = 16 + 6·severity` (4, 10, 16, 22 or 28), i.e. how far up the wall the sled should ride in this curve.
- `dev = min(|index − ideal|, 8)`, doubled on frames with severity 0 (`0x051e-0x054a`).
- **Thrust:** `accel = (B − 36·dev·⌊speed·8⌋) / 65536` per step, where B = 384, or −32 while braking (`0x054c-0x058c`). At top speed a deviation of 0–3 holds top speed (at 3 the accel alternates −48/+60 around 0x8000); on straights, where it is doubled, that means a raw deviation of 0–1. Off the line the speed settles at about 0.375 (dev 4–5) or 0.25 (dev 6–8).
- **Lateral velocity** (written directly once per pass, `0x05be-0x0660`) = gravity + centrifugal + steering:
  - **gravity**, by distance from the centre:
    - +1.0 or −1.0 toward the centre if |index−16| > 2;
    - 0 if it is exactly ±2;
    - 0.5 toward the centre if ±1;
  - **centrifugal**: `3·severity·speed`, i.e. up to ±3.0 index per step at full speed in a severity-2 curve;
  - **steering**: `sign(steer)·gain[|steer|]·speed/4` on curves, `/8` on severity-0 frames;
  - on the finish straight only `2·gravity` applies, so the sled re-centres by itself.

**Crash rule (`CODE 8:0x02a4-0x0300`):**
- If the sled index is ≤ 0 or ≥ 32 (on the rim) on **more than 4 consecutive passes** (not ticks), you crash: sound 3, minimum speed cleared, `A5-886` = side.
- The crash sprite is frame 9/10, shaken by `Random&3−2` horizontally and by a random vertical offset that scales with speed (`0x033c-0x038e`). This is the only `_Random` use in the event, and it is visual only.
- The thrust becomes −192/65536 per step until the sled stops (`0x055c-0x0568`). The run ends when speed is 0 (`0x0a16-0x0a1c`), or when the sliding sled passes the finish (`0x0882`).
- A crashed run's time is set to **99:59.0** on every pass (`0x0996-0x09b0`), so effectively DNF.

### Timing and result
- The clock is in record `+4` as `00 MM SS t`. It advances 0.1 s every 6 ticks of real time (`0x092c-0x0994`) and is shown at (376,219) with format 13.
- The run ends after the last frame of the finish part (`A5-883`, `0x0882`).
- Lower time is better; the best of 3 runs counts.
- The speedometer sled icon is drawn at x = 430 − 192·speed (`0x0474-0x0496`). The scale on the screen reads 0 to 60, so full speed (0.5) ≈ "60" **(guess about the unit)**.
- **Theoretical best:** a perfect run needs at least 754 steps (80 to reach top speed, then 2 per frame) and at least 358 passes. Each pass costs steps + 1 ticks, so no run can take less than 1112 ticks, **about 18.5 s**, on any machine. A model of the loop gives 19.1 s when each draw spans exactly 2 ticks, 25.1 s for 1 tick and 24.6 s for 3 (see [strategy.md](strategy.md)).

---

## 6. Judges, results, medals and world records

### Judges (`JudgeScore`, CODE 9:0x002c), used by Hot Dog (max 100) and Figure/Free Skating (max 58)
Ski Jump has no judges. Its style points are computed directly (see Ski Jump). A Lisa Pascal reconstruction of CODE 9 is in [source/Judges.pas](source/Judges.pas).

- The routine draws 8 judge boxes with the countries **URS YUG FRG ITA SUI GDR USA CAN** (`CODE 9:0x0242`). For each judge (`0x016c-0x01f4`):
  - `base ≤ 0` → 0;
  - `0 < base < max` → `base + ((Random >> 5) & 3) − 1`, i.e. −1, 0, +1 or +2. The noise averages +0.5, so it is slightly generous;
  - `base ≥ max` → exactly `max`;
  - the result is clamped to 0..max and shown as `x.y` (format 8). A judge who gives more than 0 adds a sound and a 15-tick delay.
- The result is `(Σ + 4) div 8`, the rounded mean (`0x01fe-0x0206`), shown under "Total" and returned. The Total score gets no box: its rectangle is made empty (`0x00d2`, docs/original_bugs.md 1.8). The caller stores it in the low byte of record `+4`.

### Per-event results (state 5, CODE 21:0x0000 then CODE 21:0x026c)
A Lisa Pascal reconstruction of CODE 21 is in [source/Results.pas](source/Results.pas).

1. **Final result** = the best attempt (merge at `CODE 21:0x0070-0x0090`, see §0).
2. **World-record check** (`CODE 21:0x0094-0x010c`):
   - It loads the records file through `CODE 20:0x0062`.
   - Each player in turn (1..n) is compared with the current record: higher-is-better events need `result > record`; time events need `result ≤ record`.
   - Each new record is written into the buffer immediately, so the best player ends up with it. On a tie in a time event the later player takes it.
   - If any record was set: sound 18 and a "New World Record" banner, then a 600-tick wait. The file is rewritten (`CODE 20:0x0000` with write = true).
3. **Ranking** (`CODE 21:0x02e0-0x03e2`): an exchange sort of players 1..n by result (descending, or ascending for times). For i = n down to 2 it compares entry i with every entry j < i and swaps when i is strictly better. The sort is not stable, so **ties do not keep player-number order**: with scores 50, 58, 58 for players 1..3, player 3 gets gold and player 2 silver (docs/original_bugs.md 1.7).
4. **Medals** (`CODE 21:0x03e6-0x044c`):
   - The players in places 1, 2 and 3 get one gold, silver or bronze each (4-bit counters in record +34/+35).
   - Ties are not shared.
   - Medals are awarded even when fewer than 3 players compete, but the extra awards go to unused records.
5. **DLOG 777:**
   - the three podium flags;
   - 8 rows of `Score, Name, Country, G S B T`.
   - **T is not a medal count.** It is the points total **5·G + 3·S + 1·B** (`CODE 21:0x0650-0x06a6`).

### Final standings (state 14, CODE 21:0x01bc then 0x026c)
- Shown after "Compete" runs.
- Each player's score = **5 × gold + 3 × silver + 1 × bronze** (`CODE 21:0x0204-0x0252`). Players are ranked by it, with the same unstable sort as above.
- Sound 21 plays, then the screen waits 600 ticks or for a click.
- The **winner's national anthem** is sound `flag − 1` (`CODE 21:0x0712-0x0728`). It is played on every results screen, after each event too, not only here; only the 600-tick wait is limited to state 14.

### World Records file (168 bytes, CODE 20/21/22)
6 records × 28 bytes, indexed by event state − 8 (Hot Dog, Biathlon, Figure, Ski Jump, Free, Bobsled). Lisa Pascal reconstructions: CODE 20 in [source/RecordsFile.pas](source/RecordsFile.pas), CODE 22 in [source/WorldRecords.pas](source/WorldRecords.pas).

| off | size | field |
|---|---|---|
| +0 | 4 | score, in the same encoding as record +4 (see the FormatScore table in §0) |
| +4 | 20 | holder name, Str19 (from player +8) |
| +24 | 4 | country, Str3 (from player +28) |

- **When the file is missing,** OpenRecordsFile (`CODE 20:0x0062`) recreates it:
  - type/creator `????`/`????`, filled with zeros (169 bytes are cleared, one past the buffer: docs/original_bugs.md 2.9);
  - Biathlon (+28) and Bobsled (+140) are set to `0x00633B09` = 99:59.9 (`CODE 20:0x00ca-0x00d2`).
- **On the shipped disk** the file exists and is all zeros:
  - the four judged events show 0 and any positive score sets a record;
  - the two time events have a 0:00.0 record that can never be beaten, because the test is `result ≤ record` **(inference from the code; not tested at runtime)**.
- **Fixed in `Winter Games (unprotected).dc42`:** `tools/build_unprotected.py` writes default records into the two time-event slots: the game's own 99:59.9 for Biathlon and 99:58.9 for Bobsled, so that a crashed run (99:59.0) cannot set a record. See `protection.md` and `original_bugs.md`.
- "See World Records" (CODE 22:0x0078) lists the six lines, as event, name, country and score (`CODE 20:0x0172`), in the order Hot Dog, Biathlon, Figure Skating, Ski Jump, Free Skating, Bobsled. It reads the file and closes it at once, plays sound 19 and waits for any click or key; the OK button is only drawn.

## 7. Randomness, difficulty, cheats

| Where | What | Effect on results |
|---|---|---|
| CODE 9:0x0182 | judges' −1..+2 noise | yes: Hot Dog, Figure and Free |
| CODE 8:0x0356, 0x0380 | crash shake of the bobsled sprite | no |
| CODE 18 (7 calls) | opening-ceremony object velocities | no |
| CODE 17:0x073a | Ski Jump wobble direction = `TickCount & 3`, not `_Random` | yes |

`randSeed` is seeded from the clock at start-up (`CODE 1:0x0028`).

- There is no difficulty setting in any event.
- No cheat keys, debug menus or hidden modes were found in the event segments.
- The only "Easter egg"-like item is the **EPX (Epyx) country flag** (flag 9), which is also the default for the practice contestant.
- Several routines keep their MacsBug names (e.g. CODE 7's `SCORING`, `CHECKJOY`), but no debug-only code paths are reachable.
