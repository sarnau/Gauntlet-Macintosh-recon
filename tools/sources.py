"""The game's data as the build makes it from the sources, for the pages and renderers.

  BW, COLOR   resources of each build, compiled from src/Gauntlet.r and src_color/Gauntlet.r by rez.py
              (graphics from the PNGs in rsrc/): BW['maps', 90] by type and ID, BW.named['maps', 'Title'] by name
  LEVELS      the 65,024-byte Level Data, encoded from data/levels.txt

So an edit to a PNG or to levels.txt shows up in sprites.html, map_viewer.html and the level renders.
Each is built on first use.
"""
import os, sys
sys.path.insert(0, os.path.dirname(__file__))
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


class Resources(dict):
    def __init__(self, r_file):
        import rez, rsrcfile
        super().__init__()
        self.named = {}
        for r in rsrcfile.parse(rez.compile_r(os.path.join(ROOT, r_file)))['refs']:
            self[r['type'], r['id']] = r['data']
            if r['name'] is not None: self.named[r['type'], r['name']] = r['data']


def __getattr__(name):
    if name in ('BW', 'COLOR', 'LEVELS'):
        if name == 'LEVELS':
            import levels
            v = levels.encode(open(os.path.join(ROOT, 'data', 'levels.txt')).read())
        else:
            v = Resources('src/Gauntlet.r' if name == 'BW' else 'src_color/Gauntlet.r')
        globals()[name] = v
        return v
    raise AttributeError(name)
