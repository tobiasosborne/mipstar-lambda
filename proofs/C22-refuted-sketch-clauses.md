# C22. Five refuted clauses of the analytic sketches

Write A for `docs/analytic/parts/part2a.tex` and B for `docs/analytic/parts/part2b.tex`. GT03, GT04, GT05, GT10 and GT12 are the files `ground-truth/gt-03-prelim.tex`, `gt-04-cl.tex`, `gt-05-games-normalform.tex`, `gt-10-answer-reduction.tex` and `gt-12-compression.tex` in that directory. The statements being refuted are taken separately. All indices below are positive. Description and external tuple lengths are in bits.

## (i) REFUTED — quoted-call preservation of the verifier bound

**Claim.** There exists an integer $A_0\ge1$ such that every $\lambda$-bounded paper verifier has a term translation computing its decisions on every five-tape input at external packed fuel at most $n^{A_0\lambda}$ for every $n\ge2$ (quoted interpretation of (9.2), A:962–972,1170–1215).

⟨1⟩1. **ASSUME** any $A_0$. Choose a paper decider writing 1 and halting after one transition independent of all scanned symbols. Make a normal-form verifier by pairing it with the fixed field-two, dimension-one sampler having both parties' CL maps the identity. Take the whole space as the first factor, zero as complementary factor and the residual function zero, giving the level-one decomposition in GT04 **def:cl-func**, 35–57. Its dimension and factor answers are 1, its marginal and linear query return the corresponding input bit. The finite set of legal mode/vector arguments has a constant-time lookup driver ignoring the index tape (GT04 **def:sampler**, 572–601). Choose $\lambda\ge1$ at least the two description lengths and large enough that $2^\lambda$ exceeds both constant times. It then satisfies GT05 **def:lambda**, 641–654 on all required calls.

⟨1⟩2. **PROVE** failure for this same verifier and parameter. Fix $n=2$, $y=a=b=\epsilon$ and $x=0^j$ with $j=2^{A_0\lambda}$. GT03:105–111 and A:35–43,777–789 require the external tariff $h=3+|d|+2\sum |u_i|+10$ before execution. The $x$ field alone contributes $2j>2^{A_0\lambda}$. Even a different choice of translated decider bytes cannot make prepayment succeed. OutOfFuel is distinct from Bit 1. GT05 **def:decider**, 612–621 includes this input irrespective of sampler support.

**Replacement.** C17(1) retains input length in the packed instance bound; C17(3) proves rescaling on direct separate-input calls with its stated entry conventions. These supply the relevant instance and direct-verifier interfaces, respectively.

## (ii) REFUTED — pointwise equivalence of the three displayed presentations

**Claim.** For every valid machine $M$ and positive integer $\lambda$, the three presentations of A:1512–1530 give the same partial bit function at every allowed input, with the third exactly (10.4)–(10.5).

⟨1⟩1. **ASSUME** a machine $M$ that stays in its start state on blank input, $\lambda=1$, $u=(\mathrm{bin}(1),\epsilon,\epsilon,\epsilon,\epsilon)$. Its bounded halting test is false. GT12 **fig:halt_f**, 433–449 and 488–492, gives a bit on $u$: finite construction followed by execution of a total output decider. GT05:648–650 explicitly exempts index one from the time bound.

⟨1⟩2. **PROVE** the analytic term gives no bit. Its only selected arm must execute the returned decider under the inner budget $1^1=1$ (A:1431–1456). Allow the compression call any sufficient fuel and valid returned code. The one-unit budget falls below the minimum cost of a completed bit under both C16 A–C and C20 §3. Under C16, even a ready lambda closure needs one unit for beta and one for the final return. Under C20, a lambda code root needs one unit to push the operator frame and one to create the closure before beta. A Fix root requires three units for unfolding under either convention (A:635–646,658–663,674–698; `proofs/C16-l-semantics.md:23–31`; `proofs/C20-L-specification.md:25–37`). Thus a completed bit is impossible on that branch for every ambient fuel. If an earlier call were to fail there would still be no bit. This contradicts the asserted partial-function equality on one specified input.

**Replacement.** C18(4) is the PROVED replacement. It gives the own-code equations and GT12 **lem:dhalt-values** for the paper diagonal $e_F$ and the Kleene diagonal $e_K$. The separate C21 row covers the total term diagonal and its paper-code adapter (`claims/CLAIMS.md`, C18 and C21).

