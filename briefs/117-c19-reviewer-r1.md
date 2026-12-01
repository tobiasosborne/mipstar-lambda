# Brief 117 — REVIEWER round 1: claim C19 (Cook–Levin for `L`-descriptions)

Template: `briefs/112-proof-reviewer-template.md` (read it and `briefs/106-proof-campaign-common.md`
in full first). Instantiation: claim **C19**, round **1**, proof file
`proofs/C19-cook-levin-L.md`, output `verdicts/proof-C19-r1.md`.

Read: the C19, C16 and C17 rows of `claims/CLAIMS.md` in full. C16 is PROVED
(`proofs/C16-l-semantics.md`, `verdicts/proof-C16-r1.md`, conventions A–C). C17 is SKETCH and
under review; its proof `proofs/C17-machine-term-bridge.md` is UNREVIEWED. Any clause of a C19
row that rests on C17 (or on an evaluator time bound the proof assumes) can at best be
"PROVED conditional on ... as stated", and you must say which statement; the C19 row's
implementation sentences (`bounded_trace`, `cook_levin`, `decouple5`, `pad5`, what is not
implemented) are facts about the code and stay in any row.

Sources: `docs/analytic/parts/part2b.tex` §11 (lines 1–280: local encoding 11–91, Transition-window
lemma 42, succinct 3SAT circuit 92, Theorem 107, decoupled 5SAT 201–280); `part2a.tex` §8
(311–873) and §9 (874–1227); `ground-truth/gt-10-answer-reduction.tex` (succinct Cook–Levin /
succinct 3SAT / 5SAT definitions and the decoupled form consumed by answer reduction; known
typos: Def. `def:tseitin` writes `\formula(x,s)` for `\formula(x,w)`; Def.
`def:formula-arithmetization` writes `\F_q^{m'}` for `\F_q^{m}`); `ground-truth/gt-03-prelim.tex`
sec:tms (from 37); `docs/definitions.md`.

Points that deserve particular scrutiny: the window lemma's "iff" in both directions for the
encoding the proof actually uses (it changes to a single physical tape head — check that the
trace it encodes is still the bounded evaluation `Eval_L(Quote(t),...;F)` the statement speaks
of, and that the fuel budget and the `2F` reserved answer bits are preserved, not merely
asserted); the index width `O(log F+log sigma)` and the size/time bound
`poly(log n, log F, Q, sigma)` — check that no dependence on `F` or `n` beyond logarithmic sneaks
in through the number of rows/cells or the evaluator bound; the decoupled five-block form and
its equality gadgets, checked on a small 3CNF of your own; the assumed polynomial bound for
packed external evaluation (is it a genuine hypothesis, is it what C17 provides, is it
satisfiable); and the proof's claimed counterexample that C16 alone cannot guarantee a succinct
constructor — reconstruct it. Say in its own section what answer reduction (gt-10) needs from
C19 and whether the proved statement delivers it.
