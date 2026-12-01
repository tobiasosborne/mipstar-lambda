# Brief 105 — ORCHESTRATOR: prove every SKETCH claim (C5, C16, C17, C18, C19)

You are the orchestrator (Opus) of a proof campaign in `/home/tobias/Projects/mipstar-lambda`.
You were started with no history; this file is your whole mandate. The Fable thread that
started you is your advisor and will read your final report. Work autonomously to the end; do
not stop to ask questions.

## Goal

`claims/CLAIMS.md` has five rows at status SKETCH: **C5, C16, C17, C18, C19**. Each is a
mathematical statement with a written derivation that nobody has checked adversarially. Done
means: for each of the five, EITHER the row stands at PROVED, backed by a complete written
proof and a reviewer verdict that authorizes the row text, OR the row is left where it is (or
moved down) with a written account of exactly what blocks it. A claim that turns out false or
unprovable as stated is a legitimate and valuable result; a proof that hides a gap is the one
outcome that must not happen.

This is analytic work: reading, deriving, reviewing. It needs tokens, not compute.

## Why this matters

The project is an executable implementation of `Compress = Repeat ∘ AnswerReduce ∘ Introspect`
from MIP*=RE (arXiv:2001.04383v3) on verifier descriptions, with every claim tracked. One of
the paper's authors may build on it. C16–C19 are the bridge between the paper's Turing-machine
model and the project's lambda language `L` (semantics, costed simulation both ways,
description-level self-reference, Cook–Levin for `L`-descriptions); C5 is the soundness layer
of the low-degree PCP against low-degree proofs, and it carries the project's one finding about
the paper itself (F1: the Tseitin degree is not 2, so the bound is `deg_F + 5d` with `d ≥ 8`).
Everything executable rests on these being true as stated, including their constants.

## Read first

1. `HANDOFF.md` (campaign state; top two RESUME sections suffice; its older sections contain
   superseded role and method rules, and this brief overrides them), `claims/CLAIMS.md` (the
   five rows in full, plus their dependencies C2, C8). `CLAUDE.md` was deleted by the user on
   2026-12-01; do not recreate or cite it.
2. `toys/midpoint/PROOF.md` and `verdicts/midpoint-r2.md`: the only existing PROVED claims.
   They are the house pattern for a structured proof and for a proof verdict.
   `briefs/04-midpoint-critic.md` and `briefs/07-midpoint-critic-r2.md` are the critic briefs
   that produced them (round 1 and the adjudication round).
