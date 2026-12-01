# Verdict — claims C22 (refuted sketch clauses) and C23 (external fuel sufficiency), round 1

Reviewer: independent adversarial reviewer (brief 127, template 112, common rules 106).

**Files reviewed.**
- `proofs/C22-refuted-sketch-clauses.md` (69 lines)
- `proofs/C23-external-fuel-sufficiency.md` (68 lines)
- The prover's task: `briefs/119-w2-remainders.md` (78 lines), tasks 2–3. I did not read `briefs/119-w2-remainders.last.md`.

**Sources opened and checked against the citations.**
- `docs/analytic/parts/part2a.tex:35–43, 955–975, 1165–1218, 1375–1392, 1428–1460, 1505–1535`
- `docs/analytic/parts/part2b.tex:30–150`
- `proofs/C16-l-semantics.md:1–31`, `proofs/C17-machine-term-bridge.md:88–112`, `proofs/C19-cook-levin-L.md:1–20, 36–100`
- `proofs/C20-L-specification.md` (all 76 lines), `proofs/C20-L-realization.md:1–20`
- The C16–C19 rows of `claims/CLAIMS.md`
- `verdicts/proof-C17-r1.md` (Required answer 1), `verdicts/proof-C18-r1.md` (C18-r1-2, C18-r1-4), `verdicts/proof-C19-r1.md` (window lemma; "What answer reduction needs")
- `ground-truth/gt-03-prelim.tex:100–112`, `gt-05-games-normalform.tex:605–656`, `gt-12-compression.tex:20–56, 420–495`
- `ground-truth/gt-10-answer-reduction.tex:80–180, 195–275, 940–1135, 1170–1250, 1450–1475, 1548–1568, 1805–1832`
- `ground-truth/nw19/nw19-tseitin-arith.tex:10–30`

**What I ran.** One throwaway script, `/tmp/claude-1000/rev127/chk.py` (under a second), checked three things:
- The public tariff bound `T+15+h ≤ 28+σ+11T` with `|v|≤T`, `|x|,|y|≤Q≤T`, `|p|,|q|≤T`, `|d|≤σ`. All `T<40`, `Q≤T`, `σ<12` hold: 0 violations.
- The step-3 identity `n^λ+15+h(σ;|v|,Q,Q,T,T) = n^λ+28+σ+2|v|+4Q+4T` and the inequality `|v|≤n≤n^λ`, for `2≤n≤8` and `λ≤3`.
- The C23 ⟨2⟩1 interval permutation, by brute force for every `1≤T≤F≤4`. The map is a bijection on `[0,4F)`. With the new tail `[4T,4F)` forced to even=1/odd=0, the old field `A` is `P_F(p)` iff the new prefix is `P_T(p)`, with the same `p`. The same holds for `B`, tested on canonical and non-canonical `b`.

I ran no git, no test suite, no Julia and no pdflatex.

**Status of the dependencies.**
- C16, C17, C18 and C19 are PROVED rows.
- C20 (`proofs/C20-*.md`) has no row and no verdict. Its reviewer (brief 125) is running in parallel. Both files use C20 only through its stated clauses, and I review them on that basis.
- C21 has a round-1 verdict `verdicts/proof-C21-r1.md` (PASS-WITH-NITS), but no row in `claims/CLAIMS.md` yet.

---

## Objections

### C22-r1-1 (MINOR) — (ii) names an unentered row as its replacement

**Location.** C22 (ii) "Replacement" (line 23).

**Finding.** "C21 constructs a total term diagonal … and proves GT12 lem:dhalt-values." C21 is not in `claims/CLAIMS.md`. Its verdict exists, but its row has not been entered. The established replacement is C18(4) (PROVED): both own-code equations, and lem:dhalt-values for `e_F` and `e_K`.

**Fix.** Name C18(4) as the PROVED replacement. Cite C21 only "per its row once entered".

**Surviving statement.** The refutation itself is unaffected.

