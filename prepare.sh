#!/bin/bash
# Builds the engine and recreates the data from the public sources. Needs git, g++, Python 3 (and clang for the real-code and tightening steps; set CLANG).
cd "$(dirname "$0")" || exit 1
mkdir -p sources dev
[ -e sources/GAMBA ] || git clone -q https://github.com/DenuvoSoftwareSolutions/GAMBA sources/GAMBA
[ -L sources/GAMBA ] || git -C sources/GAMBA checkout -q 96691c0f1c7fd1be66bd11a6f2b60ce6865ce68c || exit 1
python3 prep.py && cat data/sealed_qsynth.src data/sealed_syntia.src > data/sealed.src && cp data/sealed_qsynth.src data/sealed_1.src && cp data/sealed_syntia.src data/sealed_2.src && cat data/real_zlib.src data/real_lz4.src data/real_zstd.src > data/real.src
sha256sum -c DATA.sha256 && g++ -O2 -std=c++17 -march=native -o opt opt.cpp && echo ready
