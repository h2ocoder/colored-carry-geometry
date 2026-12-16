# What changes when one prime factor of 345 changes?

16 December 2026 · [Integer checks](../experiments/drop_factor_swaps.py)
· [The three-prime obstruction](Drop-factor-triangle.md)
· [Matching theorem](Drop-factor-ladder.md) · [Other prime-index links](Drop-factor-pairs.md)

Use $P(j)$ for the $j$th prime. Let $F(x)$ be the first
strictly smaller value in ordinary Collatz, even landings included.
Write $h$ for the number of ordinary operations and $g=x-F(x)$.
In a shortened word a 1 applies $(3x+1)/2$ and a 0 halves.

## 1. One replacement, several distinct outcomes

| Change in $3\cdot5\cdot23$ | Start | $h$ | Landing | Gap | gcd of endpoints |
|---|---:|---:|---:|---:|---:|
| Original | 345 | 3 | 259 | 86 | 1 |
| $3\to P(3)=5$ | 575 | 16 | 410 | 165 | 5 |
| $5\to P(5)=11$ | 759 | 8 | 641 | 118 | 1 |
| $23\to P(23)=83$ | 1245 | 3 | 934 | 311 | 1 |
| $23\to37$ | 555 | 8 | 469 | 86 | 1 |
| $23\to13$ | 195 | 6 | 110 | 85 | 5 |
| $5\to47$ | 3243 | 8 | 2737 | 506 | 23 |

One **universal** direction survives all prime-index replacements.
The [landing theorem](Drop-factor-mergers.md) proves that replacing
one copy of $p$ by $P(p)$ strictly increases the first landing
whenever both exist. Length and gap can move differently.

**A distance-preserving line.** For every integer $n\ge0$,
$$
\begin{aligned}
 p&=3+20n, & F(15p)&=34+225n, & h&=3,\\
 q&=5+32n, & F(15q)&=64+405n, & h&=8.
\end{aligned}
$$
The two gaps are **identical**, $11+75n$. This describes exactly
the swaps that keep the distance while changing from word 10 to
11010 on the $15p$ line. Indeed the two words require $p=3\bmod4$
and $q=5\bmod32$, respectively. Equating their gaps gives
$8(15p-1)=75q-23$, or $5q=8p+1$. The progression follows.
For $n=0,1,13,19,22$ the prime pairs and their one-based indices are

| $p\to q$ | Index change | Common gap |
|---|---|---:|
| $3\to5$ | $2\to3$ | 11 |
| $23\to37$ | $9\to12$ | 86 |
| $263\to421$ | $56\to82$ | 986 |
| $383\to613$ | $76\to112$ | 1436 |
| $443\to709$ | $86\to127$ | 1661 |

Infinitely many simultaneous prime pairs on the line are not
proved here. Only the first can have $q=P(p)$, since for $p\ge5$
one has $P(p)>2p$.

**Which prime factors survive?** For odd starts the [offset
identity](Drop-prime-indices.md) gives
$$
   2^k F(x)=3^s x+C,\qquad \gcd(x,F(x))=\gcd(x,C).
$$
For $x=15p$ and $p=13\bmod16$, word 1100 has $C=5$, so exactly
5 survives in the gcd. For $x=69p$ and $p=15\bmod32$, word 11010
has $C=23$, so exactly 23 survives. Factor 3 never survives a
drop from an odd start since $3\nmid C$.

## 2. What is special about the index 23?

There are two concrete numerical connections.
First, ten shortened steps from 345 lead to $83=P(23)$.
The word is 1011000101, with affine map on $15p$ given by
$(3645p+1157)/1024$. **Only** $p=23$ can hit $P(p)$ on this
word. Parity forces $p=23\bmod1024$. For $p\ge1047$ the output
is below $4p$ whereas
$\pi(4p)\le4p\cdot8/35+20<p$ by inclusion-exclusion with
$2,3,5,7$. This says nothing about different words.

Second, the changed start has a prime gap with a known index.
$$
 g(15P(23))=(15\cdot83-1)/4=311=P(64),\qquad
 2^{12}-3^7=23\cdot83,\qquad 3^{12}-2^{19}=23\cdot311 .
$$
These are the two factors seen in the [phase calculation](Drop-prime-phase.md).
The arithmetic identities are exact. They do not establish a
general correlation between prime indices and gaps.

There is a stronger way to use the prime index. Replace the 3
in 345 by the prime 24493571269 and keep $5\cdot23$. Then,
writing $a=5\cdot24493571269$ and $b=74567333410$, we have
$$
                  F(23a)=23b,\qquad F(P(23)a)=P(23)b .
$$
The prime substitution now survives the first drop exactly.
Both paths use 55 operations. The [construction](Drop-factor-ladder.md)
works for **any finite list of odd counts at least 21**.
Even more, the [independent-length theorem](Drop-factor-bound.md)
shows 55 is optimal for this pair and that the first prime-index
link to do it is $29\to109$ at 52 operations.

## 3. Control the word or the next landing by the exponent

Take odd $A$, distinct odd primes $p,q$, and $e\ge1$. The exact
number of shared shortened decisions, continuing past drops, is
$$
 v_2(Ap^e-Aq^e)=
 \begin{cases}
 v_2(p-q),&e\text{ odd},\\
 v_2(p-q)+v_2(p+q)+v_2(e)-1,&e\text{ even}.
 \end{cases}
$$
This follows by factoring the difference under successive squaring.
Each shared decision uses up one factor of two in the difference.
For a particular [expanding-prefix family](Drop-prime-indices.md),
agreement through its $k$ bits preserves that word provided the two
starts exceed $C/(2^k-3^s)$. On such a substitution the landing
changes by $3^s A(q^e-p^e)/2^k$ and the distance by
$(2^k-3^s)A(q^e-p^e)/2^k$.

For **every odd prime** $p$, $15p^{32}$ has first word 1111000
and $h=11$, since $p^{32}=1\bmod128$ and 15 already has this
word. The landing is
$$
                       (81\cdot15p^{32}+65)/128.
$$
It is odd exactly for $p=3,5\bmod8$. Indeed
$v_2(p^{32}-1)=v_2(p^2-1)+4$, which equals 7 precisely then.
Thus swapping $23\to83$ preserves this whole first drop word
and flips the parity of its landing. At exponent 64 every
landing is even, forcing the very next drop to be a halving.

At exponent 32 any desired finite continuation after the first
seven bits can occur. The 32nd powers of odd units modulo
$2^{7+L}$ fill exactly $1\bmod128$, by the power argument in
[§2](Drop-factor-ladder.md). Therefore the landing covers every
residue modulo $2^L$ and each required prime class is available.
For instance, $r$ successive copies of this same drop need
$$
                      705p^{32}\equiv65\pmod{128^r}.
$$
This follows from the [gap valuation rule](Drop-prime-indices.md)
with $2^7g=47x-65$. The least odd primes for two and three
copies are 587 and 243787. At exponent 64 even two are impossible.

Finally, for **any** odd factors the [prefix theorem](Drop-factor-prefix.md)
shows that agreement modulo four is necessary and sufficient
for an odd common multiplier to postpone both first drops
arbitrarily long while repeatedly matching their odd counts.
Matching the scaled landings is a further condition. The next
question is which pairs $p,P(p)$ congruent modulo four admit
a return to proportional endpoints, beyond the examples above.
