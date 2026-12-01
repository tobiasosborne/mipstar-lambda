# Verdict: C24, round 1 (independent adversarial review)

- **Claim:** C24 (new row): PCP parameters of `def:pcpparams` against the output-conjoined
  Tseitin formula, the two completeness failures, and an amended generator and tuple.
- **Round:** 1 (brief 123; template brief 112; common rules brief 106). Prover's scope: brief 120.
  I did not read `briefs/120-w3-pcpparams.last.md`.
- **Files reviewed:** `proofs/C24-pcpparams-repaired.md` (573 lines, read in full);
  `ground-truth/gt-10-answer-reduction.tex` 84–121, 140–275, 680–830 (format), 940–1250 (decoupled
  5SAT, succinct descriptions, both constructions, padding, padded proposition), 1280–1292,
  1370–1700 (`def:pcpparams`, `def:pcp-proof`, `thm:pcp-decider`, Figure `pcpverifier`, complexity,
  completeness), 1806–1830, 1880–1940, 2060–2112 (`thm:ar` statement), 2145–2192, 2950–2995;
  `ground-truth/gt-07-ldt.tex` 25–40, 214–218, 253, 318–346, 405–492; `ground-truth/gt-03-prelim.tex`
  1–25, 655–715, 850–930; `ground-truth/nw19/nw19-tseitin-arith.tex` 10–46; `claims/CLAIMS.md` rows C5,
  C19; `docs/DESIGN.md` §4 (724–780); `src/verifiers/pcp.jl` 1–110; `src/frontend/decouple5.jl` 1–30,
  241–300; grep of `src/` for the PCP tuple.
- **What I ran:** throwaway Python under `/tmp/claude-1000/c24r1` (each run took a few seconds):
  1. **Paper tuple vs the structural test.** Took the least odd `k` satisfying 2(a)–2(d) exactly
     (integer and log comparisons). The grid was `(a',b')` in {(1.0001, 0.9999), (2, 0.5), (10, 0.01)},
     `gamma` in {1, 2, 7}, `m` in {16, 20, 40, 100}, and `s` from `m` to about 6000 plus 10^6 and 10^9,
     with `N` the next power of two and `s=N-5m-5`. I then computed `(4s+3+5k)N/2^k`. The maximum is
     0.0464, at `(1.0001, 0.9999)`, `gamma=1`, `m=20`, `s=23`, `k=19`. It is below 1/2 everywhere, as
     ⟨1⟩2.3 asserts.
  2. **`2^{K/2} > 2(7+5K)` for all `16 <= K < 2000`.** At `K=15` it also holds (181 > 164).
  3. **2(b) at `m'=16`.** Among odd `k <= 11` only `k=11` satisfies 2(b), so `k_paper > 7` (⟨1⟩2.4).
  4. **Width chain of ⟨2⟩1–⟨2⟩2.** For `1 <= T < 5000`: `ell <= b_T+1`, `m >= 2ell+1` and
     `2(m-ell)-1 >= m`, all with `m=5b_T+11`.
  5. **Step 6.2.** `4+log N_0 <= 3 log s_0` on a grid with `16 <= m_0 <= s_0`.
  6. **`deg_u E(u^2,v) = 4`** by finite differences.
  7. **Thresholds of ⟨1⟩3** (`4*2^j > 2(1+C)(j+2)+1`). `C=12` needs `j>=6`, `C=1000` needs `j>=13`,
     `C=3008` needs `j>=15`.
  8. **A concrete instance of ⟨1⟩3.** `J=128` (for example `m=16`, `s_0=43`), `N_b=512`, `s_b=427`,
     `gamma=1`, `(a',b')=(1.0001, 0.9999)`. Then `k_paper=35`, while `deg_u F_arith >= 512`, so the
     formula identity is impossible. Every displayed instance has `J >= 5*16+5+16`, hence `J >= 128`,
     so for `C=12` the family is every large-enough power-of-two `T`. For `(a',b')=(10, 0.01)`,
     `k_paper(512,427)=26225 > 512`, and the family starts at `J=2^15`. The family is infinite for
     every admissible pair, as claimed.

