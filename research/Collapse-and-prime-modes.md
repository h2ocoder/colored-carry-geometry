# A superposition of integers decoheres at the prime 2

18 December 2026 · [Checks and entropy curves](../experiments/collapse_prime_modes.py)
· [Recorded output](../experiments/collapse_prime_modes_results.json)
· [Larger run](../experiments/collapse_prime_modes_deep_results.json)
· [Figure script](../experiments/collapse_prime_modes_figures.py)
· [Integers as shapes](Prime-tree-geometry.md)
· [Weighted characters](SU3-weight-lattice.md)

Penrose proposed that a superposition of two different geometries
ends by itself, after a time set by how different they are, with
no observer. This note asks whether the Collatz iteration has
exact counterparts: a state built from the primes, a sense in
which $3x+1$ is a quantum addition, and a collapse with a
computable lifetime. Each has an exact form, with one change of
cast. What ends a superposition of integers is the parity record
at the prime 2, and its lifetime is the 2-adic valuation of the
difference.

Let $T(n)=n/2$ for even $n$ and $T(n)=(3n+1)/2$ for odd $n$.
In this shortened form the loop $4\to2\to1$ is $1\to2\to1$.
Write $v_p$ for the $p$-adic valuation, $P(j)$ for prime
number $j$ and $F$ for the colored map on $\mathbb Z[\omega]$
of the [README](../README.md). Entropies are in bits.

**Exact.**

* An integer has quantum numbers, its prime exponents (§1).
* One step is the operator $\mu_2^\dagger(1+S\mu_3)$: form $n$ and
  $3n+1$ together, keep the one divisible by 2. After $k$ steps
  there are $2^k$ candidates and one survives. The colored map has
  $4^k$, weighted by the SU(3) characters of the manuscript (§2).
* With the parity word kept as a record, coherence between $a$
  and $b$ lasts exactly $v_2(a-b)$ steps (§3).
* Each step moves one bit into the record at the prime 2. At
  most $\tfrac12\log_23=0.79$ of it shows up as entanglement,
  carried at the prime 3, and $0.21$ is the average loss of size.
  Primes from 5 on are spectators (§4, §6).

**Analogy.** The lifetime law has the form of Penrose's rule, a
distance between the branches and no observer. Energy,
temperature, the three relaxation times of §5 and the comparison
with evaporation in §4 are analogies of the same kind.

**Where it stops.** The map sends basis states to basis states,
so nothing interferes. The collapse here is ordinary decoherence
and not new physics. Every theorem concerns ensembles of starts
and none concerns a single orbit (§8).

## 1. The quantum numbers of an integer

Let $\mathcal H=\ell^2(\mathbb N_{>0})$ with orthonormal basis
$\lvert n\rangle$. Unique factorization is the statement

$$
\mathcal H=\bigotimes_p\ell^2(\mathbb N_{\ge0}),\qquad
\lvert n\rangle=\bigotimes_p\lvert v_p(n)\rangle ,
$$

with the tensor product taken relative to the vacuum
$\lvert1\rangle$. This is the bosonic Fock space with one mode
for each prime, and $\lvert n\rangle$ holds $v_p(n)$ quanta in the
mode of $p$. The modes are the closed points of
$\operatorname{Spec}\mathbb Z$ and the occupation numbers are the
multiplicities of the divisor of $n$ in the
[dictionary](Prime-tree-geometry.md).

| Arithmetic | Mode language |
|---|---|
| $v_p(n)$ | occupation number of the mode $p$ |
| multiplication by $m$ | $\mu_m\lvert n\rangle=\lvert mn\rangle$, an isometry creating the quanta of $m$ |
| exact division by $m$ | $\mu_m^\dagger\lvert n\rangle=\lvert n/m\rangle$ if $m$ divides $n$, zero otherwise |
| $\log n$ | energy $H_0=\sum_pv_p\log p$ |
| $\zeta(\beta)=\prod_p(1-p^{-\beta})^{-1}$ | partition function $\operatorname{Tr}e^{-\beta H_0}$ |
| natural density | the limit $\beta\to1^+$ of the thermal state |
| completely multiplicative function | product state |
| Matula tree of $n$ | the mode labels unfolded recursively |
| $v_2(n)$ | number of leaves attached to the root |
| adding 1 | $S\lvert n\rangle=\lvert n+1\rangle$, which is not a mode operator |

**Thermal states.** This is the primon gas of Julia and Spector
(§9). At $\beta>1$ the mode $p$ holds $j$ quanta with probability
$(1-p^{-\beta})p^{-j\beta}$, independently over $p$. As
$\beta\to1^+$ this tends to $(1-1/p)p^{-j}$, the density of the
integers exactly divisible by $p^j$. A random integer is the gas
at the temperature where $\zeta$ diverges. For every set with a
natural density the thermal probabilities converge to it.

**Shapes.** The label of a mode is again a positive integer, since
the mode $P(j)$ has label $j$. So $\mathcal H$ is the Fock space
over itself. Unfolding the labels gives the Matula tree: a quantum
in the mode $P(j)$ is a branch at the root carrying the tree of
$j$, and a quantum in the mode $2=P(1)$ is a bare leaf at the
root. A square summable completely multiplicative $f$ gives the
product vector
$\sum_nf(n)\lvert n\rangle=\bigotimes_p\sum_jf(p)^j\lvert j\rangle$.
The Euler product is a tensor product. The edge phase $z^{g(n)}$
of the [spectrum note](Matula-spectrum.md) is of this kind after
damping by $n^{-\beta/2}$.

