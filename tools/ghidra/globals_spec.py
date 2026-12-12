#!/usr/bin/env python3
"""Generate docs/globals.json: names, types and comments for the A5 globals (below A5),
consumed by tools/ghidra/WGApplyGlobals.java.

Offsets are A5-relative (negative). Event-private fields are given by their A5 offset too
and converted to offsets inside the 100-byte EventVars area at A5-942.
Sources: docs/architecture.md §8, docs/events.md, docs/animation_formats.md, and a
per-event read of CODE 7/8/14/15/16/17 (see docs/globals.md).
"""
import collections, json, os

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
EV_BASE, EV_SIZE = -942, 100          # event-private area A5-942 .. A5-843
types = collections.OrderedDict()


def enum(name, size, values, comment=None):
    t = {"kind": "enum", "size": size, "values": dict(values)}
    if comment:
        t["comment"] = comment
    types[name] = t


def struct(name, size, fields, comment=None):
    t = {"kind": "struct", "size": size, "fields": [list(f) for f in fields]}
    if comment:
        t["comment"] = comment
    types[name] = t


def event_struct(name, fields, comment):
    """fields: (a5off, type, name, comment)"""
    struct(name, EV_SIZE, [(o - EV_BASE, t, n, c) for o, t, n, c in fields], comment)


# ---------------------------------------------------------------- enums (docs/enums.json)
# Values, comments and evidence live in docs/enums.json; "apply" there lists the globals and struct
# fields to retype (done at the end of this file, with a size check). Parameters, returns and locals are
# typed from param_types.json / asm_protos.json / locals.json, sound constants by WGApplyEquates.java.
ENUMS = json.load(open(os.path.join(ROOT, "docs", "enums.json")))
for _n, _e in ENUMS["enums"].items():
    enum(_n, _e["size"], _e["values"], _e.get("comment"))

# ---------------------------------------------------------------- shared records
struct("QDGlobals", 130, [
    (0, "long", "randSeed"), (4, "BitMap", "screenBits"), (18, "Cursor", "arrow"),
    (86, "Pattern", "dkGray"), (94, "Pattern", "ltGray"), (102, "Pattern", "gray"),
    (110, "Pattern", "black"), (118, "Pattern", "white"), (126, "GrafPtr", "thePort")],
    "QuickDraw globals, InitGraf(@thePort) with thePort at A5-946")
struct("VeinAxis", 28, [
    (0, "Fixed", "accel", "added to vel every Move"), (4, "Fixed", "vel", "clamped to [vmin,vmax]"),
    (8, "Fixed", "vmin"), (12, "Fixed", "vmax"),
    (16, "Fixed", "pos", "high word = pixel coordinate"), (20, "Fixed", "pmin"), (24, "Fixed", "pmax")],
    "One axis of a VEIN motion record (16.16 fixed)")
# ---------------------------------------------------------------- resource / file formats
struct("SpatFrame", 9, [
    (0, "short", "hotX", "added to h: drawn at h+hotX (DrawSprite 4:0x6de, DrawSpriteSaveUnder 4:0x56e)"),
    (2, "short", "hotY", "added to v"),
    (4, "ushort", "widthWords", "row width in words; bit 15 = PackBits-packed (GetSpriteFrame 4:0x206 tests 0x8000, UnpackSpriteFrame clears it)"),
    (6, "ushort", "height", "rows"),
    (8, "uchar[1]", "data", "image plane then mask plane, widthWords*2*height bytes each (two PackBits streams if packed)")],
    "SPat sprite frame: 8-byte header + planes; variable length")
struct("SpinRes", 4, [
    (0, "short", "count", "number of ids"),
    (2, "short[1]", "ids", "SPat ids (ASer ids in an ANIN resource)")],
    "SPIN/ANIN resource as stored on disk (read by LoadIndexedResSet 5:0x000); variable length")
struct("SpinList", 6, [
    (0, "short", "last", "count-1"),
    (2, "SpatFrame**[1]", "frames", "detached SPat handles, index = ASer frame number")],
    "In-memory sprite list built by LoadIndexedResSet from SPIN; variable length")
struct("ASerSeries", 5, [
    (0, "uchar", "flags", "0x01 fwd, 0x02 back, 0x04 wrap, 0x08 ping-pong, 0x80 (frame,ticks) pairs"),
    (1, "uchar", "delay", "ticks per step when not in pair mode"),
    (2, "short", "last", "index of the last data byte"),
    (4, "schar[1]", "data", "frame index 0..127, or negative = relative jump/hold marker; pair mode: (frame, schar ticks)")],
    "ASer animation series (SetAnimation 6:0x3a, StepAnimation 6:0x84); variable length")
struct("AninList", 6, [
    (0, "short", "last", "count-1"),
    (2, "ASerSeries**[1]", "series", "detached ASer handles, index = animIndex")],
    "In-memory animation list built by LoadIndexedResSet from ANIN; variable length")
struct("VeinRec", 56, [
    (0, "VeinAxis", "x"), (28, "VeinAxis", "y")],
    "VEIN motion resource, copied verbatim (14 longs) to GameObject+0 by GetVEIN 4:0x2aa")
