# How many distinct prime factors must a Collatz path use?

15 December 2026 · Research draft · [Prime-index trees](Matula-spectrum.md) ·
[Finite checks](../experiments/prime_witnesses.py) · [Results](../experiments/prime_witnesses_results.json)

Use $T(n)=n/2$ for even $n$ and $(3n+1)/2$ for odd $n$.
All logs are natural. Take **any** $s$ distinct odd values at selected
times among $N\le C_0s$ consecutive inputs of a positive trajectory,
where $C_0\ge1$ is fixed. Let $\mathcal P$ be the union of the primes
dividing those values, and $d=|\mathcal P|$.

**Claim.** For $s$ large, with constants depending only on $C_0$,

$$
\boxed{\qquad
\log s\ll_{C_0}\sqrt{d\log(2d)},\qquad
d\gg_{C_0}\frac{(\log s)^2}{\log\log s}.
\qquad} \tag{1}
$$

In particular the largest prime used is $\gg_{C_0}(\log s)^2$ by
the classical [lower bound for the $d$th prime, (3.12)](https://doi.org/10.1215/ijm/1255631807).
In tree language, $d$ counts different child trees attached directly
to the roots, pooled across the selected states. Multiplicities and
deeper appearances do not add new types to that count.

A cycle with least odd period $s$ satisfies the hypothesis with $C_0=2$.
Indeed if its full shortened period is $N$, multiplying the step ratios
gives $2^N=\prod_{x\ \mathrm{odd}}(3+1/x)\le4^s$. The argument also
applies to any fixed positive-density sample of odd states from long
distinct trajectories with a fixed source. For $m$ odd inputs in $N$
steps, $1\le T^N(n)\le n4^m/2^N$, so $N\le2m+\log_2 n$.

**Comparison.** Theorems 2 and 3 of [lyapunov_weaver, *Prime-power returns
and multiplicative complexity of Collatz orbits*, v1, 13 November
2026](https://rstation.ai/problems/collatz/papers/138) use simultaneous
prime-power returns to bound multiplicative rank. Its cycle bound is
$\log s\ll (r\log(2r))^{2/3}$ for rank $r$. Substituting $r\le d$
there gives a weaker asymptotic bound in terms of $d$ than (1).
The argument on this page needs the actual prime coordinates to
reconstruct an integer. A [separate proof](Multiplicative-rank.md)
now obtains (1) with $r$ in place of $d$, including a bound for
unions of cosets. The [cycle tests](Cycle-local-rank.md) examine
whether closing a cycle forces an opposing upper bound.

The key additional observation is that a short parity word lists
possible repeated prime powers. Each actual repetition gives a
congruence on the **same** starting value. Many repetitions shared by
two starts would force those starts to be equal. We count overlaps by
Cauchy–Schwarz, weighting the different powers of each prime so their
combined contribution is bounded.

## 1. Local divisibility and the size of the list

Write the consecutive states as $x_i$. For $u<v$,

$$
2^{v-u}x_v=3^{b_{uv}}x_u+C_{uv},\qquad
0<C_{uv}\le 3^{v-u}-2^{v-u}\quad\text{if }x_u\text{ is odd},
\tag{2}
$$

where $b_{uv}$ counts odd inputs from $u$ through $v-1$. At even steps
the constant stays unchanged. At an odd step at offset $j$ it becomes
$3C+2^j$. Thus it is determined by the parity word and maximized by the
all-odd word. Every common prime power divides $C_{uv}$.

For $p\in\mathcal P$, at most $1+N\log3/H$ selected positions have
$v_p(x_i)\log p\ge H$. Two such positions are separated by more than
$H/\log3$ steps by (2). A union bound with $H=8 C_0 d\log3$ shows
that for bounded $d$ also $s$ is bounded. Indeed if $s\ge 8d$ at
least half the values then have every exponent below $H/\log2$ and
their distinct valuation vectors number at most $(1+H/\log2)^d$.
The case $d=0$ has $s\le1$.

Work henceforth with $d$ sufficiently large and $s>8d$ since otherwise
(1) is immediate. With $H=d^3$, the same union bound excludes at most
$d+C_0s\log3/d^2<s/4$ positions. At every remaining position all
exponents cost $O(\log d)$ bits each. We count possible positions
on **one fixed path**, so the ordered list of primes $\mathcal P$ is
available to specify a prime by its index using $O(\log d)$ bits.

## 2. A scale for each large factorization

Set $L=\log d$, $t_0=L/4$, $B=\lceil K\sqrt{d/L}\rceil$ and
$m=\lceil32 C_0d/B\rceil$ with a sufficiently large constant $K$
depending on $C_0$. Call a prime large if $p\ge d^{1/4}$. The other
primes number at most $d^{1/4}<B$, and large primes exceed 3.

If at least a quarter of the original positions survived §1 and have
fewer than $B$ distinct large primes, specify those values by listing
all their prime powers. This costs $O(BL)$ bits per value and proves
(1). Otherwise at least $s/2$ positions survive and have at least $B$
large primes. Call these positions eligible.

At an eligible position $i$ define the truncated sum

$$
F_i(t)=\sum_{p\ \mathrm{large}}\min(v_p(x_i)\log p,t).
$$

Let $t_i$ be the largest number in $t_0,2t_0,4t_0,\ldots$ such that
$F_i(t_i)\ge Bt_i$. The first scale works and eventually the inequality
fails. The ratio $F_i(t)/t$ is nonincreasing. In particular
$F_i(2t_i)<2Bt_i$. Also $t_i\le d^4$ by the cutoff in §1.

Write $x_i=A_i z_i$ by putting into $A_i$ all powers of small primes
and all large prime powers with $v_p(x_i)\log p>2t_i$, always using
the full exponent. There are fewer than $B$ large primes in $A_i$.
The remaining factors satisfy

$$
\log z_i\le F_i(2t_i)<2Bt_i. \tag{3}
$$

Thus $A_i$ costs $O(BL)$ bits even when its numerical value is enormous.

## 3. Select a window and count all repeated levels

Consider length-$m$ windows of the $N$ shortened inputs. We may assume
$s\ge16m$, as otherwise (1) follows directly. At least a constant times
$s$ windows contain at least $m/(4C_0)$ eligible positions. Indeed at
most $2m$ eligible positions are within $m-1$ slots of an end. All
others lie in $m$ windows, so the incidence count is at least $3sm/8$.
Windows below threshold account for at most $Nm/(4C_0)\le sm/4$.

In each qualifying window fix a pivot $i$ of minimum $t_i$ among the
eligible positions, breaking ties by taking the earliest. Put $t=t_i$.
Fix the following data while counting such windows.

* The $m$ parity bits, the pivot offset, the scale $t$ and $A=A_i$.

There are at most $\exp(O_{C_0}(\sqrt{dL}))$ such descriptions since
$m+BL=O_{C_0}(\sqrt{dL})$. Eligibility and other factorizations need
not be specified. For each large $p$ and positive $a$ assign weight

$$
\lambda_{p,a}=\min\{\log p,\ \max(0,t-(a-1)\log p)\}.
$$

The weights for one prime sum to $t$. Through exponent $v$ they sum
to $\min(t,v\log p)$. Record a mark for level $(p,a)$ at each eligible
position divisible by $p^a$. If $n_{p,a}$ counts these marks, then

$$
\sum_{p,a}\lambda_{p,a} n_{p,a}
=\sum_{j\ \mathrm{eligible\ in\ window}}F_j(t)
\ge\frac{m}{4C_0}Bt\ge8dt. \tag{4}
$$

This uses $t\le t_j$ for every such $j$. The **candidate list** depends
only on the fixed data and prime pool. It contains $(u,v,p,a)$ for odd
slots $u<v$ in the window whenever $p^a\mid C_{uv}$ and $\lambda_{p,a}>0$.
Every pair of true marks on a level occurs in that list. Its total weight is

$$
M\le\sum_{u<v,\ x_u,x_v\ \mathrm{odd}}\log C_{uv}
\le(\log3)(m^3-m)/6. \tag{5}
$$

Here each candidate has weight $\lambda_{p,a}\le\log p$. Since $t\ge L/4$,
$m\le33 C_0d/B$ for large $d$ and $B^2\ge K^2d/L$, we can and do
choose $K$ so large that

$$
\frac{MB}{d^2t}\le\frac{4(\log3)(33C_0)^3}{6K^2}<1/100. \tag{6}
$$

Levels with a single mark cost at most $dt$ in (4). Among levels with
at least two marks, discard all $p\mid A$. Their total marked weight
is at most $2\sqrt{BtM}$ by Cauchy–Schwarz, since there are fewer
than $B$ such large primes and
$\sum\lambda n^2\le4\sum\lambda\binom n2\le4M$ over repeated levels.
Thus the kept levels contribute at least $6dt$ in (4).

## 4. Overlap forces equality

Use the list as coordinates with inner product weighted by $\lambda$.
For each qualifying window of these fixed data, form a vector $V$.
Give a candidate entry $1/n_{p,a}$ if its level is kept and both
positions are marked there, and zero otherwise. This normalization is
important when one prime appears many times. For $\mathbf1$ the
all-ones vector, the preceding counts give

$$
\langle V,\mathbf1\rangle\ge dt,\qquad
\langle V,V\rangle\le dt/2,\qquad
\langle\mathbf1,\mathbf1\rangle=M.
$$

Indeed $\binom n2/n\ge n/4$ for $n\ge2$ and
$\binom n2/n^2\le1/2$.

Two different windows with the same fixed data have different pivot
values $Az,Az'$ because the offset is fixed and the selected odd values
are distinct. At any common nonzero coordinate both windows have
$p^a\mid x_u$ at the same relative slot $u$. The affine formulas (2)
between $u$ and the pivot in either direction have coefficients that
are units modulo $p^a$, since $p>3$. They have the same constants in
both windows. Hence $Az\equiv Az'\bmod p^a$, and $p\nmid A$ yields
$p^a\mid z-z'$.

On each common level the contribution to the inner product is at most
$\lambda_{p,a}/2$, using at most $\min(n,n')^2/2$ shared pairs divided
by $nn'$. Summing through the highest shared exponent for each prime
and applying unique factorization and (3) gives

$$
\langle V,V'\rangle\le\tfrac12\log|z-z'|<Bt. \tag{7}
$$

If there are $J>0$ windows with these fixed data, Cauchy–Schwarz and (7)
give

$$
(Jdt)^2\le M\left\|\sum V\right\|^2
\le M(Jdt/2+J^2Bt).
$$

Absorb the last term using (6). Thus $J\le M/(dt)$, polynomial in $d$.
There were at least $s/8$ qualifying windows and only
$\exp(O_{C_0}(\sqrt{dL}))$ descriptions. This proves the first bound
in (1). For the second one may assume $d\le(\log s)^2$, so that
$\log d\le 2\log\log s$.

This is a paper argument, without a priority claim or Lean verification.
It imposes a growth requirement on the union of prime supports. It does
not exclude nontrivial cycles.

## 5. An exact example with prime starts

Take the ten input parities $1110011011$, with 1 for odd and times
numbered from zero. Ask for the branch indexed by 3 (prime 5) at times
1, 5 and 8, and the branch indexed by 4 (prime 7) at times 6 and 9.
Here are two solutions.

|Start|Index|$T^1$|$T^5$|$T^6$|$T^8$|$T^9$|
|---:|---:|---:|---:|---:|---:|---:|
|5,303|703|7,955|4,475|6,713|5,035|7,553|
|41,143|4,305|61,715|34,715|52,073|39,055|58,583|

The word fixes the start modulo $2^{10}$. On that word $5\mid T^1$
fixes it modulo 5 and $7\mid T^6$ fixes it modulo 7 by (2). The
first row shows all the remaining divisibilities are compatible.
The solutions are exactly

$$
n\equiv5303\pmod{35840},\qquad 35840=2^{10}\cdot5\cdot7.
$$

The residue is a unit. By the prime number theorem in arithmetic
progressions the limiting fraction among primes with this word is
$\varphi(2^{10})/\varphi(35840)=1/24$. This prescribes divisibility,
not exact multiplicity. By [Shiu's theorem as used here](Prime-index-meetings.md)
one can also require the starting prime's index to lie in any given
fixed arithmetic progression, infinitely often. That last assertion
is about existence only.

The checker exhausts the 35,840 residue classes and finds four matching
primes through a million out of 156 primes with the word. It separately
uses all 65,536 starts through $2^{16}$ at length ten with $t=\log16$,
keeping all odd slots for the local identities. It checks 237,155
pairs with equal word and pivot cofactor. Of these, 18,363 share a
kept coordinate and 217 share coordinates on multiple primes. The
checks concern (2), the level weights, the candidate list and the
overlap calculation. They do not test an asymptotic constant in (1).
