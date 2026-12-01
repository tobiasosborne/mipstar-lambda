# Verdict — claim C17 (costed machine/term bridge), proof review round 1

- **Claim:** C17, `claims/CLAIMS.md:26` (SKETCH row), with C16 (`claims/CLAIMS.md:25`, PROVED) as a dependency.
- **Round:** 1. This is a relaunch, because the first round-1 reviewer was interrupted with no output. Brief 115 with templates 112 and 106.
- **Proof reviewed:** `proofs/C17-machine-term-bridge.md` (121 lines, 46.7 KB). I did not read `briefs/109-c17-prover.last.md`.
- **Sources opened and checked against the proof's quotations:**
  - `ground-truth/gt-03-prelim.tex:37–167`: machines, output, time, description length, dual rail, `thm:universal-tm`, subroutines, hardwiring.
  - `gt-04-cl.tex:35–57,560–601`: `def:cl-func`, `def:sampler`.
  - `gt-05-games-normalform.tex:600–655`: `def:decider`, `def:normal-ver`, `def:lambda`.
  - `gt-12-compression.tex:1–620`: `thm:compression`, `fig:compress`, the proof, `fig:halt_f`, `lem:dhalt-values`, `lem:lambda-bound`, `lem:lambda`.
  - `docs/analytic/parts/part2a.tex`: 130–170, 370–480, 600–720, 770–830, 874–1227 (all of §9), 1425–1470, 1530–1560.
  - `part2b.tex:25–90,145–165` (C19, a downstream user).
  - `docs/DESIGN.md:40–80,140–155`, `docs/definitions.md:120–160`, and the C16 proof `proofs/C16-l-semantics.md` (the statement and the Eval row of its table).
- **What I ran:** one throwaway Python script (under a second, in `/tmp/claude-1000/c17r1/chk.py`). It checks:
  - the counterexample inequality `h > 2^{Aλ}` for `x = 0^l`;
  - the ⟨1⟩1⟨2⟩6 inequality, total `≤ c_0 K T(T+X)` with `c_0 = I+L+3O_0+a_0+b_0+8`, over a grid `s≤11, k≤6, T≤11, X≤14` with sample constants;
  - `k_4(k_3(R+1)^7+1)^2 ≤ C_L N^{14}` for `R = bN`;
  - the forward bound `c_1(s+k+1)(T+1) ≤ 16c_1B^2 ≤ n^{(2+⌈log₂16c_1⌉)λ}`;
  - the reverse bound `3C'4^{16}B^{17} ≤ n^{(17+⌈log₂(3C'4^{16})⌉)λ}`;
  - the doubling-trial count (`≤ 2B` final fuel, `≤ 3B` trials);
  - `l + |ν(l)| ≤ 3l+3` for `l < 5000`.

  All pass. No test suite, package load, git or pdflatex was run.

## Summary

The proof file does not prove the SKETCH row. It shows that one clause of the row is **false** and that two others are **not established** from §8. It then proves a narrower, explicitly conditional set of statements, and I checked those statements step by step.

- **False:** λ-preservation via Theorem 9.1, with fuel measured by the quoted call (9.2). My own reconstruction is in Required answer 1.
- **Not established:** the exponent 8, and the claim that §8's primitive contract alone gives a fixed exponent. The countermodels in ⟨1⟩2 are valid.

I found no MAJOR defect in the amended statements. There are six MINOR items. The SKETCH row as written must not be promoted. The narrower row at the end is authorized, with the MINOR items as conditions.

## Objections