**Addition.** Since $\gcd(n,n+1)=1$, every mode occupied in $n$ is
empty in $n+1$. The two structures are tied only by
$\mu_mS=S^m\mu_m$. A Collatz step on odd $n$ behaves the same
way, because $(3n+1)/2$ is coprime to $n$ and to 3. An even step
removes one quantum from the mode 2. An odd step replaces every
quantum. The [shape note](Prime-tree-geometry.md), §5, makes this
precise: even one fixed short drop obeys no fixed algebraic
relation between the two encoded shapes.

## 2. Quantum addition: branch, then select

**Theorem 1.** Let $C=\mu_2^\dagger(1+S\mu_3)$ and
$B_c=1+S^c\mu_3$. Then $C\lvert n\rangle=\lvert T(n)\rangle$ and,
for $k\ge0$,

$$
C^k=\mu_{2^k}^\dagger B_{2^{k-1}}\cdots B_2B_1 .
$$

Expanding the product gives one term for each word
$w\in\lbrace0,1\rbrace^k$,

$$
C^k\lvert n\rangle=\sum_w\mu_{2^k}^\dagger\lvert N_w(n)\rangle,\qquad
N_w(n)=3^sn+\sum_{i=0}^{s-1}h_i,\qquad h_i=3^{s-1-i}2^{j_i},
$$

where $w$ has $s$ ones, at the positions
$j_0 < \cdots < j_{s-1}$ counted from 0. The $h_i$ are the carry
weights of the manuscript. Exactly
one numerator is divisible by $2^k$, the one for the parity word
of $n$, and its quotient is $T^k(n)$. For every other word,
$v_2(N_w(n))$ is the length of the common prefix of $w$ and the
parity word.

**Proof.** Of $n$ and $3n+1$ exactly one is even, since their
difference is odd. The operator $\mu_2^\dagger$ halves it and
annihilates the other. Next $B_c\mu_2^\dagger=\mu_2^\dagger B_{2c}$,
since both sides annihilate odd $n$ and send $2m$ to
$\lvert m\rangle+\lvert 3m+c\rangle$. Moving every $\mu_2^\dagger$
in $(\mu_2^\dagger B_1)^k$ to the left gives the product. In the
expansion the factor $B_{2^j}$ supplies the letter $w_j$. It leaves
$x$ alone or replaces it by $3x+2^j$. A one at position $j_i$ is
followed by $s-1-i$ triplings, which gives $N_w(n)$.

Let $u$ be the parity word of $n$ and let $w$ agree with $u$ on
its first $c$ letters. The running numerator after those letters is
$2^cT^c(n)$, by induction: if $T^c(n)$ is even the numerator is
left alone and equals $2^{c+1}T^{c+1}(n)$, and if it is odd the
numerator becomes $2^c(3T^c(n)+1)=2^{c+1}T^{c+1}(n)$. Hence
$N_u(n)=2^kT^k(n)$. If
$w$ first differs from $u$ at letter $c$, the running numerator
becomes $2^c$ times an odd number, either an odd $T^c(n)$ left
alone or $3T^c(n)+1$ for an even $T^c(n)$. Every later letter
multiplies by 1 or 3 and adds a multiple of $2^{c+1}$, so the
valuation stays $c$. $\square$

This is the sense in which $3x+1$ is a quantum addition. The step
does not decide between $n$ and $3n+1$. It forms both and lets the
division select. The selection never fails and never keeps two
branches, so no normalization is needed. Of the $2^k$ branches,
half are discarded at the first step, a quarter at the second,
and one is real.

**Shapes.** By §1 the valuation $v_2$ counts the leaves at the
root. Among the $2^k$ candidate trees exactly one has at least
$k$ leaves at its root, and pruning $k$ of them leaves the tree
of $T^k(n)$. A wrong candidate has exactly as many root leaves as
the number of steps for which it was right. In the polynomial of
the [shape note](Prime-tree-geometry.md) this number is the
multiplicity of the factor $X$.

![Eight candidate shapes for three steps from 7, one of them with enough leaves at the root](../media/collapse-candidate-shapes.svg)

For $n=7$ and $k=3$ the eight numerators are
$7,25,23,73,22,70,68,208$ for the words $000,001,\ldots,111$,
written with the first step on the left. Their valuations are
$0,0,0,0,1,1,2,4$. Only $208=2^4\cdot13$ passes, and
$208/8=26=T^3(7)$.

**Theorem 2.** On $\ell^2(\mathbb Z[\omega])$ let
$S_u\lvert z\rangle=\lvert z+u\rangle$ for
$u\in\lbrace1,\omega,\omega^2\rbrace$ and
$\chi(S^c)=S_1^c+S_\omega^c+S_{\omega^2}^c$. Then
$C_F=\mu_2^\dagger(1+\chi(S)\mu_3)$ satisfies
$C_F\lvert z\rangle=\lvert F(z)\rangle$ and

$$
C_F^k=\mu_{2^k}^\dagger\sum_wC_w(S)\mu_{3^s},\qquad
C_w(S)=\prod_{i=0}^{s-1}\chi(S^{h_i}).
$$

