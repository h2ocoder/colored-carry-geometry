# Two free gaps and one common pair of carries

The [suffix interval test](Valley-price.md) assigns a separate carry to each occurrence of a specified factor. Here we keep the same two gap carries through the full modular test. With two specified pieces and their locations fixed, the cost is polynomial in the total length. An empty lattice rectangle rules out every completion with the given counts. Positive counts may include unattainable carries.

## Reduction to a rectangle

Write $w=RGSJ$. Fix $R,S$ of lengths $l,p$, containing $k,j$ ones. The unknown gaps $G,J$ have lengths $g,h$ and $u,v$ ones. Given the total $s$, try all $u+v=s-k-j$ with $0\le u\le g$ and $0\le v\le h$. Set $n=l+g+p+h$, $s>0$ and $D=2^n-3^s>0$. The test also works with $S=R$.

For the shortened map the carry satisfies $C(AB)=3^{|B|_1}C(A)+2^{|A|}C(B)$ with $C(0)=0,C(1)=1$. A positive integer return must have $D\mid C(w)$ by the [closure equivalence](../lean/ColoredCarry/ResonantClosure.lean). Write $x=C(G)$ and $y=C(J)$. Then
$$
 C(w)=3^{u+j+v}C(R)+2^l 3^{j+v}x+2^{l+g}3^v C(S)+2^{l+g+p} y.
$$
For any $m\mid D$, solve this congruence for $y\equiv ax+b\pmod m$ since $m$ is odd. Both $x,y$ have explicit inclusive bounds. For $x$ they are
$$
 L=3^u-2^u,\qquad U=2^{g-u}(3^u-2^u).
$$
Indeed the carry is smallest with all ones first and largest with all ones last, since moving an adjacent one to the right across a zero increases the carry. Use $(h,v)$ in place of $(g,u)$ for the bounds $V,W$ on $y$. These intervals allow extra points. Each true completion gives a distinct pair since for fixed counts the parity of a carry identifies the first bit, whose contribution can be subtracted before dividing by two and recurring.

## Exact count by Euclidean division

For $N=U-L+1$, $c=aL+b$, define $F(N,m,a,d)=\sum_{i=0}^{N-1}\lfloor(ai+d)/m\rfloor$. The number of integer pairs inside this rectangle satisfying the congruence is
$$
 F(N,m,a,c-V)-F(N,m,a,c-W-1).
$$
This is just the number of multiples of $m$ between $ax+b-W$ and $ax+b-V$, summed over $x$.

Reduce $a,d$ separately into $[0,m)$ by adding their quotient contributions $\lfloor a/m\rfloor N(N-1)/2$ and $\lfloor d/m\rfloor N$. For the reduced pair write $aN+d=mN'+d'$ with $0\le d'<m$. If $N'=0$ the remaining sum is zero. Otherwise $a>0$ and
$$
 F(N,m,a,d)=F(N',a,m,d').
$$
Indeed the left counts $0\le i<N$, $1\le q\le N'$ with $mq\le ai+d$. Substituting $r=N-i$ and $j=N'-q$ gives $1\le r\le N$ with $ar\le mj+d'$, for $0\le j<N'$. The latter upper bound is less than $aN$, so summing over $j$ gives the claimed identity. The successive moduli follow the Euclidean algorithm, requiring $O(1+\log m)$ divisions per split with integers of $O(n)$ bits. There are at most $n+1$ splits. This says nothing about the cost of trying all choices of the specified pieces.

## Four exclusions

Take $S=R$ with zero-based bits $R_i=\lfloor(i+1)k/l\rfloor-\lfloor ik/l\rfloor$. The positions of the two copies are fixed at 0 and $l+g$. Allow every completion with $t=s-2k$ ones in the gaps, hence $\binom{g+h}{t}$ rooted words. The following are exact checks at $m=D$. Each row has $\gcd(n,s)=1$ and all splits give zero lattice points.

| $n,s$ | $l,k$ | $g,h$ | Splits | Decimal digits of number of words | Lower bound per suffix interval |
|---|---|---|---:|---:|---:|
| 46,29 | 10,6 | 12,14 | 10 | 7 | $2^5$ |
| 485,306 | 73,46 | 168,171 | 126 | 96 | $2^{62}$ |
| 1539,971 | 216,136 | 552,555 | 409 | 315 | $2^{202}$ |
| 2593,1636 | 364,230 | 931,934 | 690 | 532 | $2^{334}$ |

The last column bounds the number of eligible integers even in the prescribed residue class modulo $D$ in each fixed-slot suffix interval for these two copies. It follows by dividing the inclusive width by $D$ and rounding down. The two intervals allow distinct assignments for those copies. Requiring the shared gap variables rules out all of them.

At $(1539,971)$ the count of rooted words is $\binom{1107}{699}$. Here $167\mid D$ and $167^2\nmid D$. Testing modulo $D/167$ gives just one pair at each of $(u,v)=(338,361),(364,335)$ and zero at all other splits. Each of these two splits separately has more than $2^{1508}$ lattice pairs modulo 167. No pair survives both congruences. Those separate counts are for the relaxed rectangles. No claim is made that a word realizes a particular pair.

## Decoding the two remaining points

At $(1539,971)$ we can omit the factor 167 altogether. In each of the two nonempty rectangles modulo $D/167$, bisect the first coordinate and retain the half containing the unique point, using the exact count above. Once the first coordinate is fixed the second is the sole permitted residue representative in its interval. Decode both using [the inverse carry recursion](Rotation-gap.md).

| Ones in the gaps | Bit lengths of the two proposed carries | Decodable carries | Full proposed carry modulo 167 |
|---|---|---:|---:|
| 338, 361 | 748, 766 | 0 of 2 | 73 |
| 364, 335 | 765, 751 | 0 of 2 | 51 |

Each of the four proposed carries fails decoding with its assigned length and weight. Thus no completion in the specified family passes even $D/167$. In particular none has reduced denominator dividing 167. The two nonzero residues in the last column independently recover the obstruction at the full modulus. This conclusion only concerns words with the indicated fixed positions, lengths and counts.

## Reproduction

Run [gap_lattice.py](../experiments/gap_lattice.py) with Python 3.9 or newer and assertions enabled. It checks 24,906 rectangles against direct counts and 27,057 small completion tests against explicit words before the four larger certificates. The proof uses elementary integer identities and these finite computations. It is separate from the Lean verification. No argument forces one of these specified pairs of pieces in a general cycle.

Run [gap_decode.py](../experiments/gap_decode.py) in the same directory as the preceding script and [rotation_gap.py](../experiments/rotation_gap.py) to reproduce the second table.
