#!/usr/bin/env python3
"""Extract procedure names/comments and global names from a recreated source tree for Ghidra.

  ghidra_names.py <srcdir> <out.json>

Procedures: every body in <srcdir>/segNN.inc is preceded by an offset line `{ $XXXX JT[n] ... }`
(offset after the 4-byte CODE header). In the Ghidra programs CODE n is loaded at n*$10000, so
the entry point is n*$10000 + 4 + offset. The description is the comment block between the
offset line and the header (MATCHED/REUSED/offset notes dropped); the Pascal header is kept too.
Globals: `name: type;  { A5-NNNN ... }` in Gauntlet.pas (the first A5 offset on the line).
Constants: `name = value;` in the const section; the sync turns them into enums by prefix.
Used by the Ghidra sync script (docs: ANALYSIS.md, "Ghidra").
"""
import glob, json, os, re, sys

OFFSET = re.compile(r'^\s*\{ \$([0-9A-Fa-f]{4}) JT\[')
HEADER = re.compile(r'^\s*(procedure|function)\s+([A-Za-z_][A-Za-z0-9_]*)', re.I)
SKIP = re.compile(r'^\s*(MATCHED|REUSED|NOTE: frame|sic\b)', re.I)


def comments(lines):
    """Text of the {...} comments in lines, joined; notes about matching dropped."""
    text = ' '.join(l.strip() for l in lines)
    out = []
    for c in re.findall(r'\{([^}]*)\}', text):
        c = ' '.join(c.split())
        if c and not SKIP.match(c) and not c.startswith('$'):
            out.append(c)
    return ' '.join(out)


def procs(srcdir):
    res = []
    for fn in sorted(glob.glob(os.path.join(srcdir, 'seg*.inc'))):
        seg = int(re.search(r'seg(\d+)', fn).group(1))
        text = open(fn, encoding='mac_roman').read()
        L = text.split('\n')
        # forward declarations carry the parameter lists the bodies leave out
        fwd = {}
        for m in re.finditer(r'(?im)^\s*((procedure|function)\s+([A-Za-z_]\w*)[^;]*(\([^)]*\))?[^;]*;)\s*forward;', text):
            fwd[m.group(3).lower()] = ' '.join(m.group(1).split())
        i = 0
        while i < len(L):
            m = OFFSET.match(L[i])
            if not m:
                i += 1; continue
            off = int(m.group(1), 16)
            first = L[i]
            j = i
            while not first.rstrip().endswith('}'):   # multi-line offset comment
                j += 1; first += ' ' + L[j].strip()
            k = j + 1
            while k < len(L) and not HEADER.match(L[k]) and k < j + 12:
                k += 1
            h = HEADER.match(L[k]) if k < len(L) else None
            if not h:
                i = j + 1; continue
            head = L[k].strip()
            e = k
            while not re.search(r';\s*(\{.*\})?\s*$', head) and e < k + 4:
                e += 1; head += ' ' + L[e].strip()
            head = re.sub(r'\s*\{.*$', '', head)
            if '(' not in head and h.group(2).lower() in fwd:
                head = fwd[h.group(2).lower()]
            desc = comments(L[j + 1:k])
            # a one-line comment right after the header (old style) also counts
            if not desc and e + 1 < len(L) and L[e + 1].strip().startswith('{'):
                desc = comments([L[e + 1]])
            extra = re.sub(r'^\{ \$[0-9A-Fa-f]{4} ', '', ' '.join(first.split())).rstrip('} ').strip()
            res.append(dict(seg=seg, off=off, addr=seg * 0x10000 + 4 + off, name=h.group(2),
                            header=head, desc=desc, info=extra,
                            nested=L[k].startswith(' ')))
            i = k + 1
    return res


def globals_(srcdir):
    res = []
    src = open(os.path.join(srcdir, 'Gauntlet.pas'), encoding='mac_roman').read()
    body = src[src.index('\nvar') :]
    for l in body.split('\n'):
        m = re.match(r'\s+([A-Za-z_][A-Za-z0-9_]*)\s*:\s*([^;{]+?);\s*\{\s*A5-(\d+)([^}]*)\}', l)
        if m:
            note = m.group(4).strip(' :;')
            res.append(dict(name=m.group(1), type=' '.join(m.group(2).split()),
                            a5=-int(m.group(3)), note=note))
    return res


def constants(srcdir):
    """The const section of Gauntlet.pas: [name, value, comment] in source order."""
    src = open(os.path.join(srcdir, 'Gauntlet.pas'), encoding='mac_roman').read()
    sec = src[src.index('\nconst'):src.index('\ntype')]
    return [[m[1], int(m[2]), (m[3] or '').strip()]
            for m in re.finditer(r'^  (\w+) = (\d+);[ ]*(?:\{([^}]*)\})?', sec, re.M)]


if __name__ == '__main__':
    srcdir, out = sys.argv[1:3]
    d = dict(procs=procs(srcdir), globals=globals_(srcdir), constants=constants(srcdir))
    json.dump(d, open(out, 'w'), indent=1)
    print(out, len(d['procs']), 'procedures,', len(d['globals']), 'globals,', len(d['constants']), 'constants,',
          sum(1 for p in d['procs'] if not p['desc']), 'without description')
