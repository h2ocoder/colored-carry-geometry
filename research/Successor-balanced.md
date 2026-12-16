# Rational returns with uniformly high prime-index products

16 December 2026 · [Checker](../experiments/successor_balanced.py)
· [Rank estimates](Successor-rank-loss.md)

Write $R(n)=\prod_{p^e\parallel n}\pi(p)^e$, $r(n)=\log R(n)/\log n$.
There exist positive rational odd Collatz cycles of period $q$
(counting odd states), all halving counts one or two, with minimum
$m'$ and integer $m\to\infty$ satisfying

* $20m\le q\le21m$ and $0<|m'-m|<14(8/9)^{\lfloor m/2\rfloor}$.
* The same $h\sim\log m/\log9$ steps on **each** side of $m$ give
  valid positive integer trajectories, with every other exposed
  state above $m$ and $r(z)=1-o(1)$ uniformly on these integers.
* With $p$ the total halving count, the reduced denominator of every
  rational state is exactly $D=2^p-3^q$. All $q$ reduced numerators
  $n_i$ have $r(n_i)=1-o(1)$ uniformly.

These numerators obey $2^{a_i}n_{i+1}=3n_i+D$.
The middle of the integer trajectory starting from $m$ is unconstrained.
In particular this gives no integer cycle or bounded absolute
integer return defect. It shows how close simultaneous real and
two-sided congruence tests can come while retaining high rank.

## 1. Choose the exterior

Put $\theta=\log_2 3$, $\rho=8/9$. For each sufficiently large $h$
choose $q$ with
$$
 \log q=h\log9+h^{3/4}+O(1),\qquad
 p=\lceil q\theta\rceil,\quad d=p-q\theta\in(1/4,1/3).
$$
This follows from the density of irrational rotation, with bounded
gaps for a fixed open interval by compactness. Put $A_i=\lfloor i\theta\rfloor$
for $0\le i\le h$ and $q-h\le i<q$, and $A_q=p$.
Let the odd step from $i$ have exponent $a_i=A_{i+1}-A_i$.

Choose $m\in[q/21,q/20]$ by CRT. The first $h$ steps prescribe a
single residue modulo $2^{A_h+1}$ by imposing the last odd parity
after clearing denominators. Indeed if $Z_i=2^{A_i}x_i$ then
$Z_{i+1}=3Z_i+2^{A_i}$, so $v_2(Z_h)=A_h$ gives all preceding
valuations backwards. Inverting the last $h$ steps from $m$ imposes
one class modulo $3^h$ by the unit slopes in $(2^a x-1)/3$.
Use a lift modulo $3^{h+1}$ to keep the earliest predecessor
coprime to three. All states are then units at two and three.

For each prime $5\le\ell\le\sqrt h$, avoid the at most $2h+1$
residue classes making an exposed state zero modulo $\ell^e$,
where $e$ is minimal with $\ell^e>2h+1$. All the slopes are units
there. Total log modulus is at most $h\log9+O(\sqrt h\log h)$,
so a representative exists. Forward proper slopes exceed one.
All backward slopes are at least $2^d$ and below $2^{d+1}$.
The affine corrections in either direction are $O(h)$ by the
bounded ratios of partial slopes. Thus all states are comparable
to $m$ and the marked one is the minimum. The small-prime part
has log $O(\sqrt h\log h)=o(\log m)$. For larger primes use
$\log\pi(\ell)/\log\ell\to1$ as in the linked rank note.
This proves the integer assertion.

## 2. Fit the real minimum with free choices left over

For any completion the minimum candidate is
$$
 C/D=\frac{S}{3(2^d-1)},\quad
 S=\sum_{i<q}2^{A_i}/3^i,\qquad
 C=\sum_{i<q}3^{q-1-i}2^{A_i}.
$$
This follows by composition. The cyclic shifts give positive odd
numerators over $D$, coprime to 3 since only the last term survives
modulo 3. Our completions all have $A_i<i\theta$ for $0<i<q$,
so every other state strictly exceeds the initial one by its forward
slope. The period is therefore exactly $q$.

For $h\le K\le2m$ extend the floor rule through $K$, then insert
$(1,2)^m$ followed by $1^u2^b$ up to the fixed suffix, where
$$
 v=u+b=q-h-K-2m,\qquad b=A_{q-h}-A_K-3m-v .
$$
Both run lengths are positive since $v\ge16m-h$ and
$b=(\theta-1)v+(2\theta-3)m+O(1)$. Each alternating pair shrinks
the slope weight $2^{A_i}/3^i$ by $\rho$. The final two runs
first shrink and then increase it to a value below one.

Write $S_K$ for this sum, $T=3m(2^d-1)\in(m/2,4m/5)$.
We have $S_h\le2h+21<T$ by geometric sums for the alternating
pairs and the two runs (bounded by 15, 3 and 3).
Also $S_{2m}\ge m$. Pick adjacent $S_K\le T<S_{K+1}$.
The new floor increment must be two, since a one merely moves
a trailing one ahead of the alternating pairs and decreases the sum.

