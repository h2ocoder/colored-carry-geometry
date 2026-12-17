# How often does the entire contracted tree agree?

16 December 2026 · [Contraction, examples and common subtrees](Successor-ranks.md)
· [First-drop words](Drop-prime-indices.md)

Let $R(n)=\prod_{p^a\parallel n}\pi(p)^a$ be the product of
the prime indices with repetitions. Its tree is obtained by
merging the roots of the branches of the tree for $n$.
Let $C$ be shortened Collatz, performing the first forced
halving together with each odd operation. Let $F$ be the
first strict drop when it exists.

**Results, in natural density.**

* $R(n)=R(n+1)$ has density zero.
* $R(n)=R(3n+1)$ has density zero, including relative to odd
  inputs. Removing all twos from $3n+1$ leaves $R$ unchanged.
* For fixed $m\ge1$, the density of $R(n)=R(C^m(n))$ is
  exactly $2^{-m}$. Apart from a density-zero set these are
  just the inputs divisible by $2^m$.
* Among odd inputs, equality $R(n)=R(F(n))$ has relative density
  zero. Among all inputs it has density $1/2$ due to even starts.

The [common-forest result](Successor-ranks.md) shows that large
partial agreement is nevertheless typical. Exact agreement
forces equality even in the single coordinate
$$
                 f(n)=v_2(R(n)).
$$
It counts leaf children of the contracted root, equivalently
leaf grandchildren of the original root.

## 1. A Gaussian difference for two affine inputs

Fix integer forms $a n+b,c n+d$ with $a,c>0$ and $ad-bc\ne0$.
Omit the finitely many inputs making either form nonpositive.
For a uniform positive $n\le X$ we have convergence in distribution
$$
   \frac{f(an+b)-f(cn+d)}{\sqrt{6\log\log X}}
                     \ \longrightarrow\ \mathcal N(0,1).
$$
Consequently the probability of an exact tie tends to zero,
by first bounding it with any fixed neighborhood of zero
after scaling, then shrinking that neighborhood.

We give the proof to check the weights and the dependence
between the two forms. For background on this method see
[Granville and Soundararajan, *Sieving and the Erdős–Kac theorem*](https://arxiv.org/abs/math/0606039).

**Weights.** Put $w_p=v_2(\pi(p))$. For any fixed positive
integer $r$,
$$
   \sum_{p\le u}\frac{w_p^r}p
       = c_r\log\log u+O_r(1),\qquad
   c_r=\sum_{j\ge1}\frac{j^r-(j-1)^r}{2^j}.
$$
In particular $c_1=1,c_2=3$. Indeed
$\sum_{i\le y}v_2(i)^r=c_r y+O_r(\log^r(2y))$
by expanding in the indicators $2^j\mid i$ and summing floors.
Take $y=\pi(u)$ and apply partial summation, using Mertens'
formula for $\sum 1/p$. Also
$\sum_{p\le u}w_p=O(u)$.

**Truncation.** Write $L=\log\log X$ and $z=X^{1/L}$.
Keep primes $p\le z$ outside the finite set dividing
$ac(ad-bc)$. In the difference of the two $f$ values replace
multiplicities by indicators of divisibility, obtaining
$$
 W=\sum_{p\ {\rm kept}} w_p
          (\mathbf1_{p\mid an+b}-\mathbf1_{p\mid cn+d}).
$$
The error has expected absolute value $O(1+\log L)$.
To see this, both forms take distinct values within each
list and are bounded above by $B X$ with fixed $B$.
Thus divisibility by any $p^j$ has probability $O_B(p^{-j})$
by counting multiples in that interval. The fixed omitted primes
cost $O(1)$, as do all higher powers since
$\sum_p w_p/p^2<\infty$. The tail from $z<p\le BX$
costs $O(1+\log L)$ by the weight estimate.
The scaled error goes to zero in probability.

**Moments.** Compare $W$ with a sum of independent variables
$W_p$ taking the two labeled values $w_p,-w_p$ with probability
$1/p$ each and zero otherwise. The two root classes modulo
each kept prime are distinct because $p\nmid ad-bc$.
The difference between the two moments of fixed order $r$
is bounded by
$$
   O_r\left(X^{-1}\left(2\sum_{p\le z}w_p\right)^r\right)
    =o(1).
$$
Indeed, expanding products of indicators, inconsistent choices
at a repeated prime vanish in both models. Consistent ones
specify one class modulo the product of the distinct primes
by CRT, giving error $O(1/X)$ per weighted term.

All odd moments of the independent sum vanish by symmetry.
Its variance $V=2\sum_{p\ {\rm kept}}w_p^2/p$ is asymptotic
to $6L$. In the $2h$th moment every prime must occur an even
number of times. Terms with fewer than $h$ distinct primes
sum to $O_h(L^{h-1})$ by the weight estimates for the corresponding
exponents. The pairings contribute
$(2h-1)!! V^h+O_h(L^{h-1})$, since repeated primes among the
pairs likewise have at most $h-1$ distinct indices, with
$1/p^j\le1/p$. Thus all moments of $W/\sqrt{6L}$ converge
to the Gaussian moments. They determine the distribution,
proving the assertion after the truncation estimate.

## 2. Applying the comparison along Collatz paths

The first two results use the forms $n,n+1$ and $n,3n+1$.
A fixed residue restriction is handled by substituting that
progression into both forms. This preserves nonproportionality.

On a fixed class modulo $2^m$, write $n=2^m t+r$ with
$0\le r<2^m$. Its first $m$ shortened decisions are fixed.
The endpoint is $(3^s n+B)/2^m$, integral affine in $t$,
where $B\ge0$ and $B=0$ exactly for the all-even word.
For $B>0$ the two affine forms in $t$ are nonproportional,
so the comparison applies. For the all-even class we have
$R(n)=R(n/2^m)$ identically. This proves the exact density.

For the first drop, fix a horizon $m$. On each of the finitely
many parity classes the first prefix with slope below one,
if present, gives the first drop for every sufficiently large
input in that class. All earlier slopes exceed one, since
$3^s=2^k$ is impossible for $k>0$. On an odd start the
crossing prefix has a positive offset. The Gaussian comparison
therefore applies to that first drop on the class.

The upper relative density of odd starts still unaccounted
for is at most
$$
  2\,\Pr\{\operatorname{Bin}(m,1/2)\ge m\log_3 2\}.
$$
Indeed the shortened words are in bijection with classes
modulo $2^m$ by parity lifting, and if the final slope is
below one some crossing has occurred. This bound tends to zero
since $\log_3 2>1/2$. Send $m$ to infinity after $X$.
This even proves the same Gaussian limit for
$(f(n)-f(F(n)))/\sqrt{6\log\log X}$ on odd starts if arbitrary
values are assigned to inputs with no drop. Their density
is zero. The argument leaves individual exceptional inputs
and the existence of nontrivial cycles unresolved.