### C22-r1-2 (MINOR) — (iii-a): say exactly which form of Lemma 11.1 is refuted

**Location.** C22 (iii-a) Claim (line 27) and Replacement (line 33).

**Finding.** As printed (part2b:42–55), Lemma 11.1 is existential: "There is a finite alphabet, a fixed number r_0 of tracks, and ω …". The rows it speaks of belong to an unspecified compiled `Û_L`. The counterexample refutes the *generic* statement that the proof argues (part2b:57–80):

> every multitape machine whose step changes control, scanned cells and head positions by at most one has, in the direct multitrack encoding with a separate control component, the radius-one property.

It does not refute the existence of some encoding with that property. C19(1) proves such an encoding (one physical head, state on the head cell). The proof file's claim sentence ("solely from the stated multitape transition assumptions") points at the right scope but leaves it informal.

I checked the counterexample independently:
- head 1 is at column 1 and head 2 at column 5, reached from both inputs by the same fixed-state moves;
- columns 0–2 and the old control state are identical in the two runs;
- the new symbol at column 1 is 0 in one run and 1 in the other.

It is correct.

A remark the prover may add (optional): the printed ω must also output the *next control state* from a window far from every head. That already fails for any machine whose next state depends on a scanned symbol, even with one head.

**Fix.** State the refuted claim as the universally quantified generic statement (as in the AUTHORIZED row below). Say that the existential lemma, for a chosen single-head simulator, is C19(1).

**Surviving statement.** The refutation of the generic form, which is what the C19 row's "false as stated (distant second head)" means.

### C22-r1-3 (MINOR) — (iv) depends on C20's evaluation order; say which features it uses

**Location.** C22 (iv) ⟨1⟩1–⟨1⟩2 (lines 49–59).

**Finding.** I recounted the witness under `proofs/C20-L-specification.md:25–39, 50`.

- **`S` side, cost 6:** push head frame for If (1), push guard frame (2), push nil operand frame (3), nil (4), pop (5), `head(nil)` TypeError (6). At `f−3=6` it reaches TypeError, since a terminal outcome on the last unit stands (C20:37).
- **`Fix(P)` side:**
  - The Fix is ready in operator position (C20:25).
  - The literal argument costs 3: push, synthetic literal, pop (C20:39).
  - The unfolding costs 3 (C20:32).
  - The resumed `Apply(P, ready bit)` then needs the same 6 units.
  - At `f=9` the request for unit 10 fails, so the run is OutOfFuel.

Sorting is valid:
- `A1=Arrow(Bit;Bit)`.
- The single `self_code:Quoted(A1)` site is an executable operand (C20:15).
- The guard has declared sort Bit, and neither branch is forced.

So the counterexample is correct. Its exact numbers are C20's, and C20 is under review. The conclusion needs only three features:
- (a) Apply forces its head before its arguments;
- (b) literal arguments are prepared before the Fix contraction;
- (c) some well-sorted guard errors at a finite cost `e`.

Then `S` stops at `e`, while `Fix(P)` needs at least `e+3+1` units.

**Fix.** Add one sentence naming (a)–(c), and say that the counts are those of C20 §3.

**Surviving statement.** The refutation is unchanged. The C18 row already records the same failure mode.

### C22-r1-4 (MINOR) — (ii) cites C16's charges where the rest of the file uses C20

**Location.** C22 (ii) ⟨1⟩2 (line 21).

**Finding.** The text "one for beta and one for the final return" uses C16's convention. Under C20 the minimum inner cost differs, but it is still more than 1:
- for a lambda code root, at least push plus closure (2 units) before beta;
- for a Fix root, the unfolding alone costs 3.

I also checked the other side. gt-12:426–449 and 488–492 show that `𝒟^halt` halts on every input, because Compress and the compressed decider are total "regardless of what input is given". gt-05:648–650 exempts `n=1` from the time bound. The counterexample (M never halts, λ=1, n=1) is therefore correct under either convention.

**Fix.** State that the bound "inner budget 1 < minimum inner cost" holds under both C16 A–C and C20 §3.

