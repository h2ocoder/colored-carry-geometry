# What a rotation difference detects

The invariant is the additive order of the carry modulo the word's full denominator. It is unchanged by moving the start of the word, and equals the reduced denominator of the corresponding rational orbit. The point here is to recover it from **differences**, with an exact description of any lost factor. This concerns cyclic rotations of a proposed return, with no assertion of monotonicity or conservation along arbitrary changing windows.

## One gap, including nonunits

Use the shortened Collatz map. A word $W$ of length $n$ and $s>0$ ones acts by $2^n x'=3^s x+C(W)$ with $C(0)=0,C(1)=1$ and $C(UV)=3^{|V|_1}C(U)+2^{|U|}C(V)$. Suppose $D=2^n-3^s>0$. For an integer $z$ put
$$
 o_D(z)=\min\{t>0:D\mid tz\}=D/\gcd(D,z).
$$
Write $X_i$ for the carry of the rotation starting at position $i$. Then $2X_{i+1}=3^{w_i}X_i+D w_i$. As $D$ is coprime to six, $Q=o_D(X_i)$ is independent of $i$. The rational start is $X_i/D$. Integer closure is exactly $Q=1$ by [the return theorem](../lean/ColoredCarry/ResonantClosure.lean).

Split at two distinct positions $i,j$ so their words are $UV,VU$. Write
$$
 A=3^{|U|_1},\quad B=2^{|U|},\quad a=3^{|V|_1},\quad b=2^{|V|},\quad c=C(U),\quad d=C(V).
$$
Thus $X_i=ac+Bd$, $X_j=Ad+bc$, $D=Bb-Aa$. Put $H_{ij}=B-A$. Direct subtraction gives
$$
 B(X_i-X_j)=H_{ij} X_i-Dc. \tag{1}
$$
Since $B$ is a unit modulo $D$, for every integer $t$ we have $D\mid t(X_i-X_j)$ iff $Q\mid t H_{ij}$. Hence
$$
 \boxed{o_D(X_i-X_j)=\frac{Q}{\gcd(Q,H_{ij})}}. \tag{2}
$$
This determines exactly what one difference loses. In particular, if $\gcd(D,H_{ij})=1$ the difference has order $Q$. No repeated prefix is needed for (1) or (2).

When the two rotations share a length-$k$ prefix $R$, write them as $R U_i,R U_j$. Since the suffixes have equal counts, $X_i-X_j=2^k(C(U_i)-C(U_j))$. The power of two is invertible modulo $D$. In (2) we may use the suffix difference alone, even for overlapping copies.

The [Lean file](../lean/ColoredCarry/RotationGap.lean) proves (1) and the scaled divisibility equivalences with explicit Bézout witnesses. In particular the equivalence holds at all integer scales, which is essential to recover prime exponents. The order formula follows by taking the smallest positive scale. [CI and axiom audit](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49590470640/job/152706132921) passed. The order argument, family exclusions and finite computations below are separate from that Lean check.

## Combining several differences

For any collection $E$ of start pairs let $H_E=\gcd(D,(H_{ij})_{(i,j)\in E})$. With empty gcd here interpreted as $D$ and empty lcm as 1,
$$
 L_E=\operatorname{lcm}_{(i,j)\in E}o_D(X_i-X_j)
     =\frac{Q}{\gcd(Q,H_E)}.
$$
This follows prime by prime from (2). A clock-only certificate $H_E=1$ suffices to recover $Q$ even when no single gap is a unit. If all differences vanish modulo $D$, any remaining denominator must divide $H_E$.

Take every pair of starts with the same next $k$ bits. It suffices to subtract one reference per group, because every other difference is a difference of two reference differences. This also preserves $H_E$, since (1) modulo $D$ expresses $H_{ij}$ up to a unit as the difference between the two raw prefix multipliers $3^{s_i}2^{-i}$ and $3^{s_j}2^{-j}$, where $s_i$ counts the ones before $i$. Indeed the quotient of the latter multipliers is $A/B$ and wrapping around has multiplier one. As $k$ increases the recovered orders divide their predecessors. At $k=1$ every primitive cyclic word of length above two has an equal adjacent pair, since strict alternation has period two. Its gap has $H_{ij}=\pm1$. Thus the first level recovers $Q$ exactly. This does not provide a small-input algorithm for finding a cycle, since the suffixes can be nearly the entire word.

