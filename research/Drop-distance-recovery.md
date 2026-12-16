# What two first-drop distances determine

[Prescribing a prime-index chain](Drop-common-landing.md) ·
[Shared gaps](Drop-shared-gaps.md) · [Length dictionary](Drop-length-decoder.md)

Consider two successive first drops $x\to y\to z$ on one orbit.
Each time we stop as soon as the orbit goes strictly below the
current start. Write $g=x-y$ and $h=y-z$. Suppose the two drops
have the same number of odd inputs and the same number of halvings.
Their parity words can differ.

* **Which level?** With a prior upper bound on the level, one
  pair $(g,h)$ can certify it. The error in the estimate from
  $h/g$ has an exact maximum at each level.
* **Which word?** Even knowing the level and an arbitrarily long
  finite list of distances can leave the starting value, the words
  and the landing residues modulo 3 ambiguous. There are infinitely
  many levels with this property.
* **What changes in one cycle?** A lower bound on the spacing
  between visits can remove the ambiguity. Section 4 gives a
  conditional result for a particular period and minimum.

## 1. A sharp estimate from one pair

Use one bit for each halving. A 1 means the shortened step
$(3x+1)/2$ at an odd input, and a 0 means $x/2$ at an even input.
For a word $w$ of $k$ bits with $s\ge1$ ones in zero-based
positions $t_0,\ldots,t_{s-1}$, put

$$
 U=2^k,\qquad V=3^s,\qquad D=U-V,\qquad
 C_w=\sum_{j=0}^{s-1}2^{t_j}3^{s-1-j},\qquad B_w=C_w/V.
$$

The endpoint is $F_w(x)=(Vx+C_w)/U$. Every word prescribes one
starting residue modulo $U$. Indeed adding $2^i$ to the start
preserves the first $i$ bits and changes the next input by an odd
number. Equivalently, $Vx+C_w\equiv0\pmod U$ selects that residue
since $V$ is odd.

Call a word admissible if every nonempty proper prefix has slope
greater than 1 and the full word has slope below 1. These are the
words giving first drops for arbitrarily large starts. All starts in
the prescribed residue with $Dx>C_w$ work. In the other direction,
a contracting proper prefix would force an earlier drop for all
sufficiently large starts.

Write $\alpha=\log_2 3$ and $n_j=\lfloor j\alpha\rfloor$.
An admissible word ends in 0. Comparing the slopes before and after
the last bit gives $k=k_s=n_s+1$. Its ordinary length is $L_s=s+k_s$.
At this length the allowed positions satisfy exactly

$$
 j\le t_j\le n_j,\qquad t_0<t_1<\cdots<t_{s-1}.
$$

Indeed it suffices to check expansion just before each 1 after the
first, and at the penultimate bit. The all-earliest and all-latest
choices are both possible. Thus the exact range from smallest to
largest offset has width

$$
 M_s=\sum_{j=0}^{s-1}\frac{2^{n_j}}{3^{j+1}}
       -\left(1-(2/3)^s\right)<s/3.
$$

Here the minimum comes from $t_j=j$ and the maximum from $t_j=n_j$.
The widths are nondecreasing by $n_j\ge j$.

**Theorem.** For consecutive admissible first drops with words $w,v$
of the same level $s$, let $a_s=3^s/2^{k_s}$. Then

$$
 \boxed{\frac{h}{a_s}-g=B_w-B_v,\qquad
        \left|\frac{h/g}{a_s}-1\right|\le\frac{M_s}{g}.}
$$

Both signs of the extreme additive error $\pm M_s$ occur for
infinitely many starts.

**Proof.** The middle state satisfies $Dy=Vg+C_w=Uh+C_v$.
Subtract and divide by $V$. Concatenate the two extremal words
in either order. The concatenation prescribes one residue modulo
$2^{2k_s}$. For all sufficiently large starts there, both drops
are strict and all proper prefixes of each drop expand. This
attains each endpoint. $\square$

## 2. When does the ratio certify a level?

Suppose both words are admissible and $1\le s\le H$ is known
in advance. Keep exactly those
$i\in[1,H]$ passing the necessary test

$$
 \left|h\,2^{k_i}-g\,3^i\right|\le 3^i M_i.
$$

A singleton certifies the level under the hypotheses. Multiple
survivors need further tests. For a sufficient condition independent
of $h$, let $\|u\|$ denote distance to the nearest integer and set

$$
 \delta_H=\min_{1\le j\le H}\|j\alpha\|,\qquad
 \lambda_H=2^{\delta_H}
 =\min_{1\le j\le H}\min\left(\frac{3^j}{2^{n_j}},
                                  \frac{2^{n_j+1}}{3^j}\right).
$$

