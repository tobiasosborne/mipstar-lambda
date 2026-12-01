# Brief 119 — PROVER: every remainder split off in review (claims C21–C23) (brief 105 Extension, W2)

You are a prover in the repository `/home/tobias/Projects/mipstar-lambda`. Read
`briefs/106-proof-campaign-common.md` FIRST (sources of authority, hard limits — no test suite,
no package load, no git; pdflatex also not yours — and the required contents of a proof file),
then `briefs/105-proof-campaign-orchestrator.md` section "Extension, 2026-12-01" (the goal you
serve), then `claims/CLAIMS.md` rows C17, C18, C19 (and their verdicts `verdicts/proof-C17-r1.md`, `verdicts/proof-C18-r1.md`, `verdicts/proof-C19-r1.md`) in full.

## Your deliverables (your lane; edit nothing else)

- `proofs/C21-fixed-point-presentations.md` — C18's remainder (task 1).
- `proofs/C22-refuted-sketch-clauses.md` — the refuted sketch clauses, each as a precise
  REFUTED statement with a complete counterexample proof (task 2).
- `proofs/C23-external-fuel-sufficiency.md` — the C19 → answer-reduction bridge (task 3).
- `briefs/119-w2-remainders.last.md` — a short factual report: what is proved, deltas, every leaf
  CITED/ASSUMED, and every gap with its precise location. Do not grade your own confidence.

## The task

Review split several remainders off the accepted rows. Settle each.

1. **C18's fixed-point presentations** (`docs/analytic/parts/part2a.tex` §10, Theorem
   `thm:fixed-point-equivalence` at 1512; `proofs/C18-self-reference.md`; `verdicts/proof-C18-r1.md`).
   The reviewer confirmed: at `n=1`, `FuelBound(1,lambda)=1` so the term `D_{M,lambda}=YCode(Psi_{M,lambda})`
   returns no bit, while the paper's decider does (gt-05 def:lambda exempts `n=1` from the time
   bound, `ground-truth/gt-05-games-normalform.tex:612–654`); and even with repaired budgets, the three
   presentations (paper diagonal `e_F`, Kleene diagonal `e_K`, `D_{M,lambda}`) pass DIFFERENT
   descriptions to the description-sensitive `Compress`, so pointwise agreement is unproved.
   Decide what is TRUE: (a) give a corrected term (e.g. a budget `max(n,2)^lambda` or a budget that
   is sufficient at `n=1`, or a case split at `n=1`) and prove it is total at `n=1` and satisfies its
   own-code equation and gt-12's `lem:dhalt-values` (`ground-truth/gt-12-compression.tex:502–535`);
   (b) for the equivalence: either prove a precise true statement (e.g. agreement on the value of the
   halting game, or agreement whenever `Compress` is applied to descriptions with equal semantics if
   that is what `Compress` satisfies — check gt-12), or REFUTE pointwise equivalence with an explicit
   instance (a concrete description-sensitive compressor permitted by the definitions, and two
   fixed points whose deciders differ on a concrete input). State, in one sentence, whether the true
   replacement gives what gt-12's compression/halting argument needs (it uses one diagonal fed its own
   description). Then check the CODE, read-only: does the term the implementation actually uses
   (`src/ir/programs.jl` `FuelBound`, `src/compress/fixed_point.jl`, DESIGN §1.1 lines 63, 120–130,
   `docs/definitions.md:225`) fail at `n=1` in the same way? Say so plainly, with file:line.
2. **Refuted sketch clauses**, one precise REFUTED statement each, with the counterexample proved
   in full (you may reuse the accepted proofs' counterexamples, re-deriving them; do not merely cite):
   (i) C17's λ-preservation with fuel measured by the quoted packed call (9.2) over all decider inputs
   (`verdicts/proof-C17-r1.md` "Required answer 1"); (ii) §10's `thm:fixed-point-equivalence` as
   stated (if task 1 confirms it false); (iii) C19's multi-track window lemma over the CEK trace with
   separate control (distant second head) and C19's unconditional existence for every C16 completion
   (`verdicts/proof-C19-r1.md`); (iv) C18's literal-argument (10.3) for non-lambda heads, if it is a
   sketched clause (`verdicts/proof-C18-r1.md`). For each, give the true replacement and where it is
   PROVED (row id).
3. **C19 → answer reduction.** C19's reviewer noted (`verdicts/proof-C19-r1.md`, section "What answer
   reduction (gt-10) needs") that gt-10's predicate is "D accepts in time T" for a total decider while
   C19's is the fuel-`F` external experiment, and that they agree only when `F` is sufficient for the
   external call including its front-end charge `h=3+|d|+|enc(u)|`. Prove the bridge: for an
   `L`-verifier that is λ-bounded in the direct reading of C17 clause (3), give an explicit `F`
   (e.g. direct fuel plus `h`, using C16 clause 3) such that the external experiment at fuel `F`
   decides exactly the verifier's predicate on the inputs answer reduction queries, and show `F`
   keeps C19's size bound polynomial in the parameters gt-10 requires (`log F` polynomial in
   `log n`, λ, input lengths). Also state the explicit size function `s` gt-10 requires
   (gt-10:269–271, 1013–1031, 1227–1245) if C19's file still lacks it.

Another prover (brief 118) is writing `proofs/C20-L-specification.md`, the completed definition of
`L`; if it exists when you need a convention, read it and cite it; otherwise cite the conventions of
the accepted proofs.

## Rules said plainly

- Find the TRUE statement and prove it; a counterexample is a valuable result. If a clause
  cannot be proved, deliver the strongest statement you can prove and name the gap precisely.
  Never bridge a gap with confident prose.
- The goal of this extension is that no PROVED row rests on a hypothesis other than (i) a
  definition that is (or will be) stated in the analytic document, (ii) an input hypothesis of
  the theorem (the objects it quantifies over), or (iii) a theorem of the paper cited by
  ground-truth label and line range. An "interface hypothesis" is an unproved lemma: it must
  become a definition plus a proved fact.
- An independent reviewer will check every step and constant and try small cases. Write each
  step so it can be checked alone, all definitions quoted by file and line range.

When done, end with a one-paragraph summary of what is in your files.
