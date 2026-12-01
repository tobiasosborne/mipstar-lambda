# Brief 123 — REVIEWER round 1: claim C24 (the paper's PCP parameters under the repaired degree bound)

Template: `briefs/112-proof-reviewer-template.md` (read it and `briefs/106-proof-campaign-common.md`
in full first). Instantiation: claim **C24** (new row), round **1**, proof file
`proofs/C24-pcpparams-repaired.md`, output `verdicts/proof-C24-r1.md`. The prover's task was
`briefs/120-w3-pcpparams.md` (read it for scope; do NOT read `briefs/120-w3-pcpparams.last.md`).

Read: the C5 row of `claims/CLAIMS.md` (PROVED), `proofs/C5-ld-soundness.md`,
`verdicts/proof-C5-r1.md`, and the C19 row (PROVED; it also corrects the gt-10 tail signs).
Sources: `ground-truth/gt-10-answer-reduction.tex` (`def:pcpparams` around 1381–1417, padded
succinct decider 981–1129 and 1225–1247, `thm:pcp-decider` 1455, `fig:pcpverifier` 1585; known
typos: Def. `def:tseitin` writes `\formula(x,s)` for `\formula(x,w)`, Def.
`def:formula-arithmetization` writes `\F_q^{m'}` for `\F_q^{m}`), `gt-07-ldt.tex` (constants
`a,b`), `gt-03-prelim.tex` (Schwartz–Zippel 856).

This is a NEW row (no SKETCH exists); your verdict authorizes its full text (id C24) if PROMOTE.

Points that deserve particular scrutiny: the claim that the paper's tuple satisfies the
conservative bound for EVERY admissible input (check the quantifiers and the inequality chain
with explicit small and large parameters of your own); the two asserted completeness failures —
(1) the literal padding branches force `01` where the blank encoding requires `10` (compare with
C19's correction of gt-10:1054–1057 and 1123), (2) an allowed high-fan-out layout exceeds the
honest proof's degree budget even after the sign correction — reconstruct each as a concrete
instance; whether the amended construction actually proves perfect completeness and soundness,
and whether every complexity conclusion of `thm:pcp-decider` that depends on the tuple survives
with explicit constants (or is honestly marked as not established); dependence of all universal
constants. Since the amended construction changes the paper's verifier, say in its own section
whether the result still gives what answer reduction / compression needs, and whether the
project's code (read-only; e.g. `src/` pcp parameter code, DESIGN §4) uses the unamended tuple.
