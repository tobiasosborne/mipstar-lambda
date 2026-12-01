# Brief 129 — report (W5 phase B: part2a §8–§10, part2b §11, remaining tables)

Lane respected: `docs/analytic/parts/part2a.tex`, `parts/part2b.tex` (§11, §14 tables, §15
accounting, one label), status/caption text in six figure files, the built PDF and artefacts,
this report. `part1a.tex`, `part1b.tex`, preamble and `figstyle.tex` untouched (part1 has no
C16–C23 status and only forward references to theorem labels, which still resolve). No git, no
Julia.

Statements were transcribed from the CLAIMS rows. Mid-task the orchestrator replaced the
C16–C19 and C21 rows with "uniform theorem + hypothesis-free instantiation on C20"
(`verdicts/proof-C16-C19-C20inst-r1.md`). I re-read those rows before finishing. The document
prints the **instantiation on the completed language**, and the status reminder says so.
Deltas applied from the new rows: the C19 majorant `s=1+3aB^{b*}`, C21 at `n>=0`, and C18's
"lambda root needs at least 5 units under C20".

## Changed locations (line numbers are in the new files)

### `parts/part2a.tex`
- 323 caption fig:three-provenances: "carried at sketch by C16–C19" → "settled by written,
  reviewed proofs (C16–C21, C23 proved; C22a–e refuted)".
- 328–375 status reminder: "written proofs not adversarially verified … SKETCH" → all PROVED as
  of 2026-12-01. It lists C20 (Def 8.x), C21, C23, C22a–e, says the document prints the C20
  instantiation, and gives the evaluator exponent as 16 ("8 not established").
- 431–436 (§8.1 generic primitive contract): + "not enough to bound the evaluator (C17 ⟨1⟩2);
  replaced by the closed registry, Table 1".
- ~716–720 (after eval_L definition): + "omitted rules fixed in Definition `def:l-complete`;
  the theorems are about that language".
- 735–752 thm:l-determinism: chip SKETCH → `C16·PROVED`. Statement: "for the completed language,
  every *reachable* state …, eval_L = run of Apply". The proof is now an outline with a pointer
  to C16 clause 1 and C20 Spec §6.
- 758–766 thm:fuel-monotonicity: → C16(2), with total charge as the sum of paid charges (equal
  to the number of transitions only under unit expansion), the same charge sequence, and
  f−c+g left. The proof is marked as an outline with a pointer.
- 802–804 (§8.4 front end): "malformed code returns TypeError during that scan" → "prepaid;
  f<h times out; TypeError after h is paid".
- 822–848 thm:quote-eval: `Eval_L(Quote(t),u;…)` → **external** `Eval_L(d,u;f+h)` with d=ser(t)
  transmitted as bits and the canonical (rail) encoding. Added: "the external charge is exactly
  h+c". "Both exhaust their budgets" → "a timeout need not exhaust the ambient budget". The
  internal `Eval(Quote(t),ū,·)` is excluded. Proof → outline plus pointer.
- 850–870 lem:specialization: → C16(4). Changes: Γ;H ⊢ P:A, affine free sites, domain exactly
  H, an exact size identity, and sums over sites for repeated names. The runtime microstep
  bound is dropped (now "a defined tariff, not a running-time bound"). Proof end → the
  global-name multiplicity caveat (⟨1⟩4.4).
- **NEW 900–1097 §8.5 "The completed definition of 𝓛"** (`sec:l-complete`):
  - Definition `def:l-complete` (chip C20·PROVED), items 1–7: constructors and tags 0–15;
    the sort list; Church-style annotations; the executable self site; the codec (I, W,
    postorder sort fields, derived local/ready bits, c_fix=9 bits).
  - Values and entries: the direct literal experiment, ready calls, the packed external call
    with prepaid h and timeout priority, the rail codec, the 00/01/10/11 output tags, and the
    direct verifier entry with charged emission.
  - All CEK rules: push/pop/return, BoundVar, Hole via the lexical link, beta, Fix unfolding
    at 3, guard-only If, Prim, Quote, Specialize at 1+|P|+Σ with closed code, Eval ledgers
    with abort, and unit-request multicharges. Also the registry pointer, the paper-TM codec
    and the literal loader.
  - Table 1 `tab:l-registry`: every family and its tariff, including the re-tariffed
    `halts_within` S+(1+j)L^6 and `FuelBound` S+(2B−1)+(LB)^6.
  - Paragraph "What is proved about it": M, R, H, V-language and P hold; conventions hold by
    definition.
  - Paragraph "Departures from the Julia implementation": the C20 D1–D6 list in one
    paragraph.
