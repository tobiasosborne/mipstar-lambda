# Brief 118 — PROVER: complete specification of L and its realization (claim C20) (brief 105 Extension, W1)

You are a prover in the repository `/home/tobias/Projects/mipstar-lambda`. Read
`briefs/106-proof-campaign-common.md` FIRST (sources of authority, hard limits — no test suite,
no package load, no git; pdflatex also not yours — and the required contents of a proof file),
then `briefs/105-proof-campaign-orchestrator.md` section "Extension, 2026-12-01" (the goal you
serve), then `claims/CLAIMS.md` rows C16, C17, C18, C19 in full.

## Your deliverables (your lane; edit nothing else)

- `proofs/C20-L-specification.md` — the COMPLETE specification of `L` as a definition
  document (no theorems except well-definedness/consistency): syntax, codec, every CEK rule
  including the rules §8 omits, every tariff, the primitive registry with each primitive's
  semantics AND charge, the external encoding of inputs and results, the literal-code loader,
  the verifier entry (direct application on separately supplied arguments). Write this file
  FIRST and early, since other workers will read it.
- `proofs/C20-L-realization.md` — the realization theorem and its proof.
- `briefs/118-w1-L-spec-realization.last.md` — a short factual report: what is proved, deltas, every leaf
  CITED/ASSUMED, and every gap with its precise location. Do not grade your own confidence.

## The task

Today the accepted proofs rest on hypotheses that are really one gap — §8–§9 of the analytic
document do not fully specify `L`:

- C16 (PROVED) holds for any completion satisfying its conventions A–C
  (`proofs/C16-l-semantics.md`, Statement and Amendments A–C).
- C18 (PROVED, narrowed) assumes its Amendments A and B (`proofs/C18-self-reference.md`):
  Fix unfolding interface, executable self sites, ground observations; guard-only If, the scope
  of `n` in `FuelBound`.
- C17 (PROVED, amended) is conditional on interfaces M (interpreter/tariffs), R (every reachable
  primitive realized by a bounded-record microprogram with at most `r` instructions per charge
  unit, adjacent-only input access, explicit acyclic outputs), H (literal-code loader), V
  (direct verifier entry, value-producing totality) — `proofs/C17-machine-term-bridge.md` and
  `verdicts/proof-C17-r1.md`. Its reviewer found that the project's `halts_within`, charged
  `1+steps` (`docs/DESIGN.md:69–70`), VIOLATES R (each simulated step needs about `|M|` work).
- C19 (being promoted) assumes hypothesis P: a polynomial time bound for the external evaluator,
  supplied by C17 clause (2) under R (`proofs/C19-cook-levin-L.md`, `verdicts/proof-C19-r1.md`).
  C19's reviewer also found that the sketch's unconditional existence fails for some C16
  completions (an adversarial `FuelBound` charge).

Do this:
1. Fix ONE complete specification of `L`, adopting the conventions the accepted proofs already
   use (C16 A–C with one fixed choice where they allow several, C18 A–B, C17's M, C19's needs),
   and choosing tariffs so that R holds: in particular re-tariff `halts_within` (and any other
   primitive whose work is not bounded by a constant times its charge, e.g. `FuelBound`, Specialize,
   dynamic code, sort tests, string/bit operations) so that work per charge unit is bounded. Where
   your choice departs from the current analytic text or from DESIGN §1.1 / the code
   (`src/ir/programs.jl`, read-only), list each departure explicitly — a re-tariff of a primitive
   the code implements differently is a finding about the code, not something you fix.
2. Prove claim **C20**: for this specification there is a fixed paper machine (the paper's TM model,
   `ground-truth/gt-03-prelim.tex` from line 37) realizing every primitive and the evaluator within a
   stated polynomial bound, such that M, R, H and V (C17) and P (C19, with an explicit exponent) all
   HOLD as proved facts, and C16's conventions A–C and C18's Amendments A–B are satisfied by
   definition. You may reuse C17's proof structure; what C17 assumed you must prove for the
   concrete registry.
3. For each of C16, C17, C18, C19 state the one-line change that makes its proof cite C20 instead of
   its hypothesis (do NOT edit those proof files; list the changes in your report, with exact
   locations), and the resulting hypothesis-free statement of each row.
4. Value-producing totality (V) is a property of particular verifiers, not of the language: state
   precisely which totality obligation remains an input hypothesis of the verifier theorem (that is
   legitimate) and which part is about the language (must be proved).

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
