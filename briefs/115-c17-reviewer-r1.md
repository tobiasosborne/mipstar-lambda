# Brief 115 — REVIEWER round 1: claim C17 (costed machine/term bridge)

Template: `briefs/112-proof-reviewer-template.md` (read it and `briefs/106-proof-campaign-common.md`
in full first). Instantiation: claim **C17**, round **1**, proof file
`proofs/C17-machine-term-bridge.md`, output `verdicts/proof-C17-r1.md`.

Read: the C17 row and the C16 row of `claims/CLAIMS.md` in full (C16 is PROVED, with a verdict
`verdicts/proof-C16-r1.md` and proof `proofs/C16-l-semantics.md`; a C17 row relying on it may
cite it as PROVED, through its stated conventions A–C). Sources: the paper's Turing-machine
model `ground-truth/gt-03-prelim.tex` sec:tms (from line 37); `gt-04-cl.tex` and
`gt-05-games-normalform.tex` where the proof cites them (samplers, verifiers, λ-boundedness);
`docs/analytic/parts/part2a.tex` §8 (311–873) and §9 (874–1227): Theorem `thm:tm-to-l` (947,
eqs. 9.1–9.2), Theorem `thm:l-to-tm` (1032, eqs. 9.3–9.4), the resource dictionary (1111),
Theorem `thm:lambda-preservation` (1170); `docs/DESIGN.md` §1.1 (15–160);
`docs/definitions.md`.

Points that deserve particular scrutiny: the proof departs substantially from the SKETCH row
(a counterexample to the sketched λ-preservation, a different exponent, named hypotheses).
Check (a) whether the counterexample is correct against the actual definitions of λ-bounded
verifier and of the compiled call's cost, and whether it refutes the sketched clause as the
sketch intended it or a stricter reading; (b) whether each named hypothesis (the proof's
conventions/contracts for the interpreter, the primitive registry, the loader, the verifier
interface) is a genuine gap in the source definitions that must be assumed, or something the
sources already determine and the proof should have proved — an ASSUMED leaf that hides
provable content, or that is unsatisfiable or vacuous, is a defect; (c) every per-step cost
bound and the derivation of the exponent; (d) independence of every constant from `M`, `t`,
inputs and fuel; (e) what downstream (`Compress`, docs/definitions.md) actually needs from
C17, and whether the proved statements deliver it. If the SKETCH row cannot be promoted, say
exactly which narrower statements are proved and, if any is promotable, give its row.

## Two required answers (added on relaunch; a first round-1 reviewer was interrupted before
writing anything, so this is still round 1)

1. **The counterexample, independently.** The proof asserts that the sketched λ-preservation
   clause is false (a constant-time decider at a small index that ignores a long input, while
   the quoted/compiled evaluation pays for every input bit). Reconstruct the counterexample
   yourself from the definitions (do not take the proof's computation on trust): state whether
   it is valid, against which exact reading of "λ-bounded" and of the compiled call's cost, and
   whether the sketch's intended statement survives under a reading the sources support.
2. **What compression needs.** Read `ground-truth/gt-12-compression.tex` (fig:compress,
   thm:compression and the proof steps where machine/term or description-to-verifier time
   bounds enter) and say, in a dedicated section of your verdict, whether the statements the
   proof file actually proves (including its amended verifier-preservation theorem with its
   named hypotheses) still give what that argument needs from the machine/term bridge. If not,
   say exactly what is missing. Give this answer whatever your verdict on the claim is.
