# Verdict r1: REVIEWER on claim C21 (a total quoted diagonal and the games of its own compression)

Reviewer: Opus (independent adversarial reviewer, round 1). Brief 126 instantiating template 112
and common rules 106. I did not read `briefs/119-w2-remainders.last.md`.

## 1. Header

**Claim:** C21 (new row), round 1.

**Files reviewed:**
- `proofs/C21-fixed-point-presentations.md` (70 lines, 22 465 bytes), read in full.
- `briefs/119-w2-remainders.md` task 1 (scope).
- `proofs/C20-L-specification.md` (76 lines) §§1–6 in full; `proofs/C20-L-realization.md` lines 1–45
  (statement, ⟨1⟩1–⟨1⟩2). C20 is under review in parallel; I use it only through its stated clauses.
- `proofs/C17-machine-term-bridge.md:24–38` (thunk recursion schema), `proofs/C18-self-reference.md:60–74`
  (C18(4) machine diagonals), `proofs/C16-l-semantics.md:1–14` (C16(1)–(3)); `claims/CLAIMS.md` rows
  C16–C19 (all PROVED).
- `docs/analytic/parts/part2a.tex:670–690, 1425–1520` ((10.4), (10.5), thm:fixed-point-equivalence).
- Ground truth: `gt-03-prelim.tex:40–90, 140–165`; `gt-05-games-normalform.tex:20–60, 125–200, 600–680`;
  `gt-12-compression.tex:20–120, 420–720`.
- Code (read-only): `src/compress/fixed_point.jl:1–106`, `src/compress.jl:70–200`,
  `src/ir/programs.jl:895–1095`, `src/compress/lowering.jl:75–160`, `docs/DESIGN.md:60–70, 118–134`,
  `docs/definitions.md:225`.

**What I ran:** one Python script (`/tmp/claude-1000/c21r/lam.py`, < 1 s) checking step ⟨2⟩2's parameter
arithmetic: for C = 1..4 it finds the least D₀ with 2^{D₀} ≥ max{4(4C)^{8C}, 4C, C(D₀+2C+1)^C}
(D₀ = 18, 50, 89, 130) and verifies, for λ = 2^{D₀} b_M^{2C} and b_M ∈ {2,3,5,17,100,10⁴,10⁹},
n ∈ {2,3,10,1000}: C[b_M(1+log₂λ)]^C ≤ λ, λ ≥ 4max{(4C)^{8C}, C log₂ b_M}, and
log₂(C(b_Mλn)^C) ≤ λ log₂ n. All 0 failures. Everything else is by hand, below.

## 2. Objections

All objections are MINOR. None changes the statement, a constant or the structure.

**C21-r1-1 (MINOR) — code finding, wording of the unit count.** Location: "Executable check and delta",
sentence "Line 907's limit check returns OutOfFuel before either can finish."
My reading: at n=1, `_fuel_value` returns `1^λ = 1` (`src/ir/programs.jl:943`). The Eval contraction
charges `3+|code|+|enc(args)|` against ambient **before** pushing the limit (996–997), then sets
`limit = used + 1` (998–1003) and pushes `SeqFrame(:apply, [code.program], …, args)` (1005–1006).
With a lambda root, `_charge!(m,1)` at 1073 succeeds (`used+1 = limit`, the test at 907 is strict `>`),
so the closure **is** created; the beta's `_charge!(m,1)` at 955 then fails at 907 with OutOfFuel. With a
Fix root the 3-unit charge at 1084 fails at once. So "before either can finish" is wrong for the closure;
the conclusion (no bit) is right. Moreover it holds for **every** returned code, not only
`lower_decider`'s lambda: any Value from `Apply(root, args)` needs at least a head (≥1) plus a beta (1).
Fix demand: say "the closure fits the one unit; the beta's unit fails at 907", and add that any code root
needs ≥2 units. Surviving statement: the code finding as stated (it is true; see §5).

