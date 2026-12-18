#!/usr/bin/env python3
"""Parity test: tools/levels.js must judge drawn maps exactly as tools/levels.py does.
Needs node. Run: .venv/bin/python tools/test_levels_js.py"""
import json, os, re, shutil, subprocess, sys, tempfile
sys.path.insert(0, os.path.dirname(__file__))
import levels

HERE = os.path.dirname(os.path.abspath(__file__))
TEXT = open(os.path.join(HERE, '..', 'data', 'levels.txt')).read()
DRIVER = """
const L = require(process.argv[2]);
const job = JSON.parse(require('fs').readFileSync(0, 'utf8'));
const hex = a => Buffer.from(a).toString('hex');
const out = {};
out.maps = job.maps.map(m => { const r = L.compileMap(m.rows, m.legend, m.spare); return r.ok ? {rec: hex(r.rec)} : {error: r.error}; });
out.blocks = job.recs.map(h => { try { return L.mapBlock(Uint8Array.from(Buffer.from(h, 'hex'))); } catch (e) { return 'ERROR ' + e.message; } });
out.parsed = job.files.map(t => { try { return L.parseLevels(t).map(l => hex(l.rec)); } catch (e) { return 'ERROR ' + e.message; } });
const t = job.files[0], lv1 = L.parseLevels(t)[0];
out.replaced = L.replaceLevel(t, 1, L.mapBlock(lv1.rec), lv1.spare);
// saving a level with errors must leave a file the editor can still open and save again
const broken = L.replaceLevel(t, 1, ['map', ...job.noStart.map(r => '  ' + r)], [0, 0]);
out.broken = broken;
try { out.again = L.replaceLevel(broken, 1, L.mapBlock(lv1.rec), lv1.spare); } catch (e) { out.again = 'ERROR ' + e.message; }
try { const k = L.parseLevels(broken, {keepBroken: true}); out.kept = [k[0].error, k[0].rows && k[0].rows.length, k.slice(1).map(l => hex(l.rec)).join('')]; }
catch (e) { out.kept = 'ERROR ' + e.message; }
try { L.parseLevels(broken); out.strict = 'no error'; } catch (e) { out.strict = 'ERROR ' + e.message; }
out.endings = job.endings.map(t => { try { const l = L.parseLevels(t), lv = l[126];
  return [l.map(x => hex(x.rec)).join(''), L.replaceLevel(t, 127, L.mapBlock(lv.rec), lv.spare), L.replaceLevel(t, 1, L.mapBlock(l[0].rec), l[0].spare)]; }
  catch (e) { return 'ERROR ' + e.message; } });
try { out.oldNames = L.parseLevels(job.oldNames).map(x => hex(x.rec)).join(''); } catch (e) { out.oldNames = 'ERROR ' + e.message; }
out.spares = job.spares.map(t => { try { L.parseLevels(t); return 'no error'; } catch (e) { return 'ERROR ' + e.message; } });
try { L.mapBlock(Uint8Array.from(Buffer.from(job.manyKinds, 'hex'))); out.manyKinds = 'no error'; } catch (e) { out.manyKinds = 'ERROR ' + e.message; }
process.stdout.write(JSON.stringify(out));
"""
fails = []


def check(name, ok):
    print(('ok    ' if ok else 'FAIL  ') + name)
    if not ok: fails.append(name)


def py_error(text):
    """encode()'s message for a broken file, or None."""
    try: levels.encode(text)
    except SystemExit as e: return str(e)
    return None


def strip(msg):
    return re.sub(r'level \d+: ', '', re.sub(r'^levels\.txt line \d+: ', '', msg))


