# Verdict — claim C7 (restated: CL closure and level laws), round 1

**Reviewer:** independent adversarial reviewer (brief 122, template brief 112, common rules brief 106).
**File reviewed:** `proofs/C7-cl-closure.md` (76 lines, 27,913 bytes). The prover's self-report
`briefs/121-w4-c7.last.md` was not read.
**Sources opened and checked against every citation used below:** `ground-truth/gt-04-cl.tex`
(29–57, 122–178, 280–373, 560–625), `gt-06-types.tex` (57–110, 225–480), `gt-07-ldt.tex`
(100–275, 1500–1530), `gt-08-introspection.tex` (190–228, 310–362, 780–842),
`gt-09-oracularization.tex` (30–70, 128–150, 270–290), `gt-10-answer-reduction.tex` (1146–1160,
1225–1250, 1396–1418, 1880–1970, 2070–2160), `gt-11-parallel-repetition.tex` (85–150, 225–240,
265–295), `gt-12-compression.tex` (24–42, 70–100), `docs/analytic/parts/part2b.tex` (860–950),
`docs/DESIGN.md` (445–452, 1283–1300, 1390–1397), `src/compress.jl` (grep of `max`), `HANDOFF.md`
(69–73), CLAIMS rows C4a, C4b, C7, C11, C12, C13. Label lines grepped: `prop:anchoring` 113,
`thm:repetition` 230, `lem:downsize_typed_sampler` 163, `lem:downsize_sampler` 667,
`lem:cl-downsize` 410, `lem:downsize-cl-dist` 533, `def:admissible-size` 664, `def:cl-canonical`
376, `def:canonical-complement` 307, `def:introparams` 1504, `def:normal-ver` 625,
`def:typed-normal-ver` 198 — all inside the ranges the proof cites.

**What I ran:** one throwaway Python script (`/tmp/claude-1000/c7r/lv.py`, < 1 s): an exhaustive
search for the minimum CL level (over all register splits, all branchings on the stage output as in
`def:cl-func`, `gt-04-cl.tex:29–57`) of a reduced model of the ⟨8⟩ left map: inputs `(c, b, x₁..x_h)`,
outputs `(c, b·c, b·c·x₁, b·c·x₁x₂, …)`, where `c` stands for "local encoding = enc(t)". Result:
minimum level 3, 4, 5 for h = 1, 2, 3, i.e. exactly h + 2, matching ⟨8⟩'s lower bound. Nothing else
was run (no git, no suite, no package, no pdflatex).

---

## Section A — The level law `max(7, ℓ)`: paper versus project versus code

This is the point the brief singles out; I settle it first.

- **What the paper states.** `thm:ar`, `gt-10-answer-reduction.tex:2085`: "Then $\vans$ is
  $\max\{\ell+2, 5\}$-level". The proof (lines 2140–2146) derives it as: $\tsora$ is
  $\ell$-level, $\tsans$ is $\max\{\ell,3\}$-level, detyping adds 2. So the paper's law is
  `max(ℓ+2, 5) = max(ℓ,3)+2`. The paper never states `max(7, ℓ)`.
- **What the code does.** `src/compress.jl:479`: `answer_reduce_levels(ell::Integer) = max(ell + 2, 5)`,
  docstring line 478 "thm:ar: V^ar is max{ell + 2, 5}-level (gt-10:2085)", display line 721
  "answer_reduce_levels(5) = max(5 + 2, 5) = 7". **The code is correct; there is no code finding.**
