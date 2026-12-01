# Brief 107 handoff — C16

The proof in `proofs/C16-l-semantics.md` derives a unique finite-fuel outcome in each fixed realization of the §8 CEK contexts, exact replay of a completed value/error run after any natural fuel increase, and equality of direct and external outcomes at budgets $f$ and $f+h$. For a direct completion costing $c$, the external cost is $h+c$, with $h=3+|d|+|\mathrm{enc}(u)|$ in the analytic bit codec. The source specialization proof gives uniqueness, capture freedom, preservation of sort and the exact deletion/insertion identity.

## Deltas and gaps

- `run` covers closed raw terms. The two call interfaces take closed **function** syntax and matching literal arguments. External evaluation additionally requires an encoding that recovers those literals. A runtime closure has no project byte encoding.
- §8 gives contractions and a context discipline, with parts of the concrete transition table omitted. Amendments A–B fix the continuation/heap representation, total raw formation checks and their errors, linked self lookup, fuel-expression charges and delimiter accounting. The displayed If contractions take two value branches. The ordinary guard-only rule needed for the downstream machine loop is a different schedule. The four conclusions hold for either fixed schedule. The source does not determine one exact concrete trace under both schedules or one cost for the auxiliary exponentiation step.
- Exact replay counts paid units, which can differ from the number of multicharge transitions. Timeout correspondence includes exhaustion of an inner budget with ambient fuel left. The residual balance on refusal of an unaffordable atomic charge is unspecified.
- The external wrapper stipulates its scan charge and direct entry state. The 3 pays for the tag check, installation and removal. Internal Quote costs one and internal Eval has its own operand evaluation and two delimiter units. No independently derived bit-time bound for decoding is claimed.
- Closure and substitution refer to **free** sites. A bound self site can survive in a closed Fix. Sort preservation presupposes a sorted template. If affineness counts tags globally, combining closed Fix replacements can duplicate the bound name `self_code`. The output then requires the global multiplicity check to qualify as affine, although its bit identity and capture freedom still hold. Repeated free holes require sums over occurrences. Equation (8.4) follows by discarding the deleted lengths. The specialization charge is a semantic tariff for the contraction, not a separate implementation-time result.
- The TB3/TB4 caveats at `claims/CLAIMS.md:26` remain applicable, including TB3's byte units, folded navigation, $c_Y=3$ and full internal Eval charge, and TB4's host substitution at the two `lambda` sites.

## Leaves

**CITED.** In `docs/analytic/parts/part2a.tex`, lines 35–43 and 963–970 give the bit-tuple format, 370–430 the grammar, binding, contracts and sorts, 432–478 the codec and closure distinction, 578–698 the machine and tariffs, 777–825 the external wrapper, and 828–871 the source splice and its size sketch. Lines 920–929, 937–942 and 1401–1407 identify the downstream branch and self-link readings. The paired-ledger figure is `docs/analytic/figs/fig-eval-delimiter.tex:9–23`. Complementary project definitions are `docs/DESIGN.md:22–51,63–80` and `docs/definitions.md:154–157,164`. The implementation scope is recorded at `docs/DESIGN.md:53–80` and `claims/CLAIMS.md:26`.

**ASSUMED.** The operational choices in A–B complete the omitted rules. Non-bit-string inputs to the external equation require a round-tripping literal codec. The splice hypotheses are a sorted template, exact coverage, closed sort-correct fillings and affine free occurrences, with the additional occurrence check only for globally affine output. No paper theorem, implementation test or reviewer verdict is used to discharge a mathematical step.

## Nits applied (r1)

- **C16-r1-1** — The Statement opening names Amendments A–C and quantifies the conclusions over every admitted choice of If schedule, auxiliary fuel charge and delimiter accounting. It states A's charges for an open Fix body and a linked self lookup.
- **C16-r1-2** — Statement (1) defines well-formed states by reachability from the empty-stack, empty-heap initial configuration. Step ⟨1⟩1 uses that domain, and its ⟨2⟩1 records preservation of the operand, frame and delimiter invariants.
- **C16-r1-3** — Step ⟨1⟩3.1 states that every canonical serialization passes the single format tag check, including serialization of ill-sorted closed raw function syntax. Step ⟨1⟩3.2 attributes only the total scan charge and its constant 3 to §8:782–789.
- **C16-r1-4** — Statement (1), Statement (3) and “Scope and inputs” specify finite literal tuples for raw calls. Matching applies when a function sort is declared. The external call also requires a round-tripping encoding.
- **C16-r1-5** — The Fix row of ⟨1⟩1 and its ⟨2⟩1 place a formed Fix in control directly in return mode. The return costs one unit.
- **C16-r1-6** — Amendment C quotes the closure definitions in DESIGN.md:47 and definitions.md:155, explains the conflict with Fix binding in DESIGN.md:51 and §8:424–428, and records the one-Fix limit on templates under literal global affineness.
