# Brief 129 — EDITOR: bring `docs/analytic/` in line with the proved claims, phase B (§8–§11 and the remaining tables)

Repository `/home/tobias/Projects/mipstar-lambda`. Goal: brief 105 section "Extension, 2026-12-01",
item W5 (read it). Phase A (brief 124, report `briefs/124-w5a-analytic-doc-part2b-s12.last.md`)
already did `part2b.tex` §12–§15 for C5, C24, C7, C25. This phase does everything else:
`docs/analytic/parts/part2a.tex` §8–§10 and `part2b.tex` §11 (lines 1–~397), plus the §14/§15
tables and any other place in `part1a.tex`, `part1b.tex`, `part2a.tex`, `part2b.tex` that still prints
an old status or old statement for C16–C23 (phase A's report lists: `part2b.tex:387–396` still says
"C5 SKETCH" and calls `P_formula_structural` "an additional obligation"; C16–C19 still SKETCH in the
§14 tables).

## Inputs (authoritative: the rows of `claims/CLAIMS.md`; paste nothing else)
- C16, C17, C18, C19 (PROVED; possibly replaced by hypothesis-free rows on the C20 language — use
  the rows as they stand in CLAIMS when you start, and re-read CLAIMS before you finish), C20
  (PROVED: the complete specification of `L`, `proofs/C20-L-specification.md`, and its realization),
  C21 (PROVED: corrected total halting diagonal), C22a–e (REFUTED sketch clauses with
  counterexamples), C23 (PROVED: external fuel budget for answer reduction).
- Proofs `proofs/C16-*.md` … `proofs/C23-*.md` and their verdicts `verdicts/proof-C*-r1.md`,
  `verdicts/proof-C16-C19-C20inst-r1.md` (if present).

## What to do
1. §8–§9: insert the completed definition of `L` from `proofs/C20-L-specification.md` (codec, every
   CEK rule including the ones §8 omitted, the full primitive registry with tariffs — in particular the
   re-tariffed `halts_within` and `FuelBound` — the external result encoding, the literal loader, the
   direct verifier entry), as definitions in the document's style; state where it departs from the
   Julia implementation (C20 lists the departures). Replace each theorem statement of §8–§11
   (`thm:l-determinism`, `thm:fuel-monotonicity`, `thm:quote-eval`, `lem:specialization`,
   `thm:tm-to-l`, `thm:l-to-tm`, `thm:lambda-preservation`, `lem:smn`, `thm:kleene-two`, `thm:ycode`,
   `thm:fixed-point-equivalence`, `lem:transition-window`, `thm:l-succinct-sat`) by the PROVED
   statement (exponent 16 not 8; direct-reading λ-preservation; narrowed (10.3); single-head tableau;
   etc.), with a status chip and a pointer to the proof file; each existing sketch proof either replaced
   by a short accurate proof outline or by "Proof: see `proofs/CNN-*.md`".
2. Each REFUTED clause (C22a–e) is marked as refuted in place, with its counterexample in one or two
   sentences and chip `\statuschip{C22x}{REFUTED}`. §10's diagonal: present C21's corrected total
   diagonal and say that the term `D_{M,lambda}` with budget `FuelBound(n,lambda)` fails at `n=1`, and
   that the Julia implementation has this defect (C21 row's code fact). §11: add C23's external-budget
   bridge to answer reduction.
3. Tables/figures/captions that print a status or an old statement: update their text; do not delete
   figures. Fix `part2b.tex:387–396`.
4. Build from `docs/analytic/`: `pdflatex -interaction=nonstopmode -halt-on-error
   analytic-underpinnings.tex`, until 0 undefined references and no errors. If another process
   interferes with files in `docs/analytic/` (phase A saw `.out`/`.pdf` truncated mid-build), build in a
   scratch copy and copy the PDF back, and say so.
5. Report in `briefs/129-w5b-analytic-doc-s8-s11.last.md`: every changed location (file:line, old → new
   in one line), the build result (pages, 0 undefined references), anything inconsistent with the rows
   you did not change and why.

Lane: `docs/analytic/parts/*.tex`, `docs/analytic/figs/*` (captions/status text only), the built PDF and
build artefacts, and your report. No git, no Julia.
