# Brief 108 — PROVER: claim C5 (soundness of the low-degree PCP against low-degree proofs)

You are the prover for claim **C5** of `claims/CLAIMS.md` in the repository
`/home/tobias/Projects/mipstar-lambda`. Read `briefs/106-proof-campaign-common.md` FIRST: it
holds the sources of authority, the hard limits (no test suite, no package load, no git), and
the exact contents required of a proof file. Then read `CLAUDE.md` and the C5 row of
`claims/CLAIMS.md` in full, and the rows C2 and C8 it depends on.

## Your deliverables (your lane; edit nothing else)

1. `proofs/C5-ld-soundness.md` — the complete proof, in the format of brief 106.
2. `briefs/108-c5-prover.last.md` — a short report: final statement proved, every delta against
   the sketch, every leaf CITED/ASSUMED, and anything you could not prove (with the precise
   gap). Keep it factual; do not grade your own confidence.

## Read

- `docs/DESIGN.md` §4 (from line 724: §4.1 soundness assuming low-degree proofs, §4.2, §4.3
  the Schwartz–Zippel step) and §1.3–§1.4 (polynomial sort, zero-on-subcube certificate,
  lines 240–368).
- `docs/analytic/parts/part2b.tex` §11.4–§11.5 (Tseitin and arithmetization, the
  occurrence-vector discrepancy, lines 281–397) and §12 (from line 398; "The four soundness
  layers" at 546).
- `docs/findings.md` F1 and F2 (the project's finding: the Tseitin arithmetization does not
  have individual degree 2).
- Ground truth: Schwartz–Zippel `gt-03-prelim.tex:856` and the low-degree encoding section
  around it; in `gt-10-answer-reduction.tex`: `def:tseitin`, `def:formula-arithmetization`,
  `prop:tseitin-arith-degree`, succinct 5SAT, `prop:zero-basis` (1281), `def:pcp-proof`,
  `def:pcpparams`, `thm:pcp-decider` (1455), `fig:pcpverifier` (1585).
  `ground-truth/nw19/nw19-tseitin-arith.tex` for NW19 Def 3.27/3.28.

## The task

Prove the soundness layer of the low-degree PCP against proofs `Pi` all of whose
polynomials have individual degree at most `d`: if such a `Pi` is accepted by `fig:pcpverifier`
with probability greater than 1/2, then the formula is satisfiable (or whatever the exact
conclusion of `thm:pcp-decider`'s soundness half is — quote it). The project's finding F1 says
the paper's constant `2+5d` in the formula Schwartz–Zippel bound must become `deg_F+5d`, with
`deg_F` the maximum individual degree of `F_arith`; the row also claims a zero-test bound
`(2+d)m'/q`, `deg_F <= 2 fanout_max + 3 <= 7` with copy gates enforcing `fanout_max <= 2` at
most doubling circuit size, and `d >= deg_F+1` (hence `d >= 8`) suffices. Find the exact true
statement and prove it, with every degree bound derived. In particular:

- C5 depends on C2 and C8, which are only TESTED on explicit instances. A proof cannot rest on
  a tested instance. Whatever C5 needs from them (e.g. `deg_v(F_arith) <= occ_v` for an
  arithmetization along the formula tree, the occurrence counts `2 fanout(v)` and
  `2+2 fanout(w_i)+[i=out]`, the zero-basis decomposition `c_0 = sum_i c_i zero(z_i)` and its
  degree bounds) must be PROVED IN GENERAL inside your file, or appear as a NAMED HYPOTHESIS of
  the theorem.
- Make explicit the exact field size `q`, the dimensions `m` vs `m'` (mind the typo noted in
  CLAUDE.md), and each Schwartz–Zippel application (which polynomial, which total/individual
  degree, which number of variables), and the union bound that yields 1/2.
- The row's sentences about `P_formula_paper`, `SOURCE_REPAIR(C8)`, `def:pcpparams` and
  `P_formula_structural` (discharged FAIL on TB0-small, PASS on TB0-sampled; general only under
  `m'=O(s)` and large `s`) are partly statements about parameters: state precisely which of
  them your theorem implies and which are facts about the TB0 code that a proof cannot
  establish (those must be labelled as such in your delta, not proved).
- The claim is about low-degree proofs only; enforcement by the low-degree test (DESIGN §4.2)
  and quantum rigidity (§4.4) are out of scope and stay CITED.

## Three things said plainly

- The sketched statement may be wrong in detail (an exponent, a constant, a missing
  hypothesis, a clause that does not follow). Your task is to find the TRUE statement and prove
  it, not to defend the sketch. If a clause cannot be proved, deliver the strongest statement
  you can prove and name the gap precisely; never bridge a gap with confident prose. A
  statement shown false, with a counterexample, is a valuable result.
- What downstream uses is sometimes weaker than the sketch. Where a weaker statement suffices
  for `Compress` and the stronger one resists proof, the weaker one is the right theorem; say
  which downstream use it serves.
- An independent reviewer will check every step, every quantifier and every constant, and try
  small concrete cases against each lemma. Write so each step can be checked alone, with all
  definitions quoted by file and line range.

When done, end with a one-paragraph summary of what is in the two files.
