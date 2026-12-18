#!/usr/bin/env python3
"""Index the recreated Pascal source: procedures, parameters, calls and global uses.

    .venv/bin/python tools/srcindex.py src            # B&W: Markdown index on stdout
    .venv/bin/python tools/srcindex.py src_color      # Color
    .venv/bin/python tools/srcindex.py src --json     # the same as JSON

Reads Gauntlet.pas and segNN.inc in include order and walks the token stream (comments and strings
removed). For every procedure and function, nested ones and INLINE ones included, it records the
segment, the jump-table index from the forward declaration, the parameters, the procedures it
calls, the procedures that call it, and the globals it reads and assigns. A global counts as
assigned when it is the target of `:=` (after any index, field or `^` selectors), or is passed to
a `var` parameter of a procedure of the program; everything else counts as a read. Names that a
local, a parameter or an enclosing procedure's local shadows are not counted as globals.
docs/SOURCE.md quotes this index; regenerate it after a source change.
"""
import json
import re
import sys
from pathlib import Path

KEYWORDS = set('''and array begin case const div do downto else end file for forward function goto
if in inline label mod nil not of or packed procedure program record repeat set then to type until
uses var while with xor shl shr external string'''.split())


# Toolbox and Turbo types the source casts with (Ptr(x), WindowPtr(x), ...): not calls.
TOOLBOX_TYPES = {'ptr', 'handle', 'windowptr', 'grafptr', 'dialogptr', 'cgrafptr', 'pixmaphandle',
                 'gdhandle', 'ctabhandle', 'longint', 'integer', 'signedbyte', 'boolean', 'ord',
                 'chr', 'controlhandle', 'menuhandle', 'stringhandle', 'stringptr', 'pichandle',
                 'cwindowptr', 'byte', 'char', 'str255', 'point', 'rect'}


# Toolbox routines with VAR parameters (argument positions) that the source passes globals to.
TOOLBOX_VAR = {'setpt': (0,), 'getmouse': (0,), 'setrect': (0,), 'offsetrect': (0,), 'getkeys': (0,),
               'numtostring': (1,), 'getitem': (2,), 'getvol': (0, 1), 'getnextevent': (1,),
               'globaltolocal': (0,), 'fsread': (1,), 'getsoundvol': (0,), 'sfgetfile': (6,),
               'sfputfile': (4,), 'modaldialog': (1,), 'getport': (0,)}


def tokenize(text):
    """Tokens (kind, value, line) without comments; {$...} directives dropped too."""
    toks = []
    i, n, line = 0, len(text), 1
    while i < n:
        c = text[i]
        if c == '\n':
            line += 1
            i += 1
        elif c.isspace():
            i += 1
        elif c == '{':
            j = text.index('}', i)
            line += text.count('\n', i, j)
            i = j + 1
        elif text.startswith('(*', i):
            j = text.index('*)', i)
            line += text.count('\n', i, j)
            i = j + 2
        elif c == "'":
            j = i + 1
            while True:
                if text[j] == "'" and j + 1 < n and text[j + 1] == "'":
                    j += 2
                elif text[j] == "'":
                    break
                else:
                    j += 1
            toks.append(('str', text[i:j + 1], line))
            i = j + 1
        elif c.isalpha() or c == '_':
            m = re.match(r'[A-Za-z_][A-Za-z0-9_]*', text[i:])
            w = m.group(0)
            toks.append(('kw' if w.lower() in KEYWORDS else 'id', w, line))
            i += len(w)
        elif c == '$':
            m = re.match(r'\$[0-9A-Fa-f]+', text[i:])
            toks.append(('num', m.group(0), line))
            i += len(m.group(0))
        elif c.isdigit():
            m = re.match(r'\d+(\.\d+)?', text[i:])
            toks.append(('num', m.group(0), line))
            i += len(m.group(0))
        else:
            two = text[i:i + 2]
            if two in (':=', '..', '<=', '>=', '<>'):
                toks.append(('op', two, line))
                i += 2
            else:
                toks.append(('op', c, line))
                i += 1
    return toks


def load(srcdir):
    """Gauntlet.pas with every {$I file} expanded; tokens carry (file, line)."""
    srcdir = Path(srcdir)
    main = (srcdir / 'Gauntlet.pas').read_text(encoding='mac_roman')
    out = []
    pos = 0
    for m in re.finditer(r'\{\$I ([^}]+)\}', main):
        out += [(k, v, ('Gauntlet.pas', ln)) for k, v, ln in tokenize_from(main, pos, m.start())]
        name = m.group(1).strip()
        text = (srcdir / name).read_text(encoding='mac_roman')
        out += [(k, v, (name, ln)) for k, v, ln in tokenize(text)]
        pos = m.end()
    out += [(k, v, ('Gauntlet.pas', ln)) for k, v, ln in tokenize_from(main, pos, len(main))]
    return out


