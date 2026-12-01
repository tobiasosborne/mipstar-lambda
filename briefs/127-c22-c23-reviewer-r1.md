# Brief 127 — REVIEWER round 1: claims C22 (refuted sketch clauses) and C23 (external fuel sufficiency)

Template: `briefs/112-proof-reviewer-template.md` (read it and `briefs/106-proof-campaign-common.md`
in full first). Instantiation: claims **C22** and **C23** (new rows), round **1**, proof files
`proofs/C22-refuted-sketch-clauses.md` and `proofs/C23-external-fuel-sufficiency.md`, output
`verdicts/proof-C22-C23-r1.md` (one verdict file, separate decisions, separate AUTHORIZED rows;
final line covers both, e.g. `VERDICT: PASS-WITH-NITS(...)` only if neither has a MAJOR). The prover's
task was `briefs/119-w2-remainders.md` tasks 2–3 (read it; do NOT read `briefs/119-w2-remainders.last.md`).

C22 should be a REFUTED row (or several) listing each refuted sketch clause with a complete
counterexample: C17's quoted-call λ-preservation, §10's `thm:fixed-point-equivalence` / the n=1 cap,
C19's multi-track window lemma (distant second head) and unconditional existence (diagonalized
auxiliary tariff), C18's literal-argument (10.3) for non-lambda heads. Check each counterexample
independently against the definitions (`docs/analytic/parts/part2a.tex` §8–§10, `part2b.tex` §11,
the C16–C19 rows/proofs/verdicts), and that each names a correct true replacement row. If you
authorize, give the rows exactly; one REFUTED row per refuted clause is preferred, ids C22a, C22b, ...

C23 bridges C19 to answer reduction: an explicit external budget (`F = 28 + sigma + 11T` claimed) at
which the external experiment decides exactly the verifier's predicate on the inputs answer reduction
queries, with gt-10's original answer interface kept and an explicit padded size function. Check the
tariff arithmetic yourself on small cases, the claim that no computable uniform index-one budget
follows from direct λ-boundedness alone (and what the row therefore must assume at n=1), and
against `ground-truth/gt-10-answer-reduction.tex` (succinct decider interface 200–272, 948–1129,
1225–1247; `thm:pcp-decider` 1455; known typos: `def:tseitin` writes `\formula(x,s)` for
`\formula(x,w)`, `def:formula-arithmetization` writes `\F_q^{m'}` for `\F_q^{m}`) whether it gives
what answer reduction needs. Both files cite C20 (`proofs/C20-*.md`, under review in parallel): rely
on it only through its stated clauses and say so in the rows.
