# How many minima can pass a logarithmic number of resets?

16 December 2026 · [Integer certificates](../experiments/drop_reset_height.py)
· [Phase law](Drop-phase-lock.md) · [Two-sided grid](Drop-spine-crt.md)

Fix an upper bound $Q$ on the token count $q=s/2$. Consider
standard whole-line counts and a paired prefix from the minimum.
Require the [forward and ternary tests](Drop-phase-lock.md) through
$J$ consecutive pairs. Either order $(1,2)$ or $(2,1)$ may occur at
each pair, independently. The tests are specified precisely below.

* After $J=\lceil0.31\log_2 Q\rceil$ pairs, **at most $O(Q^{0.31})$
  different positive integer minima** can pass, over *all* $q\le Q$
  combined. At fixed counts the bound is $O(Q^{0.30})$.
* After $J=\lceil4\log_2 Q\rceil$ pairs, **each surviving integer
  determines at most one count pair** $(n,q)$ for sufficiently large
  $Q$. Thus only $O(Q^{0.31})$ count pairs can pass this longer test.
  The starting integer forces all tested placements and simple counts,
  even when the latter are not given in advance.
* Counting periods directly sharpens the latter bound to
  $O(Q^{0.24})$. Allowing **all three orders and all placements**
  still leaves only $O(Q^{0.66})$ possible periods after
  $\lceil10\log_2 Q\rceil$ layers, without a pairing assumption.
  The variable stopping depth of §6 improves this to $O(Q^{0.64})$.
  With an external logarithmic form estimate, the paired and
  all-order period exponents improve to $0.105$ and $0.4$.

A paired prefix contains a complete reset interval every four or five
pairs apart from bounded end effects. The estimates allow all timing
choices, including the exceptional phases. In particular they apply
to whole integer cycles satisfying the phase hypotheses and having the
stated paired prefixes. These are upper bounds on the number of
survivors. A single exceptional cycle would be consistent with them.

## 1. A sharper elementary height estimate

