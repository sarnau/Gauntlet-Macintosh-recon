#!/usr/bin/env python3
"""Minimal reader for MPW 2.x object files (.o): returns each module's name and code bytes.
Record types (MPW Object File Format): 0 pad, 1 first, 2 last, 3 comment, 4 dictionary,
5 module, 6 entry point, 7 size, 8 contents, 9 reference, 10 computed reference.
Usage: mpwobj.py file.o   lists modules with their sizes."""
import struct, sys

def modules(data):
    names, mods, cur, p = {}, [], None, 0
    while p < len(data):
        t = data[p]
        if t == 0: p += 2; continue
        if t == 1: p += 4; continue                       # first: type, flags, version(2)
        if t == 2: p += 2; break                          # last
        if t in (3, 4, 9, 10):                            # variable length: type, flags, size(2)
            size = struct.unpack('>H', data[p + 2:p + 4])[0]
            if t == 4:                                    # dictionary: first id(2) then pascal strings
                q, i = p + 6, struct.unpack('>H', data[p + 4:p + 6])[0]
                while q < p + size:
                    n = data[q]; names[i] = data[q + 1:q + 1 + n].decode('mac_roman', 'replace'); q += 1 + n; i += 1
            p += size + (size & 1); continue
        if t == 5:                                        # module: type, flags, id(2), segment id(2)
            flags, mid = data[p + 1], struct.unpack('>H', data[p + 2:p + 4])[0]
            cur = {'id': mid, 'code': not (flags & 1), 'bytes': bytearray(), 'entries': []}
            mods.append(cur); p += 6; continue
        if t == 6:                                        # entry: type, flags, id(2), offset(4)
            eid, off = struct.unpack('>HI', data[p + 2:p + 8]); cur['entries'].append((eid, off)); p += 8; continue
        if t == 7: p += 6; continue                       # size
        if t == 8:                                        # contents: type, flags, size(2), [offset(4)], bytes
            flags, size = data[p + 1], struct.unpack('>H', data[p + 2:p + 4])[0]
            body = data[p + 4:p + size]
            off = 0
            if flags & 0x08: off = struct.unpack('>I', body[:4])[0]; body = body[4:]
            b = cur['bytes']
            if len(b) < off + len(body): b.extend(b'\0' * (off + len(body) - len(b)))
            b[off:off + len(body)] = body
            p += size + (size & 1); continue
        raise ValueError(f'unknown record {t} at {p:#x}')
    for m in mods:
        m['name'] = names.get(m['id'], f'#{m["id"]}')
        m['entries'] = [(names.get(e, f'#{e}'), o) for e, o in m['entries']]
    return mods

if __name__ == '__main__':
    for m in modules(open(sys.argv[1], 'rb').read()):
        if m['code']: print(f'{len(m["bytes"]):6d}  {m["name"]}  {", ".join(n for n, _ in m["entries"])}')