**C17-r1-1 (MINOR). "Even the eager initialization in (9.1)" is true only under M.**
- *Location:* Statement 3 (line 9) and ⟨1⟩4 (line 89): "Even a direct call to the particular (9.1) parser … still visits the `l` symbols."
- *Problem:* §9:916–918 calls `init_k` a "fixed primitive" and gives no tariff. The sketch's proof (§9:982–983) states only an upper bound, `c_0(|x|+k+1)`. Under §8's numerical contract (§8:407–416), a primitive `init_k` of charge 1 is admissible, because its reference time `c_p(1+κ+Σ|v_i|)^{e_p}` may grow with the operand. With that tariff, the direct call of a one-transition decider uses constant fuel, so it does not fail the bound.
- *Where the claim does hold:* under the proof's own Amendment M, where the initializer is a fixed L program over fixed-charge operations and pays at least one unit per scanned pair. The *quoted* counterexample needs none of this, since `h` alone suffices.
- *Fix:* say "under M (or any initializer tariff at least linear in the scanned input)".
- *Surviving statement:* unchanged.

**C17-r1-2 (MINOR). ⟨1⟩3⟨2⟩6 (private printer) mixes two different subroutine mechanisms.**
- *Location:* lines 83–85.
- *Problem:* for the time bound, the printer `P_d` is embedded *directly* as a phase of the driver's finite control ("its state in the finite control"). For the size bound, the cited convention is gt-03:96–104 and 133–137, under which A runs B by writing `enc(⟨B⟩,…)` and running `U_k` (gt-03:126–132). Description length is linear in |B| only for *that* mechanism. For direct state embedding the paper promises only that the encoding is "at most some fixed polynomial in the number of states" (gt-03:79–80), and `P_d` has about |d| states. So the linear size of the direct embedding is not given by the citation.
- *Repair (same conclusion):* run `P_d` through `U_1` on `enc_2(⟨P_d⟩, 1)` as gt-03:126–132 prescribes. By `thm:universal-tm` (gt-03:113–123) this takes at most `C(1·|P_d|·1·T)^c ≤ C(c(|d|+1)·c(|d|+1)^p)^c` steps. That is a fixed polynomial in |d|, touches no verifier tape, and gives a linear description by gt-03:133–137. The exponent becomes `E = max(16, 2c(p+1))` or similar.
- *Fix:* replace the direct-embedding sentence with this route and restate `E`.
- *Surviving statement:* "a fixed exponent without H", with a different `E`.

**C17-r1-3 (MINOR). ⟨1⟩1⟨2⟩5 bounds the TMDelta charge by 16K using |m| = s.**
- *Location:* line 36, "plus 16 for TMDelta" and "`8(s+k+2) ≤ 16K`".
- *Problem:* §9:909–911 charges `8(|m|+k+2)`, where `m` is the table argument. M stores that literal with up to 8 payload bits per source bit (line 22). If `|m|` means the length of the stored literal, the charge is at most `8(8s+k+2) ≤ 64K`.
- *Fix:* either stipulate in M that `|m| := s = |M̄|` in the declared tariff, or use 64.
- *Effect:* changes the constant `L` only.

