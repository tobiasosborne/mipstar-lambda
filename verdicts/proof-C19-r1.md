# Verdict r1 — REVIEWER on claim C19 (Cook–Levin for `L`-descriptions)

Reviewer: Opus (independent, adversarial, round 1). Brief: `briefs/117-c19-reviewer-r1.md`
(template `briefs/112-proof-reviewer-template.md`, rules `briefs/106-proof-campaign-common.md`).
I did not read the prover's self-report.

**Files reviewed.**

- `proofs/C19-cook-levin-L.md`: 117 lines, 33 254 bytes. Read in full.
- `claims/CLAIMS.md`: rows C16–C19. I read the C17 row both as it stood before and as it now
  stands: after the orchestrator's status update it is PROVED, amended.
- `proofs/C16-l-semantics.md`: lines 1–35 and 60–70 (statement, Amendments A–C, ⟨1⟩3).
- `proofs/C17-machine-term-bridge.md`: lines 1–20 and 50–80 (statement, Amendment R, the packed
  simulation and its exponent).
- `verdicts/proof-C17-r1.md`: decision and authorized row.
- `docs/analytic/parts/part2b.tex`: lines 1–280.
- `docs/analytic/parts/part2a.tex`: lines 35–43, 432–446, 777–789 and 963–972.
- `ground-truth/gt-10-answer-reduction.tex`: lines 80–140, 153–165, 200–275, 940–1130,
  1195–1260 and 1540–1575.
- `ground-truth/gt-03-prelim.tex`: lines 105–111.
- `ground-truth/gt-05-games-normalform.tex`: lines 612–621.
- `docs/DESIGN.md`: lines 22–28.
- `docs/definitions.md`: lines 155–158.

**What I ran.** Two throwaway Python scripts in `/tmp/c19r1/`, each finishing in a few seconds.
I did not run git, the test suite, the Julia package or pdflatex.

- `check.py`
  - (a) All truth tables of the NOT and AND Tseitin clause sets of ⟨1⟩3⟨2⟩2 against `z=¬a` and
    `z=a∧b`. All agree.
  - (b) A random single-head machine with 5 states, 3 symbols and moves in {−1, 0, +1}, with
    halting self-loops. Rows have width 6, sentinels at columns 0 and 5, and the first-column
    normalization of ⟨1⟩2⟨2⟩4. I implemented `ω` exactly as specified there, including the
    competing-source and outward-move rejections.
  - For 401 first rows against all 1620 one-head candidate rows, `ω` holds at every column iff
    the candidate equals the δ-successor. No mismatches, including moves into the right
    sentinel, where no candidate is accepted.
- `five.py`
  - (a) The decoupling of ⟨1⟩5 on my own random 3CNF: 5 base clauses with all permutations
    included, `M=8`, `F=1`, `L=2`. Missing blocks are completed at address 0 with all signs,
    exactly as the proof says (384 five-literal clauses).
  - For all `A*`, `B*` and all `w ∈ {0,1}^8`, the five-block formula on `(A*,B*,w,w,w)` equals
    `Φ(w) ∧ A*=w[0:2] ∧ B*=w[2:4]`.
  - In 3000 random tuples with `U3,U4,U5` not all equal, the formula always fails.
  - (b) Tail parity. With the proof's signs (even index positive, odd index negative) the
    forced tail pair is `(1,0)`, the blank code `10`. With GT10's printed signs
    (gt-10:1054–1057, `o=1` positive per gt-10:121, zero-based per gt-10:115–121) the forced
    pair is `(0,1)`, which is `enc_Γ(1)`. This confirms the proof's AMENDMENT (addressing and
    padding).

---

## Objections

### C19-r1-1 (MINOR): first-column flag, "initialized by the preparatory scan" versus "immutable"

**Location.** ⟨1⟩2⟨2⟩2 (line 44) and ⟨1⟩2⟨2⟩4 / ⟨1⟩3⟨2⟩1 (lines 52, 58–59).

**Problem.** ⟨2⟩2 says the first-column and frontier flags are initialized "by one scan of the
packet to its end … and a return". ⟨2⟩4 instead calls the first-column flag "an immutable
component at the first interior column". The Format test asserts that flag at every anchor,
row 0 included. If the sweep writes the flag, then row 0 fails Format and the formula is
unsatisfiable on every input. If the flag is immutable, it must already be present in the
row-0 symbol at column 1.

