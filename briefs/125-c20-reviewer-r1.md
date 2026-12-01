# Brief 125 — REVIEWER round 1: claim C20 (complete specification of `L` and its realization)

Template: `briefs/112-proof-reviewer-template.md` (read it and `briefs/106-proof-campaign-common.md`
in full first). Instantiation: claim **C20** (new row), round **1**, proof files
`proofs/C20-L-specification.md` (the definition) and `proofs/C20-L-realization.md` (the theorem),
output `verdicts/proof-C20-r1.md`. The prover's task was `briefs/118-w1-L-spec-realization.md`
(read it for scope; do NOT read `briefs/118-w1-L-spec-realization.last.md`).

Context: the goal (brief 105 "Extension, 2026-12-01", read it) is that no PROVED row rests on an
unproved interface hypothesis. C16 assumed conventions A–C (`proofs/C16-l-semantics.md`), C18
Amendments A–B (`proofs/C18-self-reference.md`), C17 interfaces M, R, H, V
(`proofs/C17-machine-term-bridge.md`, `verdicts/proof-C17-r1.md`; that reviewer found the
project's `halts_within` at charge `1+steps` violates R), C19 hypothesis P
(`proofs/C19-cook-levin-L.md`). Read the C16–C19 rows of `claims/CLAIMS.md`. C20 is meant to
fix one complete specification and PROVE that M, R, H, V (language part) and P hold for it and that
C16 A–C and C18 A–B are satisfied by definition. (Another worker is, in parallel, appending
"Instantiation on C20" sections to the four proof files; those sections are NOT part of this review.)

Sources: `docs/analytic/parts/part2a.tex` §8–§10; `docs/DESIGN.md` §1.1 (15–160);
`docs/definitions.md`; `ground-truth/gt-03-prelim.tex` (TM model from 37, universal machine,
hardwiring 144–167), `gt-04-cl.tex`, `gt-05-games-normalform.tex:612–654`; and read-only the
code paths the specification compares against (`src/ir/programs.jl`, `src/compress/lowering.jl`).

Points that deserve particular scrutiny: completeness of the specification — every syntax form,
CEK rule, primitive, tariff, codec, entry and result encoding has exactly one meaning (try to find a
configuration where the rules are silent or conflict); that each choice is consistent with what
C16–C19's proofs need (A–C, A–B, M, R, H, V, P), checked against those proof files; the
realization proof's per-charge-unit work bounds for every primitive (especially `halts_within`,
`FuelBound`/power, Specialize, code validation, byte/string operations) and the derivation of the
exponent 16 and of the loader bound; constants independent of inputs; whether any ASSUMED leaf is
still an interface hypothesis in disguise (allowed ASSUMED leaves are only definitions, input
hypotheses of a theorem, and paper theorems cited by label and line range). List every departure of
the specification from the code as a finding about the code in its own section.