def level_maps(text):
    """[(rows, legend, spare)] of every level of a levels.txt whose levels are all maps."""
    out, cur, sect = [], None, None
    for line in text.splitlines():
        t = line.split(';', 1)[0].split()
        if not t: continue
        if t[0] == 'level': cur = {'rows': [], 'legend': {}, 'spare': [0, 0]}; out.append(cur); sect = None
        elif t[0] == 'map': sect = 'map'
        elif t[0] == 'spare': cur['spare'] = [int(t[1][1:], 16), int(t[2][1:], 16)]
        elif t[0] == 'legend': cur['legend'][t[1]] = int(t[2])
        elif sect == 'map' and len(t) == 1 and len(t[0]) == 32: cur['rows'].append(t[0])
    return out


def with_level1(text, rows, legend=''):
    block = 'level 1\nmap\n' + legend + ''.join('  ' + r + '\n' for r in rows)
    return block + text[text.index('\nlevel 2 ') + 1:]


def same_but(a, b, n):
    """Level Data a and b hold the same records, except that record n may be other bytes drawing the same map."""
    i = (n - 1) * 512
    return a[:i] == b[:i] and a[i + 512:] == b[i + 512:] \
        and levels.final_state(a[i:i + 512])[0] == levels.final_state(b[i:i + 512])[0]


