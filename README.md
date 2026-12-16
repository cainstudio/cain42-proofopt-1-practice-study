# PROOFOPT-1: does practice pay for itself when simplifying integer formulas?

**Result: no. On unfamiliar formulas, five generations of practice scored 5 points below blind search with the same work (87.9% against 92.9%), and repeating the cycle added nothing. None of the six planned tests is supported.** See [results/](results/README.md) for the numbers, the checks and the likely reason.

A program simplifies 64-bit formulas that mix arithmetic and bitwise operators. It first practises on other formulas, notes which small functions keep turning up, and uses them to decide what to build next. This study asks whether that beats blind search and never practising, how few tasks repay the practice (in operations and in CPU time), and whether repeating the cycle helps.

- [PLAN.md](PLAN.md): questions, six planned tests, pass marks and predictions
- `opt.cpp`: the engine. `final.sh`: the sealed runs. `check.py`, `analyze.py`, `score.sh`: the scoring
- `prove.py`, `prove_all.py`, `lean/`: proofs that an answer equals its source for every 64-bit input
- `development/`: the runs behind the development table in the plan
- [results/](results/README.md): the outcome. `runs/sealed/`: every raw answer
- `FREEZE.sha256`: fingerprints of everything locked

## Limits
- GAMBA, the strongest outside tool for these formulas, was not run.
- This is an internal study. Claude designed the procedure and wrote the code; the program finds the formulas.
- AGI: NOT ESTABLISHED. RSI: EXPERIMENTAL. LEVEL E: NOT ESTABLISHED.

## Run it
`./prepare.sh` builds the engine and recreates the data from GAMBA's public repository. It needs git, g++, Python 3 and an x86-64 processor. Then run `./final.sh runs/mine sealed 101`.

## Licences
Code and text: MIT (`LICENSE`). Files in `data/`, and the source and answer formulas in `development/` and `runs/`, come from other projects and keep their licences: see [THIRD_PARTY.md](THIRD_PARTY.md).
