# Verdict — proof campaign, claim C5, round 1

## 0. Header

- **Claim:** C5 (soundness of the low-degree PCP against low-degree proofs), SKETCH row at
  `claims/CLAIMS.md:14`; neighbouring rows C2 (`:9`) and C8 (`:19`), both TESTED.
- **Round:** 1 (brief 113, template brief 112, common rules brief 106).
- **File reviewed:** `proofs/C5-ld-soundness.md` (400 lines). The prover's self-report
  (`briefs/108-c5-prover.last.md`) was not read.
- **Sources opened and checked against the citations:** `gt-10-answer-reduction.tex`
  (84–93, 115–121, 148–191, 940–1006, 1220–1480, 1480–1780, plus spot checks at 2077, 2318,
  2499, 2891); `gt-03-prelim.tex` (4–21, 655–667, 830–924); `gt-07-ldt.tex:413–416`;
  `nw19/nw19-tseitin-arith.tex:1–60`; `docs/findings.md` F1/F2; `docs/DESIGN.md` 160–220,
  236–370, 724–900; `docs/analytic/parts/part2b.tex` 299–397, 411–452, 510–596;
  `docs/definitions.md:103–111`; `src/verifiers/pcp.jl:31–53`; `test/tb0_core.jl:425–437`;
  `src/ir/circuits.jl:14–24`.
- **What I ran** (throwaway sympy script in `/tmp/claude-1000/c5rev/`, under 60 s):
  1. The F1 two-gate circuit `h1=x1x2`, `h2=w1x3`, `A=w2·E(h1,w1)·E(h2,w2)` with
     `E(h,t)=ht+(1-h)(1-t)-ht(1-h)(1-t)`: individual-degree vector `(2,2,2,4,3)`, total degree
     13; over GF(2) `deg_{w1}=4` too. Agrees with ⟨1⟩1.4 and with C8.
  2. The TB0 six-gate circuit (DESIGN §5) with output literal `W6`: individual-degree vector
     `(2,0,0,0,2,2,0,0,0,0,6,4,4,4,4,3)` (equal to the occurrence vector, as ⟨1⟩1.2 predicts),
     total degree 31 ≤ `6s+1 = 37` (⟨1⟩1.3).
  3. 30 random AND/OR/NOT circuits (1–4 inputs, 1–4 gates, repeated pins allowed): checked
     `deg_v A ≤ N_v` coordinatewise with `N_v` from the ⟨1⟩1.2 formulas, and
     `deg_tot A ≤ #leaves ≤ 6s+1`. No failure.
  4. The ⟨1⟩4.2 rewrite on 20 random 3-variable polynomials with exponents up to 4: the
     identity `p = Σ c_i z_i(1-z_i) + r` holds coefficientwise, `r` is multilinear, and the
     quotient bounds `deg_j c_i ≤ D_j`, `deg_i c_i ≤ D_i-2`, `deg_j c_i ≤ 1` (j<i) hold.
  5. By hand: every numerical example in ⟨1⟩6 and in Delta item 4, and the inequalities of
     ⟨1⟩2.5, ⟨1⟩5.2 and ⟨1⟩6.1 (checks are in §2).

## 1. Objections

No MAJOR objection. Every MINOR objection below can be fixed locally without changing the
statement, any constant, or the structure of the proof.

### C5-r1-1 (MINOR) — the circuit gate model is used but not listed as a leaf