3. The sketches:
   - C16: `docs/analytic/parts/part2a.tex` §8 (from line 311; Theorems at 711, 739, 802, Lemma 828)
   - C17: `part2a.tex` §9 (from line 874; Theorems at 947, 1032, 1170)
   - C18: `part2a.tex` §10 (from line 1228; Lemma 1244, Theorems 1282, 1381, 1512)
   - C19: `docs/analytic/parts/part2b.tex` §11 (lines 1–400; Lemma 42, Theorem 107)
   - C5: `docs/DESIGN.md` §4 (line 724 on) and `part2b.tex` §12 (line 398 on, "The four
     soundness layers" at 546); `docs/findings.md` for F1/F2.
4. Ground truth. `ground-truth/gt-*.tex` are verbatim slices of the paper and the ONLY
   authority on the paper's construction; nobody works from memory of the paper, and every use
   cites `gt-NN-*.tex` line ranges. Anchors: Turing machine model `gt-03-prelim.tex` (sec:tms,
   line 37); Schwartz–Zippel `gt-03-prelim.tex:856`; Tseitin, arithmetization, succinct 5SAT,
   `prop:zero-basis` (1281), `thm:pcp-decider` (1455), `fig:pcpverifier` (1585) in
   `gt-10-answer-reduction.tex`; `ground-truth/nw19/` for the NW19 gadget C8 refers to. Known
   source typos: Def. `def:tseitin` writes `\formula(x,s)` for `\formula(x,w)`; Def.
   `def:formula-arithmetization` writes `\F_q^{m'}` for `\F_q^{m}`.

The skill file `~/.claude/skills/rk-light/SKILL.md` that older briefs cite does not exist on
this machine. Its rules, as far as this campaign needs them, are stated in this brief.

## Roles (user directive, 2026-12-01)

- **Prover: `gpt-6.2-astra` at `xhigh` reasoning.** Start each prover with `delegate_task`,
  target `{providerInstanceId: "codex", model: "gpt-6.2-astra", options: {reasoningEffort: "xhigh"}}`.
  If `delegate_task` is deferred, load it with ToolSearch (`select:mcp__t3-code__delegate_task`).
  If that model cannot be started, stop and say so in your report; do not substitute another
  model or route.
- **Reviewers: Opus (`claude-opus-5-5`) subagents**, each in a fresh context that has never
  seen the prover's reasoning, only its written output.
- You orchestrate: write briefs, launch workers, read their output, apply the convergence rule,
  paste authorized rows, commit. You do not write proofs or verdicts yourself, and you do not
  argue a reviewer out of an objection; a disputed objection goes to the next round or to the
  re-evaluation memo.
- At most **3 workers at a time**. The machine is in use by the user: no test suite, no
  mutation registry, no timing runs, no pdflatex. A worker may run a throwaway script of a few
  seconds in its own scratch directory to sanity-check a small example; nothing heavier.
- One provider note from an earlier session: a brief to an OpenAI model that used words like
  "forge", "steal" or "attack" about test tooling was stopped by a content filter. Phrase
  prover briefs neutrally.

## What a proof must be

One file per claim: `proofs/CNN-<slug>.md` (new directory), in the hierarchical
ASSUME/PROVE step style of `toys/midpoint/PROOF.md`, so that a reviewer can check each step
alone. Each file contains:

1. **Statement**, with every quantifier explicit, and every constant either given a value or
   proved to exist with the dependency structure stated ("universal" means independent of
   which inputs).
2. **Definitions used**, quoted with file and line range from the single sources
   (`docs/analytic/parts/*.tex`, `docs/DESIGN.md`, `docs/definitions.md`, ground truth). The
   proof never redefines; where a definition is ambiguous or wrong, the proof says so in a
   visible **AMENDMENT** entry and proves the statement for the amended definition.
3. **The proof**, complete. "Routine", "standard" or "as in the textbook" is acceptable only
   for a named classical theorem cited with its exact statement and a reference, or for a
   ground-truth label with its line range. Anything specific to `L`, to this project's
   constructions, or to its constants is proved in the file.
4. **Leaf inventory**: every step that is CITED (and to what) or ASSUMED, in one list. A
   PROVED row will carry this list in its text.
5. **Delta against the sketch**: every place where the proved statement differs from the
   SKETCH row or from the tex (a changed constant, an added hypothesis, a dropped clause).

Three things to tell every prover plainly:

- The sketched statements may be wrong in detail (an exponent, a constant, a missing
  hypothesis, a clause that does not follow). The task is to find the true statement and prove
  it, not to defend the sketch. If a clause cannot be proved, the prover delivers the strongest
  statement it can prove and names the gap; it never bridges a gap with confident prose.
- C5 depends on C2 and C8, which are only TESTED on explicit instances. A proof cannot rest on
  a tested instance. Whatever C5 needs from them (for example `deg_v(F_arith) ≤ occ_v`) must
  be proved in general inside the C5 proof or appear as a named hypothesis of the theorem.
- What downstream actually uses is weaker than the sketches in places (C17's row says so about
  the exponent). Where a weaker statement suffices for Compress and the stronger one resists
  proof, the weaker one is the right theorem.

Prover lane: its own `proofs/CNN-*.md` and a short report `briefs/NNN-*.last.md`. Provers do
not edit `claims/`, `verdicts/`, `docs/`, `src/`, `test/`, and do not run git.

## What a review must be

One verdict per round: `verdicts/proof-CNN-rK.md`. The reviewer's job is to find what is
wrong, not to summarize: check every step, check every quantifier and constant, test the
statement and its lemmas against small concrete cases, and try to build a counterexample
before believing a step. Give the reviewer the claim row, the proof file, the sources, and
the ground truth; do not give it your opinion of the proof or the prover's report of its own
confidence.

Format, as in `verdicts/midpoint-r2.md`: numbered objections, each with severity, exact
location, the reviewer's own computation or counterexample, a one-line fix demand, and the
surviving weaker statement; then, for the claim, PROMOTE or HOLD; and when PROMOTE, the exact
**AUTHORIZED row text** for `claims/CLAIMS.md`, including the leaf inventory and any scope
sentences that remain true from the SKETCH row (the implementation caveats about TB3/TB4 are
facts about the code and stay).

Severity is defined so the convergence rule below is mechanical:

- **MAJOR**: the statement is false or stronger than what is proved; a step does not follow
  and repairing it changes the statement, a constant, or the structure of the proof; a leaf is
  cited to something that does not say what is claimed.
- **MINOR (a nit)**: correct in substance and locally repairable without changing the
  statement or the proof's structure: a typo, an unclear step whose justification the reviewer
  can supply, a missing line range, a loose but valid bound.

Final line exactly one of `VERDICT: PASS`, `VERDICT: PASS-WITH-NITS(<ids>)`,
`VERDICT: FAIL(<ids>)`. A verdict with any MAJOR objection is FAIL; one with only MINOR
objections is PASS-WITH-NITS and still carries the authorized row.

Round 1 must be complete: the reviewer is told there will be at most one more round, so
everything it would ever raise is raised now. Round 2 is an adjudication by a fresh Opus
reviewer given the round-1 verdict and the prover's repair response as priors: it checks each
round-1 objection is discharged by recomputation, reviews the text that changed, and does not
reopen what round 1 passed unless it finds an actual error there.

Reviewer lane: its verdict file only.

## Convergence rule (user directive: no Zeno loops)

Per claim, at most **two** review rounds.

- Round 1 PASS or PASS-WITH-NITS: accept. Have the nits applied (prover or you; they are
  mechanical by definition), check they were, paste the authorized row. No round 2.
- Round 1 FAIL: one repair by the prover (continue the same prover thread if you can, so it
  keeps its context; hand it the verdict, and require a short response file listing how each
  objection was handled), then round 2.
- Round 2 PASS or PASS-WITH-NITS: accept as above.
- Round 2 FAIL: **there is no round 3: merge or revert.** Merge whatever narrower statement
  the round-2 verdict itself authorizes as proved, as a PROVED row, with the remainder left as
  a SKETCH or CONJECTURE row. Revert the rest: the row stays SKETCH with one added sentence
  naming the blocking objection and its verdict, and the proof file gets a first line saying
  it was not accepted and why. Write no separate memo; the verdict is the record.

The status rule that holds throughout: a status goes UP only by pasting, verbatim, a row a
verdict marks AUTHORIZED. Neither you nor a prover raises a status or edits an authorized
row. Anyone may move a status down or add a scope caveat.

## Order

C16 → C17 → {C18, C19} is the dependency chain; C5 is independent. You may pipeline (start a
dependent proof against the sketched statement of its prerequisite and absorb any change in
its repair round) if that saves wall time, but a claim cannot be PROVED while a claim it
depends on is not: if C16 fails, C17–C19 can at best be authorized as "PROVED conditional on
C16 as stated", and the reviewer must say so in the row. Number your worker briefs from 106
upward in `briefs/` (97 is reserved).

## Leave alone

- `docs/analytic/**`: the PDF went through its own review rounds and has a figure-per-page
  rule. Do not edit the tex. Record every change the proofs imply for it (status chips,
  corrected statements, amended definitions) as a lockstep list in your report.
- `src/`, `test/`, `docs/tutorial/`, `docs/index.html`.
- Rows of `claims/CLAIMS.md` other than the five.

## Bookkeeping

- Commit at each checkpoint (a proof landed, a verdict landed, a row pasted) with a
  status-bearing message, as the git history does, and push `main` (fast-forward only; if the
  push is rejected, `git pull --rebase` and push again).
- At the end: `worklog/2026-12-01.md` (what happened, in the style of the existing worklogs),
  a new RESUME section at the top of `HANDOFF.md`'s RESUME list, and the where-proved and
  verdict columns filled by the authorized rows.

## Final report (your last message)

Lead with a table: claim, final status, rounds used, verdict file, and one line on what
changed against the sketch. Then, for every claim not PROVED, the obstruction and your
recommendation; the analytic-doc lockstep list; anything a prover or reviewer found that
bears on other claims or on the code (for example a constant the implementation also uses);
and what you did not verify yourself. State plainly which results are established by a
reviewer verdict and which are a prover's unreviewed assertion.

## Extension, 2026-12-01: close everything the analytic document rests on, today

The user's target for the end of today's session: **all the analytic underpinnings are solid,
with no open conjectures.** The five original rows are not the whole of that. The proofs you
have landed made the real gaps visible: several are PROVED only relative to hypotheses, parts
of the sketches were refuted and split off, and the analytic document still prints the
sketched statements. This extension is the rest of the job. Everything above still applies
(roles, what a proof and a review must be, two rounds then merge or revert) except where this
section says otherwise.

### What done looks like

1. In `claims/CLAIMS.md`, every row about mathematics is PROVED or REFUTED. No SKETCH, no
   CONJECTURE. (C15 is a claim about the executable, not mathematics; leave it to the advisor.
   The TESTED rows are instance checks and stay as they are.)
2. No PROVED row rests on a hypothesis except of three kinds: a definition stated in the
   analytic document; an input hypothesis that belongs to the theorem (the objects it
   quantifies over); a theorem of the paper cited by ground-truth label and line range. An
   "interface hypothesis" such as C17's M, R, H, V or C19's P is none of these: it is an
   unproved lemma, and it has to become a definition plus a proved fact.
3. Where a sketch was false, the table says so: a REFUTED row with the counterexample, and a
   PROVED row with the true replacement, and one sentence on whether the replacement still
   gives what the compression argument (`gt-12-compression.tex`) needs.
4. `docs/analytic/` says exactly what was proved: definitions completed, statements replaced
   by the proved ones, status chips correct, and the PDF rebuilt.

### The work

- **W1. Complete the definition of `L` and prove its realization.** C16 assumes "operational
  choices where the rule list is incomplete" (its conventions A–C); C18 adds Amendments A and
  B; C17 is conditional on interfaces M, R, H, V; C19 on machine hypothesis P. These are one
  gap seen five times: §8–§9 of the analytic document do not fully specify the language (the
  evaluator's conventions, the primitive registry and its realizations, the external encoding
  of results, the literal loader). Fix one complete specification, taking the conventions the
  accepted proofs already use, and then prove what is currently assumed: a fixed paper machine
  realizes every primitive and the evaluator within a stated polynomial bound, so that M, R,
  H, V and P hold for that specification. The existing proofs then hold without interface
  hypotheses; where a proof needs a one-line change to cite the new result, make it.
- **W2. Every remainder split off in review.** C18's three-way fixed-point equivalence was
  not proved and the term `D_{M,λ}` fails at `n = 1`; C17's quoted-call λ-preservation was
  refuted; C19 may split something too. For each remainder: decide whether it is false or
  merely unproved; if false, a REFUTED row with the counterexample and a proof of the true
  amended statement (for example the equivalence for `n ≥ 2`, or for a corrected fuel cap);
  if true, a proof. If the term the implementation actually uses is the thing that fails,
  say so prominently in your report: that is a finding about the code.
- **W3. The paper's parameters under the repaired degree bound.** C5 is proved with formula
  bound `(deg_F + 5d)m'/q`, while `def:pcpparams` (`gt-10-answer-reduction.tex:1396`) was
  chosen for `(2 + 5d)m'/q`; C5's corollary only assumes `m' ≤ K·s` and large `s`. Prove the
  truth: either the paper's tuple satisfies the repaired bound for all admissible inputs, or
  it does not, in which case give an amended tuple, prove it satisfies the bound, and prove
  that the complexity conclusions of `thm:pcp-decider` that depend on the tuple survive.
- **W4. C7.** As written it is not a mathematical statement. Have a prover find the strongest
  precise statement that is true: the class of conditionally linear samplers defined in
  `gt-04-cl.tex`, the three stage transformations, and the level laws (Introspect to level 5,
  AnswerReduce to `max(7, ·)`, Repeat adds 2, closing at 9), proved from the definitions with
  the paper's own lemmas cited where they are exactly what is needed. If some closure fails,
  that is a REFUTED row. The explanatory half of C7 (why an off-the-shelf PCPP does not fit)
  is prose unless the prover can turn it into a theorem, for instance an explicit query
  distribution that is provably not conditionally linear; whatever is not a theorem leaves
  the claims table and goes to the report for the assessment.
- **W5. The analytic document.** After the statements are settled, one worker edits
  `docs/analytic/parts/*.tex`: the completed definitions of W1 in §8–§9, each theorem's
  statement replaced by the proved one, refuted statements marked as such with the
  counterexample, status chips updated, each proof either replaced by the accepted proof or
  pointing to `proofs/CNN-*.md`. Then build with pdflatex (allowed now; it is light) until
  there are no undefined references, and commit the PDF. Review this once by having a
  reviewer compare each tex statement with its authorized row and compile it. The earlier
  instruction to leave `docs/analytic/` alone is withdrawn; the old figure-per-page rule no
  longer exists, but do not delete figures.

New claims get the next free ids (C20 upward). Give W1–W4 the same prover and reviewer
treatment as the original five.

### Pace

Today is the deadline, so run wide: up to **6 workers at once**, and pipeline dependents
against the current statement of their prerequisite instead of waiting for it. W1, W3 and W4
are independent of each other and of the reviews still running; start them now. W2 can start
as soon as each remainder is identified. W5 comes last.

If something cannot be closed in two rounds, it reverts as the rule says, and you tell the
advisor at once in a short message, not at the end, naming the obstruction: the advisor then
decides whether to narrow the statement. Do not let one stuck claim hold up the others.