struct("LimtProfile", 4, [
    (0, "Point[1]", "pts", "polyline points (v = floor y, h = x ascending); no count, no end check")],
    "LIMT floor profile (SelectLIMTSegment 6:0x218, GroundHeightAt 6:0x29e); variable length")
struct("SectCourse", 4, [
    (0, "short", "last", "last section index (31)"),
    (2, "short[1]", "type", "0 flat, 1 up, 2 down, 3 shooting range")],
    "Sect 400 Biathlon course map (BiathlonLoadSection 15:0x840); variable length")
struct("SndTBank", 2, [
    (0, "ushort[1]", "entry", "Play(n) uses entry[n&31]; bit 15 = music stream at (w&0x7FFF), else effect stream at w; offsets from the bank start")],
    "SndT sound bank: entry table followed by byte-code streams (PlaySound 3:0x4e); variable length")
struct("TrakSegment", 2, [
    (0, "schar", "partType", "0 finish, 1 straight, 2 alt straight, 3 curve+, 4 curve- (= Part 500+type)"),
    (1, "schar", "repeat", "loop count")],
    "Trak 500 entry, 26 entries, no header (BobsledLoadSegment 8:0x66e)")
struct("PartFrame", 4, [
    (0, "schar", "picA", "chute piece A sprite (SPIN 501)"),
    (1, "schar", "picB", "chute piece B sprite (SPIN 502)"),
    (2, "schar", "severity", "curve strength -2..+2 (used by BobsledReadInput)"),
    (3, "schar", "unused", "copied to a local, never used")],
    "Part 500..504 frame entry, no header (BobsledAdvanceFrame 8:0x816)")
struct("SledPos", 4, [
    (0, "schar", "dx", "added to h 401"), (1, "schar", "dy", "added to v 114"),
    (2, "schar", "frame", "sled roll sprite"), (3, "schar", "steerGain", "steering curve, indexed by |steer|")],
    "Sled table entry")
struct("SledTable", 8, [
    (0, "short", "centreIdx", "16"), (2, "short", "maxIdx", "32"),
    (4, "SledPos[1]", "pos", "maxIdx+1 entries")],
    "Sled 500 lateral-position table (BobsledDrawFrame 8:0x296, BobsledReadInput 8:0x50c); variable length")
struct("WorldRecord", 28, [
    (0, "long", "score", "FormatScore encoding"),
    (4, "uchar[20]", "name", "Str19, from PlayerRec.name"),
    (24, "uchar[4]", "country", "Str3, from PlayerRec.country")],
    "One World Records entry")
struct("RecordsFile", 168, [
    (0, "WorldRecord[6]", "rec", "indexed by event state-8: HotDog, Biathlon, Figure, SkiJump, Free, Bobsled")],
    "World Records data fork (OpenRecordsFile 20:0x62, CloseRecordsFile 20:0x0)")
# ---------------------------------------------------------------- skating move graph (CODE 7 data skateMoveGraph)
struct("SkateFrameStep", 2, [
    (0, "schar", "sprite", "SPIN 600 index; -1 ends the list"),
    (1, "schar", "ticks", "duration (sign-extended, SkateAdvanceFrame 7:0xf7e)")],
    "Skating frame-list entry")
struct("SkateTransition", 8, [
    (0, "schar", "dir", "input direction; -1 ends the list"),
    (1, "schar", "minFrame", None), (2, "schar", "maxFrame", "exclusive"),
    (3, "schar", "queueFrame", "-1 immediate, else taken at this frame"),
    (4, "short", "target", "move-record offset (SkateResolveMoveOffset)"),
    (6, "schar", "startFrame", None), (7, "uchar", "pad", None)],
    "Skating transition entry (SkateApplyTransition 7:0xba0)")
struct("SkateMove", 14, [
    (0, "short", "frameListOff", "-> SkateFrameStep list (SkateResolveMoveOffset)"),
    (2, "short", "transListOff", "-> SkateTransition list"),
    (4, "uchar", "vein", "VEIN 600+vein if non-zero and motion idle"),
    (5, "schar", "targetSpeed", "-> scrollSpeed"),
    (6, "uchar", "category", "element category, 0 none"),
    (7, "uchar", "penalty", "1 fall, 2 stumble"),
    (8, "schar", "action", "0..5, jump table at 7:0xe68"),
    (9, "schar", "reqRevs", None),
    (10, "short", "nextMoveOff", "queued next record"),
    (12, "schar", "nextStartFrame", "<0 calls SkateChooseJumpLanding"),
    (13, "uchar", "pad", None)],
    "Skating move record (SkateEnterMove 7:0xdd0)")
struct("AnimState", 14, [
    (0, "long", "nextTick", "TickCount of the next step"), (4, "ASerSeries**", "aser", "ASer series (ANIN[animIndex])"),
    (8, "uchar", "cursor", "index into the ASer data"), (9, "uchar", "flags", "working copy of the ASer flags"),
    (10, "SpinList**", "spin", "SPIN sprite list")],
    "Animation stepper state (SetAnim CODE 6:0x03a, StepAnim 6:0x084)")
