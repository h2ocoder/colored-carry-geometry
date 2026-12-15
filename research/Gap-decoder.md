# Recovering the start from low bits of unsigned changes

For a positive numerator $x_i$ over a fixed odd denominator $q$, let $b_i=x_i\bmod2$ and use the shortened map $2x_{i+1}=3^{b_i}x_i+qb_i$. We observe only
$$
 d_i\bmod 2^k,\qquad d_i=|x_{i+1}-x_i|,\qquad 0\le i<L.
$$
The order matters. Take $q=1$ for ordinary integers. With general $q$ the records are changes of the **numerators**. See [exact changes](Orbit-fingerprint.md) for recovery without truncation.

## Result

Put $N=2^{k+L}$ and $R=N/4$. Every positive input class modulo $N$ gives an unambiguous record of length $L$. A record can have zero, one or two starting classes.

* With $k\ge3$ and $L\ge2$, there are exactly $N-16$ classes whose records uniquely identify them modulo $N$. The 16 exceptions are precisely $x_0\equiv -q,0,q,2q\pmod R$. They form the following eight pairs modulo $N$, written even then odd:
$$
 \boxed{\big(2c+jR,\quad 2c-q+(-1)^{L-1}jR\big)},\quad
 c\in\{0,q\},\quad j\in\{0,1,2,3\}.
$$
* With $k=1,2$ or $L=1$, every realizable record has exactly two starting classes.
* For integer starts in $[1,H]$, when $k\ge3,L\ge2$ the first collision apart from 1 and 2 occurs at $B-1,B$, where
$$
 B=2^{k+2\lfloor L/2\rfloor-1}
  =\begin{cases} R & L\text{ odd},\\2R & L\text{ even}.\end{cases}
$$
Thus $H<B$ is **necessary and sufficient** for unique identification throughout the interval up to the two phases of the familiar cycle. To see this, order each pair above by its positive representatives in $[1,N]$ and take the least larger endpoint except for $1,2$. Distinct positive representatives of one class cannot collide below $B$ either. For $H\ge1$, writing $h=\lfloor\log_2 H\rfloor+1$, the least sufficient $L$ subject to $L\ge2$ is $2\max(1,\lceil(h-k+1)/2\rceil)$.

The threshold refers to distinguishing positive bounded starts. The count of classes is exact and independent of any distribution on trajectories.

## Why there are at most two candidates

Write $p_i=d_i\bmod2$. The exact identities
$$
 x_i=2d_i-qb_i,\qquad x_{i+1}=(1+2b_i)d_i-qb_i,\qquad
 b_{i+1}=b_i\mathbin{\mathrm{xor}}p_i
$$
give
$$
 d_{i+1}=\frac{d_i+qp_i}{2}+b_i(d_i-qp_i). \tag{1}
$$
Input congruence modulo $2^{k+L}$ determines the first parity and gap, and each step loses at most one bit of precision. This proves the forward assertion.

Conversely choose either parity of the last observed input. Its last gap gives $x_{L-1}$ modulo $2^{k+1}$. Work backwards. The xor identity fixes each preceding parity. If the current residue is known modulo $2^a$, compute
$$
 x_i=(2x_{i+1}-qb_i)3^{-b_i}\pmod{2^{a+1}}.
$$
The inverse exists and produces the required parity. Check its gap against the observed bits. Each step adds one bit of precision. Each surviving choice determines a class modulo $N$, and every positive representative works. There are at most two passes, each with $O(L)$ arithmetic operations on growing integers. This gives a decoder without enumeration.

## When both parities work

Suppose the record is realized. Fix the opposite starting parity. The two parity paths must be complementary since all $p_i$ are known. For each transition the two predictions in (1) agree modulo $2^{k-1}$ exactly when
$$
 d_i\equiv qp_i\pmod{2^{k-1}}\qquad(0\le i<L-1). \tag{2}
$$
These tests are sufficient too. In a backward step the required $d_i$ is recovered modulo $2^k$ from $d_{i+1}$ modulo $2^{k-1}$ and the parities. Indeed, doubling (1) leaves an odd coefficient $1+2b_i$ on $d_i$. Thus the backward residue for the opposite parity passes at every step if (2) holds. For $k\le2$ it always holds.

Let $k\ge3,L\ge2$. Condition (2) forces one common $c=qp_i$ for all tested positions: if $d_i\equiv c\bmod4$ then (1) gives $d_{i+1}\equiv c\bmod2$. With that choice,
$$
 d_{i+1}-c=3^{b_i}(d_i-c)/2 .
$$
This holds through the last transition. Thus (2) is equivalent to $2^{k+L-3}\mid d_0-c$, or $x_0\equiv 2c-qb_0\bmod R$. In the reverse direction the initial divisibility propagates with loss of exactly one power of two per step unless the difference vanishes. This proves the set of exceptions.

