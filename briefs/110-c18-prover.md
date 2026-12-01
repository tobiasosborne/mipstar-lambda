# Brief 110 — PROVER: claim C18 (description-level self-reference with size accounting)

You are the prover for claim **C18** of `claims/CLAIMS.md` in the repository
`/home/tobias/Projects/mipstar-lambda`. Read `briefs/106-proof-campaign-common.md` FIRST: it
holds the sources of authority, the hard limits (no test suite, no package load, no git), and
the exact contents required of a proof file. Then read `CLAUDE.md` and the C18 row of
`claims/CLAIMS.md` in full, and the C16 and C17 rows it depends on.

## Your deliverables (your lane; edit nothing else)

1. `proofs/C18-self-reference.md` — the complete proof, in the format of brief 106.
2. `briefs/110-c18-prover.last.md` — a short report: final statement proved, every delta against
   the sketch, every leaf CITED/ASSUMED, and anything you could not prove (with the precise
   gap). Keep it factual; do not grade your own confidence.

## Read

- `docs/analytic/parts/part2a.tex` §8 (311–873) for `L`, `Quote`, `Eval`, `Specialize`, the
  affine-hole discipline; §9 (874–1227) for the machine/term bridge; §10 (1228 to end of §10):
  Lemma `lem:smn` (1244), Theorem `thm:kleene-two` (1282, eq. 10.1), the Z combinator and
  `YCode` (1337–1380, eq. 10.2), Theorem `thm:ycode` (1381, eq. 10.3), the paper's diagonal
  program (1414–1511, eqs. 10.4–10.5), Theorem `thm:fixed-point-equivalence` (1512).
- Ground truth for the paper's `F(F,M,lambda,...)` diagonal / compression fixed point:
  `ground-truth/gt-12-compression.tex` (fig:compress, thm:compression and the halting fixed
  point); `gt-03-prelim.tex` sec:tms for the machine model.
- If `proofs/C16-l-semantics.md` or `proofs/C17-machine-term-bridge.md` exist, read them; C16
  and C17 are being proved separately. Rely on them only through their stated clauses and list
  them as dependencies.

## The task

Prove C18: the s-m-n transformer with its size bound and linear construction time; Kleene's
second recursion theorem with `|e_Q| <= a_K|q|+b_K`; `YCode` closes the single `self_code`
hole at constant runtime charge `c_Y=3` (check this constant against the CEK rules of §8 —
if the true charge differs, state and prove the true one); and the equivalence of the three
fixed-point presentations (`F(F,M,lambda,...)`, the Kleene fixed point,
`D_{M,lambda}=YCode(Psi_{M,lambda})`) as the same partial function, each of size
`O(|M|+log lambda+1)`. The row currently says "the extensional fixed-point value argument
stays CITED": determine what exactly that leaf is, whether it can be proved here, and if it
stays CITED, cite it exactly. Be precise about which notion of equality ("same partial
function" — on which inputs, with which fuel/cost relation) each clause asserts.

## Three things said plainly

- The sketched statement may be wrong in detail (an exponent, a constant, a missing
  hypothesis, a clause that does not follow). Your task is to find the TRUE statement and prove
  it, not to defend the sketch. If a clause cannot be proved, deliver the strongest statement
  you can prove and name the gap precisely; never bridge a gap with confident prose. A
  statement shown false, with a counterexample, is a valuable result.
- What downstream uses is sometimes weaker than the sketch. Where a weaker statement suffices
  for `Compress` and the stronger one resists proof, the weaker one is the right theorem; say
  which downstream use it serves.
- An independent reviewer will check every step, every quantifier and every constant, and try
  small concrete cases against each lemma. Write so each step can be checked alone, with all
  definitions quoted by file and line range.

When done, end with a one-paragraph summary of what is in the two files.