struct("SpriteSaveRec", 10, [
    (0, "short", "colsMinus1", "words saved per row - 1; <0 = nothing to restore (DrawSpriteSaveUnder writes 0xFFFF, init code writes 0xFF to byte 0)"),
    (2, "short", "rowsMinus1", "rows saved - 1"),
    (4, "Ptr", "screenAddr", "screen address of the first saved word (top-left after clipping)"),
    (8, "ushort[1]", "saved", "(colsMinus1+1)*(rowsMinus1+1) saved screen words, row by row")],
    "Save-under record: written by DrawSpriteSaveUnder 4:0x56e (pixels via BlitRowMaskedSave 4:0x64c), "
    "restored by RestoreSpriteBackgrounds 4:0x6aa (row stride from ScreenRow 0x106); variable length")
struct("SpriteRectRec", 10, [
    (0, "short", "colsMinus1", "words covered per row - 1; <0 = nothing drawn (DrawSprite writes 0xFFFF, init code 0xFF to byte 0)"),
    (2, "short", "rowsMinus1", "rows covered - 1"),
    (4, "short", "patternRow", "unclipped top y (v+hotY), stored before clipping; FillPatternBlock uses (patternRow+row)&7 into the pattern at 0xA3C"),
    (6, "Ptr", "screenAddr", "screen address of the top-left covered word")],
    "Erase record: written by DrawSprite 4:0x6de (opaque sprite, no pixels saved), consumed by "
    "FillPatternBlock 4:0x810, which repaints the rectangle with the fill pattern")
struct("GameObject", 78, [
    (0, "VeinAxis", "x", "X axis; along the track in Bobsled"),
    (28, "VeinAxis", "y", "Y axis. Figure Skating keeps its own VEIN pointer in y.accel"),
    (56, "SpriteSaveRec*[2]", "saveUnder", "per video page: save-under record (SpriteSaveRec); Skating's player and Ski Jump's iconObject hold a SpriteRectRec here"),
    (64, "AnimState", "anim")],
    "Moving object: VEIN motion (loaded by LoadVEIN 4:0x2aa, integrated by Move 4:0x886), restore lists, animation")
struct("PasHeapBlock", 32, [
    (0, "long", "l_00"), (12, "long", "l_0c"), (16, "long", "l_10"),
    (22, "uchar", "b_16"), (23, "uchar", "b_17"), (28, "long", "l_1c")],
    "Lisa Pascal runtime heap-package variables at A5-1202..A5-1171. The game's only access is the "
    "clear in %INITHEAP (1:0x065a, called from %_INIT); no code reads them, so their meaning "
    "cannot be recovered from this binary. Fields are named by offset and size")
struct("PlayerRec", 36, [
    (0, "long", "bestScore", "best score across attempts"),
    (4, "long", "score", "current attempt / event result; medal points in state 14"),
    (8, "uchar[20]", "name", "Str19"), (28, "uchar[4]", "country", "Str3"),
    (32, "uchar", "flag", "country flag 1..18 (Country enum; 9 = the Epyx joke flag, 0 = none); anthem = sound flag-1, PICT flag+300"),
    (34, "uchar[2]", "medals", "packed array[0..2] of 0..15: gold = low nibble of [0], silver = high nibble of [0], bronze = low nibble of [1]")],
    "Player record; players[1..8]. players starts at A5-842, Lisa Pascal's virtual origin of array[1..8] (the first real record is at A5-806); slot 0 is event scratch, see PlayerSlot0")

# ---------------------------------------------------------------- File Manager / Device Manager parameter blocks
# The classic (MFS-era) layouts from Inside Macintosh II, at the sizes the glue routines in CODE 1 allocate
# (LINK A6,#-50 / -64 / -80 / -32). Ghidra's /Macintosh ParamBlockRec is the 80-byte union, too large for
# the 50-byte frames, so these are separate types, applied as stack variables by WGApplyLocals ("stackVars").
PB_HEADER = [
    (0, "Ptr", "qLink"), (4, "short", "qType"), (6, "short", "ioTrap"), (8, "Ptr", "ioCmdAddr"),
    (12, "Ptr", "ioCompletion"), (16, "short", "ioResult"), (18, "Str255*", "ioNamePtr"), (22, "short", "ioVRefNum")]
struct("IOParamPB", 50, PB_HEADER + [
    (24, "short", "ioRefNum"), (26, "schar", "ioVersNum"), (27, "schar", "ioPermssn"), (28, "Ptr", "ioMisc"),
    (32, "Ptr", "ioBuffer"), (36, "long", "ioReqCount"), (40, "long", "ioActCount"), (44, "short", "ioPosMode"),
    (46, "long", "ioPosOffset")],
    "ioParam variant of ParamBlockRec (_Open, _Close, _Read, _Write, _Delete, _SetFPos)")