def tokenize_from(text, start, end):
    base = text.count('\n', 0, start)
    return [(k, v, ln + base) for k, v, ln in tokenize(text[start:end])]


class Pending:
    def __init__(self, name, params):
        self.name, self.params = name, params


# Pascal built-ins, constants and fields reached through `with`: neither calls nor globals.
IGNORE = {'abs', 'odd', 'ord4', 'exit', 'true', 'false', 'otherwise', 'charcodemask', 'cgrafport',
          'grafport', 'procptr', 'mdir', 'pdir', 'sizeof', 'length', 'copy', 'concat', 'pos',
          'trunc', 'round', 'succ', 'pred', 'ord', 'chr', 'everyevent'}


class Proc:
    def __init__(self, name, kind, file, line, parent):
        self.name, self.kind, self.file, self.line = name, kind, file, line
        self.parent = parent
        self.params = []       # (name, type, is_var)
        self.result = None
        self.locals = set()
        self.inline = False
        self.calls = []
        self.reads = set()
        self.writes = set()
        self.jt = None
        self.seg = None
        self.nested = []
        self.addrs = []

    @property
    def full(self):
        return f'{self.parent.full}.{self.name}' if self.parent else self.name


def parse_params(toks, i):
    """toks[i] == '('; returns (params, index after ')')."""
    params = []
    depth = 0
    group = []
    is_var = False
    j = i + 1
    names = []
    typ = []
    in_type = False
    while True:
        k, v, _ = toks[j]
        if v == '(':
            depth += 1
        if v == ')' and depth == 0:
            break
        if v == ')':
            depth -= 1
        if depth == 0 and v == ';':
            params += [(nm, ' '.join(typ), is_var) for nm in names]
            names, typ, is_var, in_type = [], [], False, False
        elif depth == 0 and not in_type and v.lower() == 'var':
            is_var = True
        elif depth == 0 and not in_type and v == ':':
            in_type = True
        elif in_type:
            typ.append(v)
        elif k == 'id':
            names.append(v)
        j += 1
    params += [(nm, ' '.join(typ), is_var) for nm in names]
    return params, j + 1


