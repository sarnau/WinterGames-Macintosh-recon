#!/usr/bin/env python3
"""Build a copy-protection-free DiskCopy 4.2 image of Winter Games.

Changes relative to the input image:
  * WinterGames resource fork:
      - CODE 0: jump table stored decrypted (entry 0 = LoadSeg(1) at offset 0,
        i.e. the Segment Loader enters the game's real main directly)
      - removed CODE 21494 (protection loader), CODE 17886 (disk check +
        decryptor), CODE 23210 (jump-table key block)
      - removed DLOG 20623 / DITL 9525 ("This is an unauthorized copy...")
  * removed the four invisible 512-byte mastering files /)J0, I™•¢, PT;f, feSR
  * World Records: if the shipped file is all zeros, the Biathlon (+28) time is set
    to 0x00633B09 = 99:59.9, the default CODE 20:0x00CA writes when it creates the
    file itself, and the Bobsled (+140) time to 0x00633A09 = 99:58.9. With 0:00.0
    stored, the "result <= record" test for time events (CODE 21:0x009E) can never
    succeed. Bobsled gets 99:58.9 instead of the game's 99:59.9 because a crashed run
    is stored as 99:59.0 (CODE 8:0x09AA), which would beat 99:59.9 and set a record.
    Skip with --keep-records.
  * MFS block map / free count / file count updated, freed blocks and their tags zeroed
  * DiskCopy data and tag checksums recomputed

Usage: build_unprotected.py <in.dc42> <out.dc42> [--keep-records]
"""
import os, struct, sys, time
sys.path.insert(0, os.path.dirname(__file__))
import decrypt_jt

APP = 'WinterGames'
DROP_RES = {('CODE', 21494), ('CODE', 17886), ('CODE', 23210), ('DLOG', 20623), ('DITL', 9525)}
RECORDS = 'World Records'
TIME_EVENT_DEFAULTS = {28: 0x00633B09, 140: 0x00633A09}  # Biathlon 99:59.9, Bobsled 99:58.9 (< crash time 99:59.0)
DROP_FILES = {'/)J0', 'I™•¢', 'PT;f', 'feSR'}
MAC_EPOCH_OFFSET = 2082844800  # seconds between 1904-01-01 and 1970-01-01


# ---------------------------------------------------------------- DiskCopy 4.2
def dc42_checksum(data):
    s = 0
    for i in range(0, len(data), 2):
        s = (s + ((data[i] << 8) | data[i + 1])) & 0xFFFFFFFF
        s = ((s >> 1) | (s << 31)) & 0xFFFFFFFF
    return s


def dc42_read(path):
    raw = open(path, 'rb').read()
    dsize, tsize, dsum, tsum = struct.unpack('>IIII', raw[64:80])
    disk = bytearray(raw[84:84 + dsize])
    tags = bytearray(raw[84 + dsize:84 + dsize + tsize])
    assert dc42_checksum(disk) == dsum, 'data checksum mismatch in input'
    assert dc42_checksum(tags[12:]) == tsum, 'tag checksum mismatch in input'
    return raw[:84], disk, tags


def dc42_write(path, header, disk, tags, name):
    h = bytearray(header)
    nb = name.encode('mac_roman')[:63]
    h[0:64] = bytes([len(nb)]) + nb + bytes(63 - len(nb))
    struct.pack_into('>IIII', h, 64, len(disk), len(tags),
                     dc42_checksum(disk), dc42_checksum(tags[12:]) if tags else 0)
    open(path, 'wb').write(bytes(h) + bytes(disk) + bytes(tags))


