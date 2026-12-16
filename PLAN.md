# PROOFOPT-1 plan: can practice teach a program which formulas to invent next, and does that pay for itself?

Locked before any sealed expression was scored. The public commit that adds this file comes before the sealed runs.
**The strongest outside rival, GAMBA, was not run, so nothing here can show that this engine beats the best tool for these expressions.**
AGI: NOT ESTABLISHED. RSI: EXPERIMENTAL. LEVEL E: NOT ESTABLISHED. This is an internal study.

## Question
The engine simplifies 64-bit integer expressions that mix arithmetic and bitwise operators. It keeps a book of small functions with the shortest formula it has built for each. Blind search fills the book in order of size. Guided search reads practice expressions, notes which functions keep turning up in them, and combines those first.

1. Does guided search give better answers than blind search, and than never practising, at equal total work?
2. How few tasks repay the cost of practice?
3. Does repetition help, meaning each generation reads practice with the book it has built so far?

Claude designed this procedure and wrote the code. The running program finds the formulas. Neither is claimed to be new to science.

## Data
- **Practice:** 2,400 expressions from GAMBA's `mba_flatten` set. The engine reads only the expressions, never the published answers.
- **Development, used freely:** 300 more from the same set (near) and 300 from `neureduce` (far).
- **Sealed:** QSynth (500) and Syntia (320). Before this plan, programs read them only for format and overlap counts. No engine version has been run on them.
- **Overlap:** an expression overlaps if it computes the same function as a practice expression after renaming variables. Planned tests use only the rest: 432 of 500 in QSynth (410 different functions). Syntia has 140 of 320 (79 different functions) and is secondary.
- **Real code, secondary:** integer slices of zlib (26), lz4 (60) and zstd (196) after `clang -O3`. zlib and lz4 were used in development. No engine version has seen the zstd slices. libsodium was planned but its extraction failed, so it is dropped.

## Versions
Ten new seeds, 101 to 110. A seed sets the practice order and the random test values. Practice costs 6,000,000 operations and each test expression may use 20,000, unless the table says otherwise. One operation is one operator applied to a whole row of sample values, or one match test. Hash lookups, sorting and reading practice text are not counted, so CPU time and peak memory are recorded for every run.

| Version | What it does |
|---|---|
| G5 | five generations; each chooses what to combine by reading practice with its newest book |
| SAMEBOOK | the same, but always reads practice with the starting book |
| READALL | all practice work in one generation |
| G3 | stops after three generations (3.6 million operations) |
| COUNTS | practice supplies only how often each operator occurs |
| ENUM | blind search in order of size |
| DIRECT | never practises; the 6,000,000 operations are shared among the test expressions of each set, on top of their 20,000 |
| SMALL | G5 with only 300,000 operations of practice |
| SMALLENUM | blind search with the same 300,000 operations |
| DIRECTB | never practises; 40,000 operations for each test expression |
| G0 | starting book, no practice and no extra work |
| FROZEN, G1, HAND, PLAIN | first three seeds only: choice made once; one generation; a preference written by hand; no learned test order |

DIRECT gets the full 6,000,000 for each sealed set separately, which favours it. It also grows its own terms from each expression, which was its best form in development.

## Planned tests
Data: QSynth, functions absent from practice. Measure: the share of expressions whose answer costs no more than the tightened published answer, which is the published answer after `clang -O3`, or as published if that is shorter. Cost is the number of different operations in the expression.

| Test | Comparison | Question | Prediction |
|---|---|---|---|
| T1 | G5 - ENUM | better than blind search? | yes |
| T2 | G5 - DIRECT | better than never practising, at equal or less total work? | yes |
| T3 | G5 - SAMEBOOK | **does reading with the improved book help? (recursion test)** | no, or very small |
| T4 | G5 - COUNTS | more than operator frequencies? | yes |
| T5 | G5 - G3 | still improving after generation 3? | unsure |
| T6 | SMALL - DIRECTB | **is practice repaid within 15 tasks?** | yes |

