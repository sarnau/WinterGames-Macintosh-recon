#!/usr/bin/env python3
"""Put text files into a LisaEm ProFile image without typing them into the Lisa.

The Lisa file system is not rewritten here. Instead, "slot" files are made once on the
Lisa itself (FILE-MGR copies of a large text file, e.g. LIBTK/PABC.TEXT from Workshop disk
9), and this tool overwrites the data pages of a slot in place: same pages, same file size,
so the catalog and the allocation map stay valid.

How the image is laid out (dc42, 512-byte pages, 20-byte tags after all the data):
  tag  0-1 version, 2-3 volume, 4-5 file ID, 6-7 bytes used (bit 15: checksummed),
       8-10 absolute page, 11 check byte, 12-13 relative page, 14-16 next, 17-19 previous.
  For a checksummed page the XOR of the 20 tag bytes and the 512 data bytes is zero (the
  Lisa OS ProFile driver, SOURCE-PROFILEASM.TEXT, RDHDR/RDDATA): the check byte is set so.
A Lisa text file: relative pages 0-1 are a header; the text follows in 1024-byte blocks
(two pages), lines end in CR, no line crosses a block, a block is padded with NULs.

Usage:
  lisa_slots.py find IMAGE BEFORE NAME FILEID [NAME FILEID ...]
      record the slots (file IDs from lisafsh-tool's dir) in slots.json next to IMAGE;
      the slot's pages are those with its file ID that changed since BEFORE
  lisa_slots.py put IMAGE NAME TEXTFILE [NAME TEXTFILE ...]
      write the text of TEXTFILE (host line ends) into slot NAME
  lisa_slots.py get IMAGE BEFORE OUTDIR
      save every file whose pages changed since BEFORE as OUTDIR/<fileid>.bin, and a text
      file as <fileid>.txt too (e.g. a compiler listing; the object file for the compare tool)
LisaEm may keep running: put writes only the changed pages, in place, and the Lisa reads a
file's pages from the disk when it opens the file. Do it while the Lisa is at a prompt.
"""
import json
import sys
from functools import reduce
from pathlib import Path


class Image:
    def __init__(self, path):
        self.path = path
        self.d = bytearray(open(path, 'rb').read())
        self.datasize = int.from_bytes(self.d[64:68], 'big')
        self.tagsize = int.from_bytes(self.d[68:72], 'big')
        self.pages = self.datasize // 512
        self.tagbytes = self.tagsize // self.pages
        assert self.tagbytes == 20, 'ProFile images only'
        self.dirty = set()

    def tag(self, s):
        o = 84 + self.datasize + s * 20
        return self.d[o:o + 20]

    def data(self, s):
        return self.d[84 + s * 512:84 + s * 512 + 512]

    def put_page(self, s, data):
        assert len(data) == 512
        self.d[84 + s * 512:84 + s * 512 + 512] = data
        o = 84 + self.datasize + s * 20
        t = self.d[o:o + 20]
        assert t[6] & 0x80
        t[11] = 0
        t[11] = reduce(lambda a, c: a ^ c, bytes(t) + bytes(data), 0)
        self.d[o:o + 20] = t
        self.dirty |= {(84 + s * 512, 512), (o, 20)}

    def fix_checksums(self):
        """The dc42 header checksums: add each big-endian word, rotate right by one."""
        def chk(buf):
            s = 0
            for i in range(0, len(buf), 2):
                s = (s + int.from_bytes(buf[i:i + 2], 'big')) & 0xffffffff
                s = ((s >> 1) | (s << 31)) & 0xffffffff
            return s
        data = self.d[84:84 + self.datasize]
        tags = self.d[84 + self.datasize + self.tagbytes:84 + self.datasize + self.tagsize]  # page 0 not counted
        self.d[72:76] = chk(data).to_bytes(4, 'big')
        self.d[76:80] = chk(tags).to_bytes(4, 'big')

    def save(self):
        """Write back only what changed, in place: LisaEm may have the image mapped."""
        self.fix_checksums()
        with open(self.path, 'r+b') as f:
            for off, n in sorted(self.dirty | {(72, 8)}):
                f.seek(off)
                f.write(self.d[off:off + n])


def slotfile(image):
    return Path(image).with_name('slots.json')  # kept next to the image


