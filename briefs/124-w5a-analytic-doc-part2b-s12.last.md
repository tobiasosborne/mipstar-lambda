# Brief 124 — report (W5 phase A: part2b §12–§15, C5 / C24 / C7 / C25)

Lane respected: only `docs/analytic/parts/part2b.tex` from line 398 on (every diff hunk starts at
old line ≥ 446), five figure files that print a C5/C7 status, the built PDF, and this report.
`part2a.tex`, part2b §8–§11 (lines 1–397), `figstyle.tex` and the preamble are untouched:
`\statuschip{#1}{#2}` prints its second argument verbatim, so PROVED and REFUTED already work.
No git, no Julia.

## Changed locations (new line numbers in `docs/analytic/parts/part2b.tex`)

- 446–449 (§12.1): "Boolean-cube vanishing … cited in general" → "checked only on TB0 in the code;
  analytically completeness at the paper tuple fails (padding signs; high fan-out), the amended
  tuple of `C24: PROVED` restores it".
- 554–603 (§12.4, layer 1): "Algebraic soundness under a low-degree premise … structural project
  obligation … extra to def:pcpparams" → `\statuschip{C5}{PROVED}`, pointer to
  `proofs/C5-ld-soundness.md`, the row's statement: setting (circuit, tuple, F2 output literal,
  arithmetization), occ-vector law, both pairs of total-degree bounds ((h+5d)m' or
  max{dm',6s+1+5md}; (2+d)m' or dm'+2), "each difference ≤ q/2 suffices", soundness at the paper's
  own tuple via the direct count ≤(2+5k)m' (item 2(b), acceptance ≥1/2 suffices);
  `P_formula_structural` a sufficient check, not an obligation (DESIGN §4.1/§12 and this section
  overstated it), with its two sufficient conditions; the false individual-degree-2 claim
  (deg_{w1}=4); honest tables need d≥h+1, copy gates give deg_F≤7 so d≥8 (with its assumptions);
  completeness at the paper tuple not part of C5; the repository facts (72 FAIL, 976/2048 PASS).
- 608 (caption fig:D-threshold-margin): "both bounds must fall left … bounds cited" → "sufficient
  check, not an obligation (C5 proved); at the paper tuple the direct count suffices".
- 612–685 (§12.4): "This conditional theorem … C5 SKETCH, not CHECKED" → decoding conclusion with
  items 4(a)–(c), "`C5: PROVED`, for low-degree proofs; the premise is layer 2"; new paragraph
  "1'. The paper's parameter tuple and its amendment" with `\statuschip{C24}{PROVED}`, pointer to
  `proofs/C24-pcpparams-repaired.md`, row items (1)–(5) (soundness at the source tuple and the
  70/s² conservative test; padding-sign failure and the corrected signs; high-fan-out completeness
  counterexample family; amended tuple (2^K,M_c,K,N,S) with its completeness, resources and
  comparison to the source tuple; the two failing source assertions), "Not claimed" clause and
  the code facts.
- 716–718 (§12.4 close): "C5 is SKETCH" → "C5 and C24 are PROVED by written, reviewed proofs".
- 829–832 (§13.1 after Lemma level-laws): "stronger structural hypothesis … not implied" →
  "precise level-law theorem `C7: PROVED` (Thm 13.3); fixed-level closure `C25: REFUTED`".
- 862–864 (§13.2): "this requires m|q" → "+ which def:pcpparams guarantees for m' but not m
  (C7 (iii); C24's M_c, N divide q)".
- 949–951 (§13.3 oracularization): + "its level is max{ℓ,1}; the source's ℓ-level is false at ℓ=0
  (C25 (d))".
- 981–984 (§13.3 thm:ar contract): + "level clause proved and attained as C7 (v); max(7,ℓ) is
  C25 REFUTED".
- 1000–1121 (§13.4): subsection "The structural hypothesis" → "Level laws of the stage
  transformations"; the CONJECTURE prose and the three closure equations → Theorem 13.3
  (`thm:stage-level-laws`, `\statuschip{C7}{PROVED}`, pointer `proofs/C7-cl-closure.md`) with
  items (i)–(ix) of the row; the closure equations kept as "former" and stated to hold on
  ⋃_ℓ 𝒬_ℓ; `\statuschip{C25}{REFUTED}` paragraph with (a)–(d) and their counterexamples
  ((I,I)/(J,J); h=ℓ instance; ℓ≥6; Oracle map Id≠0 at ℓ=0); "off-the-shelf PCPP" stated as prose
  except the proved atom-mass separation (ix). Captions of fig:D-closure-gap (1007) and
  fig:structural-hypothesis (1119) rewritten accordingly. Figures kept.
- 1159 (caption fig:ladder): + "with C5, C7 and the new C24, C25 updated to 2026-12-01".
- 1222 (caption fig:D-correspondence-polynomial): "dashed soundness leaf remains C5 Sketch" →
  "C5 proved (and C24 proved), which none of these checks replaces".
- 1252–1255 (TB0 table, thm:pcp-decider row): "assuming low degree … C5 Sketch" → "acceptance ≥1/2
  of a low-degree proof …; completeness needs the amended tuple … C5 Proved; C24 Proved".
- 1312 (caption fig:D-correspondence-typed): "C5 governs parameter arithmetic" → "C5, C24 govern
  soundness vs low-degree proofs and the tuple; C7 the level clause of thm:ar".
- 1453–1458 (TB4–TB7 table): new row "level clauses of thm:introspection/thm:ar/thm:repetition →
  Thm 13.3 … C7 Proved; C25 Refuted".
- 1558–1565 (§15.1 accounting table): new row "Proved analytic statements: C5, C24, C7, C25";
  "PCP soundness" removed from "Cited analytic leaves" (low-degree extraction stays cited).
- 1678–1680 (§15.3 Final accounting): + "soundness against low-degree proofs now proved (C5,
  C24); level laws proved as C7; fixed-level closure refuted (C25)".

Figures (`docs/analytic/figs/`):
- `fig-four-layers.tex:29–32`: box 1(b) "holds only if both premises do and both bounds <1/2" →
  "for low-degree proofs, at the paper's tuple by the direct degree count (C5)"; tag "CITED — C5
  SKETCH" → "C5 PROVED, GIVEN LAYER 2"; layer 3 "the two bounds" → "the conservative bounds".
- `fig-D-correspondence-polynomial.tex:11`: "PCP soundness remains C5 Sketch" → "PCP soundness vs
  low-degree proofs: C5, C24 Proved".
- `fig-ladder.tex:22,36–37,46–47`: "C5 SKETCH" → "C5, C24 PROVED"; "C7 CONJECTURE: closure of 𝒬
  …" → "C7 PROVED: level laws 5, max{ℓ+2,5}, ℓ+2; C25 REFUTED: fixed-ℓ closure"; date note.
- `fig-D-closure-gap.tex`: dashed "not implied" target box → green "level laws …; ⋃_ℓ 𝒬_ℓ closed"
  with "C7 PROVED", plus a dashed box "PCPCompose(𝒬_ℓ)⊆𝒬_ℓ; stage maps on bare laws" tagged
  "C25 REFUTED".
- `fig-structural-hypothesis.tex`: dashed "C7 CONJECTURE" global-closure box → green box with the
  four level laws tagged "C7 PROVED", plus a dashed "former reading" box tagged "C25 REFUTED".

## Build

`pdflatex -interaction=nonstopmode -halt-on-error analytic-underpinnings.tex`, run to a fixed
point: exit 0, **98 pages** (was 94), **0 undefined references/citations**, no "Rerun" warning,
0 overfull boxes (one 20.9pt overfull from the C24 chip line was fixed by breaking after the
chip). Checked visually: pages 71 (fig 84), 83 (fig 95, Thm 13.3), 85 (fig 96), 86 (fig 97).

Build caveat: building inside `docs/analytic/` failed repeatedly on the second pass with
"File ended while scanning use of \@@BOOKMARK": `analytic-underpinnings.out` (and once the PDF)
was truncated to 4096 bytes by a write my process did not make, so another process appears to be
building in the same directory at the same time. I therefore built from an identical copy of
`analytic-underpinnings.tex`, `figstyle.tex`, `parts/`, `figs/` in my scratchpad (diff -rq clean
against the repository) and copied the resulting PDF to `docs/analytic/analytic-underpinnings.pdf`
(1 543 670 bytes). The `.out`/`.aux`/`.log` in `docs/analytic/` are left as that concurrent
activity left them; whoever commits should rerun pdflatex there once nothing else is building.

## Inconsistencies found but not changed (and why)

1. `part2b.tex:387–396` (§11, out of lane, brief 125): still "C5 is only SKETCH" and
   "`P_formula_structural` is an additional obligation" — both now false per the C5 row.
2. §14 intro (`part2b.tex` ~1131–1152), the TB3/TB4–TB7 table rows and fig:D-correspondence-
   description: C16–C19 still printed as SKETCH; these belong to brief 125.
3. §14 intro says Lemma 13.2 (`lem:level-laws`) "has no row" and "the general proofs here have
   not been reviewed". Still literally true for that lemma (C7 cites the source lemmas, not the
   document's restatement), so left; brief 125 or a reviewer may prefer to point it at C7.
4. `fig-correspondence-map.tex` has no row for thm:pcp-decider or the level laws, so it prints no
   C5/C7 status; I did not add rows (its invariant only requires agreement where a row exists).
5. `docs/DESIGN.md` §4.1 and §12 overstate `P_formula_structural` as an obligation (per the
   brief); out of lane, only noted in the text.
6. `HANDOFF.md:71` has already been corrected to max(·+2,5); §13.4 now says the max(7,ℓ) law
   was "formerly in HANDOFF.md, since corrected".
7. fig:four-layers: the new "C5 PROVED, GIVEN LAYER 2" tag slightly touches the dashed spine, and
   the pre-existing "BOUNDS CHECKED" tag touches the `thm:pcp-decider` label; cosmetic only.
