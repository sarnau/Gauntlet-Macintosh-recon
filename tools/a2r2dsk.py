#!/usr/bin/env python3
"""Decode an Applesauce A2R v2/v3 flux image of a Mac 400K/800K GCR disk into a raw .dsk image."""
import struct, sys

GCR = [0x96,0x97,0x9A,0x9B,0x9D,0x9E,0x9F,0xA6,0xA7,0xAB,0xAC,0xAD,0xAE,0xAF,0xB2,0xB3,
       0xB4,0xB5,0xB6,0xB7,0xB9,0xBA,0xBB,0xBC,0xBD,0xBE,0xBF,0xCB,0xCD,0xCE,0xCF,0xD3,
       0xD6,0xD7,0xD9,0xDA,0xDB,0xDC,0xDD,0xDE,0xDF,0xE5,0xE6,0xE7,0xE9,0xEA,0xEB,0xEC,
       0xED,0xEE,0xEF,0xF2,0xF3,0xF4,0xF5,0xF6,0xF7,0xF9,0xFA,0xFB,0xFC,0xFD,0xFE,0xFF]
DEC = {b: i for i, b in enumerate(GCR)}

def spt(track):
    return 12 - track // 16

def read_a2r(path):
    d = open(path, 'rb').read()
    assert d[:4] in (b'A2R2', b'A2R3'), d[:4]
    pos = 8
    caps = {}
    while pos < len(d):
        cid = d[pos:pos+4]; clen = struct.unpack('<I', d[pos+4:pos+8])[0]
        body = d[pos+8:pos+8+clen]; pos += 8 + clen
        if cid == b'STRM':
            p = 0
            while p < len(body) and body[p] != 0xFF:
                loc, ctype = body[p], body[p+1]
                dlen, loop = struct.unpack('<II', body[p+2:p+10])
                data = body[p+10:p+10+dlen]; p += 10 + dlen
                caps.setdefault(loc, []).append((ctype, data))
        elif cid == b'META':
            pass
    return caps

def flux_to_bits(data, cell=16.0, gain=0.0):
    bits = bytearray()
    acc = 0
    period = cell
    phase_err = 0.0
    for b in data:
        acc += b
        if b == 255:
            continue
        t = acc + phase_err
        n = int(t / period + 0.5)
        if n < 1: n = 1
        if n > 8: n = 8
        err = t - n * period
        if gain:
            period += gain * err / n
            period = min(max(period, cell * 0.9), cell * 1.1)
            phase_err = err * 0.5
        bits.extend(b'\x00' * (n - 1)); bits.append(1)
        acc = 0
    return bits

def bits_to_nibbles(bits):
    """Return list of (nibble, bitpos) using Disk II style shifting (wait for MSB)."""
    out = []
    cur = 0
    for i, b in enumerate(bits):
        cur = (cur << 1) | b
        if cur & 0x80:
            out.append(cur); cur = 0
    return out

def decode_data(nib6):
    b1 = [0]*175; b2 = [0]*175; b3 = [0]*175
    it = iter(nib6)
    for i in range(175):
        w4 = next(it); w1 = next(it); w2 = next(it)
        w3 = next(it) if i != 174 else 0
        b1[i] = (w1 & 0x3F) | ((w4 << 2) & 0xC0)
        b2[i] = (w2 & 0x3F) | ((w4 << 4) & 0xC0)
        b3[i] = (w3 & 0x3F) | ((w4 << 6) & 0xC0)
    c1 = c2 = c3 = 0
    out = bytearray(); count = 0
    while True:
        c1 = (c1 & 0xFF) << 1
        if c1 & 0x100: c1 += 1
        val = (b1[count] ^ c1) & 0xFF; c3 += val
        if c1 & 0x100: c3 += 1; c1 &= 0xFF
        out.append(val & 0xFF)
        val = (b2[count] ^ c3) & 0xFF; c2 += val
        if c3 > 0xFF: c2 += 1; c3 &= 0xFF
        out.append(val & 0xFF)
        if len(out) == 524: break
        val = (b3[count] ^ c2) & 0xFF; c1 += val
        if c2 > 0xFF: c1 += 1; c2 &= 0xFF
        out.append(val & 0xFF)
        count += 1
    c4 = ((c1 & 0xC0) >> 6) | ((c2 & 0xC0) >> 4) | ((c3 & 0xC0) >> 2)
    g4, g3, g2, g1 = [next(it) for _ in range(4)]
    ok = (g4 == c4 & 0x3F and g3 == c3 & 0x3F and g2 == c2 & 0x3F and g1 == c1 & 0x3F)
    return bytes(out), ok

def decode_track(nibs, want_track, want_side):
    secs = {}
    n = len(nibs); i = 0
    while i < n - 720:
        if nibs[i] == 0xD5 and nibs[i+1] == 0xAA and nibs[i+2] == 0x96:
            try:
                f = [DEC[x] for x in nibs[i+3:i+8]]
            except KeyError:
                i += 1; continue
            trk, sec, side, fmt, ck = f
            if (trk ^ sec ^ side ^ fmt) != ck:
                i += 1; continue
            track = trk | ((side & 0x1F) << 6); hside = (side >> 5) & 1
            # find data mark
            j = i + 8
            while j < i + 60 and not (nibs[j] == 0xD5 and nibs[j+1] == 0xAA and nibs[j+2] == 0xAD):
                j += 1
            if j >= i + 60:
                i += 1; continue
            try:
                dsec = DEC[nibs[j+3]]
                six = [DEC[x] for x in nibs[j+4:j+4+703]]
                if len(six) < 703: raise KeyError
            except KeyError:
                i += 1; continue
            data, ok = decode_data(six)
            if ok and dsec == sec and track == want_track and hside == want_side:
                secs.setdefault(sec, (data, fmt))
            i = j + 700
        else:
            i += 1
    return secs

def main(src, dst, tagdst=None):
    caps = read_a2r(src)
    sides = 2
    img = bytearray(); tags = bytearray(); bad = []
    fmt_seen = set()
    for track in range(80):
        for side in range(sides):
            loc = track * 2 + side
            secs = {}
            for ctype, data in caps.get(loc, []):
                if ctype not in (1, 3):
                    continue
                for cell, gain in ((16.0, 0), (16.0, 0.02), (16.0, 0.05), (15.5, 0), (16.5, 0), (15.0, 0.02), (17.0, 0.02), (16.0, 0.1)):
                    got = decode_track(bits_to_nibbles(flux_to_bits(data, cell, gain)), track, side)
                    for k, v in got.items():
                        secs.setdefault(k, v)
                    if len(secs) == spt(track):
                        break
            for s in range(spt(track)):
                if s in secs:
                    data, fmt = secs[s]; fmt_seen.add(fmt)
                    tags += data[:12]; img += data[12:]
                else:
                    bad.append((track, side, s)); tags += bytes(12); img += bytes(512)
    open(dst, 'wb').write(img)
    if tagdst: open(tagdst, 'wb').write(tags)
    print(f'{src}: {len(img)} bytes, formats {sorted(hex(f) for f in fmt_seen)}, bad sectors {len(bad)}: {bad[:20]}')

if __name__ == '__main__':
    main(*sys.argv[1:])
