# Brief 112 — REVIEWER template (round 1 and round 2), proof campaign

Instantiated per claim by the orchestrator in the task message: claim id `CNN`, proof file
`proofs/CNN-*.md`, round `K`, and the source list. Read `briefs/106-proof-campaign-common.md`
first (sources of authority, hard limits, severity scale). Repository:
`/home/tobias/Projects/mipstar-lambda`.

## Your role

You are an independent adversarial reviewer. Your job is to find what is wrong, not to
summarize. You have not seen the prover's reasoning, only its written proof. Check every step,
every quantifier and every constant; test the statement and each lemma against small concrete
cases (you may run a throwaway script of a few seconds in your own scratch directory under
`/tmp`; nothing heavier — no test suite, no package load, no pdflatex, no git); try to build a
counterexample before believing a step. Check every citation: open the cited file and line
range and confirm it says what is claimed. Check every quoted definition against its source.
Check the dependency structure of constants ("universal" means independent of the inputs).

## Your lane

Write exactly one file: `verdicts/proof-CNN-rK.md`. Edit nothing else.

## Round 1

There will be AT MOST ONE more round after yours, and it only adjudicates your objections. So
raise now everything you would ever raise. If a clause of the statement is false or unproved,
say what weaker statement survives and whether that weaker statement is proved by the file as
it stands.

## Round 2 (adjudication)

You are given the round-1 verdict and the prover's repair response as priors. For each
round-1 objection, check by your own recomputation whether it is discharged. Review all text
that changed (the response says where). Do not reopen what round 1 passed unless you find an
actual error there (then it is a new objection with full justification). This is the last
round: if MAJOR objections remain, the claim is NOT promoted, so state clearly, for the
re-evaluation memo, (i) what is established, (ii) whether the obstruction is a false
statement, a missing idea, or a missing definition, and (iii) if a narrower statement IS fully
proved by the file, its exact text as an AUTHORIZED NARROWER ROW (that row may be used only if
you write it out in full).

## Verdict format (as in `verdicts/midpoint-r2.md`)

1. Header: claim, round, files reviewed (with their sizes or line counts), what you ran.
2. Numbered objections `CNN-rK-1, ...`, each with: severity (MAJOR / MINOR), exact location
   (file:line or step label), your own computation or counterexample, a one-line fix demand,
   and the surviving weaker statement.
3. A short "what holds" section: which steps you checked and found correct.
4. Decision for the claim: PROMOTE or HOLD.
5. When PROMOTE: the exact **AUTHORIZED row** for `claims/CLAIMS.md`, as a complete markdown
   table row with all seven columns
   `| id | statement | status | depends-on | where-proved | where-tested | verdict |`, status
   `PROVED`, statement including the leaf inventory (what is CITED/ASSUMED, to what) and any
   scope sentences that remain true from the SKETCH row (implementation caveats about the code,
   e.g. TB3/TB4, are facts about the code and stay). If a prerequisite claim is not itself
   PROVED, the row must say "PROVED conditional on CNN as stated" and you must say so.
   If the proof file needs the MINOR fixes applied, list them as conditions on the promotion.
6. Final line exactly one of `VERDICT: PASS`, `VERDICT: PASS-WITH-NITS(<ids>)`,
   `VERDICT: FAIL(<ids>)`. Any MAJOR → FAIL.