**C17-r1-4 (MINOR). The dependency structure of the constants in Statements 2–3 is not stated in the Statement section.**
- *Location:* lines 8–9, ⟨1⟩3⟨2⟩2–4, ⟨1⟩5.
- *What the proof shows:*
  - `b, k_1…k_4, C_L, C', C_*, E, a_U, b_U, c_1, A` depend only on the fixed registry data that R requires (`r` and the microprograms), the loader constants `h_1…h_3` of H (or the paper's `p, c`), and the finite set of fixed drivers.
  - None of them depends on `M, t, d, u, x, f, V, λ, n`.
  - `a_0, b_0, c_0` are independent even of the arity `k`. I checked this: `J` and `B_0` are template counts, and `a_0 = 24`.
- *Fix:* put this dependency sentence in the Statement. "Universal" here means "fixed once the registry satisfying R and the loader are fixed".

**C17-r1-5 (MINOR). The packed-case early timeout is not a consequence of C16(3).**
- *Location:* ⟨1⟩3⟨2⟩1, line 62: "`f<h` gives OutOfFuel".
- *Problem:* C16(3) covers only budgets of the form `f+h` with `f ≥ 0`. The outcome when the budget is below `h` comes from §8:782–786 ("the front-end scan uses exactly `h(d,u)` fuel"), restricted to admitted, matching data. The proof already makes that restriction.
- *Fix:* cite §8:782–786 for this case.

**C17-r1-6 (MINOR). The totality hypothesis of the reverse direction must exclude TypeError explicitly.**
- *Location:* ⟨1⟩5⟨2⟩2, line 97.
- *Problem:* if a call returns TypeError at some fuel, C16(2) makes it return TypeError at every larger fuel. The doubling driver then never stops, so the compiled machine is not a decider. "Value-producing fuel" implies the exclusion, but the leaf inventory (line 114) says only "totality".
- *Fix:* state the hypothesis as "every call (every `n ≥ 1`, all strings for a decider, all legal calls for a sampler) has some finite direct fuel at which it returns a value of the declared result sort".

## Required answer 1 — the counterexample, reconstructed independently

**Definitions used.**
- Paper side: `def:decider` (gt-05:612–621) takes `TIME_D(n)` as the maximum over **all** `(x,y,a,b)`. `def:lambda` (gt-05:641–654) requires `TIME_S, TIME_D ≤ n^λ` for `n ≥ 2` and `|V| ≤ λ`.
- L side, as sketched: the dictionary row (part2a:1129–1153) reads "size at most λ, fuel at most `n^λ`", with `f_t(n)` "a proved fuel schedule which suffices for every legal call". Theorem 9.4 item 1 (§9:1176–1178) translates "with Theorem 9.1". The fuel experiment of Theorem 9.1 is (9.2), `Eval_L(Quote(⟨⟨M⟩⟩), ⟨x_1,…,x_k⟩; ·)`, on the dual-rail tuple (§9:956–972).
- Cost of that call: §8:777–789 defines its front end as a scan costing exactly `h(d,u) = 3+|d|+|enc(u)|`. C16(3) gives external cost exactly `h+c` on a value run of direct cost `c ≥ 1`.

**Construction (mine).**
- Let D be the 5-input machine that writes 1 and halts in one transition on every input.
- Let S be any fixed sampler with `q = 2`, for example dimension 1, identity CL map, level 1 with `V_1 = V` and `V_{>1} = F^0` (allowed by gt-04:37 "`n ≥ 0`"). Its legal calls have constant-size answers, so it runs in time bounded by some constant `τ_S`.
- Choose `λ_0 ≥ max(|S|, |D|)` with `2^{λ_0} ≥ τ_S`. Then V = (S, D) is λ_0-bounded in the paper's sense.
- Fix any `A ≥ 1`, `n = 2` and any closed term `t` with `ser(t) = d`. Take `x = 0^l` and `y = a = b = ε`. Then `|enc_5(bin(2), x, ε, ε, ε)| = (2·2+2) + (2l+2) + 2+2+2 = 2l+14`, so `h > 2l`.
- Any value outcome of the external call costs at least `h+1`. For `2l ≥ 2^{Aλ_0}`, the budget `n^{Aλ_0} = 2^{Aλ_0}` is below `h`, so the outcome is OutOfFuel.
- Hence **no** L translation, not just `⟨⟨D⟩⟩`, is Aλ_0-bounded under this reading. The script confirms the inequality on sample `(A, λ)`.

**Verdict on the counterexample.** It is **valid** against the sketched clause as written, which uses the Theorem 9.1 experiment (9.2) together with the paper's all-inputs maximum. This is the reading the sketch actually states, not a stricter one. The sketch's own proof (§9:1187–1196) bounds only "the portion relevant to the computation" by `8n^λ` and substitutes it for `|x|` in (9.2). That step is invalid, because the fuel in (9.2) and the front-end charge `h` are functions of the whole `|x|`.

**Is there another reading under which the sketch survives?**
- *"Legal calls" read as padded-length inputs* (part2a:146–150): the forward computation of the sketch would go through. But then the reverse direction fails for the same L-λ-boundedness notion. A term that first walks the whole of `x` (fuel linear in `|x|`) and then answers meets `n^λ` on every padded call. Its compiled decider, however, has unbounded `TIME_D(2)` over all strings, even with lazy handles, because the walk really reads `x`. So no single reading makes both directions of the sketch true with Theorem 9.1 as the forward translation.
- *The intended statement* ("only the visited portion counts") **does survive** under the direct-application reading. Fuel is measured by `eval_L(t, ū; f)` (§8:695–698), with arguments passed as values and read lazily. The proof proves this as ⟨1⟩5 under V, with R and H for the reverse direction. I checked those bounds; see "What holds".
- *The sources support that reading.* Theorem 9.3 itself introduces lazy handles (§9:1052–1056). C16 distinguishes the direct experiment from the external one. The internal `Eval` used by `Ψ_{M,λ}` (part2a:1436–1445) passes evaluated argument values with two delimiter units (§8:658–663; the C16 Eval row), and that is the direct experiment.
- *"Eager initialization" variant:* see C17-r1-1. It is valid under M, not under every §9-compatible tariff.

## Required answer 2 — what compression needs from the bridge

**Where machine/term time bounds enter `gt-12-compression.tex`:**
- `thm:compression` (26–55) and `fig:compress` (89–113) treat V as a pair of **Turing machines**. Its completeness and soundness need V to be λ-bounded in the paper's sense, with the maximum over all decider inputs. The time bounds (eq. `c_intro`, `c_ar`, 211–220, 287–292) are properties of the paper's TM constructions and hold "without the assumption that V is λ-bounded".
- `fig:halt_f` and `lem:dhalt-values` (440–519) need D^halt to halt on all inputs and to compute the stated function.
- `lem:lambda` (551–620) needs `TIME_{D^halt}(n) ≤ C_D(|M̄|·|F̄|·λ·n)^{C_D}` as a maximum over all `(x,y,a,b)`. It also needs `|V^halt| ≤ λ`. It then picks λ by `lem:lambda-bound` (530–549). This only requires *some* fixed polynomial with a fixed exponent and constant; the value of the exponent does not matter.

**What the L-level project must import from C17.** The project builds `D_{M,λ} = YCode(Ψ_{M,λ})` as an L term (part2a:1436–1445, DESIGN:120–125). To apply the paper's theorem, it must turn L-verifiers into paper verifiers:
1. **I/O preservation and totality** for the compiled decider and sampler, including at `n = 1`.
2. **Linear size** of the compiled machines.
3. A **fixed-polynomial time bound in direct fuel and term size, independent of unread input length**, because the decider maximum runs over all strings.

**What the proved statements deliver:**
- Statement 2 with H (or the private printer, after C17-r1-2) delivers (2) and (3) in the needed form: `TIME ≤ C_L(|t|+f+1)^{16}` with lazy separate input tapes, and size `≤ a_U|t|+b_U`. Plugging in a direct fuel schedule `f(n) ≤ poly(n, λ, |M|)` yields exactly the hypothesis shape of `lem:lambda-bound`.
- ⟨2⟩5 delivers (1), given the totality hypothesis (C17-r1-6).
- The fuel experiment the bridge uses (direct application) is the one `Ψ`'s internal `Eval` performs, so the measurement matches the intended use.
- Statement 3's rescaling `A` is **not** what `lem:lambda` uses. It would also need care: `D^halt` passes λ itself to `Compress`, so the compiled verifier must be λ-bounded for *that same* λ. With rescaling, one must pass `Aλ` instead, or argue as `lem:lambda` does with the fixed polynomial. The fixed-polynomial form of Statement 2 suffices and is preferable.
- Statement 1 and the packed `U_L` bound are not used by gt-12 compression. The packed quoted experiment does enter C19 (`claims/CLAIMS.md:28`, with bounded `Q`), where it is harmless.

**What is still missing** (none of these is a defect of this proof; they are obligations for whoever applies it):
- **(a) R for the actual reachable registry.** The bound applies to `D_{M,λ}`, and to everything `Compress` and its output decider execute inside it, only if their reachable primitives satisfy R. That means at most `r` record instructions per charge unit, adjacent-only input access, and materialized acyclic outputs.
  - Concretely, `halts_within(M, n)` is registered at charge `1 + steps` (DESIGN.md:69–70); part2a:1438 gives no tariff. Each simulated step needs a transition lookup in a table of size about |M|. Even at `n ≤ 1`, the charge is at most 2 while finding the rule needs `Ω(|M|)` instructions in the worst case. So that tariff **violates R**. A tariff such as `(1+steps)(|M|+1)` would satisfy it.
  - The same check is owed for `quoted_pair`, `ans`, runtime `Specialize`, `FuelBound`, and every operation `Compress`'s output decider uses.
- **(b) A direct-fuel schedule for `Ψ_{M,λ}`, polynomial in `(n, λ, |M|)` and independent of input lengths.** This is a claim about `Compress` and its output in L, not about C17.
- **(c) A standalone "Compress is a polynomial-time TM" statement.** This needs compiling a term whose result is a **code value**. Statement 2's result domain is bit or materialized binary-string values only, and §8 gives code values no external byte string except through a separately charged serializer. A charged `ser` primitive satisfying R would close this gap. `lem:lambda` does not need it, because Compress runs inside `D^halt`'s fuel.
- **(d) Out of scope for C17:** that L-`Compress` computes the paper's `ComputeIntroVerifier` / `ComputeAnsVerifier` / `ComputeParrepVerifier` games (`fig:compress`). C17 preserves only I/O functions.

**Conclusion of answer 2:** the amended statements give what the gt-12 argument needs from the bridge, in the right form (direct, lazy, fixed exponent, linear size, I/O preservation). They do so conditionally on R being discharged for the concrete reachable registry. That discharge is not done, and it fails as tariffed for `halts_within`. The sketched exponent 8 and the A-rescaling are not needed.

## What holds (checked)

- **Definitions** (lines 13–16): the quotations match their sources. Specifically:
  - gt-03:46–75: tapes, the all-blank output `0`, time;
  - gt-03:105–111: dual rail, packed length `2X+2k`;
  - gt-05:612–654;
  - §8:432–446: `|ν(m)| = 2⌊log₂(m+1)⌋+3`;
  - §8:463–479: a closure has no byte string;
  - §8:777–789;
  - gt-04:572–601.
- **⟨1⟩1⟨2⟩1, the typed recursive call.** Under C16's Eval rule, the result is delivered to the suspended call, and an inner timeout ends the enclosing run. `Eval(self_code, (C'), FuelLiteral(J))` on `Code(Fix(λC.λ().B))` performs unfold (3), beta, and creates a closure, all at a fixed charge. The forced application happens after the delimiter exits, so delimiters do not nest. With a thunked If, the halting arm never evaluates the recursive arm. Observation confirmed: (9.1) as printed has no fuel argument for the self Eval.
- **⟨1⟩1⟨2⟩2, the size bound:** `l+|ν(l)| ≤ 3l+3` and `a_0 = 24`. Checked numerically and by `2⌊log₂(l+1)⌋ ≤ 2l`.
- **⟨1⟩1⟨2⟩3–4:** the zipper invariant, the left-end rule, and the output convention, including the distinction between an all-blank tape and a tape whose first cell is blank but a later cell is not.
- **⟨1⟩1⟨2⟩5–6:** each term is dominated as stated: `s+X+k+1 ≤ K(1+X) ≤ KT(T+X)`, `K+T+1 ≤ 3KT(T+X)`, and `h ≤ (a_0+b_0+7)KT(T+X)`. With `c_0 = I+L+3O_0+a_0+b_0+8` the bound holds; script-checked on a grid. The constants are independent of `M, x, T, k`.
- **⟨1⟩2, countermodels.**
  - Unit-charge `concat` with a linear reference machine meets §8:407–416, and `j` nested doublings give output length `2^j` from size and fuel `O(j)`. So no `(|d|+|u|+f+1)^e` bound follows from the numerical contract, and the sketch's step "`Σ|v_i| ≤ cN`" (§9:1078–1087) is unsupported.
  - Unit-charge equality on lazy inputs defeats the refined bound (9.4) in the same way.
  - Both are valid countermodels to the contract, not claims about an installed tariff. Hence R (or something like it) is a **genuine gap** in the sources, not hidden provable content.
- **⟨1⟩3, the exponent derivation.**
  - Records: `R = bN`.
  - Per CEK unit: at most `k_1(R+1)^3` word operations. The real cost is `O(R)` for chains and delimiters and `O(R^2)` for saturated `n^λ`, so cubic is loose but valid.
  - Per word operation: at most `k_2(R+1)^3` multitape steps on an `O(R^2)`-cell unary table.
  - `O(N)` iterations then give `t_multi ≤ k_3(R+1)^7`. The one-work-tape sweep conversion squares this to `C_L N^{14} ≤ C_L N^{16}`, with `C_L = k_4(k_3(b+1)^7+1)^2` (script-checked for `R = bN`).
  - Capping inner budgets at the ambient fuel preserves the first failing request. Saturated arithmetic never materializes `n^λ`.
  - The H loader and lazy cursor caches keep unread suffixes out of `N`.
  - The linear size of hardwired code follows from gt-03:162–164 (the output length is at most the constructor's linear time).
- **⟨1⟩4:** valid; see Required answer 1. The sampler is a legitimate level-1, `q = 2` CL sampler.
- **⟨1⟩5:**
  - Forward: `c_1(s+k+1)(T+1) ≤ 16c_1B^2`, using `λ ≤ B` and `k ≤ 6`.
  - Reverse: the doubling driver's final fuel is `≤ 2B`, with `≤ 3B` trials; monotonicity is from C16(2); total time `≤ 3C'4^{16}B^{17}`.
  - The `A` formula dominates both sizes and both time exponents. Script-checked.
  - Totality at `n = 1` is handled by the driver rather than by a fictitious bound.
