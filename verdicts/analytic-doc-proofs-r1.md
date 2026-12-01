# Verdict analytic-doc-proofs-r1 — the analytic document against the claims table (brief 130, W5)

Reviewer: independent single bounded review (round 1). Inputs: `claims/CLAIMS.md` rows C5, C7,
C16–C25 as of HEAD `0fe2df0`; `docs/analytic/parts/*.tex`, `docs/analytic/figs/*.tex`,
`docs/analytic/figstyle.tex`. I made my own comparison before reading the editors' reports
(`briefs/124-*.last.md`, `briefs/129-*.last.md`, `briefs/131-*.last.md`). Spot checks against
`proofs/C17-machine-term-bridge.md` ⟨1⟩5/⟨2⟩1–⟨2⟩3, line 87; `proofs/C20-L-realization.md`
⟨2⟩4–⟨2⟩6; `proofs/C20-L-specification.md` §4 (lines 51–62). No tex edited, no git, no Julia.

## 1. Build

`cd docs/analytic && pdflatex -interaction=nonstopmode -halt-on-error analytic-underpinnings.tex`, twice.

- Exit 0 on both passes. `Output written on analytic-underpinnings.pdf (105 pages, 1587607 bytes)`.
- **0 undefined references or citations**; no `Rerun` request in the second pass (the only
  "rerun" line in the log is the `rerunfilecheck` package banner).
- One warning, cosmetic: `LaTeX Font Warning: Font shape 'T1/zi4/m/it' undefined` (font
  substitution for italic inconsolata). No errors.

## 2. Claim-by-claim comparison

| Row | Where stated | Result |
|---|---|---|
| C5 PROVED | part2b.tex:654–723 (chip 655), fig-four-layers:31–32, fig-D-threshold-margin caption 708, fig-D-correspondence-polynomial:11, tables 1355–1362, 1668–1669, 1796–1797 | Matches: fixed specification, gate basis, F2 repair, occ-degree law, both pairs of bounds, `(2+5k)m'` at the paper tuple, `P_formula_structural` sufficient not obligatory with both corollary routes, degree-2 refutation, `d>=h+1`, `d>=8`, completeness excluded. No stale `2+5d` obligation. Text 712 uses ">1/2", weaker than the row's ">=1/2" in hypothesis, harmless. |
| C24 PROVED | part2b.tex:725–785 (chip 726), tables 1355–1362, fig-ladder:22 | Matches items (1)–(5), the not-claimed list and the code facts. Item 4's time bound is abbreviated to `poly(log T, log n, Q, sigma, gamma)`, which the row also states. |
| C7 PROVED | part2b.tex:1100–1173 (Thm `thm:stage-level-laws`, chip 1123), 1080–1085, 1560–1565, figs D-closure-gap, structural-hypothesis, ladder:37 | Matches (i)–(ix) clause by clause, including the attained bound, the m∣q caveat, the source repairs of gt-11 and "no claim about decoding…". No `max(7,·)` asserted anywhere except as refuted. |
| C25 REFUTED | part2b.tex:1175–1201 (chip 1186), 1083, 1563, figs | (a)–(d) with counterexamples as in the row. `HANDOFF.md` is indeed corrected (HANDOFF.md:72), so "formerly in HANDOFF.md, since corrected" is accurate. |
| C16 PROVED | part2a.tex:734–898 (chips 735, 758, 822, 850), reminder 327–373 | Thms 8.2–8.4 and Lemma 8.5 print the C20 instantiation of clauses (1)–(4) exactly, including "timeouts included", exact external charge `h+c`, "a timeout need not exhaust the ambient budget", the internal `Eval(Quote t)` exclusion, site-wise sums and the global-name multiplicity caveat (in the proof outline), and the Specialize tariff disclaimer. One stale label, AD-r1-2. |
| C17 PROVED | part2a.tex:1176–1210 (9.2), 1235–1289 (Thm 9.3), 1317–1388 (dictionary, Thm 9.4), figs exponent-ladder, lambda-preservation, resource-dictionary | (1): matches, constants independent of `k`, divergence clause, interface M stated as holding. (2): matches C20(1)–(3), exponent 16, sketched 8 and `2max{4,1+max e_p}` marked not established; fig-exponent-ladder's `E=max(16,2c_U(p+1))` is C17 line 87. (3): direct reading, totality at `n=1`, one universal `A`; fig-lambda-preservation's two exponents and `A` are verbatim C17 ⟨2⟩1–⟨2⟩3. **But** the consequence (9.4) and its dictionary row state a bound that neither the row nor the proof gives: AD-r1-1. |
| C18 PROVED | part2a.tex:1432–1604 (Lemma 10.1, Thms 10.2–10.3), 1745–1787 (Thm 10.4 replacement), figs three-presentations, ycode-link | (1)–(4) match, including `a_K=2a_s a_1`, `b_K=2a_s b_1+b_s`, "no equality of running times or bytes", `c_fix=9` bits, `f>=3`, ready arguments, lambda-headed literal case only, `D_{M,λ}` size `O(L_0+|S|+|F_C|)` with the unboundedness caveat, halting conclusion excluded. Byte-level `c_fix=5` clash: AD-r1-3; ans/`F_C` paragraph: AD-r1-4. |
| C19 PROVED | part2b.tex:13–153 (Lemma 11.1, Thm 11.2), 260–274, figs trace-tableau, D-correspondence-description | Matches (1)–(3) and the C20 instantiation (P with `e=16`), `m`, the no-`Q<=F` remark, the majorant, the gt-10 sign and repeat-count corrections, physical run of `U` not CEK trace (text 18–22, caption 34). fig-miniature caption still calls the tableau a CEK microstep: AD-r1-5. |
| C20 PROVED | part2a.tex:900–1096 (Def 8.6, chip 917; Table `tab:l-registry`; "What is proved"; Julia departures) | Codec, CEK completion, registry tariffs (checked against Spec §4 lines 51–62: tuple `1+r`, proj `j+2`, zipper 4, string ops 1, `TMDelta`/`halted` `1+s`, `halts_within` `S+(1+j)L^6`, `FuelBound` `S+(2B-1)+(LB)^6`), entries, rail codec, output tags, direct entry with charged emission, literal loader, and the theorem (in Thm 9.3) all match. Scope sentences (admitted `d` only, no closure/code encodings, no clock equality) present. |
| C21 PROVED | part2a.tex:1789–1835 (chip 1790), 1662–1670 code fact, figs C-selfref-boundary, final-accounting, D-final-seal | Matches the row, including `n>=0`, `n=1` totality, `FuelLiteral(32)`, `λ=2^{D_0}b_M^{2C}`, nine levels, classification only, and the Julia `n=1` defect with file:line. The uniqueness counterexample of (iii) is omitted (AD-r1-6, nit). |
| C22a REFUTED | part2a.tex:1390–1403, dictionary 1339, fig-lambda-preservation strip | Refuted statement and counterexample as in the row. |
| C22b REFUTED | part2a.tex:1724–1743, 1662–1664, captions 1774, 1860, 1692, 1811, part2b 1794 | As in the row, including the "at least five / `c_Y=3`" root costs and "open, not refuted" for repaired diagonals. |
| C22c REFUTED | part2b.tex:65–74 | As in the row. |
| C22d REFUTED | part2b.tex:155–169 | As in the row (diagonal tariff, `ν_2`, `F_z=2^z`). |
| C22e REFUTED | part2a.tex:1606–1617 | As in the row (cost 6 vs 3+3, `f=9`). |
| C23 PROVED | part2b.tex:312–377 (Thm 11.3, chip 321) | Items (1)–(4), the `n=1` caveats and the not-claimed list match. The explicit parameter list of (3) is summarized ("the proof gives explicit parameters…"), acceptable. |