No test suite, no package load, no git, no pdflatex.

## Objections

### C24-r1-1 (MINOR): ⟨1⟩2.4, second paragraph (proof lines 205–211)

**Problem.** The step says "No prefix of length at most `T<2^{m-1}` has this encoded tail. Thus item
4(c) together with 4(a) fails". But item 4(a) (gt-10:1517–1525) places **no** length bound on
`a_prefix`. A length argument is therefore not the right reason.

**Why it still holds here.** For the family actually chosen (decider accepting empty prefixes,
`T` a power of two, so `L=2T`), the decoded word is `a=(10)^T (01)^{(2^m-2T)/2}`. A blank symbol
`10` precedes a non-blank symbol `01`, so `a` is not `enc_Gamma(p, blank^{M/2-|p|})` for any binary
`p` of any length. The conclusion is therefore true.

**Counterexample to the stated reason.** For a family whose accepting prefix has full length `T`,
the same construction gives `a = enc_Gamma(p . 1^{M/2-T})`. That word satisfies 4(a) with
`l_a = M/2`, so only 4(b) could fail.

**Fix demand.** Replace the length sentence with the blank-before-non-blank argument, restricted to
the empty-prefix family.

**Surviving statement.** Unchanged.

### C24-r1-2 (MINOR): Leaf inventory, "CITED (mathematical imports)" (proof lines 544–548)

**Problem.** The inventory cites "the existence and semantic equivalence of the explicit padded
generator, `prop:explicit-padded-succinct-deciders`". ⟨1⟩2.4 shows that the literal generator's
semantic equivalence is **false** (blank signs). The proof never uses the proposition's semantic
claim; it re-derives the iff for the sign-corrected predicate from `prop:standard-succinct-sat`.

**What is actually imported.**
- The iff and the size/time/parameter bounds of `prop:standard-succinct-sat` (gt-10:236–272).
- The paper's size and time estimates for the displayed subcircuits and the padding: gt-10:757–822,
  1061–1075, 1151–1159, 1238–1246. Step ⟨1⟩4 needs these, because its witnesses `B, A_0, e` bound the
  blank-corrected generator.
- The padded shape (`5m+5+s` a power of two, `2^m >= 2T`) at gt-10:1238–1242.

**Fix demand.** List these exactly. State that the semantic iff of the padded generator is
**proved** (⟨1⟩2.4, ⟨1⟩4.1) for the corrected predicate and **refuted** for the literal one.

**Surviving statement.** Unchanged.

### C24-r1-3 (MINOR): ⟨1⟩3, the wrapper gates `v_j = u AND u` (proof lines 244–259)

**Problem.** The counterexample uses gates whose two pins are the same wire. gt-10:84–93 and
NW19 (`nw19-tseitin-arith.tex:16`: "each gate ... operates on one or two variables") allow this
reading, but neither says so explicitly. The proof should say which reading it uses.

**The counterexample survives without repeated pins.** With `v_j = u AND y_j`, `y_j` any other wire,
the coefficient of `p^2` in `E(p,v_j)` is still `v_j(1-v_j)`, and `p^2` has `u`-degree 2. Then
`deg_u F_arith >= 2J`. The family becomes `2*2^j > 2(1+C)(j+2)+1`, which is still infinite.

**Fix demand.** Add one sentence naming the repeated-pin convention and this fallback.

**Surviving statement.** Unchanged.

### C24-r1-4 (MINOR): ⟨1⟩1, the "six leaves per equivalence" count (proof lines 112–118)

