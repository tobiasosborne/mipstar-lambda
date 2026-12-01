# Brief 114 — REVIEWER round 1: claim C16 (semantics of `L`)

Template: `briefs/112-proof-reviewer-template.md` (read it and `briefs/106-proof-campaign-common.md`
in full first). Instantiation: claim **C16**, round **1**, proof file `proofs/C16-l-semantics.md`,
output `verdicts/proof-C16-r1.md`.

Read: the C16 row of `claims/CLAIMS.md` in full (its TB3/TB4 caveats are facts about the code
and stay in any row). Sources: `docs/analytic/parts/part2a.tex` §8, lines 311–873: syntax and
serialization (360–491), certificates (492–568), the CEK machine and fuel (569–710; eq. 8.2 at
625), Theorem `thm:l-determinism` (711), Theorem `thm:fuel-monotonicity` (739), Theorem
`thm:quote-eval` (802, eq. 8.3), Lemma `lem:specialization` (828, eq. 8.4); `docs/DESIGN.md`
§1.1 (lines 15–160); `docs/definitions.md`.

Points that deserve particular scrutiny: whether every CEK rule of §8 is covered by the
determinism case analysis, and whether any rule the proof adds or fixes by "convention" is an
AMENDMENT that is visibly recorded (an amendment that changes the language must be reflected in
the statement); the exact accounting of fuel units in fuel monotonicity (off-by-one at the
boundary `c = f`, behaviour of OutOfFuel); the overhead `h(d,u)=3+|d|+|enc(u)|` checked by
counting the actual steps of decoding, installing and removing the delimiter on small terms of
your own; the size law of `Specialize` and capture-freedom, checked on small examples including
nested binders and repeated/absent holes; and what "closed term" and "argument tuple of the
declared sorts" exclude.