The expansion has $\sum_w3^{s(w)}=4^k$ candidate numerators
$3^sz+\sum_ih_iu_i$. Exactly one is divisible by $2^k$ and its
quotient is $F^k(z)$. A wrong candidate is divisible by exactly
$2^c$, where $c$ is the number of initial steps on which its
labels in $\mathbb Z[\omega]/2=\mathbb F_4$ agree with the true
ones.

Here $C_w$ is the weighted character of the
[SU(3) note](SU3-weight-lattice.md), §5, evaluated at
translations. The three translations commute and
$S_1S_\omega S_{\omega^2}=1$, so they form a point of the maximal
torus with operator entries.

**Proof.** The candidates $z,3z+1,3z+\omega,3z+\omega^2$ are
congruent to $z,z+1,z+\omega,z+\omega^2$ modulo 2, so they fill
$\mathbb F_4$ once. The one in the zero class is $z$ for even
$z$ and $3z+u$ with $u\equiv z$ otherwise. This is the definition
of $F$. The relation
$(1+\chi(S^c)\mu_3)\mu_2^\dagger=\mu_2^\dagger(1+\chi(S^{2c})\mu_3)$
holds as before. Then $\mu_3S_u^c=S_u^{3c}\mu_3$ moves every
$\mu_3$ to the right and multiplies the exponent of a translation
by 3 for each later odd step. The valuation statement is proved
as in Theorem 1, with $v_2(a+b\omega)=\min(v_2(a),v_2(b))$ because
2 is inert. $\square$

**Momentum space.** Send $\lvert a+b\omega\rangle$ to the monomial
$x^ay^b$ on the torus. Then $\chi(S)$ is multiplication by
$x+y+(xy)^{-1}$, the operator $\mu_3$ is the substitution
$f(x,y)\mapsto f(x^3,y^3)$, which is the Adams operation $\psi_3$
on characters, and $\mu_2^\dagger$ averages over the four square
roots, $(\mu_2^\dagger f)(x^2,y^2)=\tfrac14\sum f(\pm x,\pm y)$.
Adding a unit of undetermined color is multiplication by the
fundamental character of SU(3).

**Fixed points.** The matrix of $C_F^k$ has a single 1 in each
column, and $\langle z\rvert C_F^k\lvert z\rangle=1$ exactly when
$F^k(z)=z$. A candidate equals $z$ exactly when
$z=\sum_ih_iu_i/D$ with $D=2^k-3^s$, the periodic candidate of
the manuscript. If this $z$ is integral its numerator is
$3^sz+Dz=2^kz$, so by Theorem 2 the coloring is the true history
of $z$ and $z$ is a periodic point. Distinct integral colorings
give distinct points for the same reason. Hence

$$
\sum_z\langle z\rvert C_F^k\lvert z\rangle=1+\sum_{s(w)\ge1}R_w ,
$$

the number of fixed points of $F^k$. Here $R_w$ is the
torsion-projector count of the SU(3) note and the 1 is the point
$z=0$. The checker finds $4,10,31,10,4,37$ fixed points for
$k=1,\ldots,6$ both ways. In the scalar case the diagonal sum is
at least $1+(-1)^k$ because of the cycle $1\to2\to1$, and equality
for all $k\ge1$ is the absence of other cycles. This is a
restatement, not a method.

The checker verifies Theorem 1 for $k\le10$ and $n < 400$, with
812,364 wrong branches, and Theorem 2 for $k\le5$ on the box
$[-9,9]^2$, with 492,765 branches.

## 3. Collapse: the parity word is a record

Let $K_0=\mu_2^\dagger$ and $K_1=\mu_2^\dagger S\mu_3$. Then $K_0$
acts as $T$ on even $n$ and annihilates odd $n$, while $K_1$ does
the opposite, and

$$
K_0^\dagger K_0+K_1^\dagger K_1=1,\qquad C=K_0+K_1 .
$$

So $\Phi(\rho)=K_0\rho K_0^\dagger+K_1\rho K_1^\dagger$ is a quantum
channel. It is the reduced dynamics of the isometry
$V\lvert n\rangle=\lvert T(n)\rangle\otimes\lvert n\bmod2\rangle$,
which writes the parity into a record. After $k$ steps the start
$n$ has become $\lvert T^k(n)\rangle\otimes\lvert w_k(n)\rangle$,
with $w_k(n)$ the parity word.

**Theorem 3.** For positive integers $a\ne b$ and $k\ge0$,

$$
\Phi^k(\lvert a\rangle\langle b\rvert)=
\lvert T^k(a)\rangle\langle T^k(b)\rvert\ \text{ if }k\le v_2(a-b),
\qquad
\Phi^k(\lvert a\rangle\langle b\rvert)=0\ \text{ if }k>v_2(a-b).
$$

Equivalently $\Phi^k(\rho)=\sum_rC^kP_r\rho P_r(C^k)^\dagger$,
summed over the residues $r$ modulo $2^k$, where $P_r$ projects
onto $n\equiv r$.

**Proof.** A product of $k$ Kraus operators sends
$\lvert a\rangle$ to $\lvert T^k(a)\rangle$ if its labels spell
$w_k(a)$ and to zero otherwise. So the term survives exactly when
$w_k(a)=w_k(b)$. By Theorem 1 a word $w$ is the parity word of
$n$ exactly when $2^k$ divides $3^sn+\sum_ih_i$. Since 3 is
invertible this is one residue class modulo $2^k$ for each of the
$2^k$ words. Hence $w_k(a)=w_k(b)$ exactly when $2^k$ divides
$a-b$. $\square$

