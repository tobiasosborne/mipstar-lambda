# Verdict analytic-doc-proofs-r2 — the analytic document against the claims table (brief 132, round 2, adjudication)

Reviewer: independent, round 2 (last round). Inputs: `verdicts/analytic-doc-proofs-r1.md`
(FAIL(AD-r1-1), MINOR AD-r1-2..7); section "Repair r1" of `briefs/129-w5b-analytic-doc-s8-s11.last.md`
(only that section read); `docs/analytic/parts/part2a.tex`, `part2b.tex`,
`figs/fig-resource-dictionary.tex` at the repair locations and around them; `claims/CLAIMS.md`
rows C16–C21; `proofs/C17-machine-term-bridge.md` ⟨1⟩5 ⟨2⟩2 (lines 99–101) and ⟨2⟩3 (line 103–107).
No tex edited, no git, no Julia. Round-1 passes were not reopened; no new error found in them.

## 1. Build

`cd docs/analytic && pdflatex -interaction=nonstopmode -halt-on-error analytic-underpinnings.tex`, twice.

- Exit 0 on both passes. `Output written on analytic-underpinnings.pdf (105 pages, 1590238 bytes)`.
- **0 undefined references or citations**, no Rerun request (the only "Rerun" in the log is the
  `rerunfilecheck` package banner), 0 overfull boxes.
- One cosmetic warning, unchanged from round 1: `LaTeX Font Warning: Font shape 'T1/zi4/m/it' undefined`.

## 2. Round-1 objections

**AD-r1-1 (MAJOR) — discharged.** part2a.tex:1262–1276 now reads: item 2 bounds *one* direct trial;
"if every direct call of a total decider term `t` at index `n` returns within fuel `f_D(n)`, the
doubling literal-code driver (trial budgets 1,2,4,…) is a decider in the paper's sense with
`Time_D(n) <= 3C'4^16(|t|+f_D(n)+1)^17` (9.4) for the fixed `C' >= C_L` of C17 ⟨1⟩5, ⟨2⟩2: with
`B=max(1,|t|,f_D(n))` there are at most `2B+1` trials, each, with its reset and the loader, of cost at
most `C'(4B)^16`. An exponent-16 total bound with the constant `C_L` is not claimed."

Checked against `proofs/C17-machine-term-bridge.md`:99–101. The proof's driver tries `1,2,4,…`, uses C16
monotonicity, resets heads between trials, and concludes "at most `2B+1<=3B` trials, `|t|+2B+1<=4B`,
every trial including its reset takes at most `C'(4B)^16` for a fixed `C'>=C_L` (… enlarging for the
initial loader). Total time is at most `3C'4^16 B^17`." Constant `3C'4^16`, exponent 17 and the role
of `C'` versus `C_L` match. The proof's `B` is `n^λ` (with `|t|<=λ<=B` and final trial fuel `<=2B`).
The tex's `B=max(1,|t|,f_D(n))` re-parameterizes it. The arithmetic only uses `|t|<=B` and
"final trial fuel `<=2f_D(n)<=2B`" (first power of two at or above the least sufficient fuel, which is
`<=f_D(n)` by the hypothesis and monotonicity). So it carries over verbatim. Then
`B^17 <= (|t|+f_D(n)+1)^17` gives (9.4). It also holds at `n=1`, which the proof covers ("a growing
trial eventually succeeds at `n=1`"). "Total decider term" carries the row's totality premise (a
declared-sort value, so not TypeError), which monotonicity needs. The statement is no stronger than
⟨2⟩2 proves.

The C17 row of `claims/CLAIMS.md` states only the per-trial bound and the rescaling `A`. (9.4) is the
intermediate bound of the cited proof step, cited by step. That is a pointer to proved content, not an
over-claim. The ⟨2⟩3 value of `A` (`17+⌈log2(3C'4^16)⌉`, proof line 107) is built on exactly this bound.

Matching changes, all consistent:
- Dictionary cell part2a.tex:1336–1340: per-trial `C_L(|D_L|+f+1)^16` at budget `f`, plus (9.4) with the
  doubling driver.
- `figs/fig-resource-dictionary.tex:28`: the same `3C'4^16(|D_L|+f_D(n)+1)^17` (the phase-B `^16` is gone).
- Caption part2a.tex:1322: "exponent 16 per direct trial and 17 for the doubling driver".

`grep` over `parts/` and `figs/` for `f_D`, `C_L(|t|`, `C_L(|D` and `decider-term-time` finds no other
statement of a total `Time_D` bound with `C_L` and exponent 16. part2a.tex:1395 (Thm 9.5 outline) bounds
*each trial* by `C_L(|t|+f+1)^16`, which is correct.

**AD-r1-2 — discharged.** part2a.tex:909 reads "`C16` A--C".

**AD-r1-3 — discharged.** part2a.tex:1709–1713: "Code remark: in the Julia byte codec Fix serialises as
… 5 bytes; this is a fact about the implementation, not the analytic `c_fix=9` bits of
Definition `def:l-complete` and Theorem `thm:ycode`." Both labels resolve (part2a.tex:917, 1582).

**AD-r1-4 — discharged.** part2a.tex:1726–1732 adds that the adjudication concerns `DESIGN.md` §1.1 and
the Julia `Compressor` only. It says the analytic term (10.4) keeps `ans` and `F_C`, whose size
Thm `thm:fixed-point-equivalence` (C18(4), label at 1764) counts, unbounded over all sufficient `F_C`
literals. It says that term is not total at `n=1` (C22b) and that the total diagonal is
Thm `thm:total-diagonal`. These match the C18(4) and C22b rows. The preceding sentences ("no separate
`F_C` budget is needed …", "in lockstep") are now explicitly scoped to the code and DESIGN.md.

**AD-r1-5 — discharged.** part2b.tex:243, caption of `fig:miniature`, now ends "(Schematic: in the
proved construction the rows are those of the single-head simulator `U`,
Lemma `lem:transition-window`, not CEK configurations.)". This matches C19 ("physical run of `U`, not
the CEK trace").

**AD-r1-6 — discharged.** part2a.tex:1832–1836, Thm `thm:total-diagonal` (iii), now gives the C21 row's
counterexample verbatim in substance: a constructor altered only at `λ=1` on inputs with `|V|>1` has
constant fixed points `i_0,i_1`, with a pointer to `proofs/C21-fixed-point-presentations.md`.

**AD-r1-7 — discharged.** part2a.tex:1191–1194, Thm `thm:tm-to-l`: the input is supplied in the packed
single `List(Bytes)` rail block of Def. `def:l-complete`, `|enc|=2X+2k` (C20). For a decider, the five
components still initialize five zippers. This matches the C17 instantiation row.

## 3. Other changed text

I read around every repair pointer (part2a 900–915, 1180–1345, 1385–1400, 1700–1740, 1815–1845;
part2b 236–250; fig-resource-dictionary 15–40). There is no new discrepancy with C16–C25 and no
stale constant. Status chips at the repaired theorems are unchanged and current (C17/C20 PROVED at
`thm:l-to-tm`, C18 PROVED at 1764, C21 PROVED at 1808, C19 PROVED at part2b:47).

## 4. Objections

None.

VERDICT: PASS