- **Leaf inventory and delta** (lines 109–121): accurate. The §9 theorems under review are not used as leaves. M, R, H and V are honestly marked ASSUMED, and none is vacuous or unsatisfiable:
  - M: a fixed list/zipper program;
  - R: satisfied by a registry of local list and bit operations with per-unit tariffs;
  - H: a standard printer, linear given a linear-literal codec;
  - V: the direct experiment.

  H is a genuine gap, because the paper's encoding is only polynomial in the number of states (gt-03:79–80), and its specified hardwiring is packed, with runtime depending on unread inputs (gt-03:162–167).

## Decision

- **The SKETCH row as written: HOLD, not promotable.** Its λ-preservation clause, with Theorem 9.1 and the quoted fuel experiment, is false (⟨1⟩4, Required answer 1). Its exponents 8 and `2max{4,1+max e_p}` are not established for §8's registry contract (⟨1⟩2), and its unconditional `U_L` bound is unproved.
- **The narrower statements of the proof file: PROMOTE**, with the row below, on condition that the MINOR fixes C17-r1-1 to C17-r1-6 are applied in `proofs/C17-machine-term-bridge.md`. Only the C17-r1-2 fix changes a displayed constant (`E` of the private-printer route).
- The dependency C16 is PROVED, so the row is not conditional on an unproved claim.
- I suggest also recording the refuted sketched clause in `claims/CLAIMS.md`, either as a REFUTED row or as the "REFUTED as sketched" sentence included in the row below. That choice belongs to the orchestrator.

