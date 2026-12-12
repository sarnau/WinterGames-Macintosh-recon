# Bugs and quirks in the original code

This document covers mistakes and oddities in Epyx's own 1985 code (Lisa Pascal, 68000), not in the reverse-engineering tools. Every entry is based on the code; the routine's source in [source/](source/) carries the same addresses. Addresses are `CODE seg:offset`, with the offset counted from the code start (resource offset 4). Function names are the Ghidra names; the MacsBug name follows in parentheses where the build kept one.

How to read the excerpts: in an indexed operand the disassembler prints the displacement in **hex without a prefix**. For example, `%a0@(22,%d1:w)` means displacement 0x22 = 34.

Each entry is labelled:

- **Visible:** the player can see the effect.
- **Conditional:** the effect depends on a register value that the game code never sets. That value cannot be determined from the code alone.
- **Latent:** a real defect that has no visible effect in this program. The reason is given.
- **Quirk:** odd behaviour that may be intended.

---

## 1. Bugs with a visible effect

### 1.1 Time-event world records use `≤`, and the shipped records file is all zeros

*Visible.* `CheckWorldRecords`, CODE 21:0x0094–0x010c.

```
 9e: 222c 0004   movel %a4@(4),%d1            ; player's result
 a6: b2b0 0000   cmpl %a0@(0,%d0:w),%d1       ; vs stored record
 aa: 5ec0        sgt %d0                       ; d0 = result > record
 ae: 1a00        moveb %d0,%d5
 b0: ba2e ff48   cmpb %fp@(-184),%d5           ; == "higher is better"?
 b4: 6656        bnes 0x10c                    ; no -> not a record
```

The test is `(result > record) = higherIsBetter`. For score events a record must be strictly greater. For time events (Biathlon, Bobsled) it is `NOT (result > record)`, i.e. `result ≤ record`. That has two consequences:

- A time equal to the record counts as a new record. When players tie, the later player number takes it.
- The `World Records` file on the original disk is all zeros, so Biathlon and Bobsled show a 0:00.0 record. No real time is ≤ 0, so **those two records can never be set** from the shipped disk. When the game creates the file itself it writes 99:59.9 (`0x00633B09`) for the two time events (CODE 20:0x00ca–0x00d2). The unprotected image applies the same value for Biathlon and 99:58.9 for Bobsled (see 1.2).

See README.md ("Notable bug"), docs/events.md ("World Records file") and docs/protection.md.

### 1.2 A crashed Bobsled run beats a freshly created time record

*Visible (follows from 1.1).* `BobsledPlayRun`, CODE 8:0x0996–0x09b0.

```
 996: 4a2d fc8a        tstb %a5@(-886)                     ; crashSide
 99a: 6716             beqs 0x9b2
 9aa: 21bc 0063 3b00   movel #6503168,%a0@(4,%d0:w)        ; result := 0x00633B00
```

A crash sets the run time to 0x00633B00 = 99:59.0. The default record the game writes is 0x00633B09 = 99:59.9 (CODE 20:0x00ca). Nothing in the record check (1.1) excludes crashed runs. So with a freshly created records file, the first competitive Bobsled event sets a "New World Record" of 99:59.0 even if every run crashed. Sound 18 plays, the banner is shown, and the file is rewritten. Biathlon has no DNF time, so this affects Bobsled only.

**Avoided in `Winter Games (unprotected).dc42`.** That image fixes 1.1 by writing default records, and it gives Bobsled 99:58.9 (`0x00633A09`) instead of the game's 99:59.9, so a crashed run (99:59.0) no longer counts as a record while every real run still does. The bug remains in the original game whenever it creates the records file itself. On the original disk, with its all-zero file, 1.1 hides 1.2.

### 1.3 Figure/Free Skating: an element-count floor overrides the score cap

*Visible. It is not clear whether this is intended (see docs/events.md, "Floor rule").* `SkateScore` (SCORING), CODE 7:0x10ac–0x119a.

