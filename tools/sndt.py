#!/usr/bin/env python3
"""Decode and render Epyx Winter Games (Mac, 1985) 'SndT' sound resources.

The format and the player were reverse-engineered from CODE segment 3
(see docs/sound.md).  Summary:

  SndT = word table of entry offsets, followed by byte-code streams.
    offset word bit 15 set  -> "music" stream: records n1 n2 n3 dur, played
                               through the ROM Sound Driver four-tone synth
    offset word bit 15 clear -> "effect" stream: one voice, byte commands,
                               rendered by the game's own VBL synth straight
                               into the hardware sound buffer.

Usage:
  python3 -I tools/sndt.py [--loops N] [--maxsec S] [ids...]

Writes extracted/sound/SndT_<id>.txt (listing), SndT_<id>.wav (all entries
concatenated, 0.75 s gaps) and SndT_<id>_<nn>.wav (one per entry).
"""
import os
import struct
import sys
import wave

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
RES = os.path.join(ROOT, 'extracted', 'resources', 'WinterGames')
OUT = os.path.join(ROOT, 'extracted', 'sound')

RATE = 22254            # Mac sound rate 22254.54 Hz (we write 22254)
SPT = 370               # samples per VBL tick (sound buffer length)
TICK_HZ = 22254.54 / SPT  # ~60.15 Hz

# --- data taken from CODE 3 -------------------------------------------------
_code3 = open(os.path.join(RES, 'CODE', '3.bin'), 'rb').read()[4:]
WAVE = _code3[0x460:0x560]                       # 256-byte waveform
NOTE_TABLE = list(struct.unpack('>24L', _code3[0x560:0x5c0]))  # 8.16 rates
NOTE_NAMES = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B',
              'rest', 'x13', 'x14', 'x15']

KNOWN_IDS = [100, 300, 400, 502, 600, 601, 700]


def note_rate(b, transpose=0):
    """CODE3+0x2BA: byte -> 8.16 phase increment (0 for rest)."""
    b &= 0xff
    semi = b & 0x0f
    if semi == 12:
        return 0
    octv = b >> 4
    idx = (semi + transpose) & 0xff
    r = NOTE_TABLE[idx] if idx < 24 else 0  # out of range would read garbage
    sh = (7 - octv) & 63                    # m68k LSR.L Dn: count mod 64
    return 0 if sh >= 32 else r >> sh


def rate_hz(r):
    return r / 65536.0 * RATE / 256.0


def note_str(b, transpose=0):
    b &= 0xff
    semi = b & 0x0f
    if semi == 12:
        return 'rest'
    octv = b >> 4
    # octave nibble 0 = MIDI-style octave 2 (C2 = 65.4 Hz)
    return '%s%d(%.1fHz)' % (NOTE_NAMES[semi], octv + 2, rate_hz(note_rate(b, transpose)))


# --- listing -----------------------------------------------------------------
def read_table(data):
    offs, j, lo = [], 0, len(data)
    while j < lo:
        w = struct.unpack('>H', data[j:j + 2])[0]
        offs.append(w)
        lo = min(lo, w & 0x7fff)
        j += 2
    return offs


def list_music(data, start, used, out):
    p = start
    while p < len(data):
        b = data[p]
        if b == 0xff:
            out.append('  %04x: ff              END' % p); used.update([p]); return
        if b == 0x85:
            n = data[p + 1]
            out.append('  %04x: 85 %02x           LOOP -> %04x (forever)' % (p, n, p - 2 * n))
            used.update([p, p + 1]); return
        n1, n2, n3, d = data[p:p + 4]
        out.append('  %04x: %02x %02x %02x %02x     v1=%-14s v2=%-14s v3/4=%-14s dur=%d' % (
            p, n1, n2, n3, d, note_str(n1), note_str(n2), note_str(n3), d))
        used.update(range(p, p + 4))
        p += 4


