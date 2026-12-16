# The first place on the number line where a prime distance occurs

16 December 2026 · [Exact certificate and census](../experiments/drop_first_gap.py)
· [First starts by word](Drop-first-appearances.md)
· [First hits of prime factors](Drop-stride-chains.md)

Write $P(j)$ for prime number $j$. For $z\ge1$ define
$$
 A(z)=\min\{x>1:x\text{ odd and its first strict drop is to }x-z\}.
$$
Dropping is measured from the starting value, stopping even at
an even landing. We require an odd start because the even start
$2z$ always works. The word $10$ gives $A(z)\le4z+1$.
Also $A(z)>2z$ since the last step is a halving from at least
$x$, with odd $x$. Thus the question is finite for a particular
observed witness once all smaller starts have been checked.
We do not assume every integer drops.

Here is a statistic indexed by $j$ with a particularly clean answer.
Ask whether $A(P(j))$ takes **19 ordinary steps** to make its drop.
For $j=1,\ldots,J$ the proportion has a limit as $J\to\infty$,
strictly between **1.596% and 1.600%**. A simple test modulo
$23\cdot P(23)=1909$ finds all the candidates. In every one of
the 29 eligible residue classes, between 99.3% and 99.5% of the
candidates win even against **all** other lengths in the limit.
The limiting win rates across those classes differ by less than
$2\cdot10^{-13}$.

## 1. A graph from the prime index to the first start

Follow $j\to P(j)\to A(P(j))$. The arrows are prime lookup and
least odd start for that drop distance, respectively. For example
$$
          28\to107\to231\to1453\to3119 .
$$
Both drops, from 231 to 124 and 3119 to 1666, have length 19.
There are also consecutive prime-index levels with distance
winners of this length. The first such pair with $j$ itself prime is
$$
          j=8209,\quad P(j)=84211,\qquad
          A(j)=17615,\quad A(P(j))=180687 .
$$
The checker evaluates every odd start through $4X+1$ for the census.
Here $X=15,000,000$ with the large option.

| Prime distances $\le X$ | Eligible | Length 19 wins | Both $j$ prime and lengths at $j,P(j)$ equal 19 |
|---:|---:|---:|---:|
| 970,704 | 15,663 | 15,578 | 25 |

The first false positive is distance 124753. The earlier start
252959 has length 32. The next false positive, 144887, is beaten
by a length-94 start. The finite proportions need not fall inside
the limiting bounds. There is no independence assertion for the
two prime-index levels.

## 2. An exact limiting rule for the competition

Use shortened bits and the [affine formula](Drop-prime-indices.md).
For a fixed infinite family $w$ with $s$ ones and
$k=\lceil s\log_2 3\rceil$ bits, put $U=2^k$, $V=3^s$,
$D=U-V$ and let $C$ be its offset. The only possible start
for gap $z$ in this family is
$$
                   x_w(z)=(Uz+C)/D .
$$
This works exactly when $Uz\equiv-C\bmod D$. Indeed the
integer obtained then has the required parity word by reducing
the affine identity modulo $U$ and parity lifting. Every proper
nonempty prefix has slope above one, and the last step drops
by $z$. For an odd start we only consider $s\ge1$.

