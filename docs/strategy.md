# Winter Games (Mac, Epyx 1985): how each event works, how it is scored, and how to win

This guide is derived from the reconstructed sources in [source/](source/). They compile and
link to the game's exact bytes (see [architecture.md](architecture.md)), so they *are* the
game's rules. Every formula below gives the routine and the code offset it comes from, as
`File.pas` routine `0xNNNN`.

Nothing here was tested by playing; it is all read from the code. Where a result depends on
how fast the real machine draws, this guide says so. The game's loops run at **at most one
frame per tick (60 Hz)**, because each one waits for the page-flip VBL. Whether a 1985 Mac
(or an emulator) keeps up with that cannot be read from the code. Tick figures assume it does.

[events.md](events.md) is the longer reference, with every routine and variable. Writing this
guide found errors in it; they are listed at the end of this file and have been fixed there.

Contents: [Common rules](#common-rules) · [Hot Dog](#hot-dog) · [Biathlon](#biathlon) ·
[Figure and Free Skating](#figure-skating-and-free-skating) · [Ski Jump](#ski-jump) ·
[Bobsled](#bobsled) · [Summary](#summary) · [Corrections to events.md](#corrections-to-eventsmd)

---

## Common rules

- **Attempts:** Hot Dog, Ski Jump and Bobsled give each player **3 attempts**. Biathlon,
  Figure Skating and Free Skating give **1** (`Overlay.pas` OpenEventOverlay `0x296`).
- **Best attempt counts**, not the sum (`Kernel.pas` BeginTurn `0xe48–0xeba`). Higher wins in
  Hot Dog, Figure, Free and Ski Jump; lower time wins in Biathlon and Bobsled (`0xe7e`).
- **Starting an attempt:** `WaitForStart` waits for any click or key, but only *peeks* at the
  event (`OSEventAvail`). The event stays in the queue and the event reads it later. This
  matters in Hot Dog (see there). Start with a mouse click, or Space, unless an event says
  otherwise.
- **Judges** (Hot Dog, Figure, Free; `Judges.pas` ShowJudgesScores `0x16c–0x206`). Each of
  8 judges gives:
  - `base + noise`, with noise −1, 0, +1 or +2 from `Random`, if 0 < base < max;
  - **exactly max** if base ≥ max (no noise);
  - 0 if base ≤ 0.

  The shown score is the rounded mean `(Σ + 4) DIV 8`. For base b < max − 1 the result is b+1
  (55.4 %), b (43.6 %), b+2 (0.7 %) or b−1 (0.25 %). **Reaching the maximum base removes all
  luck.** This noise is the only randomness that affects any result in the game.
- **Medals and standings** (`Results.pas`): gold, silver and bronze go to places 1–3 of each
  event. The overall standing counts **5 per gold, 3 per silver, 1 per bronze** (`0x252`).
  Ties are not shared, and the sort is unstable, so a tie may go to the later player
  ([original_bugs.md](original_bugs.md) 1.7).
- **Practice** awards no medals and sets no records.

---

## Hot Dog

Freestyle aerials, CODE 14, [source/HotDog.pas](source/HotDog.pas). Max score **10.0**.

### How it works

- **The ride is fixed.** The skier comes down the in-run, launches and lands without any
  input (LIMT 300 / VEIN 300, `HotDogDrawFrame` `0x142–0x16e`):
  - x moves 5 px per frame; gravity is 0.25 px/frame²;
  - the skier is airborne from frame 17 (x > 80) to touchdown at frame 80 (x = 400);
  - so **every flight lasts exactly 63 moved frames**, about 1.05 s at 60 Hz.
- **Keys only count in the air** (phase 4, `HotDogReadKeys` `0x21a`). Keys pressed earlier
  wait in the queue. A key-down **queues** a stunt; a later key-down replaces the queued one
  (`0x2d2–0x324`):

| Key | Stunt | Kind | Release window (ticks after its sound) | Safe to land from |
|---|---|---|---|---|
| E | 6 | pose | 25–35 | 39 |
| Z | 4 | pose | 22–32 | 40 |
| Q, C | 3, 5 | pose (same animation) | 22–32 | 44 |
| D | 7 | somersault | 30–40 | 50 |
| A | 8 | somersault | 37–47 | 53 |

- **A queued stunt starts** when the current animation ends (`HotDogStepStunt` `0x382–0x426`).
- **Release the key in the window.** The window is the one 10-tick animation step before the
  loop marker (`0x4d2–0x4e2`). Releasing any of A C D E Q Z outside the window (a tap, or too
  late) is a **bad release: −14 points**, a stumble frame and 10 extra ticks
  (`0x28a–0x2cc`).
- **Holding past the window:**
  - A pose then counts as over-held: its release is bad.
  - A somersault **loops for another rotation that counts as another stunt** (+30 ticks,
    `0x47a`). You can still release cleanly in the next window.
- **Landing:** you must touch down on the upright frame 0, which comes at the end of each
  stunt or while no stunt is running (`HotDogDrawFrame` `0x1bc`). Anything else is a
  **crash: score 0**.

### Scoring (`HotDogScore` `0x0614`)

A crash scores 0. Otherwise the code counts the stunts (extra somersault loops included):

| Stunts done | Base |
|---|---|
| none | 0 |
| one pose | 62 |
| one somersault | 72 |
| ≥ 2, at least one pose **and** one somersault | **100** |
| ≥ 2 somersaults, both D and A | **100** |
| ≥ 2 poses, at least 2 different | 96 |
| ≥ 2 of one somersault (e.g. D held for an extra loop) | 92 |
| ≥ 2 of one pose | 87 |

Then `points = clamp(base − 14·bad releases, 0, 100)` goes to the judges (max 100). The score
is shown as points/10: base 100 gives a sure **10.0**; base 72 gives 7.2 or 7.3.

### Best strategy

The base table rewards two different stunts, but the flight only lasts 63 frames:

| Plan | Base | Ticks needed from the first stunt's sound |
|---|---|---|
| single E | 62 | 39 |
| **single D** | **72** | **50** |
| D held one extra loop (release in the 2nd window, 60–70) | 92 | 80 |
| E then Z | 96 | 83 |
| **D then E** (fastest 100) | **100** | **91** |

- **At a true 60 Hz only one stunt fits.** The best you can do is a clean single
  somersault: **D, released 30–40 ticks after its sound, scores 7.2–7.3**.
- **If the machine draws slower than 60 Hz,** the flight takes more real time while the
  stunts still run on real ticks:
  - below about 47 fps the looped D (92) fits;
  - below about 41 fps, **D then E** gives a guaranteed **10.0**.

  Try it on your machine: if a two-stunt run never lands, stay with one somersault.

How to do it:
1. **Start the run with a click or Space.** A stunt key used to start, then released on the
   in-run, is read in the air as a bad release (−14).
   - Exception: start by pressing **D** and *keep it held*. D then starts on the first
     airborne frame, the earliest possible; release it in D's window.
2. Press and **hold** the stunt key; **release it inside its window**, never tap.
3. For two stunts, press the second key only **after the first stunt's sound**. Pressing it
   earlier replaces the first stunt in the queue.
4. Never queue a stunt that cannot finish before touchdown: landing mid-stunt scores 0. A
   bad release (−14) is never worth risking for more stunts.

---

## Biathlon

Cross-country skiing with four shooting ranges, CODE 15,
[source/Biathlon.pas](source/Biathlon.pas). Lowest time wins.

### How it works

**Course** (`Sect` 400): 32 screens, `F D U F D U F S` and so on, where S is a range (screens
7, 14, 21, 28). The race ends at x > 380 on the last screen. The clock runs in real time,
0.1 s per 6 ticks, but **not while a screen loads** (`BiathlonMain` `0xe70`).

**Skiing** (mouse as a joystick, `MouseStick.pas`):
- A **stroke** is a mouse sweep of more than 32 px in a *new* direction (up, down, left or
  right); the cursor then snaps back to the centre. Shaking left–right is the natural motion.
  **Holding the button disables strokes** (`0x12c`).
- **The skier's stride runs on its own and waits at "push points"**: the frame before each
  push marker (`Animation.pas` StepAnimation `0x17a`). A stroke advances the stride one step.
  - When a stroke reaches a push marker, it adds the **push power** to the speed.
  - Push power builds up only on frames drawn while the stride waits at a push point.
    **One frame is enough** to reach the full value: the cap compare is signed,
    [original_bugs.md](original_bugs.md) 1.5.
  - A stroke made on the very frame the stride arrives gives nothing and uses the push point
    up (`BiathlonSkiStroke` `0xa3a–0xb02`, `BiathlonStepFrame` `0x7c2–0x810`).

| Terrain | Drag per frame | Push | Strokes per push | Auto-stride per push point |
|---|---|---|---|---|
| flat | 0.0117 | 0.629 | 5 | 40 ticks |
| downhill | 0.0078 | 0.941 | 4 | 52 ticks |
| uphill, first half (x ≤ 256) | 0.0117 (flat values) | 0.629 | 5 | 40 ticks |
| **uphill, climb (x > 256)** | **0.0625** | 0.63 | 3 | 20 ticks |

- Top speed is **6.0 px/frame** everywhere. Slopes do not pull the skier; downhill only has
  less drag and a bigger push.
- **Every range stops the skier:** the next screen starts from speed 0 (`0x98a`, `0x6dc`).

**Pulse:**
- Starts at 60 bpm. Each stroke adds (140 − pulse)/32; it tops out at **139 bpm** (`0xa42`).
- It falls by 1/32 bpm per frame, about 1.9 bpm/s (`0x73e`).
- The pulse does **not** affect skiing. It only moves the rifle sight.

**Shooting** (5 shots per range; the range ends after the 5th, `BiathlonFireShot` `0x55e`):
- The sight is the mouse position plus a downward **drift**. The drift grows each frame by
  bpm²/4681 px and is **clamped to 0–120 px** (range data VEIN 403).
- On each **heartbeat** (every 60/bpm s) the drift resets to 0, with a heartbeat sound.
- **Every shot postpones the next heartbeat by 60 ticks** (`0x50e`).
- **A hit:** the sight centre must be in a standing target's box: h = 206+17k .. 220+17k
  (k = 0..4), v = 113..126 (`BiathlonCheckTargetHit` `0x42a–0x4e2`). Anything else is a miss,
  including a target that is already down.

### Scoring (`BiathlonScore` `0xda4–0xde2`)

**Time = skiing and shooting time + 5 s per miss**, at 0.1 s resolution. There is no time
cap and no randomness. Ranges with all hits add only the time spent on them.

- **Theoretical best:** one push every frame covers the 13,417 px course in 2281 frames,
  **about 38 s**, plus about 0.1 s per range. That needs about 250 strokes per second, so it
  is not humanly possible.
- **Realistic:** 8–10 strokes/s and clean shooting give **about 55–60 s** (model, 60 Hz):

| Strokes/s | 3 | 5 | 8 | 10 | 15 |
|---|---|---|---|---|---|
| Skiing time (s) | 87.5 | 56.5 | 45.9 | 44.8 | 43.6 |

### Best strategy

1. **Start with a key,** and never hold the button while skiing.
2. **Shake fast from every standstill:** the start and after every range. Downhill screens
   accelerate best (push 0.94, drag 0.0078).
3. **At top speed, cruise:** one stroke per stride pause holds 6.0 on flat and downhill;
   pushes above 6.0 are wasted.
4. **Climbs decide the race.** Uphill screens are flat until x = 256, then drag is 5× higher.
   - Arrive at x = 256 at **full speed**: that alone carries you about 288 px, over the top.
   - From a slow start, the climb takes hundreds of strokes.
   - Shake flat out during the climb.
5. **Shoot with the drift clamp.** This follows from the code but has not been tried.
   - **First shot:** aim at the top edge of a target (v ≈ 113) and fire on the heartbeat
     sound, when the drift is 0.
   - **Shots 2–5:** each shot delays the next heartbeat by a second. At a pulse above about
     97 bpm the sight therefore drifts to the full 120 px and **parks there**.
   - So push the mouse against the **top of the screen** (mouse v 0–6 puts the sight at
     v 120–126, inside the targets). Wait about 0.5 s for the sight to settle, then sweep
     left/right only: centres h = 213, 230, 247, 264, 281. Click once per target, each
     within a second of the last shot.
   - A **high pulse helps** here; never wait to calm down.
6. **Never spray:** a miss costs 5 s, more than any careful aim.

---

## Figure Skating and Free Skating

CODE 7, [source/FigureSkating.pas](source/FigureSkating.pas) (routines carry their original
names). Max score **5.8**. One programme per player:
- Figure: **60 s**, time up 3606 ticks after the start;
- Free: **120 s**, time up after 7206 ticks.

After time-up there are 10 s of grace (`DOTIMER` `0x11fa–0x127a`), and the programme always
runs to the end.

### How it works

**Keys** (`CHECKJOY` `0xd14–0xd34`; mouse ignored): Q, W, E / A, **S (same as A)**, D / Z, X, C.
- Only a **new** press counts, and there is no rollover: **release each key before pressing
  the next** (`0xd8a`).
- Other keys give garbage directions ([original_bugs.md](original_bugs.md) 1.4).

**How a press turns into a move** (`CHECKJ0` `0xba0`):
- The key is looked up in the current move's transition list, by the frame now showing.
- A move is either taken at once or **queued** until the end of a given frame.
- **Lockout:** a key that has no entry in the current move leaves the search cursor at the
  end of the list. **Every later key is then ignored** until the stride or rotation ends
  (`0xc30`). Avoid:
  - D while skating forward;
  - A/S while skating backward;
  - W in a sit spin.

**From forward skating** (`Rec040`, 156-tick stride in two halves):

| Key | Result |
|---|---|
| A/S | 3-turn to backward skating |
| E | forward single jump (category 4) |
| C | forward double jump (category 6) |
| W, X, Q, Z | **fall** |

- **Clean take-off window** for E and C: the long glide pose and the frame after it (frames
  0–1 and 6–7, 40 ticks per half-stride).
- **Wobbly take-off:** E or C pressed in the other frames still counts, but it **stumbles**.

**From backward skating** (`Rec1C4`, 104-tick stride):

| Key | Result |
|---|---|
| W | camel spin (category 1) |
| X | sit spin (category 2) |
| Q | backward single jump (category 3) |
| Z | backward double jump (category 5) |
| D | turn to forward skating |
| E, C | **fall** |

- **Clean window** for W, X, Q and Z: frames 2–3 only, **14 ticks in each 52-tick half**.
  Pressing in the other frames gives a wobbly entry: it counts, but it stumbles.

**Spins:**
- 24 ticks per revolution (`SEQUENCE` `0xfcc`, `SETPTRS` `0xec8`).
- **Exit with A/S during the 7th revolution** for a clean spin. Another revolution stumbles,
  and an **8th revolution forces a fall**.
- **Combination (category 7):** press X during the camel spin. The sit part then starts at
  count 2, so exit during the 6th sit revolution.
- In the camel spin, W, Q, E, Z and C fall at once.
- In the sit spin, X, Q, E, Z and C fall at once. W is a lockout; pressed in the 8th
  revolution it can **freeze the skater spinning** until the grace period ends.

**Jumps** (`PROCJUMP` `0xb4c`, `CALCJEND` `0xab8`):
- Once the skater is in the air loop, the **first key press of any key** sets the landing
  time. You get one press and cannot correct it.
- No press at all is a fall.
- The landing is clean only if that press comes at or after the threshold tick:

| Jump | Threshold | Air loop at 60 Hz | Clean window at 60 Hz |
|---|---|---|---|
| Q backward single | 92 | 91 ticks | **none** |
| E forward single | 122 | 121 | **none** |
| Z backward double | 80 | 83 | **ticks 80–83 (≈ 67 ms)** |
| C forward double | 116 | 113 | **none** |

  At a steady 60 Hz only the backward double can be landed clean; the others always
  stumble. Every tick the loop runs late widens the window by a tick, so on a slower machine
  they may become landable. The skater is still a few pixels above the ice at the clean
  moment, so press slightly *before* touchdown is shown.

**Time-up:** if you are skating backward, spinning or in the air when the clock reaches
0:00.0, the skater **falls**. Be skating forward.

**Speed** only moves the background. It has no effect on jumps or scoring.

### Scoring (`SCORING` `0x1064–0x11be`)

| Element | Category | Figure points | Free points (each up to 3×) |
|---|---|---|---|
| camel spin | 1 | 7 | 3 |
| sit spin | 2 | 7 | 3 |
| backward single (Q) | 3 | 6 | 2 |
| forward single (E) | 4 | 6 | 2 |
| backward double (Z) | 5 | 11 | 4 |
| forward double (C) | 6 | 11 | 4 |
| spin combination | 7 | 12 | 5 |

- **n** is the number of elements started, minus falls that happen *during* an element.
- A **stumble** still counts the element.
- **Figure:** each category counts **once**:
  - base = Σ − 2·stumbles − 7·falls;
  - capped at 60;
  - floor 4·n.
- **Free:** each category counts **up to 3 times**:
  - base = Σ − 2·stumbles − 5·falls;
  - capped at 60 − stumbles/2 − 2·falls;
  - floor 2·n.
- The cap is applied first, **then the floor** (`0x118c`, `0x1196`), so the floor wins.
- The judges get the base with max 58: **base ≥ 58 is a certain 5.8.**

There is no term for time, order, speed or difficulty.

Maximum without the floor:
- **Figure:** all 7 categories clean gives 60, so 5.8. At 60 Hz, Q, E and C must stumble:
  54, which shows as 5.4–5.5.
- **Free:** about 51 at 60 Hz (5.1–5.2).

### Best strategy: the floor gives a certain 5.8

The floor ([original_bugs.md](original_bugs.md) 1.3) needs no timing skill at all:
- **Figure:** any **15 elements** give 4·15 = 60, a certain **5.8**.
- **Free:** any **29 elements** give 2·29 = 58, a certain **5.8**.

The routine:
1. On the first forward stride press **A**, to skate backward.
2. Repeat: press **Z** (a backward double jump) at any time while skating backward. Once the
   skater is airborne, **tap any key once**.
   - A badly timed tap only stumbles; the element still counts.
   - **Never miss the tap:** a jump with no press is a fall and removes the element.
   - The worst case is about 167 ticks per jump. 16 jumps take about 47 s of Figure's 60;
     31–35 take about 90 s of Free's 120.
3. Then press **D** to skate forward, and wait for the clock.

In Free, **do not go past 40 elements**: elements 41 and up overwrite other skating variables
([original_bugs.md](original_bugs.md) 2.4).

**For a clean programme instead (Figure),** do each category once, with no falls. The times
are ticks since the start:

| # | From | Keys | Approx. ticks |
|---|---|---|---|
| 1 | forward | **C** in the glide pose; tap late in the air (stumbles at 60 Hz) | 158–331 |
| 2 | backward | **Z** in frames 2–3; tap at air tick 80–83 | 375–474 |
| 3 | backward | **Q** in frames 2–3; tap late (stumbles at 60 Hz) | 518–655 |
| 4 | backward | **W** in frames 2–3, **X** in camel revolution 1, **A** in the 6th sit revolution | 699–974 |
| 5 | backward | **X** in frames 2–3, **A** in the 7th revolution | 996–1227 |
| 6 | backward | **W** in frames 2–3, **A** in the 7th revolution | 1249–1479 |
| 7 | backward | **D** (turn), then **E** in forward frames 0–1; tap late | 1576–1757 |

That takes about 30 s. With the remaining time, add Z jumps until n ≥ 15, which makes the
5.8 certain regardless of the stumbles.

---

## Ski Jump

CODE 17, [source/SkiJump.pas](source/SkiJump.pas). Highest points win. Max **223.1**.

### How it works

1. **In-run:** the speed is automatic.
   - **Take-off:** hold the mouse button while the jumper is between x = 379 and 425
     (`SkiJumpInRun` `0x3dc–0x418`). Where in that window does not matter.
   - **No take-off** scores **0**.
2. **Flight:** every frame (`SkiJumpFlight` `0x075c`):
   - **Balance:** a "wobble" starts in a direction taken from the clock (`TickCount AND 3`:
     up, down, right or left) and grows by 1 per frame while the speed is above 44
     (`SkiJumpApplyWobble` `0x722`).
   - **Correcting:** flick the mouse more than 32 px (mouse-stick rules, as in Biathlon) to
     latch a direction (`SkiJumpCorrectWobble` `0x4c0`):
     - **opposite** to the wobble: −3 per frame;
     - the **same** way: +2 per frame;
     - across it: no effect;
     - flicking opposite to your *own* latch clears it.
   - **Posture** is 0 while the wobble is under 15. It is 1 at 15–42, 2 at 43–70, 3 at 71–98
     and 4 at 99+ (`0x55a`).
   - **Distance:** each frame adds the current speed to the distance. The speed then drops by
     a drag of **14** at posture 0, and 15 / 17 / 19 / 21 at postures 1–4 (`0x5e0–0x660`).
   - **Style:** a wobble's worst posture − 1 is taken off the style (start 20) when the
     posture returns to 0 (`0x5fe–0x64a`).
3. **Landing:** when 3 s have passed **and** the speed is ≤ 40 (both, nested tests at
   `0x760`/`0x76e`):
   - posture 0 is a clean landing;
   - anything else is a **crash: −18 style**.

   The speed condition always comes last, so **the distance does not depend on the frame
   rate**; a slower machine only gives you more time to react.

### Scoring (`SkiJumpScore` `0x0936`)

- **Distance** D = accumulated speed / 256 / 26, in tenths of a metre.
- **Score = 3·D + 10·style**, in tenths. It is shown as e.g. "212.3".
- A crash keeps the distance and loses 18 style points.

| Flight | Distance | Score |
|---|---|---|
| perfect (posture 0 every frame) | 67.7 m | **223.1** |
| posture 1 whenever the speed is above 44 | 64.1 m | 212.3 |
| no mouse input (crash) | 49.9 m | 151.7 |

Reacting R frames after a wobble becomes visible gives (model, 60 Hz):

| R | 0 | 5 | 15 | 30 frames |
|---|---|---|---|---|
| Mean score | 222.4 | 219.1 | 212.4 | 200.3 |

### Best strategy

1. **Click to start and keep the button held.** That takes off at the first legal point at
   no cost. **Release it before the flight screen**: a held button blocks all mouse input.
2. **Watch the small attitude picture at the top right.** It shows 4 levels per direction;
   the jumper sprite shows only 2.
   - When the picture leans, flick the mouse **opposite**: up ↔ down, left ↔ right.
   - A wobble shows only from level 15, and costs style only from 43. You have about
     **28 frames (0.47 s)** after it appears.
3. If your current latch points **the same way** as a new wobble, it grows 3× faster. Your
   first opposite flick only clears the latch; **flick twice**.
4. React fast even to small leans: every frame at posture ≥ 1 costs distance.
5. **Be balanced at touchdown.** A crash (−18) costs far more than any wobble deduction (at
   most −3). After the speed falls to 44 (about frame 275), no new wobbles start; just cancel
   the last one.

---

## Bobsled

CODE 16 (setup) and CODE 8 (run), [source/Bobsled.pas](source/Bobsled.pas). Best (lowest)
of 3 runs.

### How it works

- **Track:** 26 segments, 358 track frames. Each frame has a curve severity of −2..+2
  (`Trak` 500; table in [events.md](events.md) §5).
- **Steering** is the **absolute horizontal mouse offset**, −18..+18 px, pinned around the
  centre (`BobsledRun` `0xa4a`).
  - The gain (`Sled` 500) is 0 for |offset| ≤ 3, then rises to 18 at full lock.
  - Positive steers toward the right wall.
- **The mouse button brakes.** Holding the start click brakes too.
- **Speed:**
  - Thrust is +384 per step, reduced by 36 × deviation × speed level (`BobsledReadInput`
    `0x56c`). Top speed is 0.5 track frames per step.
  - **The ideal line** is sled index **16 + 6·severity**: 4 / 10 / 16 / 22 / 28 (the rim is at
    0 and 32).
  - Deviation counts double on straights. Speed holds while the deviation is ≤ 3 in curves
    and ≤ 1 on straights; otherwise the sled slows to 0.25–0.375.
- **Sideways motion** each pass (`0x5c4–0x660`):
  - gravity pulls toward the centre;
  - **centrifugal force pushes up the outer wall** (3·severity·speed);
  - steering counters it.
  - On the finish straight, steering is ignored.
- **Crash:** touching the rim (index ≤ 0 or ≥ 32) on **5 passes in a row** crashes
  (`BobsledDrawFrame` `0x2a4–0x302`). The time becomes **99:59.0**, which is effectively a
  DNF.
- **Timing depends on the machine** (`BobsledPlayRun` `0x9c2–0xa0c`):
  - Each pass of the loop runs physics steps only for the ticks spent drawing, and it
    advances at most one track frame.
  - So a frame at top speed costs at least 3 ticks.
  - The code itself, not the machine, sets a floor of **about 18.5 s** for any run.

### Scoring

The time is real time at 0.1 s resolution. A crash shows 99:59.0. The best of 3 runs counts.

| Model (D = ticks per draw) | 1 | 2 | 3 |
|---|---|---|---|
| perfect line | 25.1 s | 19.1 s | 24.6 s |
| ideal steering with no lag | 25.4 s | 19.7 s | 24.6 s |

### Best strategy

1. **Start with a key,** or release the button at once. Never brake.
2. **Straights:** mouse centred (inside the ±3 px dead zone). Arrive centred: the first frame
   of each curve is a straight frame too.
3. **Curves:**
   - Let the sled **ride up the outer wall** first. Counter-steering early pins it low, and
     the speed drops.
   - Then hold it on the line, about 3/4 up the wall in ±2 curves (index 28 or 4) and
     halfway in ±1 curves (22 or 10). To do that, hold the mouse **about 14–15 px toward the
     inside** in ±2 curves and **about 6 px** in ±1 curves.
   - Use 16–18 px to come down, 12–13 px to drift up. Within ±3 of the line costs nothing.
   - Right-wall curves (steer left): segments 3, 7, 10, 16.
   - Left-wall curves (steer right): 1, 5, 8, 12, 17, 19, 23.
   - S-bends: 7→8 and 16→17.
4. **Exit early:** on the last curve frame, steer back to the centre.
5. **If you touch the rim,** go to full lock at once. You have 4 passes.
6. **Use the 3 runs:**
   - Run 1 safe: counter-steer from the start of each curve, 6 px on ±1 and 15 px on ±2
     curves. In the model this never crashed, but it was 30–50 % slower.
   - Runs 2 and 3: attack the line. A crash only costs that run.

---

## Summary

| Event | Attempts | Result | Theoretical best | Key to a top score |
|---|---|---|---|---|
| Hot Dog | 3, best | judges, max 10.0 | 10.0 (D then E, needs a slow machine); 7.2–7.3 at 60 Hz (single D) | hold the key, release in the 10-tick window |
| Biathlon | 1 | time + 5 s per miss | ≈ 38 s (inhuman); ≈ 55–60 s realistic | full speed into every climb; shoot with the drift parked at the clamp |
| Figure Skating | 1 | judges, max 5.8 | **5.8 guaranteed** with 15 elements | repeat Z jumps, tap once in the air |
| Free Skating | 1 | judges, max 5.8 | **5.8 guaranteed** with 29–40 elements | same, but stop before 41 |
| Ski Jump | 3, best | 3·distance + 10·style | 223.1 | flick opposite to the lean in the top-right picture; be level at touchdown |
| Bobsled | 3, best | time | ≈ 18.5 s floor; ≈ 19–25 s by machine | ride up the wall, then counter-steer; one safe run first |

---

## Corrections to events.md

[events.md](events.md) was drafted by earlier analyses and only spot-checked. Checking it
against the code for this guide found these errors. Each was confirmed in the source, and
all of them are now fixed in events.md.

**Hot Dog (§1)**
- The flight is always 63 moved frames (airborne at frame 17, down at frame 80), so at 60 Hz
  only one stunt fits. "Two different clean stunts give 100" needs a slower machine.
- Movement is per drawn frame (at most one per tick), not per tick.
- The release window is one 10-tick step. Releasing early (a tap) also costs −14.
- A held somersault loops and counts again (base 92).
- The start key stays queued, and so do keys pressed on the in-run.
- A key-down replaces the queued stunt.
- The stunt sounds are Q/C → 4, D/A → 5, Z/E → 2.

**Biathlon (§2)**
- On a range the cursor is **un**-confined (the full-screen pin is restored), not confined.
- Uphill screens load the flat VEIN 400 (VEIN 401 is never loaded). The drag is flat until
  x > 256, then −0x1000.
- After each range the speed is 0.
- The stride advances on its own and waits at push points. A push takes 5 strokes on flat,
  4 downhill and 3 on climbs.
- The sight drift is clamped to 0–120 px, and each shot delays the next heartbeat by 60
  ticks.
- The pulse tops out at 139 bpm.
- The target hit box is 15 × 14 px. Shooting a downed target counts as a miss.
- Screen loading does not count toward the time. Cmd-. is ignored on ranges.

**Figure and Free Skating (§3)**
- At 60 Hz there is **no** clean landing window for Q, E and C (air loops of 91, 121 and 113
  ticks against thresholds of 92, 122 and 116). Z has 80–83.
- Queued moves are taken at the end of a given frame, not at the end of the stride.
- Missing: the search-cursor **lockout**, the lack of key rollover, and the endless-spin trap
  (W in the 8th sit revolution).
- In the sit spin, W is ignored (and locks out) and D is a queued fall.
- n drops only for falls *during* an element.
- "Effectively: perform the 7 elements cleanly" is wrong: any 15 (Figure) or 29 (Free)
  elements give 5.8 through the floor.
- More than 40 elements is reachable in Free.
- Also: time-up at 3606/7206 ticks; Cmd-. scores 0; speed affects nothing but the display.

**Ski Jump (§4)**
- Landing needs 3 s **and** speed ≤ 40, not "or". The speed decides, so the distance is
  frame-rate independent.
- A balanced jump is 67.7 m and the maximum score is 223.1, not about 38 m / 134.
- The missed take-off ends on the floor flag of the actor's move routine, not on a sprite
  collision.
- The jumper sprite and the attitude picture are swapped in the draft: the **picture** has
  4 levels, the jumper 2.
- A wobble's deduction applies only when the posture returns to 0, and it resets the
  wobble.

**Bobsled (§5)**
- The physics is **not** frame-rate independent: steps happen only for ticks spent drawing,
  one track frame per pass at most.
- At top speed there are at most about 20 track frames per second, not 30.
- The best possible time is about 18.5 s, not about 12.5 s.
- Steering, the crash count and the input are per *pass*, not per tick.
- A deviation of 3 still holds top speed.
- A crashed sled can slide over the finish line; the time is 99:59.0 either way.
- Holding the start click brakes.