```
10b4: 3c05        movew %d5,%d6           ; d6 = elemCount (falls already subtracted)
10c6: e540        aslw #2,%d0             ; Figure: d6 = 4*n   (Free: 2*n at 0x111c)
118c: be6e ffd8   cmpw %fp@(-40),%d7      ; cap: d7 = min(d7, cap)
1192: 3e2e ffd8   movew %fp@(-40),%d7
1196: bc47        cmpw %d7,%d6            ; d6 > d7 ?
119a: 3e06        movew %d6,%d7           ; then d7 = d6
```

The code first caps the base score (60 for Figure; `60 − stumbles/2 − 2·falls` for Free) and then raises it to at least 4·n (Figure) or 2·n (Free). Here n is the number of elements started, less falls. The floor comes after the cap, so it can push the base above the cap. In Figure Skating, 15 or more non-fall elements give a base of at least 60. JudgeScore (CODE 9:0x002c, max 58) then returns 58 from every judge, whether or not the elements were varied and whatever the stumble deductions. Repeating one jump 15 times in the 60 seconds would score the maximum. Free Skating needs 29 or more elements in 120 seconds. This follows from the code and was not tested at runtime.

### 1.4 Figure/Free Skating: an unmapped key is read as a fixed but arbitrary direction

*Conditional.* `SkateReadKeys` (GETJOY), CODE 7:0x0c4c–0x0d40.

```
 c50: 48e7 0300      moveml %d6-%d7,%sp@-     ; d7 saved, not initialised
 d10: 671a           beqs 0xd2c               ; last key test ('z')
 d12: 6022           bras 0xd36               ; no match: d7 unchanged
 d36: 4280           clrl %d0
 d38: 1007           moveb %d7,%d0
 d40: 1b40 fcac      moveb %d0,%a5@(-852)     ; keyCur := d7 | 0x10
```

`CASE key OF` handles QWEASDZXC in both cases and has no `OTHERWISE`. Any other key goes down (space, digits, arrows, Return…) and stores `D7 | 0x10` as a new "pressed" joystick state. D7 is restored on exit, so its value at this point is always the caller's D7. No routine on the call chain `Main → RunState → SkateMain → SkatePlayRun → SkateHandleInput` writes D7, so it is the value D7 had when CODE 1 `Main` started. That value is left behind by the copy-protection loader (CODE 21494:0x00e4 puts a resource handle in D7; CODE 17886 runs after that). `SkateApplyTransition` (7:0x0bac) uses the low nibble as a direction. So an unmapped key acts like one fixed direction (0–15) for the whole session. If that nibble matches a transition, the skater turns, jumps or falls. In the spin loops, where the move graph sends most other inputs to a fall, an unmapped key may cause a fall. The exact direction cannot be settled statically.

### 1.5 Biathlon: push power is capped with a signed compare, so it never builds up

*Visible (gameplay).* `BiathlonStepFrame`, CODE 15:0x07fa–0x0810; values from `BiathlonSetTerrainPush`, CODE 15:0x058c–0x05bc.

```
 58c: 3b7c a100 fc8e movew #-24320,%a5@(-882)  ; pushCap := 0xA100 (flat; uphill too)
 592: 3b7c 0c00 fc8c movew #3072,%a5@(-884)    ; pushInc := 0x0C00
 7fa: 302d fc8c      movew %a5@(-884),%d0
 7fe: d06d fc8a      addw %a5@(-886),%d0       ; pushPower + pushInc
 80a: b06d fc8e      cmpw %a5@(-882),%d0
 80e: 6f06           bles 0x816                ; signed: <= cap?
 810: 3b6d fc8e fc8a movew %a5@(-882),%a5@(-886) ; no: pushPower := cap
 ad4: c0bc 0000 ffff andl #65535,%d0           ; the stroke adds it UNSIGNED to x.vel
```