**Problem.** In `E(p,w)=pw+(1-p)(1-w)-pw(1-p)(1-w)`, the expression `p` and the variable `w` each
occur **four** times literally. What is true is the degree recursion `deg E <= 2 deg p + 2`, and
likewise per coordinate: `deg_v E <= 2 deg_v p + 2 deg_v w`. This gives the stated `6s+1`, `2f_v`,
`2+2f_v+1_out` and `H <= 4s+3`; I recomputed each of them.

**Fix demand.** State the degree recursion instead of the leaf count.

**Surviving statement.** Unchanged.

### C24-r1-5 (MINOR): Delta section omits a source defect the proof itself identifies (⟨2⟩5, proof lines 504–506)

**Problem.** The low-degree game and its CL functions need the dimension to divide `q`:
gt-07:33–35; `chi(s)` at gt-07:214–218 and its use at gt-07:253. The PCP sampler runs these on each
`g_i` in dimension `m` (gt-10:1902, 1922–1936). The source tuple only demands `m' | 2^k` (item 2(d)),
and `m = m(T,sigma)` need not be a power of two. So the source tuple does not make the sampler for
the `g_i` well-defined. The amendment (`M_c` a power of two) repairs this, but the fact appears only
as a parenthetical in ⟨2⟩5.

**Fix demand.** Add one line to "Delta from C5 and the source" with these line ranges.

**Surviving statement.** Unchanged. This is a defect of the source tuple, not of C24.

No MAJOR objection.

## What holds (checked step by step)

### ⟨1⟩1: soundness at the source tuple, for every presentation

- **Degree bounds.** I recomputed `deg U <= max(dN, 6s+1+5md) <= (2+4d)N-2` (using `(2+4d)s >= 6s`,
  `(2+4d)5m >= 5md`, `(2+4d)5 >= 30`) and `deg V <= dN+2`. Their sum is at most `(2+5d)N`, which is
  below `q/2` by 2(b).
- **Schwartz–Zippel.** The statement is quoted correctly (gt-03:858–864). It is applied to formal
  polynomials, which is valid even when the formal individual degree exceeds `q-1`, because the bound
  is used only when the degree is below `q/2`.
- **Decoding and the literal convention.** Checked against gt-03:917–924 and gt-10:121 and 948–974.
- **Arithmetization.** NW19's or-elimination gives exactly `u+v-uv` and the `E` above
  (`nw19-tseitin-arith.tex:12–45`).
- This agrees with C5 ⟨1⟩1–⟨1⟩3.

### ⟨1⟩2.1–⟨1⟩2.3: width argument and the structural inequality for the displayed construction

- **Field widths of the format** (gt-10:708–745): tag 3 bits; `(t,i,j,k)` at least `2b_T+5`;
  `(t,i,j)` at least `2b_T+3`; `t` at least `b_T`. So `m >= 5b_T+11 >= 16` and `m >= 2ell+1`. The
  identification `r_0 = m`, `ell' = r' = r_0` is at gt-10:1040–1041 and 1219–1221.
- **Influence argument.** All five indices zero with `o_4 != o_5` accepts via gt-10:1059. With
  `o_1 = o_2 = 1`, flipping a high bit of `i_1` (or of `i_2`) kills all branches of gt-10:1167–1172.
- **Connectivity count.** It gives `s >= 2(m-ell)-1 >= m`, so `s >= 16`.
- **Chain to `70/s^2`.** It uses `k >= 4 log s` from 2(a), because `3a'/b' > 3` and `gamma >= 1`,
  together with monotonicity of `t 2^{-t}` and `log s <= s/4`. Run 1 confirms it numerically.
- **Quantifiers.** "For every admissible input" is correct for the displayed construction, and the
  proof says it does not cover the existential proposition alone.

### ⟨1⟩2.4: blank signs

- With zero-based clause indices (gt-10:960, 976–977), a branch that accepts independently of the
  other four literals forces exactly that literal (the other signs are free). The literal branches
  gt-10:1054–1057 and 1169–1172 therefore force `(01)^*`, whereas `enc_Gamma(blank)=10`
  (gt-10:221) requires `(10)^*`.
