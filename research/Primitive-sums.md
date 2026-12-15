# When do sums recover every missing prime factor?

For a binary word of length $n\ge2$ with $s>0$ ones, use $0$ for $x/2$ and $1$ for $(3x+1)/2$. Assume $D=2^n-3^s>0$. A word is primitive if it is not a repetition of a shorter word. This note concerns the positive rational loop obtained by composing the specified maps. No integer cycle is assumed.

Write $S_j=\sum_{i<j}a_i$. The loop starts at
$$
x_0=\frac{\sum_{j:a_j=1}2^j3^{s-1-S_j}}D,\qquad
2x_{i+1}=3^{a_i}x_i+a_i.
$$
Rotating the formula shows that $D x_i$ is integral at every index. Since $D$ is coprime to six, the recurrence gives the same reduced denominator $d$ at every position. The loop is an integer orbit exactly when $d=1$, as reduction of the recurrence modulo two then forces the correct parities. We study the denominator retained by summing the $x_i$.

## Three neighboring sums suffice at any scale

Fix $0<k<n$, put $R_i=\sum_{t<k}x_{i+t}$ and $\Delta R_i=R_{i+1}-R_i=x_{i+k}-x_i$. At any mismatch $a_i\ne a_{i+k}$,
$$
2\Delta R_{i+1}-3^{a_{i+k}}\Delta R_i
=(a_{i+k}-a_i)(2x_i+1).
$$
The right side has reduced denominator $d$. Thus the least common multiple of the denominators of $R_i,R_{i+1},R_{i+2}$ is exactly $d$. A primitive word supplies such a mismatch at every proper lag.

Two sums at that mismatch can lose the obstruction. The word $00111$ gives $(76,38,19,31,49)/5$. With $i=3,k=2$ the three sums are $16,25,114/5$. Even the total can be an integer. The primitive word $00010011101$ gives $(56,28,14,7,20,10,5,17,35,62,31)/19$, whose sum is 15. Its sum of squares is $11009/361$. For this same word the length-two windows beginning at positions 1, 2 and 3 give $42/19,21/19,27/19$. Here bit 1 differs from bit 3, so three consecutive windows capture the denominator as predicted.

## A classification for one primitive frequency

Put $P(z)=\sum_{i<n}x_i z^i$ and let $d_*$ denote the least common multiple of the coefficient denominators of $P\bmod\Phi_n$, where $\Phi_n$ is the $n$th cyclotomic polynomial. Equivalently these are the rational coordinates of the weighted orbit sum $P(\zeta_n)$ in the power basis at a primitive $n$th root of unity.

**Claim.** The equality $d_*=d$ holds for every primitive word at exactly the following lengths.

* Prime powers.
* Products of two distinct primes.
* $9b$ for odd primes $b\ge5$.

At all other lengths there exists a primitive word with $d_*<d$. This classifies the ability of a particular sum to detect denominators. A loss of a factor need not erase the denominator entirely.

**Reduction to a finite field.** Since $\Phi_n$ is monic, $d_*\mid d$. For a prime $p\mid d$, put $g_i=d x_i\bmod p$ and $G(z)=\sum g_i z^i$. Then $d/d_*$ is divisible by $p$ exactly when $\Phi_n\mid G$ over $\mathbb F_p$. Each $g_i$ is nonzero and
$$
2g_{i+1}=3^{a_i}g_i.
$$
In particular $p\ge5$ and the ratio of consecutive residues recovers each bit. Thus $g$ has full period $n$. This argument uses polynomial reduction, including when $p\mid n$.

For any prime $q\mid n$, the larger polynomial $H_q=(z^n-1)/(z^{n/q}-1)$ always retains the full denominator. If $H_q\mid G$, then $G$ consists of $q$ identical blocks of length $n/q$, impossible. At a prime power, $H_q=\Phi_n$.

**Two prime divisors.** Let $n=mab$ have exactly two distinct prime divisors $a,b$. The space of vectors with $\Phi_n\mid G$ consists exactly of sums of vectors of periods $ma$ and $mb$. Indeed both spaces of periodic vectors lie in it by the geometric sum formula. Their intersection has dimension $m$ and their combined dimension $ma+mb-m$ equals $n-\varphi(n)$. Conversely a sum of any two proper-period vectors has $\Phi_n\mid G$ for every $n$.

Slice a putative such $g$ at fixed $t\bmod m$. Its entries $g_{t+m k}$ form a matrix with row $i=k\bmod a$ and column $j=k\bmod b$. The periodic decomposition makes the matrix additive, $X_{ij}=u_i+v_j$. Adjacent slices $X,Y$ satisfy $2Y_{ij}\in\{X_{ij},3X_{ij}\}$. The wrap to the first slice shifts both coordinates by one. Call an axis active in a slice if the entries vary along it. Each axis must be active in at least one slice by full period.

Suppose both axes are active somewhere in a transition $X=u+v$ to $Y=u'+v'$, allowing activity at either end. Form the two sets of points
$$
A_i=(2u'_i-u_i,2u'_i-3u_i),\qquad
B_j=(v_j-2v'_j,3v_j-2v'_j).
$$
Each pair $A_i,B_j$ agrees in exactly one coordinate, because $X_{ij}\ne0$. Both sets contain at least two points, since the indicated linear changes are invertible. If all $A_i$ have the same first coordinate and vary in the second, all $B_j$ must share that first coordinate. Then $2Y=X$ everywhere. In this case all entries are multiplied by the same scalar and both axis partitions are preserved. The same reasoning applies to a common second coordinate or a constant coordinate among the $B_j$.

