# Brief 124 — EDITOR: bring `docs/analytic/` in line with the proved claims, phase A (part2b §12–§15)

Repository `/home/tobias/Projects/mipstar-lambda`. Goal: brief 105 section "Extension, 2026-12-01",
item W5 (read it). The analytic document must say exactly what was proved. This phase covers the
claims that are already settled and live in `docs/analytic/parts/part2b.tex` from §12 on (line
398 to the end): **C5** (PROVED), **C24** (PROVED, new), **C7** (PROVED, restated) and **C25**
(REFUTED, new). A later phase (brief 125) will do §8–§11 (C16–C19 and the new C20–C23); do not
touch `part2a.tex` or part2b §11 (lines 1–397) now.

## Inputs
- `claims/CLAIMS.md`: the C5, C7, C24, C25 rows (authoritative statements; paste nothing else).
- Proofs: `proofs/C5-ld-soundness.md`, `proofs/C24-pcpparams-repaired.md`, `proofs/C7-cl-closure.md`.
- Verdicts: `verdicts/proof-C5-r1.md`, `verdicts/proof-C24-r1.md`, `verdicts/proof-C7-r1.md`.

## What to do
1. Every statement in part2b §12–§15 about the low-degree PCP soundness layer, the degree bound
   (`deg_F+5d`, `d>=8`, `P_formula_structural`), the paper's parameter tuple, the CL structural
   hypothesis, the level laws, and their status: replace it by the proved statement (in prose and
   math, faithful to the row; do not strengthen), with a status chip `\statuschip{CNN}{PROVED}` /
   `{REFUTED}` (see how `\statuschip` is used elsewhere; check the macro in `figstyle.tex` or the
   preamble accepts PROVED and REFUTED — if it does not, extend the macro minimally) and a pointer
   to `proofs/CNN-*.md`. In particular: soundness holds at the paper's own tuple via the direct
   total-degree count; `P_formula_structural` is a sufficient check, not an obligation (DESIGN §4.1
   and §12 overstated it); completeness at the paper tuple fails (padding signs; high fan-out) and
   the amended tuple of C24 restores it; C7 is the precise level-law theorem; the former closure
   reading and `max(7,·)` are REFUTED (C25) with their counterexamples; the "off-the-shelf PCPP does
   not fit" paragraph is prose, except the proved atom-mass separation of C7 (ix).
2. Where a figure's caption or a table (e.g. §13–§15 evidence tables, "Final accounting") states the
   old status or the old statement, update the caption/table text. Do not delete figures.
3. Build from `docs/analytic/`: `pdflatex -interaction=nonstopmode -halt-on-error
   analytic-underpinnings.tex`, twice, until there are no undefined references and no errors. pdflatex
   is allowed for you; nothing else heavy (no Julia).
4. Report in `briefs/124-w5a-analytic-doc-part2b-s12.last.md`: every changed location
   (file:line, old → new in one line), the build result (pages, warnings about undefined
   references: must be 0), and anything in the tex that you found inconsistent with the rows but did
   not change, and why.

Lane: `docs/analytic/parts/part2b.tex` (from line 398 on), `docs/analytic/figs/*` captions only if a
figure prints a status, `docs/analytic/figstyle.tex` or the preamble only for the status-chip macro,
the built PDF and build artefacts, and your report. No git.
