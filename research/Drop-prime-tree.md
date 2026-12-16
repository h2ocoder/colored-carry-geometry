# Arbitrarily many primes at one landing, with avoidance throughout

16 December 2026 · [Exact path checks](../experiments/drop_prime_tree.py)
· [Prime selection](Drop-prime-common-landing.md)
· [Graph criterion](Drop-stride-chains.md)
· [Tree geometry](Drop-spine-spacing.md)

**Theorem.** Fix any finite nonempty set of primes greater than
three, with product $M$. Write $g$ for the gcd of the coordinates
in the lattice $2^k\equiv3^s\bmod M$. For any $r$, infinitely
many finite positive integer Collatz paths have all the following
properties simultaneously.

* Every odd start in the segment drops strictly below itself
  within the segment. We end at an even landing $Y$ and also
  check the next step to the odd value $Y/2$. All intervening
  odd-to-odd halving counts belong to $\{1,2,4\}$.
* At **every** landing at most one incoming distance from an odd
  start is even, and at most one is divisible by three.
* At least $r$ different primes on that one path first drop to
  $Y$. For each such selected prime $X$ the gap $X-Y$ and the
  stride $2^k-3^s$ of its first drop are divisible by $M$, with
  **exactly** $\gcd(s,k)=g$. Here $k$ counts shortened bits
  and $s$ counts ones.
* The [phase and index restrictions](Drop-prime-common-landing.md)
  are available too. The prime starts may be placed in any
  common unit class modulo $M$ and any fixed open phase arc,
  with their **prime indices** in a common residue modulo any
  fixed integer and a common arbitrarily short phase interval.
  The location of that index class and interval is unspecified.
  The phase of $Y$ can be prescribed in a separate open arc.
  One may prescribe the same exact positive gap valuation at
  each prime of $M$ for all the selected starts.

The graph criterion therefore survives **both** landing conditions
and the halving cap. For example $M=23\cdot83\cdot431$ allows
primitive counts everywhere among the selected primes. Adding
3001 changes the optimum gcd to two.

These are open paths with variable counts and initial value.
They impose neither equality of the two exterior endpoints of a
cycle nor a least representative at a prescribed return drift.
The construction permits branching. It shows why the landing
conditions, even augmented by a fixed prime chain and many prime
starts, cannot by themselves force an incompatibility on all
long open paths.

## 1. Small expanding blocks that already avoid both overlaps

Use $v=9/8$, $\gamma=\log_2 v$, $\alpha=\log_2 3$.
Take the proper standard words from [the nested construction](Drop-spine-spacing.md)
with $q_i=\lceil i/\gamma\rceil$ for **all** $i\ge1$ here.
Put $q_0=0$, $b_i=q_i-q_{i-1}-2$, $O=11$, $A=110$, $Z=11000$.
Use
$$
 V_1=O A^4 Z,\qquad V_i=O A V_{i-1} A^{b_i-1}Z.
$$
They have counts $(2q_i,3q_i+i)$ and slope
$v^{q_i}/2^i\in(1,v)$. In particular **any** count pair
$(s,k)$ with $s$ even, $i=k-3s/2>0$ and
$0<s\alpha-k<\gamma$ is realized by $V_i$, since
$0<(s/2)\gamma-i<\gamma$.

For any fixed finite construction take sufficiently large integer
lifts of its parity word. Then every complex block sends its input $u$
to $y$ with $u<y<9u/8$, by the strict inequalities on slopes.
At one level the child boundaries from $z_0=T^2(u)$ through $z_b$
(where the last subscript here counts **all** children) increase
strictly between $2y$ and $4y$. Indeed $z_0=(9u+5)/4$ and
$z_b=(32y-5)/9$. After them the path visits
$w=T(z_b),8y,4y,2y,y$ with $4y<w<8y$. Induction gives the
first drops. The odd input $T(u)$ drops to $y$, $w$ to $4y$,
and all the boundaries drop to $2y$. Every other internal odd
input has its first drop inside its own child. For a simple
child $A$, only the intermediate odd input drops to its end.
All internal states of an expanding block exceed its entrance.
Here $y\equiv1\bmod3$, and only $z_0$ among the boundaries
is $2\bmod3$. This proves avoidance at the new landings.

