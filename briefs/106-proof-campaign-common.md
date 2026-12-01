# Brief 106 — Common rules for the proof campaign (provers and reviewers)

Orchestrator: brief 105. This file is shared by every prover brief (107–111 and their repairs)
and every reviewer brief (112 onward). Repository: `/home/tobias/Projects/mipstar-lambda`.

## Context

The project implements, in Julia, the compression construction `Compress = Repeat ∘
AnswerReduce ∘ Introspect` of arXiv:2001.04383v3 ("MIP* = RE") on verifier *descriptions*,
written in a small lambda language `L`. The claims table `claims/CLAIMS.md` tracks every
mathematical statement with a status (PROVED, TESTED, SKETCH, CONJECTURE, REFUTED). Five rows
are SKETCH: a derivation is written but nobody has checked it. This campaign turns each into a
complete, checked proof, or into an honest account of what blocks it.

## Sources of authority

- `ground-truth/gt-*.tex`: verbatim slices of the paper's TeX source. They are the ONLY
  authority on the paper's construction. Do not work from memory of the paper; cite
  `gt-NN-*.tex` line ranges. Known typos in the source: Def. `def:tseitin` writes
  `\formula(x,s)` for `\formula(x,w)`; Def. `def:formula-arithmetization` writes
  `\F_q^{m'}` for `\F_q^{m}`. `ground-truth/nw19/` holds the NW19 Tseitin/arithmetization
  definitions.
- Single-source definitions of this project: `docs/analytic/parts/*.tex`, `docs/DESIGN.md`,
  `docs/definitions.md`. A proof quotes them with file and line range and never redefines.
  Where a definition is ambiguous or wrong, the proof says so in a visible **AMENDMENT** entry
  and proves the statement for the amended definition.
- House pattern for a structured proof: `toys/midpoint/PROOF.md` (hierarchical
  ⟨1⟩/⟨2⟩/⟨3⟩ ASSUME/PROVE steps). House pattern for a proof verdict:
  `verdicts/midpoint-r2.md`.

## Hard limits (the machine is in use by its owner)

- Do NOT run the test suite (`test/runtests.jl`), the mutation registry
  (`test/mutations/run.jl`), any timing run, or pdflatex. Do NOT load the Julia package.
- You may run a throwaway script of a few seconds (Python or Julia, no package load) in your
  own scratch directory under `/tmp` to sanity-check a small example. Nothing heavier.
- Do NOT run git (no add/commit/checkout/stash). The orchestrator commits.
- Edit only the files your brief names as your lane.

## What a proof file must contain (`proofs/CNN-<slug>.md`)

1. **Statement** with every quantifier explicit and every constant either given a value or
   proved to exist with the dependency structure stated ("universal" = independent of which
   inputs).
2. **Definitions used**, quoted with file and line range from the single sources or ground
   truth; **AMENDMENT** entries where needed.
3. **The proof**, complete, in the ASSUME/PROVE step style so a reviewer can check each step
   alone. "Routine", "standard" or "as in the textbook" is acceptable only for a named
   classical theorem cited with its exact statement and a reference, or for a ground-truth
   label with its line range. Anything specific to `L`, to this project's constructions, or to
   its constants is proved in the file.
4. **Leaf inventory**: every step that is CITED (and to what) or ASSUMED, in one list.
5. **Delta against the sketch**: every place where the proved statement differs from the
   SKETCH row in `claims/CLAIMS.md` or from the tex (changed constant, added hypothesis,
   dropped clause).

## Reviewer severity scale (mechanical)

- **MAJOR**: the statement is false or stronger than what is proved; a step does not follow
  and repairing it changes the statement, a constant, or the structure of the proof; a leaf is
  cited to something that does not say what is claimed.
- **MINOR (a nit)**: correct in substance and locally repairable without changing the
  statement or the proof's structure: a typo, an unclear step whose justification the reviewer
  can supply, a missing line range, a loose but valid bound.

Verdict final line exactly one of `VERDICT: PASS`, `VERDICT: PASS-WITH-NITS(<ids>)`,
`VERDICT: FAIL(<ids>)`. Any MAJOR → FAIL. Only MINOR → PASS-WITH-NITS, which still carries the
authorized row. At most two review rounds per claim; there is no third round.