## A fixed word and an exclusion with 49 unspecified bits

Use the 65-bit word

~~~text
10111011010111110101101100111110001010111001110100111100110111100
~~~

It has 41 ones, $D=420491770248316829$ and $C=331058054943048128005$. The reduced denominator is $Q=763142958708379$, with $\gcd(D,C)=551=19\cdot29$ and $\gcd(Q,551)=1$. Both listed primes pass to the full powers present in $D$. Its smallest rational state is between 435 and 436. For a repeated factor of length $k$ with $b$ ones and multiplicity $m$, the maximum of $(m-1)\max(2^k,3^b)$ across these factors is 405. Thus the spacing requirements fit beneath even the minimum state. This is only a comparison of sizes. The rational states need not actually have integer differences.

The only repeated length-eight factor is **01111001**, at zero-based positions 49 and 58. The nine-step intervening arc has six ones, giving $H=-217$ coprime to $D$. The suffix difference is $1125626499820578887-1737224941878201682=-611598442057622795$, with gcd 551 against $D$. Thus even this single difference detects all of $Q$. At length nine there are no repeat pairs left.

**Leave the rest of the word free.** Rotate to the first copy of $R=01111001$. Allow all words
$$
 W=R\,z\,R\,J,\qquad z\in\{0,1\},\quad |J|=48,\quad |J|_1=v=31-z.
$$
This fixes 16 bits and leaves $\binom{49}{31}=11{,}554{,}258{,}485{,}616$ marked words. Write $U=Rz$, $V=RJ$, $y=C(J)$. The difference between the two rotations equals
$$
 (3^{5+v}-2^{56})C(U)+(2^9-3^{5+z})(3^v C(R)+2^8 y).
$$
The two possible gap factors are 269 and $-217$, both coprime to $D$. Equation (2) therefore makes zero difference modulo $D$ an exact integer-closure test. It fixes one residue of $y$ for each $z$. Moving a one to the right across a zero increases the carry, so
$$
 3^v-2^v\le y\le2^{48-v}(3^v-2^v).
$$

| $z$ | $v$ | First eligible carry | Eligible carries | Valid suffixes |
|---|---:|---:|---:|---:|
| 0 | 31 | 376449452786165886 | 192 | 0 |
| 1 | 30 | 244959999408474682 | 128 | 0 |

Each row advances by $D$. To decode a proposed carry, its parity forces the next bit. On an odd carry subtract $3^{v-1}$ and decrement $v$ before halving. On an even carry just halve. This is the concatenation identity with a one-bit prefix. Reject impossible bit counts, negative remainders or a nonzero carry or count at the end. The algorithm is exact by induction. The 320 failures therefore exclude **every completion** of these two positioned copies at these counts. The same residue follows from the full carry directly. The gain comes from enforcing attainability inside a sparse residue class. This finite benchmark makes no claim about a new period record.

## Checks and limits

Run [rotation_gap.py](../experiments/rotation_gap.py) with assertions enabled and Python 3.9 or newer. For lengths through 14, it examines 2,046 primitive necklaces with positive $D,s$ and 157,544 pairs of distinct positions. Of these 142,010 have a unit gap and 13,376 detect a proper divisor of the order. The script also checks 13,051 levels of repeated factors, round-trips every word through length 12, and verifies the counts for the 65-step example.

[Gap-lattice.md](Gap-lattice.md) treats two unspecified gaps with a joint congruence. [Near-prime.md](Near-prime.md) explains how any fixed finite list of primes, short repeats and certain interval relaxations can all miss nonintegrality. A general exclusion would require a proof that some suitable pair or collection of gaps always obstructs a return. The exact invariant does not force such an obstruction.
