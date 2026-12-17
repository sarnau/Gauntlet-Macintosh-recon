#!/usr/bin/env python3
"""Assemble the 68000 sources in src/asm/ and src_color/asm/ with vasm and write the machine code
into the marked regions of the Pascal .inc files.

Turbo Pascal 1.1 for the Mac has no assembler: machine code goes into the program either as an
INLINE word list (`procedure X(...); inline $48E7, ...;`, expanded at every call) or as a hex
string that StuffHex writes into memory at run time.  The .s files are the source of all of it;
the .inc files only carry the assembled words.

A region in an .inc file is two marker comments, each on a line of its own:

    procedure CopyTile3x24(dst, src: longint);
      { asm: tilecopy.s CopyTile3x24 begin }
      inline
        ...
      { asm: tilecopy.s CopyTile3x24 end }

or, for code that StuffHex builds at run time,

      { asm: soundtask.s BuildSoundTask stuffhex(code) begin }
      StuffHex(code, ...);
      StuffHex(Ptr(ord(code) + 62), ...);
      { asm: soundtask.s BuildSoundTask stuffhex(code) end }

Everything between the markers is generated; everything else is hand-written Pascal.  The .s file
is looked up in asm/ next to the .inc file.  A routine runs from its label to the next global
label that is not one of its own (<Routine>_xxx; local .labels do not reach across those).  A
label <Routine>_partN starts a new StuffHex call at that offset, so the split into calls stays
what the compiled bytes need.  Each StuffHex
piece is one word ('207C' + '0000' + ...), as before.

vasm runs as `vasmm68k_mot -Fbin -m68000 -no-opt` (no optimisation may change an encoding); a .s
file can add options in a comment line `; vasm-options: ...` (sprblit.s of the Color version
needs -no-typechk for its cmp.b #$7777,d0).  The listing (-L) gives each instruction's address
and source text; the words come from the binary, and each line of words gets the source
instructions as a comment (repeats shown as `Nx`).

  tools/asm2inc.py            regenerate all regions in src/ and src_color/
  tools/asm2inc.py --check    exit 1 if any region differs from what its .s gives (changes nothing)
  tools/asm2inc.py --opt-report   list the instructions that vasm would encode differently
                              without -no-opt (for information)
"""
import os, re, subprocess, sys, tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
VASM = os.environ.get('VASM', os.path.expanduser('~/.local/bin/vasmm68k_mot'))
BASE_OPTS = ['-Fbin', '-m68000', '-no-opt', '-quiet']
SRCDIRS = ['src', 'src_color']
MAXLINE = 110           # Turbo stops at about 130 characters ("Line too long")
MAXWORDS = 10           # words per INLINE line
COMMENT_COL = 36        # comments start here when the words are shorter

MARK = re.compile(r'^(?P<ind>[ \t]*)\{ asm: (?P<file>\S+) (?P<label>\w+)'
                  r'(?: stuffhex\((?P<dest>[^)]*)\))? (?P<end>begin|end) \}[ \t]*$')


