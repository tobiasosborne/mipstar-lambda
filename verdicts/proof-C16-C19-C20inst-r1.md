# Verdict: C16–C19 and C21 instantiated on C20 (hypothesis-free rows), round 1 (single round)

## 1. Header

- **Claims:** C16, C17, C18, C19 (the appended sections "Instantiation on C20 (2026-12-01)") and C21 (conditional row → unconditional). C23 was added by the orchestrator mid-task as optional (§7).
- **Briefs:** `briefs/128-c16-c19-c21-instantiation-reviewer.md`, template `briefs/112-proof-reviewer-template.md`, rules `briefs/106-proof-campaign-common.md`. I did not read any `briefs/*.last.md`.
- **Files reviewed:**
  - `proofs/C16-l-semantics.md`: 101 lines, read in full. Instantiation at 97–101.
  - `proofs/C17-machine-term-bridge.md`: 131 lines, read in full. Instantiation at 125–131.
  - `proofs/C18-self-reference.md`: 116 lines, read in full. Instantiation at 110–116.
  - `proofs/C19-cook-levin-L.md`: 127 lines, read in full. Instantiation at 121–127.
  - `proofs/C21-fixed-point-presentations.md`: 70 lines, read in full.
  - `proofs/C20-L-specification.md`: read in full at 76 lines, then re-read §§4–6 after the r1 nits were applied (85 lines).
  - `proofs/C20-L-realization.md`: 91 lines, read in full.
  - `proofs/C23-external-fuel-sufficiency.md`: 68 lines, read in full.
  - `verdicts/proof-C20-r1.md`, `verdicts/proof-C21-r1.md`: read in full. `verdicts/proof-C22-C23-r1.md`: only its C20- and C23-related findings and decisions.
  - `claims/CLAIMS.md` rows C16–C21 and C23.
  - `ground-truth/gt-03-prelim.tex:37–167`; `ground-truth/gt-12-compression.tex:20–55, 540–552`.
- **What I ran:** one Python script, `/tmp/claude-1000/c128/chk.py` (under a second). It checks:
  - `|I(1)|=5`, so `c_fix=9`;
  - the C21 inner thunk path `3+3+1+1+1=9 ≤ 32`;
  - C23's `T+15+h ≤ 28+σ+11T` over all lengths `≤T`, for `T≤7` and `|d|≤3`.

  All checks passed. Nothing else was run: no git, no test suite, no package load, no pdflatex.

## 2. Method

For each claim I checked three things:

1. **Is each discharged leaf what the cited C20 step proves?** I read the C20 step itself and compared it with the C20 verdict's statements on M, R, H, V, P, C16 A–C and C18 A–B.
2. **Does the original proof depend on any choice that C20 makes differently?** I checked each of these against every step that uses it:
   - Fix readiness in operand slots (C20-r1-1, now Spec:25);
   - the codec, including its derived diagnostic bits and sort fields;
   - the re-tariffed `halts_within` `S+(1+j)L^6`;
   - the metered `FuelBound` `S+(2B−1)+(LB)^6`;
   - the List(Bytes) packed convention;
   - the charged emission;
   - the read-only input tapes of the C20 paper machine.
3. **Is every remaining leaf of an allowed kind?** The allowed kinds are a definition, a theorem input, or a cited paper statement.

## 3. Objections

There are no MAJOR objections. All five objections are MINOR. Each is a missing scope sentence; none changes a statement, a constant or a proof step. The authorized rows in §6 already contain the sentences these objections ask for.

**C16C19-r1-1 (MINOR) — C16: the instantiation does not name the C20 domain for clauses (3) and (4).**

- **Location:** `proofs/C16-l-semantics.md:99`, "matching encodable literal arguments u", and the substitution sentence.
- **Finding, clause (3):** under C20, the packed external entry is defined only for "string, bit, natural, such products and the single-list convention" (`proofs/C20-L-specification.md:25`). A tuple with an arrow-sort or code-sort component has no packed encoding. So "encodable" has to mean exactly this set.
- **Finding, clause (4):** C20's sorting has two features that bear on the splice:
  - A good Fix or Quote is formed in the empty external context (Spec:15). So in a C20-sorted template no free site lies under a good Fix or Quote. A "template" with a hole inside a Fix body is not C20-sorted; its raw Fix is tagged bad.
  - The derived local-format and ready-signature bits and the good/bad tags all have fixed width (Spec:11, 19).
- **Consequences, which I checked:**
  - The size identity holds unchanged, even for a raw splice. A bad→good retagging keeps four bits.
  - The sort clause holds because every ready-signature bit compares declarations, and the declarations are unchanged at a replaced leaf.
  - Realization ⟨1⟩5 (`proofs/C20-L-realization.md:83`) says the same.
- **Fix demand:** add one sentence to line 99 naming the packed domain and stating that the C20 codec's diagnostic fields are fixed width.
- **Surviving statement:** unchanged.

**C16C19-r1-2 (MINOR) — C17, C18, C21: paper statements about descriptions are applied to the C20 codec without saying so.**

- **Location:**
  - C17 ⟨2⟩5–6 (`proofs/C17-machine-term-bridge.md:83–87`) and the forward size bound, measured in `|V|≤λ`;
  - C18 statements 1, 2 and 4 and their instantiation (`proofs/C18-self-reference.md:112–114`);
  - C21 ⟨2⟩1–2, which says "Use the same fixed paper encoding at both sides" (`proofs/C21-fixed-point-presentations.md:18`).
- **Finding:** C20 verdict downstream note 2 (`verdicts/proof-C20-r1.md:182`) requires every row that uses gt-03:116–124 or 144–167, or gt-12, with the C20 relative-row codec to say that it takes that codec as the paper's "reasonable" encoding (gt-03:77–83). The instantiation sections of C17 and C18 are silent on this.
- **What does support these uses:**
  - The linear size and print time of the paper's hardwiring in the C20 codec are proved by C20 Realization ⟨1⟩2.4 (`proofs/C20-L-realization.md:41`). Per-bit states have fixed encoded length `h1`. The text there extends this explicitly to "an independent packing hardwiring as in gt-03:144–167 … for a fixed-arity packing/universal driver".
  - The partial-function identity `M_a(y)≃M(a,y)` rests on C18 ⟨2⟩1's faithful driver, which can be written in the explicit C20 table codec. It also rests on the cited gt-03:144–153. C20's read-only input tapes (Spec:66) mean the hardwired value sits in private storage, and this is exactly gt-03:155–157's "computes the encoding … on the work tape".
  - gt-12 `thm:compression`, `lem:compress-independent-samplers` and `lem:lambda` remain cited paper theorems, applied to C20-codec descriptions as the paper's encoding.
