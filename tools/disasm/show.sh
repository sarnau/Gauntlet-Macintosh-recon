#!/bin/sh
# show.sh file starthex endhex
awk -v s=$((0x$2)) -v e=$((0x$3)) '{a=("0x" substr($1,1,4))+0; if (a>=s && a<e) print}' "$1"