struct("FileParamPB", 80, PB_HEADER + [
    (24, "short", "ioFRefNum"), (26, "schar", "ioFVersNum"), (27, "schar", "filler1"), (28, "short", "ioFDirIndex"),
    (30, "schar", "ioFlAttrib"), (31, "schar", "ioFlVersNum"), (32, "uchar[16]", "ioFlFndrInfo", "FInfo: fdType, fdCreator, fdFlags, fdLocation, fdFldr"),
    (48, "long", "ioFlNum"), (52, "short", "ioFlStBlk"), (54, "long", "ioFlLgLen"), (58, "long", "ioFlPyLen"),
    (62, "short", "ioFlRStBlk"), (64, "long", "ioFlRLgLen"), (68, "long", "ioFlRPyLen"), (72, "long", "ioFlCrDat"),
    (76, "long", "ioFlMdDat")],
    "fileParam variant of ParamBlockRec (_Create, _GetFileInfo, _SetFileInfo)")
struct("VolumeParamPB", 64, PB_HEADER + [
    (24, "long", "filler2"), (28, "short", "ioVolIndex"), (30, "long", "ioVCrDate"), (34, "long", "ioVLsBkUp"),
    (38, "short", "ioVAtrb"), (40, "short", "ioVNmFls"), (42, "short", "ioVDirSt"), (44, "short", "ioVBlLn"),
    (46, "short", "ioVNmAlBlks"), (48, "long", "ioVAlBlkSiz"), (52, "long", "ioVClpSiz"), (56, "short", "ioAlBlSt"),
    (58, "long", "ioVNxtFNum"), (62, "short", "ioVFrBlk")],
    "volumeParam variant of ParamBlockRec (_Eject, _FlushVol)")
struct("CntrlParamPB", 32, PB_HEADER + [
    (24, "short", "ioCRefNum"), (26, "short", "csCode"), (28, "short[2]", "csParam")],
    "cntrlParam of the Device Manager, cut to the 32 bytes SetSoundVol allocates (_Control to the Sound Driver)")

# ---------------------------------------------------------------- runtime records (sprites, Opening, sound engine)
struct("ParadeBuf", 498, [
    (0, "GameObject[6]", "marchers", "0..2: anim 3, VEIN 130, offset -8*i px, random vel fractions, relaunched (VEIN 130) when Move "
        "reports 0x21; drawn from stage 3. 3..5: anim 4, VEIN 137+i, anim.nextTick = now+60+rnd(32) at stage 2, drawn from stage 2. "
        "saveUnder[] -> SpriteSaveRec"),
    (468, "uchar", "stage", "0 flag bearer (player) runs in; 1 stopped, waits 120 ticks; 2 marchers 3..5 (360 ticks); 3 all six"),
    (469, "uchar", "pad", "never accessed"),
    (470, "short", "jitterH", "stage>=2: random -2..1 added to player h when drawn; re-rolled when the player's anim frame changes"),
    (472, "short", "jitterV", "stage>=2: random -1..2 added to player v"),
    (474, "schar[24]", "strides", "ManT 100 (6 longs copied): while stage<2, player.x.pos -= strides[oldCursor] on each anim frame change")],
    "Opening Ceremony buffer behind paradeBuf (NewHandle(0x1F2)): OpeningInit 18:0x0, OpeningCleanup 18:0x1f2, "
    "OpeningParade 18:0x246, OpeningRunParade 18:0x5a6. Stage deadlines live in register D6, not here")
struct("SndVBLTask", 14, [
    (0, "Ptr", "qLink"), (4, "short", "qType", "1 = vType"),
    (6, "Ptr", "vblAddr", "SoundVBLTask 3:0x258, set by StartSoundDriver"),
    (10, "short", "vblCount", "reset to 1 every tick by SoundVBLTask"), (12, "short", "vblPhase")],
    "VBLTask element, linked by hand at the head of VBLQueue (0x162)")
struct("SndWritePB", 48, [
    (0, "Ptr", "qLink"), (4, "short", "qType"), (6, "short", "ioTrap"), (8, "Ptr", "ioCmdAddr"),
    (12, "Ptr", "ioCompletion"), (16, "short", "ioResult"), (18, "Ptr", "ioNamePtr"),
    (22, "short", "ioVRefNum"), (24, "short", "ioRefNum", "-4 = Sound Driver"),
    (26, "schar", "ioVersNum"), (27, "schar", "ioPermssn"), (28, "Ptr", "ioMisc"),
    (32, "Ptr", "ioBuffer", "-> FTSynthRec (3:0x18c)"), (36, "long", "ioReqCount", "6"),
    (40, "long", "ioActCount"), (44, "short", "ioPosMode"), (46, "short", "ioPosOffsetHi", "ioPosOffset cut short; the next record starts here")],
    "IOParam of the single synchronous _Write to the Sound Driver (StartSoundDriver 3:0xca)")
struct("FTSoundRec", 50, [
    (0, "short", "duration", "0 = silent (StopSound, end of stream); 0xFFFF while a music step plays"),
    (2, "Fixed", "sound1Rate"), (6, "Fixed", "sound1Phase"),
    (10, "Fixed", "sound2Rate"), (14, "Fixed", "sound2Phase"),
    (18, "Fixed", "sound3Rate"), (22, "Fixed", "sound3Phase"),
    (26, "Fixed", "sound4Rate", "= sound3Rate"), (30, "Fixed", "sound4Phase"),
    (34, "Ptr[4]", "soundWave", "all = soundWaveforms 3:0x460")],
    "Sound Driver four-tone record; rates written by SoundVBLTask from music steps (n1 n2 n3 d), zeroed when the counter reaches 2")
