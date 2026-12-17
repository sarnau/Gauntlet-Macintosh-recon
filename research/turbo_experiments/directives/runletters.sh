#!/bin/sh
slot=$1; shift
for L in "$@"; do ../run.sh directives/dir_$L D$L.pas $slot; done
