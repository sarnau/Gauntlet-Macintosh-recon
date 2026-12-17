#!/bin/sh
# run.sh <experiment> <main file> <slot 1-4> [unit files...]: compile research/turbo_experiments/<experiment>/src with emulator copy build/mvm<slot>
cd "$(dirname "$0")/../.."
E=research/turbo_experiments/$1; M=$2; S=$3; shift 3
MVM_DIR=$PWD/build/mvm$S .venv/bin/python tools/tpbuild.py compile $E/src "$M" $E/out "$@" > $E/build.log 2>&1
echo "== $E: $(tail -1 $E/build.log)"