## (iii-a) REFUTED — locality for independently moving heads and separate control

**Claim.** For every multitape machine whose transition updates the finite control, writes only the scanned cells and moves each head by at most one position, the direct encoding with one track and head marker per tape and a separate control component admits a function $\omega$ with the following property. At every interior column $j$, the old control and the three columns $j-1,j,j+1$ on every track determine the next column-$j$ symbols and the next control state. This is the generic form used in the proof at B:57–80.

⟨1⟩1. **ASSUME** this rule. Use one writable track with its head at $j=1$ and a second input track with head at $j+4=5$. The same old state $q$ instructs the machine to copy the currently scanned bit of track 2 into the currently scanned cell of track 1 and stay, then enter the same fixed state on both possible bits. Start both heads at zero, move both right once, then only head 2 right four times in fixed control states independent of the scanned symbols. Choose the two input tapes for track 2 to agree everywhere except column 5 (0 in one, 1 in the other); track 1 is blank in both. The preparation reaches exactly the specified state and positions in both computations. Choose a right boundary beyond 6.

⟨1⟩2. **PROVE** a contradiction. All data and head marks in columns $0,1,2$ and the supplied old control are identical. The correct new data at column 1 are 0 and 1, respectively. No function of the given argument can output both. The same transition can be included as a subroutine in a compiled evaluator, even as a scratch write subsequently erased. A bounded CEK charge or bound on individual head displacement does not transport a remote operand into that window.

**Replacement.** C19(1) proves the existential form for a chosen single-head simulator. It encodes the state at the physical head cell and checks individual sweep steps locally. C19(2) uses their tableau for the same bounded predicate.

## (iii-b) REFUTED — uniform succinct construction for every C16 completion

**Claim.** For each completion allowed by C16 A–C there is a uniform polynomial-time constructor of the three-address 3SAT circuit of C19(2) for the external Bit-one experiment. The polynomial may depend on the completion, in the parameters $|\mathrm{bin}(n)|,\log(F+2),Q+1,\sigma+1$. The first two answer blocks have $2F$ bits each. See B:94–148 and `proofs/C19-cook-levin-L.md:5–17`.

⟨1⟩1. Fix C16's guard-only choice, ordinary effective literal/primitive rules, unit fuel-literal access and binary numerals of unit abstract access cost. The single unspecified tariff exploited is the positive operand-only auxiliary tariff of FuelBound (`proofs/C16-l-semantics.md:27–29`). For each $z\ge1$ take the closed five-argument lambda $t_z$ that ignores all its inputs and returns the result of Eval of the quote of a nullary always-true lambda with no arguments, using FuelBound(litNat($z$),litNat(1)). The value of that budget is $z$. This template is independent of its auxiliary tariff. Put $n=2$, $x=y=\epsilon$, $Q=0$, $F_z=2^z$, $\sigma_z=|\mathrm{ser}(t_z)|$. The prefix codec makes $\sigma_z=O(1+\log(z+1))$ (A:432–446). Fix empty answers. The prepaid tariff is $O(1+\log(z+1))$, the inner true-call cost is constant, and the rest of the finite template costs a constant apart from the one auxiliary contraction. For sufficiently large $z$, its inner ledger suffices. Charge one there makes the entire call accept at $F_z$; charge $F_z+1$ makes it time out.

⟨1⟩2. **Construct one completion for all constructors.** Enumerate binary paper machines by integer, with malformed descriptions treated as always failing to print a circuit (valid syntax and a bounded run are decidable). For operands $(z,1)$, $z>0$, set $i$ to the exponent of two dividing $z$. Simulate printer $i$ for $2^z$ physical transitions on the exact public constructor input specified above. If it halts and outputs a well-formed circuit addressing at least $4F_z$ variables, test whether the formula it describes admits an extension of $A=B=(10)^{F_z}$, the blank encoding (GT10:211–226). This is a finite decision: enumerate all assignments of the remaining bits, and for each evaluate every possible signed address triple for membership and satisfaction. Return tariff $F_z+1$ if the answer is yes. Return one in every other case, also on all other operand pairs. This computation always terminates. Its input specifies the printer, not an oracle for its result; its simulation is explicitly bounded, even if the enumerated machine itself attempts the tariff algorithm. The tariff is a single computable positive function of its operands.

