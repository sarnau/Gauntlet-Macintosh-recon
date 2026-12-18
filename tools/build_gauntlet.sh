#!/bin/sh
# Build src/Gauntlet.pas with Turbo Pascal 1.1 in the emulator and print the scoreboard.
#
#   tools/build_gauntlet.sh [--slot N] [--seg N]... [--procs]     build + scoreboard
#   tools/build_gauntlet.sh --make-slots N                         create emulator slots build/mvm1..N
#   tools/build_gauntlet.sh [--color] [--slot N] --disk-only       only write the floppy, in seconds: the
#                                     application of the last full build in that slot (or the original one,
#                                     which is identical) with Gauntlet.snds and data/levels.txt; a changed
#                                     Level Data (your own levels) is reported and allowed
#   tools/build_gauntlet.sh --color ...                            the Color build: sources from src_color/,
#                                     compared with resources/d2_Gauntlet_(Color)
#
# The resources: tools/rez.py compiles <srcdir>/Gauntlet.r into Gauntlet.Rsrc, which the program copies
# into the application with {$R Gauntlet.Rsrc}. After the scoreboard, tools/appfile.py puts the recorded
# run-time residue (<srcdir>/Gauntlet.stamp) into the result, writes build/out_<slot>/app/<name>.bin
# (MacBinary II) and compares the whole application file with the one on the original disk.
# Last, tools/mkdisk.py writes the floppy, build/out_<slot>/Gauntlet - Disk N.dsk (disk 1 B&W, disk 2
# Color): the application, Gauntlet.snds compiled from data/Gauntlet.snds.r, Level Data from data/levels.txt,
# and compares every file on it with the original disk image.
#
# Each concurrent build needs its own emulator slot: pass --slot N (= MVM_DIR=build/mvmN) or set
# MVM_DIR yourself. Output goes to build/out_<slot>/ (Gauntlet.rsrc, Gauntlet/CODE_n.bin,
# compiled.png = screenshot after compiling: look at it when no application was made).
# The sources are copied to build/out_<slot>/src first, so you can keep editing while it runs.
#
# Machine code: the INLINE word lists and the StuffHex code strings in the .inc files are assembled
# from <srcdir>/asm/*.s by tools/asm2inc.py (vasm).  Before copying, this script runs
# `tools/asm2inc.py --check`, which stops the build if a marked region differs from what its .s
# file assembles to; it does not regenerate anything itself.  After editing a .s file, run
# tools/asm2inc.py to rewrite the regions, then build.
set -e
cd "$(dirname "$0")/.."
ROOT=$PWD
if [ "$1" = "--make-slots" ]; then
  n=$2; i=1
  while [ $i -le $n ]; do
    d=build/mvm$i
    if [ ! -d $d/minivmac.app ]; then
      mkdir -p $d; cp -R tools/mvm/minivmac.app tools/mvm/vMac.ROM $d/; echo "created $d"
    fi
    i=$((i+1))
  done
  exit 0
fi
SB=""; DISKONLY=""; SRCDIR=src; REF=""; DISK=disk_images/disk1.dsk; DISKN=1; APPNAME=Gauntlet
while [ $# -gt 0 ]; do
  case $1 in
    --slot) MVM_DIR=$ROOT/build/mvm$2; shift 2;;
    --color) SRCDIR=src_color; REF="--ref $ROOT/resources/d2_Gauntlet_(Color)"; DISK=disk_images/disk2.dsk; DISKN=2; APPNAME="Gauntlet (Color)"; shift;;
    --disk-only) DISKONLY=1; shift;;
    *) SB="$SB $1"; shift;;
  esac
done
: ${MVM_DIR:=$ROOT/build/mvm1}
case $MVM_DIR in /*) ;; *) MVM_DIR=$ROOT/$MVM_DIR;; esac
if [ -n "$DISKONLY" ]; then
  OUT=$ROOT/build/out_$(basename "$MVM_DIR")
  APPBIN="$OUT/app/$APPNAME.bin"
  if [ -f "$APPBIN" ]; then echo "application: last full build, $APPBIN"
  else
    [ $DISKN = 1 ] && APPBIN=$ROOT/macbinary/disk1/Gauntlet.bin || APPBIN="$ROOT/macbinary/disk2/Gauntlet_(Color).bin"
    echo "application: no full build in $OUT, using the original (identical), $APPBIN"
  fi
  mkdir -p "$OUT"
  exec .venv/bin/python tools/mkdisk.py build $DISKN "$APPBIN" "$OUT/Gauntlet - Disk $DISKN.dsk" --levels-may-change
fi
[ -d "$MVM_DIR/minivmac.app" ] || { echo "no emulator in $MVM_DIR: run tools/build_gauntlet.sh --make-slots N"; exit 2; }
SLOT=$(basename "$MVM_DIR")
OUT=$ROOT/build/out_$SLOT
.venv/bin/python tools/asm2inc.py --check || { echo "BUILD STOPPED: run tools/asm2inc.py"; exit 1; }
rm -rf "$OUT"; mkdir -p "$OUT/src"
cp $SRCDIR/*.pas $SRCDIR/*.inc "$OUT/src/"
.venv/bin/python tools/rez.py rez $SRCDIR/Gauntlet.r "$OUT/src/Gauntlet.Rsrc.rsrc"
export MVM_DIR
export TPBUILD_DISK_KB=2048                      # the whole application does not fit on an 800K disk
if ! .venv/bin/python tools/tpbuild.py compile "$OUT/src" Gauntlet.pas "$OUT" > "$OUT/build.log" 2>&1; then
  tail -3 "$OUT/build.log"
  echo "BUILD FAILED: see $OUT/compiled.png (Turbo shows the error line there)"
  exit 1
fi
APP=$(ls "$OUT"/*.rsrc | head -1)
.venv/bin/python tools/scoreboard.py "$APP" $SB $REF
.venv/bin/python tools/appfile.py "$OUT" $SRCDIR/Gauntlet.stamp $DISK
.venv/bin/python tools/mkdisk.py build $DISKN "$OUT/app/$APPNAME.bin" "$OUT/Gauntlet - Disk $DISKN.dsk"