## 3. SKETCH / CONJECTURE accounting

`grep -niE 'sketch|conjecture'` over `parts/`, `figs/`, `figstyle.tex`, `analytic-underpinnings.tex`:

- **"sketch" (narrative)**, part2a 342, 359, 369, 1067, 1267, 1295, 1390, 1401, 1423, 1607, 1617, 1725, 1739; part2b 38, 66, 74, 156, 167, 1241, 1675, 1794; fig-exponent-ladder:28. Each one names a superseded or refuted sketched statement next to its PROVED replacement or REFUTED chip. None assigns SKETCH status to a row.
- **CONJECTURE**, only C15: part2b 1510, 1513, 1527, 1559, 1570, 1580, 1596, 1606, 1657, 1714; fig-tb7-card:56, fig-D-correspondence-compression:6,27, fig-ladder:25,49. Allowed by the brief.
- figstyle.tex:141–142: a source comment showing `\statuschip{C17}{SKETCH}` as a usage example. It is not rendered. No objection.

No settled claim carries a SKETCH or CONJECTURE chip. All 26 `\statuschip` uses carry the
row's current status.

## 4. Objections

**AD-r1-1 (MAJOR): (9.4) and its dictionary row state a term-to-machine time bound that is not proved.**
part2a.tex:1261–1265: "Consequently a total decider term with *direct* fuel schedule `f_D(n)`
is a decider in the paper's sense and `Time_D(n) <= C_L(|t|+f_D(n)+1)^16`". The same appears at
part2a.tex:1327–1328: "`Time_D(n) <= C_L(|D_L|+f_D(n)+1)^16` in direct fuel". Neither the C17
row nor the C20 row contains this inequality. C17(2)/C20(2) bound **one direct trial at a given
private budget `f`** by `C(1+|d|+f)^16`. A paper decider receives no schedule literal. The
proved route is the doubling driver of C17 ⟨2⟩2 (and C20 ⟨2⟩6). It bounds the total by
`3C'4^16 B^17` with `C' >= C_L`, adding the earlier trials, the resets and the loader. With
the per-trial constant `C_L` the printed inequality is not established, and if `C_L` is tight
for the final trial it is false. Neither proof file mentions `f_D` or (9.4).
*Fix:* replace the sentence by: "Consequently, if every direct call of a total decider term at
index `n` returns within fuel `f_D(n)`, the doubling literal-code driver is a decider in the
paper's sense with `Time_D(n) <= 3C'4^{16}(|t|+f_D(n)+1)^{17}` for the fixed `C' >= C_L` of
`proofs/C17-machine-term-bridge.md` ⟨2⟩2 (at most `2B+1` trials of cost `<= C'(4B)^{16}`,
`B = max(1,|t|,f_D(n))`)." Make the matching change in the dictionary cell 1327–1328 (or
state there only the per-trial bound "`C_L(|t|+f+1)^{16}` per direct trial at budget `f`").
An exponent-16 total bound may be stated only with a separately written geometric-sum argument
and a new constant, not with `C_L`.

