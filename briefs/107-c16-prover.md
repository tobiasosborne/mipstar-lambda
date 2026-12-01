# Brief 107 — PROVER: claim C16 (semantics of L)

You are the prover for claim **C16** of `claims/CLAIMS.md` in the repository
`/home/tobias/Projects/mipstar-lambda`. Read `briefs/106-proof-campaign-common.md` FIRST: it
holds the sources of authority, the hard limits (no test suite, no package load, no git), and
the exact contents required of a proof file. Then read `CLAUDE.md` and the C16 row of
`claims/CLAIMS.md` in full.

## Your deliverables (your lane; edit nothing else)

1. `proofs/C16-l-semantics.md` — the complete proof, in the format of brief 106.
2. `briefs/107-c16-prover.last.md` — a short report: final statement proved, every delta against
   the sketch, every leaf CITED/ASSUMED, and anything you could not prove (with the precise
   gap). Keep it factual; do not grade your own confidence.

## Read

- `docs/analytic/parts/part2a.tex` §8, from line 311 to line 873: syntax and serialization
  (360–491), certificates (492–568), the CEK machine and fuel (569–710; eq. 8.2 at 625),
  Theorem `thm:l-determinism` (711), Theorem `thm:fuel-monotonicity` (739), Theorem
  `thm:quote-eval` (802, eq. 8.3), Lemma `lem:specialization` (828, eq. 8.4).
- `docs/DESIGN.md` §1.1 (lines 15–160, program and description sort) and
  `docs/definitions.md`, for any definition §8 leans on.
- The C16 row's implementation caveats (TB3/TB4) describe the code, not the math; they are
  not yours to prove, but they must remain true sentences in the eventual row.

## The task

Prove the four clauses of C16 for the language `L` exactly as §8 defines it: (i) the CEK
step relation is a function, so `eval_L(t,u;f)` is single-valued in {Value(v), OutOfFuel,
TypeError}; (ii) fuel monotonicity with exact cost preservation; (iii) the Quote/Eval equation
`Eval_L(Quote(t),u;f+h(d,u)) = eval_L(t,u;f)` with `d=ser(t)`, `h(d,u)=3+|d|+|enc(u)|`, the
left side using exactly `h(d,u)+c` — check this overhead constant against the actual CEK rules
and the cost of decoding/installing; if the true overhead differs (e.g. the delimiter's two
units, or a dependence on `u` you cannot match), state and prove the true one; (iv) the
specialization size law under the affine-hole discipline, together with capture-freedom. Pin
down exactly what "closed term", "argument tuple of the declared sorts", "uses exactly c
units", and the affine-hole discipline mean, quoting §8. The proof must cover every CEK rule
(case analysis on the configuration shape); list the rules with their line numbers.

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