- The parity test is on the number `i`, so the labelling convention of gt-03:883 does not change
  this.
- This agrees with C19's correction of gt-10:1054–1057.
- **Completeness failure for every accepting instance.** Since `m > ell`, an outer tail exists. The
  item-3 words violate a literal outer clause, and ⟨1⟩1 then rules out any probability-1 proof.
- **Rederivation of the iff for the corrected signs.** Checked: equalities via opposite-sign pairs,
  3SAT on the common witness, copy branches including `i_2 = i_3 - 2T`, both tails.

### ⟨1⟩3: presentation-dependent completeness failure

- The wrapper is semantically the identity, and the padded shape `5m+5+s_b = 4J` is a power of two.
- `deg_u E(u^2, v_j) = 4` (run 6). Leading coefficients multiply in a domain, `P` is free of `u`, and
  `c_0` has `u`-degree at most `k_paper`.
- `k_paper <= K_b` by minimality, since `K_b` meets all four predicates by ⟨1⟩5.
- `J = 5m+5+s_0` is unbounded and a power of two. Runs 7–8 give the concrete instances.
- Acceptance is then below 1/2 by ⟨1⟩1, while the decider accepts.
- The proof's own caveat (a legal realization, not the paper's unique machine) is accurate: the paper
  fixes no layout (gt-10:757–822, 1061–1075).

### ⟨1⟩4: amended generator

- **Lift.** The high-bit OR, the two cases, and the tail sign `1 - LSB` give exactly old clauses plus
  forced `(10)` tails. The block `2^{m_0}` is even, and witness tails are free.
- **Gate count.** 20 extra gates (6 for the all-low test, 2×6 for the tails, 2 to combine), all within
  `W`.
- **Fan-out chain by two NOTs.** `t = sum (f_v - 2)^+ <= p - r <= r`. This uses: after pruning, every
  non-output gate has fan-out at least 1, the output has fan-out 0, and a signal of fan-out above 2
  contributes 2 to `sum min(f,2)`. So there are at most `3r <= 3W < S` gates, all fan-out at most 2,
  and `H <= 6` (output 3, gate wires 6, primary inputs 4).
- **Envelopes.** `M_c < 2U`; `N < 2(3R+20M_c+126) < F`.

### ⟨1⟩5: admissibility and perfect completeness

- **The `K` rule.** `K` is odd and at least 27 (`C >= 12`). It satisfies `K >= (gamma+3a'/b') log S`
  and `K/2 >= (1+gamma)L`.
- **The two field inequalities.** I verified `(7+5K)N/2^K < 1/2` and
  `KN/2^K <= N^{-gamma} <= S^{-b'gamma}`. Both `M_c` and `N` divide `2^K`, and `K < 2^K`.
- **Honest tables.** The multilinear `g_a` matches gt-03:885–891, as item 3 requires. `inddeg c_0`
  is at most 7.
- **Zero basis.** The division step `z^v = z^{v-1} - z^{v-2} z(1-z)` and the multilinear-remainder
  argument are correct. `zero(x) = x(1-x)` is the definition at gt-10:1283–1284.
- **Soundness.** It follows from ⟨1⟩1 with `d = K`.

### ⟨1⟩6: resource bounds and constants

- **6.1, constants.** Raising `a` to `a' = ceil(a)+1` and lowering `b` to `b' = 1/(ceil(1/b)+1)`
  enlarges `delta_ld` for `eps <= 1`, so the derived pair is valid; checked against gt-07:415. For
  the `thm:ar` prefactor, `S >= N/2`, `K <= (2C+5) gamma N` and `KN(N+6) <= 16(2C+5) gamma S^3`.