def main():
    maptext = levels.tomap(TEXT, list(range(1, 128)))
    py_all = levels.encode(maptext)
    maps = [{'rows': r['rows'], 'legend': r['legend'], 'spare': r['spare']} for r in level_maps(maptext)]
    assert len(maps) == 127

    base = ['#' * 32] + ['#' + '.' * 31 for _ in range(31)]
    base[2] = '#.@' + '.' * 29
    broken = {
        'no player start': [r.replace('@', '.') for r in base],
        'two player starts': base[:3] + ['#.@' + '.' * 29] + base[4:],
        'top row not wall': ['.' + '#' * 31] + base[1:],
        'unknown character': base[:5] + ['#?' + '.' * 30] + base[6:],
        '31 rows': base[:31],
        'too many walls': base[:2] + [('#' + ''.join('#' if (x * x * 31 + y * 17 + x * y * 7) % 3 == 0 else '.'
                                                    for x in range(1, 32))) if y != 2 else base[2] for y in range(2, 32)],
    }
    for name, rows in broken.items():
        maps.append({'rows': rows, 'legend': {}, 'spare': [0, 0]})
    garbage = re.sub(r'^left-wall yes$', 'left-wall maybe', TEXT, count=1, flags=re.M)
    endings = [TEXT, TEXT.replace('\n', '\r\n'), TEXT.replace('\n', '\r')]
    spares = [re.sub(r'^spare \$00 \$06$', bad, TEXT, count=1, flags=re.M) for bad in ('spare $ZZ $06', 'spare', 'spare $80 $06', 'spare $00')]
    import test_levels_maps
    old_names = re.sub(r' (door2|door4|trap5|trap6)$', lambda m: ' ' + {'door2': 'conn2', 'door4': 'conn4', 'trap5': 'door5', 'trap6': 'door6'}[m.group(1)],
                       TEXT, flags=re.M)
    job = {'oldNames': old_names, 'endings': endings, 'spares': spares, 'manyKinds': test_levels_maps.many_kinds_record().hex(), 'noStart': broken['no player start'], 'maps': maps, 'recs': [py_all[i * 512:(i + 1) * 512].hex() for i in range(127)], 'files': [TEXT, maptext, garbage]}

    with tempfile.NamedTemporaryFile('w', suffix='.js', delete=False) as f: f.write(DRIVER)
    node = shutil.which('node') or next((p for p in ('/opt/homebrew/bin/node', '/usr/local/bin/node') if os.path.exists(p)), None)
    if not node: sys.exit('this test needs node (Node.js): install it, or put it on PATH')
    run = subprocess.run([node, f.name, os.path.join(HERE, 'levels.js')], input=json.dumps(job),
                         capture_output=True, text=True)
    os.unlink(f.name)
    if run.returncode:
        check('node ran levels.js: ' + run.stderr.strip().splitlines()[-1] if run.stderr.strip() else 'node failed', False)
        return
    js = json.loads(run.stdout)

    diff = [n for n in range(1, 128) if js['maps'][n - 1].get('rec') != py_all[(n - 1) * 512:n * 512].hex()]
    check(f'127 drawn levels compile to identical records (differ: {diff})', not diff)
    for (name, rows), got in zip(broken.items(), js['maps'][127:]):
        want = py_error(with_level1(TEXT, rows))
        check(f'broken map "{name}": same error ({got.get("error")!r} / {want and strip(want)!r})',
              want is not None and got.get('error') == strip(want))
    diff = [n for n in range(1, 128) if js['blocks'][n - 1] != levels.map_block(py_all[(n - 1) * 512:n * 512])]
    check(f'mapBlock writes the same text as map_block (differ: {diff})', not diff)
    for name, text, got in (('command form', TEXT, js['parsed'][0]), ('map form', maptext, js['parsed'][1])):
        want = levels.encode(text)
        check(f'parseLevels reads levels.txt in {name} as encode does',
              got == [want[i * 512:(i + 1) * 512].hex() for i in range(127)])
    check(f'parseLevels refuses a broken file with the same message ({js["parsed"][2]!r})',
          js['parsed'][2] == 'ERROR ' + py_error(garbage))
    new = js['replaced']
    check('replaceLevel keeps every record but level 1 and level 1 draws the same',
          levels.encode(new)[512:] == levels.encode(TEXT)[512:]
          and levels.final_state(levels.encode(new)[:512])[0] == levels.final_state(levels.encode(TEXT)[:512])[0])
    check(f'replaceLevel works on a file whose level has errors ({js["again"][:80]!r})',
          not js['again'].startswith('ERROR') and levels.encode(js['again']) == levels.encode(new))
    want = levels.encode(TEXT)[512:].hex()
    check(f'parseLevels keepBroken opens a broken map from its rows ({str(js["kept"])[:90]})',
          isinstance(js['kept'], list) and js['kept'][0] == 'a map needs exactly one player start (@)'
          and js['kept'][1] == 32 and js['kept'][2] == want)
    check(f'parseLevels without keepBroken refuses it as the build does ({js["strict"]!r})',
          js['strict'] == 'ERROR ' + str(py_error(js['broken'])))
    want = levels.encode(TEXT).hex()
    for name, text, got in zip(('LF', 'CRLF', 'CR'), endings, js['endings']):
        ok = isinstance(got, list) and got[0] == want
        if ok:
            nl = {'LF': '\n', 'CRLF': '\r\n', 'CR': '\r'}[name]
            for lvl, new_text in zip((127, 1), got[1:]):
                ok &= new_text.endswith(nl) and (nl == '\n' or '\n' not in new_text.replace('\r\n', '')) \
                      and same_but(levels.encode(new_text), levels.encode(TEXT), lvl)
        check(f'{name} file: read like encode, and replacing level 1 or 127 keeps its line ends and final newline', ok)
    for t, got in zip(spares, js['spares']):
        want = py_error(t)
        check(f'bad spare line refused as the build does ({got!r} / {want!r})', want is not None and got == 'ERROR ' + want)
    check('the old pen names (conn2 conn4 door5 door6) are still read', old_names != TEXT and js['oldNames'] == levels.encode(TEXT).hex()
          and levels.encode(old_names) == levels.encode(TEXT))
    check(f'mapBlock refuses too many kinds of objects ({js["manyKinds"]!r})',
          js['manyKinds'] == 'ERROR too many kinds of objects for the legend')
    a, b = TEXT.split('\n'), new.split('\n')
    i2a, i2b = a.index(next(l for l in a if l.startswith('level 2 '))), b.index(next(l for l in b if l.startswith('level 2 ')))
    check('replaceLevel leaves the lines after level 1 unchanged', a[i2a:] == b[i2b:] and a[i2a - 1] == b[i2b - 1] == '')


if __name__ == '__main__':
    main()
    print(f'{len(fails)} failed' if fails else 'all passed')
    sys.exit(1 if fails else 0)
