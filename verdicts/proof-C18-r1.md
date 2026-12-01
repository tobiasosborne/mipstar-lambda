# Verdict r1: REVIEWER on claim C18 (description-level self-reference with size accounting)

Reviewer: Opus (independent adversarial reviewer, round 1). Brief 116 instantiating template 112
and common rules 106. I did not read the prover's self-report.

## 1. Header

**Claim:** C18, round 1.

**Files reviewed:**
- `proofs/C18-self-reference.md` (108 lines, 38 579 bytes), read in full.
- `claims/CLAIMS.md` rows C16, C17, C18 (lines 25–27).
- `docs/analytic/parts/part2a.tex`: §8 at 360–480 (grammar, sorting, serialization, representation
  table), 560–700 (CEK table (8.2), administrative charges, Specialize/Eval, Fix `c_Y=3`,
  trichotomy), 770–820 (front-end tariff `h`, thm:quote-eval); §9 at 1130–1227 (dictionary,
  thm:lambda-preservation); §10 at 1228–1592 in full (lem:smn, thm:kleene-two, Z/YCode, thm:ycode,
  (10.4)–(10.5), SOURCE_REPAIR paragraph, thm:fixed-point-equivalence and its proof); 140–150
  (λ-bounded, "No bound is required at n=1").
- `ground-truth/gt-03-prelim.tex` 37–190 (sec:tms: tapes, outputs, thm:universal-tm, hardwiring,
  description and time conventions).
- `ground-truth/gt-05-games-normalform.tex` 186–197 (def:ent), 600–660 (def:decider,
  def:normal-ver, def:lambda with its n=1 footnote).
- `ground-truth/gt-12-compression.tex` 20–60 (thm:compression), 75–97 (fig:compress), 100–140
  (lem:compress-independent-samplers), 420–500 (fig:halt_f, D^halt, totality), 500–720
  (lem:dhalt-values, lem:lambda-bound, lem:lambda, thm:halting).
- `ground-truth/gt-10-answer-reduction.tex` 1378–1404 (PCP verifier input carries the decider and
  `σ ≥ |D|`).
- `proofs/C16-l-semantics.md` lines 1–60 (statement, conventions A–C, dispatch table incl. the Fix
  and Hole rows); `proofs/C17-machine-term-bridge.md` lines 1–12 (statement only).
- `docs/DESIGN.md` 53–92, 120–135, 2033–2040; `docs/definitions.md` 151–157 and 225
  (`SOURCE_REPAIR(HaltDeciderFuelBound)`).

**What I ran** (scratch `/tmp/claude-1000/c18r/c.py`, Python, < 1 s):
- `|ν(1)| = 5`, hence `c_fix = 4 + 5 = 9` bits for §8's codec (confirms ⟨definitions⟩ line 20).
- Randomized check (2000 trials, `K∈[2,6]`, `j∈[1,5]`, worst case `L_{i+1}=K(1+L_i+w_i)`) of the
  s-m-n iteration bound `L_j+1 ≤ (K+1)^j(1+|driver|+Σw_i)` and `L_j ≤ a_s Σw + a_s(1+|driver|)`:
  all pass (confirms ⟨1⟩1.3).
- `|ν(2^j)|` for `j = 10, 100, 1000`: 23, 203, 2003 bits — linear in `j`, as used in the
  `F_C` padding argument of ⟨1⟩5.3.

No git, test suite, package load or pdflatex.

---

## 2. Objections

There are no MAJOR objections. The proof file's own statement is narrower than the SKETCH row,
and the file says so. I checked every narrowing against the sources and each one is justified.
Each objection below is MINOR: a gap in the leaf inventory, in the delta or in clarity, which
can be fixed without changing the statement or the structure of the proof.

### C18-r1-1 (MINOR) — the divergence half of the hardwiring identity is an uncited leaf

**Location:** ⟨1⟩1 ⟨2⟩2 (proof line 36) and ⟨1⟩2 (line 40); leaf inventory line 96.

