# Verdict: claim C20 (complete specification of `L` and its realization), round 1

## 1. Header

- **Claim:** C20 (new row), round 1. Prover task: `briefs/118-w1-L-spec-realization.md`. Reviewer brief: `briefs/125-c20-reviewer-r1.md` (template `briefs/112`, rules `briefs/106`).
- **Files reviewed:** `proofs/C20-L-specification.md` (76 lines, about 31.8 KB), the definition; `proofs/C20-L-realization.md` (91 lines, about 45 KB), the theorem. The "Instantiation on C20" sections that another worker is appending to C16–C19 are out of scope. I read C17's (`proofs/C17-machine-term-bridge.md:125–131`) only to see how C20 is meant to be used. I did not read `briefs/118-…last.md`.
- **Sources checked against the text:**
  - `docs/analytic/parts/part2a.tex:360–480, 570–720, 777–792, 960–973, 1431–1440`
  - `ground-truth/gt-03-prelim.tex:37–170`, `gt-04-cl.tex:572–601`, `gt-05-games-normalform.tex:612–654`
  - `proofs/C16-l-semantics.md:1–80`, `proofs/C17-machine-term-bridge.md` (whole file), `proofs/C18-self-reference.md:20–62`, `proofs/C19-cook-levin-L.md:1–20, 98–117`
  - `verdicts/proof-C17-r1.md` (the R finding at 118, 124)
  - `docs/DESIGN.md:20–80`, `docs/definitions.md:150–166`
  - `claims/CLAIMS.md` rows C16–C19
  - `src/ir/programs.jl:750–1146`, `src/compress/lowering.jl:75–160`
- **What I ran:** one throwaway Python script (`/tmp/claude-1000/c20rev/chk.py`, under a second) that checks:
  - `|I(1)|=5`, so `c_fix=4+5=9`;
  - `|I(a)|≤2a+3` and `|W(s)|≤3s+3` for `a,s<5000`;
  - the binary-decrement amortization (total flips `≤2c+digits`) on random cases;
  - `2^0+…+2^q=2B−1`;
  - `|bin(n^λ)|≤2LB` with `B=2^{#digits(λ)}` and `L=1+|bin n|+|bin λ|`, for all `n,λ<70`.

  All checks passed. Nothing else was run.

## 2. Objections

There are no MAJOR objections. Every objection below is MINOR: each can be repaired locally, and none changes the statement, a constant, or the structure of the proof.

**C20-r1-1 (MINOR). Is a good Fix in a non-operator operand slot a ready value?**

- **Location:** Spec §3, `proofs/C20-L-specification.md:25, 29`.
- **Problem:** The Spec says only "In an operator slot a well-formed Fix is ready" and "A Fix value standing alone starts in return mode." The realization relies on a well-formed Fix being ready *in every operand slot*: argument, Prim, Eval, If guard and tuple operands. It skips "an initial run of syntactically ready Fix values" (`proofs/C20-L-realization.md:23, 51`) without push or pop.
- **The other reading:** the Fix is a "demanded nonvalue" outside operator position. Its own sentence plus line 29 then give push (1), return (1) and pop (1).
- **Concrete case:** the two readings give different exact charges for `Apply(Lambda(1,BoundVar(0,0)), Fix(P))`, by 2 units. Line 23, which lists "good Fix root" among the value representations, supports the realization's reading. Together with C16's table (`proofs/C16-l-semantics.md`, Fix row), that reading is the consistent one, so the realization stands.
- **Fix demand:** add one sentence to Spec §3: "A good Fix in any operand slot is a value. It is not forced and costs nothing until its parent's contraction. 'Standing alone' means a Fix reached as control (a body, a selected branch, the top level), which then pays the return rule."
- **Surviving statement:** unchanged.

**C20-r1-2 (MINOR). Some structural byte shapes are never classified.**

- **Location:** Spec §2 wire format, `proofs/C20-L-specification.md:9, 19`.
- **Problem:** The Spec does not say whether each of the following is "malformed bytes" or an admitted node with a zero local-format bit:
  - an Apply with child count `I(0)` (no head);
  - fuel tags 10/11 anywhere other than Eval's last child;
  - an Eval whose last child is not a fuel node (a fuel node must be tag 10 or 11 there);
  - the unassigned four-bit tags 14 and 15.

  The Spec fixes child counts only for "fixed-arity" schemas and gives Eval a minimum of two children. Line 19 says "Structural field errors are malformed bytes," but does not say these are structural. C16 ⟨2⟩1 places the fuel alternatives "only in a fuel position."
