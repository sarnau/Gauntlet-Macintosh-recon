#!/usr/bin/env python3
"""Build level_editor.html: a level editor for Gauntlet (Mac) that runs in any browser, offline.
It embeds tools/levels.js (the map compiler, held to levels.py by tools/test_levels_js.py), the tile and
sprite sheets of both builds (as build_viewer.py makes them) and the 127 levels of the original disk
(resources/d1_Level_Data, not data/levels.txt, so a saved edit never replaces an original in the page).
Run from the Gauntlet folder:  .venv/bin/python tools/build_editor.py"""
import base64, json, os, sys
sys.path.insert(0, os.path.dirname(__file__))
import build_viewer

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, '..')

orig = open(os.path.join(ROOT, 'resources', 'd1_Level_Data', '_datafork'), 'rb').read()
assert len(orig) == 127 * 512
data = dict(build_viewer.atlases(), originals=[base64.b64encode(orig[i * 512:(i + 1) * 512]).decode() for i in range(127)])
js = open(os.path.join(HERE, 'levels.js')).read()
assert '</script' not in js
tpl = open(os.path.join(HERE, 'editor_template.html')).read()
out = tpl.replace('/*__LEVELS_JS__*/', js).replace('/*__DATA__*/null', json.dumps(data, separators=(',', ':')))
open(os.path.join(ROOT, 'level_editor.html'), 'w').write(out)
print('level_editor.html', len(out), 'bytes')