class Asm:
    """One assembled .s file: binary, instructions (addr, size, text, break-before) and labels."""

    def __init__(self, path, opt=False):
        self.path = path
        src = open(path, encoding='latin-1').read()
        extra = []
        for m in re.finditer(r'^;\s*vasm-options:(.*)$', src, re.M):
            extra += m.group(1).split()
        self.macros = {m.group(1).lower() for m in re.finditer(r'^(\w+)\s+macro\b', src, re.M | re.I)}
        with tempfile.TemporaryDirectory() as tmp:
            lst, out = os.path.join(tmp, 'a.lst'), os.path.join(tmp, 'a.bin')
            opts = [o for o in BASE_OPTS if not (opt and o == '-no-opt')]
            r = subprocess.run([VASM] + opts + extra + ['-L', lst, '-o', out, path],
                               capture_output=True, text=True)
            if r.returncode != 0 or r.stderr.strip():
                sys.exit('vasm failed on %s:\n%s%s' % (path, r.stdout, r.stderr))
            self.bin = open(out, 'rb').read()
            listing = open(lst, encoding='latin-1').read().splitlines()
        self.parse(listing)

    def parse(self, listing):
        """Instructions from the listing: [addr, size, text, brk] where brk is 2 after a label or a
        macro call, 1 after any other line without code (rept/endr/if, the end of a rept
        iteration, a comment), else 0.  Lines of words are cut only at such breaks if possible."""
        self.labels = {}        # global label -> address
        pend_labels, brk, code = [], 2, []
        for line in listing:
            if '\t' not in line:
                continue
            head, rest = line.split('\t', 1)
            text = rest[8:]
            m = re.match(r'^\s*(?:00:([0-9A-F]{8}) )?', head)
            addr = int(m.group(1), 16) if m.group(1) else None
            stripped = text.split(';', 1)[0].rstrip()
            label = None
            lm = re.match(r'^([A-Za-z_.][\w.]*):?(?=\s|$)', stripped)
            if lm and not stripped[:1].isspace():
                label = lm.group(1)
                stripped = stripped[lm.end():]
            body = ' '.join(stripped.split())
            if addr is None:
                brk = max(brk, 1)
                if label:
                    pend_labels.append(label)
                    brk = 2
                if body and body.split()[0].lower() in self.macros:
                    brk = 2
                continue
            if not body:            # continuation line of a long instruction
                continue
            if label:
                pend_labels.append(label)
                brk = 2
            for lb in pend_labels:
                if not lb.startswith('.'):
                    self.labels[lb] = addr
            shown = body
            if label and label.startswith('.'):
                shown = label + ': ' + body
            pend_labels = []
            code.append([addr, shown, brk])
            brk = 0
        for lb in pend_labels:
            if not lb.startswith('.'):
                self.labels[lb] = len(self.bin)
        for i, c in enumerate(code):
            end = code[i + 1][0] if i + 1 < len(code) else len(self.bin)
            c.insert(1, end - c[0])
        self.code = code        # [addr, size, text, brk]

    def routine(self, name):
        """The instructions of a routine and the offsets of its parts (part label -> offset)."""
        if name not in self.labels:
            sys.exit('%s: no label %s' % (self.path, name))
        start = self.labels[name]
        later = sorted(a for lb, a in self.labels.items()
                       if a > start and not lb.startswith(name + '_'))
        end = later[0] if later else len(self.bin)
        parts = sorted(a - start for lb, a in self.labels.items()
                       if lb.startswith(name + '_part') and start < a < end)
        ins = [(a - start, s, t, b) for a, s, t, b in self.code if start <= a < end]
        return ins, parts, self.bin[start:end]


def words_of(b):
    assert len(b) % 2 == 0
    return ['%02X%02X' % (b[i], b[i + 1]) for i in range(0, len(b), 2)]


def comment(texts):
    out, i = [], 0
    while i < len(texts):
        j = i
        while j < len(texts) and texts[j] == texts[i]:
            j += 1
        out.append(texts[i] if j - i == 1 else '%dx %s' % (j - i, texts[i]))
        i = j
    return '; '.join(out)


def group(ins, code, render, maxwords):
    """Split the instructions into lines [(words, comment)]: whole units (the instructions
    between two breaks of the listing, e.g. one rept iteration) where they fit, a new line at
    each label or macro call and where the pattern of the current line begins again."""
    def fits(xs):
        ws = [w for y in xs for w in words_of(code[y[0]:y[0] + y[1]])]
        return len(ws) <= maxwords and len(render(ws, comment([y[2] for y in xs]), ',')) <= MAXLINE
    units = []
    for x in ins:
        if not units or x[3]:
            units.append([])
        units[-1].append(x)
    lines, cur = [], []
    def flush():
        if cur:
            ws = [w for x in cur for w in words_of(code[x[0]:x[0] + x[1]])]
            lines.append((ws, comment([x[2] for x in cur])))
    for u in units:
        again = cur and u[0][2] == cur[0][2] and any(y[2] != cur[0][2] for y in cur)
        if cur and u[0][3] < 2 and not again and fits(cur + u):
            cur += u
            continue
        flush()
        cur = []
        split = False
        for x in u:                 # a unit too long for one line is cut where it must be
            if cur and not fits(cur + [x]):
                flush()
                cur, split = [], True
            cur.append(x)
        if split:                   # and its tail gets a line of its own
            flush()
            cur = []
    flush()
    return lines


def gen_inline(ind, ins, code):
    def render(ws, cm, sep):
        w = ind + '  ' + ', '.join('$' + x for x in ws) + sep
        return w.ljust(len(ind) + COMMENT_COL) + ' { ' + cm + ' }'
    lines = group(ins, code, render, MAXWORDS)
    out = [ind + 'inline']
    for i, (ws, cm) in enumerate(lines):
        out.append(render(ws, cm, ';' if i == len(lines) - 1 else ','))
    return out