If
$$
 g>M_H,\qquad \frac{g+M_H}{g-M_H}<\lambda_H,
$$
there is at most one survivor. In fact two distinct log slopes differ
by $(i-j)\alpha$ minus an integer, so the larger slope divided by
the smaller is at least $\lambda_H$. The displayed condition makes
their possible ratio intervals disjoint.

For example, consider the orbit segment

$$
 12{,}755{,}135\ \longrightarrow\ 10{,}215{,}631\
 \longrightarrow\ 8{,}181{,}734.
$$

The words are $1111110100010$ and $1111001110100$. They have
$U=8192$, $V=6561$ and offsets $C_w=8417$, $C_v=9937$.
Indeed $8192h-6561g=-1520$. Given only the distances and $H=500$,
even the weaker bound $M_i<i/3$ leaves just level 8.

~~~python
g, h = 2539504, 2033897
levels = []
for i in range(1, 501):
    V = 3**i
    U = 1 << V.bit_length()
    if 3*abs(U*h - V*g) < i*V:
        levels.append(i)
assert levels == [8]
~~~

This gives ordinary length 21. The three preceding lengths in the
dictionary are 13, 16 and 19, so the preceding spacings are 3 and 3.

**Without a prior bound.** If the two words are promised identical,
$h/g=3^s/2^k$ in lowest terms and the numerator and denominator
recover both counts directly. For a fixed candidate $(s,k)$, exact
equality implies $C_w=C_v$, hence the same starting residue modulo
$2^k$ and identical words. Without that promise, the inequality test
alone cannot certify an unrestricted level. Since $a_i>1/2$,
$|h/a_i-g|$ stays bounded at fixed $g,h$, while $M_i\ge i/6-1$
tends to infinity. This limitation of the test leaves open whether
different levels can realize the same pair of integer distances.

**Allowing finite exceptions.** There is also a sufficient test
without assuming admissibility or knowing the common $k$. For any
actual first drop, let $X_j$ be its odd inputs. Then $X_j\ge x$ and

$$
 \frac yx=\frac{3^s}{2^k}\prod_j\left(1+\frac1{3X_j}\right),
 \qquad 0<\log_2(y/x)-(s\alpha-k)\le\frac{s}{3x\ln2}.
$$

Thus given the endpoints and $s\le H$, the one-sided interval
determines at most one $(s,k)$ if $H/(3x\ln2)<\delta_H$. Distinct
$k$ at the same $s$ have log slopes at least 1 apart.

For distances alone, the final halving gives $y\ge x/2$, so both
starts $x,y$ are at least $g$. The product formula bounds each
$B$ by $u[(1+1/(3u))^H-1]$ at its start $u$. This decreases
weakly with $u$ by the binomial expansion. Consequently each $B$
lies between 0 and $gE$, where

$$
 E=(1+1/(3g))^H-1.
$$

The same middle-state identity works for any common $(s,k)$.
If $E<1$ and $(1+E)/(1-E)<\lambda_H$, at most one common pair
of counts is possible. All these comparisons can use integers.

## 3. Two trajectories eight apart

At fixed $s,k$ and given $g$, we have $Dx=Ug+C_w$. Thus the
distance determines the word and start if the admissible offsets
are distinct modulo $D$. When two offsets differ by $rD$, the
affine maps instead satisfy the exact identity