struct("FTSynthRec", 6, [
    (0, "short", "mode", "1 = ftMode"), (2, "FTSoundRec*", "sndRec", "-> soundDriverState.ft")],
    "Four-tone synthesizer request passed to _Write")
struct("SoundDriverState", 118, [
    (0, "SndVBLTask", "vbl", "3:0x14e"),
    (14, "SndWritePB", "pb", "3:0x15c"),
    (62, "FTSynthRec", "synth", "3:0x18c"),
    (68, "FTSoundRec", "ft", "3:0x192")],
    "CODE 3:0x14e..0x1c3: sound driver records (StartSoundDriver 3:0xca, StopSoundDriver 3:0x12c, StopSound 3:0x18, SoundVBLTask 3:0x258)")
struct("SoundChannel", 52, [
    (0, "SndTBank*", "bank", "locked SndT data (SetSoundTable 3:0x0); base of all stream offsets"),
    (4, "ushort", "phaseInt", "wave: low byte = waveform index; noise: 16-bit LFSR (seeded 0x57A8 by op 7)"),
    (6, "ushort", "phaseFrac", "wave: phase fraction; noise: last output sample"),
    (8, "ulong", "rate", "current rate, 8.16 (NoteToRate 3:0x2ba, or op 1 raw word)"),
    (12, "ulong", "rateSlide", "added to rate every tick (op 0: 24-bit; op 2 clears)"),
    (16, "uchar*", "wave", "waveform, always soundWaveforms 3:0x460"),
    (20, "uchar*", "stream", "current byte-code position"),
    (24, "uchar", "ticks", "ticks left in the current step; 0xFF = idle"),
    (25, "uchar", "volMask", "sample AND-mask (op 3; 0xFF on PlaySound of an effect)"),
    (26, "schar", "volSlide", "added to volMask every tick (op 4)"),
    (27, "schar", "transpose", "semitones added to the note index (op 10)"),
    (28, "uchar", "music", "1 = four-tone music stream, 0 = effect"),
    (29, "uchar[3]", "pad"),
    (32, "Ptr", "synth", "routine called every tick: SynthWaveTone 3:0x3d0, SynthNoise 3:0x41a, or romFourTone"),
    (36, "Ptr", "romFourTone", "Sound Driver VBL routine, copied from SoundVBL.vblAddr (0x270) by StartSoundDriver"),
    (40, "uchar*", "callReturn", "return position for op 8 CALL / op 9 RETURN (one level)"),
    (44, "uchar[8]", "unk_2c", "never referenced")],
    "CODE 3:0x5c0: sound player state (A2 in the VBL engine); PlaySound 3:0x4e, StopSound 3:0x18, SoundVBLTask 3:0x258")
struct("PlayerSlot0", 36, [
    (30, "long", "deadlineTick", "Skating: end of performance (SkateEnterMove 7:0xf30 now+30; SkateUpdateClock 7:0x127a now+600 at time-up; "
        "tested SkatePlayRun 7:0x12b6). Ski Jump: end of flight (SkiJumpFlightView 17:0x382 now+180; tested SkiJumpFlight 17:0x764)"),
    (35, "schar", "frame", "Skating: index into ev.skating.frameList (sprite,ticks) pairs. Ski Jump: posture level 0..4 = wobble<=14 ? 0 : (wobble-15)/28+1")],
    "Not a player: Lisa Pascal's virtual origin of players[1..8] (A5-842), really the tail of the event area A5-942..-807. "
    "Bytes 0..13 are overwritten by scratch sprite records (Skating A5-846, Ski Jump A5-914); bytes 0..29 are left undefined on purpose")
types["PlayerSlot"] = {"kind": "union", "size": 36,
    "members": [["rec", "PlayerRec"], ["tmp", "PlayerSlot0"]],
    "comment": "players[] element: rec for players 1..8; tmp for the slot-0 bytes used by Skating (CODE 7) and Ski Jump (CODE 17)"}

# ---------------------------------------------------------------- event-private variants
event_struct("HotDogVars", [
    (-942, "short", "points", "deduction/score accumulator, clamped 0..100"),
    (-940, "uchar", "phase", "flight phase; 4 = airborne, keys active"),
    (-939, "bool", "atMarker", "the next ASer entry is the release marker (release window)"),
    (-938, "uchar", "curStunt", "stunt being performed (3..8)"),
    (-937, "uchar", "queuedStunt", "stunt queued by a key-down, starts at the end of the current animation"),
    (-936, "uchar", "releaseState", "0 key held, 1 early/late release (-14), 2 clean release, 3 set for stunt 7"),
    (-934, "uchar[6]", "stuntCount", "Pascal array[3..8]: times each stunt was started")],
    "Hot Dog (CODE 14) variables")