Write $x_0=2c-qb_0+jR$ modulo $N$ and $S_i=\sum_{t<i} b_t$. Then
$$
 d_i-c\equiv 3^{S_i}jR/2^{i+1}\pmod{2^k}\quad (0\le i<L).
$$
For the complementary path replace $S_i$ by $i-S_i$ and $j$ by $j'$. All but the last two congruences are automatic. The penultimate needs $j'=j\bmod2$ and the last needs $j'=(-1)^{L-1}j\bmod4$ since $3\equiv-1\bmod4$. This proves the eight pairs.

## Predict the first difference directly

For $k\ge3$ and two different positive starts, write $\nu_2$ for the exponent of two and use $\nu_2(0)=\infty$. The first separating step is numbered from 1.

For same-parity starts $x,y$, the common record length is $\max(0,\nu_2(x-y)-k)$. Indeed the same initial parity and record determine the same residue modulo $2^{k+L}$ by the backward argument, and this condition suffices.

Otherwise order them as $x$ even, $y$ odd. The first change agrees precisely if $2^{k+1}\mid x-y-q$. If it fails, step 1 separates the pair. If it passes set
$$
 c=q((x/2)\bmod2),\quad u=x-2c,\quad v=y-(2c-q),\quad
 t=\min(\nu_2(u),\nu_2(v)).
$$
For $L\ge2$ the pair formula says exactly that
$$
 L\le t+2-k,\qquad L\le \nu_2\big(u-(-1)^{L-1}v\big)-k.
$$
Find the largest allowed even and odd lengths separately by rounding each upper bound down to its required parity. The common length is the maximum of these results and 1. Add one to get the first difference. The case $u=v=0$ is the trivial pair $q,2q$ and stays ambiguous forever.

### A twenty-step example

Trace unsigned integer gaps modulo 8. The record **46365365327211572534** recovers $3{,}141{,}592$ modulo $8{,}388{,}608$. The eight exceptions in the first positive residue interval are as follows.

| First start | Second start | First distinguishing step |
|---:|---:|---:|
| 1 | 2 | Never |
| 2,097,151 | 6,291,456 | 21 |
| 2,097,152 | 6,291,455 | 21 |
| 2,097,153 | 6,291,458 | 21 |
| 2,097,154 | 6,291,457 | 21 |
| 4,194,303 | 4,194,304 | 22 |
| 4,194,305 | 4,194,306 | 22 |
| 8,388,607 | 8,388,608 | 22 |

All four listed step-21 separations and all three step-22 separations follow by the formula and by forward iteration. In particular the pair $4{,}194{,}303,4{,}194{,}304$ shares 19 zeros, then 4 and 2. Step 22 gives 3 and 1 respectively. This illustrates why adding a single step to an even record length need not improve the guaranteed bound.

## Consequences and limitations

On a primitive positive integer cycle other than the familiar one, the mod-8 gap sequence has the full period of the state sequence. If a shorter shift identified all observations, its two starts would never separate, in contradiction to the pair formula. More generally on any positive integer path with distinct states bounded by $H$ at the selected starts, the corresponding length-$L$ records are all distinct if $H<B$, except for the pair 1 and 2. Intermediate states may leave the bound. This transfers word-repetition constraints to unsigned observations. It does not force a trajectory to stay bounded or to repeat.

At one bit the record determines the next $L+1$ state parities up to global complementation, by the xor identity. For two bits, (1) modulo two gives $p_{i+1}\equiv(d_i+qp_i)/2\bmod2$ since the other term is even. Consequently two-bit records of length $L$ encode exactly one-bit records of length $L+1$. The loss of the second candidate above two bits is a genuine change.

## Reproduction

Run in the experiments directory with Python 3.10 or newer.

~~~sh
python3 gap_decoder.py trace 3141592 20
python3 gap_decoder.py decode 46365365327211572534 --bound 8388608
python3 gap_decoder.py pairs 20
python3 gap_decoder.py separate 4194303 4194304
python3 gap_decoder.py length 8388608
python3 gap_decoder.py selftest
python3 dyadic_audit.py
~~~

[The decoder](../experiments/gap_decoder.py) checks 245,264 input classes, 21,288 small records including invalid ones, and 296,448 pair comparisons. [The independent census](../experiments/dyadic_audit.py) checks 2,452,500 residue classes on 415 grids, including odd denominator parameters 1, 3, 5, 23 and 101. The algorithm rejects inconsistent records and reports residue classes when no finite start bound is given.

The modular classification is a paper proof with exact tests. The [Lean development](../lean/ColoredCarry/OrbitFingerprint.lean) verifies the untruncated two-step and minimum-gap statements. It does not certify the modular count or its decoder.

[record_check.cpp](../experiments/record_check.cpp) independently enumerates all 8,388,608 positive representatives for the twenty-step example. Sorting the complete sixty-bit records gives 8,388,592 singleton classes and eight pairs. It also verifies the unique example and each predicted pair. Use the compile command at the top of the file.