For primes $z$ tending to infinity, a fixed family can therefore
compete only on one **unit** class modulo $D$, with $D=1$
unrestricted. For a finite list of lengths, outside finitely many
exceptions simply choose the smallest slope $U/D$ among eligible
words, breaking ties by the smallest $C$. Distinct counts give
distinct slopes by unique factorization. A finite family is
bounded by a contracting proper prefix and is irrelevant to
this fixed list. Thus each winner event is eventually periodic
on prime arguments. Its limiting probability is its fraction
of unit classes modulo the lcm of the finitely many $D$, by the
[prime number theorem in progressions](https://encyclopediaofmath.org/wiki/Brun-Titchmarsh_theorem).

**Passing to all lengths.** Here is a uniform tail justification.
Let $R_k$ count infinite odd-start words first crossing below
slope one at bit $k$, zero if none. Put $\lambda=967/1000$.
A fair bit path surviving $n$ steps has more than $29n/46$ ones,
since $3^{29}<2^{46}$. Markov's inequality applied to $(17/10)$
raised to the number of ones gives survival probability at most
$\lambda^n$, as $(27/20)(17/10)^{-29/46}<\lambda$.
In particular $\sum_{k\ge K} R_k/2^k\le\lambda^{K-1}$
for $K\ge2$.

Discard primes $z\le X^{9/10}$ and take
$n=\lfloor(\log_2 X)/2\rfloor$. For any candidate $x>2z$,
a contracting prefix through bit $n$ forces a real drop there
or earlier, since its offset is at most $3^n<X^{9/10}<x$.
This offset bound follows by maximizing at the all-ones word.
Consequently a winner past $n$ must lie in the surviving parity
classes modulo $2^n$. There are at most
$(4X+1+2^n)\lambda^n=o(X/\log X)$ such starts up to $4X+1$.
Each contributes only one distance. This also covers possible
finite exceptional words of unbounded length.

For $K\le k\le n$ the winning words must be infinite families.
A slope above four gives $x>4z$, with $4z+1$ already assigned
to the distinct word $10$. Thus $D\ge 2^k/4$ for any winner.
For each unit class the
[Brun–Titchmarsh bound](https://math.dartmouth.edu/~carlp/aks041411.pdf#page=35)
gives $O(X/(\varphi(D)\log X))$ primes since $D\le\sqrt X$.
Nonunit classes contribute none in the retained range.
As $D/\varphi(D)\le k+1$ (the $j$th distinct prime is at
least $j+1$), the upper limiting probability lost to this
tail tends to zero. Therefore the finite periodic rule converges
in relative prime density to the actual winner. This works
within any fixed reduced progression as well. It gives the
limiting distribution of $A(P(j))/P(j)$, an atomic law supported
on the competing slopes, since the constant terms vanish on
each fixed finite list.

For explicit upper bounds one may now sum the limiting masses
over fixed lengths. By summation by parts
$$
 \sum_{k\ge K}\frac{4(k+1)R_k}{2^k}
 \ \le\ T(K)=4\lambda^{K-1}\left(K+1+\frac{\lambda}{1-\lambda}\right).
$$
The inequality concerns the tail of potential winners of
slope at most four. Conditioning on a fixed unit class modulo
$B$ costs at most $\varphi(B)$.

## 3. Why 19 works so well

The [30 families of length 19](Drop-prime-indices.md) occupy
30 distinct gap residues modulo $D=1909$. Exactly 506 is not a
unit. Its class contains no positive prime. The other 29 are
eligible, each for $1/\varphi(1909)=1/1804$ of primes in the
limit. Each has slope $4096/1909$.

Call a competing length faster if $2^k/E<4096/1909$ where
$E=2^k-3^s$. Within a specified eligible class the limiting
loss is the probability of the union of all faster eligibility
events. For any one such level with $R_k$ words the conditional
loss is bounded by
$$
       R_k\,\varphi(\gcd(E,1909))/\varphi(E) .
$$
This follows by CRT on unit classes. At the first faster level,
$s=12,k=20$ (ordinary length 32), use the exact number of distinct
eligible residues instead. It is 2034 and $E=517135$ is coprime
to 1909. Thus **each** class loses at least
$2034/406464>0.005$. For the upper bound the checker sums
the displayed estimates with this same correction through
$k=1700$ and adds $1804 T(1701)$. The total is less than
$0.007$. Multiply the resulting bounds on the win rate by
$29/1804$ to obtain the percentages above.

For reproducibility the checker counts $R_k$ by splitting each
surviving count into its two children, dropping all children
with $3^s<2^k$. Only the largest such $s$ can be reached from
a surviving parent. It verifies the factorizations at $k=20,39,58$
and bounds $E/\varphi(E)$ thereafter by taking consecutive
primes from 5 up while their product fits in $E$. This maximizes
the product of factors $p/(p-1)$ since $E$ is coprime to six.
All upper bounds are rounded **up** on an integer scale.

## 4. At what depth can the 29 classes differ?

Every faster level before $k=730$ has stride coprime to 1909.
Thus the **whole union** of these eligibility events is independent
of the chosen class by CRT, even if the events correlate with
one another. The first faster strides meeting 83 and 23 are at
$(s,k)=(460,730)$ and $(518,822)$ respectively. The conditional
union bound for $730\le k\le1700$ plus $1804T(1701)$ is
less than $2\cdot10^{-13}$. Each win probability lies between
the same truncated value and that value minus this bound.

One can go further. Fix the eligible residue of $z\bmod D$.
As $z$ runs through its $D$ lifts modulo $D^2$,
$x_w(z)\bmod D$ visits every residue once, since adding $D$
increments $x_w$ by 4096. Conditioning on any such lift can
affect the faster-length tests beyond the original conditioning
only if some faster stride contains $23^2$ or $83^2$.
The first such instance is $s=2790,k=4423$ with $23^2\mid E$.
Indeed prior to it the gcd with $D^2$ divides $D$, even for
the lcm of all faster strides up to that point. Hence the
conditional win rates across the lifts differ by at most
$\varphi(D^2) T(4423)<10^{-53}$. These are **asymptotic**
error bounds, with no finite-sample accuracy claim.

## 5. A phase prediction on a winning edge

Put $\eta=6-1/\log_2(9/8)$ and $\phi(x)=\{\eta x\}$ as in
[the reset law](Drop-prime-phase.md). For any fixed winning
family of positive limiting probability, the phases at the
prime distance and its first start satisfy
$$
     D\phi(A(z))-U\phi(z)\equiv\eta C\pmod1 .
$$
The limiting distribution is **uniform along this exact relation**.
Indeed on the family's progression write
$z=z_0+Dt,\ A(z)=x_0+Ut$. The fractional part $\{\eta t\}$
is uniform along the eligible primes, even after the winner
test. For a finite competitor list this follows by expanding
the resulting fixed congruence filters in additive characters
and using [Vinogradov's theorem](https://www.math.purdue.edu/~twooley/publ/20240627welldist.pdf)
at every irrational frequency $j\eta/D$ plus a rational,
$j\ne0$. The prime-density tail in §2 transfers uniformity
to the full test. The two phases therefore move by $(D,U)$
times one uniform circle parameter. Since $\gcd(D,U)=1$ this
parametrizes the full relation once. Equivalently the conditional
law at a given first phase assigns equal mass to the $D$ possible
second phases, in the limiting joint measure. For example at 19
there are 1909 branches, so the conditional probability for
any second-phase interval differs from its length by at most
$1/1909$. At length 3 there is just one branch.

This law links a prime value to its earliest start on the number
line. It gives no distribution theorem for a further prime lookup,
nor does it enforce integer cycle closure.

Run `python3 experiments/drop_first_gap.py --large` for the stated
census, or omit the flag for a short run with the same proof checks.