- **What the project wrote.** C11's row writes `answer_reduce_levels(5)=max(7,5)=7`. That is the
  paper's formula *evaluated* at ℓ = 5 (`max(5+2, 5)` = `max(7,5)`), not a different law; it is
  correct as written. The false general law `max(7, ·)` appears in **`HANDOFF.md:71`** (FD5: "Introspect
  → 5, AnswerReduce → max(7, ·), Repeat + 2") and in the briefs 121/122 that were written from it.
  That prose line is wrong and should read `max(·+2, 5)`.
- **Is `max(7, ℓ)` false?** Yes, for every ℓ ≥ 6 (6 ↦ 8 > 7, 7 ↦ 9 > 7, …), and ⟨8⟩ proves it is
  false *for an actual constructed map*, not only as an upper-bound mismatch: I reconstructed ⟨8⟩
  from gt-06/gt-09/gt-10 (details under "what holds") and confirmed its counting by the brute force
  above. ⟨8⟩ actually proves more than the refutation: the paper's bound `max{ℓ+2,5}` is **attained**
  for every ℓ ≥ 3 by the left map of AnswerReduce on the h-level input `F_i = x₁⋯x_i`.
- **Does the chain 9 → 5 → 7 → 9 still close?** Yes. The chain only evaluates the AnswerReduce law
  at ℓ = 5, where `max(5+2,5) = 7`. Introspect ignores its input level (`thm:introspection`,
  `gt-08-introspection.tex:790–791`, "For all ℓ ∈ ℕ, $\vint$ is a 5-level normal-form verifier"),
  and anchoring adds exactly 2 (`prop:anchoring`, `gt-11:129`; repetition keeps it,
  `gt-11:268,292`). Nothing in the chain used `max(7,ℓ)` at an ℓ where it differs.

## Section B — Objections

### C7-r1-1 (MINOR) — ⟨8⟩ refutes a law nobody in the paper, code or claims table asserts; mis-attribution in the Delta

*Location:* ⟨8⟩ heading; "Delta from the conjecture", sentence "The expression `max(7,5)` in C11 gets
that instance right but does not state the general rule".
*Computation:* Section A. C11's `max(7,5)` is `max(ℓ+2,5)` at ℓ = 5; the only source of the general
`max(7, ·)` is `HANDOFF.md:71`.
*Fix demand:* retitle ⟨8⟩ as a **tightness** statement ("for every h ≥ 1 the AnswerReduce left map
of the h-level verifier `F` needs ≥ h+2 stages; hence `max{ℓ+2,5}` is attained for ℓ ≥ 3, and the
law `max(7,ℓ)` of `HANDOFF.md:71` is false for every ℓ ≥ 6"), and in the Delta name `HANDOFF.md:71`
as the place carrying the false law, C11 being correct.
*Surviving statement:* unchanged mathematics; ⟨8⟩ is correct.

### C7-r1-2 (MINOR) — the explicit status of the "closure" clauses is not stated

*Location:* "Delta from the conjecture"; `docs/analytic/parts/part2b.tex:919–923` (the closure
equations `Introspect(𝒬)⊆𝒬`, `PCPCompose(𝒬)⊆𝒬`, `𝒬×𝒬⊆𝒬`).
*Computation:* The file proves the material to settle each reading, but does not say it:
(a) Read on CL *distributions* (as C7 and part2b say), "PCPCompose" is not a map at all: ⟨9⟩ gives
two samplers with the same law whose answer-reduced laws differ (I checked: on two bits `(I,I)`
and `(J,J)` both give `(U,U)`; at an edge (Alice, Oracle) the payload pair is `(U,U)` versus
`(JU,U)`, disagreeing w.p. 0 vs 1/2; the oracularized maps are as in `gt-09:52–58`).
(b) Read on presentations at a *fixed* level ℓ ≥ 1, `PCPCompose(𝒬_ℓ) ⊆ 𝒬_ℓ` is false: ⟨8⟩ with
h = ℓ produces an output needing ≥ ℓ+2 stages. (Likewise `Repeat` raises the advertised level by 2,
though no lower bound is proved for it.)
(c) Read on presentations of *any* level (𝒬 = ⋃_ℓ 𝒬_ℓ), all three inclusions hold, trivially for
Introspect (output 5 for every input) and by ⟨1⟩, ⟨5⟩ for the others; the non-trivial content is the
level arithmetic.
*Fix demand:* add one paragraph saying (a), (b), (c) in these words.
*Surviving statement:* the PROVED row below (level laws on presentations) plus the REFUTED row below
for (a), (b).

### C7-r1-3 (MINOR) — the proposed row is not self-contained

*Location:* "Proposed C7 row", last sentence ("with the input data and explicit register conventions
below").
*Computation:* a CLAIMS row cannot point at "below"; it also omits ⟨8⟩–⟨10⟩, the four amendments,
and the paper errata it relies on.
*Fix demand:* none to the file; the AUTHORIZED rows below replace the proposal.

### C7-r1-4 (MINOR) — ⟨8⟩ step 4: justify "every coordinate is eventually processed" by `enu:cl-space-sum`, and spell out that `F` is h-level

*Location:* ⟨8⟩ step 4 last sentences; step 1.
*Computation:* "since it outputs 1 on this path" is not the reason a coordinate must lie in some
factor; the reason is `enu:cl-space-sum` (`gt-04-cl.tex:169–170`), which makes the factors along any
path partition V. For step 1: stage k has factor `{x_k}` and linear map `x_k ↦ u_{k−1}·x_k`, where
`u_{k−1} = x₁⋯x_{k−1}` is read off the prefix *output* (the branching in `def:cl-func` is on
`x^{L_1}`, the output, which here equals the needed product). Both are one-line repairs; the
conclusion stands (my brute force gives exactly h+2 for h = 1, 2, 3 on the reduced model).
*Fix demand:* insert these two sentences.

### C7-r1-5 (MINOR) — ⟨4⟩ small-index amendment: "the sole extra case is n = λ = 1"

*Location:* ⟨4⟩ AMENDMENT.
*Computation:* `R = N^λ = 2^{λn}` (`gt-08:195`); `introparams(R)` needs R ≥ 4 (`gt-07:1508`). For
positive n, λ only n = λ = 1 gives R = 2 < 4 — correct. But `thm:introspection` quantifies "for all
n ∈ ℕ" and the paper does not fix 0 ∉ ℕ in the slices I read (`gt-03:47` only says tapes are indexed
by natural numbers); if index 0 is admitted, R = 1 is a second extra case. The repair
`introparams(max{4, 2^{λn}})` already covers it.
*Fix demand:* say "for n ≥ 1; the same repair covers n = 0 if that index is admitted".

### C7-r1-6 (MINOR) — the equal-bucket amendment of ⟨5⟩ is off the level path and overlaps C24

*Location:* ⟨5⟩ "AMENDMENT (equal buckets)".
*Computation:* the observation is right: `lem:alnf`'s proof uses "m divides q by assumption"
(`gt-07:253`), `def:pcpparams` (d) gives only m′ | 2^k (`gt-10:1414`), and
`prop:explicit-padded-succinct-deciders` does not force m to be a power of two (`gt-10:1238–1242`);
`m = 3, s = 12, m′ = 32` satisfies the shape conditions. But χ (`eq:chi-func`, `gt-07:216–220`) is a
well-defined function of s for any q, m, so **levels and CL-ness do not depend on m | q**; only the
uniform-axis assertions of `lem:alnf`/`lem:dlnf` do. The re-padding argument (m ↦ least power of two,
re-choose s) leans on `prop:exciting-padding-prop` (`gt-10:1146–1159`), which allows widening
inputs, and is plausible, but it is a parameter repair that belongs with C24
(`proofs/C24-pcpparams-repaired.md`), not with the level laws.
*Fix demand:* state that this amendment affects only the uniformity of the axis/diagonal choice and
not any level claim; cross-reference C24 so the project carries one repair, not two.
*Surviving statement:* the PROVED row states the uniform-axis clause conditional on m | q.

### C7-r1-7 (MINOR) — ⟨10⟩ wording

*Location:* ⟨10⟩, "Divided by four this is exactly the relative Hamming distance".
*Computation:* for a fixed proof the violation count is ≥ the minority count; equality holds for the
optimal proof (majority p₀, p₁ = x₃). The sentence as written reads as an equality for every proof.
The separation itself is correct: every nonempty fiber of a CL map is affine (induction on
`def:cl-func`: fiber = A⁻¹(a) × B_a⁻¹(b)), so every atom of an untyped CL law over F_q has mass
q^{−r} or 0; the proof address 0 has mass 3/4. I tried to build a presentation: any injective
encoding of addresses into F_q^s, any larger seed, any level — the 3/4 atom blocks all of them. A
presentation does exist only once one allows non-injective decoding or conditioning on an event
(e.g. a detyping-style success event), both of which the file excludes explicitly.
*Fix demand:* "at least the minority count; the minimum over proofs equals the relative distance".

No MAJOR objection.

## Section C — What holds (checked step by step)

- **Definitions.** `def:cl-func` quoted correctly (`gt-04:29–57`; the branching is on the stage
  output); register subspaces are coordinate subspaces; `def:sampler`'s four queries and the
  Linear/Factor domains (`gt-04:571–601`) are quoted correctly; typed samplers, graph distribution
  (uniform over oriented edges, mass 1/(2m−k), `gt-06:64–80`) correct.
- **⟨1⟩ products.** Stagewise direct sum with block-diagonal matrices, padding by empty terminal
  stages, whole-register promotion of level-0 zero maps (`rk:higher-level`, `gt-04:122–130`) —
  correct; reachability of a tuple prefix = reachability of each block prefix (independent blocks) —
  correct; law is the product (`lem:cl-dist-prod`, `gt-04:362–373`). Typed: an oriented edge of the
  paper's `E^ar` (`gt-10:1949–1955`) is exactly a pair of oriented component edges, so the uniform
  oriented-edge law multiplies — checked.
- **⟨2⟩ detyping.** Matches `fig:graph-distribution` and `def:detyped-CL` (`gt-06:258–305,362–407`);
  levels 2 + h by `lem:cl-concat` (`gt-04:282–292`); success probability (2e−l)/16^{v_G} =
  `prop:simulating-graph` item 1 (`gt-06:312–333`). Correct, including h = 0.
- **⟨3⟩ low-degree maps.** Levels 1, 2, 3 as in `gt-07:178–237`; the zero-direction amendment is
  needed (`def:line` footnote admits v = 0, `gt-07:113–114`); "every CL map fixes 0" (induction) and
  the translation counterexample are correct.
- **⟨4⟩ Introspect = 5** for every input pair and ℓ: `thm:introspection` (`gt-08:784–801`) says
  exactly this unconditionally; typed level 3 (`lem:intro-sampler-complexity`, `gt-08:350–360`) +
  detyping 2.
- **⟨5⟩ AnswerReduce = max{ℓ,3}+2.** Oracularization `max{ℓ,1}` (`gt-09:283–285`); the theorem's
  "ℓ-level" (`gt-09:147–148`) is false at ℓ = 0, which `sec:orac-def` admits (`gt-09:36`, "ℓ ≥ 0"):
  two zero maps on one bit, Oracle map = Id ≠ 0 — **the REFUTED-at-zero erratum is correct**. PCP
  factor level 3 (`gt-10:1919–1946`); common-field downsizing and the copy-6 scalar repair are the
  existing DESIGN repairs (`docs/DESIGN.md:448–451,1295–1300`); product `max{ℓ,3}` then detype +2 =
  `thm:ar` line 2085. The "typed" at `gt-10:2150` is indeed a typo for the detyped output.
- **⟨6⟩ anchored Repeat = ℓ+2.** `prop:anchoring` `gt-11:129`; the literal Marginal at `gt-11:94`
  omits z; the all-zero Factor mask at `gt-11:96` contradicts `enu:cl-space-sum` on any nonzero
  ambient — both repairs are correct and match `docs/DESIGN.md:1392–1396`; repetition keeps the
  level for any positive integer k(n) (`gt-11:268–292`); `gt-11:278` "ℓ-level" is a typo for ℓ′.
- **⟨7⟩ chain.** `fig:compress` (`gt-12:79–96`) passes 9 to Introspect; 9 → 5 → 7 → 9 by the laws
  above; `thm:compression` (`gt-12:26–30`) gives a 9-level output for every input pair.
- **⟨8⟩ tightness.** Reconstructed: at left graph input enc(t), t = (Alice, Point₁), the output
  coordinate (V_eB)_t equals b·[x_A = enc(t)] (`gt-06:276–286`) and the payload is b·F(x)
  (`def:detyped-CL`; Alice-role map = original map, `gt-09:52–58`; direct sum with Point₁,
  `gt-10:1960–1963`). Stage-1 and stage-2 exclusions and the one-coordinate-per-stage induction are
  valid (each written coordinate is affine on the slice once earlier factor inputs are fixed;
  `x_{j+1}x_i` is not). Lower bound h+2 for every h ≥ 1; brute force confirms on the reduced model.
- **⟨9⟩** correct (above). **⟨10⟩** correct (above), limited exactly as the file says.
- **Leaf inventory** matches the citations; every label lies in its cited range.

## Section D — Code finding (read-only)

None. `src/compress.jl:479` implements `max(ell + 2, 5)`, the paper's `thm:ar` law
(`gt-10:2085`). The wrong rule `max(7, ·)` exists only in prose at **`HANDOFF.md:71`** (FD5); it
should read `max(· + 2, 5)`. It never affected a computed value, since every evaluation is at ℓ = 5.

## Section E — Decision

**PROMOTE.** The restated C7 (level laws on presented samplers) is PROVED, conditional on applying
nits C7-r1-1, -2, -4, -5, -6, -7 to the proof file (wording only; no step changes). The original C7
text is retired: its "closed under Introspect, PCPCompose, ×" on *distributions* is refuted (REFUTED
row below), and its explanatory half ("low-degree PCPs fit because …", "an off-the-shelf PCPP does
not fit") is prose and **leaves the table**; only the explicit atom-mass separation (clause ix)
survives as a theorem.

**AUTHORIZED row (PROVED):**

| C7 | (Level laws of the paper's sampler transformations, on presented samplers) Let 𝒬_ℓ be the presented ℓ-level CL samplers of `def:sampler` (`gt-04-cl.tex:571–601`), levels being upper bounds (`rk:higher-level`; a level-0 zero map is promoted with the whole register as stage-1 factor). (i) **Product:** the independent direct sum of finitely many presented (typed) samplers over a common field on disjoint seed blocks is a presented sampler of level max_i ℓ_i and dimension Σ s_i whose law is the product; for typed samplers the type graph is the tensor product (`gt-10:1949–1955`), whose oriented edges are the pairs of oriented component edges. (ii) **Detyping:** a typed binary h-level sampler detypes to a binary (h+2)-level sampler. (iii) **Low-degree maps:** Point, ALine, DLine are 1-, 2-, 3-level (with `L^lnf_0 = I` for the zero direction, `def:line` admitting v = 0); the uniform-axis/diagonal statements of `lem:alnf`/`lem:dlnf` additionally need m ∣ q, which `def:pcpparams` guarantees for m′ but not for m (repair: C24). (iv) **Introspect** outputs a 5-level binary sampler for every input pair and ℓ (`thm:introspection`, `gt-08:784–801`; for an everywhere-defined sampler use `introparams(max{4,2^{λn}})`). (v) **AnswerReduce** outputs a typed max{ℓ,3}-level and a binary max{ℓ,3}+2 = max{ℓ+2,5}-level sampler (`thm:ar`, `gt-10:2085`, recomputed: oracularization max{ℓ,1} — `thm:oracle-completeness`'s "ℓ-level" is false at ℓ = 0 —, PCP 3, product, detype +2). The bound is attained: for every h ≥ 1, AnswerReduce of the h-level binary verifier with maps F_i(x) = x₁⋯x_i and an always-accepting decider has a left map needing ≥ h+2 stages in every CL presentation on its coordinate registers (no claim about other samplers with the same law); hence the law max(7,ℓ) (`HANDOFF.md:71`) is false for every ℓ ≥ 6, while `src/compress.jl:479` implements max(ℓ+2,5). (vi) **Anchored Repeat** outputs level ℓ+2 for every positive integer repetition count (`prop:anchoring`, `thm:repetition`; source repairs: z forwarded in the Marginal of `gt-11:94`, whole-register stage-1 Factor for the Anchor zero map instead of the all-zero mask of `gt-11:96`; `gt-11:278` "ℓ-level" reads ℓ+2). (vii) Hence `fig:compress` (`gt-12:79–96`) has presented levels 9 → 5 → 7 → 9. (viii) The stage maps act on presentations, not laws: (I,I) and (J,J) on F₂² (J the swap) have the same law but different answer-reduced laws. (ix) Every atom of an untyped CL law over F_q has mass 0 or q^{−r}; the explicit two-query PCPP for {x₀=x₁=x₂} on four bits (query x_i and p_{[i=3]}, i uniform) has proof-address atom 3/4, so its raw query pair has no untyped CL presentation under any injective address encoding or seed size (no claim about decoding, conditioning, or NW19's PCPP). CITED: `rk:higher-level`, `lem:cl-kth`, `lem:cl-concat`, `lem:cl-func-prod`, `lem:cl-dist-prod`, `lem:cl-downsize`, `lem:downsize-cl-dist`, `lem:downsize_sampler` (gt-04); `lem:downsize_typed_sampler`, `prop:simulating-graph`, `lem:detyping-verifiers` (gt-06); `lem:alnf`, `lem:dlnf`, `lem:delta-bound` (gt-07); `lem:intro-sampler-complexity`, `thm:introspection` (gt-08); `thm:oracle-completeness` for ℓ ≥ 1 (gt-09); `prop:exciting-padding-prop`, `prop:explicit-padded-succinct-deciders`, `thm:ar` (gt-10); `prop:anchoring`, `thm:repetition` (gt-11); `thm:compression` (gt-12). ASSUMED: inputs only. Description-level level arithmetic; no soundness, value or entanglement claim. The former "low-degree PCPs fit / off-the-shelf PCPP does not fit" prose is not a claim. | PROVED | — | `proofs/C7-cl-closure.md` | n/a | `verdicts/proof-C7-r1.md` (PASS-WITH-NITS C7-r1-1..7) |

**AUTHORIZED row (REFUTED)** — id to be assigned by the orchestrator (suggested `C7x`):

| C7x | (Former C7 closure clauses) (a) "PCPCompose (AnswerReduce) acts on CL question distributions": REFUTED — two samplers with the same law, (I,I) and (J,J) on F₂², give different answer-reduced laws. (b) "𝒬_ℓ is closed under PCPCompose" for a fixed ℓ ≥ 1: REFUTED — the h = ℓ instance of C7 (v) needs ≥ ℓ+2 stages. (c) The AnswerReduce level law max(7,ℓ) (`HANDOFF.md:71`): REFUTED for every ℓ ≥ 6 by the same instance; the paper (`gt-10:2085`) and the code (`src/compress.jl:479`) use max(ℓ+2,5), and C11's `max(7,5)` is that law at ℓ = 5. (d) `thm:oracle-completeness`'s "ℓ-level" (`gt-09:147–148`) at ℓ = 0: REFUTED (Oracle map Id ≠ 0); max{ℓ,1} holds. Closure of ⋃_ℓ 𝒬_ℓ under all three operations is true and is the level arithmetic of C7. | REFUTED | C7 | `proofs/C7-cl-closure.md` ⟨8⟩, ⟨9⟩, ⟨5⟩ | n/a | `verdicts/proof-C7-r1.md` |

**Conditions on promotion:** apply nits C7-r1-1, -2, -4, -5, -6, -7 to `proofs/C7-cl-closure.md`;
correct `HANDOFF.md:71` to `max(· + 2, 5)` (a factual correction, permitted by CLAUDE.md rule 2).

VERDICT: PASS-WITH-NITS(C7-r1-1, C7-r1-2, C7-r1-3, C7-r1-4, C7-r1-5, C7-r1-6, C7-r1-7)
