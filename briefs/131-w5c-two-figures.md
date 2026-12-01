# Brief 131 — EDITOR: redraw two superseded figure bodies in `docs/analytic/`

Repository `/home/tobias/Projects/mipstar-lambda`. Phase B (brief 129, report
`briefs/129-w5b-analytic-doc-s8-s11.last.md`) left two figures whose DRAWINGS still state superseded
mathematics (their captions already say "superseded"):

1. `docs/analytic/figs/fig-exponent-ladder.tex` still derives the evaluator exponent 8. The proved value
   is 16: C17 row and C20 row of `claims/CLAIMS.md`; derivation in `proofs/C20-L-realization.md` and
   `verdicts/proof-C20-r1.md` (per-step work N^7, or N^8 with the code validator, then squared by the
   one-work-tape simulation; exponent 16; private-printer variant `E = max(16, 2c_U(p+1))` per C17).
2. `docs/analytic/figs/fig-lambda-preservation.tex` still shows the refuted packed-call λ-preservation
   calculation. The truth: C22a (REFUTED: with fuel measured by the quoted packed call over all decider
   inputs, no `A` works — the prepaid front-end charge `h=3+|d|+|enc(u)|` exceeds `n^{Aλ}` for a long
   `x` at `n=2`) and C17 clause (3) (PROVED: λ-preservation in the direct reading, one universal `A`,
   both directions, under value-producing totality).

Redraw each figure body so it shows the proved content (and, for 2, the refuted route marked as
refuted, e.g. dashed/struck with the counterexample in one line), using only the styles of
`docs/analytic/figstyle.tex` and the conventions of neighbouring figures. Update the caption to drop
"superseded" and describe the new drawing. Do not delete figures. Then build from `docs/analytic/`:
`pdflatex -interaction=nonstopmode -halt-on-error analytic-underpinnings.tex` twice; 0 errors, 0
undefined references. Report in `briefs/131-w5c-two-figures.last.md` (what changed, build result).
Lane: those two figure files, the built PDF/artefacts, your report. No git, no Julia.