# ---------------------------------------------------------------- MFS
class MFS:
    def __init__(self, disk, tags):
        self.disk, self.tags = disk, tags
        m = disk[1024:1024 + 512]
        (self.sig, _, _, _, self.nmfls, self.dirst, self.bllen, self.nmalblks, self.alblksiz,
         _, self.alblst, _, self.freebks) = struct.unpack('>HIIHHHHHIIHIH', m[:36])
        assert self.sig == 0xD2D7
        mb = disk[1024 + 64:1024 + 64 + (self.nmalblks * 12 + 7) // 8]
        self.map = {}
        for n in range(2, self.nmalblks + 2):
            bit = (n - 2) * 12
            w = (mb[bit // 8] << 8) | mb[bit // 8 + 1]
            self.map[n] = (w >> 4) & 0xFFF if bit % 8 == 0 else w & 0xFFF

    def flush_map(self):
        nbytes = (self.nmalblks * 12 + 7) // 8
        mb = bytearray(nbytes + 1)
        for n, v in self.map.items():
            bit = (n - 2) * 12
            b = bit // 8
            if bit % 8 == 0:
                mb[b] = v >> 4
                mb[b + 1] = (mb[b + 1] & 0x0F) | ((v & 0xF) << 4)
            else:
                mb[b] = (mb[b] & 0xF0) | (v >> 8)
                mb[b + 1] = v & 0xFF
        self.disk[1024 + 64:1024 + 64 + nbytes] = mb[:nbytes]
        self.freebks = sum(1 for v in self.map.values() if v == 0)
        struct.pack_into('>H', self.disk, 1024 + 12, self.nmfls)
        struct.pack_into('>H', self.disk, 1024 + 34, self.freebks)

    def blk_off(self, n):
        return self.alblst * 512 + (n - 2) * self.alblksiz

    def chain(self, start):
        out, n = [], start
        while n not in (0, 1):
            out.append(n)
            n = self.map[n]
            if n == 1:
                break
        return out

    def entries(self):
        """Yields (sector, offset, length, parsed-dict)."""
        for sec in range(self.dirst, self.dirst + self.bllen):
            s = self.disk[sec * 512:(sec + 1) * 512]
            p = 0
            while p < 512 - 51 and s[p] & 0x80:
                nl = s[p + 50]
                ln = 51 + nl + ((51 + nl) & 1)
                f = struct.unpack('>B16sIHIIHIIII', bytes(s[p + 1:p + 50]))
                yield sec, p, ln, dict(name=bytes(s[p + 51:p + 51 + nl]).decode('mac_roman'),
                                       fnum=f[2], stblk=f[3], lglen=f[4], rstblk=f[6], rlglen=f[7])
                p += ln

    def read_fork(self, start, length):
        return b''.join(bytes(self.disk[self.blk_off(n):self.blk_off(n) + self.alblksiz])
                        for n in self.chain(start))[:length]

    def free_block(self, n):
        self.map[n] = 0
        o = self.blk_off(n)
        self.disk[o:o + self.alblksiz] = bytes(self.alblksiz)
        spb = self.alblksiz // 512
        first_sector = o // 512
        if self.tags:
            for s in range(first_sector, first_sector + spb):
                self.tags[s * 12:(s + 1) * 12] = bytes(12)

    def rewrite_rsrc(self, name, data, mtime):
        for sec, p, ln, e in self.entries():
            if e['name'] != name:
                continue
            blocks = self.chain(e['rstblk'])
            need = (len(data) + self.alblksiz - 1) // self.alblksiz
            assert need <= len(blocks), 'new fork larger than old one (not supported)'
            for i, n in enumerate(blocks[:need]):
                chunk = data[i * self.alblksiz:(i + 1) * self.alblksiz]
                o = self.blk_off(n)
                self.disk[o:o + self.alblksiz] = chunk + bytes(self.alblksiz - len(chunk))
            self.map[blocks[need - 1]] = 1
            for n in blocks[need:]:
                self.free_block(n)
            base = sec * 512 + p
            # flRLgLen @ +34, flRPyLen @ +38, flMdDat @ +46
            struct.pack_into('>II', self.disk, base + 34, len(data), need * self.alblksiz)
            struct.pack_into('>I', self.disk, base + 46, mtime)
            return
        raise KeyError(name)

    def rewrite_data_same_size(self, name, data):
        for sec, p, ln, e in self.entries():
            if e['name'] == name:
                assert len(data) == e['lglen']
                for i, n in enumerate(self.chain(e['stblk'])):
                    chunk = data[i * self.alblksiz:(i + 1) * self.alblksiz]
                    o = self.blk_off(n)
                    self.disk[o:o + len(chunk)] = chunk
                return
        raise KeyError(name)

    def delete_files(self, names):
        removed = []
        for sec in range(self.dirst, self.dirst + self.bllen):
            keep = []
            for s2, p, ln, e in list(self.entries()):
                if s2 != sec:
                    continue
                raw = bytes(self.disk[sec * 512 + p:sec * 512 + p + ln])
                if e['name'] in names:
                    for start in (e['stblk'], e['rstblk']):
                        for n in self.chain(start):
                            self.free_block(n)
                    removed.append(e['name'])
                else:
                    keep.append(raw)
            buf = b''.join(keep)
            self.disk[sec * 512:(sec + 1) * 512] = buf + bytes(512 - len(buf))
        self.nmfls -= len(removed)
        return removed


# ---------------------------------------------------------------- resource fork
def rsrc_parse(data):
    doff, moff, dlen, mlen = struct.unpack('>IIII', data[:16])
    m = data[moff:moff + mlen]
    fattr, tlo, nlo = struct.unpack('>HHH', m[22:28])
    ntypes = struct.unpack('>H', m[tlo:tlo + 2])[0] + 1
    types = []
    for t in range(ntypes):
        rtype, cnt, rlo = struct.unpack('>4sHH', m[tlo + 2 + t * 8:tlo + 10 + t * 8])
        lst = []
        for i in range(cnt + 1):
            e = m[tlo + rlo + i * 12:tlo + rlo + i * 12 + 12]
            rid, noff, a_off = struct.unpack('>hHI', e[:8])
            name = None if noff == 0xFFFF else m[nlo + noff + 1:nlo + noff + 1 + m[nlo + noff]]
            off = doff + (a_off & 0xFFFFFF)
            ln = struct.unpack('>I', data[off:off + 4])[0]
            lst.append([rid, a_off >> 24, name, data[off + 4:off + 4 + ln], off, e[8:12]])
        types.append([rtype, lst])
    return dict(hdr_pad=data[16:doff], map_res=m[16:22], fattr=fattr, types=types)


def rsrc_build(r):
    doff = 16 + len(r['hdr_pad'])
    body, names = bytearray(), bytearray()
    types = [t for t in r['types'] if t[1]]
    # lay out data in the original on-disk order (it differs from map order)
    data_off = {}
    for res in sorted((x for t in types for x in t[1]), key=lambda x: x[4]):
        data_off[id(res)] = len(body)
        body += struct.pack('>I', len(res[3])) + res[3]
    tl = bytearray(struct.pack('>H', (len(types) - 1) & 0xFFFF))
    refs = bytearray()
    reflist_start = 2 + 8 * len(types)
    for rtype, lst in types:
        tl += struct.pack('>4sHH', rtype, len(lst) - 1, reflist_start + len(refs))
        for res in lst:
            rid, attr, name, d = res[:4]
            noff = 0xFFFF
            if name is not None:
                noff = len(names)
                names += bytes([len(name)]) + name
            refs += struct.pack('>hHI', rid, noff, (attr << 24) | data_off[id(res)]) + res[5]
    tlo = 28
    nlo = tlo + len(tl) + len(refs)
    mlen = nlo + len(names)
    moff = doff + len(body)
    hdr = struct.pack('>IIII', doff, moff, len(body), mlen)
    m = hdr + bytes(r['map_res']) + struct.pack('>HHH', r['fattr'], tlo, nlo) + tl + refs + names
    return hdr + bytes(r['hdr_pad']) + bytes(body) + m


# ---------------------------------------------------------------- main
def main(src, dst, *_):
    header, disk, tags = dc42_read(src)
    fs = MFS(disk, tags)
    app = next(e for _, _, _, e in fs.entries() if e['name'] == APP)
    fork = fs.read_fork(app['rstblk'], app['rlglen'])
    r = rsrc_parse(fork)
    assert rsrc_build(r) == fork, 'resource fork round-trip is not byte-identical'

    codes = {x[0]: x[3] for rt, lst in r['types'] if rt == b'CODE' for x in lst}
    c0, key = codes[0], codes[23210]
    jtlen = struct.unpack('>I', c0[8:12])[0]
    jt = bytearray(c0[16:16 + jtlen])
    jt[0:8] = key[0:8]
    dec = decrypt_jt.decrypt_long(bytes(jt), 0x99ED6A4B, 0x1A2B3C4D)
    for i in range(jtlen // 8):
        _, mv, seg, trap = struct.unpack('>HHHH', dec[i * 8:i * 8 + 8])
        assert mv == 0x3F3C and trap == 0xA9F0 and 1 <= seg <= 22, f'bad JT entry {i}'
    new_c0 = c0[:16] + dec + c0[16 + jtlen:]

    removed = []
    for t in r['types']:
        tname = t[0].decode('mac_roman')
        keep = []
        for res in t[1]:
            if (tname, res[0]) in DROP_RES:
                removed.append(f'{tname} {res[0]}')
                continue
            if tname == 'CODE' and res[0] == 0:
                res[3] = new_c0
            keep.append(res)
        t[1] = keep
    assert len(removed) == len(DROP_RES), removed
    new_fork = rsrc_build(r)

    mtime = int(time.time()) + MAC_EPOCH_OFFSET
    fs.rewrite_rsrc(APP, new_fork, mtime)
    if '--keep-records' not in sys.argv:
        rec_e = next(e for _, _, _, e in fs.entries() if e['name'] == RECORDS)
        rec = bytearray(fs.read_fork(rec_e['stblk'], rec_e['lglen']))
        assert len(rec) == 168
        if not any(rec):
            for off, val in TIME_EVENT_DEFAULTS.items():
                struct.pack_into('>I', rec, off, val)
            fs.rewrite_data_same_size(RECORDS, bytes(rec))
            print('World Records: set Biathlon default to 99:59.9, Bobsled to 99:58.9')
        else:
            print('World Records: file not all-zero, left unchanged')
    gone = fs.delete_files(DROP_FILES)
    assert sorted(gone) == sorted(DROP_FILES), gone
    fs.flush_map()

    dc42_write(dst, header, disk, tags, 'Winter Games')
    print(f'resource fork {len(fork)} -> {len(new_fork)} bytes; removed {", ".join(removed)}')
    print(f'deleted files: {gone}; files now {fs.nmfls}, free blocks {fs.freebks}')
    print(f'wrote {dst}')


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