- 1126 caption fig:C-tmdelta-scan: + "completed registry charges exactly 1+|m|".
- 1134–1137 TMDelta paragraph: + "completed registry charges exactly 1+|m|, which satisfies the
  bound".
- 1157–1161 (after 9.1): + "proved construction uses the thunked recursive Eval".
- 1171 caption fig:loop-term: + "exactly 1+|m|; thunked Eval".
- 1176–1215 thm:tm-to-l: → C17(1). Constants are independent of k, the call is the external
  packed call with F=c_0(s+k+1)T(T+X), a divergent input gets no value at any finite fuel, and
  interface M is stated to hold by C20. The proof is an outline with a pointer. The figure
  fig:simulation-ladder is kept and moved after the proof.
- 1235–1290 thm:l-to-tm: chips C17·PROVED and C20·PROVED. Changes:
  - Three items, with the exponent **16** in (9.3) and (9.4); was 8.
  - Admitted d, tagged Bit/Bytes/Nat/OOF/TypeError outcomes, a linear loader, and r record
    instructions per unit; (9.4) is in *direct* fuel.
  - Explicit "exponent 8 and 2max{4,1+e_max} not established", plus the no-closures /
    no-clock-equality scope.
  - The proof is replaced by an outline (C20 realization ⟨1⟩1–⟨1⟩5).
- 1293–1297 fig:exponent-ladder: kept, moved after the proof. Caption → "superseded sketch
  ladder; exponent 8 not established; proved exponent 16".
- 1315 caption fig:resource-dictionary: + "(exponent 16)".
- ~1325–1340 dictionary table: Time_D row ^8 → ^{16} "in direct fuel", "packed fuel
  c_0(s+k+1)T(T+|u|)". λ-bounded row → "direct fuel; preserved as Aλ (Thm 9.3); packed reading
  false (C22a)".
- 1357 caption fig:lambda-preservation: → "superseded sketch calculations; packed reading
  refuted (C22a), exponent 8 unestablished; proved A from C17 ⟨1⟩5.3 with exponent 16".
- 1360–1388 thm:lambda-preservation: → C17(3) in the direct reading V. Totality is required
  at n=1. The two maps are the lazy direct entry and the doubling literal driver, A depends
  on fixed data only, and the proof is an outline with a pointer.
- **NEW 1391–1405** paragraph "Refuted: the quoted-call reading", chip C22a·REFUTED, with the
  one-transition decider / x=0^j counterexample and the replacements.
- 1422 §10 reminder: "identify it with the paper's diagonal" → "compare …; weaker than
  sketched (C22b)".
- 1433–1452 lem:smn: → C18(1). Uses ≃, all strings, integers a_s,b_s≥1, and time linear in
  1+|e|+Σ|z_i|. Proof labelled outline with a pointer.
- 1474–1490 thm:kleene-two: → C18(2). Unary q, e_Q=s_{1,k}(p,p), ≃ pointwise, explicit
  a_K,b_K, and *linear* construction time; no claim about times or bytes. Proof: "polynomial
  time" → "linear time".
- 1571–1605 thm:ycode: → C18(3). Changes: empty variable context and one free self site;
  c_fix=9 bits (was O(1)); the length of the source unfold S; ready argument values with the
  exact +3 shift and the closure relation; (10.3) only for lambda-headed P on proper ground
  literals. Proof → outline (linked-site induction).
- **NEW 1607–1620** paragraph "Refuted: equation (10.3) for non-lambda heads", chip
  C22e·REFUTED, with the `If(head(nil),…)`, u=(true), f=9 counterexample.
- **NEW 1663–1673** (after 10.5): "D_{M,λ} is not total: FuelBound(1,λ)=1 at n=1". This
  paragraph also carries the **code finding**: the Julia term has the same defect
  (`src/compress.jl:80–93`, `src/ir/programs.jl:939–945`, ≥2 units at
  `programs.jl:907,955,1073,1084`), and it points to Thm `thm:total-diagonal`.
