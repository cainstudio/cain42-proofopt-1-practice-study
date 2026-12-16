#!/bin/bash
# compiles the library; needs Lean 4.37.0
cd "$(dirname "$0")"; L=${LEAN:-lean}
for f in PB P1 P2 P3 P4 P5 C1 C2 C3 C4 C5; do [ -f $f.olean ] || LEAN_PATH=. $L -j1 -o $f.olean $f.lean || exit 1; done; echo library built
