# How sparse are exact product relations in one cycle?

[Rank near a record](Record-rank.md) · [Rank over a whole period](Multiplicative-rank.md) · [Related starting integers](Product-exceptions.md)

Use the shortened map $T(x)=x/2$ on even inputs and
$T(x)=(3x+1)/2$ on odd ones. Let $m$ be the minimum of a
hypothetical positive integer cycle. The following results apply
for $m\ge 2^{64}$, with finite tests for other windows in §2.
This is a conditional size threshold, without assuming a particular
verified range for the Collatz conjecture.
Write $L=\log_3 m$ and

$$
k=\lfloor L-5\log_3 L\rfloor.
$$

Consider either of the following lists.

* The first $k$ odd states starting at the minimum, counting the
  minimum itself.
* All odd states in any $k$ consecutive shortened inputs on the
  cycle, with no restriction on the starting position.

If the list has $n$ entries, its $2^n$ subsets are distinguished
by positions. Include the empty product 1.

**Theorem.**

1. Two different subsets with the same cardinality always have
   different products.
2. For subsets of different sizes, cancel common positions.
   For each positive difference in cardinality there is at most
   one remaining ordered pair giving an equality, listing the
   larger subset first. In particular, the minimum list has
   **more than $0.992\cdot 2^n$ distinct products**. The arbitrary
   window has more than $0.96\cdot 2^n$.
3. All equalities can be eliminated by removing at most
   $1+\lfloor\log_3 n\rfloor$ consecutive positions, for $n\ge1$.
   On shortening either window by replacing $k$ with
   $\lfloor L/2-3\log_3 L\rfloor$, at most one equality remains
   after cancellation and orientation. Removing a single
   position then suffices.
4. No removal is necessary on a window of
   $\lfloor 2\sqrt{\log_2 m}\rfloor$ shortened inputs anywhere on
   the cycle, or the first $\lfloor 2\sqrt{\log_2 m}\rfloor$ odd
   states from its minimum.

The statements concern exact products of states on a single
path. For example $x_i x_j=x_u x_v$ with four distinct positions
is excluded in the longer windows. An equality modulo 32 is a
different condition and can occur. To apply a subproduct
obstruction to an actual cycle one must also justify the required
delays at the selected positions. The minimum alone is guaranteed
never to drop below itself. These results do not exclude a cycle.

## 1. A two-sided window around a local minimum

Write the odd states of the window as $x_0,\ldots,x_{n-1}$
in chronological order, $2^{e_j}x_{j+1}=3x_j+1$ and
$E_i=\sum_{j<i}e_j$. Assume $n\ge2$ since the smaller cases are
immediate when the inputs exceed 1. Choose $Y=x_t=\min_i x_i$.
The proof uses no closing equation, and works on any positive
integer path satisfying the given size conditions.

Set

$$
Q=2^{E_t}3^{n-1-t},\qquad
B_i=\sum_{j=t}^{i-1}3^{t-j-1}2^{E_j-E_t}.
$$

For $i<t$ the sum means the negative of the sum from $i$ to
$t-1$. Iterating in either direction yields

$$
x_i=3^{i-t}2^{E_t-E_i}(Y+B_i),\qquad Q B_i\in\mathbb Z.
$$

More precisely, for $i<j$,

$$
v_3(B_j-B_i)=t-j,\qquad v_2(B_j-B_i)=E_i-E_t .              \tag{1}
$$

The last term in the difference has uniquely lowest valuation
at 3, and the first has uniquely lowest valuation at 2.
For a nonzero rational, the valuation counts exponents in the
numerator minus those in the denominator.

Use $z_i=\ln(1+B_i/Y)$. Taking the ratios of consecutive
expressions gives

$$
z_{j+1}-z_j=\ln(1+1/(3x_j)),\qquad |z_i|\le n/(3Y).
$$

This controls even the part preceding the minimum. The
denominator $Q$ charges the earlier divisions and the later
odd steps only.

## 2. Finite size conditions

Define

$$
g(H)=\min_{1\le a\le H}\;
\min_{b\in\mathbb Z}
\frac{|3^a-2^b|}{\max(3^a,2^b)}.
$$

For each $a$ the two powers of two bracketing $3^a$ suffice.
The entire test can use integers. For the first-moment conclusions
we need

$$
\boxed{\quad Y>Qn^4,\qquad 2n^3/(3Y)<g(2n^3).\quad}          \tag{2}
$$

The second-moment conclusions additionally use

$$
Y>8 Q^2 n^5.                                                \tag{3}
$$