def list_effect(data, start, used, out, subs):
    p = start
    tr = 0
    while p < len(data):
        b = data[p]
        if b < 0x80:
            d = data[p + 1]
            out.append('  %04x: %02x %02x           NOTE %-16s dur=%d' % (p, b, d, note_str(b, tr), d))
            used.update([p, p + 1]); p += 2; continue
        c = b & 0x0f
        if b == 0xff or c in (6, 11, 12, 13, 14, 15):
            out.append('  %04x: %02x              END' % (p, b)); used.add(p); return
        if c == 0:
            v = (data[p + 1] << 16) | (data[p + 2] << 8) | data[p + 3]
            sv = v - 0x1000000 if v & 0x800000 else v
            out.append('  %04x: %s     SLIDE  %+d (/65536 per tick, 8.16 rate units)' % (
                p, data[p:p + 4].hex(' '), sv))
            used.update(range(p, p + 4)); p += 4
        elif c == 1:
            r = (data[p + 1] << 8) | data[p + 2]
            out.append('  %04x: %s     RAWRATE 0x%04x dur=%d  (tone %.2f Hz / noise clock %.0f Hz)' % (
                p, data[p:p + 4].hex(' '), r, data[p + 3], rate_hz(r), r / 65536.0 * RATE))
            used.update(range(p, p + 4)); p += 4
        elif c == 2:
            out.append('  %04x: %02x %02x           SLIDE OFF' % (p, b, data[p + 1]))
            used.update([p, p + 1]); p += 2
        elif c == 3:
            out.append('  %04x: %02x %02x           MASK  = 0x%02x' % (p, b, data[p + 1], data[p + 1]))
            used.update([p, p + 1]); p += 2
        elif c == 4:
            v = data[p + 1]
            out.append('  %04x: %02x %02x           MASKDELTA %+d per tick' % (
                p, b, v, v - 256 if v & 0x80 else v))
            used.update([p, p + 1]); p += 2
        elif c == 5:
            n = data[p + 1]
            out.append('  %04x: %02x %02x           LOOP -> %04x (forever)' % (p, b, n, p - 2 * n))
            used.update([p, p + 1]); return
        elif c == 7:
            out.append('  %04x: %02x %02x           SYNTH %s' % (
                p, b, data[p + 1], 'NOISE (LFSR seed 0x57a8)' if data[p + 1] else 'WAVE'))
            used.update([p, p + 1]); p += 2
        elif c == 8:
            t = struct.unpack('>H', data[p + 2:p + 4])[0]
            out.append('  %04x: %s     CALL  %04x' % (p, data[p:p + 4].hex(' '), t))
            subs.add(t)
            used.update(range(p, p + 4)); p += 4
        elif c == 9:
            out.append('  %04x: %02x              RETURN' % (p, b)); used.add(p); return
        elif c == 10:
            tr = data[p + 1]
            out.append('  %04x: %02x %02x           TRANSPOSE %+d semitones' % (p, b, data[p + 1], tr))
            used.update([p, p + 1]); p += 2


def listing(rid, data):
    out = ['SndT %d  (%d bytes)' % (rid, len(data)), '']
    offs = read_table(data)
    out.append('Entry table (%d entries):' % len(offs))
    for i, w in enumerate(offs):
        out.append('  #%-2d %04x  %s @%04x' % (i, w, 'MUSIC ' if w & 0x8000 else 'EFFECT', w & 0x7fff))
    used = set(range(2 * len(offs)))
    subs, done = set(), set()
    for i, w in enumerate(offs):
        out.append('')
        if w & 0x8000:
            out.append('Entry #%d: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4)' % i)
            list_music(data, w & 0x7fff, used, out)
        else:
            out.append('Entry #%d: EFFECT (single voice, game VBL synth)' % i)
            list_effect(data, w, used, out, subs)
    while subs - done:
        s = min(subs - done)
        done.add(s)
        out.append('')
        out.append('Subroutine @%04x:' % s)
        list_effect(data, s, used, out, subs)
    rest = [i for i in range(len(data)) if i not in used]
    if rest:
        out.append('')
        out.append('Bytes not reached from any entry:')
        runs, st = [], rest[0]
        for a, b in zip(rest, rest[1:] + [None]):
            if b != a + 1:
                runs.append((st, a)); st = b
        for a, b in runs:
            out.append('  %04x-%04x: %s' % (a, b, data[a:b + 1].hex(' ')))
    return '\n'.join(out) + '\n'