- **Status of the remaining leaves:** each is a paper statement cited by line range, which is an allowed kind. Only the scope sentence is missing.
- **Fix demand:** add one sentence to the instantiation sections of C17 and C18 naming C20 ⟨1⟩2.4 for hardwiring size and time, and stating the "reasonable encoding" scope.
- **Surviving statement:** unchanged.

**C16C19-r1-3 (MINOR) — C17: the packed initializer under C20.**

- **Location:** C17 Amendment M, the "entry has one tuple parameter z … initializer scans that representation" passage (`proofs/C17-machine-term-bridge.md:24`); instantiation at line 127.
- **Finding:** under C20, the loader installs the decoded List(Bytes) as one literal operand. The rail block has one terminator per string (Spec:25), so `|enc|=2X+2k` exactly, as C17 ⟨2⟩6 uses. The term's initializer then walks a list of k Bytes values, not the rail pairs.
- **Effect on the bounds:**
  - The initialization charge stays within `I(s+X+k+1)`, since only fixed-charge list, string and zipper operations are used (Realization ⟨1⟩2.3, `:39`).
  - `h ≤ 3+a_0s+b_0+2X+2k` is unchanged.
  - The constants are independent of k because the tapes form a list of identical zipper sort (C20 verdict, "M").
- **Fix demand:** one sentence in the C17 instantiation saying the packed simulator uses Spec:25's single-list convention.
- **Surviving statement:** unchanged.

**C16C19-r1-4 (MINOR) — C18: the leaf inventory still describes C17 as SKETCH.**

- **Location:** `proofs/C18-self-reference.md:100` ("C17 is SKETCH. … the unreviewed proofs/C17…") and ⟨2⟩4 (`:86`, "In the unreviewed C17 proof").
- **Finding:** the instantiation at line 116 says C20 discharges C17's interfaces for this optional corollary. The cited lines still call C17 unreviewed. C17 is PROVED (`claims/CLAIMS.md:27`), and after this verdict it is instantiated on C20.
- **Fix demand:** update the wording to "C17 (PROVED; on C20 its M, R, H hold)". The corollary stays outside statements 1–4.
- **Surviving statement:** unchanged.

**C16C19-r1-5 (MINOR) — the dependency cycle C16/C17/C18 ↔ C20 must be stated as well-founded.**

- **Location:** depends-on columns. The C20 row depends on C16, C17 and C18; after this verdict, C16, C17 and C18 depend on C20.
- **Finding:** this is not circular reasoning. C20 cites only the uniform clauses: C16's replay and splice induction under A–C (`proofs/C20-L-realization.md:89`), C17 ⟨1⟩1 and ⟨1⟩5 under M, R, H, V, and C18's linked-site induction. None of these depends on C20. The instantiation clauses are then obtained by checking C20's definitions against those hypotheses. The cycle is only well-founded if each row keeps its uniform theorem and marks which clause uses C20.
- **Fix demand:** keep the uniform statements in the rows (done in §6) and add one sentence there.
- **Surviving statement:** unchanged.

## 4. What holds (checked)

### C16

Conventions A–C are definitions of C20:

- **Paid push/pop/return.** Spec:29. A Fix value reached as control pays the return. A good Fix in any operand slot is a value with no forcing charge (Spec:25, after C20-r1-1). C16's table (`:43`) only requires that a formed Fix in an operator slot be ready, and its determinacy and replay arguments are uniform over any fixed deterministic table. So the r1-1 reading changes no C16 step.
- **Errors.** A bad Fix gives a one-unit TypeError. A linked self lookup costs 1.
- **Guard-only If.** Spec:33. This is one of C16 B's two admitted readings.
- **FuelBound charge.** It depends only on its operands (Spec:58). It is positive (`S≥1`), and it is "independent of every active ledger". So it is in C16 B's admitted class.
- **Delimiter.** The prepaid delimiter is C16 B's first variant, used throughout C20.
- **Static scope.** Free sites, with Fix discharging its own site (Spec:15). This is C16 C.

**Clause (1).** Determinacy and trichotomy are C20 Spec §6 (`:72` in the 85-line file): every nonterminal action requests a positive amount.

**Clause (2).** Monotonicity needs every charge to be a function of nonfuel data. This holds:

- `halts_within`'s `j` comes from the operands.
- Ledger saturation (Realization ⟨2⟩2, `:71`) is implementation bookkeeping. It leaves the semantic budget and the first unaffordable tick unchanged, as I checked against Spec:36–37.

**Clause (3).** By Spec:25, h is reserved, `f<h` times out, and otherwise the direct literal experiment runs at `f−h`. With `d=ser(t)` canonical and u in the packed domain, no malformed-input TypeError arises. The equality is then by definition plus the rail inverse in Realization ⟨1⟩1.5.

**Clause (4).** See C16C19-r1-1.

**Remaining leaves:** closedness, finite fuel, the matching interface, the typing derivation, exact coverage, closed sort-correct replacements and affine free sites. All are theorem inputs.

### C17

- **M** is Realization ⟨1⟩2.1–2.3:
  - TMDelta and `halted` cost `1+s ≤ 8(s+k+2)`;
  - the zipper, list and string operations have unit charge;
  - there is one literal with payload `≤3s+3`;
  - k is discovered through a list.