**AUTHORIZED row:**

| C17 | (Costed machine/term bridge, amended) Fuel in §8 analytic CEK units, `s=\|M̄\|`, `X=Σ\|x_i\|`. (1) Packed instance bound: under interface M of `proofs/C17-machine-term-bridge.md` (fixed-charge list/zipper/bit operations, one literal machine table, TMDelta charge `<=8(\|m\|+k+2)` with `\|m\|=s`, thunked or guard-only If) there are fixed integers `a_0,b_0,c_0>=1`, independent also of the arity `k`, and an effective map `M -> t_M` such that for every valid k-input paper machine `M`, every input tuple `x` and every `T>=1` bounding its halting time, `t_M` is closed, `\|t_M\|<=a_0 s+b_0`, and the external call `Eval_L(ser(t_M),<x>;F)` with `F=c_0(s+k+1)T(T+X)` returns `M(x)` (all-blank convention included); on a divergent input no finite fuel gives a value. (2) Evaluator: under R (every reachable primitive, runtime Specialize, dynamic-code and sort test is realized by a bounded-record microprogram with at most `r` instructions per charge unit, adjacent-only input access, explicit acyclic outputs) there is a fixed three-input machine `U_L` of constant length which, on admitted `d` and matching encoded `u`, returns the result of `Eval_L(d,u;f)` (bit or binary-string values, OutOfFuel, TypeError) in time `<=C_L(\|d\|+\|enc(u)\|+f+1)^16`; with H (a literal-code loader of size `<=h_1\|d\|+h_2` and time `<=h_3(\|d\|+1)`), the driver for each fixed verifier arity, with arguments on separate lazily read tapes, has size `<=a_U\|t\|+b_U` and time `<=C_L(\|t\|+f+1)^16` in direct fuel `f`, independent of unread input; without H, the paper's subroutine and hardwiring conventions give the same with some fixed exponent `E>=16`. (3) lambda-preservation in the direct reading (V): measure an L-verifier's fuel by direct application on separately supplied arguments, and require totality (a value of the declared sort at some finite fuel on every call, `n=1` included). Then one integer `A` (proof ⟨1⟩5.3) maps lambda-bounded paper verifiers to `A*lambda`-bounded L-verifiers (lazy entry V) and L-verifiers satisfying R and V to `A*lambda`-bounded paper verifiers (doubling driver with H or the private printer), preserving index and input/output function. All constants depend only on the fixed registry data of R, the loader of H and a finite set of fixed drivers, never on `M,t,d,u,x,f,V,lambda,n`. REFUTED as sketched: with fuel measured by the quoted packed call (9.2) over all decider inputs, no `A` works (a one-transition decider at `n=2` with `x=0^l`, `2l>2^{A*lambda}`: the front-end charge `h` alone exceeds `n^{A*lambda}`). Not established: exponent 8 or `2max{4,1+max_p e_p}` from §8's numerical primitive contract (countermodels in the proof's ⟨1⟩2), external results that are closures or code values, and any check that the project's registry satisfies R (`halts_within` at charge `1+steps`, DESIGN.md:69–70, does not). Leaves: CITED gt-03-prelim.tex:46–85,96–137,144–167; gt-04-cl.tex:35–57,572–601; gt-05-games-normalform.tex:612–654; part2a.tex §8:370–479,600–720,777–789 and §9:887–934,1129–1153; DESIGN.md:45–76. ASSUMED: interfaces M, R, H, V and verifier totality; dependency C16 (PROVED). Written derivations only; no Julia implementation claim. | PROVED | C16 | `proofs/C17-machine-term-bridge.md` (amends `docs/analytic/parts/part2a.tex` §9.1–§9.3, Theorems 9.1–9.4) | — | `verdicts/proof-C17-r1.md` |

**Conditions on the promotion:** apply C17-r1-1 to C17-r1-6 in the proof file. After C17-r1-2, restate `E` for the private-printer route as obtained via `thm:universal-tm`.

VERDICT: PASS-WITH-NITS(C17-r1-1, C17-r1-2, C17-r1-3, C17-r1-4, C17-r1-5, C17-r1-6)
