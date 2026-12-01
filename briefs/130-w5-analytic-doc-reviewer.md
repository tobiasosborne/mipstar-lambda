# Brief 130 — REVIEWER (single bounded review): the analytic document against the claims table

Repository `/home/tobias/Projects/mipstar-lambda`. Read `briefs/106-proof-campaign-common.md`
(severity scale) and brief 105 section "Extension, 2026-12-01", item W5 and "What done looks like"
item 4. Output: `verdicts/analytic-doc-proofs-r1.md`. Do not read the editors' reports
(`briefs/124-*.last.md`, `briefs/129-*.last.md`) until you have done your own comparison.

The editors (briefs 124 and 129) brought `docs/analytic/parts/*.tex` in line with the proved
claims. Your job: for each claim C5, C7, C16, C17, C18, C19, C20, C21, C22a–e, C23, C24, C25 of
`claims/CLAIMS.md`, find every place in `docs/analytic/` that states it (theorem environments,
status chips `\statuschip{...}`, tables, captions, prose summaries) and check that the tex says
exactly what the row says: no stronger statement, no stale constant (e.g. exponent 8, `2+5d`
treated as an obligation, `max(7,·)`), no stale status (SKETCH/CONJECTURE for a settled claim),
refuted statements marked as refuted with the counterexample, definitions of `L` completed as in
`proofs/C20-L-specification.md`. Also grep the whole document for SKETCH and CONJECTURE and account
for every hit (C15 may legitimately remain CONJECTURE). Then build from `docs/analytic/`:
`pdflatex -interaction=nonstopmode -halt-on-error analytic-underpinnings.tex` (twice; pdflatex is
allowed for you) and report errors, undefined references, and page count. You may not edit the tex;
list each discrepancy as an objection (MAJOR if the tex states something false or stronger than the
row, or the build fails / has undefined references; MINOR for wording, missing pointer, cosmetic),
with file:line and the exact fix. Final line as in brief 106. No git, no Julia.