- 1724–1857, old thm:fixed-point-equivalence, its figure, proof and closing paragraph →
  - **NEW** paragraph "Refuted: the three presentations compute the same partial function",
    chip C22b·REFUTED. It gives the counterexample (M non-halting, λ=1, n=1, every code root
    needs at least 2 units, at least 5 for a lambda root under C20). It also states that the
    open question is agreement of budget-repaired diagonals.
  - `thm:fixed-point-equivalence` is now "Own-code equations of the paper and Kleene
    diagonals" (C18(4), C18·PROVED): O(L_0) sizes; |D_{M,λ}| = O(L_0+|S|+|F_C|), linear only
    for compact fields; thm:halting not included. The proof is an outline. The figure is
    kept, with a new caption.
  - **NEW** `thm:total-diagonal` "A total quoted diagonal and the games of its own
    compression", C21·PROVED, n≥0, items (i)–(iii) with their scope, and an outline proof.
  - Closing paragraph: "explains why those presentations differ in notation" → "same form of
    own-code equation; not one partial function (C22b)".
- 1862 caption fig:C-selfref-boundary: + "not total at n=1 (C22b); total diagonal Thm".

### `parts/part2b.tex`
- 13–33 §11.1: the "bounded trace = CEK trace padded to F+1 rows" text → "the CEK run is not the
  tableau; the tableau is the physical run of the single-head simulator U of driver+E, T+1
  rows, under P (e=16 from Thm 9.2)". Caption fig:trace-tableau (35) is updated to match.
- 37–75: the multitrack compilation paragraph → a note that the generic lemma is false.
  lem:transition-window → C19(1), chip C19·PROVED: one track, a single physical head and
  ω(l,c,r,c'), with an iff and no time bound. The proof is an outline.
  **NEW 65–75** paragraph "Refuted: the generic multitrack window lemma", chip C22c·REFUTED,
  with the two-head counterexample.
- 81–85 §11.2: W=O(|t|+|u|+F) and O(FW) → T in place of F (rows of U).
- 96–150 thm:l-succinct-sat → C19(2)+(3), chip C19·PROVED. Changes:
  - The external Bit-one acceptance and hypothesis P.
  - m=⌈log2(4F+J(T+1)W)⌉, and size poly(|v|,log(F+2),Q+1,σ+1); was poly(log n,log F,Q,σ).
  - **no Q≤F hypothesis** (the old proof used it).
  - Item 2: the decoupled relation with L=2^⌈log2 2max(1,F)⌉.
  - The majorant s=1+3aB^{b*}, and a sentence on the uniform theorem vs the instantiation.
  - The proof is an outline over U's tableau.
- **NEW 155–170** paragraph "Refuted: unconditional existence for every completion", chip
  C22d·REFUTED, with the diagonal FuelBound tariff counterexample; it notes that C20 fixes the
  tariff.
- 176–178: "the proof shows directly why a lambda evaluation trace has locality" → "through
  compilation; U's run, not the CEK trace".
- 199–200 placement paragraph: "the term accepts within fuel F" → "external call returns
  Value(1_Bit)".
- 267–275 decoupling paragraph: + the proved C19(3) details (L, M=2^m, address-0 completion,
  equalities, blank tail with even index positive, gt-10:1054–1057 and 1123 corrections).
- 306–310: "C19 at SKETCH" → "C19 PROVED, bridge C23 PROVED; Julia general contracts CITED".
- **NEW 312–377 §11.4 "External fuel and the bridge to answer reduction"**: thm:external-fuel,
  chip C23·PROVED, items (1)–(4) and the "Not claimed" clause; the proof is an outline.
  (This shifts Tseitin and occurrence-vector to §11.5 and §11.6.)
- 485–495 (former 387–396): "C5 only SKETCH; P_formula_structural an additional obligation" →
  "C5 PROVED (§12); P_formula_structural a *sufficient* check, not an obligation; at the paper's
  tuple the direct count suffices (C5 2(b))", plus the honest-table d≥8 sentence. Added
  `\label{sec:pcp-algebra}` at 498.
- 1235–1241 §14 intro: "thirteen … C16–C19 at SKETCH, not yet adversarially verified" →
  "reviewed, C16–C21 and C23 PROVED (with C20), C22a–e REFUTED".
- 1250–1255: "The general proofs here have not been reviewed" → scoped to the two row-less
  lemmas (level clauses proved as C7). The section map now has C18+C21 in §10 and C19+C23 in
  §11.
- 1263 caption fig:ladder: + "C16–C19 and new C20–C25 updated to 2026-12-01".
- 1281 caption fig:D-correspondence-description: "C19 sketch … not yet adversarially verified" →
  "C19 proved with C23; written, reviewed proofs".
- TB3 table:
  - 1296: C17 Sketch → C17 Proved; C20 Proved.
  - 1300–1302: "bounds preserved … in the direct reading (packed refuted)"; C17 Proved; C22a
    Refuted.
  - 1308: C16 Sketch → Proved.
  - 1310–1314: + single-head and C23 wording; C19, C23 Proved; C22c, C22d Refuted.
  - 1317: C19 Sketch → Proved.
- TB4–TB7 table fig:halt_f row 1574–1580: "Self-application, Kleene, YCode coincide" →
  "own-code equations; YCode on ready arguments; coincidence refuted; D_{M,λ} not total at
  n=1; total diagonal Thm". C18 Sketch → C18, C21 Proved; C22b, C22e Refuted.
- 1670–1676 §15.1 "Proved analytic statements": + C20, C16, C17, C18, C21, C19, C23; C22a–e
  refuted. 1679 "Cook–Levin asymptotics" → "for the paper's machine model (the 𝓛 version is
  C19, C23)".
