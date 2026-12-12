# Winter Games (Mac, 1985) – sprite & animation engine formats

All values are big-endian. Code addresses are `CODE n +0xOFF`, relative to the code start
(the offsets in the address comments of the sources in [source/](source/)). `A5-nnn` means application globals.
Everything here comes from the code or the resources.

The parser and renderer is `tools/anim.py`. Its output goes to `extracted/anim/<File>.json` and
`extracted/anim/<File>_ASer_<id>.gif`. Each GIF is drawn at 2x. A red cross marks the object position,
which is the anchor point the hotspots are relative to.

## 1. Loading an event (CODE 5)

`CODE 5 +0x1a6 LoadEvent(baseId, bigLists, fileName)` (OpenEventOverlay; arguments in Pascal order, the first pushed first) is called by every event segment. Reconstructed in [source/Overlay.pas](source/Overlay.pas); the stepper (CODE 6) in [source/Animation.pas](source/Animation.pas). For example,
Opening uses `baseId=100` (CODE 18 +0x08), HotDog 300, Biathlon 400 and SkiJump 700. It does the following:

1. `_OpenResFile(fileName)`, then stores the refnum in `A5-500`.
2. `A5-326` = **SPIN** list `baseId`, loaded by `LoadList(baseId,'SPIN','SPat')` (+0x09c → +0x000).
3. Computes the largest save-under buffer over all sprites with `+0x118` / `+0x0cc`:
   `((width_words & 0x7FFF)+1) * height * 2 + 8`. It allocates a decompression scratch buffer of
   `max*2+20` bytes (`A5-498`) and two save-under buffers (`A5-360[0..1]`). The first byte of each
   buffer is set to `0xFF`, meaning empty.
4. `A5-330` = **ANIN** list `baseId`, loaded by `LoadList(baseId,'ANIN','ASer')` (+0x17c).
5. `A5-334` = `SndT baseId`, which is handed to the sound code (CODE 3).

`LoadList` (`CODE 5 +0x000`) works like this:

- It calls `GetResource(listType,id)` and reads the word `n`.
- It allocates `4n+2` bytes and stores `n-1` in the first word.
- For each id it calls `CODE 4 +0x130`, which runs `GetResource(elemType,id)` and then `DetachResource`. The engine tries the private "sprite zone" first and the application zone second.
- If loading fails, it calls `_SysError(-108)`.
- At the end it calls `ReleaseResource` on the list.

The in-memory list is `int16 last; Handle h[last+1]`.

The sprite zone (`CODE 4 +0x036`) is a heap zone that `_InitZone` places at `(ScrnBase+0x5580) ^ 0x8000`
with 0x2A80 bytes. That is the gap between the end of the alternate screen buffer and the start of the main
screen, so sprite data lives in otherwise unused screen RAM.

## 2. Resource formats

### SPIN – sprite list
| off | type | meaning |
|---|---|---|
| 0 | int16 | count `n` |
| 2 | int16[n] | SPat resource ids. List index `k` is the "frame number" that ASer uses |

All SPat ids in all files exist. SPIN 600 (Skate) lists 657 twice. Index 54 of SkiJump is SPat 9999.
BobSled has three SPIN lists (500–502), which are loaded by its own segment.

### ANIN – animation list
Same layout as SPIN, but the ids are **ASer** resources. The animation number that game code passes to
`SetAnim` is an index into this list (`CODE 6 +0x000`, which returns NULL when out of range).
Duplicates are allowed. For example, HotDog is `300,301,301,303,304,303,306,307,308,309,300`.

### SPat – sprite pattern (already decoded by `tools/spat.py`)
The header is `int16 hot_x, int16 hot_y, uint16 (bit15 packed | width_words), uint16 height`.

`GetSprite(index, spinList)` is at `CODE 4 +0x206`. If the index is out of range, it is replaced by 0.
If bit 15 is set, `+0x172` copies the 8-byte header into the scratch buffer `A5-498`. It then calls
`_UnpackBits` twice, each time for `width_words*2*height` bytes: once for the image plane and once
for the mask plane, so each plane is a separate continuous stream. Finally it clears bit 15.
Packed sprites are therefore decompressed again every time they are drawn.

### ASer – animation series
| off | type | meaning |
|---|---|---|
| 0 | u8 | flags (copied into the actor at SetAnim, and game code can change it) |
| 1 | u8 | default delay in ticks (1/60 s), used when not in pair mode |
| 2 | int16 | `last` = index of the last data byte (data length − 1) |
| 4 | u8[last+1] | data |

Flag bits, from `CODE 6 +0x084`:

| bit | meaning |
|---|---|
| 0x01 | step forward (cursor += step) |
| 0x02 | step backward (cursor −= step). If neither 0x01 nor 0x02 is set, the cursor never moves on its own, and event code sets it directly (for example SkiJump 700/800, which are posture tables indexed by angle) |
| 0x04 | wrap: when the cursor goes past the end it goes to 0, and before the start it goes to `last` |
| 0x08 | ping-pong: `flags ^= 3` reverses direction, and the cursor becomes `step` or `last-step` |
| 0x80 | pair mode: data is a list of `(frame, ticks)` pairs and step = 2. Durations are signed bytes |
| (none of 0x04/0x08) | at the end the cursor stays where it is (hold the last frame) |

Data bytes:

* `0..127`: frame = index into the SPIN list.
* negative (`0x80..0xFF`): **relative jump**. When a step lands on a negative byte at index `j`, the
  cursor becomes `j + (signed)byte`. The jump is not re-checked, and the duration is then read from the target.
  A negative byte is used either for a loop (`fd` loops back 3 entries, `f8` loops back 4 pairs) or as a
  hold point (`ff`, or `fe` in pair mode, which re-shows the previous entry forever).
  Event code moves past a marker by setting `cursor = j+1`. Biathlon does this in `CODE 15 +0xab6`:
  "if data[cursor] < 0 then cursor++", and it also plays sound 5 and scores the stride. The hold markers
  are what make the player-driven stride and turn animations work.
  For example, Biathlon 400 is `00 ff 01 02 03 04 05 ff 06 07 08 09`, and HotDog 303 has `... 0d 0a fe 02 0a ...`.

Examples:
* Opening 100: `85 06 0013 | 00 03 01 02 02 03 04 07 05 03 06 03 07 02 08 03 09 07 0a 03`.
  This is pair mode, forward and wrap: frame 0 for 3 ticks, frame 1 for 2 ticks, and so on. It is a 10-frame running cycle.
* Opening 140: `81 08 000c | 17 5a 18 64 19 08 1a 08 1b 08 1c 08 f8`. It plays two long frames, then
  loops frames 0x19..0x1c forever, because `f8` jumps back 8 bytes.
* Biathlon 403: `00 3c 0000 | 14`. This is a static single frame.

### Actor record (in RAM, 14 bytes) and the stepper
`SetAnim(actor, animIndex, aninList, spinList)` is at `CODE 6 +0x03a`. (Arguments here are in Pascal declaration order: the first one is pushed first. Ghidra names: SetAnimation, StepAnimation, GetVEIN, MoveActor.)

| off | type | meaning |
|---|---|---|
| 0 | long | tick of the next step (set to `TickCount` at SetAnim, so the first `StepAnim` advances immediately) |
| 4 | Handle | ASer (`ANIN[animIndex]`) |
| 8 | u8 | cursor (index into the ASer data) |
| 9 | u8 | working copy of the ASer flags |
| 10 | Handle | SPIN list |

`StepAnim(actor, tick)` is at `CODE 6 +0x084`. If `tick < next` it returns. Otherwise it moves the
cursor using the rules above and applies a jump if it lands on one. It then sets
`next = tick + (pair ? (s8)data[cur+1] : delay)`.
`CurrentSprite(actor)` is at `CODE 6 +0x1dc` and returns `GetSprite(data[cursor], spin)`.

The GIFs replay this logic. Each jump marker is taken twice and then released, to imitate the game code,
so you can see the whole series. Series without a direction flag are shown entry by entry with a delay
of at least 8 ticks. `playback.end` in the JSON is one of `cycle`, `hold` or `manual`.

### VEIN – motion record (56 bytes = 2 axes × 7 Fixed)
This is loaded verbatim into the start of the object record by `CODE 4 +0x2aa LoadVEIN(dest, id)`
(14 longs). It is integrated by `CODE 4 +0x886 Move(obj, flagsPtr)`.

| off | X axis | off | Y axis | meaning (16.16 fixed) |
|---|---|---|---|---|
| 0 | accel | 28 | accel | added to vel every call |
| 4 | vel | 32 | vel | clamped to [vmin,vmax] |
| 8 | vmin | 36 | vmin | |
| 12 | vmax | 40 | vmax | |
| 16 | pos | 44 | pos | `pos += vel`, clamped to [pmin,pmax]. The **high word is the pixel coordinate** passed to the blitter |
| 20 | pmin | 48 | pmin | |
| 24 | pmax | 52 | pmax | for Y, this is overwritten every frame by the LIMT floor |

