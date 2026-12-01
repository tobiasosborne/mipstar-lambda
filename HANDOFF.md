# HANDOFF — mipstar-lambda (state as of 2026-12-01)

This file records the state of the project: what exists, what is open, and where things are.
It contains no process rules. All process rules (`CLAUDE.md`, `AGENTS.md`, the critic template,
the session directives that used to be stacked in this file) were deleted on 2026-12-01 at the
user's direction; they are in git history at `47ea089` if anyone needs to see them. `handoff.md`
is the original mandate. Session history is in `worklog/` and the git log.

## What exists

- **Code.** `src/` (about 14.8k lines of Julia, no dependencies beyond the standard library)
  implements `Compress = Repeat ∘ AnswerReduce ∘ Introspect` on verifier descriptions as a
  ladder of rungs TB0–TB7, plus TB7b (the regime where the introspection predicates dispatch
  inside the composed Compress). Tests in `test/`, mutation tests in `test/mutations/`.
- **Last runs.** 2026-12-01, this laptop (i7-1365U, Julia 1.13.3, heavily loaded by other
  work): suite **18264 pass / 1 broken, exit 0** in 22 min 30 s. That is the 18309 of the
  last run elsewhere minus the 45 timing assertions removed today. The mutation registry was
  started on the same tree and stopped unfinished at wind-up after about an hour; it has not
  completed on this machine. Last complete registry: 2026-10-18 elsewhere, 253 of 254 killed,
  the one miss being a timing baseline that no longer exists.
- **No timing gates.** The suite and registry no longer assert wall-clock time, calibration
  ratios or memory; they are printed only (merge `2d40abf`). Step counts, fuel bounds and
  size refusals are deterministic and still asserted.
