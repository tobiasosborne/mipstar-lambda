# Brief 131 — report (editor)

## What changed

1. `docs/analytic/figs/fig-exponent-ladder.tex` — redrawn as the proved ladder of
   `proofs/C20-L-realization.md` ⟨2⟩4–⟨2⟩5 (checked step by step in `verdicts/proof-C20-r1.md`
   "The exponent 16"): `R=bN` records → one paid CEK unit `c1(R+1)^3` word ops × `K1(R+1)^3`
   transitions (`N^6`) → at most `f≤N` units (`N^7`) → plus optional validator, multitape
   `K2(N+1)^8` [MULTITAPE ⟨2⟩4] → one-work-tape track simulation squares it, `K3(t+|d|+1)^2 ≤ C N^16`,
   `C>K3(2^8K2+3)^2` [ONE TAPE ⟨2⟩5: exponent 16]. Footnote: the constants come from the C20 registry
   only; without H the C17 private-printer driver gives `E=max(16,2c_U(p+1))`
   (`proofs/C17-machine-term-bridge.md:87`); the sketch's `8=2max{4,1+e_max}` is not established.
2. `docs/analytic/figs/fig-lambda-preservation.tex` — redrawn as the direct-reading proof of
   C17 clause (3), `proofs/C17-machine-term-bridge.md` ⟨2⟩1–⟨2⟩3. Left panel (lazy direct entry):
   `T≤n^λ=B` → `c1(s+k+1)(T+1)`, no `h` → `16c1B^2` → `≤ n^{(2+⌈log2(16c1)⌉)λ}`. Right panel
   (doubling driver): `f(n)≤B` → trials up to `2B`, at most `3B` → each `≤C'(4B)^16`, total
   `3C'4^16 B^17` → `≤ n^{(17+⌈log2(3C'4^16)⌉)λ}`. Both feed the one `A` box with the ⟨2⟩3 formula
   and "λ-bounded ⟺ Aλ-bounded in direct fuel (C17 (3) PROVED)". Below, a dashed red-bordered strip
   tagged "C22a REFUTED" with the counterexample in one line (n=2, x=0^j, j=2^{Aλ}, one-transition
   decider, `h=3+|d|+|enc(u)| ≥ 2j > n^{Aλ}`: no A works).
3. Both captions in `docs/analytic/parts/part2a.tex` rewritten (no "superseded"; they describe the new
   drawings and cite the proof steps). The one-line lead-in before the exponent-ladder figure was also
   changed from "the cost ladder of the original sketch, which the proof above replaces" to "the cost
   ladder of that proof", since it would otherwise be false; nothing else in part2a was touched.

Only figstyle styles are used (`stage`, `checked`, `citedbox`, `panel`, `redex`, `xform`, `callout`,
`tag machine/check/bad`, `lblsm`); `citedbox, draw=bad` for the refuted strip. No figure deleted.

## Build

From `docs/analytic/`: `pdflatex -interaction=nonstopmode -halt-on-error analytic-underpinnings.tex`
twice, both rc=0. Log: 0 errors, 0 undefined references/citations (one pre-existing font-shape
warning `T1/zi4/m/it`). Output: 105 pages (was 104; figure 1 grew slightly). Rendered pages 55 and
57 were inspected visually: no overlaps, arrows clear.

No git, no Julia.
