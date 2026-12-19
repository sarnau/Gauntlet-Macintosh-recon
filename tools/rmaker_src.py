#!/usr/bin/env python3
r"""The resource files as sources for RMaker, the resource compiler that came with Turbo Pascal 1.1.

  rmaker_src.py write            write rmaker/ from src/Gauntlet.r, src_color/Gauntlet.r and data/Gauntlet.snds.r
  rmaker_src.py check            compile rmaker/ with RMaker 2.0 itself, run in a CPU emulator, and compare every
                                 resource (type, ID, name, attributes, data) with what tools/rez.py makes
  rmaker_src.py compare a b      compare the resources of two resource forks

  rmaker/<build>/Gauntlet.R      dialogs, menus, icons and the like -> Gauntlet.Rsrc; includes GauntArt.Rsrc
  rmaker/<build>/GauntArt.R      pictures, fonts, tiles and sprites as hex -> GauntArt.Rsrc: compile it first
  rmaker/SndParts.R              the longest sound in two parts -> SndParts.Rsrc: compile it before the next one
  rmaker/Gauntlet.snds.R         the sounds as hex -> Gauntlet.snds

The .r files stay the sources to edit: RMaker cannot read the PNG and WAV files they use. The files are plain ASCII
(other characters as \hh) with LF line ends; on the Mac the line ends must be CR.

DITL, DLOG, BNDL and FREF use RMaker's own formats, everything else the free format GNRL; also MENU, because RMaker's
own format takes the resource ID as the menu ID, and the game's menus have the IDs 1 to 3. "TYPE DITL = GNRL" and
"TYPE DLOG = GNRL" do not work: RMaker looks for the type itself first, and these two stand before GNRL in its table.
Data of 64K and more (the sound Music) cannot be written as hex: RMaker adds each byte with a 16-bit addition, and at
65536 bytes the length starts again at 0. Copying with .R adds 32-bit lengths, so the data is joined from two parts.
Two things cannot be the same as in the original, which was made with ResEdit; compare() allows only these:
  DLOG  the flags visible and goAway are $FFFF instead of $0100 (both are true)
  DITL  the filler byte behind a text of odd length is whatever was in memory

check needs the Python module unicorn and the analysis of RMaker in TP_DIR (default ~/Downloads/Think Pascal).
"""
import os, struct, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import rez, rsrcfile

ROOT = os.path.join(HERE, '..')
TP = os.environ.get('TP_DIR', os.path.expanduser('~/Downloads/Think Pascal'))
BUILDS = [('bw', 'src', 'B&W, disk 1'), ('color', 'src_color', 'Color, disk 2')]
ART = ('FONT', 'PICT', 'maps')
DLOGPROC = {0: 'documentProc', 1: 'dBoxProc', 2: 'plainDBox'}


# ---------------------------------------------------------------- resources -> text
def esc(b):
    r"""Text for RMaker: ASCII, everything else as \hh. A blank at the end is written so that it can be seen."""
    s = ''.join(chr(c) if 0x20 <= c < 0x7f and c != 0x5c else '\\%02X' % c for c in b)
    return s[:-1] + '\\20' if s.endswith(' ') else s


def note(line, text, col=34):
    return line.ljust(col) + ' ;; ' + text


