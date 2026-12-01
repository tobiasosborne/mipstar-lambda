# Verdict r1 — REVIEWER on claim C16 (semantics of `L`)

Reviewer: Opus (independent adversarial, round 1). Brief: `briefs/114-c16-reviewer-r1.md`
(template `briefs/112-proof-reviewer-template.md`, rules `briefs/106-proof-campaign-common.md`).
The prover's self-report (`briefs/107-c16-prover.last.md`) was NOT read.

**Files reviewed.**
- `proofs/C16-l-semantics.md`: 95 lines, 30 199 bytes. Read in full.
- `claims/CLAIMS.md:26`: the C16 row.
- `docs/analytic/parts/part2a.tex:311–873`: §8 in full. Also 35–43 (`enc_k`), 920–942 (eq. 9.1 and
  the self link), 963–970 (five-input encoding) and 1401–1407 (Fix unfolding = three actions).
- `docs/analytic/figs/fig-eval-delimiter.tex:1–30`: shows install and removal reserved on entry,
  with the ambient ledger at `f-2` from the first inner tick.
- `docs/DESIGN.md:15–82` (§1.1) and `docs/definitions.md:150–166`.

**What I ran.** One throwaway Python script, `/tmp/c16rev/t.py`, which ran in under a second with
`python3 -I`. It checks four things:
- **The integer code ν.** I checked prefix-freeness and `|ν(m)| = 2ℓ+1` for m < 300. I also
  checked the two examples `ν(5) = 1110110` and `ν(0) = 101`.
- **Round-trip.** I wrote a cut-down codec covering the tags Var, Hole, Lam, App, Fix, If and
  Prim, with a tag, ν fields, ν-length strings, a ν child count and the children in order.
  Decoding is the inverse of serialization and consumes exactly the encoded bits on three test
  trees.
- **Size law.** I used the template `Lam1(App(Lam2(App(Var(1,0), Hole a, Var(0,1))), Hole b))`.
  Hole a sits under two binders and its replacement `Lam(Lam(Var(1,0)))` has nested binders of
  its own. Hole b is filled with a closed Fix whose body contains its own `self_code` site.
  The result has 163 bits, and `|P| − Σ|Hole| + Σ|σ(h)|` also gives 163.
- **Edge cases.** A root hole gives exactly `|σ(h)|`, and `H = ∅` gives the identity. For a
  repeated hole name (non-affine; two sites in an If), the output has 106 bits. The per-name
  formula gives 84; the per-site formula gives 106. This confirms the proof's remark that
  without affineness both sums run over sites.
- **Scoping.** After grafting, every variable is still scoped (closure check `True`).

I re-read every §8 line range cited in the proof against the source. They say what the proof
claims, except where noted under C16-r1-3 and C16-r1-6. I did not run git, the tests, the
package or pdflatex.

---

## Objections

### C16-r1-1 (MINOR): the conventions A–C are not named in the statement