- 1693 caption fig:final-accounting and 1812 caption fig:D-final-seal: + "not total at n=1
  (C22b); C21 total diagonal".
- 1791–1795 Final accounting: + "completely defined and realized; C16–C21, C23 proved; D_{M,λ}
  not total at n=1, replaced by C21".

### `figs/` (status text only, figures kept)
- `fig-ladder.tex:42` "C16--C19 SKETCH" (amber) → "C16--C21, C23 PROVED; C22a--e REFUTED"
  (green); `:46–47` date note + C16–C25.
- `fig-D-correspondence-description.tex:13` "C19 SKETCH; contracts CITED" → "C19, C23 PROVED;
  Julia contracts CITED".
- `fig-correspondence-map.tex:16` "C19 SKETCH" → "C19 PROVED".
- `fig-three-provenances.tex:24–26,34,36–43,62–65`:
  - Header and tag → "written, reviewed proofs, C16–C23" and "PROVED — C16–C21, C23;
    REFUTED — C22a–e".
  - "exponent 8" → 16; C21, C23 and C20 entries added.
  - The footnote "all at sketch" → proved/refuted, with "a proof is not an instance check".
- `fig-three-presentations.tex:15–18`: the green "same partial function" box → a dashed cited
  box reading "…: REFUTED (C22b)". "All three sizes O(|M|+log λ+1)" → "e_F,e_K O(L_0);
  D_{M,λ} O(L_0+|S|+|F_C|) (C18 PROVED)".
- `fig-resource-dictionary.tex:28`: `^8` → `^{16}`. This is a statement, not status. It is a
  one-character correction to match Thm 9.2.
- `fig-symbol-table.tex:43,46`: "the exponent 8" → 16, and "§11.5" → "§11.6" (renumbered by the
  new §11.4). This note text states a fact the theorem now contradicts.

## Build

From `docs/analytic/`: `pdflatex -interaction=nonstopmode -halt-on-error
analytic-underpinnings.tex`, run to a fixed point. Result:
- exit 0 and **104 pages** (was 98);
- **0 undefined references or citations**, no "Rerun" warning, **0 overfull boxes**.

The first attempt failed because `\statuschip` (TikZ) inside a `\paragraph{}` argument is a
fatal error. Chips now follow the paragraph title. Three overfull table cells were fixed by
splitting math lists. I checked visually pages 50 (Def 8.x and Table 1) and 57 (Thm 9.3 and
the C22a paragraph). I built in place, with no interference this time (per the orchestrator).

## Inconsistencies not changed, and why

1. **Figure bodies still showing the sketch's numbers** (lane: captions and status only). Their
   captions now say "superseded":
   - `fig-exponent-ladder.tex:21` derives "e_0=4, so exponent 8";
   - `fig-lambda-preservation.tex:9,16–19` shows the packed-reading calculation and `^8`.

   A later pass may redraw them for exponent 16, A from ⟨1⟩5.3, and the direct reading.
