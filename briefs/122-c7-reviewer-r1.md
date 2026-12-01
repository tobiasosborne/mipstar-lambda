# Brief 122 — REVIEWER round 1: claim C7 restated (CL closure and level laws)

Template: `briefs/112-proof-reviewer-template.md` (read it and `briefs/106-proof-campaign-common.md`
in full first). Instantiation: claim **C7**, round **1**, proof file `proofs/C7-cl-closure.md`,
output `verdicts/proof-C7-r1.md`. The prover's task was `briefs/121-w4-c7.md` (read it for the
scope; do NOT read `briefs/121-w4-c7.last.md`, the prover's self-report).

Read: the C7, C4a, C4b, C11, C12, C13 rows of `claims/CLAIMS.md`. Sources:
`docs/analytic/parts/part2b.tex` §12.1–§12.4 (627–950); `ground-truth/gt-04-cl.tex` (CL
functions, distributions, samplers, levels); `gt-07-ldt.tex`; `gt-08-introspection.tex`;
`gt-10-answer-reduction.tex`; `gt-11-parallel-repetition.tex`; `gt-12-compression.tex`
(fig:compress and the level chain).

The C7 row as written ("an algebra 𝒬 of CL question distributions closed under Introspect,
PCPCompose, ×; low-degree PCPs fit because ...") is not a precise statement; the proof replaces it.
Your verdict decides what, if anything, is authorized: a PROVED row with the precise statement,
and/or a REFUTED row for any clause shown false. What is prose and not a theorem leaves the table:
say so explicitly.

Points that deserve particular scrutiny: the proof asserts that the AnswerReduce level law
`max(7, ℓ)` (used by the project; see C11's `answer_reduce_levels(5)=max(7,5)=7`) is wrong in
general and that the true bound is `max(ℓ,3)+2`, with an explicit seven-level input needing nine
stages — reconstruct this from gt-10's definitions yourself, and check what the PAPER states
(cite the line) versus what the project inferred; whether the chain 9→5→7→9 still closes; each
level law against the paper's lemma it cites (exact statement, line range); the claimed PCPP
separation (a four-constraint PCPP whose raw query distribution has no untyped CL presentation at
any level) — check the definition of CL presentation it negates and try to construct a
presentation; and whether "closed under Introspect/PCPCompose/×" is actually what the theorem
proves or something narrower. If the code's `max(7,·)` rule is wrong for some reachable input, say
so plainly in its own section (a finding about the code; name the file:line if you find it, read-only).