**AD-r1-2 (MINOR):** part2a.tex:909 says "conventions (`C16` A--B, …)". The C16 row and its proof
have conventions **A–C**. *Fix:* "`C16` A--C".

**AD-r1-3 (MINOR):** part2a.tex:1699–1700: "At the byte level Fix serialises as one tag byte plus
a 4-byte child count …, so the link costs `c_fix=5` bytes". This reuses the symbol that
Thm `thm:ycode` (1576) and C18/C20 fix as `c_fix=9` **bits** for the analytic codec. *Fix:*
"In the Julia byte codec, Fix serialises as … 5 bytes; this is a code fact, not the analytic
`c_fix=9` bits of Definition~\ref{def:l-complete}".

**AD-r1-4 (MINOR):** part2a.tex:1701–1712 says that no `ans` selector and no separate `F_C`
budget are needed, and that "the documents are now in lockstep". That sits beside display (10.4), which
uses both. C18(4) also counts `|F_C|` in the size of `D_{M,λ}` and records unboundedness over
`F_C` literals, and C22b shows that the term's inner budget is the defect. Read literally, the
paragraph asserts budget sufficiency that the rows deny. *Fix:* add "This adjudication concerns
`DESIGN.md` §1.1 and the Julia `Compressor`. The analytic term (10.4) keeps `ans` and `F_C`,
whose size C18(4) counts, and that term is not total at `n=1` (C22b); the total diagonal is
Theorem~\ref{thm:total-diagonal}."

**AD-r1-5 (MINOR):** part2b.tex:243 (caption of `fig:miniature`): "One Apply microstep at fuel
`F=1`: its `2×4` tableau …". C19 and part2b.tex:18–22 say that the tableau is the physical run
of the single-head simulator `U`, not the CEK trace. *Fix:* append "(schematic: in the proved
construction the rows are those of `U`, Lemma~\ref{lem:transition-window}, not CEK
configurations)", as was done for `fig:trace-tableau`.

**AD-r1-6 (MINOR):** part2a.tex:1814–1816, Thm `thm:total-diagonal` (iii), says that pointwise
uniqueness "does not follow from the `thm:compression` contract" but does not give the
counterexample the C21 row gives. *Fix:* add "(a constructor altered only at `λ=1` on inputs
with `|V|>1` has constant fixed points `i_0,i_1`; `proofs/C21-fixed-point-presentations.md`)".

**AD-r1-7 (MINOR):** part2a.tex:1192–1194 (Thm `thm:tm-to-l`) says that the five decider
components "initialize five separate input zippers". It does not name the input format of the
C17 instantiation row: the packed single List(Bytes) rail block, `|enc| = 2X+2k`. *Fix:* add
"(input in the packed single List(Bytes) rail block, `|enc|=2X+2k`, C20)".

No other discrepancy found. In particular: exponent 8 survives only as "not established";
`2+5d` appears nowhere as an obligation; `max(7,·)` appears only as refuted; every refuted row
C22a–e and C25 is marked in place with its counterexample; the definition of `L` (Def. 8.6 and
Table `tab:l-registry`) is complete as in `proofs/C20-L-specification.md`.

## 5. Editors' reports, read afterwards

Brief 129's residual list (items 1–7) agrees with what I found. Items 1 (the two figure bodies)
were redrawn by brief 131 and now match C17 ⟨2⟩1–⟨2⟩3 and C20 ⟨2⟩4–⟨2⟩5. Its item 2 is AD-r1-5.
Its item 5 is partly covered by AD-r1-4. None of the editors' reports mentions (9.4).

VERDICT: FAIL(AD-r1-1)