**Surviving statement.** Unchanged.

### C23-r1-1 (MINOR) — the leaf inventory does not mark C20 as unreviewed; the row must be conditional

**Location.** C23 statement, and the leaf inventory (line 65).

**Finding.** C20 supplies four things:
- the ready/literal entry conventions used in step 1;
- the packed tariff, whose `h` C20 defines (C20:25);
- hypothesis P with `e=16` (realization:5–13) for step 4;
- M, R and H, through which C17(3)'s reverse translation supplies the paper decider of step 3.

C20 has no row.

**Fix.** Mark C20 as "under review (brief 125)" in the leaf inventory. The row is "PROVED conditional on C20 as stated" (see below).

**Surviving statement.** As in the AUTHORIZED row.

### C23-r1-2 (MINOR) — step ⟨1⟩1 compresses its simulation invariant

**Location.** C23 ⟨1⟩1 (line 27).

**Finding.** "All other term transitions then produce equal data and charges by induction" states the result without the invariant. I supply it and confirm it.

*Invariant.* Configurations of the two runs are equal except that each input cursor at offset `k` corresponds to a heap spine for the same suffix.

*Why it is preserved.* Every C20 rule's charge and outcome depend only on tags, declared sorts, bits read in order, and payload lengths. The sources:
- C20:23: "No operation observes an address …";
- C20:43: "Tariffs do not depend on heap layout";
- C20:53: strEmpty/strFirst/strRest/natDigits "all cost 1, also on lazy tapes";
- C20:49: list operations;
- the long tariff reads every input to its end.

*Accounting.* Head forcing is identical on both sides. The 5×3 units of literal preparation sit outside every inner ledger. The verifier side alone pays the one-unit Bit check (C20:27). So `D+15` is conservative, as claimed.

**Fix.** Write the invariant in one sentence with these line citations.

**Surviving statement.** Unchanged.

### C23-r1-3 (MINOR) — gate basis for gt-10's PCP step

**Location.** C23 ⟨1⟩5, gate budget (line 54) and padding (line 59).