- **6.2, sizes.** `q = 2N^{2(gamma+C)}`. The table count `5q^{M_c} + (N+1)q^N`, and the query and
  answer bits, are right. The line-question sizes match gt-07:330–343, and the seed size
  `(2N+6)K` matches gt-10:1895–1905 (`10m+16+2s = 2m'+6`).
- **6.2, the "×336" alternative.** `55m_0+13s_0-45 > 0`; `log N <= 3 log s_0` (run 5);
  `(gamma+C)/(gamma+u) < 13/4`, so `K <= 21 k_0`; and `21(16N_0+6) <= 336(N_0+1)`.
- **6.3, the binary-`q` defect.** Real: 2(a) forces more than `4 gamma` output bits, against the
  `poly(log gamma, ...)` time asserted at gt-10:1419–1421. The compact tuple is correct.
- **6.4, verifier time.** `F`, `G`, at most `24N+16` field operations, `lem:efficient_basis`
  (gt-03:706–711) and `poly(log T, log n, Q, sigma, gamma)` all check.
- **6.5.**
  - Lemma `ld-complexity` is quoted correctly (gt-07:477–489).
  - There are 18 types (gt-10:1889–1891).
  - The PCP dimensions depend only on public `n, T, Q, sigma, gamma`.
  - `log T = mu lambda n <= 2Q` for `lambda n >= 2`.
  - The objection to the uniform-in-`mu` equality at gt-10:2157–2159 is correct: at `lambda n = 2`,
    `Q = 2^mu` while `log T = 2 mu`.

### Constants and dependencies

- `C` depends only on `a', b'`.
- `B, A_0, e, A_f, e_f, A_L, e_L` are envelopes of fixed machines. They exist by the paper's `poly`
  statements, which bind a fixed polynomial per machine (gt-03:21–25 conventions), and are never
  computed from a decider.
- `C5` is PROVED, so no conditional applies.

## Does the amended result give what answer reduction and compression need?

**Paper's PCP interface.** `thm:pcp-decider` items 1–4 hold for the amended verifier and tuple
(⟨1⟩4–⟨1⟩6). This is the whole interface that `thm:ar`'s completeness (an honest PCP proof) and the
classical half of its soundness use.

**Sampler dependence.** `thm:ar` requires that the sampler depend only on `S`, `(lambda, mu, gamma)`
and `|D|` (gt-10:2094–2096). The amended dimensions use only `n, T(n), Q(n), sigma = |D|, gamma`, so
this is preserved.

**Complexity.** `TIME` bounds of the form `poly((lambda n)^mu, |D|, gamma)` (gt-10:2089–2092)
survive: `N >= Q` costs nothing at that granularity.

**The quantum error function `delta`** (gt-10:2957–2990) needs four things of the tuple. All four
hold for the amended tuple; I checked them myself:
1. `m <= s`, which holds as `M_c <= S`.
2. `2^{dm} >= q`, which holds as `2^{K M_c} >= 2^K`.
3. `q >= s^{(gamma b'+3a')/b'}`.
4. `s <= C(lambda sigma n)^{C mu}`, which holds for `S <= N < F`, a polynomial in
   `Z <= poly((lambda n)^mu, sigma)` for `n >= 2`, with a new universal `C`.

So the estimate goes through with changed universal constants. The proof does not claim the `thm:ar`
transfer, says so explicitly, and the authorized row below does not claim it.

**Conclusion.** The amendment is a replacement of the paper's PCP layer (a fixed fan-out-2 generator
plus an explicit tuple). It keeps every interface fact compression consumes. The literal paper tuple
is **not** adequate for completeness under unrestricted presentations (⟨1⟩3), and the literal
padding signs are not adequate at all (⟨1⟩2.4).

## Project code (read-only facts)

- **The tuple is supplied, not computed.** `src/verifiers/pcp.jl` does not compute `def:pcpparams`
  from `(n,T,Q,sigma,gamma)`: `PCPParams` is passed in, and the default toy tuple is
  `PCPParams(2048, 11, 1, 11, 6, 16, 1)` (`src/compress.jl:514`,
  `src/samplers/pcp_sampler.jl:287`).
