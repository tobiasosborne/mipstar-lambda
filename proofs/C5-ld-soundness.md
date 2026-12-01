# C5. Soundness of the two PCP identities against low-degree proofs

## Statement

Fix any decider specification $(D,n,T,Q,\sigma,\gamma,x,y)$ in
`ground-truth/gt-10-answer-reduction.tex:1455–1476`. Thus the integer parameters
are positive, $Q\le T$, $\sigma=|D|$, and $|x|,|y|\le Q$. Use its padded
clause circuit $C$, its parameter tuple $(q,m,d,m',s)$, and the repaired NW19
formula-tree construction specified below. For **every** low-degree proof
$\Pi$ in the prescribed format, evaluate its tables at one uniform
$z\in\mathbb F_q^{m'}$. If Figure `pcpverifier` accepts with probability
greater than $1/2$, the five Boolean decodings satisfy $\varphi_C$.
In particular, writing $M=2^m$, $a=\mathrm{dec}(g_1)$ and
$b=\mathrm{dec}(g_2)$, there exist binary prefixes of lengths
$\ell_a,\ell_b\le T$ with
$$
a=\mathrm{enc}_\Gamma(a_{\rm prefix},\sqcup^{M/2-\ell_a}),\qquad
b=\mathrm{enc}_\Gamma(b_{\rm prefix},\sqcup^{M/2-\ell_b}).
$$
Item 4's computational conclusion is “$D$ halts in time $T$ and
accepts on input $(n, x, y, a_{\mathrm{prefix}}, b_{\mathrm{prefix}})$”
(using $D$ for the source's decider symbol). This includes the identification of the two
answers with the submitted proof's own decodings in item 4(c).
See `gt-10-answer-reduction.tex:1509–1530,1592–1615` (all `gt-` filenames
below are under `ground-truth/`).

**Field and circuit generality.** The algebraic conclusion about $\varphi_C$
holds for every $m,s\ge1$, every single-output circuit of the gate form below
on five $m$-bit index blocks and five sign bits with at most $s$ gates,
every admissible $q=2^k$ (positive odd $k$), and every $1\le d<q$, with
$m'=5m+5+s$. It suffices that the two differences $U,V$ in ⟨1⟩2 each have
total degree at most $q/2$. In particular, the implication holds if
$B_F,B_Z\le q/2$ (⟨1⟩2.1) or if $L_F,L_Z\le q/2$ (⟨1⟩2.2). Moreover, **the paper's actual tuple always suffices for
soundness**, even at unbounded fan-out. For that tuple acceptance *at least*
$1/2$ suffices. For the conclusion about $D$, take the circuit provided by
the cited padded succinct-description theorem or any circuit with its same
clause relation. The degree bound on honest proofs is a separate corollary.

## Definitions and source amendments

- **Field and dimensions.** The paper takes positive natural numbers and
  base-two logarithms (`gt-03-prelim.tex:4–7,19–21,662–667`).
  In `gt-10-answer-reduction.tex:1225–1247,1396–1417`, $m=m(T,\sigma)$,
  $2^m\ge 2T$, and $s=s(n,T,Q,\sigma)$ bounds the number of gates.
  $m'=5m+5+s$ is a power of two. $q=2^k$ and $d=k$, where $k$ is the
  smallest positive odd integer simultaneously satisfying
  $k\ge(\gamma+3a'/b')\log_2 s$,
  $(2+5k)m'/2^k<1/2$, $km'/2^k\le s^{-b'\gamma}$, and $m'\mid 2^k$.
  The PCP parameter definition specifies universal constants $a'>1$ and
  $0<b'<1$, independent of the specification and proof
  (`gt-10-answer-reduction.tex:1402–1403`). This is the exact field rule,
  including the tests the algebraic implication does not consume.
- **Proof and tests.** Write $z=(X_1,\ldots,X_5,o,w)$ with $X_i\in\mathbb F_q^m$,
  $o\in\mathbb F_q^5$, $w\in\mathbb F_q^s$. The five $g_i$ take only their
  own $X_i$ as input. Each $c_j$, $0\le j\le m'$, takes all of $z$.
  Every $g_i$ and every $c_j$, including $c_0$, is a fixed polynomial
  over $\mathbb F_q$ of individual degree at most $d$.
  The view is $(g_1(X_1),\ldots,g_5(X_5),c_0(z),\ldots,c_{m'}(z))$.
  Acceptance requires both equalities in ⟨1⟩2 at this same $z$.
  See `gt-10-answer-reduction.tex:1429–1453,1556–1585` and
  `docs/analytic/parts/part2b.tex:510–530`. Unused witness coordinates for a
  circuit with fewer than $s$ gates are ignored by its Tseitin formula.
- **Formula tree.** A topologically ordered gate $i$ has a local expression
  $h_i$ (AND or OR of two pins, NOT of one, or a one-pin identity when
  explicitly counting primitive copy gates). Each input pin occurs once in
  $h_i$. A signed pin is a literal `Lit(wire, sign)` with one wire leaf.
  We assume the designated output is a gate.
  The project uses $F=w_{\rm out}\wedge\bigwedge_i E(h_i,w_i)$, where
  $E(h,t)=(h\wedge t)\vee(\neg h\wedge\neg t)$. Its arithmetization $A$
  sends negation to $1-u$, conjunction to $uv$, and disjunction to
  $1-(1-u)(1-v)=u+v-uv$. These are the definitions at
  `ground-truth/nw19/nw19-tseitin-arith.tex:12–29,33–45`,
  `docs/DESIGN.md:163–173,194–216`, and
  `docs/analytic/parts/part2b.tex:299–313,323–330,349–361`.
- **AMENDMENT (F2, dimensions).** NW19's conjunction of gate equivalences
  alone is satisfied by the actual wire values on *every* input. Conjoining
  the output literal implements the accepting-extension contract. Read
  $F(x,w)$ at `gt-10-answer-reduction.tex:152–158`. At lines 160–171 the
  domain for a generic formula on $m$ variables is $\mathbb F_q^m$. In this
  application the formula has $m'$ variables, so its domain, both identities'
  domain, and the cube in the zero test all have dimension $m'$ (also correct
  line 1712). Only an individual index block has dimension $m$.
- **Degrees and decoding.** Use formal coefficients, with degree of zero
  $-\infty$, maximum coordinate exponent for individual degree, and maximum
  sum of exponents for total degree. Assign any nonnegative upper bound to
  the zero polynomial where a degree budget is required. Individual-degree
  $d$ tables have representatives with each exponent at most $d<q$.
  Products are formed in the polynomial ring without reduction by
  $z_j^q-z_j$. At a Boolean index $u$, $\mathrm{dec}(g)[u]$ keeps $g(u)$
  when it belongs to $\{0,1\}$ and otherwise returns zero.
  See `gt-03-prelim.tex:835–846,873–891,917–924` and
  `docs/DESIGN.md:240–286,324–359`.

## Proof

⟨1⟩1. **ASSUME** the stated circuit and formula. **PROVE** Boolean faithfulness
and both degree accounts.

⟨2⟩1. On bits each $E(h_i,w_i)$ equals one exactly if $w_i$ equals the
gate's prescribed value. Induction over the gate order forces every used
gate coordinate to its evaluated value, and assigning those values
satisfies every equivalence. The output literal therefore gives
$C(X,o)=1\iff\exists w\ F(X,o,w)=1$ on bits. Each of the three arithmetic
operations agrees on bits with the corresponding connective, by its two-
or four-entry truth table. Induction up the tree gives $A=F$ on the cube.

⟨2⟩2. Let $N_v$ count leaf occurrences of $v$ and $H=\max_v N_v$.
A leaf has its stated coordinate bound (one for its variable and zero
elsewhere). Negation preserves the bound. At a binary node each child's
coordinate bounds add for a product, since exponents add in each monomial.
For a sum take their maximum, since cancellation only removes terms.
Thus both $uv$ and $u+v-uv$ satisfy the sum of the two children's occurrence
vectors. This proves $\deg_v A\le N_v$ for every coordinate. Counting
fan-out $f_v$ by **input pins**, including repeated pins, each consuming
gate contributes two copies of that pin in $E$. Each defined gate wire
occurs twice more in its own equivalence. Hence
$$
 N_v=2 f_v\quad\text{for an input (including signs)},\qquad
 N_{w_i}=2+2 f_{w_i}+\mathbf1_{i={\rm out}}\quad\text{for a gate}.
$$
Unused padding has count zero. Write $h$ for the maximum individual degree
of $A$ (use zero for $A=0$). Thus $h\le H\le 2\max_v f_v+3$. Either
$h$ or $H$ can serve as the $\deg_F$ upper bound in the soundness calculation.
The project predicate uses $H$.

⟨2⟩3. Each gate gadget has at most $2(2+1)=6$ variable leaves and the output
adds one. In particular $\sum_v N_v\le6s+1$, so $\deg_{\rm tot} A\le6s+1$.
This bound applies even when one variable accounts for many leaves.

⟨2⟩4. **AMENDMENT (F1).** The bound two at
`gt-10-answer-reduction.tex:173–191,1633–1634,1744–1755` fails for this
tree. Take $h_1=x_1x_2$, $h_2=w_1x_3$ (two AND gates). In the arithmetic
gadget $E(h,t)=ht+(1-h)(1-t)-ht(1-h)(1-t)$, the coefficient of $t^2$ is
$h(1-h)$ and that of $h^2$ is $t(1-t)$. Thus the coefficients of $w_1^2$
in the respective gadgets are $h_1(1-h_1)$ and $x_3^2w_2(1-w_2)$.
Both are nonzero formal polynomials even in characteristic two. Their
product times $w_2$ is nonzero in the polynomial ring over a field and
is the coefficient of $w_1^4$ in $A$. This proves the obstruction cited in
`docs/findings.md:3–14` without using a fixture.

⟨1⟩2. **ASSUME** a fixed proof of the prescribed degrees. **PROVE** the
Schwartz–Zippel bounds and the two formal identities. Put
$$
 U=c_0-A\prod_{i=1}^5(g_i(X_i)-o_i),\qquad
 V=c_0-\sum_{j=1}^{m'}c_j z_j(1-z_j).
$$

⟨2⟩1. Every factor in $U$ has individual degree at most $d$ since $d\ge1$.
Their product has individual degree at most $5d$, or at most $d$ by block
disjointness. Thus $U$ has individual degree at most $h+d\le h+5d$.
Each summand in $V$ has individual degree at most $d+2$, so the difference
has that bound too. Summing coordinate budgets over the **$m'$ variables**
gives the conservative total-degree budgets
$$
 B_F=(h+5d)m',\qquad B_Z=(2+d)m'.
$$
Increasing $h$ to $H$ preserves these bounds. Subtracting $c_0$ up to sign
has already been accounted for because $\mathrm{inddeg}(c_0)\le d$.

⟨2⟩2. Counting total degree directly gives the budgets
$$
 L_F=\max\{dm',6s+1+5md\},\qquad L_Z=dm'+2 .
$$
Each $g_i$ has total degree at most $md$, and $o_i$ has degree one,
at most $md$. Add five such bounds to ⟨1⟩1.3. Each $c_j$ has total degree
at most $dm'$ and multiplication by one quadratic adds only two to that
total. Taking maxima accounts for addition and subtraction.

⟨2⟩3. Let $E_U$ be the event that $U$ is formally nonzero and $U(z)=0$,
and define $E_V$ analogously. Schwartz–Zippel says that two unequal
polynomials of total degree at most $L$ in $r$ variables over $\mathbb F_q$
agree on a uniform point of $\mathbb F_q^r$ with probability at most $L/q$
(`gt-03-prelim.tex:856–864`). Apply it to $(U,0)$ and $(V,0)$ separately
with $r=m'$ in both cases. This gives bounds $L_F/q,L_Z/q$, respectively,
or $B_F/q,B_Z/q$ by ⟨2⟩1. For a formally zero difference its event is
empty. A budget at least $q$ yields the trivial bound one. For a budget
below $q$, all coordinate exponents of the difference are below $q$, as
in the source's polynomial convention.

⟨2⟩4. Acceptance requires $U(z)=V(z)=0$. If *either fixed difference*
is nonzero, acceptance is contained in the zero set of that difference.
Consequently individual budgets at most $q/2$ force $U=V=0$ whenever
acceptance exceeds $1/2$. This implication uses the two separate bounds. For example their sum can exceed $1/2$ on the
passing sampled parameters (see the delta).

⟨2⟩5. For the actual field choice one can also give the requested **union
bound**. For $d\ge1$, $2+4d\ge6$ and $2+4d\ge d$. In $m'=s+5m+5$,
multiply the three summands by $2+4d$ to obtain
$(2+4d)m'\ge6s+5md+3$. Also $(2+4d)m'\ge dm'+2$. Hence
$L_F\le(2+4d)m'-2$, and
$$
 \Pr(E_U\cup E_V)\le (L_F+L_Z)/q
 \le (2+5d)m'/q < 1/2
$$
by $d=k$ and item 2(b) of `def:pcpparams`. No independence assumption
enters. If at least one identity is false, every accepted point lies in
this union. Thus acceptance even at $1/2$ forces both formal identities.
This use of the paper's *numeric* numerator follows from the total leaf
count, without its claimed individual degree two.

⟨1⟩3. **ASSUME** $U=V=0$. **PROVE** the conclusion for the very same
submitted $g_i$.

⟨2⟩1. At every Boolean $z$, all $z_j(1-z_j)$ vanish. Hence $V=0$ gives
$c_0(z)=0$. Take any clause of $\varphi_C$ with Boolean indices $X_i$
and signs $o_i$. Clause membership means $C(X,o)=1$ and literal $i$ is
true exactly when its assigned bit is $o_i$
(`gt-10-answer-reduction.tex:115–121,948–979,1592–1601`). By ⟨1⟩1.1 there
exists Boolean $w$ with $A(X,o,w)=1$. At this point $U=0$ implies
$\prod_i(g_i(X_i)-o_i)=0$. A field has no zero divisors, so some
$g_i(X_i)=o_i\in\{0,1\}$. Decoding preserves that particular value.
The five fixed decoded tables therefore satisfy every clause, even if
other entries of the submitted polynomials take non-Boolean values.

⟨2⟩2. Take these tables in order as $a,b,u_3,u_4,u_5$. By the cited padded
succinct-description guarantee (`gt-10-answer-reduction.tex:981–1006,
1225–1247,1603–1615`), applied to this $a,b$ and the three exhibited
witnesses, the two encodings, length bounds and accepting computation in
the statement follow. This is the low-degree conditional implication used
in the game check of AnswerReduce within Compress
(`gt-10-answer-reduction.tex:2891–2915`). **QED.**

## Certificate, fan-out and parameter corollaries

⟨1⟩4. **ASSUME** five satisfying Boolean tables. **PROVE** the general
zero-basis and honest degree claims behind the C2 dependency.

⟨2⟩1. Extend each table $a_i$ by
$g_i(X)=\sum_{u\in\{0,1\}^m} a_i[u]\prod_{j:u_j=1}X_j
\prod_{j:u_j=0}(1-X_j)$. Each term is multilinear and at a Boolean point
only its matching indicator is one. Define $c_0=A\prod_i(g_i(X_i)-o_i)$.
For each coordinate, at most one factor in this product after $A$ involves
that coordinate, with degree at most one. Hence $\deg_v c_0\le\deg_v A+1$
for nonzero $A$, and more precisely the increment on a wire coordinate
is zero. If $A=0$ the product is zero. At a Boolean point with $A=0$,
$c_0=0$. At one with $A=1$ the clause is present and the satisfying
assignment matches at least one sign, making $c_0=0$ there too.
Conversely a Boolean assignment with this product zero throughout the cube
satisfies every clause by ⟨1⟩3.1. This is the general correspondence
underlying `gt-10-answer-reduction.tex:1662–1717` and
`docs/analytic/parts/part2b.tex:411–447`.

⟨2⟩2. For every formal polynomial $p$ on $m'$ variables with nonnegative
coordinate degree budgets $D_j$, process the variables in order.
Starting with remainder $p$, for each monomial $a u z_i^e$ with $u$
independent of $z_i$ and $e\ge2$, use
$$
a u z_i^e=a u z_i^{e-1}-a u z_i^{e-2}z_i(1-z_i).
$$
Append $-au z_i^{e-2}$ to quotient $c_i$ and retain the first term in the
remainder. Expansion verifies the equality over every field. Processing
each monomial separately takes at most $e-1$ such steps at this variable
before collecting like terms. It only lowers exponents. Thus after stage
$i$ the remainder has degree at most one in the first $i$ variables and
$p=\sum_{j\le i}c_j z_j(1-z_j)+r_i$ coefficientwise. The accumulated $c_i$
has $\deg_j c_i\le D_j$ for every $j$, $\deg_j c_i\le1$ for $j<i$, and
$\deg_i c_i\le D_i-2$ when $D_i\ge2$. For $D_i<2$ it is zero.

⟨2⟩3. The final multilinear remainder $r$ agrees with $p$ on the cube.
A multilinear polynomial zero throughout a Boolean cube is formally zero:
in zero variables this holds for a constant. In positive dimension write
it as $S+z_{m'}T$. The restrictions at zero and one give vanishing of
$S$ and $S+T$ on the smaller cube, hence by induction both are formally
zero. This gives $T=0$ as well. Thus $r=0$ exactly when $p$ vanishes on the
cube. Taking $p=c_0$ of ⟨2⟩1 proves existence of all the certificate
polynomials with the stated bounds. These steps prove the project rewrite
of `docs/DESIGN.md:324–359` and `docs/analytic/parts/part2b.tex:449–499`
in the formal ring (compare `gt-10-answer-reduction.tex:1281–1373`).
$d\ge h+1$ suffices for **all honest proof tables**, as does $d\ge H+1$ (within the prescribed range $d<q$).
For a submitted proof soundness assumes its degree and infers what its
own $c_j$ certify. It needs no algorithm for constructing them.
At unbounded fan-out, `def:pcpparams` does not imply $k\ge h+1$, so completeness at the paper tuple lies outside C5.

⟨1⟩5. **ASSUME** unit-cost unary identity gates are permitted for the copy
construction. **PROVE** the doubling estimate before padding.

⟨2⟩1. Discard gates without a path to the single output, preserving the
computed bit. Write $r\ge1$ for the remaining gate count and $e=\sum_v f_v$
for the number of consuming pins, so $e\le2r$. For a signal with $f>2$,
insert $f-2$ unary copies in a chain. The original signal drives its first
consumer and a copy. Each intermediate copy drives the next consumer and
the next copy. The last drives the last two consumers. Schedule these
copies after the producer and before its original consumers. Every pin
receives its old value and every resulting fan-out is at most two.

⟨2⟩2. The number added is $t=\sum_v(f_v-2)_+=e-\sum_v\min(f_v,2)$.
If $t>0$, the $r-1$ nonoutput gate wires each contribute at least one
to the subtracted sum, since each lies on a path to the output. Some
signal has $f_v>2$. If it is among those gate wires it contributes an
additional unit, and if it is an input it contributes at least one other
unit. The output has no consuming pins after pruning. Thus $t\le e-r\le r$
(and $t=0$ trivially obeys $t\le r$). There are at most $2r$ resulting
gates. The pin count increases by $t$, one per new gate, so the
gates-plus-wires metric at `gt-10-answer-reduction.tex:84–93` also at most
doubles: $t\le r$ and $t\le e$. Any fixed external wires only increase the
original size budget.

⟨2⟩3. By ⟨1⟩1.2 the resulting circuit has $h\le H\le7$. The output
of a pruned DAG actually has $f_{\rm out}=0$, giving $H\le6$ in this
case. The convenient uniform value $d\ge8$ suffices whenever $H\le7$.
This is a sufficient choice, not a lower bound on $d$ forced by $h\le7$.
The unit cost matters: `src/ir/circuits.jl:14–24` declares unary NOT and
binary AND/OR. If a copy must be implemented there by two NOTs, this
construction gives at most $r+2t\le3r$ gates, with fan-out still at most
two. Duplicating the same pin in a binary AND charges two consuming pins.
The twofold estimate is for the primitive-copy model, not an implementation
claim for this gate set. Changing the gate budget requires forming the new
$m'=5m+5+s$ and checking the tuple for that budget, including power-of-two
padding. The paper-field soundness proof uses the unmodified circuit.

⟨1⟩6. **ASSUME** $d=k$. **PROVE** the relation between the two field
predicates. The literal item 2(b) bounds $(2+5k)m'/q$ and therefore
$(2+k)m'/q$. Replacing $2$ by $H>2$ strengthens the former inequality.
For example, at $k=25$, $m'=2^{17}$, the literal numerator divided by $q$
is $127/256<1/2$, while $H=6$ gives $131/256>1/2$. This arithmetic example
distinguishes the predicates even with the shape constraint: $s=7$ and
$m=26212$ give this $m'$, and a seven-gate circuit can have $H=6$
(e.g. the six gates of `docs/DESIGN.md:810–838` followed by a unary
output negation, ignoring excess input bits). It concerns item 2(b)
alone and makes no assertion about an actual padded-decider output.

⟨2⟩1. A uniform way to establish the **separate** project predicate is
to assume $m'\le K s$ for some specified $K>0$. Every circuit as above
has $H\le4s+3$ since $f_v\le2s$. For $s\ge2$ item 2(a) implies
$k\ge3\log_2 s=:u\ge3$. Both $2^{-t}$ and $t2^{-t}$ are decreasing
for real $t\ge3$ (the derivative of the latter is
$2^{-t}(1-t\ln2)<0$). Consequently
$$
 (H+5k)m'/2^k\le (4s+3+15\log_2 s)Ks/s^3\le22K/s.
$$
Here $\log_2 s\le s$ and $3\le3s$. Thus $s>44K$ with $s\ge2$ suffices,
even without bounding fan-out by two. This avoids inferring any upper
bound on $k$ from item 2(a). For a different sufficient route, if
$H\le7$ then item 2(c) alone gives
$(H+5k)m'/q\le(5+7/k)s^{-b'\gamma}\le12s^{-b'\gamma}$, below $1/2$
for $s>24^{1/(b'\gamma)}$. A linear dimension bound is a hypothesis
of the first argument, not a necessary condition on all derivations.

## Leaf inventory

- **ASSUMED (statement inputs).** One fixed circuit of the specified gate
  form, with a gate as its designated output and a distinct $w$ coordinate
  for each gate, the specified clause relation, the output-conjoined formula-tree construction, fixed
  low-individual-degree tables with the five specified block dependencies,
  one uniform point and acceptance above the stated threshold. For the
  general-field version use the two degree-to-field inequalities. For the
  paper version these follow in ⟨1⟩2 from the specified tuple. No assumption
  of Boolean-valued $g_i$ on the cube or honesty of $c_0,\ldots,c_{m'}$.
- **CITED (mathematical imports).** Schwartz–Zippel,
  `gt-03-prelim.tex:856–864`, for the two agreement bounds. The padded
  succinct-decider proposition and its semantic contract,
  `gt-10-answer-reduction.tex:981–1006,1225–1247,1592–1615`, for the
  existence, shape and meaning of the clause circuit for $D$. Figure
  `pcpverifier` specifies AND/OR gates (`gt-10-answer-reduction.tex:1561`)
  of fan-in at most two (lines 84–93), and the padded proposition bounds
  their number by $s$ (`gt-10-answer-reduction.tex:1239–1242`).
  The strict bounds $a'>1$, $0<b'<1$ are from
  `gt-10-answer-reduction.tex:1402–1403`. The low-degree theorem states
  $a\ge1$, $0<b\le1$ (`gt-07-ldt.tex:413–416`), which also suffice for
  the estimate in ⟨1⟩6.1. All remaining source references
  specify definitions, the target theorem, or comparisons. Both the C2
  and C8 lemmas used here were derived above.
- **ASSUMED (corollaries only).** A satisfying assignment for honest
  construction, a unit-cost unary copy for the twofold circuit bound, and
  $m'\le Ks$ and sufficiently large $s$ for the item 2(a) estimate.
  The alternative tail estimate assumes $H\le7$ and its displayed threshold.
- **CITED (outside C5).** Enforcing low degree via the simultaneous low-degree
  theorem, `gt-07-ldt.tex:413–440`, and the quantum consistency, rigidity
  and lifting argument of `gt-10-answer-reduction.tex:2077–2116,2318–2328,
  2499–2505,2891–2915`. These enter the larger AnswerReduce argument.
  See `docs/DESIGN.md:760–786` and
  `docs/analytic/parts/part2b.tex:546–590,592–616`.

## Delta against the sketch

1. Output literal, two source dimension/variable typos, and the extra
   dimension slip at line 1712 are explicit. The occurrence formulas
   count pins with multiplicity. Maximum actual degree $h$ and the
   structural budget $H$ can differ. The formal two-gate example refutes
   the source's constant for this arithmetization. C2/C8 instance tests
   supply no premise.
2. The sketch's two fractions bound accidental agreement of a **fixed
   false** identity at a uniform point. Their individual thresholds imply
   both identities because acceptance requires both tests. Their sum need
   not be small. The independent total-leaf calculation gives a union
   bound below $1/2$ at the paper's original field size. Thus the literal
   predicate tagged `SOURCE_REPAIR(C8)` retains a valid *numerical* role
   despite its erroneous original degree rationale. Soundness requires
   neither copy gates nor a larger $k$. The decoded-prefix conclusion,
   including the rounding argument for non-Boolean entries, is explicit.
3. The honest $c_0,c_j$ budget is $h+1$ in place of the source's three.
   $d\ge8$ is a uniform sufficient choice when $H\le7$ and belongs to
   honest construction. Doubling uses pruning, pin counts and unit-cost
   unary copies before repadding. The paper figure and the project gate
   types give no automatic same-budget normalization.
4. `P_formula_structural` is an additional predicate in the project's
   chosen conservative calculation. Item 2(b) does not state it or imply
   it on its own. ⟨1⟩6 gives sufficient hypotheses and leaves the sketch's
   “only” unproved. DESIGN §4.1 and part2b §12 overstate what soundness
   requires when they treat this conservative check as an obligation:
   item 2(b) suffices by ⟨1⟩2.5
   (`docs/DESIGN.md:731–747`, `docs/analytic/parts/part2b.tex:557–575`).
   The parameter checker's
   `PASS`/`FAIL` behavior and the source-repair tag are **facts about the
   repository** (`docs/definitions.md:103–111`, `docs/DESIGN.md:878–891`,
   `src/verifiers/pcp.jl:31–53`, `test/tb0_core.jl:425–437`). With
   recorded $H=6,m'=16$, TB0-small gives $(6+5\cdot6)16/8=72$
   (FAIL), TB0-sampled gives $(6+5\cdot11)16/2048=976/2048$ (PASS).
   Its zero bound is $208/2048$, so the sum of the two conservative
   bounds is $1184/2048>1/2$. A completed check returning FAIL does
   not establish its inequality. The sampled row leaves growth and full
   least-odd minimality unresolved. These are arithmetic and recorded
   fixture results, not tests of the universal soundness implication.