- **Claims** (`claims/CLAIMS.md`):
  - C1–C4c, C8–C13: TESTED, each with a converged review.
  - C6, N1 (midpoint toy): PROVED.
  - C14 (TB6 Introspect): TESTED. Its last review (`verdicts/tb6-r4.md`) failed on T6-1 and
    T6-2; both were repaired in briefs 93 and 102 and have not been re-reviewed. The row still
    describes weaknesses that were since repaired.
  - C15 (TB7 Compress and fixed point): CONJECTURE. Its review (`verdicts/tb7-r1.md`) failed;
    a static pre-review (`verdicts/tb7-r2-pre.md`) found P97-1…7; all were repaired in brief
    102 and have not been re-reviewed. One clause of the row is refuted (no introspection
    predicate dispatches at TB7's toy parameters); TB7b is the evidence for the regime where
    they do.
  - C5, C7, C16–C21, C23, C24: PROVED (proof campaign 2026-12-01; proofs in `proofs/`, reviews in
    `verdicts/proof-*`). C16–C19 hold without interface hypotheses on the completed language C20.
    C22a–e, C25: REFUTED (sketched clauses and the old C7 closure reading, with counterexamples).
    Outcome per claim at the end of this file.
- **Documents.** Analytic document `docs/analytic/` (105 pages; rebuilt 2026-12-01 to state
  exactly what the proof campaign proved; `verdicts/analytic-doc-proofs-r2.md` PASS). `docs/assessment.md` is a draft
  whose second review is incomplete. Tutorial `docs/tutorial/compress-explained.html`
  (published; its C14/C15 chapters predate the TB6/TB7 repairs).

## Known gaps

Mathematical claims are all PROVED or REFUTED. What is not closed:

- **Faithfulness.** Nothing proves that the three stages as implemented build the paper's
  verifiers in general; the TESTED rows check it on toy instances. This is the theorem that
  would transfer the paper's conclusion to this code. Large, routine, not started.
- **Departures from the literal source.** F1–F4 (`docs/findings.md`) and the source repairs
  listed under "Findings" are places where we concluded the text fails as written and changed
  the construction. If the paper is correct, each is a typo or our misreading; comparing them
  against a formalisation of the paper, if one exists, would settle each.
- **Scale.** The actual-`D1` PCP game is not executed (`P_pcp_encodes_D1 = FAIL`, printed as
  such): the honest proof lives on `2^{m'}` points. At every size that runs, the paper's
  parameter guards fail and the code refuses to invoke the theorem. Not fixable in this repo
  without a prover-efficient PCP that keeps the queries conditionally linear (FD2 below).
- **Production parameters.** The symbolic description (parameters as ASTs in `n`, the paper's
  universal constants) does not exist: `@test_broken` at `test/tb7_compress.jl:68`.
- **Code defects found by the proof campaign, not fixed.** The Julia `D_{M,λ}` returns
  OutOfFuel, never a bit, at `n = 1` on its non-halting branch (`src/ir/programs.jl:943–1073`,
  `src/compress.jl:80–93`; C21 proves a corrected total diagonal). `halts_within` is charged
  `1 + steps`, which violates the bounded-work interface C20 needs. The code uses neither the
  paper's PCP tuple nor the amended one of C24, and `decouple5` emits no padding clauses.
  Other departures of the code from the C20 specification: `verdicts/proof-C20-r1.md` §5.
- C17's time bound does not cover code-valued results; C21 works around it with a printer.
- Acceptance at TB6 is under explicit toy child fuel. C1 has no uniform sampling in
  `GF(2^11)^16`.
- The proofs are written arguments, each read once by one reviewer; nothing is machine-checked.

## Open work, in the order I would take it

1. Run the mutation registry to completion on the merged tree (about 1–2 h here at 4 jobs).
   If a mutant survives or a baseline fails, fix or revert `2d40abf`.
2. Fix the `n = 1` defect and the `halts_within` tariff, failing test first; bring the code in
   line with C20.
3. One review of the TB6 and TB7 repairs (C14, C15), by running them; restate C15 around TB7b.
4. Shorten the rows of `claims/CLAIMS.md` to a statement, its scope and pointers (rule 2).
5. Finish `docs/assessment.md`; tutorial chapters for C14/C15 and the new proofs; rebuild the
   site (`python3 tools/build_site.py`).
6. The faithfulness theorem; the production symbolic description.

## Future directions (user + orchestrator discussion, 2026-09-27)
Premise (user): nobody has implemented these constructions before, so an executable version is a place to look for new insight. **Status of everything below: DISCUSSION, not claims.** It is the orchestrator's reasoning from general knowledge and from the TB0 parameters, NOT re-derived from `ground-truth/`; nothing here may enter `claims/CLAIMS.md` or a document before it is checked against the gt slices and, where it touches the literature, a literature search.

**FD1 — The wall for deciders is the honest prover's PCP proof.** Reading of the parameters: `m' = 5m + 5 + s` (TB0: m=1, s=6, m'=16), i.e. every gate wire of the succinct clause circuit is a PCP variable (the Tseitin `w` block of `c_0(x,o,w)`). The zero-on-the-cube certificate lives on `2^{m'}` points: `2^{5m} ~ T^5` is the expected polynomial cost, `2^s` is superpolynomial in `T`. The paper can afford it (MIP* provers are unbounded; proof size is not a tracked resource); an executable cannot. Estimated ceiling m' ~ 30–40, i.e. a few dozen gates; the actual `D1` (34 KB description hardwired) is far beyond it. TO DO: (a) verify `m' = 5m+5+s` and the role of `w` in `gt-10-answer-reduction.tex`; (b) a feasibility probe: build the PCP for deciders of growing circuit size (s = 6, 10, 15, 20), record wall, monomial counts, memory — replaces the estimate with a curve; (c) decide from the curve whether C15's honest scope is "completeness on small deciders only".

**FD2 — Prover-efficient compression.** Bounding the honest provers to polynomial time relative to the COMPRESSED verifier collapses the class (simulation argument: BQP without a witness, QMA/QCMA with one), and compression cannot be iterated. The meaningful regime is doubly efficient: verifier `polylog T`, honest prover `poly(T)`. The paper's PCP is not in it because of `2^s`. Question: is there a PCP for the circuit part whose query distribution is still conditionally linear and whose prover is `poly(T)`? The sampler API (four queries + the `lem:cl-kth` replay) is a TEST BENCH for this: feed it a candidate query sampler and see whether it is CL or where it fails. A positive answer or a clean structural obstruction would be a real result, and it is the concrete form of conjecture C7.

**FD3 — Delegation of quantum computation.** Shared ingredients with two-prover delegation (classical verifier, entangled provers): the Pauli basis test, stabilizer honest strategies, introspection (short questions), step metering — all built in TB6. Investigable: (a) exact costs the literature leaves asymptotic (question/answer lengths, EPR pairs, verifier steps) and the CROSSOVER size at which the compressed verifier is cheaper than the original; (b) which stages are prover-efficient — Introspect and Repeat use stabilizer strategies (polynomial), the blow-up is confined to AnswerReduce — hence question reduction alone as a delegation primitive (short questions, long answers, efficient provers); CAVEAT: "honest Introspect strategy is purely stabilizer" is what TB6 simulates at toy size, not verified for the general construction. Not investigable here: soundness / rigidity constants (would need a search over cheating strategies, tiny games only), genuine non-Clifford computations (only a 64-amplitude dense reference exists), cryptographic single-prover delegation. A literature search (prover-efficient compression; two-prover delegation with short questions) comes BEFORE any investment.

**FD4 — Restricted verifier classes: is C closed under Compress?** For a verifier class C, if Compress maps C into C, the fixed-point argument gives "MIP* = RE with verifiers in C"; the smaller C, the stronger the statement. Regimes: constant time is degenerate as stated (finitely many games) — the meaningful version is constant answer length / constantly many queries (iterate AnswerReduce); log/polylog time is the natural home of compression (scaled down: games with logarithmic communication, the quantum games PCP territory); poly space is uninformative (output verifier is polylog time); **log space / low circuit depth is the most promising**: CL samplers are linear maps over a finite field, the answer-reduced decider is field arithmetic and low-degree checks, the open part is the evaluation of the arithmetized formula (circuit evaluation); constant space probably fails (field elements of growing size) — find which stage breaks. TO DO: a SPACE/DEPTH meter in the evaluator next to the step meter; run it on the stages that already execute.

**FD5 — Adaptivity as a resource.** The level chain closes at 9 (Introspect → 5, AnswerReduce → max(· + 2, 5), the paper's `thm:ar` law at gt-10:2085 (corrected 2026-12-01 per `verdicts/proof-C7-r1.md`; formerly misstated here as max(7, ·)), Repeat + 2). Nothing says 9 is necessary. The level laws are already symbolic certificates (LawCert), so variants closing at a lower level can be explored without large runs.

**FD6 — Method: what "experimental" means here.** Timings at n = 2 say nothing about asymptotic classes; the objects to reason with are the SYMBOLIC parameter laws. A resource regime = a new policy (`src/policy/`), and the predicate report shows which guard breaks first. All of FD4/FD5 therefore DEPEND on the production symbolic description (parameters as ASTs in n with universal constants instead of u32 literals; currently `@test_broken` in `test/tb7_compress.jl`) — this raises its priority above the actual-`D1` PCP. Output of such experiments = evidence and precise conjectures (which class the output verifier lands in, which stage is the bottleneck per resource), never theorems; soundness stays CITED.

**Suggested order after brief 85:** FD1(a)+(b) probe (cheap, decides scope) → production symbolic description → FD4 space/depth meter → FD2 CL test of a candidate prover-efficient PCP → FD3 cost tables.


## Findings so far
- F1 (`docs/findings.md`, C8 TESTED): as we read NW19's Tseitin gadget, a gate wire with fan-out f has individual degree 2+2f, not 2; the theorem survives with `deg_F + 5d`, d ≥ 8 sufficient. The framing stays soft: our reading may be wrong.
- F2: NW19's Tseitin formula omits the output literal; we add `w_out`.
- Source repairs carried in the design: `dim V_{6,coord}=6`; `L^lnf_0 = id`; `P_formula_structural`; `intro-3Q-guard` (operative `>3Q`; the literal `≥3Q` rejects honest answers, counts 10/116 and 22/128); `intro-decider-fixed-width`.
- A recurring pattern: a paper-parameter guard that stops admitting the honest witness at toy size. Such guards print VACUOUS or FAIL with an owner.

## Where things are
- Public repo: https://github.com/tobiasosborne/mipstar-lambda (AGPL).
- GitHub Pages site: https://tobiasosborne.github.io/mipstar-lambda/ = `docs/index.html`, built from `docs/tutorial/compress-explained.html` by `python3 tools/build_site.py` (`docs/tutorial/build/` is generated; edit the html source). The PDF is served at `/analytic/analytic-underpinnings.pdf`.
- Tutorial artifact: https://claude.ai/code/artifact/f58405e9-db42-4e9b-ab26-aa41c5c9ff12
- Figure atlas canvas: https://claude.ai/code/artifact/d3c355d4-541f-4983-a57f-4d6d7ca097f1
- Analytic document layout: `analytic-underpinnings.tex` inputs `parts/part1a,1b,2a,2b`; `figstyle.tex` holds the only colours and styles; `figs/fig-<slug>.tex` is one figure each; `tools/figcoverage.py` lists pages without a figure.
- Ground truth: `ground-truth/gt-*.tex`, verbatim slices of arXiv:2001.04383v3. Known source typos: Def. `def:tseitin` writes `\formula(x,s)` for `\formula(x,w)`; Def. `def:formula-arithmetization` writes `\F_q^{m'}` for `\F_q^{m}`.

## Proof campaign (2026-12-01)
Brief 105 + extension; details `worklog/2026-12-01.md`. Every claim converged in one review round
(PASS-WITH-NITS, nits applied, row pasted verbatim). Provers gpt-6.2-astra xhigh; reviewers Opus.

| claim | status | verdict | what changed against the sketch |
|---|---|---|---|
| C5 | PROVED | proof-C5-r1 | soundness at the paper's own tuple by a direct degree count; `P_formula_structural` sufficient, not required; deps C2/C8 dropped |
| C16 | PROVED | proof-C16-r1, proof-C16-C19-C20inst-r1 | uniform over conventions A–C; hypothesis-free on C20 |
| C17 | PROVED (amended) | proof-C17-r1, …C20inst-r1 | exponent 16 not 8; λ-preservation only in the direct reading (quoted-call version REFUTED, C22a) |
| C18 | PROVED (narrowed) | proof-C18-r1, …C20inst-r1 | three-way equivalence not claimed; (10.3) for lambda heads; term size needs compact fields |
| C19 | PROVED (amended) | proof-C19-r1, …C20inst-r1 | single-physical-head tableau; multitape window lemma and unconditional existence REFUTED (C22c,d) |
| C20 | PROVED (new) | proof-C20-r1 | complete specification of `L` and its realization (M,R,H,V-language,P; exponent 16) |
| C21 | PROVED (new) | proof-C21-r1, …C20inst-r1 | corrected total halting diagonal; `lem:dhalt-values`; halting classification |
| C22a–e | REFUTED (new) | proof-C22-C23-r1 | the five false sketch clauses, with counterexamples |
| C23 | PROVED (new) | proof-C22-C23-r1, …C20inst-r1 | external budget `F=28+σ+11T` for answer reduction |
| C24 | PROVED (new) | proof-C24-r1 | paper PCP tuple: sound; completeness fails (padding signs, fan-out); amended tuple proved |
| C7 | PROVED (restated) | proof-C7-r1 | precise level laws 9→5→7→9, AnswerReduce `max(ℓ+2,5)` attained |
| C25 | REFUTED (new) | proof-C7-r1 | old closure reading; `max(7,·)`; oracularization level at ℓ=0 |

Code findings (not fixed): the Julia `D_{M,λ}` returns no bit at `n=1` (non-halting branch,
inner budget `FuelBound(1,λ)=1`); Julia `halts_within` at `1+steps` violates the bounded-work
interface (C20 re-tariffs it); other departures of the code from C20 are listed in
`verdicts/proof-C20-r1.md` §5; the code uses neither the paper nor the amended PCP tuple.
Analytic document (W5): briefs 124, 129, 131; review r1 FAIL(AD-r1-1: an unproved total time bound in (9.4)) → repair → r2 PASS (`verdicts/analytic-doc-proofs-r2.md`); 105 pp, 0 undefined references. Open: C15 (left to the advisor).