Push power is meant to grow by `pushInc` on each frame while the next stride frame is a push frame, up to `pushCap`, and the stroke onto the push frame adds it to the skier's velocity as an unsigned fraction (0xA100 ≈ 0.63 px/frame on flat ground and uphill, 0xF100 ≈ 0.94 downhill). The increments (0x0C00 flat, 0x1F00 downhill) would take about 13 and 8 frames to reach the cap: a rhythm element. But the three fields are 16-bit INTEGERs and the cap test is a signed `ble`. As INTEGERs the caps are negative (−24320, −3840), so after the first frame of build-up `pushPower` (3072 or 7936) is already "above" the cap and is set to it. Uphill, the increment 0xA000 (−24576) stays below the cap for one frame and wraps past 0x7FFF on the second, which also ends at the cap. So every push gives the full cap, as long as at least one frame was drawn after the stroke that led up to it; a stroke onto the push frame before any frame was drawn gives nothing (the power is reset by every stroke, 15:0x0b02). How fast the player strokes therefore matters only through the number of strokes, not their timing. The intended build-up would have needed unsigned compares (`bls`) or LongInt fields. This follows from the code and was not tested at runtime.

### 1.6 Skating: a stumbled spin plays the other spin's exit animation

*Visible.* `SkateEnterMove` (SETPTRS), CODE 7:0x0ed0–0x0eee.

```
ed0: 4280           clrl %d0
ed2: 102d fc77      moveb %a5@(-905),%d0     ; curCategory
ed6: c0bc 0000 0001 andl #1,%d0
edc: 4a80           tstl %d0
ede: 660a           bnes 0xeea
ee0: 41fa f508      lea %pc@(0x3ea),%a0      ; even: record 0x3ea
eea: 41fa f5c2      lea %pc@(0x4ae),%a0      ; odd:  record 0x4ae
```

A spin left at a count other than 7 is sent to a stumble record. The record is picked by the parity of the category. Record 0x3ea plays sprites 16, 15, 14, 13, the same unwind as the clean camel-spin exit 0x404. Record 0x4ae plays 22, 21, 20, the same as the clean sit-spin exit 0x4c8. Both then add sprite 59 for 30 ticks and go on to backward skating. So a stumbled **sit spin** (category 2, even) stands up the way the camel spin does, and a stumbled **camel spin** (category 1, odd) the way the sit spin does. Only the combination (category 7, odd), which ends in the sit spin, gets the matching animation. A parity test cannot serve 1, 2 and 7 correctly; "odd = camel" would have been right for two of the three instead of one. The penalty (stumble, 2 points) and the next state are the same either way. **Effect: a short wrong animation only.**

### 1.7 Results: ties are not ranked in player order

*Visible.* `RunResultsDialog`, CODE 21:0x0316–0x03e2.

```
32e: 302e ffca      movew %fp@(-54),%d0      ; i (numPlayers downto 2)
332: 5340           subqw #1,%d0
334: 3d40 f9a2      movew %d0,%fp@(-1630)    ; FOR j := 1 TO i-1 (limit temp)
35c: b0ae ffc6      cmpl %fp@(-58),%d0       ; rank[i].score vs rank[j].score
378: 2006           movel %d6,%d0            ; higher-is-better flag
37a: c02e ffc0      andb %fp@(-64),%d0       ;   AND greater
388: 8001           orb %d1,%d0              ; OR (NOT higher AND less)
38a: 6740           beqs 0x3cc               ; else no swap
```

The ranking compares entry i with every earlier entry j and swaps the two, even when they are not neighbours. Swapping across a gap can move a player past an equal score. With results 50, 58, 58 for players 1, 2 and 3, the first pass swaps players 3 and 1 (58 > 50). Player 3 is then ahead of player 2 and is never compared with player 2 again on equal terms: the order is 3, 2, 1. A stable sort would give 2, 3, 1. The same happens for times (7.0, 5.0, 5.0 gives 3, 2, 1). Ties among the best players are common in the judged events: 5.8 is the Figure and Free Skating maximum and 10.0 the Hot Dog maximum. **Effect: on a tie the medal can go to the later player, depending on the scores of the others.** The final standings (state 14) use the same sort on the medal points. docs/events.md had said ties keep player order.

