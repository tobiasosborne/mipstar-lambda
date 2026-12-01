# Brief 126 — REVIEWER round 1: claim C21 (fixed-point presentations; C18's remainder)

Template: `briefs/112-proof-reviewer-template.md` (read it and `briefs/106-proof-campaign-common.md`
in full first). Instantiation: claim **C21** (new row), round **1**, proof file
`proofs/C21-fixed-point-presentations.md`, output `verdicts/proof-C21-r1.md`. The prover's task
was `briefs/119-w2-remainders.md` task 1 (read it for scope; do NOT read `briefs/119-w2-remainders.last.md`).

Context: C18 is PROVED narrowed (`claims/CLAIMS.md` C18 row, `proofs/C18-self-reference.md`,
`verdicts/proof-C18-r1.md`): the three-way equivalence of `thm:fixed-point-equivalence`
(`docs/analytic/parts/part2a.tex` 1512) is not claimed; the term `D_{M,lambda}=YCode(Psi_{M,lambda})`
fails at `n=1` (inner budget `FuelBound(1,lambda)=1`). C21 claims a corrected diagonal that is total
at every index, satisfies its own-code equation and `lem:dhalt-values`
(`ground-truth/gt-12-compression.tex:502–535`), and derives the halting-game conclusion. It cites C20
(`proofs/C20-L-specification.md`, `proofs/C20-L-realization.md`, under review in parallel — rely on
it only through its stated clauses and say so), C16–C19 rows, and gt-03/04/05/12.

Points that deserve particular scrutiny: totality at `n=1` of the corrected construction (count the
units yourself); the own-code equation; each clause of `lem:dhalt-values` and of the halting
conclusion (`thm:halting`, gt-12:642–717) — what premises (λ-boundedness for the corrected
diagonal, `lem:lambda`, `thm:compression`) are proved vs cited vs assumed, and whether any
"parameter choice" step is a hidden hypothesis; whether the replacement still gives what gt-12's
compression/halting argument needs (one diagonal fed its own description) — state this in one
sentence in its own section. Also, in its own section, check the CODE FINDING the proof states:
that the Julia halting decider's non-halting branch cannot return a bit at `n=1` (inner budget 1;
closure creation and beta cost one each). Verify it by reading `src/compress/fixed_point.jl`,
`src/compress.jl`, `src/ir/programs.jl` (read-only; cite file:line), and say plainly whether it is
true.