The bijection between parity words and residues modulo $2^k$ is
classical (Terras, Everett). The direction that produces the
cutoff, that equal prefixes force the congruence, is
`scalar_parity_prefix_dvd` in
[ParityCoding.lean](../lean/ColoredCarry/ParityCoding.lean).

* **A deadline.** The coherence is carried unchanged for
  $v_2(a-b)$ steps and is absent at the next. Since $39-7=2^5$,
  the state $\lvert7\rangle+\lvert39\rangle$ becomes
  $\lvert20\rangle+\lvert101\rangle$ after five steps, still
  coherent, and is a mixture from the sixth step on.
* **No recombination.** If $T^k(a)=T^k(b)$ and $a\ne b$ then
  $k>v_2(a-b)$, because $n\mapsto(T^k(n),w_k(n))$ is injective.
  Two histories that arrive at the same number have already been
  told apart. They add as probabilities and never interfere.
* **A preferred basis.** For every density matrix
  $\Phi^k(\rho)-\Phi^k(\operatorname{diag}\rho)\to0$ in trace
  norm, by truncating to finitely many integers and using that a
  channel contracts the trace norm. The dynamics singles out the
  basis $\lvert n\rangle$.
* **What was measured.** By the second formula the record after
  $k$ steps is a measurement of $n\bmod2^k$.

For the uniform superposition of $1,\ldots,64$ the purity
$\operatorname{Tr}\rho^2$ after $k=0,\ldots,8$ steps is
$1$, $\tfrac{1145}{2048}$, $\tfrac{599}{2048}$, $\tfrac{389}{2048}$,
$\tfrac{61}{512}$, $\tfrac{83}{1024}$, $\tfrac{67}{1024}$,
$\tfrac{155}{2048}$, $\tfrac{25}{256}$. It is least at $k=6$, when
the record has separated all 64 starts, and then rises because
orbits merge. The checker confirms the lifetime for 199,101 pairs
and finds that all 39,711 merging pairs below 400 merge after
their deadline.

**What plays the role of gravity.**

| | Diósi and Penrose | The Collatz channel |
|---|---|---|
| Superposed | two mass distributions | two integers $a,b$ |
| Ended by | the gravitational self-energy $E_G$ of their difference | the record at the prime 2 |
| Lifetime | about $\hbar/E_G$, a random time | exactly $v_2(a-b)$ steps, a deadline |
| Observer | none | none |
| Free parameter | none in the natural version, which was tested and excluded | none |
| Relation to quantum mechanics | modifies it | is the reduced dynamics of an isometry |

In both columns a distance between the branches sets the
lifetime. Here the distance is 2-adic: the lifetime is
$\log_2(1/\lvert a-b\rvert_2)$, and the farther apart two integers
are in the 2-adic metric, the sooner their superposition ends.

**The geometry.** View $a$ and $b$ as the sections $x=a$ and
$x=b$ of the affine line over $\operatorname{Spec}\mathbb Z$. They
meet above the prime $p$ with multiplicity $v_p(a-b)$, because
$\mathbb Z[x]/(x-a,x-b)=\mathbb Z/(a-b)$. The lifetime of the
superposition is the intersection number of the two sections at
the point 2. The other intersection numbers add up to the rest of
$\log\lvert a-b\rvert=\sum_pv_p(a-b)\log p$ and are not read.
In this picture the two competing geometries are two sections
that agree to finite order above one point of
$\operatorname{Spec}\mathbb Z$.

**Colored version.** With $K_0=\mu_2^\dagger$ and
$K_u=\mu_2^\dagger S_u\mu_3$ the same proof gives the lifetime
$v_2(z-z')$ in $\mathbb Z[\omega]$. The record alphabet is
$\mathbb F_4$, two bits per step. The checker confirms it for
20,000 random pairs.

## 4. Entanglement with the record

Let all starts up to $2^L$ run together. Put
$\psi_L=2^{-L/2}\sum_{n\le2^L}\lvert n\rangle$ and let $S_k(L)$ be
the entanglement entropy between the number and the record after
$k$ steps. The joint state is pure throughout.

1. $S_k\le\min(k,L)$.
2. For $k\ge L$ every start has its own record, the state of the
   number is diagonal, and $S_k$ is the Shannon entropy of
   $T^k(n)$ for uniform $n\le2^L$. It cannot increase.
3. If every $n\le2^L$ reaches 1 then $S_k\le1$ for large $k$.
   The remaining bit is the phase on the cycle $1\to2\to1$.
4. Computed: for $L=8,10,12$, and 14 in the larger run, $S_k$
   increases up to $k=L$ and has its maximum there.

![The entropy rises for L steps and then drains to one bit, while the 5x+1 control does not drain](../media/collapse-entropy-curve.svg)

**Collatz as evaporation.** The conjecture holds exactly when
every finite superposition ends with Schmidt rank at most 2
between number and record, equivalently with at most one bit of
entanglement. If the orbit of $n$ never entered the cycle then
$\lvert n\rangle+\lvert1\rangle+\lvert2\rangle$ would keep rank 3.
This is a restatement.

**Proposition 4 (the limit of long superpositions).** Fix $k$.
For a word $w$ with $s$ ones let $a_w=T^k(r_w)$ for the start
$r_w\le2^k$ with that word. As $L\to\infty$ the state of the record
converges to

$$
G_\infty(w,w')=2^{-k}3^{-\lvert s-s'\rvert}
\left[a_w\equiv a_{w'}\bmod3^{\min(s,s')}\right].
$$