⟨1⟩3. **PROVE** no required printer exists for this completion. A purported printer has an index $i$. There are arbitrarily large $z=2^i(2k+1)$ assigned to it. Its time on these inputs is bounded by a fixed polynomial in $1+z$, and hence below $2^z$ eventually (for each fixed degree the ratio of successive exponential-to-polynomial terms tends to 2). Choose such an assigned $z$ also large enough for step 1. The printer then outputs a well-formed circuit with the reserved variables. If the empty-answer extension exists, the auxiliary charge forces timeout. If it does not, the actual empty-answer call returns true. In either case its specified iff fails.

**Replacement.** C19(2)–(3) proves existence for its stated fixed polynomial-time physical evaluator P. C20 fixes a particular efficient language; the counterexample changes the older C16 auxiliary convention and makes no assertion about that fixed language.

## (iv) REFUTED — (10.3) on literal arguments with unrestricted operator heads

**Claim.** For every well-sorted body $P$ with one executable self site, matching literal argument syntax and $f\ge3$, (10.3) gives equal outcome tags at $f$ for Fix($P$) and at $f-3$ for the source splice $S=P[h\mapsto\mathrm{Quote}(\mathrm{Fix}(P))]$, including when $P$ has a non-lambda head (A:1381–1389). Use the actual literal experiment of A:694–698.

⟨1⟩1. **Construct a sorted error.** Use C20 §§2–4 (lines 13–15,25–39,47–50). Put $A_1=\mathrm{Bit}\to\mathrm{Bit}$ and let $P$ be
~~~text
If(head(nil[Bit]),
   λx:Bit. (λz:Quoted(A1). true)(h),
   λx:Bit. false)
~~~
The guard has declared sort Bit; head on an empty list returns TypeError on well-sorted data. The branches have sort $A_1$, the sole site $h$ has sort Quoted($A_1$) in an executable operand, and neither branch is forced. Take the one proper argument litBit(true). The source splice is sorted by C16(4).

⟨1⟩2. **PROVE** different terminal tags. The witness uses three features of C20: Apply forces its head before its arguments, literal preparation precedes the Fix contraction, and a well-sorted guard can reach an error at finite cost. The following counts use C20 §3. In Apply($S$,litBit(true)), paying one to push the operator frame, one to push the guard frame, one to push the nil operand frame, one to construct nil, one to pop that operand frame, and one for the failing head contraction yields TypeError after exactly $e=6$. Errors abort every pending frame immediately. No literal argument has been forced. In Apply(Fix($P$),litBit(true)), the Fix is already a ready operator. Preparing the argument costs three (push, nullary literal, pop); the matching unfold costs three; its resumption Apply($P$,ready bit) still requires precisely the same six units to reach the guard error, since the changed site is never visited. At $f=e+3=9$ the latter call has only three units left after argument preparation and unfold, and times out. The spliced call at $f-3=6$ reaches TypeError. Thus the literal version fails even for a properly typed unary argument and a Bit result.

**Replacement.** C18(3) proves the shifted equality on ready arguments under its lexical and observation conventions, and on proper ground literals for lambda-headed bodies. The self-reference used in compression has a lambda head.

## Leaf inventory and delta

**CITED.** GT03:46–85,105–111, GT04:35–57,572–601, GT05:612–654 for the machine, codec and sampler/verifier definitions in (i)–(ii); GT12:26–39,426–455,488–492 for total compression and the uncapped paper bit in (ii); GT10:84–93,115–138,211–226 for finite circuit membership and the blank encoding in (iii-b). A:35–43,398–446,627–698,777–789,962–972,1170–1215,1381–1389,1431–1456,1512–1530 and B:34–83,94–148 identify the language definitions and exact failed clauses. C16 conventions A–C, C20 definition §§2–4 and the C19 statement supply the precise operational/constructor domains as indicated above.

**ASSUMED.** Only inputs/quantifiers of the five clauses. In (iii-b) the completion is constructed; in (iv) it is the stated C20 definition. Neither an unimplemented compressor nor an incorrect time inequality is needed to force a positive outcome in any counterexample.

**Delta.** Each REFUTED label concerns the stated universal quantifier or row representation. The corrected C17, C18, C19 and C21 statements named above have different experiments, domains or conclusions. In particular (ii) already fails for the actual printed cap; whether the particular GT12 algorithm equates two different repaired descriptions is a separate question, unnecessary to its use of one diagonal.
