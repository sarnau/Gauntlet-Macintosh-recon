#!/usr/bin/env python3
"""Compile Pascal sources with the real Turbo Pascal 1.1 for the Macintosh, inside an emulated Mac Plus.

Pipeline (modelled on the Defender of the Crown project's lscbuild.py):
  1. build an 800K HFS boot disk: System/Finder from the Turbo Pascal 1.00A disk, Turbo 1.1 in the
     System Folder as the startup application, the sources (*.pas, *.inc, *.rel) at the volume root;
  2. run the scripted Mini vMac in tools/mvm (AUTOMATE.h commands, see there) with a job script;
  3. read the files back from the disk afterwards.

Usage:
  tpbuild.py run  <src dir> <out dir> <script file>   run a job script; $OUT in it = out dir;
                                                      the disk after the run is <out>/disk.dsk
  tpbuild.py compile <src dir> <main file> <out dir> [unit files...]
                                                      compile each unit file (Cmd-K) first, then open <main file>
                                                      in Turbo and Compile > To Disk (Cmd-K);
                                                      every APPL made is saved as <out>/<App>.rsrc (resource fork)
                                                      plus <out>/<App>/CODE_n.bin; screenshots in <out>
  tpbuild.py shot <pbm> [png]                         convert a screenshot to PNG
Env: TP_DIR (default ~/Downloads/Think Pascal), MVM_DIR (default tools/mvm; one run per MVM_DIR at a time,
     copy tools/mvm elsewhere for parallel runs), TP_LIMIT (host seconds, default 900)
"""
import os, struct, subprocess, sys, time, glob
import machfs

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, 'compiler_id'))
import mfs

TP = os.environ.get('TP_DIR', os.path.expanduser('~/Downloads/Think Pascal'))
IMG11 = os.path.join(TP, 'Turbo Pascal Mac 1.1/images/Borland Turbo Pascal 1.1 for Macintosh (3.5-400k)')
IMG10 = os.path.join(TP, 'Turbo Pascal Mac 1.00A/images/Borland Turbo Pascal 1.00A for Macintosh (1986) (3.5-400k)')
SHELL = 'Turbo 1.1'
MAC_EPOCH = 2082844800


def mfs_files(path):
    return {n: (t, c, md, data, rsrc) for n, t, c, md, data, rsrc in mfs.files(mfs.open_image(path))[1]}


def mkfile(t, c, data=b'', rsrc=b'', md=None):
    o = machfs.File()
    o.type, o.creator = t.encode('mac_roman'), c.encode('mac_roman')
    o.data, o.rsrc = bytearray(data), bytearray(rsrc)
    if md: o.crdate = o.mddate = md
    return o


def build_disk(src_dir, out, extra=None):
    sysd = mfs_files(os.path.join(IMG10, 'Turbo Pascal.img'))
    prog = mfs_files(os.path.join(IMG11, 'Program Disk.img'))
    v = machfs.Volume(); v.name = 'Build'
    sf = machfs.Folder(); v['System Folder'] = sf
    t, c, md, d, r = sysd['System']; sf['System'] = mkfile(t, c, d, r, md)
    # the 1.00A boot blocks ignore the startup-application name, so Turbo 1.1 is installed as the Finder
    t, c, md, d, r = prog[SHELL]; sf['Finder'] = mkfile(t, c, d, r, md)
    for fn in sorted(glob.glob(os.path.join(src_dir, '*'))):
        base = os.path.basename(fn); low = base.lower()
        st = int(os.path.getmtime(fn)) + MAC_EPOCH
        if low.endswith(('.pas', '.inc', '.p', '.r', '.asm', '.txt')):
            txt = open(fn, 'rb').read().replace(b'\r\n', b'\n').replace(b'\n', b'\r')
            v[base] = mkfile('TEXT', 'TPAS', txt, b'', st)
        elif low.endswith('.rel'):
            v[base] = mkfile('RELB', 'ASM ', open(fn, 'rb').read(), b'', st)
        elif low.endswith('.rsrc'):
            v[base[:-5]] = mkfile('RSRC', 'RSED', b'', open(fn, 'rb').read(), st)
    disk = bytearray(v.write(size=int(os.environ.get("TPBUILD_DISK_KB", "800")) * 1024, desktopdb=False, bootable=False))
    raw = mfs.open_image(os.path.join(IMG10, 'Turbo Pascal.img'))
    bb = bytearray(raw[:1024])                       # 1.00A boot blocks, startup app = Turbo 1.1
    nm = SHELL.encode('mac_roman')
    bb[0x1A:0x2A] = bytes([len(nm)]) + nm.ljust(15, b' ')
    disk[:1024] = bb
    from machfs import main as hfsmain
    paths = list(hfsmain._defer_special_files(v.iter_paths()))
    cnid = 16 + next(i for i, (p, o, a) in enumerate(paths) if p == ('System Folder',))
    struct.pack_into('>I', disk, 1024 + 0x5C, cnid)  # bless the System Folder
    open(out, 'wb').write(disk)