In any transition that is not a scalar multiplication, choose two $A_i$ differing in both coordinates. Such a pair exists because a set varying in both coordinates cannot have all pairs agreeing in one coordinate. All $B_j$ must be the two opposite corners of the corresponding rectangle, with both used. Therefore the $A_i$ use only the original two corners. For an axis active at both ends, its partition into equal values consequently has exactly two classes and is preserved by this transition.

For $m=1$ both axes are active. The sole transition cannot be scalar, because then all bits would agree. An odd prime axis now has a two-class partition invariant under cyclic shift by one. An odd-order shift cannot swap the classes, and transitivity rules out fixing each, a contradiction.

**Three slices, both axes odd.** Let $m=3$ and $a,b$ odd. If the columns are active in just one slice, choose the time origin so that the three slices read $X_0(i),X_1(i,j),X_2(i)$. Every row of $X_1$ varies with the column, so its two possible values are $X_0(i)/2$ and $3X_0(i)/2$. A nonzero difference of two columns is independent of $i$, giving $X_0(i)=\pm A$ for a fixed nonzero $A$. The two possible values have just one common successor, $X_2(i)=3X_0(i)/4$, since $p\ge5$. The final step requires
$$
X_0(i+1)/X_0(i)\in\{3/8,9/8\}\cap\{1,-1\}.
$$
The intersection has at most one element, and constant ratio $-1$ is impossible on the odd row cycle. Constant ratio $1$ makes $X_0$ independent of the row. Then $X_1$ is too, since two rows using the same two-element set cannot differ by a nonzero translation in a field of odd characteristic. This contradicts full period. By symmetry both axes must be active in at least two slices.

If one axis is always active, every transition involves both axes and preserves the partition on that axis. At least one transition is nonscalar, since otherwise the bits would have period dividing three. We again get an impossible two-class partition on an odd cyclic axis. Thus each axis is absent exactly once. If the missing slices differ, a transition directly connects a row-only matrix and a column-only matrix. Two distinct values then have two distinct common successors, impossible for $p\ge5$. If the missing slices coincide, a constant slice is followed by one varying in both axes. A constant slice has at most two possible successor values, whereas an additive matrix varying in both axes takes at least three values by the same translation argument. This proves the last positive case.

## Constructions for every other length

**Blocks of length $m\ge4$.** Take any distinct primes $a,b$ with $n=mab$, now allowing further prime divisors. Pick a prime $p\mid 2^m-9$, so $p\ge5$. In block $t$ choose $10$ or $01$ according to $u_{t\bmod a}$, then $10$ or $01$ according to $v_{t\bmod b}$, and fill the last $m-4$ places with zeros. Use $0$ for the choice $10$ and $1$ for $01$. Both lists must be nonconstant. The affine effect is
$$
2^m x' = 9x+7+3u+4v.
$$
The full numerator modulo $p$ is $9^{ab-1}(7ab+3b\sum u+4a\sum v)$. Make this nonzero. If $p$ divides $a$ or $b$, take both list weights one. Otherwise at least one list has length at least three and varying its weight from one to two changes the residue. Thus $p\mid d$. Modulo $p$, $g$ returns to the same value at every block boundary, and indeed after the first pair the multiplier is always $3/4$. Each within-block residue therefore depends on at most one of the two lists. This expresses $g$ as a sum of two proper-period vectors of lengths $ma,mb$, hiding the prime $p$ from the primitive sum.

To check primitivity, any word period $k$ satisfies $m\mid 2k$ by the odd density $2/m$. Every period divisible by $m$ is a multiple of $n$ by the two nonconstant prime-length lists. Hence a smaller least period could only be $n/2$, with $m$ even and $ab$ odd. Translation by $n/2$ shifts within-block positions by $m/2$. For $m\ge6$ this sends position 1, sometimes occupied, to an always-zero position. For $m=4$ it identifies the first list with a shift of the second, impossible for distinct prime periods.

**Short blocks.** For $n=4b$ with $b$ an odd prime, use $00(10)^{b-1}11(01)^{b-1}$. The half shift complements all bits. Period four is impossible because the initial four bits have just one odd input. This proves primitivity. Modulo seven, each mixed pair has multiplier $3/4=-1$. The even number $b-1$ of identical mixed pairs on each side gives the identity affine map on that run. Together $00$ and $11$ give $x\mapsto x+5/4$ modulo seven, so $7\mid d$. Normalize $g_0=1$ by scaling. The difference $g_i-g_{i+2b}$ equals $(4/3)(-1)^j$ at $i=2j$ and $(-1)^j$ at $i=2j+1$, directly from the two half words. This difference has period four. The corresponding sum has period $2b$, proving the required decomposition.

At $n=18$ the primitive word $000010010011001001$ gives $x_0=496/539$ and $539P\bmod\Phi_{18}$ has coefficients $(748,374,-528,-1276,-638,330)$, all divisible by eleven. These cases exhaust the remaining lengths. With at least three distinct primes one can keep a factor of at least five in $m$. With exactly two, the cases $m=1,2,3$ were handled individually.

[The finite checks](../experiments/primitive_sums.py) exercise the claims using integer arithmetic. The reasoning above is a paper proof. No novelty claim, Lean verification, or general cycle exclusion is intended.
