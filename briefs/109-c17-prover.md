# Brief 109 — PROVER: claim C17 (costed machine/term bridge)

You are the prover for claim **C17** of `claims/CLAIMS.md` in the repository
`/home/tobias/Projects/mipstar-lambda`. Read `briefs/106-proof-campaign-common.md` FIRST: it
holds the sources of authority, the hard limits (no test suite, no package load, no git), and
the exact contents required of a proof file. Then read `CLAUDE.md` and the C17 row of
`claims/CLAIMS.md` in full, and the C16 row it depends on.

## Your deliverables (your lane; edit nothing else)

1. `proofs/C17-machine-term-bridge.md` — the complete proof, in the format of brief 106.
2. `briefs/109-c17-prover.last.md` — a short report: final statement proved, every delta against
   the sketch, every leaf CITED/ASSUMED, and anything you could not prove (with the precise
   gap). Keep it factual; do not grade your own confidence.

## Read

- The paper's Turing-machine model: `ground-truth/gt-03-prelim.tex` sec:tms (from line 37) —
  quote exactly what a k-input machine, its description length `|M|`, and its time are.
- `docs/analytic/parts/part2a.tex` §8 (311–873) for `L` and its CEK cost model (you rely on
  C16; another prover is proving C16 in parallel in `proofs/C16-l-semantics.md`, which may or
  may not exist yet — if it exists, read it; either way, cite C16's clauses by their sketched
  statements in the row and mark them as the dependency), and §9 (874–1227): Theorem
  `thm:tm-to-l` (947, eq. 9.1–9.2), Theorem `thm:l-to-tm` (1032, eq. 9.3–9.4), the resource
  dictionary (1111), Theorem `thm:lambda-preservation` (1170).
- `docs/DESIGN.md` §1.1 (15–160) and `docs/definitions.md` for λ-bounded verifiers.

## The task

Prove the three theorems of §9 with explicit universal constants: (a) every k-input
paper machine `M` compiles to a closed `L` term of size `<= a_0|M|+b_0` agreeing with `M` on
every input and terminating within fuel `c_0(|M|+k+1) T (T+|x|)` when `M` halts in `T` steps;
(b) one three-input machine `U_L` of description length `b_U=O(1)` evaluates `L`:
`TIME_{U_L}(d,u,f) <= C_L(|d|+|u|+f+1)^e` for a FIXED exponent `e`, hardwires to
`|(U_L)_t| <= a_U|t|+b_U`, and with lazy input handles is suffix-independent
`C_L(|t|+f+1)^e`; (c) a universal integer `A>=1` maps λ-bounded verifiers to `A λ`-bounded ones
in both directions (quote the definition of λ-bounded you use). The row claims `e=8` and says
the derivation gives `2 max{4, 1+max_p e_p}`; ONLY the existence of some fixed `e` is used
downstream, so if `8` (or the formula) resists a complete proof, prove existence of a fixed `e`
with an explicit (possibly larger) value and say so in the delta. Every constant must be
shown independent of `M`, `t`, inputs and fuel. Where the derivation needs a concrete
implementation of `U_L` (tape layout, heap encoding, cost of a CEK step on a TM), give enough
of it that each per-step bound is checkable; do not hand-wave "polynomial overhead".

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