In the first list $Q=3^{n-1}$. In the second,
$E_t+(n-1-t)\le k-1$, so $Q\le 3^{k-1}$. These give the first
inequality of (2) and (3) for the shorter lengths. Details of
the explicit size threshold are in §7.
The logarithmic separation in (2) is also automatic asymptotically.
The two-logarithm bound of Matveev, as quoted in
[Theorem 1 of *Linear forms in logarithms*](https://pub.math.leidenuniv.nl/~evertsejh/linearforms.pdf),
gives $|a\ln3-b\ln2|\gg H^{-C}$ for $1\le a\le H$ and the
two bracketing choices of $b$, with some absolute $C$.
Indeed $b\le 2H$ and the form is nonzero. Since the quotient
defining $g$ is $1-\exp(-|a\ln3-b\ln2|)$, it too is bounded
below by a fixed negative power of $H$, up to a constant.
Here $n\le L$ and $Y\ge m=3^L$. The finite criterion itself
does not require this external theorem.

## 3. Short balanced relations must satisfy exact moments

For integers $c_i$ with $|c_i|\le 2n$ suppose

$$
\sum_i c_i=0,\qquad \prod_i x_i^{c_i}=1.
$$

Taking logs gives

$$
\left(\sum_i ic_i\right)\ln3-\left(\sum_i E_i c_i\right)\ln2
=-\sum_i c_i z_i .
$$

The right hand side has magnitude at most $2n^3/(3Y)$, and
$|\sum_i ic_i|\le 2n^3$. Any nonzero left hand side has
magnitude at least $g(2n^3)$ by $1-e^{-w}\le w$ for $w\ge0$.
When the first coefficient vanishes but the second does not,
use $\ln2>g(2n^3)$ directly. Thus (2) forces both coefficients
to vanish, and $\sum c_i z_i=0$.

For $|z|\le1/3$ we have $|e^z-1-z|\le z^2$. Consequently

$$
\left|\sum_i c_i B_i\right|\le \frac{2 n^4}{9Y}<\frac1Q .
$$

The common denominator proves $\sum c_i B_i=0$.
If (3) also holds then $|B_i/Y|\le 2n/(3Y)<1/2$. Using
$|\ln(1+w)-w+w^2/2|\le |w|^3$ for $|w|\le1/2$ gives

$$
\left|\sum_i c_i B_i^2\right|\le \frac{32 n^5}{27Y}
<\frac1{Q^2}.
$$

Thus the second moment vanishes too.

If all $|c_i|\le2$, any nonzero balanced relation is now
impossible. Indeed let $h$ be its last nonzero index. Then
$h>0$ and $\sum c_i(B_i-B_0)=0$. The term at $h$ has uniquely
lowest valuation at 3 by (1), because $c_h$ is a 3-adic unit.
This proves the equal-cardinality assertion. It also proves
uniqueness per degree imbalance. Subtracting two relation vectors
with entries in $\{-1,0,1\}$ of the same degree gives a balanced
relation with coefficients of magnitude at most 2.

## 4. Where unbalanced relations must end

Orient a nonzero relation $c$ with entries in $\{-1,0,1\}$ so
$D=\sum_i c_i>0$. It uses both signs since all states exceed one.
For any two such relations $c,c'$ the combination $D'c-Dc'$
is balanced and has coefficients of magnitude at most $2n$.
Therefore all relations share one rational number

$$
U=\frac{\sum_i c_i B_i}{D}.
$$

If $l,h$ are the first and last nonzero indices, then $l<n-1$
and $h>0$. Applying (1) separately at the two ends gives

$$
v_3(U-B_0)=t-h-v_3(D),\qquad
v_2(U-B_{n-1})=E_l-E_t-v_2(D).
$$

Thus $h+v_3(D)$ and $E_l-v_2(D)$ are constant across all
relations. Since $1\le D\le n$, the possible last indices lie
in a single interval of at most $1+\lfloor\log_3 n\rfloor$
positions. Removing this interval destroys every relation.

With (3), all relations also share
$V=(\sum c_i B_i^2)/D$. Applying (1) to the squares of
$B_i-B_0$ gives

$$
v_3(V-2B_0 U+B_0^2)=2(t-h)-v_3(D).
$$

Subtracting the preceding valuation at 3 shows that $h$
itself is constant. If there were two different relations, take
$c-\varepsilon c'$ with $\varepsilon=\pm1$ chosen to cancel their
common last position. This is nonzero by the orientation and
has entries of magnitude at most 2. If its degree vanishes, §3
excludes it. Otherwise its own normalized moments are $U,V$
by linearity. Its leading coefficient is still a 3-adic unit,
so the same valuations force the same last position, a
contradiction.

## 5. Counting collisions, including unequal sizes

Put $Z=\max x_i$. If $Z\le Y^{1+\rho}$, a relation of
degree $D>0$ and support size $s$ gives

$$
Y^{(s+D)/2}\le Z^{(s-D)/2},
\qquad s\ge (1+2/\rho)D.
$$

One relation of support $s$ represents exactly $2^{n-s}$
unordered pairs of colliding subsets, by adjoining arbitrary
common positions outside its support. Subtracting the total
number of pairs from $2^n$ is a lower bound on the number of
distinct products, since a group of $b$ equal products loses
$b-1\le\binom b2$ values.

At the minimum $Z+1\le (3/2)^{n-1}(Y+1)$, so $\rho=0.37$
suffices since $n\le L$, $(1+1/Y)\cdot2/3\le1$, and
$\log_3(3/2)<0.37$.
Thus $s>6.4D$. By uniqueness per degree the fraction of products
lost is at most

$$
2^{-7}+\sum_{D\ge2}2^{-6.4D}<0.008.
$$

On any window of $k$ shortened inputs each step and its inverse
along the path change the size by a factor at most two.
Thus $Z/Y\le2^{k-1}$, so $\rho=0.632$ suffices. Then $s>4D$,
giving a loss of at most $\sum_{D\ge1}2^{-4D-1}=1/30<0.04$.

## 6. A shorter window with no exceptions

For an arbitrary window of $k'=\lfloor 2\sqrt{\log_2 m}\rfloor$
shortened inputs pair each negative position of a putative relation
with a different positive position. Let $a=(s-D)/2$ be the number
of pairs. There are $D$ unpaired positive positions and $2a<k'$.
One step changes $\log_2 x$ by at most 1 in absolute value. Thus

$$
\log_2 m\le D\log_2 m\le
\sum_{\rm pairs}|i-j|\le a(k'-a)<(k')^2/4\le\log_2 m.
$$

The middle bound uses the actual shortened positions of the
selected odd inputs. The largest possible sum of distances is at
most the sum of the largest $a$ positions minus the sum of the
smallest $a$ positions. This contradiction excludes every unbalanced
relation. Section 3 already excludes the balanced ones.

For the odd states beginning at the minimum we may even take

$$
R=(3+1/m)/2,\qquad k'=\lfloor 2\sqrt{\log_R m}\rfloor .
$$

Sort these $k'$ odd states by size. Each adjacent ratio is at
most $R$, because the original path starts at the smallest value
and every upward step has ratio at most $R$. A larger gap could
never have been crossed. Apply the same distance argument to
the sorted indices with logarithms to base $R$. The balanced
argument still applies in chronological order by §7.
This proves assertion 4 and improves its minimum-window length.

## 7. Verifying the threshold $m\ge 2^{64}$

Set $B=\log_2 m\ge64$. For the main lengths $n\le k$,
$Qn^4\le 3^{k-1}L^4\le m/(3L)$. At the shorter lengths
$n\le L/2-3\log_3 L$ we also have $8Q^2 n^5\le8m/(9L)$.
For either square-root length in §6,
$n\le k'\le 2.7\sqrt B$ since $\log_2(3/2)>0.58$.
Here $Q\le 3^{k'-1}$ and
$$
\log_2(Qn^4)\le 1.6\cdot 2.7\sqrt B+4\log_2(2.7\sqrt B)<B.
$$
The quotient by $B$ decreases from a value below one at 64.

It remains to check $g(2n^3)>2n^3/(3Y)$, using $n\le B$.
On each range below take the indicated upper endpoint $F$.
A reduced rational $a/b$ can be chosen with
$$
2F^3<b\le b_{\max},\qquad |b\log_2 3-a|<1/(4F^3).
$$

| Range of $B$ | $F$ | $b_{\max}$ |
|---|---:|---:|
| $64\le B\le512$ | $512$ | $10^{11}$ |
| $512\le B\le10^{18}$ | $10^{18}$ | $10^{58}$ |

Indeed the following exact check uses the power series for
$\ln x$ in $z=(x-1)/(x+1)$ and a geometric bound on its tail.
The only role of `limit_denominator` is finding a candidate,
which the subsequent inequalities verify.

```python
from fractions import Fraction as F

def bounds(x):
    z = F(x-1, x+1)
    lo = 2*sum(z**(2*j+1)/(2*j+1) for j in range(240))
    return lo, lo+2*z**481/(481*(1-z*z))

l2, u2 = bounds(2)
l3, u3 = bounds(3)
for start, end, cap in [(64, 512, 10**11), (512, 10**18, 10**58)]:
    r = (l3/u2).limit_denominator(cap)
    a, b = r.numerator, r.denominator
    eps = F(1, 4*end**3)
    assert 2*end**3 < b <= cap
    assert -eps < b*l3/u2-a < b*u3/l2-a < eps
    assert 16*cap*start**3 < 3*2**start
```

For $1\le u\le2n^3<b$ and any integer $v$, $|ua-vb|\ge1$.
Subtracting the approximation error yields
$|u\ln3-v\ln2|>1/(4b)$ and hence $g(2n^3)>1/(8b)$.
Here $1-e^{-w}\ge\min(w/2,1/2)$ for $w\ge0$.
The last line of the check suffices because $2^B/B^3$ is
increasing on each range.

For $B\ge 10^{18}$ use the same Matveev estimate as in §2,
with logarithmic height bounds 2 and 1, degree 1, and
coefficients at most $4B^3$. The constant is bounded by
$4\cdot30^6\cdot3^6<3\cdot10^{12}$. Thus
$$
-\ln g(2n^3)\le \ln 2+3\cdot10^{12}\ln(4eB^3)
< B\ln2-3\ln B.
$$
For the strict inequality use $\ln(4eB^3)<130$ at $B=10^{18}$
and $\ln2>1/2$. The left bound divided by $B$ decreases,
whereas the right side divided by $B$ increases.
This proves (2) throughout the stated range.

These are local restrictions. They do not force unrelated
windows to share a given product or supply an incompatibility
among all the states of a cycle.
