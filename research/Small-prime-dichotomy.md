# The two possible paths past 5 and 7

[Counting every halving once](Global-return-cost.md) · [Two powers of 341](Mixed-341.md)

Consider the positive odd states of a nontrivial integer cycle of
least odd period $s$ for $3x+1$. Write

$$
2^{e_i}x_{i+1}=3x_i+1,\qquad N=\sum_i e_i,\qquad
m=\min_i x_i,\quad M=\max_i x_i .
$$

**Suppose all $e_i$ are 1 or 2.** The following implications use only
small remainders and the size of the numbers.

* If 5 never divides an odd state, every run of 1s has even length
  and $N$ is even.
* If neither 5 nor 7 ever divides an odd state, the word has one of
  two forms described below. In either case $M>4m$.
* If 5, 7 and 11 are all absent, only the second form survives.
  Every run of either symbol has even length. In particular $s$ and
  $N$ are both even.

Thus an odd $N$ forces a hit to 5 or a step using at least three
halvings. An odd $s$ forces a hit to 5, 7 or 11 or a step using at
least three halvings. A hit always refers to divisibility of the odd
state itself.

## The two forms

Both exponents must occur. A step with $e=1$ increases the state,
while one with $e=2$ decreases it strictly above 1. The state 1
cannot occur on a nontrivial cycle.

Modulo 5 exclude 0 and its forced predecessor 3. Of the remaining
residues, 4 can be entered only from 4 by a 1. It cannot occur on a
mixed cycle. This leaves $1,2$. From 1 the digit 2 returns to 1,
while the digit 1 leads to 2, which can only return by another 1.
Cut at every 1 modulo 5. The blocks are therefore $F=(1,1)$ and
$G=(2)$, each with two halvings.

Assume 7 is also absent. At each cut write $r$ for the remainder
modulo 7. Neither 0 nor 2 can occur, since the step out of 2 hits 0.
The following table lists legal destinations of the blocks, with a
dash if a forbidden remainder occurs during the block or at its end.
Use $(3r+1)2^{-e}$ for each digit.

| $r$ | $F$ | $G$ |
|---:|---:|---:|
| 1 | — | 1 |
| 3 | 1 | 6 |
| 4 | 5 | 5 |
| 5 | — | 4 |
| 6 | 6 | 3 |

The mixed recurrent choices are $\{4,5\}$ and $\{6,3\}$. The exit
from 3 to 1 cannot be used because there is no return from 1.
Restoring the remainder 1 modulo 5 gives two possibilities.

| Form | Cut residue modulo 35 | Possible blocks from this cut to the next |
|---|---:|---|
| A | 11 | $C=(1,1,2)$ or $D=(2,2)$ |
| B | 6 | $F=(1,1)$ or $D=(2,2)$ |

In A the successive residues are $11,17,26,11$ or $11,26,11$.
In B they are $6,27,6$ or $6,31,6$. The new cuts use one residue
modulo 35 in each case.
The three block maps are

$$
F(x)=\frac{9x+5}{4},\qquad
C(x)=\frac{27x+19}{16},\qquad D(x)=\frac{9x+7}{16}.
$$

In each form both listed blocks must occur, since $F,C$ increase
and $D$ decreases above 1. Hence $s\ge4$ and $N\ge4$.

## Why avoiding 11 eliminates A

At a cut in A, let $r$ now denote the remainder modulo 11. Compute
each block digit by digit. Delete a transition if any intermediate
or final remainder is zero.

| $r$ | $C$ | $D$ |
|---:|---:|---:|
| 1 | 7 | 1 |
| 2 | 8 | 5 |
| 3 | 9 | 9 |
| 4 | 10 | 2 |
| 5 | — | 6 |
| 6 | 1 | 10 |
| 7 | — | — |
| 8 | — | 7 |
| 9 | 4 | — |
| 10 | 5 | 4 |

The only mixed recurrent component is $\{2,4,5,6,10\}$. Every
closed walk in it passes through 10. From one visit to 10 to the next
the possible words are $DC$, $CDD$ and $D^5$. At most half the blocks
can be $C$. Each block costs four halvings and uses two odd steps
plus one more for a $C$. Therefore $N/s\ge 4/(2+1/2)=8/5$.

