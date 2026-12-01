# C24. PCP parameters for the output-conjoined Tseitin formula

## Statement

For every positive-integer parameter input of `def:pcpparams`, every decider
and pair of strings allowed by that definition, and the five-block clause
predicate constructed in the proof of the padded-decider proposition:

1. The source tuple gives clause satisfaction for every low-individual-degree
   proof accepted with probability at least one half. This implies decider
   soundness for a presentation satisfying the stated succinct-description
   contract. The literal blank-sign branches violate that contract on
   zero-based indices (step 2.4); changing their signs restores it. In fact the conservative
   predicate $(H+5k)m'/q<1/2$ holds for the **displayed construction**, where
   $H$ is its maximum literal-occurrence count. The direct soundness bound
   holds for **every** gate presentation covered by C5, even without the
   construction-specific width estimate.
2. There is no uniform honest-degree guarantee at the unmodified tuple
   across the allowed gate presentations of that very predicate. There exists
   a single padded circuit generator and an infinite family of accepting
   specifications for which **no** low-degree proof passes with probability
   one. The paper does not fix a gate list for its subcircuits. This is a
   counterexample to presentation-independent completeness for the specified
   formula arithmetization, not a counterexample to the existential PCP theorem.
3. For every input as above, the amended generator and tuple in step 4
   give both items 3 and 4 of `thm:pcp-decider`, with the proof and bit
   complexity bounds in step 6. The generator is fixed independently of
   all inputs. It uses binary AND/OR and unary NOT, permits repeated input
   pins, and designates an output gate. Both dimensions divide its field
   size. The parameter algorithm uses integer arithmetic on explicit
   envelopes. The compact field descriptor and the full binary integer
   representing the field size have different output costs.

## Definitions and source statements

Here `gt-10` is `ground-truth/gt-10-answer-reduction.tex`, `gt-07` is
`ground-truth/gt-07-ldt.tex`, and `gt-03` is
`ground-truth/gt-03-prelim.tex`. Naturals are positive, logarithms base
two, and admissible fields have size $2^k$ for odd $k$
(`gt-03:4–7,19–21,662–679`).

**Full source definition.** The quotation below is `gt-10:1396–1422`,
including its computational assertion. $t$ in line 1400 denotes the input
$T$. The specification also has strings of length at most $Q$
(`gt-10:1378–1393`).

```tex
\begin{definition}[Parameters for the PCP]\label{def:pcpparams}
  For all integers $n, T, \qlen, \sigma, \gamma
  \in \N$ such that $\qlen \leq T$ and $|\decider|\leq \sigma$ define the tuple
  $\pcpparams(n,T,\qlen,\sigma,\gamma) = (q,m,d,m',s)$ as follows.
  Let $m=m(T,\sigma)$, and $s=s(n,t,Q,\sigma)$ be as
  in~\Cref{prop:explicit-padded-succinct-deciders}.
  Let $a' > 1$ and $0 < b' < 1$ be the universal constants from
  \Cref{lem:ld-soundness}.
  Define the following integers.
  \begin{enumerate}
	\item Let $m' = 5m + 5 + s$ (recall that by
          \Cref{prop:explicit-padded-succinct-deciders}, $s$ is chosen
          so that $m'$ is a power of 2).
  \item Let $q = 2^k$ where $k$ is the smallest odd integer satisfying the following:
  \begin{enumerate}
  	\item $k \geq \Big ( (\gamma b' + 3a')/b' \Big ) \cdot \log s$.
	\item $(2 + 5k)m'/2^k < 1/2$.
	\item $km'/2^k \leq s^{-b' \gamma}$.
        \item $2^k$ is divisible by $m'$.
	\end{enumerate}
  \item Let $d = k$.

  \end{enumerate}
  Given $n, T, \qlen,\sigma,\gamma$ represented in binary, the parameter tuple
  $\pcpparams(n, T, \qlen, \sigma, \gamma)$ can be computed in time
  $\poly(\log(n), \log(T), \log(\qlen), \log (\gamma), \log(\sigma))$.
\end{definition}
```