$$
 C_{w'}-C_w=rD
 \quad\Longleftrightarrow\quad
 F_{w'}(x+r)=F_w(x)+r.
$$

An integral endpoint on the right forces the correct starting
residue on the left. With admissible words and positive starts,
a strict drop on either side is a first drop on both.

Here is an example with $r=8$. The two rows have identical
distances $(406{,}257{,}664,\ 366{,}044{,}751)$.

| Words | Start | First landing | Second landing |
|:--|--:|--:|--:|
| $W,W$ | 4,104,285,855 | 3,698,028,191 | 3,331,983,440 |
| $W',W'$ | 4,104,285,863 | 3,698,028,199 | 3,331,983,448 |

The first two words in this table of coefficients produce the
example. The other two extend it to infinitely many levels.

| Name | Bits | $s$ | $k$ | $D$ | $C$ |
|:--|:--|--:|--:|--:|--:|
| $W$ | $1111101110100100$ | 10 | 16 | 6487 | 73481 |
| $W'$ | $1110110110011010$ | 10 | 16 | 6487 | 125377 |
| $E$ | $1110111101110001100$ | 12 | 19 | $-7153$ | 878089 |
| $E'$ | $1111011011011011000$ | 12 | 19 | $-7153$ | 820865 |

For a hand check, start $C$ at zero. On reading a 1 in position
$i$, replace $C$ by $3C+2^i$. A 0 leaves it unchanged. For $W$
the 1 positions are $0,1,2,3,4,6,7,8,10,13$ and the successive
values of $C$ are

$$
 1,\ 5,\ 19,\ 65,\ 211,\ 697,\ 2219,\ 6913,\ 21763,\ 73481.
$$

The two differences in the table are
$125377-73481=8\cdot6487$ and $820865-878089=8(-7153)$.
Check the position bounds against
$(n_0,\ldots,n_{12})=(0,1,3,4,6,7,9,11,12,14,15,17,19)$.
All four words have strictly expanding nonempty proper prefixes.
The full words $E,E'$ expand too.

**Infinitely many levels.** Write $a=12\alpha-19>0$ and
$b=16-10\alpha>0$. For any $j\ge0$, set
$\ell=\lfloor ja/b\rfloor+1$. Form the two words

$$
 P=E^j W^\ell,\qquad P'=(E')^j(W')^\ell.
$$

At the end the log slope is $ja-\ell b<0$. At every internal
join it is positive. Indeed, if $j>0$ then $ja/b$ cannot be an
integer by irrationality of $\alpha$, and for $j=0$ there is only
one block. Proper prefixes inside the blocks expand. Thus both
words are admissible at level $s=12j+10\ell$, and composition
preserves the translation by 8.

For any prescribed number $q\ge1$ of drops, take sufficiently
large starts in the residue of $P^q$. The translated starts follow
$(P')^q$, and the two paths have equal distances at every drop.
There are infinitely many such starts for every $j,q$. This proves
ambiguity of the words and states even at a known level.

The landing residues differ as well. A word with a 1 cannot land
at 0 modulo 3, since the last odd step leaves a nonzero residue and
subsequent halvings preserve that property. The shift by 8 therefore
forces the landing residues to be 2 and 1, respectively, at every
drop. For any fixed modulus $M$ coprime to 6, one can also force
any one chosen boundary on the first path to be divisible by $M$.
As the start increases by $2^{kq}$, boundary $i$ increases by
$3^{si}2^{k(q-i)}$, a unit modulo $M$. The companion boundary is
then 8 modulo $M$, coprime to $M$. This works for any prescribed
product of powers of primes at least 5.

## 4. A conditional consequence within one cycle

**Hypothesis.** Suppose a positive integer cycle of the shortened
map has, in one least period, exactly

$$
 S=72{,}057{,}431{,}991\quad\text{odd inputs},\qquad
 N=114{,}208{,}327{,}604\quad\text{steps},\qquad
 m=\min x\ge 2^{71}.
$$

**Conclusion.** For two consecutive first drops of equal odd count
$1\le s<190{,}537$ on that cycle, the ratio $h/g$ distinguishes
the common level among all such pairs. At a given such level, the
first distance $g$ alone occurs at most once per period. Hence the
ordered pair of distances identifies at most one starting visit in
the cycle. This is a conditional uniqueness result. It neither
asserts existence nor rules out that period.

**Spacing of odd visits.** Put $\Delta=N-S\alpha$. We have
$\gcd(S,N)=1$ and $0<\Delta<1/S$. The total correction
$\sum\log_2(1+1/(3X_j))$ over all odd inputs of a period is
exactly $\Delta$ by the product formula. Between two distinct
odd visits $x<y$, follow the cycle forward from $x$ to $y$.
For some $1\le d<S$ odd inputs and $k$ steps,

$$
 \log_2(y/x)=\frac{dN-kS}{S}-\frac{d\Delta}{S}+e,
 \qquad 0<e<\Delta.
$$

The integer $dN-kS$ is nonzero by coprimality. The correction has
magnitude below $1/S$, so positivity forces the integer to be at
least 1. Thus any two distinct odd visits satisfy

$$
 y-x\ \ge\ m\ln 2\,(1/S-\Delta)>9{,}700{,}000{,}000. \tag{1}
$$

**Small odd counts.** Two adjacent fractions bound $\alpha$ with
the following margins,

$$
 \frac{176251}{111202}+4.6\cdot10^{-11}
 <\alpha<
 \frac{125743}{79335}-6.6\cdot10^{-11}.
$$

The cross determinant is 1. Any fraction between these two
fractions has denominator at least $111202+79335=190537$,
since its two positive cross differences are integers at least 1.
Consequently, whenever $1\le u<190537$ and $v$ is integral,

$$
 |v-u\alpha|>4.6\cdot10^{-11}u,\qquad
 v>u\alpha\ \Longrightarrow\ v-u\alpha>6.6\cdot10^{-11}u. \tag{2}
$$

A contracting proper prefix of a first drop in this range would
already give a strict drop. Its positive log correction is at most
$u/(3m\ln2)$, smaller than the second margin in (2). A prefix of
only halvings drops immediately. Thus all these first drops are
admissible, and equal odd counts imply equal $k=k_s$.

**Uniqueness at fixed distance and level.** Write $p=k_s-s\alpha$.
Two starts $x,x'$ giving the same $s,g$ would satisfy

$$
 |x-x'|\le \frac{V M_s}{D}
 =\frac{M_s}{2^p-1}
 <\frac{s}{3p\ln2}
 <7{,}400{,}000{,}000.
$$

By (1) they must be the same odd visit.

**Distinguishing levels.** The maximum $B_w$ is at most $s/3$.
By (2) and $a_s>1/2$,

$$
 g=a_s\big[x(2^p-1)-B_w\big]
 >\frac{s}{2}\left(m\ln2\cdot6.6\cdot10^{-11}-1/3\right)
 >5\cdot10^{10}s.
$$

The relative error of $h/g$ as an estimate of $a_s$ is therefore
below $1/(1.5\cdot10^{11})$. Using
$|\ln(1+t)|\le |t|/(1-|t|)$ gives

$$
 |\log_2(h/g)-(s\alpha-k_s)|<10^{-11}.
$$

Distinct candidate log slopes differ by more than
$4.6\cdot10^{-11}$ by (2) with $u$ the level difference. Their
intervals are disjoint, proving the conclusion.

### Rational checks for the cycle constants

For $z=(x-1)/(x+1)$, use
$\ln x=2\sum_{j\ge0}z^{2j+1}/(2j+1)$ and bound the tail by a
geometric series. The following checks use only rational arithmetic.

~~~python
from fractions import Fraction as F
from math import gcd

def log_bounds(x):
    z = F(x-1, x+1)
    lo = 2*sum(z**(2*j+1)/(2*j+1) for j in range(80))
    return lo, lo + 2*z**161/(161*(1-z*z))

S, N = 72057431991, 114208327604
l2, u2 = log_bounds(2)
l3, u3 = log_bounds(3)
a, b = l3/u2, u3/l2
d = N-S*a
assert gcd(S,N) == 1 and 0 < N-S*b <= d < F(1,S)
assert (1<<71)*l2*(F(1,S)-d) > 9700000000
assert 125743*111202-176251*79335 == 1
assert a-F(176251,111202) > F(46,10**12)
assert F(125743,79335)-b > F(66,10**12)
r = F(66,10**12)*l2
assert 1/(3*r) < 7400000000
assert ((1<<71)*r-F(1,3))/2 > 50000000000
assert 1/((150000000000-1)*l2) < F(1,10**11)
~~~

## 5. A larger range for level recovery without any cycle hypothesis

**Corollary.** Suppose two successive first drops start at
$x,y\ge2^{71}$ and have equal odd count $1\le s<10{,}781{,}274$.
The ratio $h/g$ determines the level among all pairs in this range.
There is no requirement that the orbit return.

**Proof.** Take
$(p,q)=(301994,190537)$ and $(P,Q)=(16785921,10590737)$.
The rational checks below give

$$
 pQ-qP=1,\quad p-q\alpha>9.3\cdot10^{-8},\quad
 Q\alpha-P>7.5\cdot10^{-8},\quad
 p/q-\alpha>4.8\cdot10^{-13}.
$$

Write $(v,u)=A(p,q)+B(P,Q)$. The determinant makes $A,B$ integers.
If $0<u<q+Q=10{,}781{,}274$, they cannot both be positive or
both be nonpositive. Thus the nonzero terms in
$v-u\alpha=A(p-q\alpha)-B(Q\alpha-P)$ have the same sign,
so $|v-u\alpha|>7.5\cdot10^{-8}$. In the positive case
$A\ge1$, $B\le0$, whence $u\le Aq$ and
$v-u\alpha>4.8\cdot10^{-13}u$.

As in §4, the positive margin exceeds the possible log correction
on every contracting proper prefix. Thus both drops are admissible.
Using the new positive margin in the distance estimate gives
$g>3.9\cdot10^8 s$, hence

$$
 |\log_2(h/g)-(s\alpha-k_s)|<1.3\cdot10^{-9}.
$$

Distinct log slopes are more than $7.5\cdot10^{-8}$ apart.
The resulting intervals are disjoint. This proves level recovery
without claiming uniqueness of the visit.

The following continues the rational checks above.

~~~python
p, q = 301994, 190537
P, Q = 16785921, 10590737
assert p*Q-q*P == 1 and q+Q == 10781274
assert p-q*b > F(93,10**9) and Q*a-P > F(75,10**9)
assert F(p,q)-b > F(48,10**14)
r = F(48,10**14)*l2
assert ((1<<71)*r-F(1,3))/2 > 390000000
assert 1/((3*390000000-1)*l2) < F(13,10**10)
~~~