**Repair.** The second reading is clearly intended and is consistent with everything else:
`δ_U` is normalized on the flag, and the Initialization test fixes the exact column-1 symbol.

**Fix demand.** State that the first-column flag is part of the initial column-1 symbol tested
by Initialization, and that the preparatory sweep sets only the frontier and phase flags. The
same goes for any flag that Format tests in every row.

**Surviving statement.** Unchanged.

### C19-r1-2 (MINOR): fan-in of the relation circuit

**Location.** ⟨1⟩4⟨2⟩3 (line 79) and ⟨1⟩5⟨2⟩3 (line 92).

**Problem.** GT10 fixes the circuit model as "fan-in … at most 2", with size equal to gates
plus wires (gt-10:84–93), and the size bound is consumed in that model. The selector "OR[s]
the `l` comparisons", and the triple matcher ORs all enumerated templates and permutations.
Neither says how that is done.

**Repair.** A balanced binary tree at most doubles the gate count, so the bound survives.

**Fix demand.** Say that every OR/AND of width `k` is a binary tree of `k−1` gates. The stated
polynomial bounds then refer to the gt-10:84–93 model.

**Surviving statement.** Unchanged.

### C19-r1-3 (MINOR): explicit size function `s` (downstream interface, not a gap in the proof)

**Location.** Statement 2–3 (lines 16–17) and ⟨1⟩4⟨2⟩3.

**What GT10 requires.** Explicit values of `m` and of a size bound
`s(n,T,Q,σ)=poly(log n, log T, Q, σ)`, computable in polynomial time from the parameters
alone (gt-10:266–271, 1027–1031, 1239–1245). `PaddedSuccinctDecider` pads the gate count so
that `5m+5+s` is a power of two, and `PCPparams` consumes `s` (gt-10:1399, 1555–1563).

**What the proof gives.** C19's statement gives `m` explicitly (line 73) but only says "size …
polynomial". The proof's loops do bound the size by a polynomial in
`|v|, log(F+2), Q+1, σ+1` whose constants are fixed once `E, C, e`, the driver table and `J`
are fixed. Since the bound depends on the actual lengths `|d|, |x|, |y|` only through
monotone terms, a parameter-only majorant `s(|v|,F,Q,σ)` exists and is computable.

**Problem.** That majorant is neither written down nor claimed.

**Fix demand.** Either add one sentence giving the explicit majorant, with its computation
time, or state in the delta that the explicit `s` of gt-10:269–271 is not claimed.

**Surviving statement.** Unchanged. The row below records "explicit `s` not stated".

### C19-r1-4 (MINOR): the hypothesis P should cite the C17 row as it now stands

**Location.** Statement, Machine hypothesis P (line 7); leaf inventory (line 109); delta 2
(line 114).

**Problem.** The file calls C17 "unreviewed" and its packed clause "a sufficient dependency
under its own hypotheses". C17 is now PROVED in amended form (`claims/CLAIMS.md:26`,
`verdicts/proof-C17-r1.md`).

**Check against C17 clause (2).** Clause (2) of the amended row reads: "under R … there is a
fixed three-input machine `U_L` of constant length which, on admitted `d` and matching encoded
`u`, returns the result of `Eval_L(d,u;f)` (bit or binary-string values, OutOfFuel, TypeError)
in time `<=C_L(|d|+|enc(u)|+f+1)^16`". I checked that this is P, with:

- `E = U_L` followed by a fixed tag/payload readback, with `C` enlarged by the readback cost;
- `e = 16`;
- the domain equal to the descriptions and registry satisfying R, and `u` the five-tuple
  under `enc_5`.

The quantity `1+|d|+|enc_5(u)|+F` is literally the same, the timeout and TypeError outcomes
both map to rejection, and the bit value is tagged.

**What C19 does not use.** No other C17 clause: not (1) (machine-to-term compilation), not H,
not (3)/V (λ-preservation). C19 also does not need the refuted sketched exponent 8.

**Missing from the amended row.** Nothing. The only thing the amended row lacks for an
unconditional C19 is the instantiation of R by the project's registry. The C17 row explicitly
records that the project registry fails R (`halts_within`). So C19 is unconditional only for a
registry and admitted class satisfying R.

**Fix demand.** Replace "unreviewed C17 … under its own hypotheses" by "C17 clause (2)
(PROVED, amended row), under its interface R". Do this in the statement, the leaf inventory
and the delta.

**Surviving statement.** Unchanged. It becomes: PROVED under P, and P holds by C17(2) whenever
R holds.

