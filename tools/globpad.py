"""tools/globpad.py <spec> [start]: emit a Turbo Pascal VAR section that puts each variable at an exact A5 offset.
input lines: name offset size type   (offset negative decimal, e.g. 'gScrollX -21500 2 integer')
Turbo allocates downwards from -206 (after QuickDraw's globals) in declaration order; arrays and
records and all types >1 byte start on even addresses. Filler: array[1..N] of -128..127."""
import sys
cur = int(sys.argv[2]) if len(sys.argv) > 2 else -206
items = []
for l in open(sys.argv[1]):
    l = l.split('#')[0].split()
    if l: items.append((l[0], int(l[1]), int(l[2]), ' '.join(l[3:])))
items.sort(key=lambda x: -x[1])
out = ['var']
k = 0
for name, off, size, typ in items:
    gap = cur - (off + size)
    if gap < 0: raise SystemExit('overlap at ' + name)
    if gap:
        k += 1; out.append('  pad%d: array[1..%d] of -128..127;' % (k, gap))
    out.append('  %s: %s;' % (name, typ))
    cur = off
print('\n'.join(out))