**C21-r1-2 (MINOR) — domain of the index.** Location: Statement, "every n≥1"; step ⟨2⟩1.
`gt-05:612–618` (def:decider) requires a decider to halt with one bit on **all** inputs (n,x,y,a,b) with n
an integer, and the games V_n are defined for all n∈ℕ (`gt-05:661–672`; lem:dhalt-values says "for all
n∈ℕ", `gt-12:504`). Whether ℕ contains 0 is not fixed. The proof's totality argument (⟨1⟩3) and resource
bound (⟨2⟩1) apply unchanged at n=0: halts_within(M,0) checks only an initial halt, natDigits(0)="0",
and W and the returned decider are total on all inputs. Fix demand: quantify n≥0 (or n∈ℕ with the stated
convention), noting the argument is unchanged. Surviving statement: as stated, for n≥1. Calling J(d) a
GT05 decider needs n=0 as well, and the file as written supports that.

**C21-r1-3 (MINOR) — affineness of the simulator's self site.** Location: ⟨1⟩2, the paragraph "For
precision about recursion …" and "It too can use the loop below with a rewind phase".
C20 Spec:15 requires the Fix child to have **exactly one** free `self_code` occurrence. With separate
"simulate" and "rewind" phases, B could easily be written with two recursive Eval sites, one per arm, and
the term would be ill-formed. C17:24–30 states "the hole occurs once under Fix". C21 says nothing about
this for its own G. The repair is local: compute C′ by a case on the phase stored in C, then use one
`If(finished(C), bit(C), Apply(Eval(self_code,(C′),FuelLiteral(32)),()))`. Fix demand: state that B has
a single recursive site and is shaped like this. Surviving statement: unchanged. I recomputed the 32-unit
count for this shape below (§3, item 2).

**C21-r1-4 (MINOR) — status of the "native code-returning variant".** Location: ⟨1⟩3, paragraph
"Native code-returning variant". This paragraph is conditional on an unproved property of a supplied
transformer K: it must return valid code of a total Bit decider at sufficient fuel on every admitted pair.
It gives only the bit equation. It gives no game statement, because its verifier would be a term-level
pair to which thm:compression (a statement about Turing-machine pairs, `gt-12:27–29`) does not apply.
The leaf inventory calls it optional, but the paragraph sits inside the proof of the main clauses.
Fix demand: head it "Remark (conditional, not part of C21)", or move it after the proof. Surviving
statement: C21 without the variant. The authorized row below excludes it.

**C21-r1-5 (MINOR) — the J(z) trial count.** Location: ⟨1⟩1, "the number of trials is at most 2D+1".
With budgets 1,2,4,… the number of trials up to the first budget ≥ D is ⌈log₂D⌉+1. 2D+1 is a valid but
loose bound and the polynomial conclusion holds either way. Fix demand (optional): replace it with
⌈log₂D⌉+1. Surviving statement: unchanged.

## 3. What holds (checked step by step)

1. **Totality at n=1 (counted).** D* contains no index-dependent budget. The only inner ledger is
   `FuelLiteral(32)` in the thunk recursion of run_W. With C20 Spec:31–36, inside that Eval:
   - the Fix root is ready in the operator slot and unfolds for 3;
   - the body λC.λ().B is syntax: push 1, closure 1, pop/fill 1;
   - the beta costs 1;
   - the body λ().B constructs a closure for 1;
   - the completed return with no frame in the call costs 1.

   That is 9 ≤ 32, and the 2 delimiter units go to existing ledgers (Spec:36). The work of B runs after
   the delimiter is removed, at nesting depth zero, so no ledger depends on C′, n or the inputs. The
   guard (halts_within, Spec:55), code_bits (long tariff, Spec:57), natDigits/litBytes (unit) and the
   fixed TMDelta tariff 1+s (Spec:54) are finite on every input. W halts on every input:
   - the printer is total;
   - ComputeSampler and Compress are total Turing machines on every pair (`gt-12:27–29, 108–118`);
   - the returned decider terminates on all inputs regardless of the input to Compress
     (`gt-12:20–22, 488–492`);
   - the interpreter takes finitely many steps per simulated transition.

   Hence the simulator's run is finite, and some finite ambient budget yields the bit (⟨1⟩2 invariant +
   C16(1)). This holds at n=1 for both guard outcomes. Totality uses no fact about J(d), so the argument
   is not circular.
2. **Own-code equation.** Fix binds `h ↦ Code(original Fix)` (Spec:32; `part2a.tex:674–685`).
   code_bits(h) materializes d=ser(D*) (Spec:57). W then prints J(d) and compresses exactly
   (S_λ, J(d)). J(d) is the C20 direct driver on literal d with budget doubling. By C16(2) (`C16:8`),
   smaller budgets give OutOfFuel or the same outcome, never a different bit. So [J(d)]₅(u) = D*(u) =
   (halt? 1 : [c]₅(u)) with c the actual second component of Compress((S_λ,J(d)),λ). This is exactly
   gt-12's property "the description computed at Step 2 is the description of D^halt itself"
   (`gt-12:476–479`), with D^halt := J(d). The zipper simulator's invariant and the output convention
   (rewind, initial symbol; all-blank = 0, `gt-03:55–59`) are correct. Input writes keep the old symbol
   and a left move at 0 stays, as in C20 Spec:52 and 66.