No MAJOR objection.

---

## What holds (checked step by step)

### Experiment, codecs and tariff

**The experiment.** The statement uses the external call `Eval_L(d,u;F)` with `d=ser(t)` and
Bit-one acceptance.

- The tex theorem writes `Eval_L(Quote(t),(n,x,y,a,b);F)` (part2b:109–113). In §8's notation
  that is the external API, whose "quote … denotes already transmitted bits". C16's proof
  reads it the same way (`proofs/C16-l-semantics.md:15`, §8:804–814).
- This is therefore the experiment the row speaks of. It is **not** the internal-term
  `Eval(Quote(t),…)` that C16(3) excludes.
- The fuel budget is preserved: `E` is run on the full external `F`, and `h` is paid exactly
  once inside the semantics `E` realizes (⟨1⟩1⟨2⟩3).

**Codecs and tariff.**

- The tuple codec (0→01, 1→10, terminator 00) matches part2a:39–42 and gt-03:105–111, with
  `|enc_5|=2Σ|u_i|+10`.
- The answer-cell codec (0→00, 1→01, ⊔→10, □→11) matches gt-10:211–226.
- `h=3+|d|+|enc(u)|` matches part2a:779–789.
- The branch `h_0>F` follows. `h ≥ h_0` for every answer pair, and prepayment fails at `F<h`
  (C16(3), at `proofs/C16-l-semantics.md:9` and ⟨1⟩3⟨2⟩2). On the ordinary branch,
  `13+|d|+2(|v|+|x|+|y|) ≤ F` gives `|d|+|v|+|x|+|y| ≤ F`.
- `F=0` falls in the contradictory branch, since `h_0 ≥ 13`.

### Reserved bits (⟨1⟩1⟨2⟩2–3, ⟨1⟩3⟨2⟩1)

The `2F` reserved bits are preserved, not merely asserted.

- Each reserved packet cell is tied by Initialization to exactly one reserved variable, so the
  first `4F` variables are literally the packet's A and B fields.
- The driver decodes every pair. It rejects `11` and data after a blank, so it accepts exactly
  `A=P_F(p)` and `B=P_F(q)`, and does so before and independently of `E`.
- `|p|,|q| ≤ F` follows from the field length.

### Time majorant (⟨1⟩1⟨2⟩4, ⟨1⟩2⟨2⟩3)

The bound holds:

- `|enc_5(u)| ≤ 6F+10`;
- `1+|d|+6F+10+F ≤ 8F+11 ≤ 12S` with `S=2+F+σ`;
- `H=c_1S^{max(1,e)}`;
- `T=c_2(10S+H+2)^2` bounds `O(D)+(H+1)·O(D+H+2)`;
- `W ≥ 10S+T+5` is a power of two, with the head starting at column 1, so the head never
  reaches column `W−1`.

`T` and `W` depend only on `F`, `σ` and fixed constants. `T` is polynomial in `F`, as it must
be: the explicit tableau is large and only the index width is logarithmic.

### Window lemma (⟨1⟩2)

**Why the sketch's lemma fails.** Lemma 11.1 (part2b:42–59) has `r_0` tracks and a separate
control input. ⟨2⟩1's example refutes it as stated: head 1 copies the bit under head 2, four
cells away, and nothing in the radius-one window at `j` or in the old control state
determines the new symbol. That symbol is a function of a scanned symbol the row does not
place in the window. The sketch's "shared finite-control component" cannot supply it.

**The replacement.** The proof uses the standard single-head simulation `U` (sweep, collect,
write, carry the marks) and a one-track tableau in which the state rides on the head cell.

**Checks.**

- Brute force (script (b)) confirms the iff for formatted one-head rows.
- Hand check: no head is ever created, since an unmarked center with no head neighbor copies
  unmarked. No head is lost, since a stay marks the center and a move marks exactly one
  neighbor. A move into the right sentinel has no successor.
- Unique-head propagation from a valid row 0 by induction is therefore correct, and no
  per-row uniqueness clause is needed.
- With Format, the `i=T` test (no marked cell in a state other than `q_Y`) forces acceptance.

**Is it still the right trace?** The trace is the run of `U` on driver-plus-`E`, not the CEK
trace. By P it decides the same bounded external predicate. Delta 1 says this honestly.

### Tseitin conversion (⟨1⟩3⟨2⟩2–3)

The gadget clause sets are exact; see script (a). Repeating literals and including all
permutations make membership in the sense of gt-10:121–137 independent of listing order.
Completeness and soundness follow by induction over rows.