event_struct("BiathlonVars", [
    (-942, "SectCourse**", "sect", "Sect 400 course: int16 lastIndex, int16 section types"),
    (-938, "AnimState", "heartAnim", "the heart icon at (490,294): animation 4 = ASer 404 \"heart\", sprites 440/441, restarted on every heartbeat (15:0x0776)"),
    (-924, "SpriteRectRec[2]", "heartSave", "per-page DrawSprite erase record of heartAnim; colsMinus1 < 0 = empty"),
    (-904, "short", "sectionType", "0 flat, 1 up, 2 down, 3 shooting"),
    (-902, "short", "screenIndex", "current course screen 0..lastIndex"),
    (-900, "short", "rangeShots", "shots fired at the current range (leave after 5)"),
    (-898, "short", "shotsLeft", "20 at start"),
    (-896, "short", "misses", "each adds 5 s"),
    (-894, "short", "hits", None),
    (-892, "short", "pulse32", "heart rate x32 (1920 = 60 bpm)"),
    (-890, "long", "nextBeatTick", "TickCount of the next heartbeat (115200/pulse32)"),
    (-886, "short", "pushPower", "accumulated stroke power, added to velocity on the push frame"),
    (-884, "short", "pushInc", "push power gained per frame (per terrain)"),
    (-882, "short", "pushCap", "maximum push power (per terrain)"),
    (-880, "Rect", "speedBarRect", "speed bar frame (309,32,318,128)"),
    (-872, "Rect", "scratchRect", "working copy of the bar rect"),
    (-864, "Point", "crosshair", "v = mouse v + sight drift, h = mouse h"),
    (-856, "uchar", "targetsUp", "set of 0..4: standing targets, target k at h=206+17k")],
    "Biathlon (CODE 15) variables")
event_struct("SkatingVars", [
    (-942, "long", "lastMotionTick", "tick up to which the VEIN jump motion was stepped"),
    (-938, "long", "nextClockTick", "deadline for the next clock tenth (+6 ticks)"),
    (-934, "SkateTransition*", "transPtr", "cursor into the current move's 8-byte transition list"),
    (-930, "SkateFrameStep*", "frameList", "current move's (sprite, ticks) list, 0xFF-terminated"),
    (-926, "SkateMove*", "curMove", "current 14-byte move record"),
    (-922, "SkateMove*", "nextMove", "queued / next move record"),
    (-918, "uchar[4]", "clock", "countdown: +1 min, +2 sec, +3 tenths"),
    (-912, "schar", "reqRevs", "required revolutions (move rec +9)"),
    (-911, "schar", "nextStartFrame", "start frame of the queued move; <0 calls CALCJEND"),
    (-910, "schar", "revCount", "spin revolutions / jump loops counted"),
    (-909, "schar", "targetSpeed", "target scroll speed (move rec +5)"),
    (-908, "schar", "queueFrame", "frame at which the queued transition is taken; -1 none"),
    (-907, "uchar", "falls", "penalty 1"),
    (-906, "uchar", "stumbles", "penalty 2"),
    (-905, "schar", "curCategory", "category of the element in progress (1..7); 3..6 airborne jump"),
    (-904, "uchar", "elemCount", "elements started; write index into elements"),
    (-903, "uchar", "landPressTime", "air ticks at the land key press; 0 = none"),
    (-902, "uchar", "airTicks", "ticks since take-off"),
    (-900, "uchar[40]", "elements", "categories of completed elements, for scoring"),
    (-860, "uchar[8]", "landThreshold", "earliest clean-landing tick per category (StuffHex)"),
    (-852, "uchar", "keyCur", "current key state: dir | 0x10 pressed"),
    (-851, "uchar", "keyPrev", "previous key state"),
    (-850, "schar[2]", "lastSprite", "sprite last drawn per video page; -1 forces redraw"),
    (-848, "schar", "scrollSpeed", "rink scroll speed px/frame"),
    (-847, "bool", "timeUp", "clock reached 0:00.0"),
    (-846, "uchar[4]", "spriteScratch", "write-only 10-byte DrawSprite record for sprite 60 (drawn at v=200, h=255 while airborne, 7:0x9be); spills 6 bytes past the end of ev into players[0]")],
    "Figure / Free Skating (CODE 7) variables; also uses players[0] bytes +30 (end tick) and +35 (frame index)")