3. **lem:dhalt-values (⟨2⟩3), both clauses, every n.**
   - Clause 1: the constant-answer one-dimensional strategy is PCC with value 1.
   - Clause 2: the predicates of J(d) and c agree on all strings and the sampler is common. The file
     correctly handles a point the paper skips: the answer lengths TIME_{J(d)}(n) and TIME_c(n) differ.
     The machine with the smaller maximum time k reads only cells 0..k−1 (after t transitions a head is
     at most at t). So both predicates factor through k-bit prefixes.
   - Coarse-graining and zero-padding the answer sets preserve value, projectivity, consistency,
     commutation and Schmidt rank. So PCC-existence and Ent(·,½) agree.
   - This needs both time maxima finite: ⟨2⟩1 gives this for J(d) and thm:compression gives it for c.
4. **Parameter choice (⟨2⟩2) is not a hidden hypothesis.** The constant C comes only from the fixed
   polynomial bounds of ⟨2⟩1. Those bounds are proved from:
   - GT12's polynomial-time statements for Compress and ComputeSampler and the poly(n,λ) runtime of the
     returned decider (cited);
   - C20's driver bound C N^{16} with N=1+|d|+f, independent of input lengths (C20 realization:5);
   - the explicit tariffs.

   |d| = O(b_M + log λ) makes the dependence on λ uniform, with no circularity. My script confirms
   that the D₀ and λ arithmetic and the application of lem:lambda-bound (`gt-12:542–550`, C′=b_M) are
   correct. λ is polynomial in b_M and is computed by fixed powers and shifts. The construction is
   λ-bounded for n≥2 and has 9 levels via ComputeSampler. As in the paper's own lem:lambda, C is shown
   to exist rather than computed; that is the same standard the paper uses.
5. **Halting dichotomy (⟨2⟩4).**
   - Halting case: downward induction from t to n₀ ≥ C₀ via lem:dhalt-values and completeness, which
     uses λ-boundedness.
   - Non-halting case: Ent(V_n) = Ent(V^compr_n) ≥ max(Ent(V_{2^n}), 2^{(2^n)^λ−1}), iterated, so
     Ent = ∞. Hence every finite strategy wins with probability < ½, so val* ≤ ½ (`gt-05:41–56, 189–196`).
   - This matches `gt-12:642–717`. The claim is restricted to the classification and does not assert
     identity of values.
6. **Uniqueness counterexample (⟨1⟩5).** The altered constructor still satisfies every clause of
   thm:compression (`gt-12:27–53`): polynomial time, poly runtimes, sampler independence, 9 levels.
   Its only changes are at λ=1 on inputs with |V| ≥ |i_j| > 1 = λ, where the conditional clauses impose
   nothing. For looping M, i₀ and i₁ are both fixed points of the induced branch transformer and differ
   on (1,ε,ε,ε,ε). This correctly refutes pointwise uniqueness **from the contract only**, and the file
   says so.
7. **Machine presentations (⟨2⟩5).** "e_F is an admissible Kleene witness" is C18 ⟨1⟩4.2
   (`C18:68–70`) ✓. The aside that a packing hardwiring can have unbounded worst-case time matches
   gt-03:155–160, where the time is poly(|a|,|y_i|,T). Nothing beyond the bit equations is asserted for
   those presentations.
8. **Citations** checked and correct:
   - gt-05 def:decider 613, def:lambda 642, def:normal-game 661, def:ent 189, def:comm-strategy 133;
   - gt-12 thm:compression 27, lem:compress-independent-samplers 109, fig:halt_f ≈455,
     lem:dhalt-values 502–535, lem:lambda-bound 542–550, lem:lambda 569–640, thm:halting 642–717;
   - C20 Spec lines 25–29, 43–57, 64–68 and realization 5–13, 31–41;
   - C17:24–36; C18:62–72; C16:5–9.

## 4. Required one-sentence answer: does the replacement give what gt-12's argument needs?

Yes: the verifier (S_λ, J(d)) has as its decider exactly the string that its own run passes to Compress
together with S_λ and λ. With the parameter of ⟨2⟩2 it is λ-bounded with polynomial times, so
lem:dhalt-values and thm:halting go through for this single diagonal. The verifier is a pair of paper
machines, not the term-level V_{M,λ}=(S_λ,Quote(D_{M,λ})) of (10.5).

## 5. CODE FINDING check

The proof says the Julia halting decider's non-halting branch cannot return a bit at n=1. This is
**true**, from my own reading:
- `src/compress.jl:80–93` builds Ψ with `Eval(Apply(compress, …), (n,x,y,a,b), FuelBound(n, lambda))`.
- `halting_decider` (150–168) and `halting_verifier` (186–192) use it; `fixed_point.jl:53–61` builds V
  through `halting_verifier`, and `fixed_point.jl:84` evaluates D.
- `_fuel_value` returns `n^λ = 1` at n=1 (`programs.jl:943`).
- The Eval contraction charges its front end from ambient first (996–997) and only then installs the
  limit `used+1` (1002–1003).
- The returned code root is evaluated with a pending application (1005–1008). The real compressor's
  result is `Code(lower_decider(…))` (`lowering.jl:154`), whose root is a 5-ary Lambda (`lowering.jl:91–95`).
