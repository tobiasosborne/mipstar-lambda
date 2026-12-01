# mipstar-lambda

An executable Julia implementation of `Compress = Repeat ∘ AnswerReduce ∘ Introspect` from
MIP*=RE (arXiv:2001.04383v3), acting on verifier descriptions. `handoff.md` is the original
mandate, `HANDOFF.md` is the current state, `claims/CLAIMS.md` is what is claimed.

## How we work

Quality comes from tests and one bounded review. Anything that produces documents, rounds or
approvals in place of merges is the failure itself.

1. **The paper is the authority.** `ground-truth/gt-*.tex` holds its TeX. Quote it by file and
   line, never from memory. Where the code departs from the paper, say so at the point of
   departure.
2. **Claim only what is established.** Each claim in `claims/CLAIMS.md` is a short statement
   with its scope and one status: PROVED (written proof, independently reviewed), TESTED
   (checked on the named instances), SKETCH, CONJECTURE or REFUTED. A numerical test never
   establishes soundness. Anyone may weaken a claim or correct a factual detail in it.
3. **Short loops.** Iterative discovery and fast feedback: get the first measured answer
   early, and find the root cause before treating symptoms. A run of patches is evidence about
   the design, so stop and step back instead of patching on.
4. **A test must be able to fail.** Each tested claim has at least one deliberate break of the
   code that turns its test red; that is the whole purpose of the mutants. Correctness tests do
   not depend on the clock or the machine: timings are reported, never asserted.
5. **Show what does not work.** A guard that fails, or a layer that cannot run at toy size,
   prints that fact and its cause. Nothing is stubbed to look green.
6. **One bounded review.** A claim or change gets stronger only after someone other than its
   author has tried to break it. The reviewer checks the implementer's evidence by running it,
   and reads the diff only where the evidence is thin. A finding blocks only if it makes the
   claim false or shows it is not actually checked. Two review rounds, then merge or revert.
7. **`main` moves.** Bugs may land on `main`; a red `main` is reverted without discussion.
8. **No new process documents** unless a job failed for lack of one. State lives in
   `HANDOFF.md`, history in git. Who does what is decided per session and is not written down
   as a rule.

## Build and test

```bash
julia --project=. -e 'using Pkg; Pkg.instantiate()'
julia --project=. test/runtests.jl
julia --project=. test/mutations/run.jl
```