**Finding.** The wrapper uses XOR gates and NOT gates, and pads with unreachable NOT gates. gt-10's PCP decider (gt-10:1563–1567) says the circuit "contains at most s AND and OR gates" and Tseitin-transforms it on `m'=5m+5+s` variables.

NW19's Tseitin (`nw19-tseitin-arith.tex:16–28`) allows any gate on one or two variables. Its exact count `7s+(s−1)` presumes single basic gates. gt-10:84–93 allows any fan-in-2 Boolean gate. gt-10's own wrapper (`o_1≠o_3`) needs negation anyway.

**Fix.** Declare the basis {AND, OR, NOT} with fan-in ≤ 2. Expand each XOR into at most 5 gates per bit. This still fits the stated `200(m+3)` per operation, so `k=10^6` stands. Note that `s_19` (pins+gates+wires) over-counts gates, so `s_0` bounds the gate count that gt-10 asks for.

**Surviving statement.** Unchanged.

### C23-r1-4 (MINOR) — ⟨1⟩6: the simulation of `N` must be a direct application, not an Eval

**Location.** C23 ⟨1⟩6 (line 61).

**Finding.** "Use the fixed term simulation of C17 … with no cap enclosing the simulated run." Every Eval node carries a fuel expression (C20:36), which is a cap. The witness must apply the closed term `t_N` of C17(1) directly, as an ordinary Apply inside the index-one arm. Its behaviour is then that of `eval_L(t_N,·)`: it diverges in fuel when `N` does not halt, and returns at finite fuel when `N` halts (C17(1), C16(3)).

With that reading I checked the reduction.
- `λ` is computable from `N`.
- When `N` halts, the verifier is total and directly λ-bounded: constant cost at `n≥2` on all strings, and no bound is required at `n=1` (gt-05:648–650).
- A computable `g` would give a finite trial at `n=1` with empty strings that returns true iff `N` halts.

So no computable index-one budget follows from direct λ-boundedness, and the row must keep "direct fuel `T(1)` suffices at `n=1`" as a premise. That premise is the analogue of gt-10's `TIME_D(n)≤T(n)` for all `n` (gt-10:1817–1823).

**Fix.** Say "apply `t_N` directly (no Eval node)".

**Surviving statement.** Unchanged.

---

## What holds

**C22 (i).**
- gt-05:612–621 takes `TIME_D(n)` as a maximum over all `(x,y,a,b)`.
- The one-transition decider with the C17-accepted field-two identity sampler is λ-bounded (C17 verdict, ⟨1⟩4 check).
- At `n=2` with `x=0^j`, `j=2^{A_0λ}`, the prepaid tariff `h=3+|d|+2Σ|u_i|+10` (part2a:35–43; C20:25; C16(3)) exceeds `2^{A_0λ}` for every term.
- The replacements C17(1) and C17(3) are PROVED and say what the file claims.

**C22 (ii).** Valid (see C22-r1-4).
- `halts_within(M,1)` is false for an M that never halts.
- `FuelBound(1,1)=1` (part2a:1440–1450).
- The paper side returns a bit.
- The file is right that this already fails for the printed cap. Pointwise agreement of repaired diagonals is a separate, open question.

**C22 (iii-a).** Valid for the generic form (C22-r1-2).

**C22 (iii-b).** Valid. I checked each element.
- *Allowed completion.* C16 Amendment B (C16:29) admits "any positive charge function of the operands alone".
- *Computable tariff.* The diagonal tariff is computable and total:
  - the simulation of printer `i = ν_2(z)` is bounded to `2^z` steps;
  - the satisfiability test on a printed circuit with `2^m` variables is a finite enumeration.
- *Self-containment.* `t_z` and `F_z=2^z` do not depend on the tariff, so there is no circularity.
- *Size of the instance.* `σ_z=O(1+log z)` (prefix codec, part2a:432–446).
- *Diagonal step.* A printer that runs in polynomial time in `z` finishes within `2^z` steps for all large `z` with `ν_2(z)=i`. On empty answers:
  - if the circuit asserts acceptance, the tariff `F_z+1` makes the call time out;
  - otherwise the tariff is 1, and the call costs `O(log z)+O(1) ≤ 2^z` and accepts.

  Either way the iff fails.
- *Replacement.* The replacement (C19 under P) is correct.

**C22 (iv).** Valid (see C22-r1-3). (10.3) at part2a:1383–1388 is indeed stated "for every well-sorted P, argument tuple u", on the literal experiment.

**C23 ⟨1⟩2–⟨1⟩3 arithmetic.**
- `F_u = n^λ+28+|d|+2Σ|u_i|`.
- `T+15+h ≤ 28+σ+11T` (script).
- `|v|≤n≤n^λ` for `n≥2`.
- `n^λ ≤ 2^{μλn}` and `(λn)^μ ≤ 2^{μλn}`, so `Q≤T` holds at gt-10's schedule.
- The remark is correct: for gt-10's `T(n)`, `log F` cannot be polynomial in `log n` and `λ` alone, because one answer of length `T(n)` costs `≥2T(n)` of tariff.

**C23 ⟨1⟩3, second paragraph.** C17 ⟨1⟩5.2–5.3 gives a reverse-translated decider of time `≤ 3C'4^{16}B^{17} ≤ n^{Aλ}`, with size `≤ (a_U+b_U)λ ≤ Aλ`. So with `T ≥ max(n^{Aλ},Q)` the three predicates coincide at `n≥2`.

**C23 ⟨1⟩4.**
- ⟨2⟩1: the interval map sends `j`, `j+2F−2T`, `j−2T`, `j` on `[0,2T)`, `[2T,4T)`, `[4T,2F+2T)`, `[2F+2T,4F)`. It is a bijection, and the endpoints are even (script).
- ⟨2⟩2 is exactly gt-10 prop:standard-succinct-sat's bullet (gt-10:247–262), with the verifier bit in place of "accepts in time T" and `m` unchanged.
- ⟨2⟩3 reproduces gt-10:1037–1048 with the corrected tail signs (even index positive, as in C19), widths `ℓ_0=⌈log 2T⌉` (gt-10:1015) and `r_0=m`, and `2^m≥4F≥2T` for the padded form (gt-10:1238).