### Index width and size (⟨1⟩4)

**Width.** `m=⌈log₂(4F+J(T+1)W)⌉ = O(log(F+2)+log(σ+2))`, with the constant depending on `e`,
which is fixed. The width uses only `F`, `σ` and constants, also on the contradictory branch:
`4F < M`, so `Z` at address `4F` exists.

**Recognizer.**

- Every gadget clause contains its gate's private output.
- Decoding each of the three addresses (subtract `4F`, then split at `log J` and `log W`, both
  powers of two) yields at most three anchors.
- Rebuilding the constant template at each anchor and comparing addresses and signs gives a
  recognizer that is sound (it accepts only generated clauses) and complete (every genuine
  clause is found through its own output).

**No super-logarithmic dependence.**

- Rows and columns enter only as `O(m)`-bit arithmetic.
- `n` enters only through `|v|` (selector) and the tariff check.
- `Q` enters only through the `x,y` selectors.
- The transition part is `poly(m)`, fixed table included.

This also gives the tex claim that the transition component has size `poly(log F, |t|)`
(part2b:111–113), in fact `poly(log F, log σ)`. Unlike the tex proof (part2b:131–133), it
does not need `Q ≤ F`, because the public lower bound `h_0` replaces it. This is stronger
than gt-10's `Q ≤ T` hypothesis and is valid.

### Decoupled five-block form (⟨1⟩5)

**The completion lemma.** A partial clause on distinct blocks, completed at address 0 with all
signs on the missing blocks, is equivalent to the conjunction of its completions: choose the
falsifying sign on each missing block. Checked exhaustively in script (a).

**The equalities.**

- `U3=U4=U5` uses two clauses per address.
- `A*[i]=U3[i]` and `B*[i]=U3[2F+i]` for `i<2F`.
- The tail units use the corrected parity (script (b)), and the pair count `(L−2F)/2` is
  integral, since `L` is a power of two at least 2.

**The gt-10 interface.** The block lengths `L,L,M,M,M` with
`L=2^{⌈log₂(2max(1,F))⌉}` match gt-10:1025–1026 and 1042, with `F` in the role of `T` and a
guard at `F=0`.

**The paper's own construction.** The paper frees the addresses on missing blocks
(gt-10:1043–1060). The proof's choice of address 0 defines a different clause set with the
same predicate on assignments. The proof says so, and the gt-10 definition of "succinctly
describes D" (gt-10:981–1006) is a property of the predicate, which is satisfied.

**My own 3CNF check (`M=8`, `F=1`).** It reproduces
`φ_C = Φ(w) ∧ (A*,B* copies) ∧ tails ∧ U3=U4=U5`.

**Corrected source typos.** The `(10)^{L−2T}` at gt-10:1123 should read `(10)^{(L−2T)/2}`,
which is consistent with gt-10:1101. The sign reversal at gt-10:1054–1057 is real.

### Hypothesis P

**Genuine.** ⟨1⟩6 shows that it fails for some C16 completions.

**Satisfiable.** Trivially for small classes: for the constant-true description, `E` only
compares `h` and a fixed direct cost with `F`. For the class that matters, C17 clause (2),
now PROVED, supplies it under interface R with `e=16` (see C19-r1-4).

**Not established here.** Whether the project registry or the descriptions produced by
Introspect satisfy R is a separate obligation. The C17 row says the current registry does not
(`halts_within`).

### Reconstruction of the counterexample (⟨1⟩6)

C16 Amendment B allows "any positive charge function of the operands alone" for the auxiliary
FuelBound (`proofs/C16-l-semantics.md:27`).

**The term family.**

- Take `t_z`: ignore the five arguments and internally `Eval` the quote of a nullary
  `true`-returning function under budget `FuelBound(z,1)=z`.
- Take `F_z=2^z`, `n=2`, `x=y=ε` and `Q=0`.
- Then `|t_z|=O(log z)` and `h=O(log z) ≪ 2^z`.
- The inner call needs constant fuel, so it fits in `z` for large `z`.

**The diagonal charge.**

- Charge `k(z,1)` is defined as follows. Run machine number `i`, where `2^i ∥ z`, for `2^z`
  steps on the constructor input for `t_z`.
- If it returns a well-formed circuit with at least `4F_z` variables whose formula has an
  extension with `A=B=(10)^{F_z}`, the charge is `F_z+1`. Then the inner budget request
  cannot be paid out of ambient fuel `< F_z`, the run gives OutOfFuel, and it rejects.