We need one variant $V_i'$ replacing only the bottom terminal by
$$
                     V_1'=O A^3\,1\,A\,1000 .
$$
This leaves all counts unchanged. Write $z_0,\ldots,z_3$ for
the boundaries through the three simple children,
$c=T(z_3)$ and $w=A(c)$ for the next pair of odd boundaries.
Then
$$
          2y<z_0<\cdots<z_3<4y<c<w<8y .
$$
Check by slopes relative to $u$ using
$y/u\to 3^{12}/2^{19}$,
$z_3/u\to(9/4)v^3$, $c/z_3\to3/2$ and $w/c\to v$.
Now $z_0,\ldots,z_3$ drop to $2y$ and $c,w$ to $4y$.
Only $z_0$ matches $2y$ modulo three and only $w$ matches $4y$.
The odd input $T(c)$ drops alone to $w$ and $T(u)$ alone to $y$,
with the earlier simple children as before. Thus the variant
also works at any depth. All comparisons are between visits,
and distinct prefix slopes ensure distinct values for large lifts.

**Translation control.** In the final eight bits of the terminal
the switch $11011000\to11101000$ changes the numerator offset
by $-12$. Propagation through fixed flanks multiplies this by
powers of two and three. The two maps therefore differ by a
translation which is a unit modulo every integer coprime to six.

## 2. Congruences and counts of the terminal part

For each $p\mid M$ choose $e_p\ge1$. Set
$$
             Q=\prod_{p\mid M} p^{e_p+1},\qquad
             G=\prod_{p\mid M} p^{e_p}.
$$
We construct a terminal part acting as $x\mapsto x-G\bmod Q$
on the prescribed **input class**, with slope one modulo $M$.
Only the slope modulo $M$ is required. Fix a lift $a\bmod Q$
of the desired unit class modulo $M$.

Choose one parity of $t$ that occurs with positive density among
the optimum lattice hits $(t,u)$, meaning $u=\lceil t\alpha\rceil$,
$2^u\equiv3^t\bmod M$ and $\gcd(t,u)=g$. Such a parity exists by
[the lattice proof](Drop-stride-chains.md). The same positive
density, multiplied by the length of the error interval, holds
after restricting $u-t\alpha$ to any open interval in $(0,1)$.
Indeed one can include parity in each finite congruence sieve
and use the same large-gcd tail bound. According to the parity
take a closing word $B$ with $s_B$ ones and $k_B$ bits.

| Parity | $B$ | Slope | $d_B=k_B-s_B\alpha$ |
|---|---|---|---|
| even | $1100$ | $9/16$ | $4-2\alpha$ |
| odd | $11100$ | $27/32$ | $5-3\alpha$ |

Both $d_B$ lie strictly between 0.2 and 1.

Use $Q$ copies of a fixed small expanding block $U=V_i$
of slope one modulo $Q$, whose total binary log slope $\lambda$
over all $Q$ copies is in $(0,0.01)$. Such a block exists by
taking $s,k$ multiples of $2\varphi(Q)$ with
$0<s\alpha-k<0.01/Q$ by irrational rotation and applying §1.
Select a sufficiently large optimum hit of the chosen parity with
$$
           d_B-\lambda-0.01<u-t\alpha<d_B-\lambda.
$$
After subtracting the counts of $U^Q$ and $B$, the remaining
counts have even odd-count, binary log slope in $(0,0.01)$
and positive node count $k-3s/2$ for large $t$. Thus they give
a single further $V_l$ by §1. The terminal part is
$$
                         H=U^Q\,V_l\,B .
$$
Vary $0,\ldots,Q-1$ of the copies to $U'$ independently of
the other choices. Because $U$ and $U'$ both have slope one
modulo $Q$, each switch adds the same unit to the output before
$V_lB$. The remaining slope is a unit as well. Hence we can
and do set $H(a)\equiv a-G\bmod Q$. All counts stay fixed.

## 3. Repeat a word while preserving the exact gcd