event_struct("BobsledVars", [
    (-942, "TrakSegment**", "trak", "Trak 500: 26 x (partType, repeat)"),
    (-938, "PartFrame**[5]", "parts", "Part 500..504 frame lists, by part type"),
    (-918, "SpinList**", "chuteSpritesA", "SPIN 501: chute piece A, steering marker (sprite 20)"),
    (-914, "SpinList**", "chuteSpritesB", "SPIN 502: chute piece B"),
    (-910, "SpriteRectRec*[2]", "markerSave", "per-page DrawSprite erase record of the steering marker"),
    (-902, "SpriteRectRec*[2]", "speedIconSave", "per-page DrawSprite erase record of the speedometer sled icon (NewPtrGapFirst(10))"),
    (-894, "SledTable**", "sled", "Sled 500: (centreIdx, maxIdx) + 33 x (dx, dy, frame, steerGain)"),
    (-890, "short", "sledIndex", "lateral chute index 0..32"),
    (-888, "short", "rimTicks", "consecutive ticks on the rim; >4 crashes"),
    (-886, "uchar", "crashSide", "0 none, 2 crashed at index 0, 1 at max index"),
    (-885, "bool", "onFinishStraight", "finish part reached: steering/centrifugal off"),
    (-884, "bool", "inCurve", "current part is a curve (enter/exit sounds)"),
    (-883, "bool", "runOver", "run finished or aborted")],
    "Bobsled (CODE 16 setup + CODE 8 run) variables")

event_struct("SkiJumpVars", [
    (-942, "long", "hudNextTick", "next distance-HUD refresh (now+10)"),
    (-938, "long", "flightMoveTick", "landing tick -10; skier Move() frozen in phase 3 until then"),
    (-934, "long", "distAccum", "flight distance accumulator; D = (dist>>8)/26 tenths of a metre"),
    (-930, "short", "flightSpeed", "8.8 fixed, starts 60.0"),
    (-928, "uchar", "screen", "0 in-run (SkiJump.pic), 1 flight close-up (SkiJump2.pic)"),
    (-927, "schar", "phase", "0 in-run, 1 missed, 2 take-off, 3 flight, 4 landed, 6 crash"),
    (-926, "schar", "wobbleDir", "0..3 up/down/right/left, 4 balanced"),
    (-925, "bool", "attemptDone", "ends the attempt's frame loop"),
    (-924, "schar", "wobbleAmount", "0..124, +1 per frame, corrected by the mouse"),
    (-923, "schar", "wobblePenalty", "worst level-1 of the current wobble"),
    (-922, "schar", "style", "style points 0..20"),
    (-921, "schar", "stickDir", "mouse-stick direction this frame"),
    (-920, "schar", "latchedDir", "latched correction direction 0..4; HUD icon 49+dir"),
    (-919, "bool", "floorSegChanged", "Floor() entered a new LIMT segment"),
    (-918, "bool", "onFloor", "Move() Y hit pmax (ground)"),
    (-916, "bool[2]", "iconDirty", "per-page redraw flag of the posture icon"),
    (-914, "uchar[72]", "hudSaveBuf", "write-only save-under target, never restored: sprite 48 (SPat 1000, 16x39, v=256 h=352, 17:0x140) needs 86 bytes and spills 14 bytes past ev into players[0]; also the 10-byte DrawSprite record at 17:0x1bc")],
    "Ski Jump (CODE 17) variables; also uses players[0] +30 (landing deadline tick) and +35 (posture level)")

members = [(n[:-4].lower() if n.endswith("Vars") else n, n) for n in types if n.endswith("Vars")]
types["EventVars"] = {"kind": "union", "members": [[m, t] for m, t in members],
                      "comment": "Event-private area A5-942..A5-843, reused by each event segment"}

# ---------------------------------------------------------------- globals (A5 offset, type, name, comment)
G = [
    (-1202, "PasHeapBlock", "pasHeapVars", "Lisa Pascal heap-package variables: only cleared by %INITHEAP (1:0x065a), never read by the game"),
    (-1169, "schar", "lastStickDir", "last mouse-stick direction reported (CODE 10, edge-triggered)"),
    (-1168, "Point", "limtCurPt", "LIMT floor polyline: current point"),
    (-1164, "Point", "limtNextPt", "LIMT floor polyline: next point"),
    (-1160, "short", "limtSegIndex", "LIMT segment index"),
    (-1158, "LimtProfile**", "limtHandle", "current LIMT resource"),
    (-1154, "ParadeBuf**", "paradeBuf", "Opening Ceremony parade buffer (NewHandle(0x1F2))"),
    (-1150, "uchar", "shownPage", "bit 0: video page shown, toggled by the flip VBL"),
    (-1149, "bool", "flipRequest", "set by the frame loop, cleared by the flip VBL"),
    (-1072, "QDGlobals", "qd", "QuickDraw globals"),
    (-942, "EventVars", "ev", "event-private variables (union, one variant per event)"),
    (-842, "PlayerSlot[9]", "players", "player table: players[i].rec for i = 1..numPlayers; players[0] is Lisa Pascal's virtual array origin, used as event scratch (players[0].tmp)"),
    (-518, "uchar", "attempt", "current attempt"),
    (-517, "uchar", "attemptsPerEvent", "3 for Hot Dog/Ski Jump/Bobsled, else 1"),
    (-516, "uchar", "curPlayer", None),
    (-515, "uchar", "numPlayers", None),
    (-514, "ushort", "pendingStates", "Pascal set of 0..15: states still to run"),
    (-512, "uchar", "compMode", "0 ALL, 1 SOME, 2 ONE"),
    (-511, "bool", "showResults", "sequencer runs state 5 next"),
    (-510, "bool", "competing", "compete (true) / practice (false)"),
    (-509, "bool", "eventDone", "event finished or aborted (Cmd-.)"),
    (-508, "uchar", "gameState", "current state 0..14"),
    (-507, "uchar", "lastEvent", "last event state (results, records)"),
    (-506, "DialogPtr", "curDialog", None),
    (-502, "short", "recordsRefNum", "World Records file refNum"),
    (-500, "short", "overlayRefNum", "event overlay resource file refNum"),
    (-498, "SpatFrame*", "frameUnpackBuf", "sprite-frame unpack buffer (max*2+20 bytes)"),
    (-494, "GameObject", "iconObject", "second object; Ski Jump posture icon (saveUnder + anim only)"),
    (-416, "GameObject", "player", "main actor: VEIN motion, restore lists, animation"),
    (-338, "long", "nextFrameTick", "event clock / next-frame tick"),
    (-334, "SndTBank**", "sndTable", "current SndT handle"),
    (-330, "AninList**", "animSet", "ANIN/ASer list"),
    (-326, "SpinList**", "spriteSet", "SPIN/SPat list"),
    (-322, "Rect", "savedCrsrPin", "saved CrsrPin rect"),
    (-314, "GrafPort", "screenPort", "main video page"),
    (-206, "GrafPort", "altPort", "alternate video page (ScrnBase xor 0x8000)"),
    (-98, "GrafPtr", "backPort", "page being drawn"),
    (-94, "GrafPtr", "frontPort", "page shown"),
    (-89, "bool", "quitFlag", "main loop ends when set"),
    (-88, "Cursor", "watchCursor", "CURS 4"),
    (-20, "EventRecord", "theEvent", None),
    (-4, "long", "maxMemResult", "MaxMem result at startup"),
]

