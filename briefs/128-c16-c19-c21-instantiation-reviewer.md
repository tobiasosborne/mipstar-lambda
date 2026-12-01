# Brief 128 — REVIEWER (single round, adjudication-style): hypothesis-free rows for C16–C19 and C21 on the C20 language

Template: `briefs/112-proof-reviewer-template.md` and `briefs/106-proof-campaign-common.md` (read
both). Output `verdicts/proof-C16-C19-C20inst-r1.md`.

Context: C16, C17, C18, C19 are PROVED (rows in `claims/CLAIMS.md`) but rest on interface
hypotheses (C16 conventions A–C; C18 Amendments A–B; C17 M, R, H, V; C19 P). C20 (the complete
specification of `L` and its realization, `proofs/C20-L-specification.md`,
`proofs/C20-L-realization.md`) is reviewed: `verdicts/proof-C20-r1.md` PASS-WITH-NITS, PROMOTE
(its MINOR nits are being applied in parallel; they change no tariff or statement). Each of the
four proof files now ends with an appended section "## Instantiation on C20 (2026-12-01)" stating the
hypothesis-free statement for the C20 language and which C20 step discharges which leaf. C21
(`proofs/C21-fixed-point-presentations.md`, row in CLAIMS) is "PROVED conditional on C20 as stated".
The goal (brief 105 "Extension, 2026-12-01", item 2 of "What done looks like") is that no PROVED row
rests on a hypothesis other than a definition stated in the analytic document, an input hypothesis
of the theorem, or a paper theorem cited by label and line range.

Your task: for each of C16, C17, C18, C19, check that the instantiation section is correct — each
discharged hypothesis is really what the cited C20 step proves (read C20 and its verdict, in
particular the verdict's statements on M, R, H, V, P and C16 A–C / C18 A–B), nothing else in the
original proof depended on a choice C20 makes differently (e.g. the re-tariffed `halts_within` and
`FuelBound`, Fix readiness in operand slots, the codec), and what remains is only of the three
allowed kinds. For C21, check that its use of C20 matches C20 as reviewed (including the verdict's
downstream note that `halts_within`/`FuelBound` tariffs change the time bounds of diagonals — does
C21's parameter choice still go through?). For each claim either AUTHORIZE a replacement row
(complete markdown row; keep the uniform theorem's content where it still holds, add the C20
instantiation as the hypothesis-free statement, list the remaining leaves, keep the code-fact and
TB3/TB4 sentences, depends-on gains C20) or say exactly why not (MAJOR). Severity scale and final
line as in brief 106; one decision per claim.