Choose a sufficiently large number $m$ of prospective prime starts.
Let $Q_*$ be the lcm of $Q$ and every prime from 5 through $m$.
Use an expanding block $V_j$ with counts $(s,k)$ and put
$W=V_j^{Q_*}$. Require $s,k$ multiples of a common integer $L$
divisible by $2\varphi(Q_*)$ and by $g$ times every prime at
most $m$. We may take
$$
 0<s\alpha-k<0.01/(m Q_*),\qquad
 \gcd(t+hQ_*s,u+hQ_*k)=g\qquad(0\le h<m).
$$
For completeness, the normalized vectors divided by $g$ are
nonzero modulo every prime dividing $Q_*L/g$ because the initial
one is primitive. At any other prime $\ell>m$ at most $m-1$
residue pairs for $(s/L,k/L)\bmod\ell$ are excluded. These finite
local tests give a positive limiting product by rotation and CRT.
The tail at primes above $Z$ has upper density $O_{m,Q_*}(1/Z)$
by the [ceiling-pair argument](Drop-stride-chains.md) applied to
$t+hQ_*s$ for each $h\ge1$. Indeed this index is injective in $s$,
and the complete suffix has strictly negative binary log slope
above $-1$, so $u+hQ_*k=\lceil(t+hQ_*s)\alpha\rceil$. This proves
existence and the counts give $V_j$ as before.

The map of $V_j$ has slope one modulo $Q_*$. Repeating $Q_*$
times gives the identity there. Thus the $m$ boundaries in
$W^{m-1}H$ before $W$ or $H$ have the same class as the input
modulo $Q_*$. They have the desired gap valuations at input
class $a\bmod Q$, and every corresponding stride is divisible
by $M$ by slope multiplication.

## 4. Every remaining odd start and the prime selection

All expanding blocks together have binary log slope below 0.03,
so the closing word drops below the initial input for large lifts.
Take the parity class of the whole word with $Y\equiv2\bmod4$,
which fixes two extra bits. Impose $x\equiv a\bmod Q$ and
$x\equiv1\bmod3$ on the initial input by CRT. Every boundary
between the individual $V$ blocks, including the initial $x$
and the input $z$ of $B$, is odd and $1\bmod3$. Each first drops
to $Y$, since all interior states of an expanding block exceed
its start, every proper prefix of $B$ expands, and $Y<x$.

* In $1100$, $T(z)$ first drops to $2Y$. No other odd start
  drops to that occurrence.
* In $11100$, $T^2(z)$ first drops to $2Y$ while $T(z)$ drops to
  $Y$. Indeed $T(z)<2Y<T^2(z)$ by the strict slope comparisons
  $3/2<27/16<9/4$. Only $T(z)$ among the starts dropping to $Y$
  has its residue $2\bmod3$.

In both cases $Y$ is even and $2\bmod3$. The final halving to
$Y/2$ completes an exponent four. Together with §1 this accounts
for all odd starts and proves the avoidance assertion.

If the whole shortened length is $K$, the initial progression
has step $12Q2^K$. At each prospective boundary the forms in
the progression parameter have positive integral coefficients
with slope $12Q2^{K-k_{\rm used}}3^{s_{\rm used}}$.
They are distinct and nonproportional since $W$ expands and has
positive translation. They are admissible at 2 and 3 by the
boundary classes, at primes dividing $Q$ by the unit input and
at all remaining primes up to $m$ by the identity of $W$.
Larger primes outside $Q$ cannot obstruct $m$ forms. Thus the
[Maynard argument and phase refinement](Drop-prime-common-landing.md)
apply verbatim with $W$ as the repeating word and $H$ as the
tail. In the phase grid, the step in exponents is the full bit
length $Q_*k$ of $W$, and the terminal length is $u$. Both can
be as large as required. This proves the theorem.

## 5. Integer checks

Run `python3 experiments/drop_prime_tree.py`. The checker first
tests 32 short paths. A second test takes sixteen $V_{18}$ blocks
and the ending $11100$. Five copies can be varied to the alternative
terminal to realize every translation modulo five. Each case is
tested by tracing a 5388-bit starting integer and recording **every**
odd first drop. All five avoid the two forbidden overlaps. With
zero translation there are 290 multiple landings. At the three
distinguished boundaries the counts are primitive and both the
strides and distances are divisible by five. The finite witnesses
test the geometry and congruences. No primality claim about these
large integers is made.