- **What `parameter_policy` checks** (`src/verifiers/pcp.jl:32–54`): the paper predicates, including
  the literal `2` as `P_formula_paper`; the structural test with the actual formula degree; and
  2(a)/2(c) only as FAIL / NOT_EVALUABLE. `minimal_checkable_odd_k` (`pcp.jl:56–66`) omits 2(a) and
  2(c).
- **Neither tuple is implemented.** The code uses neither the paper's least-odd tuple nor C24's
  amended tuple.
- **No blank padding clauses.** `decouple5` does not emit the enc_Gamma blank padding clauses
  (`src/frontend/decouple5.jl:9–11`), so the sign defect of ⟨1⟩2.4 is not exercised by any fixture.
- **No lift, no fan-out normalization.** The amended lift and fan-out normalization of ⟨1⟩4 are not
  implemented.
- **`pad5` pads differently.** It pads with a chain of dead NOT gates starting from the live output
  (`decouple5.jl:253–256`), not with unused coordinates. This raises the output's fan-out by one,
  adding 2 to that wire's occurrence count, but it is not the ⟨1⟩4.2 construction.
- **DESIGN §4.1 is consistent with C24 ⟨1⟩1.** `docs/DESIGN.md:724–758` still lists
  `P_formula_structural` for a general circuit as ASSUMED. C24 ⟨1⟩1 shows it is not a soundness
  obligation (already C5), and ⟨1⟩2 discharges it for the displayed construction.

## Decision: **PROMOTE**

Conditions: the MINOR fixes C24-r1-1 … C24-r1-5 are applied to `proofs/C24-pcpparams-repaired.md`.
None changes the statement.

**AUTHORIZED row:**