**C23 ⟨1⟩5.**
- `m` depends only on `(T,σ)`, through `F(T,σ)`, as gt-10:264 and 1237 require. The formulas for `S, H, H_0, W_0, m, B, s_19` match C19 ⟨1⟩1⟨2⟩4, ⟨1⟩2⟨2⟩3, ⟨1⟩4⟨2⟩1 and ⟨1⟩4⟨2⟩3 (C19 proof lines 39–41, 66, 69–81).
- `5m+5+s = 2^{⌈log2 K⌉}` with `s≥s_0` gives gt-10:1240–1241 exactly.
- `s` is polynomial in `|v|, log(T+2), Q+1, σ+1`, and the parameters are computable in time polynomial in their binary lengths (gt-10:1244–1246).
- The wrapper's operation count (about 24+10+168+6 < 300) and `200(m+3)` gates per operation are loose but valid (subject to C23-r1-3).

**C23 ⟨1⟩6.** Valid (C23-r1-4). The file states the index-one premise honestly.

**Does C23 give what answer reduction needs?** Yes, on the stated domain. C23 supplies the object of gt-10 prop:explicit-padded-succinct-deciders (1225–1246), which the PCP decider builds at gt-10:1563–1567:
- the original `2T`-bit answer interface and the blank tails;
- explicit `m(T,σ)` and `s(n,T,Q,σ)`;
- the power-of-two identity.

This holds for the predicate "verifier bit = 1" on answers of length `≤T`, and it is the paper's "accepts in time T" for the C17(3)-compiled paper decider when `T` bounds its time.

It requires two premises:
- C20's hypothesis P;
- at `n=1`, a separately established direct fuel `T(1)`, mirroring gt-10's own time premise at 1817–1823.

It does not certify the Julia front end.

---

## Decision — C22: PROMOTE (as five REFUTED rows)

Conditions: apply C22-r1-1 to C22-r1-4 in `proofs/C22-refuted-sketch-clauses.md`. No row below rests on an unproved claim, except that row C22e's exact counts are those of C20's definition text (C22-r1-3). A refutation within a stated definition needs no proof of that definition.

**AUTHORIZED rows:**