In contrast, $m\ge33$. For the odd starts from 3 through 31 in order,
the first step counts reaching a smaller odd state are
$2,1,4,1,3,1,4,1,2,1,3,1,37,1,35$. These can be checked by iterating
$x\mapsto(3x+1)/2^{v_2(3x+1)}$. Multiplication around the cycle gives

$$
2^{N/s}=\left(\prod_i(3+1/x_i)\right)^{1/s}
\le 100/33 < 2^{8/5},
$$

where the last comparison follows by raising to the fifth power.
This contradiction leaves only B.

## A smaller variable for B

Every cut is $x=35t+6$ with $t$ a positive odd integer. Substitution
gives

$$
t'=
\begin{cases}
(9t+1)/4 & \text{for } F,\\
(9t-1)/16 & \text{for } D.
\end{cases}
$$

The first expression is an odd integer exactly when $t\equiv3\pmod8$,
and the second exactly when $t\equiv9\pmod{32}$. In either case the
two original exponents are exact. For example $F$ gives
$4x'=9x+5=3(3x+1)+2$, so $3x+1$ is twice an odd integer. For $D$
one has $16x'=9x+7=3(3x+1)+4$, so the first division uses exactly
two halvings. The final odd quotient supplies the second digit.
Also every $t$ is 7 or 5 modulo 9 by the preceding block.
Any exclusions at other primes must still be checked at both the
cut and the intermediate state.

## Why avoiding 5 and 7 already forces a fourfold excursion

This part does not assume avoidance of 11. Suppose $M\le4m$.
Oddness makes the inequality strict. The minimum occurs at a cut
in either form, since the two intermediate steps of $C$ lead up
to a peak, and the other blocks are monotone.

In B all cut values lie in $[m,4m)$. An $F$ input satisfies
$9x\le16m-9$ and a $D$ input satisfies $9x\ge16m-7$. Also every
$F$ output exceeds every $D$ output, since $F(m)>D(4m)$.

In A let $Y$ be the largest cut. It must be the output of $C$, whose
last digit is 2. Thus $4Y\le3M+1<12m+1$, so $Y\le3m$. Equality
is impossible since no cycle state is divisible by 3. All cuts
therefore lie in $[m,3m)$. A $C$ input satisfies $27x\le48m-35$
and a $D$ input satisfies $27x\ge48m-21$. Again every $C$ output
exceeds every $D$ output, since $C(m)>D(3m)$.

Write $H$ for the increasing block $F$ or $C$. Sort the $n$ cuts
in increasing order and label them $0,\ldots,n-1$. The inputs to $H$
come first and their outputs come last. Both block maps preserve
order within their own inputs. If $d$ blocks are $D$, the permutation
of labels is therefore $j\mapsto j+d\bmod n$. It is a single cycle,
so $\gcd(d,n)=1$.

The number of $D$ blocks in the first $k$ moves from label $j$ equals
$\lfloor(j+kd)/n\rfloor$, the number of wraps. Compare labels 0 and 1.
The counts differ at exactly one $k$ in $1,\ldots,n-1$, namely where
$kd\equiv-1\pmod n$. Thus the two rotated words agree except for a
single adjacent interchange $HD\leftrightarrow DH$.

For any rotation the full-period map has the form
$(3^s x+T)/2^N$, so closure forces $Q=2^N-3^s$ to divide $T$.
Compare the two rotations just found. The additive numerators of
$FD$ and $DF$ differ by 70 with common denominator 64. Those of
$CD$ and $DC$ differ by 210 with common denominator 256. A common
prefix multiplies this difference by a power of 2 and a common
suffix by a power of 3. Since $Q$ is coprime to 6, we get $Q\mid35$.

But $Q\equiv1\pmod3$ since $N$ is even, and $Q$ is 5 or 7 modulo 8.
Of the positive divisors of 35 only 7 remains, requiring even $s$.
Then $Q=(2^{N/2}-3^{s/2})(2^{N/2}+3^{s/2})>7$ since $s\ge4$
and the first factor is positive. This contradiction proves $M>4m$.

These arguments use exact integer closure for the excursion bound
and finite remainder tables for the two forms. By themselves they
allow form B with larger excursions, as well as cycles that have a
digit of at least 3 or a hit to a small prime.