def size_of(t):
    base = {"char": 1, "schar": 1, "uchar": 1, "bool": 1, "short": 2, "ushort": 2, "long": 4, "ulong": 4,
            "Fixed": 4, "Handle": 4, "Ptr": 4, "GrafPtr": 4, "DialogPtr": 4, "Point": 4, "Rect": 8,
            "Pattern": 8, "BitMap": 14, "Cursor": 68, "EventRecord": 16, "GrafPort": 108}
    n = 1
    while t.endswith("]"):
        b = t.rindex("[")
        n *= int(t[b + 1:-1])
        t = t[:b]
    if t.endswith("*"):
        return 4 * n
    if t in base:
        return base[t] * n
    tt = types[t]
    return tt.get("size", EV_SIZE) * n


def _retype(old, new, where):
    if size_of(old) != size_of(new):
        print("enum retype skipped (size %d != %d): %s %s -> %s" % (size_of(old), size_of(new), where, old, new))
        return old
    return new
for _s, _f, _t in ENUMS["apply"]["fields"]:
    if _s not in types:
        print("enum retype skipped (no struct %s): %s.%s" % (_s, _s, _f)); continue
    for _fld in types[_s]["fields"]:
        if _fld[2] == _f:
            _fld[1] = _retype(_fld[1], _t, _s + "." + _f)
_gt = {n: t for n, t in ENUMS["apply"]["globals"]}
G = [(g[0], _retype(g[1], _gt[g[2]], g[2]), *g[2:]) if g[2] in _gt else g for g in G]

json.dump({"types": types, "globals": [list(g) for g in G]},
          open(os.path.join(ROOT, "docs/globals.json"), "w"), indent=1)
print("types", len(types), "globals", len(G))


# ---------------------------------------------------------------- docs/globals.md
md = ["# A5 globals (Ghidra names)", "",
      "Generated by `tools/ghidra/globals_spec.py` (which also writes `docs/globals.json`, applied by "
      "`tools/ghidra/WGApplyGlobals.java`). Offsets are relative to A5 (Ghidra address `0x200000 + off`).",
      "Event-private fields are taken from a read of each event segment and match the reconstructed sources in [source/](source/).", "",
      "## Globals", "", "| A5 | Size | Type | Name | Meaning |", "|---|---|---|---|---|"]
for off, t, n, c in G:
    md.append("| %d | %d | `%s` | `%s` | %s |" % (off, size_of(t), t, n, c or ""))
md += ["", "`ev` is a union: each event segment uses its own variant, pinned per function with decompiler "
       "union facets by `tools/ghidra/WGForceEventUnion.java` (CODE 7 skating, 8/16 bobsled, 14 hotdog, "
       "15 biathlon, 17 skijump).", ""]
for name, t in types.items():
    if t["kind"] != "struct":
        continue
    md += ["## %s (%d bytes)" % (name, t["size"]), "", t.get("comment", ""), ""]
    ev = name.endswith("Vars")
    md += ["| %s | Type | Field | Meaning |" % ("A5" if ev else "Off"), "|---|---|---|---|"]
    for f in t["fields"]:
        md.append("| %d | `%s` | `%s` | %s |" % (f[0] + EV_BASE if ev else f[0], f[1], f[2], (f[3] if len(f) > 3 and f[3] else "")))
    md.append("")
open(os.path.join(ROOT, "docs/globals.md"), "w").write("\n".join(md))
print("wrote docs/globals.md")