def parse(srcdir):
    toks = load(srcdir)
    globals_ = {}          # name -> type text
    procs = []             # every Proc, in source order
    by_name = {}           # lower name -> Proc (top level and nested share one space here)
    forwards = {}          # lower name -> (params, result, jt)
    seg = None
    i = 0
    n = len(toks)
    stack = []             # open procedures
    main_body = None

    # segment names come from {$S ...} directives, which the tokenizer drops: read them per file
    seg_of_file = {}
    for f in Path(srcdir).glob('seg*.inc'):
        m = re.search(r'\{\$S (\w+)\}', f.read_text(encoding='mac_roman'))
        seg_of_file[f.name] = m.group(1) if m else None
    jt_of = {}
    for f in Path(srcdir).glob('seg*.inc'):
        for m in re.finditer(r'^(?:procedure|function)\s+(\w+).*?forward;\s*\{\s*JT\[(\d+)\]',
                             f.read_text(encoding='mac_roman'), re.M | re.I):
            jt_of[m.group(1).lower()] = int(m.group(2))

    def parse_var_section(i, target):
        """After 'var': collect names until a keyword that ends the section."""
        while i < n:
            k, v, _ = toks[i]
            if k == 'kw' and v.lower() in ('begin', 'procedure', 'function', 'const', 'type', 'var', 'label'):
                return i
            names = []
            while toks[i][1] != ':':
                if toks[i][0] == 'id':
                    names.append(toks[i][1])
                i += 1
            i += 1
            start = i
            depth = 0
            while True:
                kk, vv, _ = toks[i]
                if kk == 'kw' and vv.lower() in ('record', 'case') and depth >= 0:
                    depth += 1 if vv.lower() == 'record' else 0
                if kk == 'kw' and vv.lower() == 'end':
                    depth -= 1
                if vv == ';' and depth == 0:
                    break
                i += 1
            typ = ' '.join(t[1] for t in toks[start:i])
            for nm in names:
                target[nm] = typ
            i += 1
        return i

    def skip_section(i):
        """Skip a const or type section (type names are remembered as casts, not calls)."""
        depth = 0
        while i < n:
            k, v, _ = toks[i]
            if depth == 0 and k == 'id' and i + 1 < n and toks[i + 1][1] == '=':
                typenames.add(v.lower())
            lv = v.lower()
            if depth == 0 and k == 'kw' and lv in ('begin', 'procedure', 'function', 'var', 'const', 'type'):
                return i
            if k == 'kw' and lv == 'record':
                depth += 1
            elif k == 'kw' and lv == 'end':
                depth -= 1
            i += 1
        return i

    def parse_body(i, proc):
        """toks[i] == 'begin'; returns index after the matching 'end'."""
        depth = 0
        while True:
            k, v, loc = toks[i]
            lv = v.lower()
            if k == 'kw' and lv in ('begin', 'case', 'record'):
                depth += 1
            elif k == 'kw' and lv == 'end':
                depth -= 1
                if depth == 0:
                    return i + 1
            elif k == 'id':
                prev = toks[i - 1][1]
                if prev == '.' and toks[i - 2][0] in ('id', 'op') and toks[i - 2][1] not in ('..',):
                    i += 1
                    continue          # a record field
                record_use(proc, i)
            i += 1

    def resolve(proc, name):
        """'local', 'proc', 'global' or None for a name used inside proc."""
        ln = name.lower()
        p = proc
        while p is not None:
            if ln in {x.lower() for x in p.locals} or ln in {x[0].lower() for x in p.params}:
                return 'local'
            if p.kind == 'function' and ln == p.name.lower():
                return 'result'
            for c in p.nested:
                if c.name.lower() == ln:
                    return 'proc'
            p = p.parent
        if ln in by_name or ln in forwards:
            return 'proc'
        if ln in {g.lower() for g in globals_}:
            return 'global'
        return None

    def record_use(proc, i):
        name = toks[i][1]
        what = resolve(proc, name)
        if what == 'proc' and toks[i - 1][1] == '@':
            proc.addrs.append(find_proc(proc, name))   # UnloadSeg(@X), VBL code addresses
        elif what == 'proc':
            target = find_proc(proc, name)
            proc.calls.append(target)
            # var arguments: assigned globals
            if i + 1 < n and toks[i + 1][1] == '(':
                args = split_args(i + 1)
                for idx, arg in enumerate(args):
                    if idx < len(target.params) and target.params[idx][2]:
                        for kk, vv, _ in arg[:1]:
                            if kk == 'id' and resolve(proc, vv) == 'global':
                                proc.writes.add(canon(vv))
        elif what == 'global':
            if toks[i - 1][1].lower() == 'with' or (
                    toks[i - 1][1] == '(' and toks[i - 3][1].lower() == 'with'):   # with T(g) do
                # with g[..] do <statement>: assigned if the statement assigns a bare field name
                (proc.writes if with_assigns(proc, i) else proc.reads).add(canon(name))
            elif toolbox_var_arg(i):
                proc.writes.add(canon(name))
            elif toks[i - 1][1] == '@' and fills_address(i):
                proc.writes.add(canon(name))
            elif is_assignment_target(i):
                proc.writes.add(canon(name))
            else:
                proc.reads.add(canon(name))
        elif what is None and name.lower() not in typenames and name.lower() not in IGNORE:
            if i + 1 < n and toks[i + 1][1] in ('(', ';') or toks[i + 1][1].lower() in ('end', 'else', 'until'):
                proc.toolbox.add(name)

    def canon(name):
        for g in globals_:
            if g.lower() == name.lower():
                return g
        return name

    def find_proc(proc, name):
        ln = name.lower()
        p = proc
        while p is not None:
            for c in p.nested:
                if c.name.lower() == ln:
                    return c
            p = p.parent
        if ln in by_name:
            return by_name[ln]
        return Pending(ln, forwards[ln][0])     # forward-declared, body not read yet

    def split_args(i):
        """toks[i] == '('; top-level comma-separated token lists."""
        args, cur, depth = [], [], 0
        j = i + 1
        while True:
            v = toks[j][1]
            if v in ('(', '['):
                depth += 1
            elif v in (')', ']'):
                if depth == 0:
                    args.append(cur)
                    return args
                depth -= 1
            if v == ',' and depth == 0:
                args.append(cur)
                cur = []
            else:
                cur.append(toks[j])
            j += 1

    def with_assigns(proc, i):
        j = i + 1
        while toks[j][1].lower() != 'do':
            j += 1
        j += 1
        depth = 0
        while j < n:
            k, v, _ = toks[j]
            lv = v.lower()
            if k == 'kw' and lv in ('begin', 'case'):
                depth += 1
            elif k == 'kw' and lv == 'end':
                if depth == 0:
                    return False
                depth -= 1
                if depth == 0:
                    return False
            elif depth == 0 and (v == ';' or lv in ('else', 'until')):
                return False
            elif k == 'id' and toks[j - 1][1] != '.' and resolve(proc, v) is None \
                    and is_assignment_target(j):
                return True
            j += 1
        return False

    def toolbox_var_arg(i):
        """A global passed as a Toolbox VAR argument (SetPt(gMousePt, ...))."""
        j, depth, argno = i - 1, 0, 0
        if toks[j][1] not in ('(', ','):
            return False
        while j > 0:
            v = toks[j][1]
            if v in (')', ']'):
                depth += 1
            elif v in ('(', '['):
                if depth == 0:
                    return argno in TOOLBOX_VAR.get(toks[j - 1][1].lower(), ())
                depth -= 1
            elif v == ',' and depth == 0:
                argno += 1
            j -= 1
        return False

    def fills_address(i):
        """@global as StuffHex's first, BlockMove's or ReadSaveBlock's second argument: the call writes it."""
        j, depth, argno = i - 2, 0, 0
        while j > 0:
            v = toks[j][1]
            if v in (')', ']'):
                depth += 1
            elif v in ('(', '['):
                if depth == 0:
                    callee = toks[j - 1][1].lower()
                    return (callee, argno) in (('stuffhex', 0), ('blockmove', 1), ('readsaveblock', 1))
                depth -= 1
            elif v == ',' and depth == 0:
                argno += 1
            j -= 1
        return False

    def is_assignment_target(i):
        if (toks[i - 1][1] == '(' and i + 2 < n and toks[i + 1][1] == ')'
                and toks[i + 2][1] == ':='):
            return True               # typecast target: boolean(gFlag) := ...
        j = i + 1
        depth = 0
        while j < n:
            v = toks[j][1]
            if depth == 0 and v == ':=':
                return True
            if v == '[':
                depth += 1
            elif v == ']':
                depth -= 1
                if depth < 0:
                    return False      # the global is inside an index expression
            elif depth == 0 and v not in ('.', '^') and toks[j][0] != 'id':
                return False
            elif depth == 0 and toks[j][0] == 'id' and toks[j - 1][1] != '.':
                return False
            j += 1
        return False

    Proc.toolbox = None
    typenames = set(TOOLBOX_TYPES)
    while i < n:
        k, v, loc = toks[i]
        lv = v.lower()
        if k == 'kw' and lv == 'var' and not stack:
            i = parse_var_section(i + 1, globals_)
            continue
        if k == 'kw' and lv in ('procedure', 'function'):
            name = toks[i + 1][1]
            j = i + 2
            params, result = [], None
            if toks[j][1] == '(':
                params, j = parse_params(toks, j)
            if toks[j][1] == ':':
                result = toks[j + 1][1]
                j += 2
            j += 1  # ';'
            if toks[j][1].lower() == 'forward':
                forwards[name.lower()] = (params, result)
                i = j + 2
                continue
            parent = stack[-1] if stack else None
            p = Proc(name, lv, loc[0], loc[1], parent)
            p.start = i
            p.toolbox = set()
            fw = forwards.get(name.lower())
            p.params = params or (fw[0] if fw else [])
            p.result = result or (fw[1] if fw else None)
            p.jt = jt_of.get(name.lower()) if not parent else None
            p.seg = seg_of_file.get(loc[0], 'Main')
            p.body_start = j
            procs.append(p)
            if parent:
                parent.nested.append(p)
            else:
                by_name[name.lower()] = p
            if toks[j][1].lower() == 'inline':
                p.inline = True
                while toks[j][1] != ';':
                    j += 1
                i = j + 1
                p.end = i
                continue
            stack.append(p)
            i = j
            # declarations
            while True:
                kk, vv, _ = toks[i]
                lvv = vv.lower()
                if lvv == 'var':
                    tmp = {}
                    i = parse_var_section(i + 1, tmp)
                    p.locals |= set(tmp)
                elif lvv in ('const', 'type', 'label'):
                    if lvv == 'const':
                        # constants are locals too
                        j2 = i + 1
                        while toks[j2][0] == 'id' and toks[j2 + 1][1] == '=':
                            p.locals.add(toks[j2][1])
                            while toks[j2][1] != ';':
                                j2 += 1
                            j2 += 1
                        i = j2
                    else:
                        i = skip_section(i + 1)
                elif lvv in ('procedure', 'function'):
                    break
                elif lvv == 'begin':
                    break
                else:
                    i += 1
            if toks[i][1].lower() == 'begin':
                i = parse_body(i, p)
                p.end = i
                stack.pop()
                if toks[i][1] == ';':
                    i += 1
            continue
        if k == 'kw' and lv == 'begin' and stack:
            p = stack[-1]
            i = parse_body(i, p)
            p.end = i
            stack.pop()
            if toks[i][1] == ';':
                i += 1
            continue
        if k == 'kw' and lv == 'begin' and not stack:
            main_body = Proc('(main program)', 'program', loc[0], loc[1], None)
            main_body.toolbox = set()
            main_body.seg = 'Main'
            main_body.start = main_body.body_start = i
            procs.append(main_body)
            i = parse_body(i, main_body)
            main_body.end = i
            continue
        if k == 'kw' and lv in ('type', 'const') and not stack:
            i = skip_section(i + 1)
            continue
        i += 1

    for p in procs:
        p.calls = [by_name[c.name] if isinstance(c, Pending) else c for c in p.calls]
        p.addrs = [by_name[c.name] if isinstance(c, Pending) else c for c in p.addrs]
    callers = {}
    for p in procs:
        for c in p.calls:
            callers.setdefault(id(c), [])
            if p not in callers[id(c)]:
                callers[id(c)].append(p)
    for p in procs:
        p.callers = callers.get(id(p), [])
        # what compare() looks at: the parameters as declared and every token after the header
        p.text = (tuple((a.lower(), t.lower(), v) for a, t, v in p.params), (p.result or '').lower(),
                  tuple(v.lower() for _, v, _ in toks[p.body_start:p.end]))
    return globals_, procs


