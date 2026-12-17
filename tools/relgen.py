#!/usr/bin/env python3
"""Write an MDS (Macintosh 68000 Development System) .Rel object file that Turbo Pascal 1.1 links with
{$L file} + `procedure X; external;`.

The format, as read from the TML Pascal 2.0 sample objects (PAS$DeskAccHeader.Rel, SCSIGlue.Rel):
  long   offset of the trailer (from the start of the file)
  records:
    $C3 len name     source file name
    $C2              start of a statement (one per instruction / dc)
    $40+n bytes      n literal code bytes (n = 1..?; the samples use $42 = 2 bytes)
    $03 id.w ...     reference to symbol id (not generated here)
    $C0              end of code
  trailer: count.w (highest symbol id), code size.l, data size.l (0),
           then per symbol: len.b name id.w value.l flags.b
           flags: $06 = XDEF entry point (local def $02 + global $04), $08 = XREF, $02 = local label

Only literal code + entry points are generated: enough for position-independent routines that
do not reference Pascal symbols (use A5-relative or PC-relative addressing with fixed offsets).

Usage:
  relgen.py out.Rel --bin code.bin --entry NAME=OFFSET [--entry ...] [--module NAME]
  relgen.py out.Rel --src file.s
     file.s: one item per line, ';' comments:
        NAME:              entry point (XDEF) at the current offset
        dc.w $4E71,$4E75   words (hex with $ or decimal)
        dc.b 1,2,3         bytes
        hex 4E714E75       raw hex bytes
"""
import struct, sys


def build(code, entries, module='RELGEN.ASM'):
    if len(code) & 1: code += b'\0'
    out = bytearray(b'\0\0\0\0')
    m = module.encode('mac_roman')
    out += bytes([0xC3, len(m)]) + m
    for i in range(0, len(code), 2):
        out += b'\xC2\x42' + code[i:i + 2]
    out.append(0xC0)
    struct.pack_into('>I', out, 0, len(out))
    syms = sorted(entries.items(), key=lambda kv: kv[1])
    out += struct.pack('>HII', len(syms), len(code), 0)
    for k, (name, off) in enumerate(syms):
        n = name.upper().encode('mac_roman')
        out += bytes([len(n)]) + n + struct.pack('>HIB', k + 1, off, 0x06)
    return bytes(out)


def num(t):
    t = t.strip()
    return int(t[1:], 16) if t.startswith('$') else int(t, 0)


def parse_src(text):
    code, entries = bytearray(), {}
    for line in text.splitlines():
        line = line.split(';')[0].strip()
        if not line: continue
        if line.endswith(':'):
            entries[line[:-1].strip()] = len(code); continue
        op, _, arg = line.partition(' ')
        op = op.lower()
        if op == 'dc.w':
            for a in arg.split(','): code += struct.pack('>H', num(a) & 0xffff)
        elif op == 'dc.b':
            for a in arg.split(','): code.append(num(a) & 0xff)
        elif op == 'hex':
            code += bytes.fromhex(arg.replace(' ', '').replace('$', ''))
        else:
            raise SystemExit('relgen: cannot parse %r' % line)
    return bytes(code), entries


def main():
    a = sys.argv[1:]
    if len(a) < 3:
        print(__doc__); sys.exit(1)
    out, code, entries, module = a[0], None, {}, None
    i = 1
    while i < len(a):
        if a[i] == '--bin': code = open(a[i + 1], 'rb').read(); i += 2
        elif a[i] == '--entry':
            n, _, o = a[i + 1].partition('='); entries[n] = num(o or '0'); i += 2
        elif a[i] == '--module': module = a[i + 1]; i += 2
        elif a[i] == '--src':
            code, e = parse_src(open(a[i + 1]).read()); entries.update(e); i += 2
        else: raise SystemExit('relgen: unknown option ' + a[i])
    import os
    open(out, 'wb').write(build(code, entries, module or os.path.basename(out).rsplit('.', 1)[0].upper() + '.ASM'))


if __name__ == '__main__':
    main()