- Its closure costs the single unit (1073). The beta's unit (955) exceeds the limit at the strict test
  on line 907, so the outcome is OutOfFuel.
- A Fix root would need 3 (1084). Every root needs ≥2 units to return a Value.

So, with any ambient fuel, if execution reaches that Eval on a missed guard at n=1, it ends in OutOfFuel
and never yields a bit. Construction may fail earlier, and the host hard cap is separate; the file
hedges both correctly. The default tracer index is 2 (`fixed_point.jl:53`). The only imprecision is the
wording in C21-r1-1.

## 6. Decision

**PROMOTE**, conditional on the MINOR fixes C21-r1-1 to C21-r1-4 being applied to the proof file
(C21-r1-5 optional). C20 is not yet PROVED, so the row is "PROVED conditional on C20 as stated".

**AUTHORIZED row:**

| C21 | (Total quoted diagonal and the games of its own compression; PROVED conditional on C20 as stated) For every paper machine `M`, integer `lambda>=1`, index `n>=1` (the argument is unchanged at `n=0`) and strings `x,y,a,b`, with `u=(bin(n),x,y,a,b)`: there is an effective closed analytic Decider term `D*` (one outer Fix whose single self site feeds `code_bits`; missed guard runs, by a thunked zipper simulation with inner cap `FuelLiteral(32)`, a fixed paper worker `W` that prints `J(z)`, computes `S_lambda=ComputeSampler(lambda)`, runs the paper `Compress` and interprets the returned decider) such that, with `d=ser(D*)`, `J(d)` the five-input paper machine running the C20 direct driver on literal `d` with budget doubling, and `c` the actual second component of `Compress((S_lambda,J(d)),lambda)`, both `D*(u)` (at sufficient finite ambient fuel) and `[J(d)]_5(u)` return `1` if `M` halts on blank input within `n` transitions and `[c]_5(u)` otherwise. This holds including at `n=1`, where no index-dependent budget occurs. (i) `V=(S_lambda,J(d))` satisfies both clauses of gt-12 `lem:dhalt-values` (502–535) for every `lambda` and `n`; differing answer lengths are handled by prefix coarse-graining. (ii) `J(d)` has time polynomial in `|M̄|,lambda,n` on all strings; for `lambda=2^{D_0}b_M^{2C}` (`b_M=2+|M̄|`, universal `C,D_0`) `V` is `lambda`-bounded with 9 levels, and the thm:halting dichotomy (gt-12:642–717) holds for this single diagonal: perfect PCC at every `n>=C_0` if `M` halts, `Ent=infinity` and `val*<=1/2` otherwise. Only the classification is claimed, not equality of values with the paper's `D^halt`. (iii) The paper diagonal `e_F` is a Kleene witness of the C18(4) transformer. Pointwise uniqueness of fixed points does not follow from the thm:compression contract (counterexample: a constructor altered only at `lambda=1` on inputs with `\|V\|>1`, with constant fixed points `i_0,i_1`). This is a representation-specific replacement for (10.4)/(10.5): the verifier passed to `Compress` is the paper-machine pair `(S_lambda,J(d))`, not a term-level `Quote(D)`. No term-level compressor, no three-way pointwise equivalence, and no time/size statement for independently printed native diagonals is asserted. The optional native-`K` variant of the proof file is conditional on an unproved property of `K` and is not part of this row. CITED: gt-03:46–85,144–160; gt-05:26–56,132–196,612–672; gt-12 thm:compression, lem:compress-independent-samplers, fig:halt_f, lem:dhalt-values, lem:lambda-bound, lem:lambda, thm:halting (26–53,108–118,426–717); C20 specification §§2–5 and realization:5–13,31–41 (driver bound `C N^16`, linear loader); C16(1)–(2); C17 thunk schema; C18(4). ASSUMED: input data only. Code fact: the Julia `D_{M,lambda}` (`src/compress.jl:80–93`, inner budget `FuelBound(n,lambda)`, `src/ir/programs.jl:939–945`) cannot return a bit on the non-halting branch at `n=1`: the inner budget is 1 and any returned code needs at least 2 units (`programs.jl:907,955,1073,1084`). | PROVED | C16, C17, C18, C20 | `proofs/C21-fixed-point-presentations.md` | — | `verdicts/proof-C21-r1.md` |

Conditions on promotion:
- Apply C21-r1-1 (code-finding wording);
- apply C21-r1-2 (index domain);
- apply C21-r1-3 (single self site in G, with the stated shape);
- apply C21-r1-4 (mark the native variant as a conditional remark outside the claim);
- C21-r1-5 is optional.

VERDICT: PASS-WITH-NITS(C21-r1-1, C21-r1-2, C21-r1-3, C21-r1-4, C21-r1-5)
