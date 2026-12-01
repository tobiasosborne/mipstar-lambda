# Brief 116 — REVIEWER round 1: claim C18 (description-level self-reference with size accounting)

Template: `briefs/112-proof-reviewer-template.md` (read it and `briefs/106-proof-campaign-common.md`
in full first). Instantiation: claim **C18**, round **1**, proof file
`proofs/C18-self-reference.md`, output `verdicts/proof-C18-r1.md`.

Read: the C18, C16 and C17 rows of `claims/CLAIMS.md` in full. C16 is PROVED
(`proofs/C16-l-semantics.md`, `verdicts/proof-C16-r1.md`, conventions A–C). C17 is SKETCH and
under review; its proof `proofs/C17-machine-term-bridge.md` is UNREVIEWED. Any clause of a C18
row that rests on C17 can at best be "PROVED conditional on C17 as stated" (say which C17
statement), and you must say so; clauses that do not use C17 may be promoted outright. The TB3/TB4
caveats of the SKETCH row are facts about the code and stay in any row.

Sources: `docs/analytic/parts/part2a.tex` §8 (311–873), §9 (874–1227), §10 (from 1228): Lemma
`lem:smn` (1244), Theorem `thm:kleene-two` (1282, eq. 10.1), Z combinator and `YCode`
(1337–1380, eq. 10.2), Theorem `thm:ycode` (1381, eq. 10.3), the paper's diagonal program
(1414–1511, eqs. 10.4–10.5), Theorem `thm:fixed-point-equivalence` (1512);
`ground-truth/gt-12-compression.tex` (fig:compress, thm:compression, the halting fixed point and
the lemmas the proof cites); `ground-truth/gt-03-prelim.tex` sec:tms (from 37);
`ground-truth/gt-05-games-normalform.tex` where cited; `docs/DESIGN.md` §1.1 (15–160) and §13.2;
`docs/definitions.md`.

Points that deserve particular scrutiny: the proof asserts that the sketched three-way
equivalence of fixed-point presentations is FALSE (a never-halting machine at index `n=1`, where
the term's inner fuel budget is too small) — reconstruct this counterexample yourself from the
definitions and say whether it refutes the sketch as intended or only a literal reading that a
one-line correction of the term (e.g. its budget expression) would repair; the `c_Y=3` charge
against C16's conventions and §8's rules; the linear size/time bounds of s-m-n and Kleene and the
dependence of their constants (arities, printers); the size bound `O(|M|+log lambda+1)` and
whether it holds for the sampler and budget fields actually present; and what exactly remains
CITED or ASSUMED, and whether any ASSUMED leaf hides content that the sources determine. Say,
in its own section, what the downstream use (gt-12's compression/halting argument) needs from
C18 and whether the proved clauses deliver it.