def gen_stuffhex(ind, dest, ins, parts, code):
    def render(ws, cm, sep):
        w = ind + '  ' + ' + '.join("'%s'" % x for x in ws) + sep
        return w.ljust(len(ind) + COMMENT_COL) + ' { ' + cm + ' }'
    bounds = [0] + parts + [len(code)]
    out = []
    for k in range(len(bounds) - 1):
        lo, hi = bounds[k], bounds[k + 1]
        part = [x for x in ins if lo <= x[0] < hi]
        if not part or part[0][0] != lo:
            sys.exit('stuffhex part at %d does not start at an instruction' % lo)
        where = dest if lo == 0 else 'Ptr(ord(%s) + %d)' % (dest, lo)
        out.append(ind + 'StuffHex(%s,' % where)
        lines = group(part, code, render, 3)
        for i, (ws, cm) in enumerate(lines):
            out.append(render(ws, cm, ');' if i == len(lines) - 1 else ' +'))
    return out


def process(inc, cache, opt_report=None):
    text = open(inc, encoding='latin-1').read()
    src = text.split('\n')
    out, i, n = [], 0, 0
    asmdir = os.path.join(os.path.dirname(inc), 'asm')
    while i < len(src):
        m = MARK.match(src[i])
        if not m:
            out.append(src[i]); i += 1
            continue
        if m.group('end') != 'begin':
            sys.exit('%s:%d: end marker without begin' % (inc, i + 1))
        j = i + 1
        while j < len(src):
            e = MARK.match(src[j])
            if e:
                if (e.group('end') != 'end' or e.group('file') != m.group('file')
                        or e.group('label') != m.group('label')):
                    sys.exit('%s:%d: marker does not close the region of line %d' % (inc, j + 1, i + 1))
                break
            j += 1
        else:
            sys.exit('%s:%d: region not closed' % (inc, i + 1))
        path = os.path.join(asmdir, m.group('file'))
        if path not in cache:
            cache[path] = Asm(path)
        ins, parts, code = cache[path].routine(m.group('label'))
        if m.group('dest') is not None:
            body = gen_stuffhex(m.group('ind'), m.group('dest'), ins, parts, code)
        else:
            if parts:
                sys.exit('%s: %s has part labels but is not a stuffhex region' % (inc, m.group('label')))
            body = gen_inline(m.group('ind'), ins, code)
        out += [src[i]] + body + [src[j]]
        n += 1
        if opt_report is not None:
            opt_report.append((path, m.group('label')))
        i = j + 1
    return text, '\n'.join(out), n


def report_opt(items):
    """Instructions that vasm encodes differently when it may optimise (each once per file)."""
    seen, shown = {}, set()
    for path, label in items:
        if path not in seen:
            seen[path] = (Asm(path), Asm(path, opt=True))
        a, b = seen[path]
        ia, _, ca = a.routine(label)
        ib, _, cb = b.routine(label)
        for x, y in zip(ia, ib):
            wa, wb = words_of(ca[x[0]:x[0] + x[1]]), words_of(cb[y[0]:y[0] + y[1]])
            key = (path, x[2], ' '.join(wa))
            if wa != wb and key not in shown:
                shown.add(key)
                print('%-26s %-28s %-15s -> %s' % (os.path.relpath(path, ROOT) + ':', x[2],
                                                   ' '.join(wa), ' '.join(wb)))
            if wa != wb and len(wa) != len(wb):
                break           # later branch offsets shift; the first change is enough


def main():
    check = '--check' in sys.argv
    opt = '--opt-report' in sys.argv
    cache, bad, total, items = {}, [], 0, []
    for d in SRCDIRS:
        full = os.path.join(ROOT, d)
        for f in sorted(os.listdir(full)):
            if not f.endswith('.inc'):
                continue
            inc = os.path.join(full, f)
            old, new, n = process(inc, cache, items)
            total += n
            if old != new:
                bad.append(os.path.relpath(inc, ROOT))
                if not check:
                    with open(inc, 'w', encoding='latin-1', newline='') as fh:
                        fh.write(new)
    if opt:
        report_opt(items)
        return
    if check:
        if bad:
            print('asm2inc: out of date with their .s files: %s (run tools/asm2inc.py)' % ', '.join(bad))
            sys.exit(1)
        print('asm2inc: %d regions up to date' % total)
    else:
        print('asm2inc: %d regions, rewrote %s' % (total, ', '.join(bad) if bad else 'nothing'))


if __name__ == '__main__':
    main()
