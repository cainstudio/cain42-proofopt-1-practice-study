# PROOFOPT-1 result: practice made the engine worse on unfamiliar formulas

Sealed runs 15:29 to 15:55 UTC, scored 16 December 2026. **None of the six planned tests is supported.** Four predictions in the plan (T1, T2, T4, T6) were wrong.

Share of 432 unfamiliar QSynth formulas simplified at least as well as the tightened published answer, ten seeds:

| Version | Matched | Operations per formula, without practice |
|---|---|---|
| Blind search, 6,000,000 operations shared by all formulas (ENUM) | **92.9%** | 10,821 |
| Never practises, same total work (DIRECT) | 92.8% | 31,982 |
| Never practises, 40,000 per formula (DIRECTB) | 92.7% | 39,975 |
| Blind search, 300,000 shared (SMALLENUM) | 90.5% | 10,908 |
| Only operator frequencies from practice (COUNTS) | 88.9% | 10,806 |
| **Five generations of practice (G5)** | **87.9%** | 11,927 |
| Three generations (G3) | 87.6% | 11,937 |
| Same, always reading practice with the starting book (SAMEBOOK) | 87.6% | 11,900 |
| Practice with 300,000 operations (SMALL) | 87.0% | 13,257 |
| Starting book, no extra work (G0) | 83.6% | 11,179 |

| Planned test | Gain in points, 95% interval | Seeds in favour | Verdict |
|---|---|---|---|
| T1 practice v blind search | -5.07 [-7.82, -2.45] | 0 of 10 | Not supported; practice was worse |
| T2 practice v never practising | -4.98 [-7.85, -2.16] | 0 of 10 | Not supported; practice was worse |
| T3 reading with the improved book (recursion) | +0.28 [-0.26, +0.84] | 7 of 10 | Not supported; a gain of 3 points is ruled out |
| T4 more than operator frequencies | -1.09 [-3.69, +1.52] | 1 of 10 | Not supported; a gain of 3 points is ruled out |
| T5 generations 4 and 5 | +0.21 [-0.27, +0.69] | 5 of 10 | Not supported; a gain of 3 points is ruled out |
| T6 repaid within 15 formulas | -5.67 [-8.21, -3.20] | 0 of 10 | Not supported; practice was worse |

So there is no compounding here, and practice did not repay its cost: the plan's break-even figures (9.5 formulas by operations used, 41.8 by CPU time) compare cost only, and the practised version also solved fewer. On Syntia almost every version scores 99% to 100%, so that set separates nothing.

## What a shared library did do
Blind search with one shared library matched never practising (92.9% and 92.8%). Charging all 6,000,000 operations of building the library to QSynth's 500 formulas, it used about 22,800 operations per formula against 31,982, or 29% fewer. Sharing found parts saved work. Choosing them from practice is what hurt. This comparison was not a planned test.

## Why practice hurt (worked out after the result, so a lead and not a finding)
[why.txt](why.txt) splits the formulas. Published practice answers contain twice as many multiplications and NOTs as QSynth's (27% v 13%, 24% v 11%) and far fewer XORs and negations. The engine filled its library to match.

| Unfamiliar formulas | Number | Blind search | Practice | Difference |
|---|---|---|---|---|
| Two variables, with multiplication | 154 | 93.3% | 80.8% | -12.5 |
| Three variables, no multiplication | 60 | 87.7% | 94.2% | +6.5 |
| All others | 218 | | | between -4.1 and 0 |

Next hypothesis: keep part of the budget for blind search and let results decide how far to trust what was inherited. QSynth has now been seen, so that test needs other formulas.

## Checks
- No run failed or was repeated. All locked files still match their fingerprints.
- 100,040 answers, 2,040 of them different. None differed from its source on the engine's checker (350 inputs) or on the second scorer's own 700 inputs. That is testing, not proof.
- [rescore/](rescore/) is a second scorer, written and frozen before the sealed runs ended, and run before the study's own scorer. All six verdicts agree.
- Two differences between the scorers, neither of which changes a verdict. The engine counts `a+b` and `b+a` as one step when pricing a source, the checkers do not (13,542 rows; this matters only for an answer that fails, and none did). The second scorer counted 409 different functions instead of 410, because it compared them on only ten inputs and merged two that differ.
- Both scorers were written and run by AI agents (Claude). This is an internal study.

## Still running
Lean proofs of the seed 101 answers and the runs on real C code, both planned. They cannot change the verdicts above and will be added here.