**Target.** In `gt-10:1455–1479` the theorem specializes to $\sigma=|D|$,
takes the decider specification and a view $(z,\Xi)\in\mathbb F_q^{m'}
\times\mathbb F_q^{m'+6}$, returns a bit, and states
“$\mathsf{PCPVerifier}$ runs in time at most $\mathrm{poly}(\log(T),
\log(n),Q,\sigma,\gamma)$” (machine name typeset). Item 3
(`gt-10:1486–1508`) requires that **each** accepting pair of binary prefixes
of lengths at most $T$ has a proof with $g_1=g_a,g_2=g_b$ accepted at
every point. Here $M=2^m\ge2T$ and each $M$-bit word is the two-bit
$\mathrm{enc}_\Gamma$ of its prefix filled to $M/2$ symbols with blanks.
Item 4 (`gt-10:1509–1534`) requires, for **each** proof accepted with
probability $>1/2$, that $a=\mathrm{dec}(g_1)$ and $b=\mathrm{dec}(g_2)$
are such encodings and $D$ accepts their prefixes within $T$.
`gt-10:981–1006,1225–1247,1592–1615` give the clause relation with
$|D|\le\sigma$ and prefix lengths at most $T$ in both directions. The
evaluation tables, local view, and both tests are `gt-10:1429–1453,1556–1585`.
Proof length below is for those evaluation tables; the theorem does not
state a polynomial bound on their total length.

**Formula definition and amendment F2.** Use the gate expression $p_i$ in
its input literals, $E(p,w)=pw+(1-p)(1-w)-pw(1-p)(1-w)$, and
$A=w_{\rm out}\prod_i E(p_i,w_i)$. A gate computes AND as multiplication,
OR as $u+v-uv$, and NOT as $1-u$. The output literal ensures a Boolean
satisfying extension exists exactly when the circuit accepts. Induction over
the gate order proves this because $E$ on bits is equality.
See `ground-truth/nw19/nw19-tseitin-arith.tex:12–29,33–45`,
`docs/DESIGN.md:163–173,194–216`, `docs/analytic/parts/part2b.tex:299–313,323–330,349–361`,
and `gt-10:148–191,1617–1623`. Use the formula's actual dimension, here
$m'$, and its formal polynomial before field-function reduction. The bound
two asserted at `gt-10:173–191` is not used. By `gt-10:84–93,1558–1569`
the construction has fan-in at most two and allows arbitrary fan-out.

## Proof

⟨1⟩1. **ASSUME** any such presentation with at most $s$ gates. **PROVE**
soundness at the source tuple. Write $N=5m+5+s=m'$. Each term in
$E(p,w)$ contains at most two factors from $p,1-p$ and two from $w,1-w$.
Thus $\deg E\le2\deg p+2\le6$ for a gate on at most two pins, and
$\deg_v E\le2\deg_v p+2\deg_v w$ for each coordinate $v$.
Multiplication adds degree bounds, including one for the output literal.
Counting consuming pins $f_v$ with multiplicity gives a coordinate bound
of $2f_v$ for a primary input and
$2+2f_v+\mathbf1_{v=\mathrm{out}}$ for a gate wire. Hence
$h:=\mathrm{inddeg}(A)\le H\le4s+3$ and $\deg A\le6s+1$.
For any submitted proof, put $P=\prod_{i=1}^5(g_i(X_i)-o_i)$,
$U=c_0-AP$, $V=c_0-\sum_j c_jz_j(1-z_j)$. Their total degrees are at
most $\max(dN,6s+1+5md)$ and $dN+2$. Indeed each index polynomial has
total degree at most $md$, and each certificate at most $dN$.
As $(2+4d)s\ge6s$, $(2+4d)5m\ge5md$, and $(2+4d)5\ge30$, the first
bound is at most $(2+4d)N-2$. The sum divided by $q$ is at most
$(2+5d)N/q<1/2$ by item 2(b). Schwartz–Zippel
(`gt-03:856–864`) bounds the probability that a fixed nonzero difference
vanishes; the union bound requires no independence. Acceptance at least
one half therefore forces both identities formally. This argument also
applies at any amended dimensions satisfying item 2(b), $1\le d=k<q$.

On the cube $V=0$ forces $c_0=0$. Each clause has some Boolean accepting
wire extension. There $A=1$, so $U=0$ forces some $g_i(X_i)=o_i$.
Boolean decoding keeps that bit (`gt-03:917–924`), hence the five
decodings satisfy every clause by the sign convention
(`gt-10:115–121,948–979`). When the circuit succinctly describes $D$ in the sense of the cited
definition, that equivalence gives exactly item 4, including that the same first two tables decode
to the accepting answers. This recovers C5, steps 1–3.

⟨1⟩2. **ASSUME** the particular clause predicate given by the source
construction. **PROVE** the stronger conservative field inequality.

⟨2⟩1. Put $b_T=\lceil\log(T+1)\rceil\ge1$ and
$\ell=\lceil\log(2T)\rceil\le b_T+1$. The original three index registers
have width $r_0=m$. Their format includes a 3-bit tag, a first subregister
$(t,i,j,k)$ of width at least $2b_T+5$, a second $(t,i,j)$ of width
at least $2b_T+3$, and a third containing at least the $b_T$ bits of $t$:
$t\in[1,T], i\in[1,7], j\in[0,T+1], k\in[1,2]$, with field widths
$\lceil\log(c+1)\rceil$ for upper endpoint $c$. Thus $m\ge5b_T+11\ge16$
and $m\ge2\ell+1$. This uses the actual format at
`gt-10:696–721,722–755`, its identification with $r_0$ at
`gt-10:1036–1045`, and the choice $\ell'=r'=r_0$ at `gt-10:1219–1238`.

⟨2⟩2. Let $L=2^\ell$. At all five index registers zero, take $o_4\ne o_5$.
The inner predicate accepts by its last equality branch
(`gt-10:1043–1060`). Thus the all-in-range branch of the padded predicate
accepts (`gt-10:1160–1173`). Choose $o_1=o_2=1$ so that the *even*
out-of-range branches printed there are false. Flip any single one of
the $m-\ell$ high bits of either of the first two indices. Exactly that
index is now even and at least $L$. The all-in-range branch and all
four padding branches reject. Hence **every** one of those $2(m-\ell)$
input bits influences the output. If the even/odd blank convention is
reversed, choose both signs zero for the same argument. In the output
cone with $r$ gates and $p$ distinct used primary inputs the underlying
connected graph has at least $r+p-1$ edges and at most $2r$ consuming
pins. Thus $s\ge r\ge p-1\ge2(m-\ell)-1\ge m$. This derives the dimension
comparison used at `gt-10:2961–2963` for the displayed predicate without
assuming that isolated input wires count as gates.

⟨2⟩3. Consequently $s\ge16$, $N\le6s+5\le7s$. Since $\gamma\ge1$,
$a'>1$ and $b'<1$, item 2(a) gives $k\ge4\log s=:u$. Both $2^{-t}$ and
$t2^{-t}$ decrease for $t\ge2$ (differentiate). Also $\log s\le s/4$
for $s\ge16$ by equality at 16 and the derivative bound thereafter.
Hence
$$
 (H+5k)N/2^k\le (4s+3+20\log s)7s/s^4
 \le70/s^2\le70/256<1/2.
$$
This strengthens C5's sufficient large-$s$ test. Step 2 uses the format
and the listed padding branches. The stand-alone existential proposition
at `gt-10:1225–1247` does not specify those branches.

⟨2⟩4. **AMENDMENT (blank signs, independent of degree).** At
`gt-10:948–974` index zero is the first coordinate and $o=1$ means a
positive literal. A branch accepting for one fixed index and sign,
independently of the four other literals, enforces precisely that bit
equal to that sign: choose the other signs to falsify all four. But
`gt-10:1054–1057,1169–1172` force zero on even tail indices and one on
odd indices. Starting at the even offset $2T$ or $L$, that is $(01)^*$.
The source requires $(10)^*$ at `gt-10:218–224,1094–1103,1183–1187`.
For every accepting instance the prescribed answers therefore violate
a literal outer padding clause, since $m>\ell$ by step 2.1. Step 1
implies no proof with those encodings passes the literal circuit with
probability one, regardless of fan-out.

For a concrete failure also of the *decoded-answer* conclusion, choose the
accepting family of step 3 with $T$ a power of two, so $L=2T$. Take the
two original prefix encodings up to $2T$ and the witness guaranteed by
`prop:standard-succinct-sat` (`gt-10:236–272`); use the same satisfying
3SAT assignment in all three witness blocks. Append $(01)^{(2^m-L)/2}$
to the first two blocks. These five tables satisfy the literal predicate:
the old 3SAT and equality branches hold as described next, there is no
inner tail, and the outer tail has exactly its demanded bits. Normalize
the circuit by the two-NOT construction of step 4.2, keeping these
literal signs; take a public budget of $4(5m+5+s_0)-5m-5$ for the
normalized gates so the padded shape is valid. Its $h\le6$ and the
paper's least odd $k$ exceeds seven by 2(b) ($m'\ge16$). Step 5's
honest-table construction therefore accepts everywhere. For the empty-prefix
family, $a=\mathrm{dec}(g_1)=(10)^T(01)^{(2^m-2T)/2}$ contains a blank
followed by an encoded one, since $2^m>2T$. In the encoding of any binary
prefix, every symbol after the first blank is blank. Thus this $a$ violates
item 4(a) for every prefix length, and item 4(c) fixes $a$ to this decoding.
This is separate from step 1's
unconditional algebraic implication.

For the corrected generator, in **both** places make the sign equal one
at even tail indices and zero at odd indices. Here is a derivation of the
semantic contract for these branches. In the unpadded predicate
(`gt-10:1036–1060`), the last two branches enforce that the three witness
tables are identical: for each equal pair of indices they prohibit the
two unequal bit pairs, since either choice of opposite signs is possible
and all other signs are free. The first branch then enforces exactly the
3SAT clauses on that common witness $w$; free signs in the first two
blocks recover each original clause. The second and third branches by
the same opposite-sign check enforce $a[i]=w[i]$ and $b[i]=w[2T+i]$
for $0\le i<2T$. The remaining four corrected branches force the blanks
from $2T$ up to $L$. Satisfaction of a union of clause predicates is
satisfaction of the conjunction of the clauses from each branch, even
if the predicates overlap. The converse follows by satisfying each branch
with these equalities and tail bits. The iff for prefixes is now exactly
`prop:standard-succinct-sat`, `gt-10:236–272`, applied to the first $4T$
bits of $w$; it supplies the remaining bits in the forward construction
and reads the existing witness in the converse. For the outer padding,
all-in-range indices impose the old formula, and the four corrected
out-of-range branches force the additional blank symbols on the first two
blocks. The three witness blocks already have width $m=r_0$ here.
This proves the iff with $2^m$-bit answer words in both directions. The
correction merely swaps which of the two indicated signs is required;
using signed pins it costs no gates. It preserves the width argument of
step 2.2. Steps 3–6 may therefore use the *corrected* predicate throughout.

⟨1⟩3. **PROVE** that the honest-degree requirement can fail even with this
clause predicate. Fix a decider accepting the empty prefixes and empty
questions in a fixed number of steps, $n=Q=\gamma=1$, $\sigma=|D|$,
and let $T$ run through powers of two above that runtime. Start with any
of the paper's gate presentations of the constructed clause predicate
and its size budget $s_0$. Set $J=5m+5+s_0$. With $u$ the original gate
output, form $J$ distinct gates $v_j=u\land u$ and OR their outputs
in a binary tree. The new output is the old predicate on every Boolean
input. Use the padded budget $s_b=4J-5m-5=s_0+3J$ and dimension $N_b=4J$.
Only $2J-1$ gates are added. This is one uniform generator for all
specifications (the specialization just picks its failing inputs).
The wrapper is polynomial-time, its parameters are independent of $x,y,D$
apart from the length bound, and it preserves the proposition's shape
and meaning. Even pruning removes none of the wrapper gates.

Each new equality has arithmetic gate expression $u^2$. The coefficient
of $p^2$ in $E(p,v_j)$ is $v_j(1-v_j)$, so each contributes exactly four
to the degree in the **wire coordinate** $u$. Every other gadget is a
nonzero polynomial (at a consistent Boolean evaluation its equivalence
is one); the output literal is a nonzero indeterminate. In the polynomial
ring over any field leading coefficients multiply, so $\deg_u A\ge4J$.
Here one wire may feed both pins of a gate, and a distinct-input version
uses $J/2$ pairs $u\land y$, $u\land\neg y$ for a primary input
$y$, whose OR still equals $u$ and whose nonzero quadratic coefficients
$y^2v_j(1-v_j)$ or $(1-y)^2v_j(1-v_j)$ in $u$ give $\deg_u A\ge2J$,
with $2\cdot2^j>2(1+C)(j+2)+1$ again holding eventually.

For clarity, let $C=\lceil3a'/b'\rceil+8$ and let $L_b=\log_2(4J)$.
The candidate odd $K_b=2(1+C)L_b+1$ satisfies all four field predicates
by the inequalities of step 5 below with $\gamma=1$, $N=4J$ and $s=s_b$.
Thus $k_{\rm paper}\le K_b$. Since $2^m\ge2T$, the powers of two $J$
are unbounded. For all $J=2^j$ with $4\cdot2^j>2(1+C)(j+2)+1$, we have
$k_{\rm paper}<4J$ (the exponential eventually exceeds this affine
function, e.g. its doubling ratio is two). This is an explicit family
indexed by $T$ and the computable budget of the starting generator; it
works for every permitted fixed pair of low-degree constants.

For *every* collection of submitted index tables, $P$ is a nonzero
formal polynomial, since each $g_i$ is independent of its sign indeterminate
$o_i$. It is independent of $u$. Thus $AP$ has $u$-degree at least $4J$
and $c_0$ has $u$-degree at most $k_{\rm paper}$. The formula identity is
impossible. Step 1 bounds the acceptance probability strictly below one
half even though the specified decider accepts. The subcircuits in
`gt-10:797–822,1036–1075,1151–1173` are described by predicates and
polynomial size/time estimates; no pin ordering, optimizer or fan-out cap
selects a unique layout. The witness above is a legal realization, not a
claim that a uniquely identified unmodified machine emits those gates.

⟨1⟩4. **AMENDMENT. Define** one generator and tuple. We give public
integer size bounds so that even the compressed tuple can be computed
without running a circuit generator on $D,x,y$. Let $\ell(v)$ now denote
binary bit length (the $\ell$ in step 2 was an index width). Set
$$
 Z=2+\ell(T)+\ell(n)+Q+\sigma,\qquad U=B(1+\ell(T)+\ell(\sigma)),
 \qquad R=A_0 Z^e .
$$
Here $B,A_0,e\ge1$ are **fixed integers**: take any witnesses to
$m_0(T,\sigma)\le U$, and to $s_0$, the circuit generation time and the
original dimension-computation time all being at most $R$, for the one
fixed blank-corrected starting generator (enlarge the time coefficient for
the fixed sign substitutions) from `gt-10:1225–1247`. Such integers exist:
bound each polynomial there by the sum of absolute coefficients times
$(1+\text{sum of arguments})^{\text{total degree}}$, enlarge to cover its
constant factor and finite initial cases, and take maxima and integer
ceilings. Here $m_0,s_0$ denote the original dimensions. These witnesses
depend only on the chosen machines, encodings and time model. The paper
does not assign numerical coefficients to those polynomials. To remove
choice one may take the least admissible $B$, then the least admissible $e$
and least $A_0$ for that $e$. They are constants of a fixed machine, never
computed by testing arbitrary deciders.

Use the following explicit parameters (write $M_c$ for index **width**):
$$
 M_c=2^{\lceil\log U\rceil},\quad
 W=R+5M_c+40,\quad
 N=2^{\lceil\log(5M_c+5+3W+1)\rceil},\quad S=N-5M_c-5.
$$
Write $C=8+\lceil3a'/b'\rceil$, $L=\log_2N$, $K=2(\gamma+C)L+1$.
Our tuple in the paper's order is
$$
                 (2^K,\ M_c,\ K,\ N,\ S).
$$
Here $M_c<2U$ and $N<2(3R+20M_c+126)$. No real-valued logarithm
comparisons are required at runtime: ceilings of binary logarithms of
integers are bit lengths of their predecessors (with value zero at one).

⟨2⟩1. **PROVE** the lift to width $M_c$ preserves the encoding contract.
Run the blank-corrected generator of step 2.4. For each of its five index registers feed it the
low $m_0$ bits of the new index; let $t_i$ be the OR of the remaining high
bits. If there are no high bits use the original circuit. Otherwise return
one when either (i) all $t_i=0$ and the old output is one, or (ii) for
$j=1$ or $2$, $t_j=1$ and the sign $o_j$ equals the required blank-padding
bit at that index. With zero-based indices and $\mathrm{enc}_\Gamma(\sqcup)=10$
this bit is one minus the least significant bit
(`gt-10:218–224,948–962,1194–1216`). This specifies the sign directly
from the desired word, independently of the odd/even wording of the source.
The first branch includes precisely all original clauses on the original
subblocks. Each tail bit in the first two blocks is forced: hold its index
and matching sign fixed, choose arbitrary indices in the other blocks,
and select each of their signs to falsify its literal. Conversely setting
the tail bits to their required values satisfies all new clauses regardless
of the witness tails. The old block length $2^{m_0}$ is even, so the
concatenation is precisely the encoding filled with blanks to
$2^{M_c-1}$ symbols. The witnesses can be extended with arbitrary tail
bits. This proves both directions, for each fixed pair of answer words.

⟨2⟩2. **PROVE** the gate budget. Five high-bit OR trees use at most
$5M_c$ gates. The all-low test needs at most four ORs and one NOT, plus one
AND with the old output. For either tail use an XOR of the sign and the
least significant bit (two NOTs, two ANDs and one OR), then one AND.
Two further ORs combine the branches. This uses at most $20$ additional
gates beyond the five trees. If necessary turn a primary output into
a gate with two NOTs. Constant wires, if used as fixed pins, have degree
zero; a constant output can also be formed from a bit and its negation.
All fit in $W$. As in Figure `pcpverifier`, the starting basis is binary
AND/OR with literals or unary negations. A signed pin can stay signed
when rerouted; it is one use of its underlying signal.

Prune gates outside the output cone. For each signal of fan-out $f>2$,
insert $f-2$ Boolean copies in a chain; assign one consumer and the next
copy to each successive signal until the last signal serves two consumers.
Implement each copy by two NOTs. Schedule the chain directly after its
producer (before all original gates for a primary input). If $r$ original
gates remain and $p$ pins are consumed, $p\le2r$. The number of copies is
$t=p-\sum_v\min(f_v,2)$. If $t>0$, all $r-1$ nonoutput gates use at least
one unit of the sum, and a signal of fan-out greater than two adds a further
unit. Hence $t\le p-r\le r$. The case $t=0$ needs no estimate. At most
$3r\le3W\le S$ gates result, with fan-out at most two on all wires and
zero on the output. Padding to $S$ means unused *coordinates*, not extra
consuming gates. Thus $H\le6$ by step 1 (the output contributes three,
each primary at most four). This proves the copy bound directly for the
paper gate basis, without a primitive-copy cost assumption.

⟨1⟩5. **PROVE** parameter admissibility and perfect completeness.
For any power of two $N\ge 2$ and $1\le S\le N$, the above $K$ is odd,
$K\ge16$, $K\ge(\gamma+3a'/b')\log S$, and $K/2\ge(1+\gamma)L$.
Moreover $2^{K/2}>2(7+5K)$: this holds at 16, and for each integer
increment the left side grows by $\sqrt2$ whereas the right side grows
by a factor at most $1+5/87$. In particular $K\le2^{K/2}$, so
$$
  (7+5K)N/2^K<1/2,\qquad
  KN/2^K\le 2^{L-K/2}\le N^{-\gamma}\le S^{-b'\gamma}.
$$
Both $M_c$ and $N$ divide $2^K$ since they are powers of two at most $2^K$.
Thus the four source inequalities, the stronger structural test, and
$1\le K<2^K$ all hold. Choosing an explicit exponent replaces least-odd
minimality. Merely increasing $k$ to a constant floor with the original
unrestricted fan-out would still fail on step 3's family.

Given an accepting pair, the padded semantic equivalence and step 4 give
five satisfying tables. For a table $a$, use the multilinear interpolation
$g_a(X)=\sum_v a[v]\prod_{j:v_j=1}X_j\prod_{j:v_j=0}(1-X_j)$, summing over
Boolean indices. It agrees with $a$ there. Form $c_0=AP$ from the five
interpolations. Since index blocks and signs are disjoint, $P$ adds at
most one to any coordinate degree; thus $\mathrm{inddeg}(c_0)\le7\le K$.
On a Boolean point $A=0$ or the satisfied clause has some matching sign,
so $c_0=0$ on the cube. Divide monomials successively in coordinates:
for exponent $v\ge2$ replace $z_i^v$ by
$z_i^{v-1}-z_i^{v-2}z_i(1-z_i)$. Accumulate the second term's coefficient
in $c_i$ and continue with the first. Exponents only decrease. After the
last coordinate the remainder is multilinear and vanishes on the cube.
Writing it as $f+z_i g$ and restricting to $z_i=0,1$ proves inductively
that this remainder is zero. Thus $c_0=\sum_i c_i z_i(1-z_i)$ formally
with each quotient's individual degree at most seven. Both tests accept
every field point, with the required first two encodings. Step 1 supplies
soundness for the amended tuple.

⟨1⟩6. **PROVE** the resource bounds and identify the constants.

⟨2⟩1. The source constants of `lem:ld-soundness` are $a\ge1$ and
$0<b\le1$, independent of the field, dimensions, tuple arity, error,
strategy and input machines (`gt-07:413–440`). For game errors in $[0,1]$
one may take $a'=\lceil a\rceil+1$, $b'=1/(\lceil 1/b\rceil+1)$:
raising the front constant and power of $dm t\ge1$ and lowering the three
decay exponents enlarges the bound in line 415. Alternatively keep any
fixed strict pair specified at `gt-10:1402–1403`. Only the single integer
$C$ depends on them in the amended algorithm. The downstream constants
also called $a,b$ in `thm:ar` are a different pair
(`gt-10:2097–2109,2952–2990`); they do not occur in the PCP verifier.
The choices $a''=\max(2a'c^{a'},3a')$, $b''=b'$ in lines 2961–2975
there concern a quantum error estimate. For the corresponding polynomial
prefactor with our tuple, $S\ge N/2$ (since $3W\ge5M_c+5$),
$K\le (2C+5)\gamma N$, and $N+6\le2N$. Therefore
$KN(N+6)\le16(2C+5)\gamma S^3$. One may use $c=16(2C+5)$ in that
intermediate estimate. No quantum theorem for a changed verifier is used
to prove a classical PCP property.

⟨2⟩2. The exact field size is $q=2N^{2(\gamma+C)}$ and $d=K$. The full
proof contains $5q^{M_c}+(N+1)q^N$ field elements. In bits it has length
at most $K(N+6)2^{KN}$, with the exact count obtained by multiplying the
field-element count by $K$. One uniform query uses $KN$ random bits; its
answer is $K(N+6)$ bits. These formulas follow by counting the table
arguments in `gt-10:1429–1453` and using the bijective $K$-bit encoding
at `gt-03:669–679`. The PCP portion of a single typed line question needs
at most $(2N+1)K$ bits and its coefficient-list answer at most
$(N+6)(NK+1)K$ bits: use arity one or $N+6$, dimension $M_c$ or $N$,
axis degree $K$ and diagonal degree at most $NK$
(`gt-07:320–345`, `gt-10:1983–2002`). The ambient seed of the typed
PCP sampler uses $(2N+6)K$ bits by `gt-10:1895–1913`.
These are polynomial query and answer lengths in $Z,\gamma$.
The whole table is exponential in $KN$; the field size is polynomial in
$N$ for fixed $\gamma$, while its bit length is polynomial uniformly in
$\gamma$. The verifier never writes the table.

**A repair measured against the actual source tuple.** When the old public
$m_0,s_0$ have already been obtained, there is also a smaller-budget
choice with universal relative overhead. Put $N_0=5m_0+5+s_0$,
$M_c=2^{\lceil\log m_0\rceil}$, $N=16N_0$, $S=N-5M_c-5$, and use
the same $K$ rule. The high-bit ORs in step 4.2 have fewer than $m_0$
new bits per register, so before fan-out reduction there are at most
$s_0+5m_0+40$ gates. Since $M_c\le2m_0$,
$5M_c+5+3(s_0+5m_0+40)\le25m_0+3s_0+125\le16N_0$
(the difference in the last inequality is $55m_0+13s_0-45>0$).
Steps 4–5 therefore apply. For the source's displayed construction,
$N_0\le7s_0$, $s_0\ge16$ by step 2. Hence
$\log N=4+\log N_0\le3\log s_0$.
With $u=3a'/b'>3$, $C\le u+9$ and
$(\gamma+C)/(\gamma+u)\le1+9/(\gamma+u)<13/4$.
Using item 2(a), $K\le(39/2)k_0+1\le21k_0$ for the original exponent
$k_0$. Consequently the amended field has size at most $q_0^{21}$;
both PCP query and answer have at most 336 times their original bit lengths.
If $P_0$ is the original full proof length in bits,
$P_0\ge k_0(N_0+1)q_0^{N_0}$. The new proof uses at most
$21k_0(16N_0+6)(q_0^{N_0})^{336}\le336P_0^{336}$ bits.
This alternative inherits the padded proposition's parameter-computation
cost, polynomial in the numerical $\sigma$; the public envelopes of step 4
also give compact-input computation as follows.

⟨2⟩3. The compact tuple $(K,M_c,K,N,S)$ with its first coordinate
interpreted as the exponent can be computed in time polynomial in the
binary lengths of $n,T,Q,\sigma,\gamma$: fixed-exponent integer powers,
additions, bit lengths and shifts giving $N,M_c$ all involve integers of
$O(1+\log Z+\ell(\gamma))$ bits, with constants depending on $A_0,B,e,C$.
For literal binary $q$, append $K$ zeros to a one in time $O(K+1)$.
The original unqualified assertion in the full definition, lines
1419–1422, fails for literal binary output: fix any displayed construction
and $s\ge16$ from step 2, then vary $\gamma$. Item 2(a) requires
$\Omega(\gamma\log s)$ output bits for $q$ alone. The compressed version
above does not rely on the source's least-odd comparison oracle or on a
polylogarithmic-in-$\sigma$ implementation of its size-parameter algorithm.

⟨2⟩4. For explicit polynomial substitutions put
$F=2(3R+40U+126)$ and $G=2(\gamma+C)\lceil\log F\rceil+1$.
Thus $N<F$ and $K\le G$. The initial generator runs in time $R$.
The additional circuit work is polynomial in $F$: store the list of gates
and their at most two predecessors, scan in reverse topological order for
live gates, enumerate the consumers per producer by scans, emit the chains
and relabel pointers by scanning the old-to-new list. The lists have
$O(F)$ entries and $O(\log F)$ bits per gate identifier. Even repeated
full scans per pointer and copying these lists are bounded by $O(F^4)$
bit steps. At a sampled point each gate's two input literals can be read
from $z$ by scans; the arithmetic gadget uses at most 16 field operations
(including both signed pins and multiplication into the product). Allowing
one multiplication by the output, five sign differences and products, and
four operations per zero-test term gives at most $24N+16$ field operations.
For field setup take a fixed $A_f,e_f\ge1$ bounding the deterministic
basis constructor's time by $A_f(1+K)^{e_f}$, which exists by
`lem:efficient_basis`, `gt-03:702–711`. With its $K$ binary $K\times K$
matrices, a product uses $O(K^3)$ bit operations by explicit sequential
matrix-vector products and XORs (`gt-03:684–700`); allowing tape copies
and scans costs $O((1+K)^5)$ per operation. Scanning the view and lists
per gate/term also fits $O((F+G+1)^6)$. Thus one bound for PCPVerifier is
$$
 O\big(R+A_f(1+G)^{e_f}+(F+G+1)^6\big)
   =\mathrm{poly}(\log T,\log n,Q,\sigma,\gamma).
$$
The absolute overhead in the $O$ is for a fixed choice of tape/list and
field routines. It depends on no specification. Uniformity also holds for
$|D|<\sigma$.

⟨2⟩5. The six low-degree sampler/decider components are well-defined since
both dimensions divide $q$ (`gt-07:33–36,477–489`; for the original tuple
item 2(d) mentions only $m'$). Choose fixed $A_L,e_L\ge1$ so the maximum
of the marginal evaluation time and the decision time in that lemma is
bounded by $A_L(1+r+d+t+k)^{e_L}$ for dimension $r$, degree $d$, arity $t$
and exponent $k$. Their existence and dependence only on those fixed
algorithms follow by the polynomial-envelope argument of step 4.
Each such call now costs at most $A_L(2F+2G+7)^{e_L}$; for a marginal
alone use $A_L(1+F+G)^{e_L}$ enlarging the same constants to dominate the
lemma's two-variable polynomial. There are finitely many fixed types (18)
and branches (`gt-10:1887–1895,1919–1937,1983–2002,2004–2064`).
Copying registers and generating the point consume polynomial time in
$F,G$. The public dimension computation uses only $n,T,Q,\sigma,\gamma$,
so there is no new dependence of the sampler on the contents of $D,x,y$.
This proves polynomial overhead in the parameters of the PCP theorem for
both stages. Adding the unchanged oracularized routines as at
`gt-10:2123–2139,2152–2186` gives the final polynomial in
$((\lambda n)^\mu,|D|,\gamma)$ under `gt-10:1812–1823`:
$Q=(\lambda n)^\mu$ and $\log T=\mu\lambda n\le2Q$ for $\lambda n\ge2$
(using $\mu\le2^{\mu-1}$). At $\lambda n=1$ those formulas give $Q=1$
and $\log T=\mu$, so the derived bound retains $\mu$ there.

**Scope of the time substitution.** The sharper intermediate equality
$\mathrm{poly}(\log T,\log n,Q,|D|,\gamma)=\mathrm{poly}(\log T,|D|,\gamma)$
at `gt-10:2156–2162` does not follow uniformly in $\mu$: at
$\lambda n=2$, $Q=2^\mu$ and $\log T=2\mu$. Our explicit public envelope
actually has $N\ge R\ge Q$, so writing a full point already costs at
least $Q$ bits for that choice. With fixed $\mu$ the stated substitution
is polynomial with exponent depending on $\mu$. Neither this sharper
sampler-only simplification nor assertions about quantum soundness are
conclusions of `thm:pcp-decider`. Its item 2 and its two semantic
conclusions above hold uniformly. **QED.**

## Leaf inventory and scope delta

- **ASSUMED (theorem inputs only).** Positive input integers, $Q\le T$,
  $|D|\le\sigma$, $|x|,|y|\le Q$; for completeness, the specified
  accepting prefixes; for soundness, the submitted fixed low-degree
  tables and the stated probability under a uniform field point.
  The original presentation uses the gate and output convention of C5.
- **CITED (mathematical imports).** `prop:standard-succinct-sat` supplies
  the semantic iff and the size, time and parameter bounds (`gt-10:236–272`).
  The displayed subcircuits and padding supply the size and time estimates
  (`gt-10:757–822,1061–1075,1151–1159,1238–1246`) and the padded shape
  ($5m+5+s$ a power of two, $2^m\ge2T$, `gt-10:1238–1242`).
  For the succinct-description relation of `gt-10:948–1006,1592–1615`,
  steps 2.4 and 4.1 prove the semantic iff for the corrected predicate,
  and step 2.4 refutes it for the literal padding branches.
  The other imports are `lem:schwartz-zippel`, `gt-03:856–864`; the existence of the universal
  low-degree constants, `lem:ld-soundness`, `gt-07:413–440` and their
  strict setting at `gt-10:1402–1403`; deterministic field construction,
  `lem:efficient_basis`, `gt-03:684–711`; sampler/decider component
  complexity, `lem:ld-complexity`, `gt-07:477–489`; oracularized
  routine costs already used at `gt-10:2152–2186` for the composite
  time substitution. All circuit, format, interpolation, counting and
  parameter comparisons used here are definitions or proved above.
- **Delta from C5 and the source.** The literal generator reverses the encoded blank tail (step 2.4).
  Its decoded-answer conclusion requires the stated semantic contract or
  the explicit two-place sign correction. The displayed generator's mandatory
  high bits settle the conservative inequality for all its inputs.
  Presentation-independent honest completeness at the unmodified tuple
  is refuted in step 3. No failure is claimed for a particular compiler
  whose gate list has not been specified. Steps 4–5 give an explicit
  presentation and tuple for every input, including a real-gate fan-out
  transformation, blank padding, both dimension divisibilities, and
  field slack. Item 2(d) requires only $m'\mid q$ (`gt-10:1409–1415`).
  The sampler on the $g_i$ uses dimension $m$ (`gt-10:1902,1922–1936`)
  and needs $m\mid q$ (`gt-07:33–35,214–218,253`), which the source tuple
  does not guarantee and the power-of-two width $M_c$ ensures.
  The universal resource bounds use explicit new constants
  in terms of the fixed witnesses to the paper's polynomial bounds.
  No TESTED instance, fan-out hypothesis or unknown asymptotic threshold
  is a proof leaf. The binary-output correction and the separate limits
  of the AnswerReduce time substitutions are in steps 6.3 and 6.5.
  At the level needed by compression this supplies the classical PCP
  implication and uniform polynomial overhead; it does not transfer the
  full quantum error theorem to an altered compiler by itself.
