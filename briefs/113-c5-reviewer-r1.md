# Brief 113 — REVIEWER round 1: claim C5 (soundness of the low-degree PCP vs low-degree proofs)

Template: `briefs/112-proof-reviewer-template.md` (read it and `briefs/106-proof-campaign-common.md`
in full first). Instantiation: claim **C5**, round **1**, proof file `proofs/C5-ld-soundness.md`,
output `verdicts/proof-C5-r1.md`.

Read: the C5 row and the C2, C8 rows of `claims/CLAIMS.md` (C2/C8 are TESTED on explicit
instances only; a proof may not rest on a tested instance — anything C5 needs from them must be
proved in general in the file or be a named hypothesis). Sources: `docs/DESIGN.md` §4 (line 724
on) and §1.3–§1.4 (lines 240–368); `docs/analytic/parts/part2b.tex` lines 281–397 and §12 (from
398; "The four soundness layers" at 546); `docs/findings.md` F1/F2; ground truth
`ground-truth/gt-03-prelim.tex` (Schwartz–Zippel at 856), `ground-truth/gt-10-answer-reduction.tex`
(`def:tseitin`, `def:formula-arithmetization`, `prop:tseitin-arith-degree`, succinct 5SAT,
`prop:zero-basis` 1281, `def:pcp-proof`, `def:pcpparams`, `thm:pcp-decider` 1455,
`fig:pcpverifier` 1585), `ground-truth/nw19/nw19-tseitin-arith.tex`. Known source typos:
Def. `def:tseitin` writes `\formula(x,s)` for `\formula(x,w)`; Def.
`def:formula-arithmetization` writes `\F_q^{m'}` for `\F_q^{m}`.

Points that deserve particular scrutiny (not opinions about the proof, just where the claim is
delicate): every Schwartz–Zippel application (which polynomial, its total vs individual degree,
the number of variables, the field); how acceptance probabilities of the separate tests combine
(union bound vs conjunction); every degree bound on the Tseitin arithmetization and on the
zero-basis quotients, checked on small circuits by your own computation; the dependence of the
conclusion on the parameter tuple of `def:pcpparams`; and which sentences of the SKETCH row are
statements about the TB0 code (not provable by a proof) versus mathematics.