2. `fig-trace-tableau`, `fig-miniature` and `fig-succinct-circuit` still draw a CEK-flavoured
   tableau ("one Apply microstep at fuel F=1"; index width O(log F+log σ)). They remain as
   illustration. Only fig:trace-tableau's caption says the proved rows are those of U.
3. `fig-C-tmdelta-scan`/`fig-loop-term` bodies show the bound 8(|m|+k+2). That bound is true
   (1+|m| is below it), so they are left as is.
4. The §8.1–§8.4 prose (the grammar's `Tuple`, the generic contract, the Fix paragraph) is
   kept as the original presentation. §8.5 says the definition supersedes it where they
   differ, rather than rewriting each sentence.
5. (10.4)/(10.5) and fig-psi-ml are kept as the term the code builds. They are marked not
   total at n=1 in the text right after (10.5), not in the display itself.
6. `fig-correspondence-map.tex` has no rows for C16–C18 or C20–C23. I added none (its invariant
   only requires agreement where a row exists).
7. The Julia code finding (C21 code fact) is printed in the doc. `src/` is out of lane, and the
   implementation still uses `FuelBound(n,λ)`.

## Repair r1 (verdict `verdicts/analytic-doc-proofs-r1.md`, FAIL(AD-r1-1) + AD-r1-2..7)

I re-read `part2a.tex` from disk first; brief 131's redraws of `fig-exponent-ladder` and
`fig-lambda-preservation` are untouched.

- **AD-r1-1 (MAJOR)**, `docs/analytic/parts/part2a.tex:1262–1276`. (9.4) is restated as the
  **doubling-driver bound**, chosen because it is the bound C17's reverse direction actually
  proves (`proofs/C17-machine-term-bridge.md` ⟨1⟩5, ⟨2⟩2):
  - `Time_D(n) <= 3C'4^16(|t|+f_D(n)+1)^17`, for the fixed `C' >= C_L`, with
    `B=max(1,|t|,f_D(n))`, at most `2B+1` trials, each costing `C'(4B)^16`;
  - the text also says that item 2 bounds only one direct trial, and that an exponent-16 total
    bound with `C_L` is not claimed.

  The matching changes elsewhere:
  - Dictionary cell `part2a.tex:1336–1339`: the per-trial bound `C_L(|D|+f+1)^16` at budget
    `f`, plus the doubling-driver bound (9.4).
  - `figs/fig-resource-dictionary.tex:28`: the same `3C'4^16(…)^17` bound, since my phase-B
    `^{16}` there had the same defect.
  - Caption `part2a.tex:1322`: "exponent 16 per direct trial and 17 for the doubling driver".
- **AD-r1-2**, `part2a.tex:909`: "C16 A--B" → "C16 A--C".
- **AD-r1-3**, `part2a.tex:1709–1713`: the Julia 5-byte Fix size is relabelled "Code remark: in
  the Julia byte codec … 5 bytes; … not the analytic c_fix=9 bits of Def. 8.6 / Thm 10.3".
- **AD-r1-4**, `part2a.tex:1726–1732`: added that the adjudication concerns `DESIGN.md` §1.1
  and the Julia `Compressor` only. The analytic term (10.4) keeps `ans` and `F_C`. C18(4)
  counts the size of `F_C` and records that it is unbounded over all sufficient literals. The
  term is not total at n=1 (C22b); the total diagonal is Thm `thm:total-diagonal`.
- **AD-r1-5**, `docs/analytic/parts/part2b.tex:243` (caption of `fig:miniature`): added
  "Schematic: rows are those of the single-head simulator U (Lemma 11.1), not CEK
  configurations".
- **AD-r1-6**, `part2a.tex:1833–1837` (Thm `thm:total-diagonal` (iii)): added C21's uniqueness
  counterexample, a constructor altered only at λ=1 on inputs with |V|>1 having constant fixed
  points i_0, i_1, with a pointer to the proof.
- **AD-r1-7**, `part2a.tex:1192–1195` (Thm `thm:tm-to-l`): the input is now named as the
  packed single List(Bytes) rail block of Def. 8.6, with |enc|=2X+2k (C20); the five decider
  components still initialize five zippers.

Build: I ran `pdflatex -interaction=nonstopmode -halt-on-error analytic-underpinnings.tex`
three times in `docs/analytic/`:
- exit 0 on every pass, **105 pages**;
- **0 undefined references or citations**, no Rerun request, 0 overfull boxes.