We first improve the exponent 40 in the
[two-sided elementary bound](Drop-free-excursions.md#1-an-elementary-two-sided-bound)
to $\sigma=219/20$. This is a direct auxiliary polynomial argument
for use here. We make no claim about the best published irrationality
measure. For positive integers $j$ and integers $l$,
$$
             |l\ln 2-j\ln 3|\gg j^{-\sigma}.                 \tag{1}
$$
Write $\Lambda=l\ln 2-j\ln 3$, assuming $j<l<2j$ since the other
cases are immediate. Use the polynomial
$$
 P(x)=(x-2)^{26}(x-3)^{37}(x-4)^{24}
       (5x-12)^8(6x^2-35x+48)^2 .
$$
For an odd positive integer $k$ write $P(x)^k=\sum_i c_i x^i$.
Its degree is $99k$, and the coefficients alternate in sign since
all the roots are real and positive. Put $d=47k$. Take $e=1$
if $\Lambda>0$ and $e=0$ otherwise. This gives
$c_{d-e}\Lambda<0$, since $99k-d=52k$ is even. Put
$$
 I_a=\int_a^{a+1}\frac{x^e P(x)^k}{x^{d+1}}\,dx,\qquad
 S=(l-2j)I_2+(l-j)I_3 .
$$
We have $I_2<0<I_3$, hence $S>0$. Its logarithmic term is
$c_{d-e}\Lambda$. All the remaining terms have denominators dividing
$L=\operatorname{lcm}(1,\ldots,52k+1)$. Indeed the nonzero exponents
$i+e-d$ in the antiderivative have absolute value at most $52k+1$.
Also
$$
 v_2(c_i)\ge94k-2i,\qquad v_3(c_i)\ge47k-i,
$$
by substituting $4x$ and $3x$ into the five factors. The respective
contributions before the $k$th power are $(26,0,48,16,4)$ and
$(0,37,0,8,2)$. This clears the powers of the endpoints $2,3,4$
for negative exponents. Thus $L(S-c_{d-e}\Lambda)$ is a positive
integer.

Let $A=3.025^{52}$, $r=13/5$, $E=146/10^{10}$ and $C=6\cdot10^{85}$.
By the [elementary lcm estimate](Drop-elementary-period.md),
$L\le 3.025 A^k$. The [checker](../experiments/drop_reset_height.py)
verifies
$$
 A\max_{2\le x\le4}\frac{|P(x)|}{x^{47}}<E,\qquad
 A|P(-r)|/r^{47}<C,\qquad E^{219}C^{20}<1 .
$$
The first inequality uses 240,000 closed rational subintervals,
bounding each linear factor and the quadratic by its largest absolute
endpoint value on that interval. The quadratic vertex is a grid point.
Consequently $LS\le 7j E^k$ and
$L|c_{d-e}|\le 3.025 r C^k$ by the alternating signs.
Choose the smallest positive odd $k$ for which $14jE^k<1$.
The positive integer then gives $|\Lambda|\gg C^{-k}\gg j^{-\sigma}$,
since $k\le \log(14j)/\log(1/E)+2$ and
$\log C/\log(1/E)<\sigma$. This proves (1).

## 2. What is tested

Write $g=\log_2(9/8)$, $\delta=n-qg$, $z=2^{-\delta}$.
Take $0<\delta<g$, $z>.99$ and $1\le q\le Q$. Use
$Q_i=\lfloor(i-\delta)/g\rfloor$ for $1\le i<n$, $Q_0=0$,
and $b_i=Q_i-Q_{i-1}-2\in\{3,4\}$. Require $2J\le n-2$ so
the last tested cut is nonterminal. Set
$P_i=9^{Q_i}/2^{3Q_i+i}$ and $\lambda_i=z/P_i$, in $(1,9/8)$
for $0<i<n$.

Start with an integer $m>4096$. Require the forward bits and integral
left transitions with input $u_0=m$ at all tested layers. Take
$y_i=\lfloor\lambda_i u_i\rfloor+3$ and require $y_0=m$,
$y_i\equiv1\bmod9$ and the two valuation tests of
[§4 of the phase proof](Drop-phase-lock.md)
$$
 p_{i+1}=(v_2(9u_i+25)-4)/3,\qquad
 b_{i+1}-p_{i+1}=(v_3(4y_i+5)-3)/2\qquad (0\le i<2J).
$$
The same proof there gives the exact right inverse transitions
throughout this finite prefix. It needs just $2<y_i-\lambda_i u_i\le3$
and the final residue, without a terminal check for this implication.
We may equivalently test the right transitions themselves along with
these necessary local conditions.

The root has $2<(1-z)m\le3$, hence $\delta\asymp1/m$.
Taking $j=2q$ and $l=3q+n$ in (1) gives $m\ll Q^\sigma$.
For each tested pair let
$$
 \mu=3^{10}/2^{13},\qquad a=\log_2\mu,\qquad
 \kappa=13+(4/g-10)\log_2 3.
$$
The left slope through $k$ pairs is $\mu^k$, and the right inverse
slope is $\mu^k/P_{2k}$. Two surviving integers sharing their first
$k$ placement pairs and the corresponding simple counts therefore
differ by a multiple of
$$
 M_k=2^{13k}3^{2Q_{2k}-10k}\asymp2^{\kappa k}.               \tag{2}
$$
This follows by subtracting the forward and inverse equations over
the shared prefix. The left flank uses $13k$ bits and $10k$ ones,
and the right flank takes the remaining $2Q_{2k}-10k$ ones.

At fixed counts the corresponding final intercepts differ by
$(1-z)\mu^k(m-m')/P_{2k}$. Hence for $U\le m,m'<2U$ the same
prefix gives
$$
                      |m-m'|\ll U\mu^{-k}.                    \tag{3}
$$
The constants are uniform because $8z/9<P_{2k}\le1$ for $k>0$,
and the intercept interval has length one. Thus for
$k=\lceil\log_2 U/(\kappa+a)\rceil+O(1)$, with the added constant
sufficiently large, at most one such $m$ is possible per prefix.
This is the sharpening from using the real phase as well as both
prime powers.

## 3. Counting over all drifts

Work in a dyadic height band $U\le m<2U$. For bounded $U$ the
number of integers in the band is bounded. For sufficiently large
$U$ all counts $Q_i$ through $i=O(\log U)$ agree with
$\lfloor i/g\rfloor$, independent of the candidate. Indeed
$i-g\lfloor i/g\rfloor\gg i^{-\sigma}$ by (1), larger than
$\delta=O(1/U)$ throughout this range. So (2) alone with
$k=\lceil\log_2 U/\kappa\rceil+O(1)$ gives
$O(U^{1/\kappa})$ minima per band whenever $J\ge k$.

Set $x=1067/100$. For $U\le Q^x$ the above choice fits in $J$
since $x/\kappa<0.31$. The total number of minima in these bands
is $O(Q^{x/\kappa})$ by the geometric sum.

For $U>Q^x$ all possible count pairs $(n,q)$ in the band are
multiples of one coprime pair $(n_0,q_0)$. Indeed the determinant
of any two such pairs is an integer of absolute value $O(Q/U)<1$
for large $Q$, by $0<n-qg\ll1/U$. If $h$ is the largest occurring
multiplier then
$$
              1/U\gg h(n_0-q_0g)\gg hq_0^{-\sigma}
                           \ge h^{1+\sigma}Q^{-\sigma}.
$$
There are at most $h\ll (Q^\sigma/U)^{1/(1+\sigma)}$ possible
pairs. At each one (2) and (3) give $O(U^{1/(\kappa+a)})$ minima,
and the required prefix length fits since
$\sigma/(\kappa+a)<0.30$. Their product decreases geometrically
with $U$ since $1+\sigma<\kappa+a$. Thus these bands contribute
$$
           O\left(Q^{(\sigma-x)/(1+\sigma)+x/(\kappa+a)}\right).
$$
The exponent is below $0.31$, as the checker verifies by integer
bounds for $\log_2 3$. The fixed-count claim follows directly by
summing $O(U^{1/(\kappa+a)})$ up to $U\ll Q^\sigma$.

## 4. Recovering the count pair

Two survivors with the same $m$ have the same $u_i,y_i$,
placements and $b_i$ throughout the tested layers. This holds by
induction since the two valuations determine $p$ and $b-p$, then
the forward and inverse maps determine the next pair of states.
In particular $P_{2J}$ is the same. Subtracting the two final
intercepts, with $u_{2J}\ge \mu^J m$, gives
$$
              |z-z'|\ll\mu^{-J}/m .
$$
If $q\ne q'$, then (1) gives
$|\delta-\delta'|\gg Q^{-\sigma}$ by applying it to the difference
of count pairs, so also $|z-z'|\gg Q^{-\sigma}$. This is impossible
for sufficiently large $Q$ if $J\ge4\log_2 Q$ since $4a>\sigma$.
Equal $q$ already implies equal $n$ by the range for $\delta$.

Run `python3 experiments/drop_reset_height.py` for the rational
bounds and the exponent comparisons. No exclusion of all large
periods follows from the surviving-count bound.

## 5. Counting periods more sharply, with or without pairing

For counting possible **periods** we may forget the number of
surviving minima at a given period. In the paired test with
$J=\lceil4\log_2 Q\rceil$, split at height $Q^{8.1}$.
The lower range gives $O(Q^{8.1/\kappa})$ integers by (2) and
therefore as many count pairs at most by §4. The higher range
gives $O(Q^{(\sigma-8.1)/(1+\sigma)})$ count pairs by the collinearity
argument of §3 alone. Both exponents are below $0.24$.

**All orders.** Allow every standard placement, and also both
nonstandard orders in [the phase table](Drop-phase-lock.md).
For $L=\lceil10\log_2 Q\rceil$ tested layers with $L\le n-2$,
require the same count conditions and use
$y_i=2\lfloor\lambda_i u_i/2\rfloor+3$, $y_0=m$, integral left
and inverse right transitions with the prescribed bits, and
$y_i\equiv1$ or $7\bmod9$ at every cut, including the last.
Require the last input to begin with 111, as it does in a whole
line. The integer $m$ determines the counts uniquely for large $Q$
even for these tests. The number of surviving count pairs is
$O(Q^{0.66})$.

To see the determinism, write $u,y$ for a tested input and
output, $u',y'$ for the next ones, and $p$ for the number of
simple children on the left. Use $O=11,A=110,S=1,H=1000,Z=SH$
as in the phase proof. The left word $OA^p$ ends at $u'$ or
$S^{-1}(u')$, both $7\bmod8$ since $u'$ starts with 111.
In either case $p=(v_2(9u+25)-4)/3$ by the same shifted formula.
The right word is determined as follows.

* If $y\equiv1\bmod9$, the right word is $A^r Z$. Recover
  $w=Z^{-1}(y)=A^r(y')$.
* Otherwise let $h=H^{-1}(y)$. If $h\equiv4\bmod9$, the right
  word is $A^r S A H$. Recover $w=S^{-1}(A^{-1}(h))=A^r(y')$.
* In the remaining case the right word is $H$, the left word
  ends in the extra $S$, and $b=p$. Indeed $A$ always outputs
  $4\bmod9$ whereas $y'$ is $1$ or $7\bmod9$.

In the first two cases $r=(v_3(w+5)-1)/2$ because $v_3(y'+5)=1$.
Thus $b=p+r$ or $p+r+1$, respectively. This determines both
maps without guessing the simple count. Induction now fixes the
entire tested segment from $m$. The argument of §4 applies with
intercept width two, $u_L\ge(9/4)^L m$ and
$10\log_2(9/4)>\sigma$. Also $1<(1-z)m\le3$, so the same
height and drift bounds hold.

There are at most $2b+2\le10$ orders per layer including placement.
Each contributes at least $3+3b+\log_2 3$ to the binary logarithm
of the two-prime modulus. Indeed the extra-$S$ left case gives this
exactly, while in the other cases the contribution
$2+3p+2(b-p+1)\log_2 3$ is larger. Thus the modulus after $k$
layers is at least a constant times $2^{\kappa_0 k}$ with
$$
              \kappa_0=3+3(1/g-2)+\log_2 3.
$$
The first $O(\log U)$ simple counts are again fixed across a height
band by (1), when sufficiently large and within the tested prefix.
So $k=\lceil\log_2 U/\kappa_0\rceil+O(1)$ layers suffice for at
most one minimum per choice of orders. Splitting at $Q^{3.2}$ now
gives the two exponents
$$
           3.2\log_2(10)/\kappa_0,\qquad
                         (\sigma-3.2)/(1+\sigma),
$$
both below $0.66$.

In particular, among all $q\le Q$, at most $O(Q^{0.66})$ can
support a nontrivial positive integer whole-line cycle under the
halving cap and two landing hypotheses. A line too short for the
test has $q=O(\log Q)$, contributing at most that many possible
periods. The paired exponent $0.24$ applies if the prescribed
paired prefix is present, or to cycles paired throughout except
possibly a terminal layer and a single unpaired nonterminal layer
at the innermost end. These bounds leave arbitrary exceptional
periods and branching unresolved.

## 6. Stop each prefix at its own modulus

The preceding all-order estimate charged the smallest possible modulus
and the largest number of choices simultaneously. We sharpen it by
keeping each modulus with its own order. The resulting bounds on
**distinct possible token counts** $q\le Q$ are as follows.

| Arithmetic input | Paired, $\lceil4\log_2 Q\rceil$ pairs | All orders, $\lceil10\log_2 Q\rceil$ layers |
|---|---|---|
| Elementary (1) | $O(Q^{0.24})$ | $O(Q^{0.64})$ |
| Theorem of Bondareva, Luchin and Salikhov | $O(Q^{0.105})$ | $O(Q^{0.4})$ |

Use the tests in §§2 and 5, respectively. The same estimates hold
for the corresponding classes of whole integer cycles as explained
at the end of §5. The bounds are asymptotic and count periods, not
the number of cycles at a surviving period.

Take $d=77/400$. For a layer of simple count $b$ and order $o$
let $M(o)$ be the factor contributed to the two-prime modulus.
Put
$$
 W_b=\sum_o M(o)^{-d}
     =(3\cdot2^{3+3b})^{-d}
       +\sum_{p=0}^b(1+\mathbf 1_{p<b})
                      (2^{2+3p}3^{2(b-p+1)})^{-d}.
$$
Indeed the first term is the extra-$S$ left order, and at $p<b$
there are two other orders of the same modulus. The checker verifies
$$
 W_3<1.181,\qquad W_4<0.976,\qquad
 1.181^{116}\cdot0.976^{884}<1,\qquad 6-1/g<0.116 .
$$
Among the first $k$ layers there are $6k-Q_k=(6-1/g)k+O(1)$
threes, uniformly. Hence $\prod_{i=1}^k W_{b_i}=O(1)$.

As in §3 take a sufficiently large height band $[U,2U)$.
For the lower bands used below, fix the common simple counts through
the required $O(\log U)$ layers. At each level give order $o$ the
weight $M(o)^{-d}/W_b$, so all children of a prefix divide its
weight among themselves. Stop at the first prefix whose cumulative
modulus is at least $2U$. These stopping prefixes are disjoint
in the tree, and the modulus at stopping is $O(U)$ since a layer
has bounded cost. The weight of each such prefix is at least a
constant times $U^{-d}$ by the product bound. Consequently there
are $O(U^d)$ stopped prefixes. Each admits at most one minimum in
the band by the two-prime congruence. This counting argument assumes
no random distribution of actual placements. The stopping depth
is at most $\log_2(2U)/\kappa_0+O(1)$ by §5, inside the tested
prefix since $U\le Q^{3.31}$ in the lower bands. Bounded heights
again contribute only boundedly many periods by determinism.

With the elementary exponent $\sigma=10.95$ split the all-order
count at $U=Q^{3.31}$. The lower and higher bands give exponents
$3.31d$ and $(10.95-3.31)/(1+10.95)$, both below $0.64$.
The paired elementary result already follows from §5.

For the second row use [Bondareva, Luchin and Salikhov, Theorem 1,
p. 18](https://m.mathnet.ru/links/1d9b9977c1093c37b767dc2d807bd4a2/cheb619.pdf)
([article](https://www.mathnet.ru/eng/cheb619)), with coefficients
$l,-j$ and constant term zero. The stated exponent is $4.116201$
for sufficiently large coefficient height. This permits (1) with
$\sigma=4.12$ by $j<l<2j$ and absorption of finitely many exceptions.
All determinations of the counts at the stated depths still apply
with this smaller exponent. Split at $Q^{2.074}$ for all orders
and $Q^{3.59}$ for paired placements. The four exponents satisfy
$$
 \max\{2.074d,(4.12-2.074)/5.12\}<0.4,\qquad
 \max\{3.59/\kappa,(4.12-3.59)/5.12\}<0.105 .
$$
The checker verifies the arithmetic of both rows by integer
inequalities and checks the local order decoder on 2,592 examples. It does not verify the external theorem itself.
The possibility of rare surviving counts remains.