| C22a | (Refuted: quoted-call λ-preservation; part2a §9 Thm 9.4 with fuel measured by (9.2), part2a:955–972, 1170–1215) Refuted statement: there is an integer `A_0>=1` such that every λ-bounded paper verifier (gt-05 def:lambda, 641–654) has a term translation `t` whose **external** packed call `Eval_L(ser(t),enc_5(bin n,x,y,a,b);f)` returns its decision at some `f<=n^{A_0 λ}`, for every `n>=2` and all strings. Counterexample, for every `A_0`: the decider that writes 1 and halts after one transition on every input, paired with the fixed field-two, dimension-one identity CL sampler (gt-04:35–57, 572–601; level one, constant time on legal calls), with `λ` at least both description lengths and `2^λ` above both constant times. At `n=2`, `y=a=b=ε`, `x=0^j`, `j=2^{A_0 λ}`, the prepaid front-end tariff `h=3+\|d\|+\|enc_5(u)\|>=2j>2^{A_0 λ}` (part2a:35–43, 777–789; C16(3)) exceeds the budget whatever the term. gt-05:612–621 takes `TIME_D` over all strings, so this input is in scope. True replacements: C17(1) (packed bound with the input length `X`) and C17(3) (direct reading V), both PROVED. | REFUTED | C16,C17 | `proofs/C22-refuted-sketch-clauses.md` (i) | — | `verdicts/proof-C22-C23-r1.md` |
| C22b | (Refuted: §10 thm:fixed-point-equivalence, part2a:1512–1530, the pointwise clause) Refuted statement: for every machine `M` and `λ>=1`, the three presentations (paper `e_F` of gt-12 fig:halt_f; Kleene `e_K`; `D_{M,λ}=YCode(Ψ_{M,λ})` exactly as in (10.4)–(10.5), with inner budget `FuelBound(n,λ)`) compute the same partial function on `(bin n,x,y,a,b)`. Counterexample: `M` never halts on blank input, `λ=1`, `n=1`, `x=y=a=b=ε`. The paper decider returns a bit, since Compress and the compressed decider are total "regardless of what input is given" (gt-12:426–449, 488–492) and gt-05:648–650 exempts `n=1` from the time bound. `D_{M,λ}`'s only reachable arm runs the returned decider code under inner budget `1^1=1`, and every closed decider code root needs at least 2 inner units: a lambda root needs frame plus closure before beta; a Fix root needs unfolding `c_Y=3` (C16 A–C; C20 §3). So no bit is returned at any ambient fuel or any `F_C`. Not refuted, and open: pointwise agreement of budget-repaired diagonals; Compress is description-sensitive. True replacement: C18(4) (PROVED), the own-code equations and gt-12 lem:dhalt-values for `e_F` and `e_K`. A total term diagonal is the subject of C21, cited per its own row once entered. | REFUTED | C16,C18 | `proofs/C22-refuted-sketch-clauses.md` (ii) | — | `verdicts/proof-C22-C23-r1.md` |
| C22c | (Refuted: the generic multitrack window lemma behind part2b Lemma 11.1, part2b:34–83) Refuted statement: for every multitape machine whose single transition changes the finite control, the scanned cells and each head position by at most one, the direct multitrack encoding (one track per tape, one head marker per track, control as a separate component) admits a function `ω` such that, for every interior column `j`, the column-`j` symbols of the next row and the next control state are determined by the radius-one windows `(j-1,j,j+1)` of the current row and the current control state. Counterexample: a two-tape machine with head 1 at column 1 and head 2 at column 5, reached in fixed control states from two inputs that differ only at track-2 column 5, whose state `q` copies the bit under head 2 into the cell under head 1 and stays, entering the same state on both bits. Columns 0–2 and the control agree in both runs, but the new column-1 symbol is 0 in one and 1 in the other. This refutes the generic statement argued by the proof of Lemma 11.1. The existential lemma for a chosen single-head simulator (state on the head cell, one track) is C19(1), PROVED. | REFUTED | C19 | `proofs/C22-refuted-sketch-clauses.md` (iii-a) | — | `verdicts/proof-C22-C23-r1.md` |
| C22d | (Refuted: unconditional existence in part2b Thm 11.2, part2b:94–148, for all C16 completions) Refuted statement: for every completion of §8 satisfying C16 conventions A–C (in particular every positive, operand-only charge for the auxiliary FuelBound operation, C16 Amendment B) there is a polynomial-time algorithm on `(t,n,F,Q,σ,x,y)`, polynomial in `\|bin n\|, log(F+2), Q+1, σ+1`, that outputs a three-address 3SAT relation circuit with C19(2)'s layout (first `2F` and next `2F` variables are the answer blocks) and C19(2)'s iff for the external Bit-one experiment. Counterexample: a single computable diagonal tariff. On operands `(z,1)`, `z>0`, let `i=ν_2(z)`. Simulate binary printer `i` for `2^z` steps on the public instance of `t_z` (which ignores its inputs and Evals the quote of a nullary true function at budget `FuelBound(z,1)=z`), with `n=2`, `F_z=2^z`, `Q=0`, `σ_z=\|ser t_z\|=O(1+log z)`, `x=y=ε`. If the printed circuit admits an extension of `A=B=(10)^{F_z}`, charge `F_z+1`; otherwise, and on all other operands, charge 1. Every polynomial-time printer `i` finishes within `2^z` steps for large `z` with `ν_2(z)=i`, and on empty answers its iff then fails in both cases. True replacement: C19(2)–(3) under hypothesis P (PROVED). P for the fixed language of C20 is C20's claim. | REFUTED | C16,C19 | `proofs/C22-refuted-sketch-clauses.md` (iii-b) | — | `verdicts/proof-C22-C23-r1.md` |
| C22e | (Refuted: (10.3) of part2a thm:ycode, 1381–1389, on literal arguments for non-lambda heads) Refuted statement: for every well-sorted `P` with exactly one executable `self_code:Quoted(A)` site, every literal argument tuple `u` and every `f>=3`, the direct literal runs (part2a:694–698) of `Fix(P)` at `f` and of `S=P[self_code->Quote(Fix P)]` at `f-3` have the same outcome tag. Counterexample, in the language of C20 §§2–4: `A1=Arrow(Bit;Bit)`, `P=If(head(nil[Bit]), λx:Bit.(λz:Quoted(A1).true)(self_code), λx:Bit.false)`, `u=(litBit true)`, `f=9`. `S` reaches TypeError at cost 6 before preparing its argument. `Fix(P)` pays 3 for the literal argument and 3 for unfolding, then needs the same 6, so it is OutOfFuel at 9. The witness uses only three features: Apply forces its head before its arguments; arguments are prepared before the Fix contraction; some well-sorted guard errors at a finite cost. True replacement: C18(3) (PROVED), on ready arguments, and on proper ground literals for lambda-headed bodies, which covers the self-reference used in compression. | REFUTED | C16,C18 | `proofs/C22-refuted-sketch-clauses.md` (iv) | — | `verdicts/proof-C22-C23-r1.md` |