def uniq(seq):
    out = []
    for x in seq:
        if x not in out:
            out.append(x)
    return out


def as_dict(globals_, procs):
    return {
        'globals': globals_,
        'procs': [{
            'name': p.full, 'kind': p.kind, 'file': p.file, 'line': p.line, 'seg': p.seg,
            'jt': p.jt, 'inline': p.inline,
            'params': [{'name': a, 'type': t, 'var': v} for a, t, v in p.params],
            'result': p.result,
            'calls': uniq(c.full for c in p.calls),
            'callers': uniq(c.full for c in p.callers),
            'addrs': uniq(c.full for c in p.addrs),
            'reads': sorted(p.reads - p.writes), 'writes': sorted(p.writes),
            'toolbox': sorted(p.toolbox),
        } for p in procs],
    }


def sig(d):
    ps = '; '.join(('var ' if a['var'] else '') + f"{a['name']}: {a['type']}" for a in d['params'])
    s = f"{d['name'].split('.')[-1]}({ps})" if ps else d['name'].split('.')[-1]
    return s + (f": {d['result']}" if d['result'] else '')


def markdown(data):
    out = []
    seg = None
    for d in data['procs']:
        if d['file'] != seg:
            seg = d['file']
            out.append(f'\n## {seg}\n')
        kind = 'INLINE ' if d['inline'] else ''
        jt = f" JT[{d['jt']}]" if d['jt'] is not None else ''
        out.append(f"### `{d['name']}`\n\n`{kind}{d['kind']} {sig(d)}`{jt}, {d['file']}:{d['line']}\n")
        for key, label in (('callers', 'Called by'), ('calls', 'Calls'), ('reads', 'Reads'),
                           ('writes', 'Assigns'), ('addrs', 'Takes the address of'),
                           ('toolbox', 'Toolbox and runtime')):
            if d[key]:
                out.append(f"- {label}: " + ', '.join(f'`{x}`' for x in d[key]))
        out.append('')
    return '\n'.join(out)


def compare(bw_dir, color_dir):
    """Each Color procedure: 'same' (token for token the B&W procedure of that name, comments
    ignored), 'changed', or 'new'; then the B&W procedures the Color build lacks."""
    _, bw = parse(bw_dir)
    _, co = parse(color_dir)
    bwmap = {p.full.lower(): p for p in bw}
    out = []
    for p in co:
        b = bwmap.get(p.full.lower())
        out.append((p.full, p.file, 'new' if b is None else 'same' if b.text == p.text else 'changed',
                    b.file if b else ''))
    cofull = {p.full.lower() for p in co}
    gone = [(p.full, p.file) for p in bw if p.full.lower() not in cofull]
    return out, gone


if __name__ == '__main__':
    if '--compare' in sys.argv:
        out, gone = compare(sys.argv[1], sys.argv[2])
        for row in out:
            print('\t'.join(row))
        for name, f in gone:
            print(f'{name}\t\tB&W only\t{f}')
        sys.exit()
    g, procs = parse(sys.argv[1])
    data = as_dict(g, procs)
    if '--json' in sys.argv:
        print(json.dumps(data, indent=1))
    else:
        print(markdown(data))