**Location:** Statement ("every single-output circuit of the gate form below … at most `s`
gates"; "take the circuit provided by the cited padded succinct-description theorem");
Definitions, "Formula tree"; ⟨1⟩1.3; Leaf inventory, CITED bullet 2.

**Issue.** The 6-leaf-per-gate count (⟨1⟩1.3), and through it the total-degree budget `L_F`
and the paper-tuple union bound (⟨1⟩2.5), need every gate to be AND/OR of two pins, NOT of
one, or a unary identity. They also need the designated output to be a gate, so that `w_out`
exists (⟨1⟩1.1), and each gate to own one of the `s` coordinates of the `w` block. The general
circuit model at `gt-10-answer-reduction.tex:84–93` allows any "Boolean gates" of fan-in ≤ 2
(XOR, for example). Only Figure `pcpverifier` step 1 (`gt-10:1561`, "contains at most `s` AND
and OR gates") and `prop:explicit-padded-succinct-deciders` item 2 (`gt-10:1239–1242`, "at most
`s` gates") narrow it. The leaf inventory cites the padded proposition only for "existence,
shape and meaning of the clause circuit" and never cites line 1561. Whether a gate may have
the output wire be an input wire, and the meaning of "Signed pins also have this property"
(Definitions, line 65), are also left implicit.

**My check.** With an XOR gadget (4 leaves in `h`, 10 in `E`) the count becomes
`10s+1`. The ⟨1⟩2.5 inequality would still survive for `d ≥ 2`, but that is not what the file
proves. Within the stated gate form the count is correct (computation 3 above).

**Fix demand.** In the CITED leaf, add `gt-10:1561` for the AND/OR gate types and
`gt-10:1239–1242` for the gate count. State as an explicit hypothesis that the output is a
gate. Define "signed pin" as a literal `Lit(wire, sign)`, one leaf. Alternatively, declare
the gate form ASSUMED for the padded circuit.

**Surviving statement:** the statement as written, for circuits of the stated gate form.

### C5-r1-2 (MINOR) — the strictness of `a' > 1, 0 < b' < 1` is attributed to the wrong source

**Location:** Definitions, "Field and dimensions" (lines 49–50: "universal constants of the
low-degree theorem"); Leaf inventory ("Parameter constants come from `gt-07-ldt.tex:413–440`").

**My check.** `gt-07-ldt.tex:413–416` (`lem:ld-soundness`) gives `a ≥ 1` and `0 < b ≤ 1`.
The strict inequalities come from `def:pcpparams` (`gt-10:1402–1403`), which restates the
constants. ⟨1⟩6.1 needs only `3a'/b' ≥ 3`, and this holds under either reading, so no
conclusion changes.

**Fix demand.** Cite `gt-10:1402–1403` for `a' > 1, 0 < b' < 1`. Note that `gt-07:413–416`
states the weaker `a ≥ 1, 0 < b ≤ 1`, which also suffices for ⟨1⟩6.1.

**Surviving statement:** unchanged.

### C5-r1-3 (MINOR) — "both conservative bounds" in the Statement is ambiguous

**Location:** Statement, "Field and circuit generality" (line 32: "if both conservative bounds
are at most `q/2`").

**My check.** The proof has two pairs of bounds: the individual-degree budgets
`B_F=(h+5d)m'`, `B_Z=(2+d)m'` (⟨1⟩2.1), and the direct total-degree budgets
`L_F=max{dm',6s+1+5md}`, `L_Z=dm'+2` (⟨1⟩2.2). Either pair, kept at most `q/2`, implies the
conclusion through ⟨1⟩2.4. The sentence names neither pair.

**Fix demand.** Write "if `B_F, B_Z ≤ q/2`, or `L_F, L_Z ≤ q/2`".

**Surviving statement:** unchanged.

### C5-r1-4 (MINOR) — the SKETCH word "only" is not proved, and the file never states its consequence for DESIGN §4.1

**Location:** ⟨1⟩6.1 and Delta item 4, compared with the SKETCH sentence "in general it
follows from item 2(a) **only** under a stated `m'=O(s)` relation and sufficiently large `s`";
`docs/DESIGN.md:731–747` and `part2b.tex:557–575` list `P_formula_structural` inside the
soundness tree.

**My check.** ⟨1⟩6.1 proves two sufficient routes: `m' ≤ Ks` with `s > 44K`, `s ≥ 2`; or
`H ≤ 7` with `s > 24^{1/(b'γ)}`. The file correctly says that neither is necessary. More
importantly, ⟨1⟩2.5 proves that soundness at the paper tuple needs no `P_formula_structural`
at all. That makes the "EXTRA obligation" node of DESIGN §4.1 and the `(deg_F+5d)m'/q` framing
of part2b §12 unnecessary for soundness: they are valid conservative bounds, not obligations.
The file says "⟨1⟩2 bypasses it for soundness" (Delta 4), but does not flag that those two
single-source documents now overstate what soundness needs.

**Fix demand.** In Delta item 4, add one sentence stating that DESIGN §4.1's
`P_formula_structural` node and part2b's conservative term are sufficient but not required
for soundness, and that the paper's item 2(b) suffices by ⟨1⟩2.5. The authorized row below
drops the word "only".

**Surviving statement:** unchanged; it is stronger than the sketch.

### C5-r1-5 (MINOR, scope) — completeness at the paper tuple is not addressed, and the row must not imply it

**Location:** ⟨1⟩4.3 ("`d ≥ h+1` suffices for all honest proof tables") and the SKETCH clause
"`d>=deg_F+1` (hence `d>=8`) suffices for the proof's individual-degree bound".

**My check.** ⟨1⟩4 proves correctly that honest `c_0` has `deg_v c_0 ≤ deg_v A + 1` and that
the zero-basis quotients respect the budgets `D_j`. With fan-out unbounded,
`h ≤ 2 max f_v + 3 ≤ 4s+3`, whereas the paper's `d = k` grows like
`(γ+3a'/b') log s`. So the paper's tuple need not satisfy `d ≥ h+1`, and completeness of
`thm:pcp-decider` item 3 at that tuple is not proved by this file. The file does not claim
otherwise. It says the honest-degree bound "is a separate corollary", and ⟨1⟩5 needs repadding
after copy insertion. Because the SKETCH sentence, read alone, could suggest the paper tuple
is fine, the row must say this explicitly.

**Fix demand.** None to the mathematics. Add one sentence after ⟨1⟩4.3 saying that
`k ≥ h+1` is not implied by `def:pcpparams` without a fan-out bound, so completeness at the
paper tuple is outside C5. The authorized row carries that scope sentence.

**Surviving statement:** unchanged.

## 2. What holds (checked step by step)

- **Definitions vs sources.** `def:pcpparams` items 1–3 (`gt-10:1396–1417`), including
  `(γb'+3a')/b' = γ+3a'/b'`. `def:pcp-proof`/`def:pcp-eval` (`gt-10:1429–1453`): the `g_i` live
  on their own `F_q^m`. Figure steps 4–5 (`gt-10:1556–1585`). The decoding map (`gt-03:917–924`;
  the file's line range 873–891 also covers `g_a`). The NW19 Tseitin and arithmetization
  (`nw19:12–45`): De Morgan OR gives `1-(1-u)(1-v)=u+v-uv`, matching the file and
  `DESIGN.md:200–206`. AMENDMENT F2 (output literal) is correct: NW19's `z_1∧…∧z_s` is
  satisfied by the true wire values on every input. The dimension typo at `gt-10:1712`
  (`F_q^m` for `F_q^{m'}`) is real.
- **⟨1⟩1.1 Boolean faithfulness.** Correct; it needs the output to be a gate (C5-r1-1).
- **⟨1⟩1.2 occurrence bound.** `deg_v` is subadditive under products and under
  `u+v-uv`, and invariant under `1-u`, so `deg_v A ≤ N_v`. The occurrence counts
  `2f_v` and `2+2f_{w_i}+1_{out}` are correct with pins counted with multiplicity
  (computations 1–3).
- **⟨1⟩1.3** `deg_tot A ≤ #leaves ≤ 6s+1`. Correct (computations 2–3).
- **⟨1⟩1.4 F1 refutation.** The coefficient of `t^2` in `E(h,t)` is `h(1-h)`, and the
  coefficient of `h^2` is `t(1-t)`. With `h_2=w_1x_3`, the `w_1^2` coefficient of `E(h_2,w_2)`
  is `x_3^2 w_2(1-w_2)`. The leading coefficients multiply in the integral domain to give
  `deg_{w1} A = 4`, in characteristic 0 and in characteristic 2 alike (computation 1). This is
  a general formal proof, not a fixture.
- **⟨1⟩2.1–2.3 Schwartz–Zippel use.** `U` and `V` are fixed formal polynomials on the `m'`
  variables. The individual-degree budgets (`h+d`, hence ≤ `h+5d`; `d+2`) and the
  total-degree budgets `L_F`, `L_Z` are correct: total degree of `g_i` ≤ `md`, of `o_i` = 1,
  of `c_j` ≤ `dm'`. SZ (`gt-03:856–864`) is stated for polynomials with exponents ≤ `q-1`. The
  file correctly notes that a budget below `q` puts every exponent below `q`, and that a
  budget ≥ `q` gives only the trivial bound. Each test is bounded separately, over the same
  uniform `z ∈ F_q^{m'}`.
- **⟨1⟩2.4 how the two tests combine.** Acceptance is the conjunction `U(z)=0 ∧ V(z)=0`. If
  either fixed difference is formally nonzero, the accepted set lies inside that difference's
  zero set. Each bound being ≤ 1/2 therefore suffices, and the sum is not needed. This is
  correct. TB0-sampled confirms the sum can exceed 1/2: `(976+208)/2048 = 1184/2048`.
- **⟨1⟩2.5 paper-tuple union bound.** For `d ≥ 1`:
  `(2+4d)m' = (2+4d)s + (2+4d)5m + 5(2+4d) ≥ 6s + 5md + 30`. Hence `6s+1+5md ≤ (2+4d)m'-2`.
  Also `dm' ≤ (2+4d)m'-2`. So `L_F + L_Z ≤ (2+5d)m'`, which item 2(b) with `d=k` makes
  `< q/2`. This is correct, and it is the proof's main gain: soundness at the paper's own tuple
  holds for unbounded fan-out, with acceptance ≥ 1/2. The source's degree-2 rationale is false
  (⟨1⟩1.4), but its numeric predicate is still valid through the total-leaf count. On
  TB0-sampled, `L_F+L_Z = 176+178 = 354 < 1024`.
- **⟨1⟩3 decoding.** `V=0` gives `c_0=0` on the cube. For a present clause, ⟨1⟩1.1 gives a
  Boolean `w` with `A=1`, and `U=0` then forces some `g_i(X_i)=o_i ∈ {0,1}`, which `dec`
  keeps. So the decodings satisfy `φ_C`, with no Booleanity assumed elsewhere. The
  application of the succinct-decider contract (`gt-10:981–1006, 1603–1615`) to `(a,b)` with
  the witnesses `u_3,u_4,u_5` is correct and gives items 4(a)–4(c), including `ℓ_a,ℓ_b ≤ T`
  and `M = 2^m ≥ 2T`.
- **⟨1⟩4 honest corollary.** `deg_v c_0 ≤ deg_v A + 1`, with increment 0 on `w` coordinates.
  The rewrite identity `z^{e-1} - z^{e-2}·z(1-z) = z^e` holds, and so do the quotient bounds
  and the multilinear-zero induction (computation 4). It correctly generalizes `prop:zero-basis`
  (`gt-10:1281–1373`) to coordinate budgets. C2's general content is re-proved; its TESTED
  instances supply no premise.
- **⟨1⟩5 copy gates.** The chain construction is correct (`f-2` copies, every pin keeps its
  value, fan-out ≤ 2). The counting `t = e - Σ min(f_v,2) ≤ e - r ≤ r` is correct: after
  pruning, the `r-1` non-output gates have `f ≥ 1`, and a signal with `f > 2` contributes an
  extra unit. So there are at most `2r` gates, and `r+t+e+t ≤ 2(r+e)`. After pruning,
  `f_out = 0`, so `H ≤ 6` (≤ 7 in general). The two-NOT implementation gives ≤ `3r`. Repadding
  is correctly flagged.
- **⟨1⟩6 parameter arithmetic.** `(2+125)/256 = 127/256 < 1/2` and `131/256 > 1/2` at
  `k=25`, `m'=2^17`. `5·26212+5+7 = 131072`. TB0 followed by a unary output negation has
  `H = 6`: `w1` keeps 6, `w6` becomes 4, `w7` is 3. In ⟨1⟩6.1: `k ≥ 3 log₂ s ≥ 3` for
  `s ≥ 2`, `t2^{-t}` is decreasing for `t ≥ 3`, and `(4s+3+15 log₂ s)Ks/s^3 ≤ 22K/s`. In the
  item 2(c) route, `(H/k+5)·km'/q ≤ 12 s^{-b'γ}`.
- **Delta item 4 numbers.** `(6+30)·16/8 = 72`, `(6+55)·16 = 976`, `(2+11)·16 = 208`. These
  agree with `src/verifiers/pcp.jl:31–53` and `test/tb0_core.jl:425–437`, and are correctly
  labelled as facts about the repository.
- **SKETCH sentences, mathematics vs code.** Mathematics, now proved: the formula and zero
  bounds; "copy gates … at most doubling … `deg_F ≤ 7`, `d ≥ deg_F+1` suffices" (for honest
  tables, in the primitive-copy model); the sufficient `m'=O(s)` route. Facts about the code or
  repository, not provable and correctly kept as such: "`P_formula_paper` … retained … tagged
  `SOURCE_REPAIR(C8)`"; "its checker is discharged on both TB0 rows, returning FAIL for
  TB0-small and PASS for TB0-sampled"; "No numerical test establishes soundness".

## 3. Decision

**PROMOTE**, conditional on the MINOR fixes C5-r1-1 to C5-r1-4 being applied to
`proofs/C5-ld-soundness.md`. C5-r1-5 needs only the one sentence it names, and its scope is
carried by the row below. The proof rests on no TESTED instance of C2 or C8: the general
content it needs from them (occurrence bound, F1 refutation, zero-basis rewrite, cube
correspondence) is proved in the file. The row therefore does not depend on C2 or C8 and is
not conditional on them.

**AUTHORIZED row:**

| C5 | (Soundness vs low-degree proofs) Fix a decider specification `(D,n,T,Q,sigma,gamma,x,y)` of `thm:pcp-decider`, its padded clause circuit `C` (gates AND/OR of two pins or NOT of one, at most `s` gates, output a gate), the tuple `(q,m,d,m',s)` of `def:pcpparams`, and the NW19 formula-tree Tseitin formula with the output literal `w_out` conjoined (SOURCE_REPAIR F2), arithmetized by `not->1-u`, `and->uv`, `or->u+v-uv`. For every low-degree proof `Pi` (all `g_i`, `c_j` of individual degree `<= d`, each `g_i` on its own `X_i` block) accepted by Figure `pcpverifier` at a uniform `z in F_q^{m'}` with probability `>= 1/2`, the Boolean decodings `dec(g_1),...,dec(g_5)` satisfy `phi_C`. Hence, by the cited padded succinct-description contract, `a=dec(g_1)`, `b=dec(g_2)` are `enc_Gamma` encodings of prefixes of length `<= T`, and `D` accepts `(n,x,y,a_prefix,b_prefix)` within time `T` (items 4(a)-(c)). The two tests are bounded separately (acceptance is their conjunction): `deg_v F_arith <= occ_v` with `occ=2 fanout` (inputs) and `2+2 fanout+1_out` (gates), so the formula difference has total degree `<= (h+5d)m'` and also `<= max{dm', 6s+1+5md}`, and the zero difference has total degree `<= (2+d)m'` and also `<= dm'+2`. Over any admissible `q` and `1<=d<q`, either pair of bounds `<= q/2` suffices. At the paper tuple the direct bounds sum to `<= (2+5k)m'` (total leaf count `<= 6s+1`), so item 2(b), `P_formula_paper`, with `d=k` suffices for soundness at unbounded fan-out. `P_formula_structural` `(deg_F+5d)m'/q<1/2` is a sufficient conservative check, not a soundness obligation. It follows from item 2(a) under `m'<=Ks`, `s>44K` (`s>=2`), or from item 2(c) when `deg_F<=7` and `s>24^{1/(b'gamma)}`. The source's individual-degree-2 claim is false for this arithmetization (formal two-gate example: `deg_{w1}=4`, any characteristic). Honest tables (multilinear `g_i`, `c_0=F_arith prod(g_i-o_i)`, coordinatewise zero-basis quotients) need `d >= h+1`, `h` the maximum individual degree of `F_arith`. With unit-cost copy gates (after pruning, at most doubling gate count and gates-plus-wires size, then repadding `m'`), `fanout_max<=2` gives `deg_F<=7` (`<=6` after pruning), so `d>=8` suffices. `def:pcpparams` does not imply `k>=h+1` at unbounded fan-out, so completeness at the paper tuple is not part of this row. CITED: Schwartz-Zippel `gt-03-prelim.tex:856-864`; padded succinct-decider proposition and clause/decider contract `gt-10-answer-reduction.tex:981-1006,1225-1247,1561,1592-1615`; constants `a'>1, 0<b'<1` per `gt-10-answer-reduction.tex:1402-1403`. ASSUMED (corollaries only): unit-cost unary copy gates; `m'<=Ks`. Facts about the repository, not mathematics: `P_formula_paper` is retained with its literal `2` tagged `SOURCE_REPAIR(C8)`; the `P_formula_structural` checker returns FAIL on TB0-small (`72`) and PASS on TB0-sampled (`976/2048`); no numerical test establishes soundness. | PROVED | — | `proofs/C5-ld-soundness.md` ⟨1⟩1–⟨1⟩3 (soundness), ⟨1⟩4–⟨1⟩6 (corollaries) | n/a | `verdicts/proof-C5-r1.md` (PROMOTE, with nits C5-r1-1..4 applied) |

**Conditions on promotion:** apply C5-r1-1 (gate-model leaf and citations), C5-r1-2 (cite
`gt-10:1402–1403` for the strict constants), C5-r1-3 (name which bound pair), C5-r1-4 (a Delta
sentence on DESIGN §4.1 and part2b §12), and the one-sentence scope note of C5-r1-5.

VERDICT: PASS-WITH-NITS(C5-r1-1,C5-r1-2,C5-r1-3,C5-r1-4,C5-r1-5)