- **Why this matters:** the packed-call outcome (TypeError at sufficient fuel) is the same on either reading. The domain "admitted" and the validator's accept set are not. The validator ⟨1⟩1.4 implicitly treats all of these as rejections.
- **Fix demand:** state that Apply has at least one child; that tags 10/11 occur exactly in Eval's last slot and in no other position, and that slot holds nothing else; and that tags 14/15 are malformed bytes.
- **Surviving statement:** unchanged.

**C20-r1-3 (MINOR). The definition defers to the theorem file.**

- **Location:** `proofs/C20-L-specification.md:39` ("details of ready-value applications and product costs are given in the realization") and `:60` ("See the realization for bounded construction").
- **Problem:** A definition document must not take any meaning from the proof file. I checked: the realization defines no charge or outcome that is absent from Spec §§3–4. Tuple is `1+r`, proj is `j+2`, and synthetic literals cost 1. So these sentences are only pointers to implementation.
- **Fix demand:** rephrase both as "the realization *implements*; no charge is defined there."
- **Surviving statement:** unchanged.

**C20-r1-4 (MINOR). `q` is undefined in the halts_within annotation.**

- **Location:** `proofs/C20-L-specification.md:62`, "upper-bounding it with j≤n<2^q for halts_within".
- **Problem:** `q` is defined only in the FuelBound row, as the digit count of the *exponent*.
- **Fix demand:** say "q = number of digits of n" here.
- **Surviving statement:** unchanged.

**C20-r1-5 (MINOR). The list of departures from the code is incomplete.**

- **Location:** `proofs/C20-L-specification.md:76`.
- **Problem:** Brief 118 asks for *each* departure to be listed. Several that I verified in the code are missing. §5 below gives them in full.
- **Fix demand:** extend the list in §6 to include §5's items D1–D6.
- **Surviving statement:** unchanged. The list does not affect any mathematical clause.

## 3. What holds (checked)

**Completeness and consistency of the Spec, apart from r1-1 and r1-2.** I tried to find silent or conflicting configurations in the following cases, and each has exactly one meaning:

- a BoundVar that is absent, or bound to a value of the wrong declared sort;
- a residual or unlinked Hole;
- a self_code inside a Quote, a static table entry or a nested Fix under a good Fix. The Fix becomes bad, so inspection gives a 1-unit TypeError.
- Fix(Fix(P)) (bad);
- a non-arrow Fix value as an If guard, as a cons/tuple operand, or as an observed Bit result (representation tag 11);
- Lambda/Apply/Eval arity mismatches (local bit versus ready bit);
- an If branch whose declaration mismatches (the selection unit errors);
- unknown primitive names and invalid bound fields;
- proj on an impossible index (rejected at admission);
- nullary tuple;
- Eval with budget 0. Inner OutOfFuel aborts, which agrees with part2a:661–663 "Exhausting either produces OutOfFuel."
- FuelBound `0^0`, `n^0` and λ=0, where q=1 and B=2;
- halts_within at n=0, on an initially halted machine, and on malformed input;
- TMDelta with a foreign state, an overlong symbol list, or a malformed table (the dummy reject action);
- read_code on garbage (typed nil);
- runtime Specialize, where every reachable Code is closed. This holds by induction over the five sources of Code (good Quote, the self link of a good Fix, read_code, component projection, Specialize). So an empty table returns P and a nonempty table fails, both at the stipulated traversal charge.

On top of this:

- Consistency ⟨6⟩ (unique decoding, positive charge on every nonterminal paid action, uncharged bookkeeping bounded) is correct.
- The induction that every successful value has its slot's declared sort (realization ⟨1⟩3.1) goes through. The only representation gap is the non-arrow Fix, and it is closed by the actual-tag check.

**C16 A–C and C18 A–B hold by definition.** I checked them against `proofs/C16-l-semantics.md:5–31` and `proofs/C18-self-reference.md:24–28`:

- bad Fix gives a 1-unit TypeError, and a linked self lookup costs 1, the same as Quote;
- frames are pushed and popped at a paid cost, and the top-level return is paid;
- If is guard-only;
- the FuelBound tariff is a positive function of its operands alone, so it is in C16 B's admitted class;
- the delimiter is prepaid;
- static scope uses free holes, and a Fix discharges its own site;
- unfolding costs exactly 3 and resumes the ordinary Apply with the caller's continuation;
- every self site is executable;
- every primitive tariff depends on ground data, code bits, arity, index or tags, never on closures or environments.

Two more points:

- The affine size identity survives the codec: diagnostics have fixed width, and the declared sorts of surviving nodes persist. DESIGN:63–80 confirms that a Fix body carries no hole besides self_code.
- `h=3+|d|+|enc(u)|` and the f<h timeout priority agree with C16 (3). The TypeError-versus-timeout priority for malformed strings departs from part2a:782–785, and the Spec flags it as a choice.

**M.** Checked against `proofs/C17-machine-term-bridge.md:24–44`:

- TMDelta costs `1+s≤8(s+k+2)`;
- halted and initial are linear or constant;
- zipper, list and string operations have fixed charge;
- the literal payload is `≤3s+3` bits (checked numerically);
- one literal table;
- k is discovered through a list of zippers, so constants are independent of k. The single-rail List(Bytes) entry matches C17:24 and part2a:962–972.
- C17's template `Eval(self_code,(C'),FuelLiteral(J))` runs under these rules: Hole → Code(Fix) → ready Fix in operator slot → 3 → Lambda forcing → closure → paid return delivered. This fits a fixed J.

**R.** I checked each primitive's work per charged unit:

- **Constant-charge operations** use O(1) record instructions.
- **TMDelta/halted** need O(s+1) work against a charge of 1+s. Metadata is parsed at admission in O(s+1), with no 3^k table.
- **The long tariff:** setup S charges one unit per bit, which also forces lazy operands. The six-cursor clock yields exactly L^6 ticks, each with bounded delay. The workloads fit inside it:
  - eq/lt/add/sub: O(L);
  - length: O(L²);
  - bit: O(L²);
  - cat/code_bits: O(L);
  - quoted_pair: O(L). The Quoted(A) wrapper reuses A's postorder field, so `|key|≤|field|`.
  - read_code: the validator costs c'(z+1)^5 with z≤L. The count is (z+1) root requests × (z+1) nodes × (z+1)^3 per node.
- **halts_within:** the per-step work O(s+k+L) fits in L^6. The charge `S+(1+j)L^6` is decided online. This answers C17-r1's finding (`verdicts/proof-C17-r1.md:118`): the new tariff dominates its suggested `(1+steps)(|M|+1)`.
- **FuelBound:** a tally of B cells is built in exactly 2B−1 ticks, followed by an (LB)^6 clock. The power has length ≤2LB, and computing it takes O((LB)^4) work.
- **Specialize:** one bit per tick.
- **Projection:** the target pointer is set at admission, and the domain walks are disjoint, so the total is O(source).
- **Failure and interrupt paths:** a failed operation or an interrupted invocation needs only a flag and a fuel test. No operation computes its large charge before it starts paying.

**The exponent 16.** The derivation is:

1. R = bN records. Each CEK unit costs c1(R+1)^3 word operations, and each word operation costs K1(R+1)^3 multitape transitions.
2. There are at most f paid units, which gives N^7. The optional validator costs (N+1)^5·(R+1)^3, which gives K2(N+1)^8.
3. A one-work-tape track simulation squares this, K3(t+|d|+1)^2, which gives N^16.
4. `C>K3(2^8K2+3)^2` suffices for N≥1.

I checked each step. All constants are independent of the inputs. I also checked the ledger implementation: an inner ledger is capped at installation by the ambient budget, which leaves the first unaffordable tick unchanged.

**H.** Relative-successor rows give each chained state a fixed encoded length for each fixed arity (3^(k+2) rows of constant width). This yields:

- h1 for the description size;
- 2|d|+O(1) writes plus O(1) per pair to rewind to the sentinel `11`, which no data pair (00/01) or terminator (10) equals; this gives h3.

Translating the fixed interpreter suffix keeps every relative displacement, and halt stays last. The prologue leaves input and output heads untouched.

**The language part of V:**

- direct entry on tagged cursors, with no length scan;
- charged sampler emission (one unit per bit plus one for the end), which is part of the verifier's fuel;
- the empty-string marker at position one, per gt-03:57–59;
- C16 monotonicity extends over the deterministic emitter.

Totality remains a premise on the input verifier, which is the right place for it (brief 118 item 4).

**P.** The machine accepts exactly the tagged Bit-one outcome on the five-component packed input. This matches `proofs/C19-cook-levin-L.md:9` with e=16. Fixing the FuelBound charge removes the C19 ⟨1⟩6 freedom, so the diagonal countermodel no longer applies to this completion.

**Citations.** I opened every cited range listed above; each says what it is cited for. The machine-model choices in Spec §5 fill what gt-03:77–80 leaves open: "some reasonable encoding … at most some fixed polynomial in the number of states." The relative-unary codec is O(states²·3^(k+2)) bits, which is polynomial for fixed k.

**Leaves.** ASSUMED covers only theorem inputs: admitted d, matching u, a valid machine with time bound T, and the verifier's totality, size and schedule. CITED covers definitions and proved deductions:

- C16 replay;
- C17 ⟨1⟩1/⟨1⟩5, whose hypotheses M, R, H, V are discharged here;
- the C18 linked-site induction.

None of these is an interface hypothesis in disguise.

**Downstream notes (not objections):**

1. halts_within now costs up to `S+(1+n)L^6`, and FuelBound costs about `(L·2λ)^6`. Any time bound on `D_{M,λ}` and on the gt-12 diagonal must be re-derived with these tariffs. They are polynomial in n and λ for n≥2, but the constants change.
2. Paper theorems about descriptions (gt-03:116–124, 144–167; gt-12) are stated for an unspecified reasonable codec. Rows that use them with the C20 codec should say that they do.

## 4. Decision

**PROMOTE**, on the condition that the MINOR fixes C20-r1-1…5 are applied to the two proof files. They change no statement and no constant.

## 5. Departures of the Spec from the code (findings about the code)

These were verified in `src/ir/programs.jl` and `src/compress/lowering.jl`. They are facts about the Julia instantiation and do not affect C20. Items D1–D6 are missing from Spec:76. Items D7–D11 are listed there and confirmed.

- **D1 (registry absent).** Julia's `PRIMITIVES` (`programs.jl:802–816`) contains only `not, and, or, eq, lt, add, sub, length, bit, halts_within, quoted_pair, fst_code, snd_code`, plus Bool/Int/bit/byte literals (`:820–826`). None of the following exist (grep over `src/` finds none):
  - list families (nil/cons/empty/head/tail) and tuple/proj;
  - zippers, the str* operations and natDigits;
  - initial/halted/TMDelta;
  - cat, code_bits and read_code;
  - Symbol/Motion/State sorts.

  The C17 interpreter therefore cannot be written in Julia's L.
- **D2 (nullary Eval and entry do not apply).** With zero arguments, Julia's Eval sets `m.control = code.program` without any Apply frame (`programs.jl:1005–1008`), and so does the direct entry `machine_for_apply` (`:891–895`). Evaluating a quoted nullary Lambda therefore returns a closure instead of running its body. The Spec enters `Apply(code root, ready values)`.
- **D3 (Eval argument restriction).** Julia rejects every Eval argument that is not Bool, Int, bit-vector, byte-vector or Code, including closures (`programs.jl:992–993`, `:eval_argument`). The Spec admits any value of the declared operand sort.
- **D4 (runtime Specialize).**
  - Julia *evaluates* the static-table entries as runtime operands (`programs.jl:1108`), requires them to be Code (`:1014`), and performs a host substitution with sort and coverage errors (`:1015–1022`).
  - In the Spec, table entries are unevaluated closed source terms, every reachable Code is closed, and every nonempty table fails coverage.
  - DESIGN:72–76 already notes that a Julia Quote admits only closed code.
- **D5 (halts_within semantics).**
  - On a malformed machine or a non-Int n, Julia returns `nothing`, which gives a TypeError (`programs.jl:782–784, 978`). The Spec returns `false`.
  - Julia's machine is one-tape and two-symbol. Its tape is a two-way infinite Dict, so the head may go negative (`:764–780`), where the Spec's left move at zero stays.
  - Julia halts by jumping to a state number at or beyond the state count, and cannot halt at step 0.
  - All of this is beyond the "eight-bit/state two-symbol format" the Spec lists.
- **D6 (Fix timing).**
  - Julia unfolds any Fix reached as control at once, at charge 3, by substituting `Quote(fix)` for self_code (`programs.jl:931–932, 1082–1086`), whether or not it is applied. So a Fix is never a value, and a Fix in an argument slot is unfolded when that argument is forced.
  - A Hole is always a residual TypeError (`:1076–1077`).
  - The Spec has Fix as a value, unfolds only at a ready application, and uses a lexical self link.
- **D7–D11 (listed in Spec:76; confirmed):**
  - **D7:** the primitive-bound check gives a TypeError when `Concrete` bound < charge (`:980–981`; "value-dependent host bounds").
  - **D8:** the FuelBound overflow cap, `typemax` when `λlog2 n>62` (`:944`).
  - **D9:** the full h at every internal Eval (`:996`).
  - **D10:** folded navigation. Pushes, pops, delimiter exit and the top-level return are free (`:1040–1063, 1088–1111`).
  - **D11:** unit-charge eq/lt/add/sub/length/bit/quoted_pair, and `bit` errors out of range (`:805–813`). The DESCRIPTION_PRIMITIVES callbacks (`lowering.jl:81–82, 157`) are outside the closed registry.

## 6. AUTHORIZED row

| C20 | (Complete specification of `L` and its realization; new) **Definition** (`proofs/C20-L-specification.md`). One complete `L`:<br>• Codec: the ten §8 constructors plus fuel nodes; bit codec with prefix integers `I`; Church-style declared sorts serialized by postorder interned keys; derived local-format and ready-signature bits; good/bad Quote and Fix tags (`c_fix=9`).<br>• CEK: paid push/pop/return; guard-only If; lexical self links; Fix unfolding 3; prepaid Eval delimiter with abort on inner failure.<br>• Closed registry with tariffs: unit list/zipper/string ops; long tariff `S+L^6`; tuple `1+r`, proj `j+2`; `TMDelta`/`halted` `1+s`; `halts_within` `S+(1+j)L^6`; `FuelBound` `S+(2B−1)+(LB)^6` (exact power, `B=2^{#digits λ}`); `read_code`/`code_bits`/`quoted_pair` long tariff; Specialize `1+\|P\|+Σ` (closed code: empty table identity, nonempty fails).<br>• Entries: packed external entry `h=3+\|d\|+\|enc(u)\|` (timeout priority for `f<h`) with tagged Bit/Bytes/Nat/TypeError/OutOfFuel observation; direct five/six-input verifier entry with charged emission; relative-row paper TM codec; literal-code prologue.<br>**Theorem** (`proofs/C20-L-realization.md`). There are a fixed three-input paper machine `U` and fixed integers `r,b,C,h1,h2,h3`, independent of every machine, term, input, budget, index, arity and verifier bound, with:<br>(1) on canonical admitted `d`, matching packed ground `u` and binary `f`, `U` returns the specified tagged outcome within `C N^16`, `N=1+\|d\|+\|enc(u)\|+f`;<br>(2) for each fixed verifier arity, a literal-code driver of size `≤h1\|d\|+h2`, loading in `≤h3(1+\|d\|)` transitions, runs a direct trial at private budget `f` within `C(1+\|d\|+f)^16`, independently of unread input;<br>(3) every primitive, runtime Specialize and dynamic-code admission (`read_code`), including failed and interrupted invocations, runs in at most `r` bounded-record instructions per charged unit, with adjacent-only input access and explicit acyclic outputs.<br>Hence C17's interfaces M, R, H and the language part of V, and C19's P with `e=16`, HOLD as proved facts. C16 conventions A–C and C18 Amendments A–B are satisfied by definition. Verifier totality (a declared-sort value at some finite direct fuel on every legal call, `n=1` included), size and schedule remain input premises of the verifier theorems.<br>Scope: theorem (1) is stated for admitted `d` only; the theorem gives no external encoding of closures or code values; there is no numeric equality of paper and fuel clocks. The paper-TM codec fixes details gt-03:77–80 leaves open; paper theorems about descriptions apply to it only as a "reasonable" encoding.<br>Code facts (not changed by C20): the Julia registry and CEK differ (fixed-width bytes, folded navigation, host substitution and eager Fix unfolding, unit arithmetic and string tariffs, `halts_within` at `1+steps` with TypeError on malformed input, nullary Eval without Apply, evaluated runtime Specialize table, absent list/zipper/TMDelta/read_code families; `verdicts/proof-C20-r1.md` §5).<br>Leaves: CITED definitions part2a §8–§9 (ranges in Spec §6), DESIGN.md:22–92,107–142, definitions.md:150–166, gt-03-prelim.tex:37–111, gt-04-cl.tex:572–601, gt-05-games-normalform.tex:612–654; CITED proved deductions C16 (replay, splice), C17 ⟨1⟩1 and ⟨1⟩5 (hypotheses M, R, H, V discharged here), C18 linked-site induction; ASSUMED only theorem inputs (admitted `d`, matching `u`, valid machine and halting bound `T`, verifier totality/size/schedule). | PROVED | C16, C17, C18 | `proofs/C20-L-specification.md`; `proofs/C20-L-realization.md` ⟨1⟩1–⟨1⟩5 | n/a | `verdicts/proof-C20-r1.md` (PASS-WITH-NITS; conditions C20-r1-1..5) |

The conditions on promotion: apply C20-r1-1 to r1-4 in the Spec file, and r1-5 by extending the Spec's departure list with D1–D6 of §5.

VERDICT: PASS-WITH-NITS(C20-r1-1,C20-r1-2,C20-r1-3,C20-r1-4,C20-r1-5)