# --- renderer (emulation of the CODE 3 VBL task, one tick = 370 samples) -----
class Player:
    def __init__(self, data, loops=1):
        self.d = data
        self.loops = loops
        # effect-voice state (CODE3 0x5C0 block)
        self.w4 = 0          # a2@4  wave phase int / LFSR
        self.w6 = 0          # a2@6  wave phase frac / last noise sample
        self.freq = 0        # a2@8
        self.slide = 0       # a2@12
        self.counter = 0xff  # a2@24
        self.mask = 0xff     # a2@25
        self.mdelta = 0      # a2@26
        self.transpose = 0   # a2@27
        self.music = False   # a2@28
        self.noise = False   # a2@32 == 0x41A
        self.ret = 0         # a2@40
        self.ptr = 0         # a2@20
        self.nacc = 0        # junk D0 used by noise routine
        # four-tone record (CODE3 0x192)
        self.ftrate = [0, 0, 0, 0]
        self.ftphase = [0, 0, 0, 0]
        self.last = 0x80

    def start(self, n):                          # CODE3+0x4E
        w = struct.unpack('>H', self.d[2 * n:2 * n + 2])[0]
        self.noise = False
        if w & 0x8000:
            self.music = True
        else:
            self.mask = 0xff; self.slide = 0; self.mdelta = 0
            self.transpose = 0; self.music = False
        self.ptr = w & 0x7fff
        self.counter = 1
        self.jumps = 0

    def _stop(self):
        self.counter = 0xff

    def tick(self):
        """Return 370 sample bytes for one VBL, or None once stopped."""
        d = self.d
        if self.counter == 0xff:
            return None
        if self.music:
            self.counter = (self.counter - 1) & 0xff
            if self.counter == 0:
                p, guard = self.ptr, 0
                while True:
                    guard += 1
                    b = d[p]; p += 1
                    if b == 0xff or guard > 1000:
                        self._stop(); self.music = False
                        return None
                    if b == 0x85:
                        self.jumps += 1
                        if self.jumps > self.loops:
                            self._stop(); return None
                        p = p - 1 - 2 * d[p]
                        continue
                    r1 = note_rate(b, self.transpose)
                    r2 = note_rate(d[p], self.transpose)
                    r3 = note_rate(d[p + 1], self.transpose)
                    self.ftrate = [r1, r2, r3, r3]
                    self.counter = d[p + 2]
                    self.ptr = p + 3
                    break
            elif self.counter == 2:
                self.ftrate = [0, 0, 0, 0]
            return self._fourtone()
        # effect mode
        self.counter = (self.counter - 1) & 0xff
        if self.counter == 0:
            p, guard = self.ptr, 0
            while True:
                guard += 1
                if guard > 10000:
                    self._stop(); return None
                b = d[p]; p += 1
                if b < 0x80:
                    self.freq = note_rate(b, self.transpose)
                    self.counter = d[p]; self.ptr = p + 1
                    break
                c = b & 0x0f
                if b == 0xff or c in (6, 11, 12, 13, 14, 15):
                    self.counter = 0xff; self.freq = 0; self.slide = 0
                    break
                if c == 0:
                    self.slide = (d[p] << 16) | (d[p + 1] << 8) | d[p + 2]; p += 3
                elif c == 1:
                    self.freq = (d[p] << 8) | d[p + 1]
                    self.counter = d[p + 2]; self.ptr = p + 3
                    break
                elif c == 2:
                    self.slide = 0; p += 1
                elif c == 3:
                    self.mask = d[p]; p += 1
                elif c == 4:
                    self.mdelta = d[p]; p += 1
                elif c == 5:
                    self.jumps += 1
                    if self.jumps > self.loops:
                        self._stop(); return None
                    p = p - 1 - 2 * d[p]
                elif c == 7:
                    if d[p]:
                        self.noise = True; self.w4 = 0x57a8
                    else:
                        self.noise = False
                    p += 1
                elif c == 8:
                    self.ret = p + 3
                    p = struct.unpack('>H', d[p + 1:p + 3])[0]
                elif c == 9:
                    p = self.ret
                elif c == 10:
                    self.transpose = d[p]; p += 1
        # 0x3AC: apply slide and mask delta every tick
        self.freq = (self.freq + self.slide) & 0xffffffff
        self.mask = (self.mask + self.mdelta) & 0xff
        buf = self._noise() if self.noise else self._wave()
        if self.counter == 0xff:     # stopped this tick: buffer was still filled
            pass
        return buf

    def _wave(self):                                 # CODE3+0x3D0
        d0 = self.w6; d3 = self.w4 & 0xff
        lo = self.freq & 0xffff; hi = (self.freq >> 16) & 0xff
        m = self.mask; out = bytearray(SPT)
        for i in range(SPT):
            d0 += lo
            x = d0 >> 16; d0 &= 0xffff
            d3 = (d3 + hi + x) & 0xff
            out[i] = WAVE[d3] & m
        self.w6 = d0; self.w4 = d3
        return out

    def _noise(self):                                # CODE3+0x41A
        d3 = self.w4; d7 = self.w6; d0 = self.nacc
        lo = self.freq & 0xffff; m = self.mask
        out = bytearray(SPT)
        for i in range(SPT):
            d0 += lo
            if d0 > 0xffff:
                d0 &= 0xffff
                d3 <<= 1
                if d3 > 0xffff:
                    d3 = (d3 & 0xffff) ^ 0x1d87
                d7 = (d3 & 0xff00) | (d3 & m)
            out[i] = d7 & 0xff
        self.w4 = d3; self.w6 = d7; self.nacc = d0
        return out

    def _fourtone(self):
        """Approximation of the ROM four-tone synth: all four voices use the
        same 256-byte wave; output = (w1+w2+w3+w4) >> 2 (assumed)."""
        r = self.ftrate; ph = self.ftphase
        out = bytearray(SPT)
        for i in range(SPT):
            s = 0
            for v in range(4):
                ph[v] = (ph[v] + r[v]) & 0xffffff
                s += WAVE[ph[v] >> 16]
            out[i] = s >> 2
        return out


