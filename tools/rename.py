#!/usr/bin/env python3
"""Rename Pascal identifiers in one pass (so A->B and C->A can be applied together).

  rename.py names.json [--bw] file...

names.json: {"Old": {"new": "New", "bw_same": true|false|null}, ...}. Pascal is case-insensitive,
so matching ignores case. Identifiers in code are always renamed; string literals never. Inside
comments only names whose meaning is the same in both builds (bw_same not false) are renamed, so a
comment that talks about the B&W routine of that name keeps it. With --bw (the B&W tree) only the
names with bw_same true are applied at all.
"""
import json, re, sys

TOKEN = re.compile(r"(\{[^}]*\}|\(\*.*?\*\))|('(?:[^']|'')*')|([A-Za-z_][A-Za-z0-9_]*)", re.S)


def main():
    args = sys.argv[1:]
    names = json.load(open(args.pop(0)))
    bw = '--bw' in args
    files = [a for a in args if a != '--bw']
    if bw: names = {k: v for k, v in names.items() if v.get('bw_same') is True}
    code = {k.lower(): v['new'] for k, v in names.items()}
    comm = {k.lower(): v['new'] for k, v in names.items() if v.get('bw_same') is not False}
    word = re.compile(r'\b(' + '|'.join(re.escape(k) for k in names) + r')\b', re.I)
    total = 0
    for fn in files:
        src = open(fn, encoding='mac_roman').read()
        n = [0]

        def sub_comment(m):
            k = m.group(1).lower()
            if k in comm: n[0] += 1; return comm[k]
            return m.group(0)

        def tok(m):
            c, s, ident = m.groups()
            if c is not None: return word.sub(sub_comment, c)
            if s is not None: return s
            k = ident.lower()
            if k in code: n[0] += 1; return code[k]
            return ident
        out = TOKEN.sub(tok, src)
        if out != src:
            open(fn, 'w', encoding='mac_roman').write(out)
        print(f'{fn}: {n[0]}')
        total += n[0]
    print('total', total)


if __name__ == '__main__':
    main()
