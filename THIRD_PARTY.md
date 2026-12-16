# Third-party data
| Files | Origin | Commit | Licence |
|---|---|---|---|
| `data/practice.*`, `data/dev_*`, `data/sealed*`, and formulas derived from them in `development/` and `runs/` | [GAMBA](https://github.com/DenuvoSoftwareSolutions/GAMBA) `experiments/datasets` (which collects the MBA-Flatten, NeuReduce, QSynth and Syntia sets) | 96691c0f1c7fd1be66bd11a6f2b60ce6865ce68c | GPL-3.0 (`licences/GAMBA.txt`) |
| `data/real_zlib.src` | [zlib](https://github.com/madler/zlib) | 3a4e51569cbdf19726935cd308e69d395d051935 | zlib (`licences/zlib.txt`) |
| `data/real_lz4.src` | [lz4](https://github.com/lz4/lz4) `lib` | b7952af8d23654a776a65745efa0f5f92216d7f9 | BSD-2-Clause (`licences/lz4.txt`) |
| `data/real_zstd.src` | [zstd](https://github.com/facebook/zstd) `lib` | 6735d686cc3ee2f1debd4f079964d4172c1cf826 | BSD-3-Clause (`licences/zstd.txt`) |

`data/real.src` joins the last three. Changes made: formulas were parsed, sampled and rewritten in prefix form by `prep.py` and `real.py`.