def find(image, before, pairs):
    img, old = Image(image), Image(before)
    slots = json.loads(slotfile(image).read_text()) if slotfile(image).exists() else {}
    for name, fid in pairs:
        fid = int(fid, 16)
        pages = [s for s in range(img.pages)
                 if int.from_bytes(img.tag(s)[4:6], 'big') == fid
                 and (img.tag(s) != old.tag(s) or img.data(s) != old.data(s))]
        pages.sort(key=lambda s: int.from_bytes(img.tag(s)[12:14], 'big'))
        rel = [int.from_bytes(img.tag(s)[12:14], 'big') for s in pages]
        assert rel == list(range(len(rel))), (name, rel)
        slots[name] = {'fileid': fid, 'pages': pages,
                       'capacity': (len(pages) - 2) // 2 * 1024}
        print('%-8s file ID %04x, %d pages, room for %d bytes of text'
              % (name, fid, len(pages), slots[name]['capacity']))
    slotfile(image).write_text(json.dumps(slots, indent=1))


def blocks_of(text):
    lines = text.replace('\r\n', '\n').split('\n')
    if lines and lines[-1] == '':
        lines.pop()
    out, cur = [], b''
    for line in lines:
        b = line.encode('latin-1') + b'\r'
        assert len(b) <= 1024
        if len(cur) + len(b) > 1024:
            out.append(cur)
            cur = b''
        cur += b
    out.append(cur)
    return [c.ljust(1024, b'\0') for c in out]


def put(image, pairs):
    img = Image(image)
    slots = json.loads(slotfile(image).read_text())
    for name, path in pairs:
        slot = slots[name]
        blocks = blocks_of(Path(path).read_text())
        room = (len(slot['pages']) - 2) // 2
        if len(blocks) > room:
            sys.exit('%s: %d blocks, slot %s holds %d' % (path, len(blocks), name, room))
        # the slot keeps its length: an unused block holds one empty line (a block of NULs
        # alone is read as illegal characters)
        blocks += [b'\r'.ljust(1024, b'\0')] * (room - len(blocks))
        for i, blk in enumerate(blocks):
            img.put_page(slot['pages'][2 + 2 * i], blk[:512])
            img.put_page(slot['pages'][3 + 2 * i], blk[512:])
        print('%-8s <- %s (%d of %d blocks)' % (name, path, len([b for b in blocks if b.strip(b'\0\r')]), room))
    img.save()


def get(image, before, outdir):
    img, old = Image(image), Image(before)
    files = {}
    for s in range(img.pages):
        if img.tag(s) == old.tag(s) and img.data(s) == old.data(s):
            continue
        fid = int.from_bytes(img.tag(s)[4:6], 'big')
        if 5 <= fid < 0xff00:
            files.setdefault(fid, set())
    for fid in files:
        pages = sorted((int.from_bytes(img.tag(s)[12:14], 'big'), s) for s in range(img.pages)
                       if int.from_bytes(img.tag(s)[4:6], 'big') == fid
                       and (img.tag(s) != old.tag(s) or img.data(s) != old.data(s)))
        data = b''.join(img.data(s) for _, s in pages)
        out = Path(outdir)
        out.mkdir(parents=True, exist_ok=True)
        (out / ('%04x.bin' % fid)).write_bytes(data)
        text = data[1024:]
        if text and all(c in b'\r\t\0' or 32 <= c < 127 or c == 16 for c in text[:2048]):
            # DLE n = n-32 leading blanks
            t = bytearray()
            i = 0
            while i < len(text):
                if text[i] == 16 and i + 1 < len(text):
                    t += b' ' * (text[i + 1] - 32)
                    i += 2
                    continue
                if text[i]:
                    t.append(text[i])
                i += 1
            (out / ('%04x.txt' % fid)).write_bytes(bytes(t).replace(b'\r', b'\n'))
        print('%04x  %d pages' % (fid, len(pages)))


def main():
    cmd, image, rest = sys.argv[1], sys.argv[2], sys.argv[3:]
    if cmd == 'find':
        find(image, rest[0], list(zip(rest[1::2], rest[2::2])))
    elif cmd == 'put':
        put(image, list(zip(rest[0::2], rest[1::2])))
    elif cmd == 'get':
        get(image, rest[0], rest[1])
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main()
