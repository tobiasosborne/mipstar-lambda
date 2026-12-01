# Brief 120 — PROVER: the paper's PCP parameters under the repaired degree bound (claim C24) (brief 105 Extension, W3)

You are a prover in the repository `/home/tobias/Projects/mipstar-lambda`. Read
`briefs/106-proof-campaign-common.md` FIRST (sources of authority, hard limits — no test suite,
no package load, no git; pdflatex also not yours — and the required contents of a proof file),
then `briefs/105-proof-campaign-orchestrator.md` section "Extension, 2026-12-01" (the goal you
serve), then `claims/CLAIMS.md` rows C5 (and `verdicts/proof-C5-r1.md`, `proofs/C5-ld-soundness.md`) in full.

## Your deliverables (your lane; edit nothing else)

- `proofs/C24-pcpparams-repaired.md` — the theorem and its proof.
- `briefs/120-w3-pcpparams.last.md` — a short factual report: what is proved, deltas, every leaf
  CITED/ASSUMED, and every gap with its precise location. Do not grade your own confidence.

## The task

C5 is PROVED (`proofs/C5-ld-soundness.md`) with formula Schwartz–Zippel bound
`(deg_F + 5d)m'/q`, while `def:pcpparams` (`ground-truth/gt-10-answer-reduction.tex` around
1381–1417) was chosen for `(2+5d)m'/q`. C5's reviewer recorded that C5 ALSO proves soundness at the
paper's own tuple via a direct total-degree count (`6s+1` leaves; item 2(b) suffices,
⟨1⟩2.5), that `P_formula_structural` `(deg_F+5d)m'/q<1/2` is a sufficient conservative check, not a
soundness obligation, and that it follows from item 2(a) only under `m'<=Ks, s>44K`, or from item 2(c)
when `deg_F<=7` and `s>24^{1/(b'gamma)}`; and that completeness at the paper tuple is NOT covered,
because `def:pcpparams` does not imply `k>=h+1` at unbounded fan-out (`h` = max individual degree of
`F_arith`; honest tables need `d>=h+1`).

Prove the truth, for ALL admissible inputs of `def:pcpparams` (quote the definition in full with its
line range, and `thm:pcp-decider` at gt-10:1455 with the conclusions that depend on the tuple):
(a) does the paper's tuple satisfy the repaired bound `(deg_F+5d)m'/q < 1/2` (or whichever bound
soundness actually needs, per C5) for every admissible input? If not, give the smallest failing
input (or a family) explicitly. (b) Completeness: does the paper's tuple give `d=k>=h+1` for the
circuits the construction actually produces (check gt-10's succinct circuit / padded
`PaddedSuccinctDecider` and its fan-out; and the copy-gate normalization of C5 ⟨1⟩6 with its
`deg_F<=7`)? If not, give an amended tuple (e.g. require fan-out ≤2 via copy gates, or
`k>=max(k_paper, 8)`), prove it satisfies soundness AND completeness for all admissible inputs, and
prove that every complexity conclusion of `thm:pcp-decider` that depends on the tuple (field size,
proof length, query/answer lengths, verifier running time, sampler/decider complexity as `poly`
in the paper's parameters) survives with explicit changed constants. Make every universal constant
(`a,b,a',b'`, the constants of the padded succinct decider) explicit about what it depends on, citing
`gt-07-ldt.tex` and gt-10 line ranges exactly.

## Rules said plainly

- Find the TRUE statement and prove it; a counterexample is a valuable result. If a clause
  cannot be proved, deliver the strongest statement you can prove and name the gap precisely.
  Never bridge a gap with confident prose.
- The goal of this extension is that no PROVED row rests on a hypothesis other than (i) a
  definition that is (or will be) stated in the analytic document, (ii) an input hypothesis of
  the theorem (the objects it quantifies over), or (iii) a theorem of the paper cited by
  ground-truth label and line range. An "interface hypothesis" is an unproved lemma: it must
  become a definition plus a proved fact.
- An independent reviewer will check every step and constant and try small cases. Write each
  step so it can be checked alone, all definitions quoted by file and line range.

When done, end with a one-paragraph summary of what is in your files.