`Move` flags word (high byte = control input, low byte = result). `Move` (`CODE 4:0x886`) reads the word, clears the low byte (`0x894-0x896`) and writes the whole word back (`0x8dc`); bits 12-15 pass through unchanged. Each axis is two `AddClamp` calls (`0x8ec`): `vel = clamp(vel+accel, vmin, vmax)`, then `pos = clamp(pos+vel, pmin, pmax)`. Each call shifts the low byte left by 2 and sets bit 0 (below min) or bit 1 (above max). Both tests are strict and signed: a flag is set only when the sum goes *past* the limit, and it is set again every frame while the velocity keeps pushing into the limit.

| bit | meaning |
|---|---|
| 0x0800 | skip X, do the Y axis only (`0x898`); takes priority over 0x0400 |
| 0x0400 | skip Y, do the X axis only (`0x8b6`); the X result bits are shifted (`asl.b #4`) to the positions they have in a two-axis call |
| 0x0200 | X bounce: negate x.vel if x.pos was clamped at either limit (`0x8a4-0x8b2`) |
| 0x0100 | Y bounce: negate y.vel if y.pos was clamped (`0x8ca-0x8d8`) |
| result 0x80 / 0x40 | x.vel clamped at vmax / vmin |
| result 0x20 | x.pos clamped at **pmax**: the actor has reached its right-hand X limit. Hot Dog (VEIN 300, pmax 470), Biathlon (pmax 512, the right screen edge) and Ski Jump (512 on the in-run, 420 in the flight view) return this bit from their frame routines as "reached the end of the screen" |
| result 0x10 | x.pos clamped at pmin (left limit) |
| result 0x08 / 0x04 | y.vel clamped at vmax / vmin |
| result 0x02 | y.pos clamped at pmax, the lower limit, which is the LIMT floor: "on the ground / landed" (Hot Dog, Ski Jump, Skating) |
| result 0x01 | y.pos clamped at pmin (upper limit) |

The events call `Move` twice per frame: first with 0x0400 (X only; they read 0x20), then with 0x0800 (Y only; they read 0x02), with the ground lookup (`GroundHeightAt`, which rewrites Y pmax) in between. Bobsled calls `Move` with 0 (both axes) and ignores the result. The Opening tests `& 0x30` (either X limit) and `& 0x21`.

Example, Opening 100:

- X: accel 0, vel 0, vel range ±10, pos 500, range 130..600.
- Y: accel 0, vel 3, vel range ±8, pos 304, range 0..342.

Skate's VEINs are read by CODE 7/8 (`+0x636`, `+0x80e`) with their own code. Their meaning is not analysed here.

### Object record
The record layout is the same in all events: main player at `A5-416`, Opening extras at `block + 78*i`.

| off | size | meaning |
|---|---|---|
| 0 | 56 | VEIN motion |
| 56 | 2×4 | save-under buffer pointer for screen page 0 and page 1 |
| 64 | 14 | actor (see above) |

### LIMT – floor polyline
| off | type | meaning |
|---|---|---|
| 4k+0 | int16 | y of point k |
| 4k+2 | int16 | x of point k (ascending) |

There is no count word. `CODE 6 +0x254 LoadLIMT(id, startIndex)` keeps the resource handle and sets
the current segment. `CODE 6 +0x29e Floor(obj)` advances the segment while `obj.x > x1`. It returns
TRUE when the segment changed (HotDog `CODE 14 +0x142` counts these). It then writes
`y0 + (x-x0)*(y1-y0)/(x1-x0)` into the integer part of **Y pmax** (`obj+52`). The ground therefore
caps Y, and `Move` reports landing with result bit 0x02. Vertical steps are encoded as two points
1 px apart, for example Opening `(243,150) (256,151)`. There is no end-of-list check.

### ManT – Opening only (26 bytes, only the first 24 used)
`CODE 18 +0x1b6` copies 6 longs into `block+474`. At `CODE 18 +0x3b2..0x44a`, each time the torch-bearer's
cursor changes from `c_old`, the code does `obj.x -= (s8)ManT[c_old]` (and only while in state < 2).
The non-zero entries are index 4 = 62 and 6 = 5 (stride 1), and 14 = 60 and 16 = 5 (stride 2). These match the
foot-plant changes of the running cycle in ASer 100, where hot_x jumps from about −41 to −1. So the
runner moves left by whole strides while the planted foot stays fixed. In other words, ManT is a
per-frame step table.

### Sect – Biathlon course map
| off | type | meaning |
|---|---|---|
| 0 | int16 | last section index (31 → 32 sections) |
| 2 | int16[] | section type: 0 flat, 1 up, 2 down, 3 shoot |

The course map is used at `CODE 15 +0x864`:

- The type selects the background PICT ("Bflat.pic", "Bup.pic", "Bdown.pic" or "Bshoot.pic").
- Then `CODE 4 +0xdec InitPlayer(anim=type, VEIN 400+type, LIMT 400+type)` runs. For "up" the code
  passes VEIN 400 and LIMT 401 instead.