**Finding.** ⟨2⟩1 proves that the prover's own driver is faithful, divergence included. But each
hardwired residual built by the paper printer is, according to GT03:155–157, a machine that
"computes the encoding … and then runs the universal Turing machine U_k". GT03:116–124
(thm:universal-tm) covers only the halting direction: if `[α]_k` halts within T steps, then U_k
halts with the right tape. It does not say that U_k diverges when `[α]_k` diverges. The proof
file notices this for the driver ("not the converse of the one-sided time inequality", line 34).
It then cites "GT03:144–157 identifies each residual partial function with the original" for
every hardwiring layer. The only text there is the *informal* `M_a(y_1,…)=M(a,y_1,…)` at
GT03:152–153 ("We informally write"). The `≃` of statements (1), (2) and (4) therefore rests, for
divergence, on reading GT03:152 as an identity of partial functions: U_k is faithful on divergent
runs. The same reading is needed for "interpret q on v" and "interpret its output on x" in ⟨1⟩2.
This is the standard convention and §10:1276–1277 states it ("both sides simulate the same
machine forever"), so the claim stands. But the leaf is not listed.

**Fix demand:** In the leaf inventory, list "GT03:152–153 read as a partial-function identity
including divergence (U_k faithful on nonhalting runs; GT03:116–124 gives only the halting
direction)" as a CITED convention.

**Surviving statement:** unchanged.

### C18-r1-2 (MINOR) — the narrowing of (10.3) to lambda-headed bodies is real and belongs in the delta, with its witness

**Location:** Statement (3) (line 11), ⟨1⟩3 ⟨2⟩5 last sentence (line 58), Delta item 2 (line 105).

**Finding.** thm:ycode (§10:1383–1388) asserts (10.3) "for every well-sorted P, argument tuple u",
and `eval_L` is the run of `Apply(t,ū)` on literal argument syntax (§8:694–698). The proof file
proves the literal-argument form only for lambda-headed P (⟨2⟩5). For other heads it says only
that "a reordering argument needs separate hypotheses". The general form is in fact false
whenever the head of P can raise TypeError. Under C16 (dispatch table, Fix row; ⟨2⟩1, "a Fix
value in an operator slot is already ready"), the left side `Apply(Fix(P),ū)` first prepares the
literal arguments, at cost `a ≥ 1`. It then pays 3 and only after that forces P. The right side
`Apply(S,ū)` forces `S` first. Suppose forcing the head errors at cost `e` before any argument is
prepared, which §8:648–651 permits for a dynamic contract failure. Then the right side ends in
TypeError after `e` units, while the left needs `a+3+e`. At an ambient `f` with
`e+3 ≤ f < a+3+e`, the left returns OutOfFuel and the right, run at `f−3`, returns TypeError. So
both the outcome equality and the "+3" cost shift fail. The file's restriction is therefore
necessary, not merely a convenience. Delta item 2 mentions "representation of arguments" but
does not say that (10.3) as printed is narrowed to (i) ready argument values, or (ii)
lambda-headed bodies for literal arguments, and (iii) executable self sites with ground-data
primitive observations (Amendment A, line 26).

**Fix demand:** State the three domain restrictions in Delta item 2. Add the witness above, or
the sentence "for a head that can error before argument preparation, literal-argument (10.3)
fails at boundary fuel".

**Surviving statement:** unchanged. It is the file's statement (3).

### C18-r1-3 (MINOR) — the scope of the ⟨1⟩6 game consequence is vague in statement (4)

**Location:** Statement (4), last sentence (line 12); ⟨1⟩6 (lines 88–92).

**Finding.** Statement (4) ends with "the paper game consequence in ⟨1⟩6 are the conclusions
available to compression". The two parts of ⟨1⟩6 have different status:
- ⟨2⟩1 is proved. It derives lem:dhalt-values (GT12:502–535) for a machine diagonal (e_F, and
  equally e_K) from that diagonal's own branch equation and the cited common sampler
  (GT12:108–118). I checked it: same sampler, so same question distribution and strategies;
  pointwise equal acceptance bits off the halt branch; hence equal winning probabilities,
  PCC status and `Ent(·,1/2)` (GT05:188–196).
- ⟨2⟩2 is conditional. It needs GT12 lem:lambda, thm:compression and a λ-boundedness premise.
  The file itself argues that this premise fails for the eager GT03:155–157 wrapper that
  realizes the linear-size e_F: at n=2, TIME_D(n) is a maximum over *all* x,y,a,b (GT05:616–618),
  and packing an arbitrarily long x exceeds `2^λ`. I confirm that reading of GT05:616–618 and
  GT03:155–157.

Moreover, the term `D_{M,λ}` is not a GT05 decider (def:decider requires a bit on every input,
GT05:612–618). At n=1 it returns OutOfFuel (⟨1⟩5.2; see also `docs/definitions.md:225`). So
⟨1⟩6 applies to the machine diagonals, or to a term only after a budget repair *and* a separate
totality proof.

**Fix demand:** In statement (4), replace the last sentence with: "⟨1⟩6.1 (lem:dhalt-values for
e_F and e_K) is proved from the cited common sampler; ⟨1⟩6.2 (thm:halting) holds conditionally
on GT12 lem:lambda/thm:compression and a λ-boundedness premise that C18 does not establish for
e_F, e_K or D_{M,λ}; neither applies to D_{M,λ} as displayed, which is not total at n=1".

**Surviving statement:** as fixed. The authorized row below already uses this wording.

### C18-r1-4 (MINOR) — say what the n=1 counterexample does and does not refute

**Location:** ⟨1⟩5 ⟨2⟩2 (line 78), Delta item 3 (line 106).

**Finding.** I reconstructed the counterexample independently. Take any M that does not halt
within one step, `n=1`, and `x=y=a=b=ε`. `FuelBound(1,λ)=1^λ=1` (definitions.md:157; C16
Amendment B, `n^0=1` included). Under C16's Eval row, the inner ledger then starts the direct
call of the decoded function on ready values. There are two cases:
- A Fix head pays 3 to unfold.
- A Lambda head pays push + closure + pop + beta: four units under C16 A. Even if operator
  forcing were free, beta plus the charged value return already make two.

Either way more than one inner unit is needed. The only outcome reachable within one unit is a
TypeError, which is not a bit. So no ambient fuel yields a bit. The paper's D^halt returns a bit
at n=1 (GT12:448–449, 488–492; GT05:612–618). The literal assertion of
thm:fixed-point-equivalence ("their deciders compute the same partial function") is therefore
false for the displayed (10.4)–(10.5). The same holds for the DESIGN §1.1 direct-Apply variant,
whose final Eval carries the same budget.

What the counterexample refutes: the counterexample hits exactly the index that GT05:648–650
(footnote) exempts from λ-boundedness. The project already records, at
`docs/definitions.md:225`, that "below it the fixed point returns OutOfFuel, which is not a
decider answer". So it refutes the *literal term*. A one-line budget repair removes it: restrict
to `n ≥ 2`, or use a budget such as `max(n,2)^{λ'}` with λ' large enough, or drop the inner cap
as in fig:halt_f step 5.

What survives the repair: the repair does **not** rescue the three-way equivalence. Two
obstructions remain, and neither is a budget matter.
- (a) Inner-budget sufficiency at n ≥ 2 for the *term* compressor's output is an unproved
  hypothesis. (It would need term-level λ-boundedness of `C_λ`; §9 gives only C17's SKETCH
  rescaling.)
- (b) The substantive gap is ⟨1⟩4.3. Each presentation feeds a *different* description to
  Compress, and Compress is description-sensitive. For example, GT10:1381–1386 parameterizes the
  PCP check by the decider itself and `σ ≥ |D|`. So `φ_{C_λ(e_F)} = φ_{C_λ(e_K)}` is neither
  proved nor derivable from the two recursion equations. The prover's J example (⟨1⟩4.3) is a
  correct witness that two fixed points of one total transformer can disagree everywhere.

The file's statement (4) words this correctly ("false … Even if all nested budgets are repaired,
a pointwise identification … is missing"). ⟨1⟩5.2 and Delta 3 should still say explicitly that
n=1 is the GT05-exempt index and that the budget part is repairable while the identification
part is a missing argument. Otherwise a reader takes the n=1 example as the whole refutation.

**Fix demand:** Add one sentence to ⟨1⟩5.2 or Delta 3 citing GT05:648–650 and
definitions.md:225. It should say that the n=1 failure is repairable by budget and that the
identification gap of ⟨1⟩4.3 is not.

**Surviving statement:** unchanged.

---

## 3. What holds (checked)

- **(1) s-m-n.** Driver faithfulness (⟨2⟩1): correct, and it rightly does not rely on the converse
  of GT03:121. Iterated hardwiring is total as a string map and needs no parsing of e (⟨2⟩2),
  modulo r1-1. Constants (⟨2⟩3): `K` exists by GT03:158–160, and output length ≤ print time. The
  recursion `1+L_{i+1} ≤ (K+1)(1+L_i+|w_{i+1}|)` gives `a_s=(K+1)^{r+1}`, `b_s=a_s(1+|driver|)`,
  both integers ≥ 1 and depending only on `r,k` and the printer. I checked this algebraically and
  numerically. The time is linear because `j=r+1` is fixed. This is stronger than lem:smn
  requires.
- **(2) Kleene.** The driver on `(q,z,x)`, then p = driver with q hardwired, gives
  `|p| ≤ a_1|q|+b_1`. Then `|e_Q| ≤ a_s·2|p|+b_s = 2a_sa_1|q|+2a_sb_1+b_s`, which matches
  §10:1332. The chain `φ_{e_Q}(x) ≃ φ_p(p,x) ≃ φ_{Q(s(p,p))}(x)` is correct, including divergence
  (with r1-1). Q is needed only on outputs of s, which are always descriptions (GT03:84–85: every
  α names `[α]_k`). Construction is linear and never runs q. This is stronger than the
  "polynomial" in §10:1296.
- **(3) YCode.**
  - Size: Fix has no fields in (8.1), so `|Fix(P)| = |P| + 4 + |ν(1)| = |P| + 9` bits. The
    paper's "fixed sort annotation" (§10:1397) has no field in (8.1); the file handles this
    correctly by "add its fixed bit count".
  - Source unfold length: correct by C16 clause 4 (PROVED).
  - Closure and non-circularity (⟨2⟩1): correct.
  - Cost: `c_Y=3` against C16's conventions is consistent. §8:679–684 says "including the
    application and binding frames … c_Y=3". C16's Fix row says "application/binding/entry …
    together cost three" and "a linked self lookup costs one". §10:1402–1406 says the
    post-unfold control/environment/continuation "are the same as for the specialized body".
    Amendment A (pay 3, then resume the ordinary application of P) is the reading under which
    those three texts agree, and it is declared. Under the alternative reading, where the 3
    absorbs P's own beta, the shift would not be 3. The amendment is necessary, not cosmetic.
  - The one-unit linked lookup matches the one-unit Quote at the exceptional leaf, with
    identical push/pop. Both deliver `Code(Fix P)`.
  - The simulation relation (⟨2⟩3–4) covers re-entry through Eval of the self code (both sides
    start from the unspliced original), nested Fix, closures used more than once, inner ledgers
    and error tags. I found no constructor of (8.1) whose treatment differs.
  - ⟨2⟩5's reordering argument for lambda heads with proper literal arguments is correct,
    boundary fuels included. ⟨2⟩6's witness that literal closure equality fails is correct.
- **(4) diagonals.**
  - `e_F = H(F̄,M̄,bin λ)` and the very same string is recomputed in step 2 (fig:halt_f), so
    `φ_{e_F} = B(e_F,·)`. B is total on the domain by GT12:488–492. `|e_F| = O(L_0)` by three
    fixed linear hardwirings.
  - `Q_{m,l}`, `|q_{m,l}| = O(L_0)` and `|e_K| = O(L_0)`: correct.
  - e_F is a fixed-point witness for `Q_{m,l}`, given a common index-decoding convention:
    correct.
  - The J example (⟨1⟩4.3) is correct. I checked both fixed-point equations.
- **⟨1⟩5.3 size of the term.**
  - Additivity of the §8 codec and `|ν(j)| = 2⌊log₂(j+1)⌋+3` give
    `|D| = O(L_0 + |S^L_λ| + |F_C|)`.
  - The sources do not give `|S_λ| = O(log λ)`. GT12:112–118 gives generation time `polylog(λ)`
    and GT12:600–604 gives `|S| ≤ polylog(λ)`, an upper bound only. So "O(|M|+log λ+1)" for the
    literal term is unproved, not refuted. The ASSUMED compact-field condition hides no
    linear bound that the sources determine.
  - The `F_C` padding argument is correct. `c_λ` is independent of j, `2^j ≥ p(1+c_λ+c(j+1))`
    eventually holds, and `|D| ≥ j`. So "O(L_0) for *every* sufficient F_C" (§10:1449, "any
    proved bound") is false. Only a compact choice gives the linear bound.
  - In the DESIGN direct-Apply form, F_C is absent and Compress is inlined as fixed code.
- **⟨1⟩6.1** derivation of lem:dhalt-values: correct (r1-3). **⟨1⟩6.2** induction: correct as a
  conditional. The value chain `E_{n_j} ≥ max(E_{n_{j+1}}, 2^{n_{j+1}^λ-1})` matches GT12:700–716.
- **Citations spot-checked and correct:** GT03:46–88, 96–137, 144–167; GT05:612–621, 641–654,
  188–196; GT12:26–53, 75–97, 108–118, 426–455, 488–492, 502–535, 569–576, 578–637, 642–717;
  GT10:1381–1402; §8 line ranges in "Definitions"; §10:1337–1368, 1431–1456; DESIGN 53–92,
  107–142; definitions.md:151–157; C16 lines 5–31 and the Fix/Hole/Eval rows; C17 statements 1–2
  (lines 5–9). These match the exponent 16 and the hypotheses M, R, H quoted in ⟨1⟩5.4.
- **C17 dependence.** Statements (1)–(4) and ⟨1⟩6 use no C17 content. Only ⟨1⟩5.4, an optional
  remark that identifies nothing, invokes the unreviewed C17 proof, and it is labelled ASSUMED.
  The authorized row below therefore omits ⟨1⟩5.4 and depends on C16 only. It does **not** need
  "PROVED conditional on C17".
- **Against the amended C17 row** (now PROVED; `claims/CLAIMS.md:26`, `verdicts/proof-C17-r1.md`),
  per the orchestrator's update:
  - The C18 row uses **no** C17 clause.
  - The optional remark ⟨1⟩5.4 quotes what are now amended C17 clauses (1) (packed instance bound
    under M, size `a_0 s + b_0`) and (2) (evaluator, exponent 16 under R; direct driver under H).
    Both are present in the amended row, with the hypotheses and exponent that ⟨1⟩5.4 states. So
    that remark is now backed by PROVED clauses, but it still identifies none of the three
    presentations. I leave it out of the row.
  - C18 needs no clause that the amended row lacks.
  - Amended C17 (3) (preservation in reading V) requires totality "`n=1` included". That is
    exactly what `D_{M,lambda}` as displayed fails (r1-4). So C17 (3) cannot be applied to the
    displayed term without the budget repair and a totality proof, which agrees with §4 item 2
    below.

---

## 4. What downstream (gt-12 compression/halting) needs from C18, and whether it is delivered

GT12's halting argument (lem:dhalt-values, lem:lambda, thm:halting, GT12:500–717) needs the
following from the self-reference step:

1. **One** finite decider description D^halt whose behavior satisfies the own-code branch
   equation. On a missed halting test, it must accept exactly when the decider of
   `Compress((S_λ, D^halt‾), λ)` accepts. This is the description *fed to Compress* being its
   own. GT12:477–482, and the footnote at 483–486, which says that either F or Kleene may supply
   it. **Delivered** for e_F and for e_K at machine level (⟨1⟩4.1–4.2), with linear construction
   time.
2. **Totality** (a GT05 decider, a bit on every input). For e_F and e_K this follows from the
   cited GT12:488–492. **Not delivered** for the term D_{M,λ}: it fails at n=1, and at n ≥ 2 it
   is conditional on budget sufficiency.
3. **Common sampler** `S^halt = S^compr`. **CITED** (GT12:108–118). C18 uses it and does not
   prove it.
4. **Description length** polynomial in `|M|` and `log λ`, as GT12:598–606 needs for
   `|V| ≤ λ`. **Delivered, and stronger:** `O(L_0)` for e_F and e_K. Linear size is more than
   downstream needs. The polylog sampler suffices for `|V| ≤ λ`.
5. **λ-boundedness in time** (lem:lambda). **Not delivered by C18 and not claimed.** The file
   correctly flags that the eager hardwiring wrapper used for the linear-size bound reads
   unbounded input, so lem:lambda's conclusion does not attach to that wrapper literally. This
   is a paper-level resource issue (compare C17 statement 3), outside C18.
6. **Pointwise equivalence of the three presentations.** **Not needed.** The paper uses one
   diagonal, and lem:dhalt-values compares D^halt with *its own* compressed decider only. The
   refuted three-way clause has no downstream consumer.

So the proved clauses deliver everything gt-12 needs from self-reference itself: items 1, 4 and
the value lemma via ⟨1⟩6.1. Items 3 and 5 stay CITED paper leaves. The term D_{M,λ} should not
be used as the halting verifier without a budget repair and a totality proof.

---

## 5. Decision

**PROMOTE**, to the narrowed statement below. The SKETCH row's three-way equivalence clause is
refuted as stated and is not part of the promoted row. Its literal-term size clause
`O(|M|+log λ+1)` is replaced by the conditional form. Conditions on the promotion: apply nits
C18-r1-1 … C18-r1-4 in `proofs/C18-self-reference.md` (leaf-inventory line, Delta-2 sentence,
the replacement last sentence of statement (4), one sentence in ⟨1⟩5.2 or Delta 3). C18 depends
on C16 (PROVED) only. No C17 condition is needed, because the only C17-dependent remark
(⟨1⟩5.4) is excluded from the row.

**AUTHORIZED row:**

| C18 | (Description-level self-reference with size accounting; narrowed in `proofs/C18-self-reference.md`) (1) For fixed `r,k>=1` the s-m-n printer `s_{r,k}` (iterated paper hardwiring of `e,z_1..z_r` into a fixed faithful driver) is a total string map with `phi^{(k)}_{s_{r,k}(e,z)}(x) ≃ phi^{(r+k)}_e(z,x)` for every description `e` and all strings `z,x` (`≃`: both halt with equal output, or both diverge), `\|s_{r,k}(e,z)\| <= a_s(\|e\|+sum_i\|z_i\|)+b_s`, constructed in time linear in `1+\|e\|+sum_i\|z_i\|`; the integers `a_s,b_s>=1` depend only on `r,k` and the hardwiring convention. (2) For `k>=1` and a unary description `q` computing a map `Q` total on `k`-input descriptions, `e_Q=s_{1,k}(p,p)` satisfies `phi_{e_Q} ≃ phi_{Q(e_Q)}` pointwise, with `\|e_Q\| <= a_K\|q\|+b_K` (`a_K=2a_sa_1`, `b_K=2a_sb_1+b_s`, depending only on `k`, the codecs and the printers), in linear construction time; no equality of running times or bytes is asserted. (3) For a sorted template `P:A` with empty variable context and exactly one free site `self_code:Quoted(A)`, `YCode(P)=Fix(P)` is closed with `\|Fix(P)\|=\|P\|+c_fix`, `c_fix=9` bits for §8's codec (tag plus `nu(1)`; add any fixed annotation a realization writes), and the source unfold `S=P[self_code -> Quote(Fix P)]` has length `\|P\|-\|Hole(self_code,Quoted(A))\|+\|Quote(Fix P)\|`. Under C16 conventions A–C and C18 Amendment A (unfolding pays `c_Y=3`, installs the link and resumes the ordinary application of `P`; a linked self lookup costs one, like Quote; self sites are executable, with no site in a static table; primitives observe only ground data), for every matching tuple of ready argument values and every `f>=3`, the direct runs of `Fix(P)` at `f` and of `S` at `f-3` have the same outcome tag (timeouts and type errors included), every completed value/error run costs exactly 3 more on the `Fix` side, and values agree up to the closure relation of the proof (bits are equal). For lambda-headed `P` this includes direct calls on proper ground literal arguments (eq. 10.3). For other heads, literal-argument (10.3) is not claimed: a head that errors before argument preparation breaks the shift at boundary fuel. (4) For a paper machine `M` and `lambda>=1`, with `L_0=1+\|M\|+\|bin(lambda)\|`, the paper diagonal `e_F=H(F,M,bin lambda)` (gt-12 fig:halt_f) and the Kleene diagonal `e_K=s_{1,5}(p,p)` for the transformer `Q_{M,lambda}` both have length `O(L_0)` with universal constants. Each satisfies its own-code equation on every `(bin n,x,y,a,b)` with `n>=1`: accept on a successful `n`-step halting test, otherwise run the decider returned by `Compress((S_lambda, own description), lambda)`. `e_F` is also a fixed point of `Q_{M,lambda}`, and gt-12 lem:dhalt-values follows for either diagonal from its own equation and the cited common sampler. The literal term `D_{M,lambda}=YCode(Psi_{M,lambda})` has size `O(L_0+\|S^L_lambda\|+\|F_C\|)`. This is linear only for compact sampler and budget fields: the sources bound the sampler only by `polylog(lambda)`, and over all sufficient `F_C` literals the size is unbounded. REFUTED and not claimed: §10 thm:fixed-point-equivalence's assertion that the three presentations compute the same partial function. At `n=1`, `FuelBound(1,lambda)=1` and no decider term returns a bit within one inner unit, while the paper decider returns a bit (`n=1` is the index gt-05 def:lambda exempts). Even with repaired budgets, pointwise agreement of the compressed deciders obtained from distinct descriptions is unproved: two fixed points of one transformer need not agree, and Compress is description-sensitive. No running-time comparison among the three is claimed. The halting-game conclusion (gt-12 thm:halting) is not proved here: it needs gt-12 lem:lambda and thm:compression and a lambda-boundedness premise that C18 does not establish for `e_F`, `e_K` or `D_{M,lambda}` (`D_{M,lambda}` is not total at `n=1`). Leaves: CITED — gt-03:46–88,96–137,144–167 (tapes, outputs, tuple coding, universal simulation, the linear-time hardwiring printer, and `M_a(y) ≃ M(a,y)` including divergence, i.e. a faithful `U_k`); §8 definitions (syntax, codec, CEK charges, Fix `c_Y=3`), §10:1337–1368,1431–1456, DESIGN.md §1.1, definitions.md:151–157; C16 (PROVED) clauses 1–4; gt-12:26–53,75–118,426–492,502–535 and gt-05:10–56,188–196,612–654 (compression totality, common sampler, decider, Ent and value definitions). ASSUMED — C16 conventions A–C; C18 Amendment A (unfolding interface, executable sites, ground observations) and Amendment B (guard-only If, `n` in FuelBound scoped to the enclosing lambda). No C17 content is used. The implementation (TB3, `src/ir/programs.jl`) instantiates `L` with a coarser charge (context navigation folded), a byte-unit fixed-width codec; `c_Y = 3` is now the analytic value (brief 63) and the remaining deviations are the folded context navigation, the byte unit, and the `Eval` contraction, which charges the full front-end overhead `h(d,u) = 3 + \|d\| + \|enc(u)\|` at every `Eval` — including one applied to an internal `Quote` — where part2a §8.3 charges two units for installing and removing the delimiter (`verdicts/tb3-r2.md` N11); TB3 is evidence for that instantiation, not for §8's constants (`verdicts/tb3-r1.md` N3). TB4 caveat (`verdicts/tb4-r1.md`): `YCode(P) = Fix(P)` is the constructor and thm:ycode is one clause of `step!`; TB4 verifies the fixed-point equation with `c_Y = 3` at every fuel on two machines but adds no evidence for C18's s-m-n transformer or Kleene fixed-point content. | PROVED | C16 | `proofs/C18-self-reference.md` (for `docs/analytic/parts/part2a.tex` §10.1–§10.3: Lemma 10.1, Theorems 10.2–10.3; Theorem 10.4 refuted as stated) | — | `verdicts/proof-C18-r1.md` |

VERDICT: PASS-WITH-NITS(C18-r1-1,C18-r1-2,C18-r1-3,C18-r1-4)