This is $2^{-k}$ times the Gram matrix of the unit vectors
$f_w=\mathbf 1_{a_w+3^s\mathbb Z_3}\otimes\mathbf 1_{[0,3^s)}$ in
$L^2(\mathbb Z_3\times\mathbb R)$.

**Proof.** The matrix entry is $2^{-L}$ times the number of pairs
of starts below $2^L$ with words $w,w'$ and equal images. On the
class of $w$ we have $T^k(r_w+2^kt)=a_w+3^st$. For $s\le s'$ the
equation $a_w+3^st=a_{w'}+3^{s'}t'$ requires the congruence. Then
each $t'$ determines $t$, and $t$ lies in range for a proportion
$3^{s-s'}$ of the $t'$. For the Gram matrix, two 3-adic balls are
nested or disjoint, and the nested pair contributes
$3^{-s'}\cdot3^s$. $\square$

So the binary digits of the start have gone into the record. What
the number still shares with the record is its 3-adic class to
depth $s$ and its scale $3^s$. The entanglement lives at the
places 3 and $\infty$.

**Sandwich.** Let $S_k^\infty$ be the entropy of $G_\infty$ and
let $Q_k$ be the law of the class $(s,a_w\bmod3^s)$ for a uniform
word. Since $f_w$ depends only on the class, and classes with the
same $s$ are orthogonal,

$$
H(Q_k)-H(\mathrm{Bin}(k,\tfrac12))\le S_k^\infty\le H(Q_k)
\le\tfrac k2\log_23+H(\mathrm{Bin}(k,\tfrac12)).
$$

The upper bound is the entropy of a mixture of pure states. The
lower bound is concavity applied to the decomposition by $s$. The
last step uses that there are at most $3^s$ residues and that $s$
has mean $k/2$. The law $Q_k$ is that of the chain
which starts at $(0,0)$ and moves with probability one half each
to $(s,\rho/2)$ or to $(s+1,(3\rho+1)/2)$, a fixed-length relative
of Tao's Syracuse random variables. The rank of $G_\infty$ is the
number of classes, because the indicators of the intervals
$[0,3^s)$ are independent.

| $k$ | Classes | $H(Q_k)-H(\mathrm{Bin})$ | $S_k^\infty$ | $H(Q_k)$ | $\tfrac k2\log_23$ |
|---:|---:|---:|---:|---:|---:|
| 4 | 12 | 1.469 | 3.333 | 3.500 | 3.170 |
| 8 | 127 | 4.195 | 6.528 | 6.740 | 6.340 |
| 12 | 1,535 | 7.246 | 9.852 | 10.085 | 9.510 |
| 16 | 19,275 | 10.362 | | 13.408 | 12.680 |
| 20 | 246,912 | 13.508 | | 16.715 | 15.850 |
| 24 | 3,213,595 | 16.672 | | 20.011 | 19.020 |
| 29 | 80,843,162 | 20.642 | | 24.118 | 22.982 |

The rows 12 and 29 use the larger run. The increments of
$S_k^\infty$ for $k=8,\ldots,12$ are
$0.825,0.829,0.833,0.832,0.831$. The deficit
$\tfrac k2\log_23-H(Q_k)+H(\mathrm{Bin})$ lies between 2.32 and
2.35 for $16\le k\le29$, with its maximum 2.348 at $k=24$.

**Proved and not proved.** The sandwich proves that the entropy
rises by at most $\tfrac12\log_23=0.7925$ per step up to a
logarithmic term. That it rises by at least this much needs the
residues $a_w\bmod3^s$ to be nearly uniform for typical $s$. The
table suggests a bounded deficit. No proof is given here. Tao's
fine-scale mixing estimate controls a related uniformity. Its
statement was not read again for this note, and no implication
is claimed.

**The budget.** Per step, on average over words:

| Place | Change | Bits |
|---|---|---:|
| 2 | one binary digit of the start enters the record | $1$ |
| 3 | the modulus $3^s$ of the value's known class grows | $\tfrac12\log_23=0.7925$ |
| $\infty$ | the size of the value shrinks | $1-\tfrac12\log_23=0.2075$ |

The first number is the sum of the other two. This is the product
formula for the average multiplier $3^{1/2}/2$ of a step, whose
sizes at 2, 3 and $\infty$ are $2$, $3^{-1/2}$ and $3^{1/2}/2$.
For $k\le L$ the entropy is limited by the second row. After
$k=L$ the record is complete and the entropy is limited by the
size of the number, which falls at the third rate until the
orbits reach the cycle. To leading order the curve is a triangle
with apex $(L,0.79L)$ and base ending at $L/0.2075=4.82L$.

This leading order is a heuristic. Measured values:

| $L$ | $S_L/L$ | Final entropy | Mean steps to reach 1, over $L$ |
|---:|---:|---:|---:|
| 8 | 0.732 | 0.998414 | |
| 10 | 0.746 | 0.999461 | |
| 12 | 0.756 | 0.999996 | 4.19 |
| 14 | 0.764 | 0.999963 | |
| 16 | 0.770 | 0.999967 | 4.31 |
| 20 | 0.779 | 0.999996 | 4.41 |

The final entropy is taken at step $13L$ for $L\le14$ and when
every start has reached 1 for $L=16,20$. For $L=20$ the entropy
falls by 0.186 per step on average over the twenty steps after
the peak, with single steps between 0.180 and 0.188. Conditioned
on the number of odd steps the fall starts at 0.211 and drifts to
0.192. Most of the difference between 0.186 and 0.2075 is what
the value reveals about the odd count, whose entropy grows by
about $1/(2k\ln2)=0.024$ per step near $k=30$. At $k=40$ the
entropy is 11.865, an effective $2^{20-11.865}=281$ starts for
each value, against $(4/3)^{20}=315$ at leading order. Later the
fall slows as orbits arrive at the bottom.

The triangle is sharp only for large $L$. In the random-walk
model behind it the arrival times at the cycle have standard
deviation $8.38\sqrt L$, which is 29.0, 33.5, 37.5 at
$L=12,16,20$. The measured values are 27.5, 31.0, 34.9. At $L=12$
this spread is half the mean. The measured curve crosses the
triangle near $k=25$ and comes within 0.05 of one bit only at
$k=114$, while the triangle ends at 58.

**Control.** Replace 3 by an odd $q$. Theorems 1 and 3 hold with
$\mu_q$ in place of $\mu_3$, and the budget reads $1$,
$\tfrac12\log_2q$ and $1-\tfrac12\log_2q$. For $q\ge5$ the
second number exceeds 1, the rise is capped by the record, and
the third number is negative: there is nothing to drain. At
$L=12$:

| $q$ | $S_{12}$ | $S_{156}$ | Distinct values at step 156 | Limit increments, $k=8,9,10$ |
|---:|---:|---:|---:|---|
| 3 | 9.075 | 0.999996 | 2 | 0.825, 0.829, 0.833 |
| 5 | 11.230 | 10.661 | 2,373 | 0.972, 0.968, 0.968 |
| 7 | 11.203 | 11.088 | 2,748 | 0.959, 0.968, 0.971 |

Only for $q=3$ is $\tfrac12\log_2q$ between 0 and 1. It is the
one odd multiplier above 1 for which the bit taken at 2 is not
used up at $q$.

The outline of the curve, a rise while the record is the limiting
party and a fall when the number runs out of room, is that of
Page's curve for an evaporating black hole with the record as the
radiation. The resemblance is one of outline only.

## 5. Three clocks

| Clock | Event | Time for starts up to $2^L$ |
|---|---|---|
| First drop | the orbit goes below its start | mean 3.49, independent of $L$ |
| Decoherence | the record separates all starts | $L$, and $v_2(a-b)$ for a pair |
| Relaxation | the orbit reaches the cycle | about $4.82L$ at leading order |

The measured means for the first clock are 3.481, 3.476, 3.484 at
$L=12,16,20$, with maxima 81, 135, 183. The third clock is in
the table of §4. Dephasing happens at the place 2 and is fast.
Relaxation happens at the place $\infty$ and is slow. The drop
below the start, which is the collapse in the informal picture
that motivated this note, is the fastest of the three and is not
what removes superpositions. The record does that, one binary
digit per step.

**Proposition 5 (survival of the first drop).** For $n\ge2$ let
$\sigma(n)$ be the first $k$ with $T^k(n) < n$, and let $s_j$
count the ones among the first $j$ letters of a word. The set
where $\sigma>k$ has natural density $a_k/2^k$, where $a_k$ counts
the words of length $k$ with $3^{s_j}>2^j$ for $1\le j\le k$. With
$\theta=\log_32$, $b_k=\sum_{s>\theta k}\binom ks$ and
$\eta=1+\theta\log_2\theta+(1-\theta)\log_2(1-\theta)=0.050044$,

$$
\frac{b_k}{k}\le a_k\le b_k\le2^{(1-\eta)k}.
$$

So the survival probability is $2^{-\eta k}$ up to a polynomial
factor, a half-life of about 20 steps.

**Proof.** On the class of a word, $T^j(n)=(3^{s_j}n+c_j)/2^j$
with $c_j\ge0$ fixed. If $3^{s_j}>2^j$ then $T^j(n)>n$. If
$3^{s_j} < 2^j$ then $T^j(n) < n$ for all large $n$ in the class.
So up to finitely many integers the set where $\sigma>k$ is the
union of the $a_k$ classes. The upper bounds are the last
condition $s_k>\theta k$ and the entropy bound for a binomial
tail. For the lower bound put $X_j=s_j-\theta j$, so $X_0=0$,
and take any word with $X_k>0$. Among $0\le m < k$ let $m$ be the
last index at which $X_m$ is least, and rotate the word to start
after it. Every partial sum of the rotated word is positive:
before the wrap it is $X_{m+i}-X_m>0$, and after it is at least
$X_k>0$. So each word counted by $b_k$ has a rotation counted by
$a_k$, and at most $k$ words share a rotation. $\square$

In the limiting law a drop at step $k$ needs an even last step
and $k=\lfloor s\log_23\rfloor+1$ for the current odd count $s$,
so the allowed times are $1,2,4,5,7,8,10,12,13,\ldots$ and the
hazard vanishes at the others. The mean of the limiting law is
$\sum_ka_k/2^k=3.4927$. The rate $-\log_2(a_k/2^k)/k$ is 0.1203,
0.0703, 0.0616, 0.0565, 0.0547 at $k=100,500,1000,2000,3000$,
and the local rate over the next 100 steps is 0.0629, 0.0537,
0.0522, 0.0510, 0.0506 from $k=100,500,900,1900,2900$. Both
approach $\eta$ slowly because of the polynomial factor. Below
$2^{20}$ the frequencies of
$\sigma=1,2,4,5,7,8,10,12,13$ agree with the densities to six
decimals, apart from one unit in the last place at $\sigma=2$.
All of this is classical (Terras, Everett, Lagarias). It is
included because it is the closest thing to a collapse rate in
the informal picture. It is a law for the ensemble of starts. A
single $n$ has no random drop time.

## 6. What each place sees

| Place | Role | Exact statement |
|---|---|---|
| 2 | record | for fixed $n\bmod2^m$ the next $m$ binary digits make $T^m(n)\bmod2^m$ uniform |
| 3 | pump | the mode 3 is empty after the first odd step, and all relaxation rates are $\tfrac12$ |
| $p\ge5$ | spectators | inside every parity class the density of $p^j$ dividing $T^k(n)$ is $p^{-j}$ |
| $\infty$ | drain | the size drifts by $-0.2075$ bits per step |

**At 2.** Since $T^m(r+2^mj)=T^m(r)+3^sj$ and $j\mapsto3^sj$ is a
bijection modulo $2^m$, the digits not yet read act as fresh fair
bits. On $\mathbb Z_2$ the map is conjugate to the shift
(Bernstein and Lagarias).

**At 3.** Let $(Pf)(x)=\tfrac12[f(x/2)+f((3x+1)/2)]$ on functions
on $\mathbb Z/3^m$, the averaging operator of the
[residue note](Residue-operators-and-visits.md). Its spectrum is

$$
\lbrace1\rbrace\ \cup\ \bigsqcup_{t=1}^m\tfrac12\mu_{D_t},\qquad D_t=2\cdot3^{t-1},
$$

with $\mu_D$ the $D$-th roots of unity, each once. Indeed $P$
preserves the functions of $x\bmod3^t$. The odd branch of such a
function depends only on $x\bmod3^{t-1}$. On the quotient of
consecutive levels only the even branch survives, and it permutes
the primitive additive characters in one cycle of length $D_t$,
since 2 is a primitive root modulo $3^t$. This refines the block
identity of that note. As for occupation, 3 divides $T^k(n)$ only
if the first $k$ steps are all even, so on a set of density
$2^{-k}/3$.

**At the other primes.** On the class of a word,
$T^k(r_w+2^kt)=a_w+3^st$, and $t\mapsto a_w+3^st$ is a bijection
modulo $p^j$. So every mode $p\ge5$ keeps its thermal occupation
of §1 inside every parity class, at every step. These modes are
independent of the record. A fixed residue modulo $q$ is
forgotten at the rate of the second eigenvalue of $P$ modulo
$q$, whose modulus lies between 0.669 and 0.809 for the eighteen
moduli tried. The largest, $\cos(\pi/5)$, occurs at 5, 25 and 35.

**Transcription.** Put together, each step reads one binary digit
of the start and writes half a ternary digit of the value. The
$0.21$ bits that are read and not written are the contraction.

## 7. Does the shape know when the number will drop?

For the 524,287 odd $n$ from 3 to $2^{20}$ the first-drop time,
with times of 13 or more merged, has entropy 2.2533. Its mutual
information with statistics of $n$, against the mean and standard
deviation over 20 shuffles:

| Statistic of $n$ | Mutual information | Shuffled |
|---|---:|---:|
| number of prime factors | 0.000038 | 0.000067 ± 0.000015 |
| number of distinct primes | 0.000037 | 0.000051 ± 0.000012 |
| edges of the Matula tree | 0.000182 | 0.000224 ± 0.000019 |
| height of the Matula tree | 0.000049 | 0.000074 ± 0.000013 |
| $n\bmod35$ | 0.000012 | 0.000328 ± 0.000031 |
| $n\bmod4$ | 1.000000 | 0.000009 ± 0.000004 |
| $n\bmod8$ | 1.174788 | 0.000029 ± 0.000007 |
| $n\bmod64$ | 1.856536 | 0.000295 ± 0.000029 |

The shape statistics carry nothing detectable. Each is at or
below its shuffled level. The odd residue is far below it,
because odd residues are exactly equidistributed inside binary
classes. The binary residues carry bits. The larger run to
$2^{21}$ gives the same picture.

The exact statement behind this is the
[fiber theorem](Prime-tree-fibers.md): every lattice value of the
tree projection occurs in every residue class modulo $2^k3^l$,
and whole families share a long list of shape data while covering
every unit residue. A parity word of length $k$ is a residue
modulo $2^k$, so such data cannot constrain the first $k$ steps.

What decides a step is the shape of the candidate, not of $n$.
By Theorem 1 an odd $n>1$ drops at step 2 exactly when $3n+1$
has at least two leaves at its root. That shape is one addition
away, and by §1 an addition replaces every quantum.

## 8. Where the analogy stops

1. **No amplitudes at work.** $C$ maps basis states to basis
   states. There is no interference and no Born rule. The
   statements above are exact, and they are the bookkeeping of
   reversible computation with a history tape (Bennett), written
   in Hilbert-space notation.
2. **Decoherence, not new physics.** Penrose's proposal changes
   quantum mechanics: a superposition ends with no environment.
   Here the superposition is moved into correlations with the
   record, and the joint state stays pure. The analogy is with
   the form of the lifetime law, not with the mechanism.
3. **The record is a choice on the integers.** On positive
   integers $m$ has two preimages only when $m\equiv2\bmod3$. One
   step on a uniform box loses one third of a bit, not one bit
   (measured 0.3335, 0.33334, 0.333334 at $L=12,16,20$). A
   thriftier record would decohere more slowly. On $\mathbb Z_2$
   the map is exactly two to one and the parity bit is canonical.
   Theorem 3 is a theorem about the parity record.
4. **A deadline and an ultrametric.** The gravitational lifetime
   is a rate set by an energy. Here the lifetime is deterministic
   and the distance is non-archimedean, so a superposition of many
   integers comes apart along the binary tree of residues.
5. **No Hamiltonian.** $\log n$ is not conserved and does not
   generate the dynamics. The only stationary state on the cycle
   is the equal mixture of $\lvert1\rangle$ and $\lvert2\rangle$.
6. **Ensembles only.** Everything proved here concerns
   superpositions or densities of starts. The conjecture concerns
   each orbit. This is the gap between decoherence and a single
   outcome, and also the gap between Tao's theorem for almost all
   orbits and the conjecture. Nothing here crosses it.
7. **Restatements.** The trace form of §2 and the rank form of §4
   are equivalent to the absence of cycles and to the conjecture.
   They are not progress on either. The two asymptotic slopes of
   §4 are not proved.

## 9. Literature

No priority is claimed. The ingredients are standard.

* Collapse. Penrose, *On gravity's role in quantum state
  reduction*, Gen. Relativ. Gravit. 28 (1996) 581–600. Diósi,
  [Phys. Rev. A 40 (1989) 1165](https://doi.org/10.1103/PhysRevA.40.1165).
  Donadi, Piscicchia, Curceanu, Diósi, Laubenstein and Bassi,
  [*Underground test of gravity-related wave function collapse*](https://doi.org/10.1038/s41567-020-1008-4),
  Nature Physics 17 (2021) 74–78, searched for the radiation such
  a collapse would emit and excluded the natural parameter-free
  version.
* Primes as modes. Julia, *Statistical theory of numbers* (1990).
  Spector, Commun. Math. Phys. 127 (1990) 239–252. Bost and
  Connes, Selecta Math. 1 (1995) 411–457. See
  [Primon gas](https://en.wikipedia.org/wiki/Primon_gas).
* The operators. $S$ and the $\mu_m$ represent the affine
  semigroup $\mathbb N\rtimes\mathbb N^\times$ studied by
  [Cuntz](https://arxiv.org/abs/math/0611541) and by
  [Laca and Raeburn](https://arxiv.org/abs/0907.3760).
  Generating-function forms of the Collatz map on the unit disc
  go back to
  [Berg and Meinardus](https://doi.org/10.1007/BF03323136).
  Operator-algebraic formulations of the conjecture are in
  [Mori](https://arxiv.org/abs/2411.08084), in
  [*Koopman operators and the 3x+1 dynamical system*](https://arxiv.org/abs/2010.12987)
  and in
  [*Representations of the Cuntz algebra associated with certain qx+r problems*](https://arxiv.org/abs/2612.16290).
  Of these only abstracts and excerpts were seen.
* Collatz. [Terras](https://doi.org/10.4064/aa-30-3-241-252) and
  Everett, Adv. Math. 25 (1977) 42–45, for parity words and
  stopping times. Lagarias, Amer. Math. Monthly 92 (1985) 3–23.
  Bernstein and Lagarias, Canad. J. Math. 48 (1996) 1154–1169.
  [Tao](https://arxiv.org/abs/1909.03562), Forum Math. Pi 10
  (2022) e12. The equality of the first drop with the coefficient
  stopping time is discussed in
  [First-drop counts](First-drop-counts.md).
* Records. Bennett, IBM J. Res. Dev. 17 (1973) 525–532. Page,
  [Phys. Rev. Lett. 71 (1993) 3743](https://doi.org/10.1103/PhysRevLett.71.3743).

Four web searches for Collatz together with quantum channels,
Kraus operators or entanglement entropy found no earlier
treatment. That is weak evidence. Theorem 3 is two lines from
the classical parity bijection and may well be known.

## 10. Reproduce, and what is open

~~~sh
python3 experiments/collapse_prime_modes.py > reproduced.json
python3 experiments/collapse_prime_modes.py --deep > reproduced_deep.json
python3 experiments/collapse_prime_modes_figures.py
~~~

The first run takes about half a minute and needs numpy. The
second takes about a minute and several gigabytes. With
`--stdlib` only the exact integer sections run.

1. Prove that $H(Q_k)\ge(\tfrac12\log_23-o(1))k$, or that the
   deficit in §4 is bounded. This is an equidistribution statement
   for $a_w\bmod3^s$ at fixed length.
2. Find the lifetime law for a minimal record on the positive
   integers, which stores a bit only when the value has two
   preimages.
3. Decompose the colored record, with alphabet $\mathbb F_4$ and
   weights $C_w$, by the Weyl sectors of the
   [SU(3) note](SU3-weight-lattice.md).
4. Formalize Theorem 3. It reduces to Theorem 1 and the existing
   parity-coding lemma.

The arguments here are paper proofs with exact finite checks,
without a priority claim or Lean verification. Neither exclusion
of nontrivial cycles nor exclusion of divergent orbits is
affected.