- **The 1+s state test fits C17's bound.** C17 ⟨2⟩5 bounds the state test by `O(s)` per iteration inside `LK`, `K=s+k+1`. C20's `halted` at `1+s ≤ K` fits.
- **The recursion schema.** C17's `Eval(self_code,(C'),FuelLiteral(J))` uses only FuelLiteral. The re-tariffed FuelBound never enters statement 1. The fixed-J path is re-counted under C20 in §5 below; it is 9 units plus the prepaid delimiter.
- **R** is Realization ⟨1⟩1 and ⟨1⟩3:
  - per-unit work `≤r` for every family, including failure and interrupted invocations;
  - the six-cursor `L^6` clock;
  - `halts_within` decided online with `S+(1+j)L^6`;
  - FuelBound's `2B−1` tally and `(LB)^6` clock, with an exact power of length `≤2LB` computed in `O((LB)^4)`.
- **FuelBound inside C17's R-based evaluator.** C17 lines 17 and 72 assumed a unit FuelBound with capped bookkeeping. Under C20, FuelBound is a metered phase whose records are paid per tick. So C17's record bound `R=bN` is unchanged. The instantiation's sentence on lines 17 and 72 is correct.
- **H** is Realization ⟨1⟩2.4.
- **The evaluator and the language part of V** are ⟨1⟩4, with exponent 16 (C20 verdict "The exponent 16").
- **Reverse rescaling.** It now needs only totality at every `n≥1`, size `≤λ` and a schedule `≤n^λ` for `n≥2` (including emission). These are theorem inputs. The instantiation states them exactly.
- **Forward direction.** C20's charged emission adds at most `T+2` units on a T-step run (Realization ⟨2⟩3, `:39`). This is inside `c_1(s+k+1)(T+1)`. The index arrives as a Nat cursor and is read through `natDigits` at unit cost.

### C18

- **c_fix.** The C20 Fix node has no declared-sort field and no local bit (Spec:19). So `c_fix=4+|I(1)|=9` exactly. I checked `|I(1)|=5`.
- **Size of the splice.** Replacing the self Hole by `Quote(D)` touches no good Fix or Quote ancestor, because the site is executable (Spec:15). Diagnostics are fixed width. So the splice length formula holds.
- **Amendment A is C20 Spec:32.** Pay 3, bind the lexical link to `Code(original Fix)`, and resume the ordinary Apply under the caller's continuation.
- **Hole and Quote are both nonvalues with one-unit lookups** (Spec:25, 31, 35). So the push/pop treatment at the exceptional leaf is identical on the two sides.
- **Code values from the self link and from `Quote(D)`** have different source intervals but identical canonical bits. Every code primitive charges by those bits (Spec:43, 56–57). `Specialize` charges `1+|P|+Σ`.
- **Ground observation.** No primitive compares closures or observes environments (Realization ⟨1⟩5, `:85`). So ⟨2⟩4's relation is preserved.
- **Amendment B:** guard-only If and lexical FuelBound operands are Spec:33 and 36.
- **Statement 4 at `n=1`** (no bit from an inner budget of 1), recounted under C20:
  - A Lambda code root needs push + create + pop + beta + return, at least 5 units, before any bit.
  - A good Fix root needs 3 just to unfold.
  - Every other root needs at least a push.

  Inner OutOfFuel aborts the whole computation (Spec:36). The refutation therefore stands on C20.
- **Term size `O(L_0+|S|+|F_C|)`** holds with C20's fixed sort fields and `|W(s)|≤3s+3`.

### C19

- **P** is Realization theorem (1) plus ⟨2⟩6: accept exactly the tagged Bit-one outcome. A non-arrow Fix with a Bit declaration gets tag 11 and is rejected. `e=16`.
- **The packed five-tuple.** The Nat index is rail-encoded from its canonical digits, with `0` for zero, which is C19's "one digit for zero". So `|enc_5(u)|=2(|v|+|x|+|y|+|p|+|q|)+10`. The ⟨1⟩1.1 test `h_0>F` agrees with Spec:25's timeout priority.
- **E inside C19's driver.** U is a fixed three-input machine on `(d,enc_5(u),bin F)`, with `N=1+|d|+|enc|+F` in the fuel value. This is exactly how ⟨1⟩2.3 calls E.
- **⟨1⟩6.** Its diagonal FuelBound countermodel concerns other C16 completions. C20 fixes the FuelBound tariff, so it does not apply here. The row keeps it as a statement about general completions.
- **Remaining premises:** the declared interface, canonical matching data and the size bounds. These are inputs.

### C21

- **C21's use of C20 matches C20 as reviewed.**
  - The term uses `halts_within`, `code_bits`, `natDigits`, `litBytes`, `litMachine`, the zipper operations, TMDelta/`halted` and `FuelLiteral(32)`. It does not use FuelBound.
  - The inner path is: Fix ready in the operator slot, unfold 3; force the lambda 3; beta 1; nullary closure 1; return 1. That is 9 ≤ 32, with the delimiter prepaid.
  - The self site h is an operand of `code_bits`. It is executable and lies outside the sealed simulator G, which binds its own site. So under Spec:15 the body has exactly one free site.
  - The r1 nits r1-1 to r1-5 are applied. The file now quantifies `n≥0`, states the single recursive site and marks the native variant as a remark.
- **Re-tariffed time bounds (C20 verdict downstream note 1).** C21 ⟨2⟩1 already cites the C20 tariffs (Spec:43–57, which includes line 55). The guard costs at most `S+(1+n)(1+|M̄|+|bin n|)^6` units and `code_bits` costs `S+(1+|d|)^6` with `|d|=O(b_M+|bin λ|)`. Both are polynomials in `b_M, n, λ`. W's run is polynomial by gt-12:26–39, simulated at bounded fuel per transition. J(d)'s physical time is at most `(⌈log_2 D⌉+1)·C(1+|d|+2D)^16` plus resets.
- **The parameter choice.** ⟨2⟩2's C is defined existentially, as a dominating constant of these fixed polynomials. The higher degrees only enlarge C, and C remains independent of M, λ and n. `lem:lambda-bound` (gt-12:542–550, re-read) needs only `λ ≥ 4max{(4C)^{8C}, C log C'}`, which ⟨2⟩2's `λ=2^{D_0}b_M^{2C}` gives for any fixed C. So the parameter choice still goes through.
- **The C21 r1 verdict's other checks** (game equality via prefix coarse-graining, dichotomy, uniqueness counterexample) do not involve C20 tariffs and stand.
- **Remaining leaves:** paper theorems cited by label and line range, plus input data.

### Citations

I opened every C20 step cited by the four instantiation sections: ⟨1⟩1.2–1.5, ⟨1⟩2.1–2.4, ⟨1⟩3, ⟨1⟩3.4–3.6, ⟨1⟩4.1–4.6 and ⟨1⟩5. I also opened every internal line reference in those sections: C16:86–87; C17:17, 72, 103–107, 116; C18:98, 100; C19:7, 110, 111. Each says what it is cited for.

## 5. Decisions

- **C16: PROMOTE.** Condition: C16C19-r1-1 applied to `proofs/C16-l-semantics.md:99`.
- **C17: PROMOTE.** Conditions: C16C19-r1-2 and r1-3 applied to `proofs/C17-machine-term-bridge.md:125–131`.
- **C18: PROMOTE.** Conditions: C16C19-r1-2 and r1-4 applied to `proofs/C18-self-reference.md:86, 100, 110–116`.
- **C19: PROMOTE.** No conditions.
- **C21: PROMOTE to unconditional.** No conditions: C20 is PROVED, C21's r1 nits are applied, and its use of C20 is as reviewed.
- **C16C19-r1-5** is satisfied by the rows below.

## 6. AUTHORIZED rows

| C16 | (Semantics of `L`; uniform theorem and its hypothesis-free instantiation on C20) **Uniform theorem.** For the language `L` of `docs/analytic/parts/part2a.tex` §8 (311–872), with a fixed primitive registry and codec, and for any completion of its omitted evaluation/administrative rules satisfying conventions A–C of `proofs/C16-l-semantics.md` (either reading of If — strict value branches or guard-only; any positive charge for the auxiliary fuel operations; one delimiter-accounting variant used consistently; a Fix body with a free variable is a one-unit TypeError; a linked `self_code` lookup costs one): (1) every state reachable from an initial configuration of a closed raw term has at most one successor, and for every closed raw term `t` and finite fuel `f` the run ends in exactly one of `Value(v)`, `TypeError`, `OutOfFuel`; in particular `eval_L(t,u;f)` = run of `Apply(t,ū)` for closed function syntax `t` and a literal tuple `u`; (2) for every `g>=0`, if the run at `f` returns a value or type error with total charge `c<=f` (the sum of paid charges, equal to the number of transitions only under unit expansion), the run at `f+g` returns the identical result with the same charge sequence and total `c`, leaving ambient fuel `f-c+g`; (3) for a closed function term `t` and a tuple `u` with a canonical external encoding, with `d=ser(t)` transmitted as bits and `h(d,u)=3+\|d\|+\|enc(u)\|` the DEFINED, wholly prepaid front-end tariff (§8:782–789), the **external** call `Eval_L(d,u;f+h)` and `eval_L(t,u;f)` have the same outcome for every `f>=0`, timeouts included, and on a value or type error of direct charge `c` the external charge is exactly `h+c`; a timeout need not exhaust the ambient budget, and the internal term `Eval(Quote(t),ū,·)` is a different experiment, not covered; (4) for a finite well-scoped template `P` with `Γ;H ⊢ P:A` under the affine free-site discipline and `σ` with domain exactly `H` mapping each `h` to closed syntax of sort `A_h`, `P[σ]` is unique, capture-free, has no free holes and sort `A` in `Γ`, and `\|P[σ]\| = \|P\| - sum_h \|Hole(h,A_h)\| + sum_h \|σ(h)\|` exactly (hence eq. 8.4); with repeated hole names both sums run over sites; under a literal GLOBAL hole-name reading, membership additionally needs the multiplicity condition of ⟨1⟩4.4. **Instantiation on C20 (hypothesis-free).** For the language of C20 (`proofs/C20-L-specification.md` §§2–4), conventions A–C hold by definition (paid push/pop/return, a good Fix ready in every operand slot, bad Fix and residual Hole are one-unit TypeErrors, linked lookup 1, guard-only If, operand-only positive FuelBound tariff, prepaid delimiter, free-site scope; C20 Spec §3, Realization ⟨1⟩5). Hence (1)–(2) hold for every closed raw C20 term; (3) holds for closed function syntax `t` with `d=ser(t)` in the C20 codec (derived diagnostic bits included) and every `u` in C20's public packed domain (Bit, Nat, Bytes, ground products of these, the single List(Bytes) convention; rail codec, inverse by Realization ⟨1⟩1.5), with `h=3+\|d\|+\|enc(u)\|`; (4) holds for templates sorted under C20 Spec §2 (no free site lies under a good Fix or Quote; diagnostic fields have fixed width, so the size identity is unchanged). C20 uses only the uniform clauses above, so the dependency C16↔C20 is well-founded. Leaves: CITED — §8 definitions (syntax, codec, CEK charges, front-end tariff `h`, Fix `c_Y=3`), DESIGN.md §1.1, definitions.md; for the instantiation, C20 (PROVED) Spec §§2–4 and Realization ⟨1⟩1.2–1.5, ⟨1⟩5. ASSUMED — for the uniform theorem, the completion A–C as its scope; for the C20 instantiation only theorem inputs (closed term, finite fuel, matching packed interface, typing derivation, exact coverage, closed sort-correct replacements, affine free sites). Not claimed: Lemma 8.5's microstep bound as a runtime bound for a concrete specializer, any bit-time bound for exponentiation or for a decoder (physical time is C20's separate theorem), any exact common cost across different completions. The implementation (TB3, `src/ir/programs.jl`) instantiates `L` with a coarser charge (context navigation folded), a byte-unit fixed-width codec; `c_Y = 3` is now the analytic value (brief 63) and the remaining deviations are the folded context navigation, the byte unit, and the `Eval` contraction, which charges the full front-end overhead `h(d,u) = 3 + \|d\| + \|enc(u)\|` at every `Eval` — including one applied to an internal `Quote` — where part2a §8.3 charges two units for installing and removing the delimiter (`verdicts/tb3-r2.md` N11); TB3 is evidence for that instantiation, not for §8's or C20's constants (`verdicts/tb3-r1.md` N3); further Julia departures from C20 are listed in `verdicts/proof-C20-r1.md` §5. TB4 caveat (`verdicts/tb4-r1.md`): TB4's fixed-point instance lies outside the affine-hole discipline (`lambda` occurs at two hole sites and is closed by `substitute`, not `specialize`), so its size law sums over hole sites; TB4 is evidence for the fixed-point/YCode clause only, not for C16's monotonicity or `Eval_L` overhead clauses, which remain TB3's evidence. | PROVED | C20 | `proofs/C16-l-semantics.md` (for `docs/analytic/parts/part2a.tex` §8.3–§8.4, Theorems 8.2–8.4, Lemma 8.5; instantiation at lines 97–101) | — | `verdicts/proof-C16-r1.md`; `verdicts/proof-C16-C19-C20inst-r1.md` |

| C17 | (Costed machine/term bridge, amended; uniform theorem and its hypothesis-free instantiation on C20) Fuel in analytic CEK units, `s=\|M̄\|`, `X=Σ\|x_i\|`. **Uniform theorem.** (1) Under interface M of `proofs/C17-machine-term-bridge.md` (fixed-charge list/zipper/bit operations, one literal machine table, TMDelta charge `<=8(\|m\|+k+2)`, thunked or guard-only If) there are fixed integers `a_0,b_0,c_0>=1`, independent also of the arity `k`, and an effective map `M -> t_M` such that for every valid k-input paper machine `M`, every input tuple `x` and every `T>=1` bounding its halting time, `t_M` is closed, `\|t_M\|<=a_0 s+b_0`, and the external call `Eval_L(ser(t_M),<x>;F)` with `F=c_0(s+k+1)T(T+X)` returns `M(x)` (all-blank convention included); on a divergent input no finite fuel gives a value. (2) Under R (bounded-record microprograms with at most `r` instructions per charge unit for every reachable primitive, runtime Specialize, dynamic-code and sort test; adjacent-only input access; explicit acyclic outputs) a fixed three-input machine `U_L` of constant length returns, on admitted `d` and matching encoded `u`, the result of `Eval_L(d,u;f)` in time `<=C_L(\|d\|+\|enc(u)\|+f+1)^16`; with H (literal-code loader of size `<=h_1\|d\|+h_2`, time `<=h_3(\|d\|+1)`) the driver for each fixed verifier arity has time `<=C_L(\|t\|+f+1)^16` in direct fuel `f`, independent of unread input; without H, the paper's subroutine and hardwiring conventions give some fixed exponent `E>=16`. (3) Under the direct reading V and verifier totality (a value of the declared sort at some finite direct fuel on every call, `n=1` included), one integer `A` (⟨1⟩5.3) maps λ-bounded paper verifiers to `Aλ`-bounded L-verifiers and L-verifiers satisfying R and V to `Aλ`-bounded paper verifiers, preserving index and input/output function. All constants depend only on fixed registry data, loader and drivers, never on `M,t,d,u,x,f,V,λ,n`. **Instantiation on C20 (hypothesis-free).** For the language and paper codec of C20, M is C20 Realization ⟨1⟩2.1–2.3 (TMDelta/halted at `1+s<=8(s+k+2)`, payload `<=3s+3`), R is ⟨1⟩1 and ⟨1⟩3 (including `halts_within` at `S+(1+j)L^6` and the metered FuelBound power, which replaces the unit FuelBound of C17 lines 17 and 72), H is ⟨1⟩2.4, and the evaluator and the language part of V are ⟨1⟩4 with exponent 16. Hence: (1) holds for every valid k-input machine in the C20 codec, with the packed single List(Bytes) rail block (`\|enc\|=2X+2k`); (2) the fixed `U` returns the tagged Bit/Bytes/Nat/TypeError/OutOfFuel outcome within `C(1+\|d\|+\|enc(u)\|+f)^16`, and for each fixed verifier arity the literal driver has size `<=h_1\|d\|+h_2`, loads in `<=h_3(1+\|d\|)` and runs a direct trial within `C(1+\|d\|+f)^16`, independent of unread input; (3) the universal `A` rescales λ to `Aλ` in both directions under direct entry with charged emission, the reverse direction requiring only the input premises: totality at every `n>=1` on all decider strings and legal sampler calls, size `<=λ`, and a sufficient schedule (emission included) `<=n^λ` for `n>=2`. Paper statements about descriptions (gt-03:96–167 universal simulation and hardwiring, gt-05 bounds) are applied with the C20 codec taken as the paper's "reasonable" encoding; their linear-size hardwiring in that codec is C20 ⟨1⟩2.4. C20 uses only the uniform clauses above (C17 ⟨1⟩1, ⟨1⟩5), so the dependency C17↔C20 is well-founded. REFUTED as sketched: with fuel measured by the quoted packed call (9.2) over all decider inputs, no `A` works (a one-transition decider at `n=2` with `x=0^l`, `2l>2^{Aλ}`: the front-end charge `h` alone exceeds `n^{Aλ}`). Not established: exponent 8 or `2max{4,1+max_p e_p}` from §8's numerical primitive contract (countermodels in ⟨1⟩2); external results that are closures or code values. Code fact: the project's Julia registry does not satisfy R or the C20 tariffs (`halts_within` at `1+steps`, DESIGN.md:69–70; absent list/zipper/TMDelta families; `verdicts/proof-C20-r1.md` §5). Leaves: CITED gt-03-prelim.tex:46–85,96–137,144–167; gt-04-cl.tex:35–57,572–601; gt-05-games-normalform.tex:612–654; part2a.tex §8:370–479,600–720,777–789 and §9:887–934,1129–1153; DESIGN.md:45–76; C16 (PROVED); C20 (PROVED) Realization ⟨1⟩1–⟨1⟩4. ASSUMED: for the uniform theorem, interfaces M, R, H, V as its scope; for the C20 instantiation only theorem inputs (a valid machine and halting bound `T`; verifier totality, size and schedule). Written derivations only; no Julia implementation claim. | PROVED | C16, C20 | `proofs/C17-machine-term-bridge.md` (amends `docs/analytic/parts/part2a.tex` §9.1–§9.3, Theorems 9.1–9.4; instantiation at lines 125–131) | — | `verdicts/proof-C17-r1.md`; `verdicts/proof-C16-C19-C20inst-r1.md` |

| C18 | (Description-level self-reference with size accounting; narrowed in `proofs/C18-self-reference.md`; uniform theorem and its hypothesis-free instantiation on C20) (1) For fixed `r,k>=1` the s-m-n printer `s_{r,k}` (iterated paper hardwiring of `e,z_1..z_r` into a fixed faithful driver) is a total string map with `phi^{(k)}_{s_{r,k}(e,z)}(x) ≃ phi^{(r+k)}_e(z,x)` for every description `e` and all strings `z,x` (`≃`: both halt with equal output, or both diverge), `\|s_{r,k}(e,z)\| <= a_s(\|e\|+sum_i\|z_i\|)+b_s`, constructed in time linear in `1+\|e\|+sum_i\|z_i\|`; `a_s,b_s>=1` depend only on `r,k` and the hardwiring convention. (2) For `k>=1` and a unary description `q` computing a map `Q` total on `k`-input descriptions, `e_Q=s_{1,k}(p,p)` satisfies `phi_{e_Q} ≃ phi_{Q(e_Q)}` pointwise, with `\|e_Q\| <= a_K\|q\|+b_K` (`a_K=2a_sa_1`, `b_K=2a_sb_1+b_s`), in linear construction time; no equality of running times or bytes is asserted. (3) For a sorted template `P:A` with empty variable context and exactly one free site `self_code:Quoted(A)`, `YCode(P)=Fix(P)` is closed with `\|Fix(P)\|=\|P\|+c_fix` and the source unfold `S=P[self_code -> Quote(Fix P)]` has length `\|P\|-\|Hole(self_code,Quoted(A))\|+\|Quote(Fix P)\|`; under C16 conventions A–C and C18 Amendment A, for every matching tuple of ready argument values and every `f>=3`, the direct runs of `Fix(P)` at `f` and of `S` at `f-3` have the same outcome tag (timeouts and type errors included), every completed value/error run costs exactly 3 more on the `Fix` side, and values agree up to the closure relation of the proof (bits are equal); for lambda-headed `P` this includes direct calls on proper ground literal arguments (eq. 10.3); for other heads it is not claimed (C22e). (4) For a paper machine `M` and `λ>=1`, with `L_0=1+\|M\|+\|bin λ\|`, the paper diagonal `e_F=H(F,M,bin λ)` (gt-12 fig:halt_f) and the Kleene diagonal `e_K=s_{1,5}(p,p)` for `Q_{M,λ}` both have length `O(L_0)` with universal constants; each satisfies its own-code equation on every `(bin n,x,y,a,b)`, `n>=1`; `e_F` is a fixed point of `Q_{M,λ}`; gt-12 lem:dhalt-values follows for either diagonal from its own equation and the cited common sampler. The literal term `D_{M,λ}=YCode(Psi_{M,λ})` has size `O(L_0+\|S^L_λ\|+\|F_C\|)`, linear only for compact sampler and budget fields (the sources bound the sampler only by `polylog(λ)`; over all sufficient `F_C` literals the size is unbounded). REFUTED and not claimed: §10 thm:fixed-point-equivalence's three-way pointwise equality (at `n=1`, `FuelBound(1,λ)=1` and no decider term returns a bit within one inner unit; even with repaired budgets two fixed points of one transformer need not agree and Compress is description-sensitive). No running-time comparison among the three is claimed. The halting-game conclusion (gt-12 thm:halting) is not proved here: it needs gt-12 lem:lambda and thm:compression and a λ-boundedness premise that C18 does not establish for `e_F`, `e_K` or `D_{M,λ}`. **Instantiation on C20 (hypothesis-free).** For C20's language and paper codec: C16 A–C and C18 Amendments A–B hold by definition (C20 Spec §3: unfolding pays 3, binds the lexical link to `Code(original Fix)` and resumes the ordinary Apply under the caller's continuation; Hole and Quote are one-unit nonvalues; Fix formation requires an executable site; guard-only If; FuelBound operands lexical; Realization ⟨1⟩5: every primitive observes only ground data or stores component values at index/arity/tag charges), and `c_fix=9` exactly (no Fix annotation). Hence (3) holds for every C20-sorted `P` with one free self site; (1), (2) and (4) hold for descriptions in the C20 codec, whose linear-size hardwiring is C20 Realization ⟨1⟩2.4 and whose partial-function identity is the faithful driver of ⟨1⟩1.1 with gt-03:144–153; gt-12 results are applied with the C20 codec taken as the paper's "reasonable" encoding; under C20 the `n=1` refutation holds because every code root needs more than one inner unit (a Lambda root at least 5, a Fix root at least 3). C20 uses only the uniform linked-site induction, so the dependency C18↔C20 is well-founded. Leaves: CITED — gt-03:46–88,96–137,144–167; §8 definitions, §10:1337–1368,1431–1456, DESIGN.md §1.1, definitions.md:151–157; C16 (PROVED) clauses 1–4; C20 (PROVED) Spec §§2–4, Realization ⟨1⟩2.4, ⟨1⟩3.4–3.6, ⟨1⟩5; gt-12:26–53,75–118,426–492,502–535 and gt-05:10–56,188–196,612–654. ASSUMED — for the uniform theorem, C16 A–C and C18 Amendments A–B as its scope; for the C20 instantiation only theorem inputs (valid machine/transformer, sorted template, matching arguments, and for the (10.4) term an admitted sampler/compressor and sufficient budgets). No C17 content is used in (1)–(4). The implementation (TB3, `src/ir/programs.jl`) instantiates `L` with a coarser charge (context navigation folded), a byte-unit fixed-width codec, `c_Y = 3`, eager Fix unfolding by host substitution, and the full front-end overhead at every `Eval` (`verdicts/tb3-r2.md` N11; `verdicts/proof-C20-r1.md` §5 D6); TB3 is evidence for that instantiation, not for §8's or C20's constants. TB4 caveat (`verdicts/tb4-r1.md`): `YCode(P) = Fix(P)` is the constructor and thm:ycode is one clause of `step!`; TB4 verifies the fixed-point equation with `c_Y = 3` at every fuel on two machines but adds no evidence for C18's s-m-n transformer or Kleene fixed-point content. | PROVED | C16, C20 | `proofs/C18-self-reference.md` (for `docs/analytic/parts/part2a.tex` §10.1–§10.3: Lemma 10.1, Theorems 10.2–10.3; Theorem 10.4 refuted as stated; instantiation at lines 110–116) | — | `verdicts/proof-C18-r1.md`; `verdicts/proof-C16-C19-C20inst-r1.md` |

| C19 | (Cook--Levin for `L`-descriptions, single-head tableau, amended; uniform theorem and its hypothesis-free instantiation on C20) **Uniform theorem.** Fix the analytic bit codec, a realization of C16 with conventions A–C, and a class of admitted closed five-argument descriptions with binary-index/string/Bit-result interface; `d=ser(t)`, `v=bin(n)`, `u=(v,x,y,p,q)`; acceptance means the **external** call `Eval_L(d,u;F)` (front-end tariff `h=3+\|d\|+\|enc_5(u)\|` prepaid) returns `Value(1_Bit)`; false, TypeError and OutOfFuel reject. Hypothesis P: a fixed multitape machine `E` and integers `C,e>=1` decide this predicate on every admitted `d`, matching `enc_5(u)` and binary `F` within `C(1+\|d\|+\|enc_5(u)\|+F)^e` steps. (1) For the fixed single-head simulator `U` of driver+`E` there are a finite alphabet `Gamma_L`, one track (`r_0=1`) and a Boolean `omega(l,c,r,c')` such that, for two rows with valid endmarkers, legal symbols and exactly one physical head, the second is the one-step successor iff `omega` holds at every position (no time bound needed). (2) Under P, a uniform algorithm on `(t,n,F,Q,σ,x,y)` with `\|d\|<=σ`, `\|x\|,\|y\|<=Q` outputs a 3SAT relation circuit (three `m`-bit addresses, three signs) of a 3CNF `Phi` on `M=2^m` variables whose first `2F`/next `2F` variables are blocks `A`/`B`, such that for every `A,B`: `(exists c) Phi(A,B,c)` iff `A=P_F(p)`, `B=P_F(q)` (answer codec 0->00,1->01,blank->10) for some `p,q` with `Eval_L(d,(v,x,y,p,q);F)` accepting; `m=ceil(log2(4F+J(T+1)W))` depends only on `F,σ` and is `O(log(F+2)+log(σ+2))`; size and construction time are polynomial in `\|v\|,log(F+2),Q+1,σ+1` (no `Q<=F` hypothesis; the public lower bound on `h` yields a contradictory relation when `3+\|d\|+2(\|v\|+\|x\|+\|y\|)+10>F`); the parameter-only majorant `s=1+3aB^{b_*}` of ⟨1⟩4.3 bounds both circuits. (3) With `L=2^ceil(log2(2max(1,F)))`, the decoupled five-block relation (block lengths `L,L,M,M,M`; each 3SAT clause's literals in `u_3,u_4,u_5`, missing blocks completed at address 0 with all signs, `u_3=u_4=u_5`, `A*[i]=u_3[i]`, `B*[i]=u_3[2F+i]` for `i<2F`, blank tail `(10)^((L-2F)/2)` with even index positive) has, for every `A*,B*` of length `L`, a satisfying assignment of its last three blocks iff `A*=P_{L/2}(p)`, `B*=P_{L/2}(q)`, `\|p\|,\|q\|<=F`, accepted as above; same bounds. **Instantiation on C20 (hypothesis-free).** For C20's packed five-argument Decider interface (Nat index rail-encoded from its canonical digits, four Bytes, Bit result; `\|enc_5(u)\|=2(\|v\|+\|x\|+\|y\|+\|p\|+\|q\|)+10`; timeout for `F<h`), P holds with `e=16`: `E` is C20's fixed packed evaluator `U` followed by a test for the tagged Bit-one outcome (C20 Realization theorem (1), ⟨1⟩4.1–4.6; a non-arrow Fix with Bit declaration has tag 11 and rejects), and C16 A–C and the literal codec hold by C20 Realization ⟨1⟩1.5, ⟨1⟩5. Hence (1)–(3) hold for every admitted closed five-argument C20 description of that interface, with no hypothesis besides the interface, canonical matching data and the size bounds `\|d\|<=σ`, `\|x\|,\|y\|<=Q`. The bounded trace is the physical run of `U` (`T+1` rows, `T` a fixed polynomial in `F,σ`), not the CEK trace. The sketched multi-track window lemma with separate control is false as stated (distant second head). The sketched unconditional existence fails for some C16 completions (diagonal FuelBound charge, ⟨1⟩6); C20 fixes the FuelBound tariff, so that countermodel does not apply to it. Corrects gt-10:1054–1057 tail signs and gt-10:1123 repeat count `(L-2T)/2`. Agreement with a verifier's unbounded decision needs `F` sufficient for the external call on the inputs in question (C23). Leaves: CITED part2a.tex §8/§9 (35–43, 432–446, 578–698, 777–813, 963–972), part2b.tex §11, gt-03-prelim.tex:46–85,105–111, gt-05-games-normalform.tex:612–621, gt-10-answer-reduction.tex:84–138,200–272,948–1129, DESIGN.md:22–28,39–51, definitions.md:157; C16 (PROVED); C20 (PROVED) Realization ⟨1⟩1.5, ⟨1⟩4, ⟨1⟩5. ASSUMED: for the uniform theorem, hypothesis P as its scope; for the C20 instantiation only the stated interface, canonical matching data and size bounds. Written derivations only; `bounded_trace`, `cook_levin` and `decouple5` exist and implement the decoupled five-block placement and its guarantee on two one-bit-answer fixtures; the alphabet, window function and answer-block reservation are not implemented (`verdicts/tb3-r1.md`); the `2^m >= 2T` obligation is enforced by `pad5` as a construction step (brief 63). | PROVED | C16, C17, C20 | `proofs/C19-cook-levin-L.md` (amends `docs/analytic/parts/part2b.tex` §11.1–§11.3, Lemma 11.1, Theorem 11.2; instantiation at lines 121–127) | — | `verdicts/proof-C19-r1.md`; `verdicts/proof-C16-C19-C20inst-r1.md` |

| C21 | (Total quoted diagonal and the games of its own compression) For every paper machine `M`, integer `lambda>=1`, index `n>=0` and strings `x,y,a,b`, with `u=(bin(n),x,y,a,b)`: there is an effective closed analytic Decider term `D*` of C20 (one outer Fix whose single self site feeds `code_bits`; on a missed `halts_within(M,n)` guard it runs, by a thunked zipper simulation with inner cap `FuelLiteral(32)`, a fixed paper worker `W` that prints `J(z)`, computes `S_lambda=ComputeSampler(lambda)`, runs the paper `Compress` and interprets the returned decider) such that, with `d=ser(D*)` in the C20 codec, `J(d)` the five-input paper machine running the C20 direct driver on literal `d` with budget doubling, and `c` the actual second component of `Compress((S_lambda,J(d)),lambda)`, both `D*(u)` (at sufficient finite ambient fuel) and `[J(d)]_5(u)` return `1` if `M` halts on blank input within `n` transitions and `[c]_5(u)` otherwise. This holds including at `n=1`, where no index-dependent budget occurs. (i) `V=(S_lambda,J(d))` satisfies both clauses of gt-12 `lem:dhalt-values` (502–535) for every `lambda` and `n`; differing answer lengths are handled by prefix coarse-graining. (ii) `J(d)` has time polynomial in `\|M̄\|,lambda,n` on all strings, computed with C20's tariffs (the guard costs at most `S+(1+n)(1+\|M̄\|+\|bin n\|)^6`, `code_bits` costs `S+(1+\|d\|)^6`, the driver bound is `C N^16`); for `lambda=2^{D_0}b_M^{2C}` (`b_M=2+\|M̄\|`, universal `C,D_0` dominating those fixed polynomials) `V` is `lambda`-bounded with 9 levels, and the thm:halting dichotomy (gt-12:642–717) holds for this single diagonal: perfect PCC at every `n>=C_0` if `M` halts, `Ent=infinity` and `val*<=1/2` otherwise. Only the classification is claimed, not equality of values with the paper's `D^halt`. (iii) The paper diagonal `e_F` is a Kleene witness of the C18(4) transformer. Pointwise uniqueness of fixed points does not follow from the thm:compression contract (counterexample: a constructor altered only at `lambda=1` on inputs with `\|V\|>1`, with constant fixed points `i_0,i_1`). This is a representation-specific replacement for (10.4)/(10.5): the verifier passed to `Compress` is the paper-machine pair `(S_lambda,J(d))`, not a term-level `Quote(D)`; the same C20 paper codec is used on both sides and gt-12 is applied with it taken as the paper's "reasonable" encoding. No term-level compressor, no three-way pointwise equivalence, and no time/size statement for independently printed native diagonals is asserted. The optional native-`K` variant of the proof file is conditional on an unproved property of `K` and is not part of this row. CITED: gt-03:46–85,144–160; gt-05:26–56,132–196,612–672; gt-12 thm:compression, lem:compress-independent-samplers, fig:halt_f, lem:dhalt-values, lem:lambda-bound, lem:lambda, thm:halting (26–53,108–118,426–717); C20 (PROVED) specification §§2–5 and realization:5–13,31–41 (driver bound `C N^16`, linear loader); C16(1)–(2); C17 thunk schema; C18(4). ASSUMED: input data only. Code fact: the Julia `D_{M,lambda}` (`src/compress.jl:80–93`, inner budget `FuelBound(n,lambda)`, `src/ir/programs.jl:939–945`) cannot return a bit on the non-halting branch at `n=1`: the inner budget is 1 and any returned code needs at least 2 units (`programs.jl:907,955,1073,1084`). | PROVED | C16, C17, C18, C20 | `proofs/C21-fixed-point-presentations.md` | — | `verdicts/proof-C21-r1.md`; `verdicts/proof-C16-C19-C20inst-r1.md` |

## 7. Optional: C23 unconditional

I checked only C23's use of C20, which was the orchestrator's question. I did not re-review the rest of C23.

**What I checked.**

- **The ⟨1⟩1 `D+15` count.** Each synthetic literal costs push 1, literal 1 and pop 1 (Spec:25, 29, 34, 39). The literals sit outside every inner ledger. The head is forced identically on both sides, because Apply forces its head first (Spec:32). Only the ready entry pays the one-unit Bit check (Spec:27). A cursor and a heap spine are indistinguishable to every tariff (Spec:23, 43, 53).
- **The packed `h` and rail lengths** (Spec:25).
- **The C20 inputs to ⟨1⟩4.** It takes P with `e=16` from Realization statement (1).
- **The C20 nits.** None of C20-r1-1 to r1-5 changes the entry conventions, `h`, the Bit check or `e`. This was the recheck condition in `verdicts/proof-C22-C23-r1.md:265`.
- **The C23 arithmetic.** My script found no violation of `T+15+h ≤ 28+σ+11T`.

**Decision: PROMOTE to unconditional.** The AUTHORIZED change to the C23 row in `claims/CLAIMS.md` is:

- delete the sentence "PROVED conditional on C20 as stated.";
- in its Leaves, replace "C20 spec §§2–4 and realization statement (`N^16` evaluator; M, R, H, language part of V), under review (brief 125)" with "C20 (PROVED, `verdicts/proof-C20-r1.md`) spec §§2–4 and realization statement (`N^16` evaluator; M, R, H, language part of V)";
- append `; verdicts/proof-C16-C19-C20inst-r1.md` to its verdict column.

The rest of the row stays verbatim. The C23 file's first statement sentence, "C23 is PROVED conditional on C20 as stated." (`proofs/C23-external-fuel-sufficiency.md:5`), should be dropped in the same way. Its leaf inventory already says C20 passed review.

VERDICT: PASS-WITH-NITS(C16C19-r1-1,C16C19-r1-2,C16C19-r1-3,C16C19-r1-4,C16C19-r1-5)
