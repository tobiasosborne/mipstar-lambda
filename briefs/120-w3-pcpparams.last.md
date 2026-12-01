# Brief 120 — C24 result

[The proof](../proofs/C24-pcpparams-repaired.md) quotes the complete source
definition and proves the following statements for positive input parameters.

- **Original algebraic soundness, including the conservative predicate.** The direct
  two-test bound holds at every C5 presentation. For the paper's displayed
  predicate, the index format gives $m\ge16$ and $m\ge2\ell_0+1$.
  Both padded answer blocks have $m-\ell_0$ individually influential high
  bits. Fan-in two therefore gives $s\ge m$. Consequently the conservative
  ratio is at most $70/s^2<1/2$ with unrestricted fan-out (steps 1–2).
- **Literal padding signs contradict the encoded blank.** Step 2.4 uses
  zero-based indices and the positive-literal sign convention to show
  `gt-10:1054–1057,1169–1172` force a tail of repeated `01`. The
  semantic contract requires `10`. This refutes completeness for every
  literal layout on an accepting input, and a bounded-fan-out layout
  gives a probability-one proof decoding to invalid tails. The paper
  tuple still forces *clause satisfaction*. Correcting both pairs of
  parity branches restores the decider iff by a proof from the earlier
  succinct-3SAT theorem. C5's invocation of the stated padded-decider
  theorem must be distinguished from applying it to these literal branches.
- **Even with correct signs, uniform completeness across layouts is false.** Step 3
  gives one uniform gate generator realizing the same padded clause predicate.
  For an accepting decider, $\gamma=1$, and increasing $T$, repeat its
  output in $J=5m+5+s_0$ binary self-AND gates and OR the results. The
  old output wire has arithmetic degree at least $4J$ while the least
  admissible exponent is $O(\log J)$. The formula identity fails for every
  low-degree proof. The source specifies no unique gate layout whose
  fan-out could be read off at `gt-10:1036–1075,1151–1173,1225–1247`.
- **Repair and costs.** Steps 4–6 enforce the blank suffix, pad both
  dimensions to powers of two, and realize copies by two NOTs with at most
  three times the pruned gate count. The honest individual degree is at
  most seven. For dimension $N$, the explicit odd exponent
  $K=2(\gamma+8+\lceil3a'/b'\rceil)\log_2N+1$ satisfies all four source
  constraints and the conservative test. Step 6 gives exact table and PCP
  view lengths and polynomial sampler, decider and verifier bounds. Its
  relative variant uses $N=16m'_{\rm paper}$, field size at most
  $q_{\rm paper}^{21}$ and at most 336 times the PCP query/answer lengths.
- **CITED leaves.** The padded generator and its semantic iff
  (`gt-10:981–1006,1225–1247,1592–1615`); the earlier succinct-3SAT
  theorem for the corrected construction (`gt-10:236–272`); Schwartz–Zippel
  (`gt-03:856–864`); universal low-degree constants
  (`gt-07:413–440; gt-10:1402–1403`); uniform field arithmetic
  (`gt-03:684–711`); low-degree component costs (`gt-07:477–489`);
  oracularized routine costs for the composite substitution
  (`gt-10:2152–2186`). **ASSUMED leaves** are the input restrictions,
  C5's specified gate/arithmetization model, accepting prefixes for
  completeness, and fixed low-degree tables and acceptance at a uniform
  point for soundness. Copy cost and dimension comparability are proved.
- **Limits and deltas.** Source polynomial coefficients are unspecified at
  `gt-10:1237–1246`; step 4 gives their dependencies and explicit changes.
  At `gt-10:1419–1422`, writing literal binary $q$ cannot take time
  polynomial in $\log\gamma$; step 6.3 gives the compact exponent version.
  At `gt-10:2156–2162`, removing $Q$ from the sampler overhead is not a
  uniform polynomial substitution for variable $\mu$. At
  `gt-10:1812–1823,2085–2092`, replacing $\log T$ by a polynomial in
  $(\lambda n)^\mu$ also needs $\lambda n\ge2$ or a separate treatment
  of $\lambda n=1$. These are downstream of the fully quantified classical
  PCP result. Step 6.1 bounds the low-degree prefactor; the quantum
  strategy and final error transfer in `gt-10:2077–2116,2952–2999` are
  outside the C24 claim.

## Nits applied (r1)

- **C24-r1-1** — Step 2.4, line 208. The empty-prefix decoding contains a blank followed by a one, which violates item 4(a) for every prefix length.
- **C24-r1-2** — Leaf inventory, line 552. The cited imports are the succinct-3SAT iff and bounds, the subcircuit and padding costs, and the padded shape. Steps 2.4 and 4.1 establish the corrected padding iff, and step 2.4 refutes the literal one.
- **C24-r1-3** — Step 3, line 263. The wrapper permits repeated pins. Complementary pairs of distinct-input AND gates preserve its Boolean output and give wire degree at least $2J$.
- **C24-r1-4** — Step 1, line 111. Total and coordinate degree recursions for $E(p,w)$ justify the bounds $6s+1$ and $H\le4s+3$.
- **C24-r1-5** — Delta from C5 and the source, line 577. Item 2(d) guarantees $m'\mid q$. The sampler also needs $m\mid q$, which the amended width ensures.
