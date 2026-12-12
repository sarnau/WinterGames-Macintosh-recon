#!/usr/bin/env python3
"""Extract all files from a DiskCopy 4.2 image containing an MFS volume.

Writes, per file: <name>.data, <name>.rsrc (if non-empty), and a
catalog.json describing type/creator/flags/dates. Also writes the raw
sector image (disk.img) and the boot blocks.
"""
import json, os, struct, sys, datetime

MAC_EPOCH = datetime.datetime(1904, 1, 1)

def macdate(v):
    return (MAC_EPOCH + datetime.timedelta(seconds=v)).isoformat()

def safe(name):
    return name.replace('/', ':').replace('\x00', '')

def main(img_path, out_dir):
    raw = open(img_path, 'rb').read()
    name_len = raw[0]
    data_size, tag_size = struct.unpack('>II', raw[64:72])
    disk = raw[84:84 + data_size]
    os.makedirs(out_dir, exist_ok=True)
    open(os.path.join(out_dir, 'disk.img'), 'wb').write(disk)
    open(os.path.join(out_dir, 'bootblocks.bin'), 'wb').write(disk[:1024])

    mdb = disk[1024:1024 + 512]
    (sig, crdate, lsbkup, atrb, nmfls, dirst, bllen, nmalblks, alblksiz,
     clpsiz, alblst, nxtfnum, freebks) = struct.unpack('>HIIHHHHHIIHIH', mdb[:36])
    assert sig == 0xD2D7, 'not MFS'
    vname = mdb[36 + 1:36 + 1 + mdb[36]].decode('mac_roman')

    # 12-bit allocation block map, starting right after the MDB fields (offset 64)
    mapbytes = disk[1024 + 64:1024 + 64 + (nmalblks * 12 + 7) // 8 + 2]
    def blkmap(n):  # n >= 2
        i = n - 2
        bit = i * 12
        b = bit // 8
        w = (mapbytes[b] << 8) | mapbytes[b + 1]
        return (w >> 4) & 0xFFF if bit % 8 == 0 else w & 0xFFF

    def read_fork(start, length):
        out = bytearray()
        blk = start
        while blk not in (0, 1) and len(out) < length + alblksiz:
            off = (alblst * 512) + (blk - 2) * alblksiz
            out += disk[off:off + alblksiz]
            nxt = blkmap(blk)
            if nxt == 1:
                break
            blk = nxt
        return bytes(out[:length])

    files = []
    for sec in range(dirst, dirst + bllen):
        s = disk[sec * 512:(sec + 1) * 512]
        p = 0
        while p < 512 - 51:
            flags = s[p]
            if not (flags & 0x80):
                break
            (typ, usr, fnum, stblk, lglen, pylen, rstblk, rlglen, rpylen,
             crdat, mddat) = struct.unpack('>B16sIHIIHIIII', s[p + 1:p + 50])
            nl = s[p + 50]
            name = s[p + 51:p + 51 + nl].decode('mac_roman')
            ftype, creator, fdflags, vx, vy, folder = struct.unpack('>4s4sHhhh', usr)
            files.append(dict(
                name=name, file_num=fnum, locked=bool(flags & 1),
                type=ftype.decode('mac_roman'), creator=creator.decode('mac_roman'),
                finder_flags=hex(fdflags), icon_pos=[vx, vy], folder=folder,
                data_len=lglen, rsrc_len=rlglen, data_start=stblk, rsrc_start=rstblk,
                created=macdate(crdat), modified=macdate(mddat)))
            base = os.path.join(out_dir, safe(name))
            open(base + '.data', 'wb').write(read_fork(stblk, lglen))
            if rlglen:
                open(base + '.rsrc', 'wb').write(read_fork(rstblk, rlglen))
            ent = 51 + nl
            p += ent + (ent & 1)

    info = dict(volume=vname, created=macdate(crdate), last_backup=macdate(lsbkup),
                num_files=nmfls, alloc_blocks=nmalblks, alloc_block_size=alblksiz,
                free_blocks=freebks, next_file_num=nxtfnum, files=files)
    json.dump(info, open(os.path.join(out_dir, 'catalog.json'), 'w'), indent=2)
    for f in files:
        print(f"{f['name']:32} {f['type']}/{f['creator']} data={f['data_len']:7} rsrc={f['rsrc_len']:7} folder={f['folder']}")

if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
