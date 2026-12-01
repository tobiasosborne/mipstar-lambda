# Brief 111 — PROVER: claim C19 (Cook–Levin for L-descriptions)

You are the prover for claim **C19** of `claims/CLAIMS.md` in the repository
`/home/tobias/Projects/mipstar-lambda`. Read `briefs/106-proof-campaign-common.md` FIRST: it
holds the sources of authority, the hard limits (no test suite, no package load, no git), and
the exact contents required of a proof file. Then read the C19 row of
`claims/CLAIMS.md` in full, and the C16 and C17 rows it depends on.

## Your deliverables (your lane; edit nothing else)

1. `proofs/C19-cook-levin-L.md` — the complete proof, in the format of brief 106.
2. `briefs/111-c19-prover.last.md` — a short report: final statement proved, every delta against
   the sketch, every leaf CITED/ASSUMED, and anything you could not prove (with the precise
   gap). Keep it factual; do not grade your own confidence.

## Read

- `docs/analytic/parts/part2b.tex` §11 (lines 1–280): the local encoding of bounded
  evaluation (11–91), Lemma `Transition-window lemma` (42), the succinct 3SAT circuit (92),
  Theorem `Succinct Cook–Levin for L` (107), shared 3SAT data to decoupled 5SAT (201–280).
- `docs/analytic/parts/part2a.tex` §8 (311–873) for `L`, the CEK machine, `Quote`, `Eval_L`,
  fuel; §9 (874–1227) for the machine/term bridge.
- Ground truth: `ground-truth/gt-10-answer-reduction.tex` for the paper's succinct
  Cook–Levin / succinct 5SAT definitions and the decoupled form the answer reduction consumes
  (find and quote them with line ranges), and `gt-03-prelim.tex` sec:tms. Known typos in gt-10: Def. `def:tseitin` writes `\formula(x,s)` for `\formula(x,w)`;
  Def. `def:formula-arithmetization` writes `\F_q^{m'}` for `\F_q^{m}`.
- If `proofs/C16-l-semantics.md` or `proofs/C17-machine-term-bridge.md` exist, read them; rely
  on C16/C17 only through their stated clauses and list them as dependencies.

## The task

Prove C19: there are a finite alphabet `Gamma_L`, a fixed track count `r_0` and a Boolean
window function `omega` such that two consecutive rows of a bounded `L` trace are successive
iff they agree with `omega` at every radius-one window and have valid endmarkers and one head
marker per track; and an algorithm which on `(t,n,F,Q,sigma,x,y)` with `|t|<=sigma`,
`|x|,|y|<=Q` outputs a circuit of index width `O(log F + log sigma)` and size/construction time
`poly(log n, log F, Q, sigma)` deciding membership of an indexed signed clause in a 3CNF `Phi`
that is satisfiable with the prescribed input bits iff `Eval_L(Quote(t),(n,x,y,a,b);F)`
accepts, with `2F` reserved bits per answer block; and the decoupled five-block form (each
3SAT clause's first/second/third literal in `u_3,u_4,u_5` with equality gadgets) with the same
size bound. You must actually construct `Gamma_L`, `r_0` and `omega` (or a precise enough
description that the window lemma's "iff" is checkable in both directions — in particular,
that a radius-one window suffices for a CEK step whose configuration may change non-locally:
environment lookup, closure capture, the delimiter; if radius one is false for the natural
encoding, say so and prove the statement for the encoding that works, e.g. a different radius
or a trace of micro-steps). Check whether the claimed size bound is honest: `poly(... sigma)`
vs the dependence on `n` (only `log n`?) and on `F`. State exactly which notion of "accepts"
(value encoding, the answer-block convention `a,b`) the equivalence uses.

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
