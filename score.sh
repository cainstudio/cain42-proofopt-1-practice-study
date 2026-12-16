#!/bin/bash
# Scores finished sealed runs. Tightening the published answers needs clang (set CLANG).
cd "$(dirname "$0")"; [ -f runs/sealed/COMPLETE ] || { echo "sealed runs are not complete"; exit 1; }
for s in sealed_qsynth sealed_syntia; do [ -f data/$s.best ] || python3 norm.py $s || exit 1; done
python3 check.py runs/sealed sealed_qsynth sealed_syntia && python3 analyze.py runs/sealed sealed_qsynth sealed_syntia 101 102 103 104 105 106 107 108 109 110