- On the last section the finish sprite (SPIN index 23) is drawn.

### Part / Trak / Sled (BobSled)
These are loaded by BobSled's own code (CODE 16), not by the generic loader. `tools/anim.py` dumps
them as raw words; `tools/bobsled_track.py` decodes them. The layouts are known from the code
(types `TrakSegment`, `PartFrame` and `SledTable` in [source/Bobsled.pas](source/Bobsled.pas)):

* `Trak` 500: 26 × `(part type, repeat count)` bytes, the course.
* `Part` 500–504 (part type 0–4): 4-byte frames `(picA, picB, severity, unused)`. picA indexes
  SPIN 501 and picB SPIN 502, the two background pieces of the chute view; severity is the curve
  strength −2..+2. Type 0 is the finish (the FINISH banner approaches, SPat 510–516), 1 a plain
  straight, 2 a straight under a spectator bridge (SPat 500–507), 3 and 4 curves.
* `Sled` 500: `(centre index 16, max index 32)`, then 33 × `(dx, dy, frame, steerGain)` bytes, one
  per sled position across the chute; column 4 doubles as the steering gain curve.

See [events.md](events.md) §5 for how they are used.

## 3. Drawing engine

* **Double buffering by hardware page flip.** There are two GrafPorts: `A5-314` (main screen) and
  `A5-206` (alternate screen buffer). Each frame:
  1. Event code waits until the VBL flag `A5-1149` is clear.
  2. It draws into the hidden page. `A5-1150` says which page that is.
  3. It sets `A5-1149 = 1`.

  The VBL task (`CODE 1 +0x72a`, installed by `+0x6ea`) then toggles VIA port A bit 6 (`vBase+0x1E00`)
  to swap the displayed page. Sprites are never drawn with CopyBits. CopyBits is only used for
  backgrounds, the status bar and the score boxes.
* **Custom blitter `CODE 4 +0x56e DrawSprite(bitmap, spat, save, x, y)`.**
  * The drawing position is `x+hot_x, y+hot_y`, so the hotspot is the negative offset from the object
    position to the top-left corner of the sprite.
  * It clips to the top and bottom of the bitmap and to the left and right edges at word granularity.
  * It shifts each 16-bit word by `x & 15` (`ror.l`), across two words.
  * Each word is drawn as `dst = (dst & ~mask) | image`, so mask bit 1 means opaque and image bit 1 means black.
  * It saves the destination words to the save-under buffer first. The record is
    `int16 words-1, int16 rows-1, long dstAddr, words…`, or `-1` if the sprite is fully clipped.
* **`CODE 4 +0x6aa Restore(save)`** copies the saved words back (it uses `ScreenRow` from low memory
  at 0x106). Restores are LIFO: Opening restores the extras 5..0, then the player, and draws in the
  reverse order. Draw order equals layering, and the last drawn sprite is on top.
* **`CODE 4 +0x6de DrawOpaque` and `+0x810 ErasePattern`** form an alternative pair. `DrawOpaque` ignores the
  mask (mask = 0xFFFF, so the image is copied as a rectangle) and records only the rectangle and y.
  `ErasePattern` erases that rectangle with the 8×8 background pattern kept in ToolScratch (0xA3C) instead of
  restoring saved pixels. This pair draws, over plain backgrounds: the skater and the marker on the ice (CODE 7), the two
  chute pieces, the speed icon and the steering marker (CODE 8), the attitude icon and the
  mouse-direction icon (CODE 17), and the Biathlon heart (CODE 15). Every other sprite is drawn
  masked with save-under (the calls are in [source/](source/)).
* **Frame timing.** Animation steps are tick-based (`TickCount`, 60 Hz) and independent of the
  drawing rate. Physics (`Move`/`Floor`) runs once per drawn frame. HotDog, for example, limits drawing
  to at most once per tick through `A5-338`.

## 4. Typical per-frame sequence (Biathlon `CODE 15 +0x5e2..0x6c6`, Opening `CODE 18 +0x246..`)
1. Wait for the page flip, then select the hidden-page port.
2. `Restore(obj.save[page])` for each object, in reverse order.
3. For each object, `DrawSprite(port.portBits, *CurrentSprite(actor), obj.save[page], obj.x, obj.y)`.
4. Set the flip flag.
5. `StepAnim(actor, TickCount)`.
6. `Move(obj, flags)` with flags = 0x0400 (X only).
7. `Floor(obj)`.
8. `Move(obj, flags)` with flags = 0x0800 (Y only).
9. Check the result bits and switch animations with `SetAnim` (for example landing or crash).