def ints(b):
    return ' '.join(str(x) for x in struct.unpack('>%dh' % (len(b) // 2), b))


def hexdata(d, per):
    return ['.H'] + [d[i:i + per].hex().upper() for i in range(0, len(d), per)]


def dlog(d):
    proc, vis, go, ref, ditl = struct.unpack('>hhhih', d[8:20])
    return [esc(d[21:]), ints(d[:8]), ('Visible' if vis else 'Invisible') + ' ' + ('GoAway' if go else 'NoGoAway'),
            note(str(proc), DLOGPROC.get(proc, 'window procedure'), 4), str(ref), note(str(ditl), 'item list', 4)]


ITEMS = {4: 'Button', 5: 'CheckBox', 6: 'RadioButton', 8: 'StaticText', 16: 'EditText', 32: 'IconItem', 64: 'PicItem',
         0: 'UserItem', 7: 'ResCItem'}


def ditl_items(d):
    """Position of each item: start, kind, text or ID, position of the filler byte or None."""
    p = 2
    while p < len(d):
        n = d[p + 13]; yield p, d[p + 12], d[p + 14:p + 14 + n], p + 14 + n if n & 1 else None
        p += 14 + n + (n & 1)


def ditl(d):
    items = list(ditl_items(d)); out = [str(len(items))]
    for p, kind, body, _ in items:
        out += [ITEMS[kind & 0x7f] + (' Disabled' if kind & 0x80 else ''), ints(d[p + 4:p + 12]),
                esc(body) if kind & 0x7f in rez.TEXTKINDS else ints(body)]
    return out


def menu(d):
    out = ['.I', note(ints(d[:10]), 'menu ID, width, height, procedure, filler'), '.H', note(d[10:14].hex().upper(), 'enabled items')]
    p = 14; n = 1 + d[p]; out += ['.P', esc(d[p + 1:p + n])]; p += n
    while d[p]:
        n = 1 + d[p]; tail = d[p + n:p + n + 4]
        row = ' '.join('%02X' % c for c in tail)
        out += ['.P', esc(d[p + 1:p + n]), '.H', note(row, 'Command-' + chr(tail[1]), 11) if tail[1] else row]
        p += n + 4
    return out + [note('00', 'end', 11)]


def bndl(d):
    out = ['%s %d' % (d[:4].decode(), struct.unpack('>h', d[4:6])[0])]; p = 8
    while p < len(d):
        n = struct.unpack('>h', d[p + 4:p + 6])[0] + 1
        out += [d[p:p + 4].decode(), ints(d[p + 6:p + 6 + 4 * n])]; p += 6 + 4 * n
    return out


def fref(d):
    return [('%s %d %s' % (d[:4].decode(), struct.unpack('>h', d[4:6])[0], esc(d[7:]))).strip()]


def clut(d):
    out = ['* number, red, green, blue', '.H']
    return out + [' '.join(d[i + j:i + j + 2].hex().upper() for j in (0, 2, 4, 6)) for i in range(0, len(d), 8)]


def size(d):
    return ['.H', note(d[:2].hex().upper(), 'flags', 11), '.L', note(str(struct.unpack('>I', d[2:6])[0]), 'preferred size', 11),
            note(str(struct.unpack('>I', d[6:10])[0]), 'minimum size', 11)]


def iron(d):
    n = 1 + d[0]
    return ['.P', esc(d[1:n])] + (hexdata(d[n:], 32) if d[n:] else [])


def mbar(d):
    return ['.I', note(ints(d[:2]), 'number of menus'), ints(d[2:])]


FORMATS = {'DLOG': dlog, 'DITL': ditl, 'MENU': menu, 'BNDL': bndl, 'FREF': fref, 'CLUT': clut, 'SIZE': size,
           'IRON': iron, 'MBAR': mbar, 'ICN#': lambda d: hexdata(d, 4), 'ICON': lambda d: hexdata(d, 4)}
NATIVE = ('DITL', 'DLOG', 'BNDL', 'FREF')


def parts(r):
    """The data of a long resource in parts that RMaker can make from hex."""
    n = -(-len(r['data']) // 65535); k = -(-len(r['data']) // n)
    return [dict(r, type='part', id=i + 1, name=None, attrs=0, data=r['data'][i * k:(i + 1) * k]) for i in range(n)]


def source(head, refs):
    """RMaker source; head = the lines before the first resource."""
    out = list(head); typ = None
    for r in refs:
        t = r['type']
        if t != typ:
            out += ['', 'TYPE ' + (t if t in NATIVE else t + ' = GNRL')]; typ = t
        out.append('%s,%d%s' % (r['name'] or '', r['id'], ' (%d)' % r['attrs'] if r['attrs'] else ''))
        if len(r['data']) > 65535:           # a line with a period in the name needs its own .R
            for q in parts(r): out += ['.R', 'SndParts.Rsrc part %d' % q['id']]
        else: out += FORMATS.get(t, lambda d: hexdata(d, 32))(r['data'])
        out.append('')                       # an empty line ends GNRL and BNDL
    text = '\n'.join(out) + '\n'
    if len(text) % 8192 == 0: text += '\n'   # RMaker reads past the end of a file of n * 8192 characters
    return text.encode('ascii')


def forks():
    """{name: resources} of the three resource files, compiled by tools/rez.py."""
    r = {b: resources(rez.compile_r(os.path.join(ROOT, d, 'Gauntlet.r'))) for b, d, _ in BUILDS}
    r['snds'] = resources(rez.compile_r(os.path.join(ROOT, 'data', 'Gauntlet.snds.r')))
    return r


def resources(fork):
    if isinstance(fork, dict): fork = rsrcfile.build(fork)
    return rsrcfile.parse(fork)['refs']


def sources():
    """{path below rmaker/: text}"""
    f = forks(); out = {}
    made = '* Written by tools/rmaker_src.py from %s: edit that file, not this one.'
    for b, d, what in BUILDS:
        out[b + '/GauntArt.R'] = source(
            ['* Gauntlet (%s): pictures, fonts, tiles and sprites.' % what, '* Compile this file before Gauntlet.R, which includes the result.',
             made % (d + '/Gauntlet.r'), '/NoScroll', 'GauntArt.Rsrc', 'RSRCRSED'], [r for r in f[b] if r['type'] in ART])
        out[b + '/Gauntlet.R'] = source(
            ['* Gauntlet (%s): the resource file that Gauntlet.pas copies with {$R Gauntlet.Rsrc}.' % what,
             made % (d + '/Gauntlet.r'), 'Gauntlet.Rsrc', 'RSRCRSED', '', '* the output of GauntArt.R', 'INCLUDE GauntArt.Rsrc'],
            [r for r in f[b] if r['type'] not in ART])
    long = [r for r in f['snds'] if len(r['data']) > 65535]
    assert len(long) == 1 and not any(len(r['data']) > 65535 for b, _, _ in BUILDS for r in f[b])
    out['SndParts.R'] = source(
        ['* Gauntlet: the sound %s in two parts: RMaker cannot make 64K and more from hex.' % long[0]['name'],
         '* Compile this file before Gauntlet.snds.R, which joins the parts.',
         made % 'data/Gauntlet.snds.r', '/NoScroll', 'SndParts.Rsrc', 'RSRCRSED'], parts(long[0]))
    out['Gauntlet.snds.R'] = source(
        ['* Gauntlet: the sound file, the same on both disks.', '* GSND: mode (0), rate (Fixed), 8-bit samples.',
         made % 'data/Gauntlet.snds.r', '/NoScroll', 'Gauntlet.snds', 'TEXT????'], f['snds'])
    return out


# ---------------------------------------------------------------- comparison
def rmaker_form(r):
    """The data of an original resource as RMaker writes it, and the positions of its filler bytes."""
    d = bytearray(r['data']); filler = []
    if r['type'] == 'DLOG':
        for i in (10, 12):
            if d[i:i + 2] == b'\1\0': d[i:i + 2] = b'\xff\xff'
    if r['type'] == 'DITL': filler = [f for _, _, _, f in ditl_items(d) if f is not None]
    return bytes(d), filler


def compare(a, b, what):
    """a: the original resources, b: those from RMaker. Prints the differences, returns the number of unexpected ones."""
    x, y = ({(r['type'], r['id']): r for r in l} for l in (a, b)); bad = []; flags = fillers = same = 0
    if len(x) != len(a) or len(y) != len(b): bad.append('a resource is there twice')
    for k in sorted(set(x) | set(y)):
        if k not in x or k not in y: bad.append('%s %d: only in the %s file' % (*k, 'first' if k in x else 'second')); continue
        p, q = x[k], y[k]
        if (p['name'] or '') != (q['name'] or ''): bad.append('%s %d: name %r, %r' % (*k, p['name'], q['name']))
        if p['attrs'] != q['attrs']: bad.append('%s %d: attributes %d, %d' % (*k, p['attrs'], q['attrs']))
        if p['data'] == q['data']: same += 1; continue
        d, filler = rmaker_form(p); e = bytearray(q['data'])
        if d != p['data']: flags += 1
        if len(d) == len(e):
            for i in filler: fillers += d[i] != e[i]; e[i] = d[i]
        if d != e:
            n = next((i for i, (c, f) in enumerate(zip(d, e)) if c != f), min(len(d), len(e)))
            bad.append('%s %d: data differs at %d (%d and %d bytes)' % (*k, n, len(d), len(e)))
    print('%s: %d resources, %d bytes; %d identical, %d DLOG with other flag bytes, %d filler bytes in DITL; %s' % (
        what, len(b), sum(len(r['data']) for r in b), same, flags, fillers, '%d OTHER DIFFERENCES' % len(bad) if bad else 'nothing else differs'))
    for l in bad[:20]: print('   ' + l)
    return len(bad)


def emulator():
    tools = os.path.join(TP, 'Turbo Pascal Mac 1.1/analysis/tools')
    sys.path.insert(1, tools)
    import importlib.util
    spec = importlib.util.spec_from_file_location('rsrc', os.path.join(tools, 'rsrc.py'))    # not our tools/rsrc.py
    sys.modules['rsrc'] = m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
    import rmaker_emulate as em

    class Emulator(em.Emulator):
        """Its memory is never reused, too small for the sounds: blocks that grow get room to grow."""
        def os_SetHandleSize(s, a0, a1, d0):
            room = s.__dict__.setdefault('room', {}); p = s.l(a0)
            if d0 > max(s.hsize[a0], room.get(p, 0)):
                new = s.block(d0 * 2); s.wr(new, s.rd(p, s.hsize[a0])); s.pl(a0, new); room[new] = d0 * 2
            s.hsize[a0] = d0
    return Emulator()


def run_rmaker(jobs):
    """jobs: [(text, output name), ...], compiled one after the other; a later one can INCLUDE an earlier output.
    Returns the resources of the last."""
    done = []
    for text, output in jobs:
        e = emulator()
        e.file('Source', b'In.R', data=text.replace(b'\n', b'\r'))
        for name, res in done: e.file('Source', name, res=res)
        e.run(b'In.R', limit=2_000_000_000)
        if e.error: raise RuntimeError('%s: RMaker stops with error %d' % (output.decode(), e.error))
        done.append((output, [r.tuple() for r in e.find(output)[0].res]))
    return [dict(type=t.decode('mac_roman'), id=struct.unpack('>h', struct.pack('>H', i & 0xffff))[0],
                 name=n.decode('mac_roman'), attrs=a, data=d) for t, i, n, a, d in done[-1][1]]


def check():
    from concurrent.futures import ProcessPoolExecutor
    f = forks(); src = sources(); bad = 0
    for p, text in src.items():
        try: same = open(os.path.join(ROOT, 'rmaker', p), 'rb').read() == text
        except FileNotFoundError: same = False
        if not same: print('rmaker/%s is not up to date: run tools/rmaker_src.py write' % p); bad += 1
    jobs = {b: [(src[b + '/GauntArt.R'], b'GauntArt.Rsrc'), (src[b + '/Gauntlet.R'], b'Gauntlet.Rsrc')] for b, _, _ in BUILDS}
    jobs['snds'] = [(src['SndParts.R'], b'SndParts.Rsrc'), (src['Gauntlet.snds.R'], b'Gauntlet.snds')]
    names = {b: 'Gauntlet.Rsrc (%s)' % what for b, _, what in BUILDS}; names['snds'] = 'Gauntlet.snds'
    with ProcessPoolExecutor(3) as pool:
        for k, res in zip(jobs, pool.map(run_rmaker, jobs.values())): bad += compare(f[k], res, names[k])
    return bad


if __name__ == '__main__':
    a = sys.argv[1:]
    if a == ['write']:
        for p, text in sources().items():
            fn = os.path.join(ROOT, 'rmaker', p); os.makedirs(os.path.dirname(fn), exist_ok=True)
            open(fn, 'wb').write(text); print('rmaker/%s: %d characters' % (p, len(text)))
    elif a == ['check']: sys.exit(1 if check() else 0)
    elif a[:1] == ['compare'] and len(a) == 3:
        sys.exit(1 if compare(*(resources(open(p, 'rb').read()) for p in a[1:]), a[2]) else 0)
    else: sys.exit(__doc__)
