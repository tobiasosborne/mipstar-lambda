# Brief 108 handoff

For every fixed low-degree PCP proof of the required block shape, acceptance
above $1/2$ implies the five Boolean decodings satisfy the clause formula.
At the paper's exact parameter tuple, acceptance at $1/2$ also suffices.
The first two decodings give the padded encodings of prefixes of length at
most $T$ on which the specified decider halts and accepts within $T$.
The proof and all degree estimates are in `proofs/C5-ld-soundness.md`.

**Deltas.**

- The output-conjoined Tseitin tree implements accepting extensions. The
  proof corrects $F(x,s)$ to $F(x,w)$, uses the formula's actual arity in
  the generic arithmetization, and corrects the zero identity's domain at
  source line 1712 to $m'$. Occurrences count consuming pins, including
  repeats. They bound formal degree for every circuit. The two-gate
  coefficient calculation gives degree four over the PCP field.
- With actual degree $h$ or its occurrence bound $H$, the conservative
  bounds are $(h+5d)m'/q$ and $(2+d)m'/q$, with $H$ substitutable for $h$.
  Each must bound only its own false identity. Acceptance is their
  conjunction, so one does not add those coarse fractions. A separate
  union bound *does* preserve item 2(b) at unbounded fan-out. The formula
  has at most $6s+1$ variable leaves and each index polynomial has total
  degree at most $md$. The two total-degree budgets
  $\max(dm',6s+1+5md)$ and $dm'+2$ sum to at most $(2+5d)m'$.
  This proves soundness at the source $q$ without the project's extra
  predicate. Decoding only needs to preserve an entry that equals a
  Boolean clause sign.
- The proof derives the Boolean-ideal division, zero-remainder criterion
  and coordinatewise quotient bounds for all inputs. $d\ge h+1$ suffices
  for the honest construction, replacing the source's bound three.
  $d\ge8$ is a uniform sufficient choice given $H\le7$. The twofold
  circuit-size estimate holds after pruning with one unit-cost unary
  gate per copy, before padding. A pruned output even gives $H\le6$
  after fan-out reduction. Two NOTs per copy give a threefold gate
  bound in the concrete gate basis.
- Item 2(b) retains its literal $2$ and the project's `SOURCE_REPAIR(C8)`
  tag. It does not by itself imply `P_formula_structural`. For
  $m'\le Ks$, item 2(a) implies that predicate for $s\ge2$ and $s>44K$.
  For $H\le7$, item 2(c) gives another sufficient large-$s$ condition
  without that dimension assumption. TB0-small FAIL ($72$) and TB0-sampled
  PASS ($976/2048$) are recorded checker outcomes with known inputs.
  The proof neither executes the checker nor identifies the sampled $k$
  as the least odd exponent satisfying every paper obligation.

**Leaves and limits.** CITED mathematical leaves are Schwartz–Zippel
(`gt-03-prelim.tex:856–864`) and padded succinct-description faithfulness
(`gt-10-answer-reduction.tex:981–1006,1225–1247,1592–1615`).
The universal parameter constants are as cited at
`gt-10-answer-reduction.tex:1396–1417`. ASSUMED premises are the specified
gate tree, well-formed fixed low-degree tables, uniform query and acceptance
threshold, and the degree-to-field inequalities for the general-field
version. Honest construction assumes a satisfying assignment. The copy
bound assumes primitive unit-cost copies. The two optional structural
parameter estimates assume their stated dimension or occurrence bound
and size threshold. C2 and C8's tested instances are not leaves.
Low-degree enforcement and quantum lifting remain CITED
(`gt-07-ldt.tex:413–440`, `gt-10-answer-reduction.tex:2077–2116,2318ff.`).
No twofold normalization in the implemented gate basis at an unchanged
padded tuple is established. The proof claims neither numeric values for
the unknown universal constants nor a promotion of the claims table.

## Nits applied (r1)

- C5-r1-1 — Definitions and leaf inventory for ⟨1⟩1.1–1.3 specify the output-gate hypothesis, signed-pin literal, gate types and gate-count source.
- C5-r1-2 — Field definition and cited leaf for ⟨1⟩6.1 attribute the strict constants to the PCP parameters and identify the weaker bounds sufficient for that step.
- C5-r1-3 — The statement names both sufficient pairs from ⟨1⟩2.1 and ⟨1⟩2.2.
- C5-r1-4 — Delta item 4 records the scope of ⟨1⟩6.1 and explains why ⟨1⟩2.5 suffices for soundness at the paper tuple.
- C5-r1-5 — The closing sentence of ⟨1⟩4.3 gives the scope of the honest-degree corollary at unbounded fan-out.