- In every other case the charge is 1, and the run accepts.
- `k` is total and computable, and depends only on the operands. It is not circular, because
  `t_z` does not depend on `k`.

**The contradiction.** Any constructor meeting statement 2 has a number `i` and runs in time
`poly(z)` on this family, since `log F_z=z` and `σ_z=O(log z)`. It therefore finishes within
`2^z` steps for large `z` among its infinitely many assigned `z`. Whatever it outputs then
contradicts the iff.

The counterexample is valid. It separates C16's quantification from P, and it is not a
counterexample to C17 under R, which fixes unit FuelBound charges.

### Citations

I checked these against their sources and found them accurate:

- part2a:35–43, 432–446, 777–789, 963–972;
- gt-03:105–111;
- gt-05:612–621;
- gt-10:84–138, 211–226, 236–272, 948–1006, 1043–1060, 1095–1127;
- `docs/DESIGN.md:22–28`;
- `docs/definitions.md:157`;
- C16 statement lines 5–9 and Amendment B.

---

## What answer reduction (gt-10) needs from C19, and whether it is delivered

**What it needs.** `PaddedSuccinctDecider`, which the PCP verifier calls at
gt-10:1555–1563, needs a machine that, on `(D,n,T,Q,σ,x,y)`, outputs a five-block circuit
with:

1. block widths `ℓ_0=⌈log 2T⌉` and `r_0=O(log T+log σ)`, depending only on `T` and `σ`;
2. the "succinctly describes D" property for every `a,b ∈ {0,1}^L`, with `2T`-bit canonical
   answer blocks and a blank tail through `L/2`;
3. size and running time `poly(log T, log n, Q, σ)`;
4. explicit `m` and `s` computable from the parameters (gt-10:1013–1031, 1227–1245). Padding
   to `2^m ≥ 2T` is a separate step, which `pad5` performs.

**What C19 delivers.** Under P it delivers items 1–3 with `F` in place of `T`, for the
predicate "`Eval_L(ser(t),(bin n,x,y,p,q);F)` returns Bit 1", and without `Q ≤ T`. It
delivers `m` explicitly. It does not state the explicit `s` of item 4 (C19-r1-3), although
its construction yields one.

**The caveat.** gt-10's predicate is "D accepts in time T", for a total decider. C19's
predicate is the fuel-`F` external experiment. The two agree only when `F` is a sufficient
fuel for the decider on every input in question. For a verifier with λ-bounded fuel, that
budget has to be measured in the same external experiment (delta 5). C17's amended row
REFUTES λ-preservation for the quoted packed measure and proves it only under the direct
reading V. So whoever instantiates `F` for AR must use a budget that is sufficient for the
external call, including its front-end charge `h`. This is not C19's obligation, but C19 does
not discharge it either.

**Applicability.** P must hold for the admitted class containing the deciders that
Introspect produces. That is C17(2) under R, and R is not checked for the project registry.

---

## Decision: PROMOTE (conditional on P)

**The SKETCH row as written: HOLD, not promotable.**

- Its window lemma on a multi-track bounded CEK trace, with a separate control input, is
  false as stated (⟨1⟩2⟨2⟩1).
- Its unconditional existence claim is false for some C16 completions (⟨1⟩6).

**The proof file's statement: PROMOTE.** It is the single-physical-head tableau under the
quantitative hypothesis P, as stated in the file, with the row below.

- **Conditions on the promotion.** Apply the MINOR fixes C19-r1-1 to C19-r1-4 in
  `proofs/C19-cook-levin-L.md`.
- **Dependencies.** C16 is PROVED. The one external quantitative input, P, is ASSUMED. It is
  discharged by C17 clause (2), which is PROVED in amended form, exactly when interface R
  holds.
- So the row is "PROVED under hypothesis P as stated". It is not conditional on an unproved
  claim.

**AUTHORIZED row:**