def render_entry(data, n, loops=1, maxsec=120.0):
    pl = Player(data, loops)
    pl.start(n)
    buf = bytearray()
    maxticks = int(maxsec * TICK_HZ)
    last = 0x80
    for _ in range(maxticks):
        t = pl.tick()
        if t is None:
            break
        buf += t
        last = t[-1]
    # after stop the Mac keeps playing the (constant) buffer -> fade to 0x80
    tail = int(RATE * 0.05)
    for i in range(tail):
        buf.append(int(last + (0x80 - last) * (i + 1) / tail))
    return bytes(buf)


def write_wav(path, samples):
    with wave.open(path, 'wb') as w:
        w.setnchannels(1)
        w.setsampwidth(1)        # 8-bit unsigned, like the Mac DAC
        w.setframerate(RATE)
        w.writeframes(samples)


def main(argv):
    loops, maxsec, ids = 1, 120.0, []
    i = 0
    while i < len(argv):
        a = argv[i]
        if a == '--loops':
            loops = int(argv[i + 1]); i += 2; continue
        if a == '--maxsec':
            maxsec = float(argv[i + 1]); i += 2; continue
        ids.append(int(a)); i += 1
    ids = ids or KNOWN_IDS
    os.makedirs(OUT, exist_ok=True)
    # waveform + pitch table from CODE 3 data
    with open(os.path.join(OUT, 'wave_CODE3_0460.bin'), 'wb') as f:
        f.write(WAVE)
    with open(os.path.join(OUT, 'tables_CODE3.txt'), 'w') as f:
        f.write('256-byte waveform, CODE 3 + 0x0460 (unsigned, 0x80 = centre):\n')
        for a in range(0, 256, 16):
            f.write('  %02x: %s\n' % (a, WAVE[a:a + 16].hex(' ')))
        f.write('\nPitch table, CODE 3 + 0x0560, 24 x 8.16 fixed phase increments '
                '(octave 7 values; shifted right by 7-octave):\n')
        for k, r in enumerate(NOTE_TABLE):
            f.write('  %2d %-3s 0x%08x  oct7 = %8.2f Hz   oct0 = %7.2f Hz\n' % (
                k, NOTE_NAMES[k % 12], r, rate_hz(r), rate_hz(r >> 7)))
    # the raw cycle repeated 200x = 2.3 s of an ~86.9 Hz tone (rate 1.0)
    write_wav(os.path.join(OUT, 'wave_CODE3_0460_loop.wav'), bytes(WAVE) * 200)
    for rid in ids:
        data = open(os.path.join(RES, 'SndT', '%d.bin' % rid), 'rb').read()
        with open(os.path.join(OUT, 'SndT_%d.txt' % rid), 'w') as f:
            f.write(listing(rid, data))
        allbuf = bytearray()
        offs = read_table(data)
        for n in range(len(offs)):
            s = render_entry(data, n, loops, maxsec)
            write_wav(os.path.join(OUT, 'SndT_%d_%02d.wav' % (rid, n)), s)
            allbuf += s + bytes([0x80]) * int(RATE * 0.75)
            print('SndT %d #%d: %s %.2fs' % (rid, n, 'music ' if offs[n] & 0x8000 else 'effect',
                                             len(s) / RATE))
        write_wav(os.path.join(OUT, 'SndT_%d.wav' % rid), bytes(allbuf))


if __name__ == '__main__':
    main(sys.argv[1:])