**SUPPORTED** needs all three: a gain of at least 3 percentage points, a 95% interval above 0, and a Holm-corrected p below 0.05 over the six tests. If the whole interval is below 3 points, a useful gain is ruled out. Anything else is undecided. Intervals resample different functions (10,000 draws) and p values flip signs over functions (20,000 draws), averaging seeds first. Agreement between seeds is reported beside them.

**T6 in full.** SMALL spends 300,000 operations once. DIRECTB may spend 20,000 more than SMALL on every task. 300,000 / 20,000 = 15, so the two allowances are equal at 15 tasks and SMALL's is smaller from the 16th on, practice counted in full. Each task is solved separately, so the number of tasks in the file does not change an answer. 
*What T6 may be called.* SMALL's book is shared by every task, while DIRECTB shares nothing, so a blind book might also win. "Practice was repaid" may be said only if T6 is supported **and** the 95% interval for SMALL - SMALLENUM on the same expressions lies above 0. If T6 is supported without that, the result reads "a shared book was repaid".

*Break-even in work and CPU time.* Counted operations leave out reading, sorting and lookups, which mostly favours practice. So two more numbers stand beside the 15 in the headline:
- CPU break-even = SMALL's practice CPU time / (DIRECTB's CPU time per task - SMALL's CPU time per task), or "never" if the difference is zero or negative.
- The same sum with the operations actually used, because a search may stop before its limit.

Both use means over the ten seeds and all 820 expressions. The engine reports practice and test CPU time separately. Building the starting book is the same for every version and is left out. The operations used for practice and for every test expression are published with the raw answers.

**What may be claimed.** Compounding only if T3 and T5 are both supported. T5 compares different amounts of work, so alone it shows growth, not efficiency. No result here would show general intelligence or recursive self-improvement.

## What counts as equal
- An answer is **tested equal** if it agrees with its source on every tested 64-bit input. The engine tests 200. `check.py`, which does not use the engine's code, tests 350 more: 200 random and 150 built from edge values (0, 1, 2, -1, -2, the smallest and largest signed values, single-bit values, 62, 63, 64). The expressions contain no shift operator.
- An answer that fails either check is scored as its unchanged source and listed.
- A second session rescores the raw answers with its own code and inputs, and gives its verdicts before seeing ours. If its inputs break an answer that ours passed, the answer is scored as its source. The corrected score counts, and both scores are published.
- **Proved equal** is used only where Lean 4.37.0 accepts a proof for all 64-bit inputs with no axiom beyond propext, Classical.choice and Quot.sound. Lean tries every G5 answer of seed 101 on both sealed sets, 90 CPU seconds each, without a SAT solver. Unproved answers are listed. Proofs never change a score.

## Running and stopping
`final.sh` runs each version once per seed. Nothing is scored until all runs finish. A run that crashes is restarted from the beginning, at most three times, and logged. If a run still fails, that seed is dropped from the comparisons that need it and the result says so. There are no extra seeds and no early stop. The result is published whatever it shows.

## Secondary, no verdicts
Syntia; all expressions including overlaps; mean operations left; READALL, FROZEN, G1, HAND, PLAIN and G0; `clang -O3` alone; real code with seeds 101 to 103; CPU time and memory.

## Development results
These shaped the plan and are not evidence for it. Share matching the tightened published answer on new functions, mean over seeds.

| Version | Seeds | Near | Far |
|---|---|---|---|
| G5 | 3-6 | 71.3% | 89.9% |
| SAMEBOOK | 3-6 | 69.5% | 91.9% |
| READALL | 3-6 | 67.8% | 87.4% |
| Never practising, 40,000 per task | 3-6 | 21.3% | 34.5% |
| G5 with 300,000 practice operations | 7-8 | 44.7% | 75.0% |

Repetition gave +1.8 points near and -2.0 far, which is why T3 is predicted to fail. In development, 1 of 1,200 G5 answers on the near set failed the engine's own 200-input test and was replaced by its source.