| C19 | (Cook--Levin for `L`-descriptions, single-head tableau, amended) Fix the analytic bit codec, a realization of C16 with conventions A–C, and a class of admitted closed five-argument descriptions with binary-index/string/Bit-result interface; `d=ser(t)`, `v=bin(n)`, `u=(v,x,y,p,q)`; acceptance means the **external** call `Eval_L(d,u;F)` (front-end tariff `h=3+\|d\|+\|enc_5(u)\|` prepaid) returns `Value(1_Bit)`; false, TypeError and OutOfFuel reject. Hypothesis P: a fixed multitape machine `E` and integers `C,e>=1` decide this predicate on every admitted `d`, matching `enc_5(u)` and binary `F` within `C(1+\|d\|+\|enc_5(u)\|+F)^e` steps; P is supplied by C17 clause (2) (PROVED, amended) with `e=16` for registries and descriptions satisfying its interface R. (1) For the fixed single-head simulator `U` of driver+`E` there are a finite alphabet `Gamma_L`, one track (`r_0=1`) and a Boolean `omega(l,c,r,c')` such that, for two rows with valid endmarkers, legal symbols and exactly one physical head, the second is the one-step successor iff `omega` holds at every position (no time bound needed). (2) Under P, a uniform algorithm on `(t,n,F,Q,sigma,x,y)` with `\|d\|<=sigma`, `\|x\|,\|y\|<=Q` outputs a 3SAT relation circuit (three `m`-bit addresses, three signs) of a 3CNF `Phi` on `M=2^m` variables whose first `2F`/next `2F` variables are blocks `A`/`B`, such that for every `A,B`: `(exists c) Phi(A,B,c)` iff `A=P_F(p)`, `B=P_F(q)` (answer codec 0->00,1->01,blank->10) for some `p,q` with `Eval_L(d,(v,x,y,p,q);F)` accepting; `m=ceil(log2(4F+J(T+1)W))` depends only on `F,sigma` and is `O(log(F+2)+log(sigma+2))`; size and construction time are polynomial in `\|v\|,log(F+2),Q+1,sigma+1` (no `Q<=F` hypothesis; the public lower bound on `h` yields a contradictory relation when `3+\|d\|+2(\|v\|+\|x\|+\|y\|)+10>F`); the explicit size function `s` of gt-10:269–271 is not stated. (3) With `L=2^ceil(log2(2max(1,F)))`, the decoupled five-block relation (block lengths `L,L,M,M,M`; each 3SAT clause's first/second/third literal in `u_3,u_4,u_5`, missing blocks completed at address 0 with all signs, equalities `u_3=u_4=u_5`, `A*[i]=u_3[i]`, `B*[i]=u_3[2F+i]` for `i<2F`, blank tail `(10)^((L-2F)/2)` with even index positive) has, for every `A*,B*` of length `L`, a satisfying assignment of its last three blocks iff `A*=P_{L/2}(p)`, `B*=P_{L/2}(q)`, `\|p\|,\|q\|<=F`, accepted as above; same bounds. The bounded trace is the physical run of `U` (`T+1` rows, `T` a fixed polynomial in `F,sigma` under P), not the CEK trace; the sketched multi-track window lemma with separate control is false as stated (distant second head), and the sketched unconditional existence fails for some C16 completions (diagonal FuelBound charge, `proofs/C19-cook-levin-L.md` ⟨1⟩6). Corrects gt-10:1054–1057 tail signs and gt-10:1123 repeat count `(L-2T)/2`. Agreement with a verifier's unbounded decision needs `F` sufficient for the external call on the inputs in question. Leaves: CITED part2a.tex §8/§9 (35–43, 432–446, 578–698, 777–813, 963–972), part2b.tex §11, gt-03-prelim.tex:46–85,105–111, gt-05-games-normalform.tex:612–621, gt-10-answer-reduction.tex:84–138,200–272,948–1129, DESIGN.md:22–28,39–51, definitions.md:157; dependency C16 (PROVED); ASSUMED hypothesis P (discharged by C17(2) under R; R is not established for the project registry). Written derivations only; `bounded_trace`, `cook_levin` and `decouple5` now exist and implement the decoupled five-block placement and its guarantee on two one-bit-answer fixtures; the alphabet, window function and answer-block reservation are not implemented and remain CITED/ASSUMED (`verdicts/tb3-r1.md`); the `2^m >= 2T` obligation is enforced by `pad5` as a construction step (brief 63). | PROVED | C16,C17 | `proofs/C19-cook-levin-L.md` (amends `docs/analytic/parts/part2b.tex` §11.1–§11.3, Lemma 11.1, Theorem 11.2) | — | `verdicts/proof-C19-r1.md` |

**Conditions:** apply C19-r1-1 to C19-r1-4 in the proof file. C19-r1-4 changes only the
citation of P's supplier, not the statement.

VERDICT: PASS-WITH-NITS(C19-r1-1, C19-r1-2, C19-r1-3, C19-r1-4)