def run(mvm, script_lines, log, limit=900):
    script = os.path.join(mvm, 'job.script')
    open(script, 'w').write('\n'.join(script_lines) + '\n')
    if os.path.exists(log): os.remove(log)
    env = dict(os.environ, MVM_SCRIPT=script, MVM_LOG=log)
    p = subprocess.Popen([os.path.join(mvm, 'minivmac.app/Contents/MacOS/minivmac')], env=env, cwd=mvm,
                         stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    try:
        p.wait(timeout=limit)
    except subprocess.TimeoutExpired:
        p.kill(); raise SystemExit('emulator timeout')
    return open(log).read() if os.path.exists(log) else ''


def pbm2png(src, dst):
    from PIL import Image
    Image.open(src).convert('L').save(dst)


BOOT_SCRIPT = """fast
wait 900
waitidle 30 900"""
COMPILE_STEP = """cmd o
wait 60
waitidle 20 300
type {name}
wait 10
ret
wait 120
waitidle 20 300
shot $OUT/opened{tag}.pbm
cmd k
wait 120
waitidle 60 3000
shot $OUT/compiled{tag}.pbm"""


def compile_script(files):
    """Boot, then for each file: open it, Compile > To Disk. Screenshots opened[_k].png, compiled[_k].png."""
    lines = BOOT_SCRIPT.split('\n')
    for k, f in enumerate(files):
        tag = '' if k == len(files) - 1 else '_%d' % (k + 1)
        lines += COMPILE_STEP.format(name=f, tag=tag).split('\n')
    return lines + ['quit']


def run_job(src, out, lines):
    mvm = os.environ.get('MVM_DIR', os.path.join(HERE, 'mvm'))
    os.makedirs(out, exist_ok=True)
    for p in glob.glob(os.path.join(out, '*.p[bn][mg]')): os.remove(p)
    disk = os.path.join(mvm, 'disk1.dsk')
    build_disk(src, disk)
    lines = [l.replace('$OUT', out) for l in lines]
    log = run(mvm, lines, os.path.join(out, 'emu.log'), int(os.environ.get('TP_LIMIT', '900')))
    open(os.path.join(out, 'disk.dsk'), 'wb').write(open(disk, 'rb').read())
    for p in sorted(glob.glob(os.path.join(out, '*.pbm'))):
        pbm2png(p, p[:-4] + '.png'); os.remove(p)
    return log


def extract_apps(out):
    """Save every APPL at the volume root as <out>/<name>.rsrc and <out>/<name>/CODE_n.bin."""
    sys.path.insert(0, HERE)
    import rsrcfork
    v = machfs.Volume(); v.read(open(os.path.join(out, 'disk.dsk'), 'rb').read())
    apps = []
    for name in v:
        f = v[name]
        if isinstance(f, machfs.File) and bytes(f.type) == b'APPL':
            rs = bytes(f.rsrc)
            open(os.path.join(out, name + '.rsrc'), 'wb').write(rs)
            d = os.path.join(out, name); os.makedirs(d, exist_ok=True)
            for (t, i), (n, a, b) in rsrcfork.resources(rs).items():
                fn = '%s_%d.bin' % (t.strip().replace('/', '_').replace('#', '_'), i)
                open(os.path.join(d, fn), 'wb').write(b)
            apps.append((name, rsrcfork.resources(rs)))
    return apps


def main():
    a = sys.argv[1:]
    if a[0] == 'shot':
        pbm2png(a[1], a[2] if len(a) > 2 else a[1][:-4] + '.png'); return
    if a[0] == 'compile':
        src, main_file, out = a[1], a[2], os.path.abspath(a[3])
        log = run_job(src, out, compile_script(a[4:] + [main_file]))
        apps = extract_apps(out)
        if not apps:
            print(log); raise SystemExit('no application was made: see %s/compiled.png' % out)
        for name, r in apps:
            print(name, ' '.join('%s%d:%d' % (t, i, len(b)) for (t, i), (n, at, b) in r.items()))
        return
    if a[0] == 'run':
        src, out, script = a[1], os.path.abspath(a[2]), a[3]
        mvm = os.environ.get('MVM_DIR', os.path.join(HERE, 'mvm'))
        os.makedirs(out, exist_ok=True)
        disk = os.path.join(mvm, 'disk1.dsk')
        build_disk(src, disk)
        lines = [l.rstrip('\n').replace('$OUT', out) for l in open(script) if l.strip()]
        print(run(mvm, lines, os.path.join(out, 'emu.log'), int(os.environ.get('TP_LIMIT', '900'))))
        open(os.path.join(out, 'disk.dsk'), 'wb').write(open(disk, 'rb').read())
        for p in sorted(glob.glob(os.path.join(out, '*.pbm'))):
            pbm2png(p, p[:-4] + '.png')


if __name__ == '__main__':
    main()
