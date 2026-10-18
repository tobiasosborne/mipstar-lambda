# Brief 102 — REPORT: TB7 repair r2 + TB6 repair r5 against `verdicts/tb7-r2-pre.md` DEFECTS(P97-1…P97-7)

Two authors. **Part 1 (codex gpt-6-astra xhigh, battery session 2026-10-02, ~9.5 h, stopped at wind-up):** reds established on 78b2dce, production fixes written, tree left mid-edit (ParseError `src/compress/answer_reduce.jl:453`). Its narrative is kept in §"Part 1 worker narrative". **Part 2 (Claude Fable main thread, 2026-10-18, on mains, quiet machine, user directive "go for it, choose and contribute" — a one-session deviation from the 2026-10-01 roles rule that Fable only orchestrates):** finished the branch, found and fixed one registry-breaking defect the worker left, ran the full suite and the full registry, merged.

Nothing here changes a CLAIMS status. C14 stays TESTED (scoped, HOLD) and C15 stays CONJECTURE (HOLD) until brief 97 (sol critic) adjudicates.

## Per item

| item | status | where | red → green |
|---|---|---|---|
| **P97-1** runner credits an early-exit child that wrote the public tally channel | **DONE** | `test/mutations/run.jl:410` (private lexical completion channel: file + 128-bit token popped from ENV inside a `let`, never a `Main` global), `:351` (epilogue writes `token\nrecord` AFTER the real root outcome), `:433` (`completed` = both channels agree), `:380` (`test_tally` returns `nothing` unless completed), `:386` (exit code must be 0 iff fail+error = 0). Permanent process self-test `test/mutations/runner_process_selftest.jl` (the verdict's exact stolen-channel child); in-process self-test rows `test/mutations/runner_selftest.jl:50-55`; registered non-credit probe `PROBE P97-1-stolen-channel` (`test/mutations/runner_probes.jl:12`) with the new `runner_channel` rung (`run.jl:312`) and a `_shadow_repository!` that rebuilds every ancestor directory so a nested `test/mutations/*` probe is never written through a symlink into the working tree (`run.jl:458-473`). | runner_probe red on 78b2dce: child exit 19, actual 1/0/0, credited KILLED (verdict). Green: `runner_process_selftest.jl` 3/3 (`P97-1 child exit=19 actual=1/0/0 claimed=nothing killed=0`); `runner_selftest.jl` 14/14 (was 10/10). |
| **P97-2** certificate binding misses mutable facts; survives `_relocate`/`unbound`; emptied FAIL audit reads PASS | **DONE** | `src/certificates.jl:42` `_fact_seal` (SHA-256 over a generic value walk: Expr args, arrays, dicts, struct fields, cycles by reference; functions/types opaque), `:90` `BoundReplay` carries `fact_seal` + per-child `(grade, rule, seal)`, `:145`/`:150` refuse `facts_mutated` / `child_mutated`; `FactReplay` (`:86`) lets a replay re-derive from the sealed facts and required children (`IntroGap`, `IntroGapFloor` `src/compress/compress7.jl:489,502`; `AnswerReduceStepsAgreement` `src/compress/answer_reduce.jl:445`; `ToyContractAudit` `src/policy/policy.jl:176`). `_relocate` replays the original node's own validation (`src/ir/programs.jl:584`); `unbound` is now identity (`certificates.jl:113`) and the three constructor rebuilds use `_reconstruction_replay` (`:118`; `src/compress.jl`, `transformations.jl`, `pauli_sampler.jl`). | 6 certificate reds (12 pass / 6 fail on 78b2dce) → all pass in `test/tb7_review_regressions.jl` (`P97-2` testset). Census retained: 317 nodes = 34/133/70/62/18, 132 CHECKED replays pass locally, the one designed `ToyContractAudit` refusal, 0 of 133 forged copies pass. |
| **P97-3** even-parity `_in_V` survives both TB6b targets | **DONE** | Mutant `TB6 M6-in-V-even-parity` (`test/mutations/tb6_introspect.jl:328`) → target `tb6b_tail_parity` (`test/tb6b_introspect.jl:1182`): e7+e8 on an `Introspect_bob` self-loop through `parse_intro_answer`, typed and valid-detyped decisions, membership trace. | Verdict's two-bit red 0/4 under parity; clean 4/4 (`MUTATION_EXPECTED_RULE tail_parity rejected=true fired=[:membership]`). Registry: see below. |
| **P97-4** `P_pcp_encodes_D1 = PASS` from replaceable headers | **DONE (conservative option)** | Header checks refute only: mismatch → `FAIL`, matching headers → `NOT_EVALUABLE` (`src/compress/answer_reduce.jl:367`, display text `:368`). No positive content authentication was built; DESIGN §12.4 row 9 says so (`docs/DESIGN.md:1887`). Mutant `TB7 M7-pcp-header-positive` (`test/mutations/tb7_compress.jl:5`) restores the old PASS; `M7-pcp-content` re-anchored to the new line. | semantic_probe content red 0/1 → `P97-4` testset green (`status != "PASS"` on the spoofed fixture with `instance_is_D1 && width_ok`). Default TB7 row 9 is unchanged (`FAIL`, `tb7_compress.jl:140`). |
| **P97-5** pair fallback: checker/report use the original sampler | **DONE** | `src/introspect/intro_decider.jl:552` (`s_N` from the EFFECTIVE pair's sampler when `fixed_width`); `src/compress/compress7.jl:247-250, 259-264` (report rows 1/3/5 from the effective pair, original `s(N)` and `fits` printed separately; "no introspection predicate executes" only when the census is 0). Mutants `M7-fallback-replay-original`, `M7-fallback-report-original` (`tb7_compress.jl:8,11`). DESIGN `docs/DESIGN.md:1871`. | The verdict's `fallback_red_NOT_RUN.jl` is now `P97-5` testset: straddling input `Dimension(V.sampler,4)=9`, embedded `TRIVIAL_SAMPLER_TERM`, equal-answer `Sample_bob` self-loop ACCEPTS, CHECKED `IntroDecider` replay passes; report rows 1 FAIL / 3 PASS / 5 PASS on the fallback. Primary input retains 0/164 dispatch (0/86 Pauli). |
| **P97-6** ms rounding before the ratio gate | **DONE** | TB5/TB6a/TB6b capture raw seconds (`test/tb5_repeat.jl:71,801`; `tb6a_audit.jl:162,242`; `tb6b_introspect.jl:93,635,754`); only displays round (Part 2 added `round(…; digits=3)` to the six print/testset-name sites so DESIGN's "only displays round" is literally true). Synthetic sub-ms boundary test `P97-6` evaluates the actual capture expressions at `e=(K+1)c+1e-6` with `c=1e-5` for the six sites (no measured timing). The three gate-body-inflated mutants re-anchored to the raw lines. | 12 rounding reds → green. |
| **P97-7** `ndigits(2)` radix | **DONE** | `docs/DESIGN.md:2060` `ndigits(2; base=2)`. | — |
| 8. DESIGN §12–§13 | **DONE** | `docs/DESIGN.md:1871,1873` (effective pair; seals), `:1887` (row 9), `:1998` (raw ratio), `:2060-2065` (46 registered TB6 mutants; P97-1/P97-3 scope notes). | — |

**Part 2 fixes beyond finishing the edit (continued below in "Registry findings").** (a) `answer_reduce.jl:453` had one extra `)`. (b) **`M7-replay-unbound` would have aborted the registry:** its anchor `binding = _replay_binding(node)\n passed(binding) || return binding\n` now occurs twice in `certificates.jl` (also inside `(b::BoundReplay)(term)`), and `isolated_mutant` calls `error(...)` on `occurrences != 1` (`run.jl:481-482`). Re-anchored to the `_verify_own` site by appending `result = try\n` (`test/mutations/tb7_compress.jl:73-77`). A static pass over all 256 registered mutants and probes (scratch `anchor_check.jl`: include the runner's definitions, count each `before` in its source) reports `bad_anchors=0`. (c) Display rounding (P97-6 row).

## Registry findings (Part 2)

The first full registry on the finished branch (`MUTATION_JOBS=4`, 2889 s) scored **250/252 killed, 105/105 baselines ok, 4/4 probes refused, exit 1**. The two uncredited mutants were test-side weaknesses exposed by the brief 102 repairs themselves:

- **`M7-audit-eligible-unevaluable` SURVIVED (18/0/0).** `(f2)` only asserted `!passed(audit.replay(...))`; the new `ToyContractAudit` `FactReplay` re-derives `pending` from the sealed predicates with the clean rule, so it refuses even when the constructor's `failed` list (the mutated line) is empty, while the node's `failed` fact and display then LIE ("every production premise is discharged"). Fix: `(f2)` now asserts the facts for each non-PASS status (`facts.failed == [name]`, display says `theorem contracts NOT invoked` and names `name = STATUS`) and the empty list / `may be invoked` display for the all-PASS audit (`test/tb7_compress.jl:288-300`). Re-run: **KILLED (25/6/0)**.
- **`M7-embedding-guard-dropped` KILLED-BY-ERROR (0/0/1, not credited).** Without `Q >= s` the Pauli pairs dispatch on the census's 3-bit schematic answers and `_V` throws a `BoundsError` INSIDE production `intro_dispatch_census` (called by `tb7_predicate_report`, so `compress` itself threw and the test never reached an assertion). The census caught only `ArgumentError`. Fix: the census counts a dispatched test that throws `ArgumentError` or `BoundsError` as `:dispatched_then_threw` (`src/introspect/intro_decider.jl:620-627`), and the `(f3)` loop does the same (`test/tb7_compress.jl:383-394`), so the mutant now fails `dispatched == 0` and the row-5 text. Re-run: **KILLED (76/92/0)**.

Both re-runs: `MUTATION_FILTER='M7-audit-eligible-unevaluable|M7-embedding-guard-dropped' MUTATION_JOBS=2` → `killed=2/2 baselines ok=2/2`, exit 0.

## TB7b — the dispatching regime (Part 2, session 10; beyond the brief)

The pre-verdict's T7-6 point (zero introspection dispatch at TB7) is a property of the tuple `(2,1,1)`, not of the construction. `TB7B_TOY_POLICY` (`src/policy/policy.jl`) is TB7 with the TB6b-M Pauli tuple `(8,2,1)`: `Q_I = 12 >= s_0 = 9`. New rung file `test/tb7b_live_dispatch.jl` (included from `runtests.jl` after TB7; runner rung `tb7b_`; ungated), DESIGN §12.5 "TB7b" and §13.3 pointer. Measured (standalone, 61 s; compress 26-30 s):

| what | TB7 `(2,1,1)` | TB7b `(8,2,1)` |
|---|---|---|
| dimensions `s_1 -> s_2 -> anchored -> final` | 206 → 840 → 848 → 1696 | 227 → 861 → 869 → 1738 |
| `intro_dispatch_census` inside Compress | 0/164 (0/86 Pauli) | **164/164 (86/86 Pauli)** |
| predicate rows 3, 5 | FAIL(Q_I<s_0), VACUOUS(Q_I<s_0) | **PASS, PASS** (7 PASS / 6 undischarged; audit still refuses) |
| honest stabilizer transcripts (DESIGN 11.5, copy decider) | none representable | 164/164 typed, 164/164 detyped (embedded decider), 128/128 seeded |
| fired tests | — | pauli 86, consistency 50, hiding_same 32, game 2, hiding_read/intro/pauli 4, sampling_intro/pauli 4; `:membership` 0 |
| first-bit-of-B corruption | — | rejected 113/164; the 51 accepting pairs are exactly Constraint/Variable + PointW/Variable (guards 7-8 need `gamma_pauli = 1`), Pair pairs, Hide_1/Pauli_X, Hide_1/Hide_2 (guard does not read that bit) |
| tree | 317 = 34/133/70/62/18, one designed refusal | same shape, same single refusal |

Mutants `M7b-pauli-verdict-dropped` and `M7b-consistency-dropped` (target `tb7b_corrupt`, evidence `pauli_edges_rejected=false` / `selfloops_rejected=false`): both **KILLED** (0 pass / 3 fail each; filtered registry `killed=2/2 baselines ok=1/1`, exit 0). Unchanged by TB7b: `enu:ar-game` NOT_EXECUTED, `P_pcp_encodes_D1` FAIL, canonical `introparams`/`M_I >= R` FAIL, toy repetitions; dispatch counts record reached predicates, not soundness. **No claim row is proposed**; this is evidence for brief 97 to weigh (C15's refuted clause is refuted FOR TB7 and true in a stronger form at TB7b: Pauli AND non-Pauli predicates execute).

## Runs (Part 2; all from the repo root on the branch, Julia 1.12.5, load < 0.5 at start, no other Julia)

| command | exit | result |
|---|---:|---|
| `julia --project=. -e 'using MIPStarLambda'` | 0 | precompiles after the paren fix (83 s) |
| `TB7_TARGET=tb7_review julia --project=. test/tb7_compress.jl` | 0 | 60 pass / 0 fail / 0 error (56 s) |
| `TB6B_TARGET=tb6b_tail_parity julia --project=. test/tb6b_introspect.jl` | 0 | 4/0/0; `tail_parity rejected=true fired=[:membership]` |
| `julia --project=. test/mutations/runner_process_selftest.jl` | 0 | 14/14 in-process rows + 3/3 process rows; stolen-channel child exit 19 → `claimed=nothing killed=0` |
| `nice -n 19 julia --project=. <scratch>/anchor_check.jl` | 0 | 256 mutants+probes, `bad_anchors=0` |
| `julia --project=. test/runtests.jl` (pre-rounding-edit tree; display edits only afterwards) | 0 | **18273 pass / 0 fail / 0 error / 1 broken / 18274 total**, 3 m 30 s; TB0 ratio 42.0 < 100 (wall 16.2 s), TB4 23.2 < 38, tb5_* 0.93/1.36/2.29, tb6a 6.77 < 18, tb6b_E 17.08 < 33, tb6b_M 5.91 < 21, combined 22.98 < 54, **tb7_total 158.61 < 198** (61.0 s; kernel 0.3845 s) |
| `MUTATION_JOBS=4 MUTATION_VERBOSE=1 julia --project=. test/mutations/run.jl` (branch tree before the two test repairs) | 1 | killed=250/252, baselines ok=105/105, probes refused=4/4, 2889 s (see "Registry findings") |
| `TB7_TARGET=tb7_policy_red` / `TB7_TARGET=tb7_intro_dispatch julia --project=. test/tb7_compress.jl` (repaired) | 0 / 0 | 31/31 (62 s) / 168/168 (52 s) |
| `MUTATION_FILTER='M7-audit-eligible-unevaluable\|M7-embedding-guard-dropped' MUTATION_JOBS=2 julia --project=. test/mutations/run.jl` | 0 | killed=2/2, baselines ok=2/2 |
| `julia --project=. test/tb7b_live_dispatch.jl` | 0 | 23/23, 61 s |
| `MUTATION_FILTER='M7b-pauli-verdict-dropped\|M7b-consistency-dropped' MUTATION_JOBS=2 julia --project=. test/mutations/run.jl` | 0 | killed=2/2, baselines ok=1/1 (0/3/0 each) |
| `julia --project=. test/runtests.jl` (final tree) | 0 | **18309 pass / 0 fail / 0 error / 1 broken / 18310 total**, 4 m 02 s; TB0 ratio 39.9 < 100 (wall 17.5 s), tb7_total 149.4 < 198 (65.7 s), every other gate green; TB7b 12.3 s in-suite (ungated; 61 s standalone, the difference is TB7's warm compilation) |
| `MUTATION_JOBS=4 MUTATION_VERBOSE=1 julia --project=. test/mutations/run.jl` (final tree) | 1 | killed=253/254, baselines ok=105/106, probes refused=4/4, 3059 s. The one miss is `M7-gate-body-inflated` **UNATTRIBUTABLE**: the UNMUTATED `tb7_gate` baseline failed its own ratio gate (199.11 vs K = 198 under four workers). Isolated re-run (`MUTATION_FILTER=M7-gate-body-inflated MUTATION_JOBS=1`): baseline ratio **198.24** vs 198 (77.3 s, kernel 0.39 s), still unattributable. Not a code defect; see "Gate note". |

Expected-count change vs brief 93: 18209 → 18273 (+60 `tb7_review`, +4 `tb6b_tail_parity`) → 18309 (+13 `(f2)` fact assertions, +23 TB7b). Registry inventory: 254 real mutants (248 + `M6-in-V-even-parity`, `M7-pcp-header-positive`, `M7-fallback-replay-original`, `M7-fallback-report-original`, `M7b-pauli-verdict-dropped`, `M7b-consistency-dropped`), 4 probes (3 + `P97-1-stolen-channel`), baselines 105 on the first run (+ `tb7b_corrupt` on the final one).

**Timing note for brief 97 (superseded by "Gate note" below).** `tb7_total` is now 61–66 s in-suite on this box versus 51.4 s quiet recorded; the TB7 file gained an independent `compress(...)` construction inside `tb7_review_regressions.jl` (deliberately not the cached `tb7_C()`, since the P97-2 checks mutate and restore facts in place) plus SHA-256 sealing of every CHECKED node's facts at construction and at each binding check. K = 198 holds with ratio 158.6; no K was changed. If the critic prefers headroom, the review file can reuse `tb7_C()` (its `finally` blocks restore every mutation).

## Gate note (for brief 97): `tb7_total` is marginal on this device

Measurements of the UNMUTATED `tb7_gate` target (the whole TB7 file, K = 198 set from a cloud container's quiet ratio 65.9 × 3):

| context | body s | kernel s | ratio |
|---|---:|---:|---:|
| in-suite, quiet (final suite) | 65.7 | 0.440 | 149.4 |
| standalone baseline, first 4-way registry | 70.0 | 0.529 | 132.4 |
| standalone baseline, final 4-way registry | 149.4 | 0.750 | **199.1** |
| standalone baseline, alone on the quiet box | 77.3 | 0.390 | **198.2** |

The kernel on this box runs 0.39–0.53 s quiet (reference 0.48, cloud 0.78) while the TB7 body, dominated by a `compress` build and now a second one inside `tb7_review_regressions.jl` plus SHA-256 sealing, does not shrink in proportion, so the standalone ratio sits at K. This is the TB0 situation of 2026-09-27 (K raised 50 → 100 on this device, "pending adjudication"). Brief 102's rule forbade K changes, so none was made; the registry therefore exits 1 on this box until a critic either re-sets K from a quiet standalone measurement here (the brief 80 D2 rule gives K = ceil(3 × 198) if that ratio is taken as quiet, which it should not be — the body includes compilation that the in-suite run amortises) or the review target is changed to reuse the cached `tb7_C()` (its `finally` blocks restore every in-place mutation), which removes one `compress` build (~25–30 s) from the standalone body. The mutant's own ratio was 199.04–199.06 in every run (the designed K + 1 inflation), so the witness is intact.

## What remains for brief 97 (sol critic, TB7 r2 + TB6 r5)

The `tb7_total` K decision above (the registry does not exit 0 on this device until it is taken). Then everything in `verdicts/tb7-r2-pre.md` §"For brief 97": adjudicate the proposed C14/C15 rows (complete rows, not ellipses; the primary-input status vector `[PASS,PASS,FAIL,FAIL,VACUOUS,PASS,NOT_EVALUABLE,FAIL,FAIL,NOT_EXECUTED,PASS,FAIL,PASS]`), the worker's two brief-93 caveats, and this report's P97-4 choice (refute-only, NOT_EVALUABLE on match). Nothing is authorized by this report.

## Disagreements with the pre-verdict

None on substance. One scoping remark already in DESIGN `:2063`: the completion channel defeats the demonstrated cooperative-process attack (a test writing `Main.MUTANT_DRIVER_CHANNEL` and exiting), not an arbitrary hostile child — on Linux the popped token is still readable from `/proc/self/environ`. That is the stated boundary, not a security claim.

## Part 1 worker narrative (codex astra, verbatim from its log)

- I'll read the review and checkpoint report, turn the reproducers into permanent tests, and establish the reds before changing production code. I'll stay within the assigned lane and use at most 10 targeted Julia processes.
- The review identifies two integrity gaps: a child can forge the runner's result file before exiting, and certificate bindings retain mutable facts. I'll also take the conservative PCP option: matching headers will yield `NOT_EVALUABLE`; a demonstrated mismatch will still yield `FAIL`.
- I've checked the relevant source passages. Membership requires every tail coordinate to be zero, and the size rule replaces both machines when the maximum description length exceeds λ. I'll group the related certificate, PCP and fallback regressions into one targeted test file to conserve Julia starts.
- The runner reproducer is red on the checkpoint: the child's actual assertions are 1 pass / 0 fail / 0 errors, but its forged record earns kill credit. The permanent regression reports 2 pass / 1 fail. The other new regressions are running against the unchanged production code now.
- The combined regression is red: 29 pass / 23 fail / 0 errors. That includes all six certificate attacks, the PCP header forgery, four fallback replay/report failures, and twelve rounding failures. I'm now adding immutable fact seals, preserving validation through reconstruction, and separating effective-pair checks from original-input hypotheses.