### 1.8 Judges: the Total box is never framed

*Visible (cosmetic).* `ShowJudgesScores`, CODE 9:0x00b4–0x00dc.

```
0b4: 4247           clrw %d7                 ; FOR j := 0 TO 7: frame a box, move it 50 right
0d2: 3d7c 0011 fff2 movew #17,%fp@(-14)      ; r.right := 17
0d8: 486e ffec      pea %fp@(-20)
0dc: a8a1           _FrameRect               ; r = (left 425, right 17): empty
```

After the eight judge boxes the rectangle has been moved to left 425, right 471, which is where a ninth box for "Total" belongs (the panel's inner edge is at 487). The code then sets its right edge to the constant 17 instead of a value near 487. A rectangle whose right edge is left of its left edge is empty, and QuickDraw's FrameRect draws nothing for it. **Effect: the eight judges' scores are boxed, the "Total" score next to them is not.** `r.right := r.right + 16` would give a box that ends at the inner edge.

### 1.9 Volume dialog: clicking the selected volume turns its button off

*Visible.* `UpdateVolumeRadios`, CODE 13:0x0024–0x0082.

```
058: a963           _SetCtlValue             ; the clicked button := 1
05a: 4a6c ffee      tstw %a4@(-18)           ; last <> 0 ?
05e: 671e           beqs 0x7e
074: a98d           _GetDItem                ;   item last
07c: a963           _SetCtlValue             ;   := 0, even when last = itemHit
07e: 396c fffe ffee movew %a4@(-2),%a4@(-18) ; last := itemHit
```

The routine turns the clicked radio button on and then the previously selected one off, without checking whether they are the same. When the player clicks the button that is already on, it is first set to 1 and then to 0, so no button is shown as selected. The volume itself is set correctly (`SetSoundVol(itemHit − 2)` runs first), and clicking the same button again gives the same result. The display is right again once another button is clicked. **Effect: clicking the current volume leaves the dialog with no volume marked.**

---

## 2. Latent bugs (no visible effect here)

### 2.1 Ski Jump: "on floor" flag read from a stale `moveFlags`

*Latent.* `SkiJumpDrawFrame`, CODE 17:0x01f4–0x0272.

```
1fc: 6614           bnes 0x212             ; phase <> 3 -> move
210: 674e           beqs 0x260             ; phase 3, tick not due -> skip both moves
212: 3d7c 0400 fffa movew #1024,%fp@(-6)   ; moveFlags is set only on the move path
260: 4280           clrl %d0
262: 302e fffa      movew %fp@(-6),%d0     ; read on both paths
272: 1b40 fc6a      moveb %d0,%a5@(-918)   ; onFloor := (moveFlags & 2) <> 0
```

In the flight view (phase 3) the jumper is not moved until `TickCount > flightMoveTick`. `SkiJumpFlightView` sets that to now + 170 (17:0x0388). On those frames the local word at `fp-6` is never written. `onFloor` is then computed from whatever an earlier call left in that stack slot. The variable is only read by `SkiJumpMissedTakeOff` (17:0x044c), which runs only in phase 1. Phases 1 and 3 never occur in the same attempt: phase 3 is entered only from the flight-view switch, and phase 1 only from the in-run (17:0x03ec). When phase 3 changes to 4 or 6 (in `SkiJumpFlight`, before the draw), the next draw moves the jumper and writes the flag again. **No visible effect.**

### 2.2 Ski Jump: HUD save-under writes 14 bytes past the event area

*Latent.* `SkiJumpDrawFrame`, CODE 17:0x0138–0x0160.

```
138: 3f3c 0100      movew #256,%sp@-        ; v
13c: 3f3c 0160      movew #352,%sp@-        ; h
140: 41ed fc6e      lea %a5@(-914),%a0      ; save-under buffer (hudSaveBuf)
14c: 3f3c 0030      movew #48,%sp@-         ; sprite 48 = SPat 1000
160: 4ead 0272      jsr %a5@(626)           ; DrawSpriteSaveUnder (4:0x56e)
```

SPat 1000 has hot spot (0,0), width 1 word and height 39 (header `0000 0000 0001 0027`). At h = 352, which is word-aligned, `DrawSpriteSaveUnder` writes an 8-byte header plus one word per row (4:0x0616–0x0626 header; 4:0x0664–0x0684 row loop; the extra trailing word is skipped when bit 17 is set): 8 + 39·2 = **86 bytes**. These run from A5-914 to A5-829. The event-private area ends at A5-843, so A5-842..-829 (players[0] bytes 0..13) are overwritten every frame. players[0] is Lisa Pascal's virtual origin of `players[1..8]`, not a real player. Ski Jump uses only its bytes +30 (deadline tick, A5-812) and +35 (posture, A5-807). No instruction in any segment reads A5-842..-829 directly. Every indexed access uses `curPlayer` or `numPlayers`, which are 1-based, or a loop from 1. The buffer is also never restored: the HUD sprite is redrawn in place every frame. **No visible effect.**

### 2.3 Skating: the airborne-marker sprite record writes 6 bytes past the event area

*Latent.* `SkateDrawFrame`, CODE 7:0x09b6–0x09de.

```
9b6: 3f3c 00c8      movew #200,%sp@-
9ba: 3f3c 00ff      movew #255,%sp@-
9be: 41ed fcb2      lea %a5@(-846),%a0     ; spriteScratch
9ca: 3f3c 003c      movew #60,%sp@-        ; sprite 60
9de: 4ead 026a      jsr %a5@(618)          ; DrawSprite (4:0x6de)
```

`DrawSprite` writes a 10-byte record (words at +0, +2 and +4, and a long at +6; 4:0x06fe, 4:0x0780–0x0784). At A5-846 the record covers A5-846..-837, which spills 6 bytes into players[0] bytes 0..5. As in 2.2, those bytes are never read; Skating uses only players[0] +30 and +35. **No visible effect.**

### 2.4 Skating: element list and counters have no bounds check

*Latent / theoretical.* `SkateEnterMove` (SETPTRS), CODE 7:0x0e18–0x0ea0.

```
e18: 102d fc78      moveb %a5@(-904),%d0             ; elemCount
e1e: 5240           addqw #1,%d0                      ; no upper limit
e20: 1b40 fc78      moveb %d0,%a5@(-904)
e9c: 41ed fc7c      lea %a5@(-900),%a0               ; elements[40]
ea0: 11ad fc77 0000 moveb %a5@(-905),%a0@(0,%d0:w)    ; elements[n-1] := category
```

The list is 40 bytes (A5-900..-861; cleared by the loop at 7:0x06fa–0x070c). Elements 41–48 would overwrite `landThreshold` (A5-860, the clean-landing tick per category, set with `_StuffHex` in SCORING). Elements 49 and later would overwrite more skating variables and then players[0]/players[1]. Free Skating allows it: a backward double jump with any key tapped in the air takes at most about 167 ticks, so 120 seconds hold more than 40 (docs/strategy.md). The bytes of `landThreshold` for categories 3–6 are elements 44–47. **Reachable in Free Skating; not tested at runtime.**

### 2.5 `MaxFrameBufSize`: running maximum never initialised

*Latent (conditional in principle).* CODE 5:0x0118–0x016e.

```
120: 4247        clrw %d7                 ; clears D7 (the per-frame size), not D5
15c: 3e00        movew %d0,%d7            ; size of this frame
15e: ba47        cmpw %d7,%d5             ; D5 = running max, never set
160: 6c02        bges 0x164
162: 3a07        movew %d7,%d5
16e: 3d45 000c   movew %d5,%fp@(12)       ; result
```

The routine clears a register, but not D5, the running maximum. D5 comes in from `OpenEventOverlay` (5:0x01fa), which has not set it yet: it assigns D5 only at 5:0x021c, after the call. So D5 is whatever the event's `Init` routine's callers left. The result is the true maximum or larger, never smaller, so the buffers are never too small. A large inherited value only wastes heap. It is used for `frameUnpackBuf` (size `2·max + 20`) and, with `bigLists`, for both save-under buffers. One bad case exists: if the inherited low word were between 16374 and 32767, the 16-bit `aslw #1; addw #20` at 5:0x0204 would wrap to a negative size and `NewPtrGapFirst` would fail. On the traced paths D5 is either its value at `Main` entry, or a small value set by `RunRegistration` or `RunResultsDialog`. The game evidently runs, so this does not happen in practice. **No visible effect observed.**

### 2.6 `HotDogPlayRun`: first frame uses an unset tick

*Latent (conditional in principle).* CODE 14:0x05a8–0x05f4.

```
5ac: 48e7 0300   moveml %d6-%d7,%sp@-     ; D6 saved, not initialised
5ba: 2f06        movel %d6,%sp@-          ; tick argument on the first pass
5c6: 4eba fa8c   jsr %pc@(0x54)           ; HotDogDrawFrame(tick, doMove)
5ee: a975        _TickCount
5f0: 2c1f        movel %sp@+,%d6          ; first assignment
```

On the first pass `HotDogDrawFrame` gets the caller's D6. It draws only if `tick ≥ nextFrameTick` (14:0x006e, signed), and it then sets `nextFrameTick := tick + 1`. The first pass is in phase 0, so `doMove` is false and nothing moves. If D6 is below `nextFrameTick` (set from `TickCount` when the event loads, 5:0x0284), the first frame is simply skipped and the loop continues normally after `WaitForStart`. If D6 were a large positive number, `nextFrameTick` would be pushed into the future and the run would stop drawing and moving until `TickCount` caught up. As with 1.4, D6 is whatever `Main` received from the loader; no routine on the chain writes it. Hot Dog is known to play normally, so in practice the first-frame draw is skipped or harmless. **No visible effect in practice.**

### 2.7 `BiathlonScore`: unset D7 stored into the format temporary

*Latent.* CODE 15:0x0cde–0x0d68.

```
cde: 42ae fff8   clrl %fp@(-8)            ; tmp := 0
cf2: 3d47 fffa   movew %d7,%fp@(-6)       ; low word := D7 (never set)
d30: 1d6d fc81 fffb moveb %a5@(-895),%fp@(-5) ; low byte := misses
d4c: 4ead 0222   jsr %a5@(546)            ; FormatScore(tmp, 14)
d68: 3d40 fffa   movew %d0,%fp@(-6)       ; low word := 50*misses
d78: 4ead 0222   jsr %a5@(546)            ; FormatScore(tmp, 11)
```

When `FormatScore(tmp, 14)` is called, byte `fp-6` still holds bits 8–15 of the unset D7. Format 14 (`FormatScore` case 6) prints only the low byte (`Append2Digits((char)score)`), and format 11 (case 3) uses only the low word, which has been completely overwritten by then. **No visible effect.**

### 2.8 `RunEventSelect`: CASE without OTHERWISE

*Latent.* CODE 12:0x0150–0x01a2.

```
150: 302e fffe   movew %fp@(-2),%d0       ; itemHit
154: 5340        subqw #1,%d0
156: 6b48        bmis 0x1a0               ; item < 1: skip CASE, D7 unchanged
158: 0c40 0007   cmpiw #7,%d0
15c: 6e42        bgts 0x1a0               ; item > 8: same
1a0: 4a07        tstb %d7                 ; event to toggle (8..13), 0 = none
```

Items 1–2 clear D7 and items 3–8 set it to event states 8–13. Any other item would reuse the previous D7, or the caller's D7 on the first pass, and toggle that event again. In DITL 301 item 9 is a **disabled** static text ("Select Event"), and `ModalDialog` returns only enabled items. **Unreachable; no visible effect.**

### 2.9 `OpenRecordsFile`: clears 169 bytes of a 168-byte buffer

*Latent.* CODE 20:0x00b2–0x00c8, only when the World Records file is missing.

```
0b2: 3d6e fffc ffe2 movew %fp@(-4),%fp@(-30) ; limit := count (168)
0b8: 4246           clrw %d6                 ; FOR i := 0 TO limit
0bc: 4214           clrb %a4@                ;   p^ := 0
0be: 528c           addql #1,%a4             ;   p := p + 1
0c4: bc6e ffe2      cmpw %fp@(-30),%d6
0c8: 6ff2           bles 0xbc                ; i <= 168: 169 passes
```

The loop runs from 0 to count inclusive and clears one byte past the caller's buffer. The only caller that can create the file is the first one to open it: CheckWorldRecords (CODE 21, buffer A6-182..-15, extra byte A6-14) or RunWorldRecords (CODE 22, buffer A6-172..-5, extra byte A6-4). In both frames that byte is a slot the compiler reserved for register variables and never uses. **No visible effect.**

### 2.10 `RunEventSelect`: in "Compete in ALL Events" the event dialog is never disposed

*Latent.* CODE 12:0x0098–0x00ac.

```
098: 4a2d fe00      tstb %a5@(-512)          ; compMode = ALL ?
09c: 6612           bnes 0xb0
09e: 3b7c 7f80 fdfe movew #32640,%a5@(-514)  ;   pendingStates := [7..14]
0a4: 1f3c 0001      moveb #1,%sp@-
0a8: 4ead 01da      jsr %a5@(474)            ;   SetState(1)
0ac: 6000 01be      braw 0x26c               ;   to the end: no DisposDialog
```

State 3's Enter routine (`EnterEventSelect`) always opens DLOG 301 with GetNewDialog. In ALL mode the Run routine sets the pending events and leaves without disposing the dialog; the other two modes dispose it at 0x0244. Nothing else does: SetState, the sequencer and OpenGameDialog don't dispose `curDialog`, and the next dialog simply overwrites the pointer. DLOG 301 is invisible (its visible flag is 0) and is never shown in this path, so nothing appears on screen. **Effect: each ALL competition leaves a hidden dialog window and its items in the heap. No visible effect in normal play.**

---

## 3. Quirks

### 3.1 `AddClamp` / `MoveActor`: limit flags only when the limit is exceeded

*Quirk.* CODE 4:0x08ec–0x090c (the `BSR` helper of `MoveActor` 4:0x0886).

```
8f2: d081        addl %d1,%d0             ; v + delta
8f4: b082        cmpl %d2,%d0
8f6: 6c06        bges 0x8fe               ; v >= min: no "hit min" flag
8fe: b083        cmpl %d3,%d0
900: 6f06        bles 0x908               ; v <= max: no "hit max" flag
908: 2340 fff4   movel %d0,%a1@(-12)      ; store clamped value
```

The value is clamped to `[min, max]`, but the hit flags (bit 0 min, bit 1 max, for velocity and then position, shifted into D4) are set only when the sum goes **past** the limit. Landing exactly on a limit sets no flag. The callers use these flags for "reached the right edge" (0x20: Ski Jump 17:0x022a, Hot Dog 14:0x0128), "on the ground" (0x02: Ski Jump 17:0x0266, Hot Dog 14:0x0194), Opening respawn (0x21, 18:0x0528) and the `NEG.L` bounce in `MoveActor` itself (4:0x08b2, 4:0x08d8). Positions are 16.16 fixed point and are usually still accelerating when they reach a limit, so the next frame goes past it and the flag appears one frame late. A flag would be missed only if the velocity were exactly 0 at the limit. No such case was found.

### 3.2 Skating: `S` is "left", not "centre"

*Quirk.* CODE 7:0x0cc2–0x0d34. `A`/`a` and `S`/`s` both reach `moveq #4,%d7` (0x0d20 and 0x0d24 are separate labels with the same body). On a QWE/ASD/ZXC layout `S` would be the centre key. It behaves as a second "left" key, so it starts the forward 3-turn and exits spins like `A` does. It may be deliberate (a convenience key) or a copy error. See docs/events.md.

### 3.3 `ReadMouseStick` leaves its result unassigned when the direction is unchanged

*Intentional / safe.* CODE 10:0x0064–0x0120. On the "same direction as last time" path (0x0116–0x011a) the FUNCTION result is never written. Both callers clear the result slot first (`clrw %sp@-` at 15:0x0c3e and 17:0x08aa), so the function returns 0, meaning no new direction. That is the edge-triggered behaviour the events expect.

---

### 3.4 `EnsureAltScreen` returns without popping its argument

`1:0692` is assembly, called from Pascal as `EnsureAltScreen(-55)`. When `CurPageOption`
already equals the argument it returns with a bare `RTS` (1:069c) and leaves the word
on the stack; the callee-pops convention would need `MOVEA.L (SP)+,A0; ADDQ #2,SP; JMP (A0)`.
This is the normal path: the first start relaunches the application with page option -55,
and the relaunched copy takes this exit. Main then runs with a stray -55 on its stack.
No effect: Main addresses nothing through SP and never returns (it reboots), so only its
unreachable `%_END` sequence would pop a wrong return address. The routine also changes
D7 and A2 without saving them, which Main does not use.

## 4. Checked and found harmless

These functions were flagged by the decompiler for reading registers that are never set (docs/decompiler_notes.md §2). Each was checked against the disassembly.

| Function | Address | Finding |
|---|---|---|
| `SetSoundVol` | 1:0x034a | Apple's standard Pascal glue. Only the `LINK A6` register save shows up as an unset register; every value used is set. Not a bug. |
| `OpeningInit` | 18:0x0000 | D4/D5 (VEIN id, animation) are set in `CASE i OF 0..5` for every i the loop produces (0..5). The range-check fall-through at 18:0x0056/0x005c is unreachable. |
| `OpeningParade` | 18:0x0246 | D4 is set by `tick := nextFrameTick; WHILE tick < t …` in the marcher loop (18:0x04ea), unconditionally for marchers 3..5. The store `nextFrameTick := D4` (18:0x0596) runs only when stage > 1. At that stage marchers 3..5 always enter the loop, so D4 is always set first. |
| `OpeningRunParade` | 18:0x05a6 | The deadline in D6 is compared only in stages 1 and 2 (18:0x05da and later). Stage is 0 after `OpeningInit`, and this routine sets D6 in the same block that sets stage 1 or 2. `OpeningMain` calls it once. |
| `RunEventSelect`, `BiathlonScore`, `MaxFrameBufSize`, `HotDogPlayRun`, `SkateReadKeys` | — | See 2.8, 2.7, 2.5, 2.6 and 1.4. |

## 5. Open points

- The register values at `Main` entry (D5/D6/D7) decide the exact effect of 1.4, 2.5 and 2.6. On the original disk they are left by the copy-protection loader (CODE 21494) and the disk check (CODE 17886). In `Winter Games (unprotected).dc42` those segments are removed, so the values come from the Segment Loader's launch of CODE 1 instead and may differ. Neither case can be settled without running or emulating it.
- 1.2 and 1.3 follow from the code and were not tested at runtime.