- **Location:** Statement, line 5 ("Fix … one realization of its omitted evaluation contexts.
  The operational conventions … are given below"), and AMENDMENTS A and B.
- **The problem.** AMENDMENT B does not complete an omitted evaluation context. It chooses
  between two readings of the *displayed* If contraction (§8:615–618), and these give different
  functions. The proof's own example: a true guard with an ill-formed unselected branch gives
  TypeError under one reading and a value under the other.
- AMENDMENT A also fixes three things that the source sorting rules do not force:
  - a Fix whose body has a free variable is a one-unit TypeError when inspected (justified by
    `Code(Fix(P))` needing closed syntax, §8:578–582, and DESIGN.md:51 "returns closed
    syntax"; §8:424–428 itself does not require an empty variable context);
  - a linked `self_code` lookup costs one (§8 gives a rule only for a *residual* Hole, line 642);
  - a defaulted one-unit error on unchecked raw forms.
- **My check.** I traced (1)–(4) through each proof step. None of them depends on which If
  reading, which positive auxiliary fuel charge or which delimiter-accounting variant is chosen.
  ⟨1⟩1–⟨1⟩2 use only "every nonterminal state requests exactly one action of positive charge,
  determined by nonfuel data". ⟨1⟩3 compares two runs of the *same* realization. ⟨1⟩4 is pure
  syntax. So the conclusions are correct as uniform statements.
- **Fix demanded.** In the statement, replace "one realization" with: "any realization
  satisfying conventions A and B: either If reading of B, any positive charge function for the
  auxiliary fuel operations, and either delimiter-accounting variant used consistently. Under A,
  a Fix body with a free variable is a TypeError and a linked self lookup costs one."
- **Surviving statement:** the same, with that sentence. It is proved by the file as it stands.

### C16-r1-2 (MINOR): "well-formed machine state" is not defined

- **Location:** Statement clause 1, first sentence; ⟨1⟩1 and ⟨2⟩1.
- **The problem.** The case analysis relies on invariants of reachable states. Examples: "a
  partly evaluated constructor has one first demanded nonvalue slot or has none"; the top frame
  marks exactly one slot; there is a unique top delimiter. A configuration assembled by hand
  (say, a continuation frame with two marked slots) is a five-register tuple but is not
  dispatched by the table. The phrase "arbitrary corrupted heap or continuation records have no
  semantics" points at this but does not define the domain.
- **Fix demanded.** Define a well-formed state as one reachable by the realized relation from an
  initial configuration `⟨t, ∅, ∅, ∅, f⟩` of a closed raw term, with t in control and empty
  environment, continuation, heap and inner ledgers. A fixed-point invariant that includes these
  states also works. Say that the three properties used in ⟨2⟩1 are preserved by every row of
  the table.
- **Surviving statement:** clause 1 with "reachable" in place of "well-formed". It is proved,
  because ⟨2⟩1 already uses exactly these invariants.

### C16-r1-3 (MINOR): the external scan tariff is misattributed, and the front-end well-formedness check is left implicit

- **Location:** ⟨1⟩3 ⟨2⟩2 (line 67): "Section 8:777–789 **defines** the scan charge as one unit
  per code bit, one per encoded argument bit, one tag check and two units …"; Statement
  clause 3.
- **What the source says.** §8:782–789 says only three things:
  - the front-end "checks and decodes d, installs the argument tuple";
  - "by definition the front-end scan uses exactly h(d,u) fuel";
  - the constant 3 pays for delimiter install, delimiter removal and "the one tag check that
    decides whether d is well-formed code".

  It gives no per-bit schedule. The proof's conclusion is unaffected, because only the total h is
  used. This matters for the brief's request to check h by counting decoding steps: no such count
  exists in the sources. h is a **defined** tariff of the external API, not a derived step count.
  The proof says so correctly at line 67 ("Equation (8.2) alone gives no byte scanner or per-bit
  tariff") and at line 93. With §8:818–821 ("the left counter is then exactly f") the whole of h
  is prepaid before the shared run starts. That fixes the boundary: at `c = f` both sides return
  the value with zero left, and at `c = f+1` both return OutOfFuel (⟨1⟩3 ⟨2⟩3). This is
  consistent with `fig-eval-delimiter.tex:19`.
- **Second gap.** The equality also needs the front-end check to *accept* `ser(t)` for every t
  in the domain of (3). Clause 3 quantifies over "closed function terms", and by the Scope
  paragraph (line 18) these may be raw and unsorted. If the scan also sort-checked, an ill-sorted
  raw t would give TypeError on the left side. Two examples: a branch of the wrong sort under the
  guard-only If, or a primitive annotation that is false but never evaluated. The direct side
  could still return a value, which would falsify (3). The source settles this in the proof's
  favour: one tag check decides well-formedness (§8:786–787), so the scan is a parse and does
  not sort-check. The proof uses this but never says it.
- **Fix demanded.**
  - Reword line 67 as: "§8:782–789 defines the total front-end charge h. Its constant 3 covers
    install, removal and the one tag check. The remaining |d|+|enc(u)| units pay for decoding and
    for installing the arguments, with no finer schedule specified or needed."
  - Add to clause 3 or to ⟨2⟩1: "the front-end well-formedness check is the single tag check of
    §8:786–787, which is passed by every ser(t). Ill-sorted closed raw function terms are
    therefore included, and both sides then agree by ⟨1⟩1."
- **Surviving statement:** clause 3 as written, with that sentence. It is proved.

### C16-r1-4 (MINOR): "matching tuple of the declared sorts" is undefined for raw t

- **Location:** Statement clauses 1 and 3; Scope paragraph (line 18).
- **The problem.** "Matching" is defined against "a declared function sort (A₁,…,A_r)→A". A raw
  closed term with no sorting derivation has no declared sort. The proof never uses matching
  except to secure an external encoding of u in (3). A mismatched literal tuple is still a closed
  raw `Apply(t, ū)`, so clause 1 covers it. In (3) both sides would reach the same direct initial
  state, and so the same outcome.
- **Fix demanded.** Either restrict "declared" to t carrying a sort derivation `·;∅ ⊢ t : (A₁…A_r)→A`,
  or say that for (1) and (3) u may be any finite tuple of literal values, with a canonical
  external encoding for (3), and that matching is needed only to state the result sort.
- **Surviving statement:** unchanged in substance. Either reading is proved.

### C16-r1-5 (MINOR): the charge for a Fix term in control position is implicit

- **Location:** ⟨1⟩1, the Fix row and ⟨2⟩1 ("A formed Fix is already a value … Dispatch on a
  runtime value goes to return"); ⟨2⟩2 ("The charge is a positive integer in every nonterminal
  case").
- **The problem.** Lambda pays one to become a closure (§8:610–611), but Fix *syntax* in control
  is declared "already a value". The termination bound in ⟨2⟩2 needs every step to cost at least
  one. Read literally, the step from Fix syntax in dispatch to the return phase would be a
  zero-charge step. It is harmless only because the following return is charged one and is
  bounded (one return per such entry).
- **Fix demanded.** State in the Fix row that a formed Fix in dispatch is in return mode at once,
  with no separate transition, and that its return costs one (§8:638–639). Alternatively, charge
  the entry one, as for Lambda.
- **Surviving statement:** unchanged. It is proved under either choice.

### C16-r1-6 (MINOR): AMENDMENT C under-cites the conflict it resolves

- **Location:** AMENDMENT C (line 31), and the Scope paragraph.
- **The problem.** AMENDMENT C reads "it has no holes" (§8:832) as "empty free hole context". The
  project's single sources state the literal reading more strongly than §8 does:
  - `docs/DESIGN.md:47`: "`Closed(P)` means that every `BoundVar` is scoped and no `Hole`
    remains";
  - `docs/definitions.md:155`: "no remaining holes".

  Yet `DESIGN.md:51` says Fix "returns closed syntax", and `DESIGN.md:74–75` says
  `specialize(Fix(P), {})` is the identity. Both support AMENDMENT C. The proof cites
  `definitions.md:154–157,164` and `DESIGN.md:45–51,72–80`, but it never says that these lines
  conflict and that the amendment chooses between them.
- **My check on nested binders.** Under the literal global reading, a template containing two
  Fix nodes, or a nested Fix, already violates affineness, because each has a `self_code` tag.
  ⟨1⟩4 ⟨2⟩4 handles the output side correctly, and its example (two copies of a closed Fix in
  the two branches of an If) is a valid counterexample to the unconditional global reading. The
  input side should say this too.
- **Fix demanded.**
  - In AMENDMENT C, quote DESIGN.md:47 and definitions.md:155 and record that they conflict with
    DESIGN.md:51 and §8:424–428.
  - Add: "under the literal global reading, a template may contain at most one Fix (one
    `self_code` tag) in total."
- **Surviving statement:** clause 4 as written. It is proved.

---

## What holds (checked step by step)

**Coverage of the CEK rules (⟨1⟩1, ⟨2⟩1).**
- Every row of (8.2) is covered: BoundVar, Lambda, Apply, If×2, Prim and Quote.
- So are the prose rules of §8:627–685: absent address, failed contract, nonbit guard, wrong
  arity, non-closure, residual Hole, noncode to Eval or Specialize, the Prim charge κ ≥ 1 with
  microstep expansion, Specialize with its charge `1+|P|+Σ|ρ(h)|`, the Eval delimiter with two
  units and two ledgers, Fix unfolding at `c_Y = 3` (matching 1401–1407), and the
  insufficient-fuel rule (687–688).
- The table adds the auxiliary fuel forms and the value-return phase.
- No rule of §8 is missing. Every rule that is added or fixed is visible in A, B or C, subject to
  C16-r1-1 on naming them in the statement.

**Termination and trichotomy (⟨2⟩2).**
- Every paid action debits the ambient ledger by at least one, inner work included.
- Hence at most f paid actions occur before a final value or error, or before an unaffordable
  request, which ends the run in OutOfFuel at once.
- The fuel test and its complement are disjoint at `f = 0` and at exact payment.
- The argument proves existence as well as uniqueness, so it does not merely rule out a second
  successor.

**Fuel monotonicity (⟨1⟩2).**
- The induction is on paid actions, with the invariant "identical nonfuel data, identical inner
  ledgers, ambient gap g".
- No rule reads the numeric ambient fuel other than the payability test. Inner budgets come from
  evaluated operands (FuelLiteral, or `n^λ` with no clamp in the mathematical semantics).
- At the boundary `c = f`: a run whose last paid action leaves zero stands. The OutOfFuel side is
  rightly excluded from the hypothesis, because a TypeError request at `f = 0` becomes OutOfFuel.
- The correction against the tex is right: "the same c transitions" holds only for unit charges.
  c is the sum of charges.

**Quote/Eval (⟨1⟩3).**
- Decoding inverts ser. I checked this on my codec and by the prefix-free, arity-count argument.
- The full h is prepaid (§8:818–821), and the post-scan state is the direct initial state
  (control `Apply(t,ū)`).
- The induction gives equal outcomes for every f, timeouts included, and external cost `h+c` on
  value or error runs.
- The 3 is universal, and nothing else depends on the program, its arity or the tuple.
- The nested-timeout counterexample (Eval with `FuelLiteral(0)`) is correct under the proof's
  conventions. It rightly removes the tex's "both sides return out-of-fuel after their
  respective budgets are exhausted" (§8:813–814).
- The proof correctly notes that the row's formula read *internally*, as an L-term
  `Eval(Quote(t),ū,FuelLiteral(f+h))`, is a different experiment and is not claimed.

**Specialization (⟨1⟩4).**
- Simultaneous replacement, uniqueness, and the fact that de Bruijn addresses need no shifting
  were checked, including nested binders inside the template and inside the replacement.
- Sort preservation was checked by induction over the derivation.
- The exact size identity holds: there are no ancestor length fields, child counts are unchanged,
  and the hole intervals are disjoint. I confirmed it numerically on the example above, including
  a root hole and `H = ∅`.
- For repeated names, the size sum runs over sites, which I also confirmed numerically.
- "dom σ = H" excludes absent and extra entries.
- Fix bodies carry only `self_code` (§8:424–428, DESIGN.md:72–73), so no outer hole sits inside a
  Fix and no capture through `self_code` is possible.
- (8.4) follows from the identity. The microstep bound of Lemma 8.5 is correctly *not* claimed,
  since it is a stipulated charge.

**Domains.**
- Clause 1 covers every closed raw term, so the direct call `Apply(t,ū)` on any literal tuple is
  covered.
- Clause 3 excludes runtime closures and non-encodable tuples as arguments, and it excludes the
  internal Quote/Eval reading.
- Clause 4 excludes non-affine templates, which have their own per-site law, and replacements that
  are not closed.

**Citations.** Every cited range of part2a.tex (§8 lines, plus 35–43, 920–942, 963–970 and
1401–1407), of DESIGN.md (22–28, 30–51, 63–65, 72–80) and of definitions.md (154–157, 164)
contains what is attributed to it, except as noted in C16-r1-3 and C16-r1-6.

---

## Decision: PROMOTE (conditional on the MINOR fixes C16-r1-1 … C16-r1-6 being applied to `proofs/C16-l-semantics.md`)

C16 has no prerequisite claim (depends-on "—"), so the promotion is unconditional on other
claims.

**AUTHORIZED row:**

| C16 | (Semantics of `L`) For the language `L` of `docs/analytic/parts/part2a.tex` §8 (311–872), with its primitive registry and codec fixed, and for any completion of its omitted evaluation/administrative rules satisfying conventions A–B of `proofs/C16-l-semantics.md` (either reading of If — strict value branches or guard-only; any positive charge for the auxiliary fuel operations; one delimiter-accounting variant used consistently; a Fix body with a free variable is a one-unit TypeError; a linked `self_code` lookup costs one): (1) every state reachable from an initial configuration of a closed raw term has at most one successor, and for every closed raw term `t` and finite fuel `f` the run ends in exactly one of `Value(v)`, `TypeError`, `OutOfFuel` — in particular `eval_L(t,u;f)` = run of `Apply(t,ū)` for closed function syntax `t` and a literal tuple `u`; (2) for every `g>=0`, if the run at `f` returns a value or type error with total charge `c<=f` (the sum of paid charges, equal to the number of transitions only under unit expansion), the run at `f+g` returns the identical result with the same charge sequence and total `c`, leaving ambient fuel `f-c+g`; (3) for a closed function term `t` and a tuple `u` with a canonical external encoding (dual-rail `enc_r` for bit strings, part2a.tex:35–43), with `d=ser(t)` transmitted as bits and `h(d,u)=3+\|d\|+\|enc(u)\|` the DEFINED front-end tariff of the external API (§8:782–789; the 3 = delimiter install + removal + the one tag check, which every `ser(t)` passes; the whole of `h` is prepaid), the **external** call `Eval_L(d,u;f+h)` and `eval_L(t,u;f)` have the same outcome for every `f>=0`, timeouts included, and on a value or type error of direct charge `c` the external charge is exactly `h+c`; a timeout need not exhaust the ambient budget (nested inner budgets), and the internal L-term `Eval(Quote(t),ū,·)` is a different experiment, not covered; (4) for a finite well-scoped template `P` with `Γ;H ⊢ P:A` under the affine-hole discipline (free hole names; a Fix discharges its own `self_code` site) and `σ` with domain exactly `H` mapping each `h` to closed syntax of sort `A_h`, the simultaneous replacement `P[σ]` is unique, capture-free, has no free holes and sort `A` in `Γ`, and `\|P[σ]\| = \|P\| - sum_h \|Hole(h,A_h)\| + sum_h \|σ(h)\|` exactly (hence eq. 8.4); with repeated hole names both sums run over sites; under a literal GLOBAL hole-name reading, the output's membership additionally needs the multiplicity condition of the proof's ⟨1⟩4.4. Leaves: CITED — §8 definitions (syntax, codec, CEK charges, the front-end tariff `h`, Fix `c_Y=3`), DESIGN.md §1.1, definitions.md; ASSUMED — the operational completion A–B (realization of continuations and heap, raw admission and sort predicates as fixed total checks, failure defaults, If schedule, auxiliary fuel charges, delimiter accounting), and for non-bit-string arguments of (3) a literal codec that round-trips. Not claimed: Lemma 8.5's microstep bound as a runtime bound for a concrete specializer, any bit-time bound for exponentiation or for a decoder, any exact common cost across different completions. The implementation (TB3, `src/ir/programs.jl`) instantiates `L` with a coarser charge (context navigation folded), a byte-unit fixed-width codec; `c_Y = 3` is now the analytic value (brief 63) and the remaining deviations are the folded context navigation, the byte unit, and the `Eval` contraction, which charges the full front-end overhead `h(d,u) = 3 + \|d\| + \|enc(u)\|` at every `Eval` — including one applied to an internal `Quote` — where part2a §8.3 charges two units for installing and removing the delimiter (`verdicts/tb3-r2.md` N11); TB3 is evidence for that instantiation, not for §8's constants (`verdicts/tb3-r1.md` N3). TB4 caveat (`verdicts/tb4-r1.md`): TB4's fixed-point instance lies outside the affine-hole discipline (`lambda` occurs at two hole sites and is closed by `substitute`, not `specialize`), so its size law sums over hole sites; TB4 is evidence for the fixed-point/YCode clause only, not for C16's monotonicity or `Eval_L` overhead clauses, which remain TB3's evidence. | PROVED | — | `proofs/C16-l-semantics.md` (for `docs/analytic/parts/part2a.tex` §8.3–§8.4, Theorems 8.2–8.4, Lemma 8.5) | — | `verdicts/proof-C16-r1.md` |

**Conditions on promotion.** The proof file must apply the six MINOR fixes before the orchestrator
writes the row:
1. Name the conventions A–C in the statement (C16-r1-1).
2. Define the state domain as reachable states (C16-r1-2).
3. Reword the scan tariff and state the tag-check acceptance (C16-r1-3).
4. Define "matching" for raw t (C16-r1-4).
5. State the charge for a Fix in control position (C16-r1-5).
6. Record the Closed/hole conflict in AMENDMENT C, with its input-side consequence (C16-r1-6).

None of these changes a conclusion, a constant or the structure of the proof.

VERDICT: PASS-WITH-NITS(C16-r1-1,C16-r1-2,C16-r1-3,C16-r1-4,C16-r1-5,C16-r1-6)