| C24 | (PCP parameters vs the output-conjoined Tseitin formula; amended generator and tuple) Fix the formula of C5 (NW19 Tseitin with the output literal conjoined, SOURCE_REPAIR F2; `not->1-u`, `and->uv`, `or->u+v-uv`), gates binary AND/OR and unary NOT (repeated pins allowed), arbitrary fan-out, and any input `(D,n,T,Q,sigma,gamma,x,y)` of `def:pcpparams` / `thm:pcp-decider` (gt-10:1396–1422,1455–1534). (1) At the source tuple, for every gate presentation with at most `s` gates, every low-degree proof accepted at uniform `z` with probability `>=1/2` has Boolean decodings satisfying `phi_C` (direct degree sum `<=(2+5k)m'`, item 2(b)); item 4 follows whenever the circuit succinctly describes `D` (gt-10:981–1006). For the displayed padded construction (gt-10:696–755,1036–1060,1160–1173,1219–1221) every high bit of the first two indices influences the output, so `s>=m>=16`, and the conservative test `(H+5k)m'/2^k<=70/s^2<1/2` holds for every input (`H<=4s+3` the maximum literal-occurrence count). (2) With zero-based indices and `enc_Gamma(blank)=10`, the literal padding branches gt-10:1054–1057 and 1169–1172 force `(01)^*`; for every accepting instance the item-3 words violate an outer padding clause, so item 3 fails for the literal circuit, and for the empty-prefix family with `T` a power of two a fan-out-`<=2` presentation has an honest proof accepted with probability 1 whose `dec(g_1)` violates item 4(a). Sign 1 at even and 0 at odd tail indices in both places restores the succinct-description iff (proved from `prop:standard-succinct-sat`). (3) Even with corrected signs, completeness at the source tuple depends on the presentation: wrapping a corrected generator with `J=5m+5+s_0` gates `u AND u` on its output and an OR tree (budget `s_0+3J`, `m'=4J`) gives `deg_u F_arith>=4J>k_paper` whenever `J=2^j`, `4*2^j>2(1+C)(j+2)+1`, `C=8+ceil(3a'/b')` (an infinite family for every admissible `a',b'`), so every low-degree proof is accepted with probability `<1/2` although `D` accepts; this refutes presentation-independent completeness, not the existence of a PCP. (4) Amended: fixed integers `B,A_0,e` with `m_0<=U=B(1+l(T)+l(sigma))` and gates/times of the blank-corrected generator `<=R=A_0 Z^e`, `Z=2+l(T)+l(n)+Q+sigma`; `M_c=2^ceil(log U)`, `W=R+5M_c+40`, `N=2^ceil(log(5M_c+6+3W))`, `S=N-5M_c-5`, `K=2(gamma+C)log N+1`, tuple `(2^K,M_c,K,N,S)`; the generator lifts to width `M_c` with forced `(10)` tails, prunes, and chains copies by two NOTs (fan-out `<=2`, `<=3r` gates, `H<=6`). For every input, items 3 and 4 of `thm:pcp-decider` hold (multilinear honest tables, `inddeg c_0<=7<=K`), all four source field predicates and the structural test hold, `M_c` and `N` divide `q=2N^{2(gamma+C)}`; proof `<=K(N+6)2^{KN}` bits, query `KN`, answer `K(N+6)` bits; PCPVerifier time `O(R+A_f(1+G)^{e_f}+(F+G+1)^6)=poly(log T,log n,Q,sigma,gamma)`, `F=2(3R+40U+126)`, `G=2(gamma+C)ceil(log F)+1`; the compact tuple is computable in time polynomial in the binary lengths of `n,T,Q,sigma,gamma`. Against the source tuple, when `m_0,s_0` are given (`N=16N_0`), field `<=q_0^21`, query and answer `<=336` times, proof `<=336P_0^336` bits. (5) The assertion gt-10:1419–1422 fails for literal binary `q` (2(a) forces `Omega(gamma log s)` output bits); the source tuple does not ensure `m | q`, which the low-degree sampler on the `g_i` needs (gt-07:33–35,214–218). Constants: `a'=ceil(a)+1`, `b'=1/(ceil(1/b)+1)` from gt-07:415 (or any fixed strict pair, gt-10:1402–1403); `C` depends only on `a',b'`; `B,A_0,e,A_f,e_f,A_L,e_L` only on fixed machines and encodings. Not claimed: the quantum error `delta` of `thm:ar` for the amended verifier, or the uniform-in-`mu` equality at gt-10:2157–2159. CITED: Schwartz–Zippel gt-03:856–864; `prop:standard-succinct-sat` gt-10:236–272; size, time and shape estimates of the displayed construction and padding gt-10:757–822,1061–1075,1151–1159,1238–1246; succinct-description definitions gt-10:948–1006,1592–1615; `lem:ld-soundness` gt-07:413–440; `lem:ld-complexity` gt-07:477–489; `lem:efficient_basis` gt-03:684–711. ASSUMED: theorem inputs only. Facts about the repository, not mathematics: the code computes neither the source nor the amended tuple (`PCPParams` is supplied; default `(2048,11,1,11,6,16,1)`), emits no blank padding clauses (`src/frontend/decouple5.jl:9–11`), pads with dead NOT gates off the output rather than unused coordinates, and implements neither the lift nor the fan-out normalization of step 4. | PROVED | C5 | `proofs/C24-pcpparams-repaired.md` ⟨1⟩1 (soundness core), ⟨1⟩2 (displayed construction, blank signs), ⟨1⟩3 (completeness counterexample), ⟨1⟩4–⟨1⟩6 (amended tuple, completeness, resources) | — | `verdicts/proof-C24-r1.md` (PROMOTE, with nits C24-r1-1..5 applied) |

VERDICT: PASS-WITH-NITS(C24-r1-1,C24-r1-2,C24-r1-3,C24-r1-4,C24-r1-5)