Consequently $w=2^{A_K}/3^K$ satisfies $4w/3<1$. Independently
exchanging any pairs to $(2,1)$ preserves all proper slope tests.
Pair $j$ starting at zero adds $(2/3)w\rho^j$ to $S$.
The $K+1$ word after position $K$ starts with $(2,1)^m 2 1^u2^{b-1}$,
so its sum exceeds the fully exchanged $K$ sum by at most
$w\rho^m\sum_{j=1}^u(2/3)^j\le2w\rho^m$.
Thus $0\le T-S_K\le6w$, the infinite sum of exchange weights.
Use the first $B=\lfloor m/2\rfloor$ choices greedily from below.
Each weight is at most the remaining infinite tail, so the residual
lies in $[0,6w\rho^B]$. Every assignment of the remaining choices
then has $|C/D-m|\le12\rho^B$.

## 3. Retain the entire denominator

Take the last $m-B$ choices independently and uniformly.
For a modulus $M\ge2$ coprime to six, the coefficients in $C$
are units in geometric progression of ratio $8/9$. At each
nonzero Fourier frequency their centered residues divided by $M$
cannot stay below $1/17$ in magnitude through a block of
$2+\lceil\log_9 M\rceil$ terms. Otherwise $9r_{j+1}=8r_j$
holds exactly since the difference is integral of magnitude below
one. The first nonzero integer numerator would be divisible by
a power of nine greater than $M$. Each such block gives a Fourier
factor of magnitude at most $\cos(\pi/17)<1$. Fourier inversion
bounds each residue probability by
$$
               1/M+O(\exp(-c q/\log(2M)))
$$
with the same absolute error in the lower direction.

For primes $\ell\mid D$, $\ell\le q^3$, apply inclusion-exclusion
through an odd order near $100\log q$ for a lower bound on avoiding
all of them. There are $\exp(O(\log^2 q))$ terms with moduli of
that size at most, so the total Fourier error is negligible.
For the independent model the omitted terms have total absolute
size at most $\sum_{j>100\log q-2}(3\log q)^j/j!<q^{-10}$
for large $q$, using $\sum_{2\le n\le q^3}1/n\le3\log q$.
The full product is $\gg1/q$. Indeed there are only $O(q)$
distinct prime factors of $D$, and the $j$th one is at least $j+1$,
so bounding the factors from below by $j/(j+1)$ telescopes.
For $q^3<\ell\le\exp(q^{1/3})$ the probability bound above
is $O(q^{-3})$ per prime. For larger primes condition on all
but $L=\lfloor q^{1/3}/\log9\rfloor$ consecutive free choices.
The $2^L$ sums after scaling by a unit are distinct modulo $\ell$,
since their representatives $\sum_{j<L}b_j8^j9^{L-1-j}$,
$b_j\in\{0,1\}$, are below $9^L$ and distinct by reduction
modulo eight at the first differing digit. Thus each such prime
costs at most $2^{-L}$. There are $O(q)$ primes dividing $D$.
We obtain $\gcd(C,D)=1$ with probability $\gg1/q$,
automatically excluding exact equality with $m$.

Every cyclic numerator $C_i$ contains at least one unbroken interval
of $\gg q$ free pairs, since a rotation cuts at most one pair and
splits the remaining interval at most once. Conditional on the
other bits the same Fourier estimate applies. For each prime
$5\le\ell\le\sqrt q$ use the least power $\ell^e>q^4$.
The union bound over all rows and such primes costs
$O(q^{3/2} q^{-4})$. The two requirements can therefore be met
simultaneously. Since $D$ is a unit at two and three, coprimality
propagates along $2^{a_i}C_{i+1}=3C_i+D$. Thus $n_i=C_i$,
with $\log n_i\gg q$ and small-prime part of log
$O(\sqrt q\log q)$. The same argument as §1 gives the claimed
uniform rank limit.

## 4. A finite certificate

Run python3 experiments/successor_balanced.py from the root.
For $h=2,m=379,q=7588,p=12027,K=350$ the denominator has
12025 bits, the minimum differs from 379 by less than $2^{-37}$,
and all 7588 reduced numerators satisfy $r(n_i)>3/4$.
The finite threshold is weaker than the asymptotic result.

The checker lists every prime with $\pi(\ell)^{25}\le\ell^{19}$
below $2^{19}$. Above that bound none qualify. Indeed for
integer $t\ge2^{19}$ the central binomial coefficient with
$k=\lfloor t/2\rfloor$ lies between $2^{2k}/(2k+1)$ and
$t^{\pi(t)}$ by factorial valuations. Thus
$\pi(t)\ge0.99t/\log_2 t>t^{19/25}$ by the endpoint comparison
and monotonicity of $t^{6/25}/\log_2 t$. For each numerator,
the part supported on listed primes is below $n_i^{1/76}$ by
exact gcd tests, giving $r(n_i)>(19/25)(75/76)=3/4$.