## Decision — C23: PROMOTE, PROVED conditional on C20 as stated

Conditions: apply C23-r1-1 to C23-r1-4 in `proofs/C23-external-fuel-sufficiency.md`. If C20's review changes the entry conventions, the tariff `h`, the Bit boundary check or the exponent 16, the constants 15, 28, 11 and `e` here must be rechecked.

**AUTHORIZED row:**

| C23 | (External fuel sufficiency; bridge from C19 to gt-10 answer reduction) PROVED conditional on C20 as stated. Fix the language of C20 (spec §§2–4): ready verifier entry with a one-unit Bit boundary check, the literal direct experiment, the packed external call with prepaid `h=3+\|d\|+\|enc_5(u)\|`, and the rail codec of `2\|s\|+2` bits per component. Let `t` be the decider of a total, directly λ-bounded L-verifier (C17(3), reading V), `λ>=1`, `d=ser(t)`, `v=bin(n)`, `u=(v,x,y,p,q)`. (1) If the ready call returns bit `b` within `D` units (boundary check included), then the literal direct call returns `b` within `D+15` (five synthetic literals at 3 units each), and the external call `Eval_L(d,u;F)` returns `b` for every `F>=D+15+h` (C16(2)–(3)). Hence for `n>=2` and all strings, `F_u=n^λ+28+\|d\|+2(\|v\|+\|x\|+\|y\|+\|p\|+\|q\|)` suffices. At `n=1`, `n^λ` must be replaced by a separately established sufficient direct budget: no computable function of `λ`, a description-size bound and the length bounds bounds index-one direct fuel over all total directly λ-bounded verifiers (reduction from blank-tape halting, proof ⟨1⟩6). (2) For integers `T>=1`, `Q<=T`, `σ>=\|d\|` with `\|v\|<=T`, and direct fuel `T` sufficient for every call with `\|x\|,\|y\|<=Q` and `\|p\|,\|q\|<=T`, the single budget `F(T,σ)=28+σ+11T` suffices for every such external call. At `n=1` the sufficiency of `T` is a premise, the analogue of gt-10's `TIME_D(n)<=T(n)` (1817–1823). (3) Build the circuit as follows: apply C19(2) to `(d,n,F(T,σ),Q,σ,x,y)` with P from C20 (`e=16`); reorder the first `4F` variables to (A prefix `2T`, B prefix `2T`, A tail, B tail); add unit clauses forcing `[4T,4F)` to blank pairs `10` (even index positive). The result is a 3SAT relation circuit on `3m+3` inputs such that, for all `a,b` in `{0,1}^{2T}`, `(exists c) Φ(a,b,c)` iff `a=enc_Γ(p,⊔^{T-\|p\|})`, `b=enc_Γ(q,⊔^{T-\|q\|})` with `\|p\|,\|q\|<=T` and the verifier's bit on `(n,x,y,p,q)` is 1. This is gt-10 prop:standard-succinct-sat (236–272) with "D accepts in time T" replaced by the verifier's bit. The decoupled five-block circuits follow, with the same iff for every exposed pair of strings: widths `⌈log2 2T⌉,⌈log2 2T⌉,m,m,m` (gt-10:981–1032), and five widths `m` with `2^m>=4F>=2T` (gt-10:1225–1246). Explicit parameters, with `F=F(T,σ)`: `S=2+F+σ`, `H=c_1 S^16`, `H_0=c_2(10S+H+2)^2`, `W_0=2^⌈log2(10S+H_0+5)⌉`, `m(T,σ)=⌈log2(4F+J(H_0+1)W_0)⌉=O(log(T+2)+log(σ+2))`, `B=10+2m+\|v\|+\|bin F\|+2Q+σ`, `s_19=1+3aB^{b_*}`, `s_0=s_19+10^6(m+3)`, `K=5m+5+s_0`, `s(n,T,Q,σ)=2^⌈log2 K⌉-(5m+5)`. The constants `c_1,c_2,J,a,b_*` are fixed by C19's evaluator templates. Gate basis is {AND, OR, NOT}, fan-in at most 2. Gate counts are at most `s_0` (unpadded) and exactly `s` after padding with unreachable gates; `5m+5+s` is a power of two. `s` and the construction time are polynomial in `\|v\|, log(T+2), Q+1, σ+1`, and the parameters are computable in time polynomial in their binary lengths. (4) At `n>=2`, C17(3)'s reverse translation instantiated by C20 (fixed `A>=1`) gives a bit-identical paper decider of size `<=Aλ` and time `<=n^{Aλ}`. With `T>=max(n^{Aλ},Q)` and `σ` above both description lengths, "the external run returns Bit 1", "the term accepts" and "that paper machine accepts in time T" coincide on every canonical answer pair. For gt-10's `T(n)=2^{μλn}`, use the parameter `Aλ`. Not claimed: a time or fuel bound at `n=1` from direct λ-boundedness; `log F` polynomial in `log n` and `λ` alone for gt-10's exponential `T(n)` (one answer of length `T(n)` costs at least `2T(n)` of tariff); any statement about the Julia front end. Leaves: CITED C20 spec §§2–4 and realization statement (`N^16` evaluator; M, R, H, language part of V), under review (brief 125); C16(2)–(3), C17(3), C19(2)–(3) and C19's explicit majorant (proof lines 66–94), all PROVED; gt-03:105–111, 144–153; gt-05:612–654; gt-10:84–138, 200–272, 948–1032, 1225–1246, 1455–1567, 1805–1828; NW19 Tseitin (`ground-truth/nw19/nw19-tseitin-arith.tex:12–28`). ASSUMED: totality and direct λ-boundedness of the input verifier, and the public promises `T`, `Q`, `σ`, including sufficiency of direct fuel `T` at `n=1`. Written derivations only; no Julia implementation claim. | PROVED | C16,C17,C19,C20 | `proofs/C23-external-fuel-sufficiency.md` | — | `verdicts/proof-C22-C23-r1.md` |

No MAJOR objection in either file. Neither final row depends on C21.

VERDICT: PASS-WITH-NITS(C22-r1-1, C22-r1-2, C22-r1-3, C22-r1-4, C23-r1-1, C23-r1-2, C23-r1-3, C23-r1-4)
