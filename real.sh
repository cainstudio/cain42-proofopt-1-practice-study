#!/bin/bash
# real.sh outdir seeds...   Real C code: zlib, lz4 and zstd slices after clang -O3, in one test file.
out=$1; shift; mkdir -p $out
for s in $*; do for v in "G5 GUIDE rounds 5 fb 2" "SAMEBOOK GUIDE rounds 5 fb 6" "ENUM ENUM" "DIRECT DIRECT own 1" "G0 ENUM P 0"; do set -- $v; t=$1 a=$2; shift 2
  [ -f $out/$t.$s.done ] || { $RUNNER ./opt arm $a practice data/practice.src test data/real.src P 6000000 B 20000 seed $s "$@" > $out/$t.$s.tsv 2> $out/$t.$s.err && date -u +%FT%TZ > $out/$t.$s.done; }; done; done
