# Index-shift conjugates of $3x\pm1$, the crossing at index zero, and a literature check

17 December 2026 · read at commit `a8e0eac` · [Exact checker](../experiments/index_shift_conjugates.py)
· [Enumeration helper](../experiments/index_shift_conjugates.cpp)
· [Recorded output](../experiments/index_shift_conjugates_results.json)
· [Index ladders](Index-ladders.md) · [Sign mirror](Sign-mirror.md)
· [Translation null](Index-translation-null.md)

Write $P(i)$ for the $i$th prime, $P(1)=2$. For $c=\pm1$ let $T_c$ be
the shortened map ($x/2$ for even $x$, $(3x+c)/2$ for odd $x$) and
$U_c(x)=(3x+c)/2^{v}$ the odd-to-odd map, $v=v_2(3x+c)$ the *halving
count*. The **index shift** $S_k$ is the completely multiplicative map
with $S_k(P(i))=P(i+k)$. Its left inverse $L_k$ sends $P(i)$ to
$P(i-k)$ for $i>k$ and to $1$ for $i\le k$ (the **kill** convention).
The **reflect** convention instead puts $P(0)=1$ and $P(-i)=1/P(i)$.
The **level-$k$ conjugate** is $\tilde U_k=L_k\circ U_c\circ S_k$.

Today's other notes move the *index of a prime* ($n\mapsto P(n+d)$).
This note moves the *indices inside the factorisation* of the orbit
value and asks what the $3x\pm1$ maps look like afterwards.

Each statement is marked **proved** (paper argument, with a finite
exact check where one is possible), **census** (true in the stated
range only) or **heuristic**.

**What a relabelling can and cannot show.** A conjugacy $S$ between
two maps is a renaming of the points. It preserves the orbit graph:
which points merge, the number and lengths of cycles, the number of
steps to a cycle, whether an orbit is unbounded (here because
$L_k(x)\ge x^{\kappa}$ with $\kappa>0$, §1). It does not preserve
order, size, first-drop times, cycle minima, densities or averages.
So every statement below that is invariant is a restatement of a known
fact about $3x\pm1$, and every statement that changes is a statement
about the coordinate, not about the dynamics. The Collatz conjecture in
level-1 or level-2 coordinates is the same conjecture. Nothing here
bears on whether it is true, and nothing here is claimed to be new
(§9).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | $S_k$ is a bijection from the positive integers onto the integers coprime to $P(1)\cdots P(k)$, with left inverse $L_k$. | Proved; known (§9) |
| 2 | $S_1$ conjugates $\tilde U_1$ on all positive integers to $U_c$ on the odd integers. $\tilde U_1(n)=L_1(S_1(2n)+c)$ and its image is exactly the odd numbers. | Proved |
| 3 | $U_c$ maps the integers coprime to 6 **onto** themselves, so $\tilde U_2$ is a surjection of the positive integers conjugate to it. $\tilde U_2=L_1\tilde U_1S_1$. | Proved |
| 4 | For $k\ge3$ the image of $S_k$ is not invariant. The share that $U_c$ keeps inside is $\prod_{i=3}^{k}\frac{P(i)-2}{P(i)-1}$: $3/4,\ 5/8,\ 9/16,\ 33/64$, tending to 0 like $1.4826/\ln P(k)$. | Proved |
| 5 | For $m$ coprime to 6 the residues of an orbit modulo $m$ form a stationary Markov chain with independent geometric halving counts. The divisibility patterns by 5 and by 7 have exact rational laws, equal for both signs. The two patterns are dependent. | Proved; matches counts for $x\le6\cdot10^6$ |
| 6 | The mean of $\ln(\text{next}/\text{current})$ over $x$ coprime to 6 is $\ln\frac34$ in original, level-1 and level-2 coordinates. | Proved (tail estimate sketched) |
| 7 | Over $n\le10^6$ instead, the first step of $\tilde U_1$ has mean $+0.3485$ and of $\tilde U_2$ $+1.039$; the second step is negative again. | Census; constants heuristic |
| 8 | First-drop times differ between the coordinates for 46% of starts at level 1 and 63% at level 2, $n\le10^6$. Cycle minima move. | Census |
| 9 | Shift squares $U_c^{\,j}(S_K(x))=S_K(U_c^{\,j}(x))$, $x\le10^7$, $j\le20$: between 9,944 and 27,461 nonterminal ones per case. No pair skipped. They are not finite in any visible sense. | Census |
| 10 | Under the reflect convention the shift down by $k$ is a homomorphism of the positive rationals with a kernel of rank $k$, and $T_c$ does not pass to the quotient for any $k\ge2$. Exactly the symmetric combinations of the two-sided shift survive. | Proved |
| 11 | For the flow $\dot x=\ln x$ the reciprocal is a symmetry to first order only: $\varphi_t(x)\varphi_t(1/x)=1-2e^t(e^t-1)(x-1)^2+\dots$. An exact mirror exists and is not the reciprocal. Neither $\ln$ nor $\mathrm{li}$ has an inflection. | Proved; numerics to 70 digits |
| 12 | Tree height never exceeds the tower level. The discrete tower sits between smooth tower terms $m+2$ and $m+3$ for $6\le m\le23$. | Proved; census |

## 1. The shift and its left inverse

**Proposition 1 (proved).** For every $k\ge1$, $S_k$ is injective, its
image is $I_k=\{x\ge1:\gcd(x,P(1)\cdots P(k))=1\}$, $L_k\circ S_k$ is
the identity, and $S_k\circ L_k$ deletes every prime factor up to
$P(k)$. In particular $S_k\circ L_k$ is the identity on $I_k$.

*Proof.* Unique factorisation: $S_k$ and $L_k$ act on exponent
vectors by moving them $k$ places. ∎

So $I_1$ is the odd numbers and $I_2=G$, the numbers coprime to 6.
The checker confirms the three statements for $k=1,2,3$ on sources
$n\le2000$ and targets up to 20,000.

**Sizes (proved for $k=1,2$).** $n\le S_k(n)\le n^{\log_2P(k+1)}$,
with equality on the right exactly at powers of 2. For $k=1$ this is
$P(i+1)\le P(i)^{\log_23}$, which follows from $P(i+1)<2P(i)$ once
$P(i)\ge5$ and by inspection below. For $k=2$ use $P(i+2)<4P(i)$.
Hence $x^{\log2/\log3}\le L_1(x)\le x$ for odd $x$ and
$x^{\log2/\log5}\le L_2(x)\le x$ on $G$.

**Order is not preserved.** $S_1(4)=9>S_1(5)=7$.

## 2. The conjugates

### 2.1 Level 1

**Proposition 2 (proved).** For every $n\ge1$ and both signs
$$
 U_c(S_1(n))=S_1(\tilde U_1(n)),\qquad
 \tilde U_1(n)=L_1\bigl(S_1(2n)+c\bigr).
$$
The image of $\tilde U_1$ is exactly the set of odd numbers.

*Proof.* $U_c$ of an odd number is odd, so it lies in $I_1$, where
$S_1L_1$ is the identity. That gives the first identity. For the
second, $3S_1(n)=S_1(2n)$ and $L_1$ discards the power of 2. For the
image: $U_c(S_1(n))$ is coprime to 6, and $L_1$ of a number coprime to
6 is odd, because $S_1(m)$ is divisible by 3 exactly when $m$ is even.
Conversely every $y$ coprime to 6 has an odd parent
$(2^vy-c)/3$. ∎

In words: *double $n$, shift up, add $c$, shift down*. Multiplying by
3 has become doubling. Dividing by $2^v$ has disappeared into the kill
of index 0. The whole difficulty now sits in the conjugated addition
$m\mapsto L_1(S_1(m)+c)$, which has no multiplicative description.
Prime-exponent coordinates make multiplication trivial and addition
opaque; the conjugate moves the problem, it does not shrink it.

The full map $T_c$ is not conjugated by $S_1$, because $T_c$ takes
even values and $S_1$ is not onto.

### 2.2 Level 2

**Proposition 3 (proved).** $U_c(G)=G$ for both signs. Every $y\in G$
has infinitely many parents in $G$: of any three consecutive
admissible halving counts, exactly two give a parent coprime to 3.

*Proof.* $U_c(x)$ is odd and not divisible by 3, so $U_c(G)\subset G$.
The parents of $y$ are $x_v=(2^vy-c)/3$ for $v$ in one parity class,
and $x_{v+2}=4x_v+c\equiv x_v+c\pmod3$. So three consecutive
parents run through all residues modulo 3. ∎

Hence $\tilde U_2=L_2U_cS_2$ satisfies $U_cS_2=S_2\tilde U_2$ and maps
the positive integers **onto** themselves, while $\tilde U_1$ misses
every even number. Also $\tilde U_2=L_1\tilde U_1S_1$. The checker
confirms the identities for $n\le20{,}000$ (level 1) and $n\le4000$
(level 2), and the two-of-three rule for $y<2000$.

### 2.3 Level 3 and beyond

**Proposition 4 (proved).** Let $k\ge3$. Among $x\in I_k$ the natural
density of those with $U_c(x)\in I_k$ is
$$
 \prod_{i=3}^{k}\frac{P(i)-2}{P(i)-1},
$$
the same for both signs.

*Proof.* For a prime $q$ with $5\le q\le P(k)$, $x$ is uniform on the
$q-1$ nonzero residues, and $q\mid3x+c$ for exactly one of them.
Different primes are independent by the Chinese remainder theorem, and
dividing by $2^v$ does not change divisibility by $q$. ∎

| $k$ | $P(k)$ | Share kept | $x\le30{,}030{,}000$ in $I_k$ | of which kept |
|---:|---:|---:|---:|---:|
| 3 | 5 | $3/4$ | 8,008,000 | 6,006,000 |
| 4 | 7 | $5/8$ | 6,864,000 | 4,290,000 |
| 5 | 11 | $9/16$ | 6,240,000 | 3,510,000 |
| 6 | 13 | $33/64$ | 5,760,000 | 2,970,000 |

The counts are exact because the bound is a whole number of periods.
By Mertens' theorem the product is asymptotic to $K/\ln P(k)$ with
$K=4C_2e^{-\gamma}=1.482616$, $C_2$ the twin prime constant. The
product times $\ln P(k)$ is 1.456 at $P(k)=97$ and 1.482595 at
$P(k)=19{,}999{,}999$.

Staying inside for several steps is rarer. From the chain of §4, the
chance that 5 divides none of $U_c(x),\dots,U_c^{\,j}(x)$, given that
it does not divide $x$, is $3/4,\ 19/30,\ 479/900$ for $j=1,2,3$ and
decays by a factor $0.835154$ per step. For $k=4$ (neither 5 nor 7)
it is $5/8,\ 10991/24570,\dots$ with factor $0.68806$.

So $L_k\circ U_c\circ S_k$ for $k\ge3$ is a well-defined map of the
positive integers, but it is conjugate to a different map: $3x+c$
with every prime factor up to $P(k)$ removed, not only the 2s. It is
not a relabelling of $3x\pm1$.

## 3. Tables

| $n$ | $S_1(n)$ | $\tilde U_1$, $c=+1$ | $\tilde U_1$, $c=-1$ | $S_2(n)$ | $\tilde U_2$, $c=+1$ | $\tilde U_2$, $c=-1$ |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| 2 | 3 | 3 | 1 | 5 | 1 | 3 |
| 3 | 5 | 1 | 5 | 7 | 5 | 2 |
| 4 | 9 | 5 | 11 | 25 | 13 | 29 |
| 5 | 7 | 7 | 3 | 11 | 11 | 1 |
| 6 | 15 | 19 | 7 | 35 | 43 | 7 |
| 7 | 11 | 13 | 1 | 13 | 2 | 13 |
| 8 | 27 | 37 | 3 | 125 | 41 | 55 |
| 9 | 25 | 17 | 31 | 49 | 29 | 67 |
| 10 | 21 | 1 | 29 | 55 | 73 | 31 |
| 11 | 13 | 3 | 17 | 17 | 7 | 4 |
| 12 | 45 | 13 | 61 | 175 | 251 | 113 |
| 13 | 17 | 11 | 9 | 19 | 19 | 3 |
| 14 | 33 | 9 | 25 | 65 | 9 | 83 |
| 15 | 35 | 47 | 11 | 77 | 19 | 34 |
| 16 | 81 | 59 | 49 | 625 | 177 | 919 |
| 17 | 19 | 23 | 5 | 23 | 6 | 11 |
| 18 | 75 | 109 | 5 | 245 | 17 | 353 |
| 19 | 23 | 15 | 13 | 29 | 5 | 37 |
| 20 | 63 | 51 | 43 | 275 | 141 | 97 |
| 21 | 55 | 79 | 37 | 91 | 127 | 11 |
| 22 | 39 | 53 | 23 | 85 | 1 | 109 |
| 23 | 29 | 7 | 41 | 31 | 41 | 17 |
| 24 | 135 | 115 | 97 | 875 | 623 | 31 |

**The orbit of 27, $c=+1$.** It has 41 odd steps and maximum 3077:

27, 41, 31, 47, 71, 107, 161, 121, 91, 137, 103, 155, 233, 175, 263,
395, 593, 445, 167, 251, 377, 283, 425, 319, 479, 719, 1079, 1619,
2429, 911, 1367, 2051, 3077, 577, 433, 325, 61, 23, 35, 53, 5, 1.

Its image under $L_1$, which is the $\tilde U_1$ orbit of $8$:

8, 37, 29, 43, 67, 103, 95, 49, 55, 131, 101, 87, 229, 45, 257, 219,
587, 249, 163, 241, 253, 281, 117, 161, 467, 709, 869, 1613, 1685,
907, 1361, 1415, 2327, 571, 431, 99, 59, 19, 15, 47, 3, 1.

27 is not coprime to 6, so it has no level-2 name. From 41 on, the
image under $L_2$, which is the $\tilde U_2$ orbit of $31$:

31, 23, 41, 61, 101, 51, 25, 21, 127, 97, 46, 227, 12, 251, 142, 577,
158, 157, 239, 133, 277, 44, 95, 463, 701, 511, 1609, 993, 887, 1327,
843, 1903, 569, 421, 28, 53, 17, 6, 43, 2, 1.

The length and the merging are the same in all three lines, as they
must be. The sizes are not: the level-1 maximum is 2327, and 63 pairs
of orbit points change their order under $L_1$. The $\tilde U_1$ orbit
of $n=27$ itself is the image of the orbit of $S_1(27)=125$. It has 39
steps, begins 27, 43, 67, 103 and has joined the line above at 43.

**$c=-1$.** The orbit of 27 is 27, 5, 7, 5, 7, …, at level 1 it reads
8, 3, 5, 3, 5, … The three known cycles in the three coordinates:

| Original | Level 1 | Level 2 |
|---|---|---|
| 1 | 1 | 1 |
| 5, 7 | 3, 5 | 2, 3 |
| 17, 25, 37, 55, 41, 61, 91 | 13, 9, 31, 21, 37, 59, 55 | 11, 4, 29, 10, 31, 53, 21 |

The number and the lengths of the cycles are unchanged. The minimum of
the long cycle is 17 in original coordinates but is the image of 25 at
both levels (9 and 4).

## 4. Symbols: divisibility patterns

The parity of a level-$k$ value records divisibility of the original
value by $P(k+1)$: $n$ is even exactly when $P(k+1)\mid S_k(n)$.
More generally $P(i)\mid n$ exactly when $P(i+k)\mid S_k(n)$.

* **Level 1.** Parity records divisibility by 3. After the first step
  no orbit value is divisible by 3, so the level-1 parity word is
  constant. The first informative symbol is $3\mid n$, that is
  $5\mid x$.
* **Level 2.** Parity records divisibility by 5, and $3\mid n$ records
  divisibility by 7.

### 4.1 The exact law

**Proposition 5 (proved).** Let $m$ be coprime to 6, let $j\ge1$, and
let $x$ run over the odd positive integers (or over $G$) with natural
density. Put $x_i=U_c^{\,i}(x)$ and let $v_i$ be the halving count of
step $i$. Then $x\bmod m,\ v_1,\dots,v_j$ are independent, $x\bmod m$
is uniform, and each $v_i$ has $\Pr(v_i=a)=2^{-a}$, $a\ge1$.
Consequently $(x_i\bmod m)_{i\ge0}$ is a stationary Markov chain with
$$
 r\ \longmapsto\ (3r+c)\,2^{-v}\pmod m ,
$$
and the uniform law is stationary.

*Proof.* By induction the odd $x$ with prescribed $v_1,\dots,v_j$ are
one residue class modulo $2^{v_1+\dots+v_j+1}$: fixing $v_1=a$ fixes
$x$ modulo $2^{a+1}$, and then $x_1$ runs over all odd residues to
any power of 2 as $x$ runs over that class. A class modulo a power of
2 is independent of the class modulo $3m$. Given the counts, $x_i$ is
an affine function of $x$ modulo $m$. Each map $r\mapsto(3r+c)2^{-a}$
is a bijection of $\mathbb Z/m$, so the uniform law is kept. ∎

Only $v$ modulo the order $d$ of 2 modulo $m$ matters; the class
$a\bmod d$ has weight $2^{d-a}/(2^d-1)$, $1\le a\le d$. This residue
chain is the classical Markov model of generalised Collatz maps (§9).

**Consequences (proved), for $q=5$ and $q=7$, both signs.**

* $q\mid x_i$ has density $1/q$ for every $i$.
* $q$ never divides two consecutive orbit values.
* Given $q\mid x_i$, the density of $q\mid x_{i+2}$ is $8/15$ for
  $q=5$ and $2/7$ for $q=7$. This is the criterion $2^e\equiv-3
  \pmod q$ of [Prime chains](Prime-chain-transfers.md) §1: $e\equiv1
  \pmod4$ and $e\equiv2\pmod3$.
* The times at which $q$ divides the orbit form a stationary renewal
  process. The first-return law starts
  $8/15,\ 14/225,\ 197/3375,\ 2756/50625$ at lags $2,3,4,5$ for $q=5$
  and $2/7,\ 4/49,\ 16/343,\ 214/2401$ for $q=7$. The mean return
  time is exactly $q$.
* **5 and 7 are not independent of each other.** At one time they are:
  $35\mid x_i$ has density $1/35$. But given $35\mid x_i$, the density
  of $35\mid x_{i+2}$ is $128/4095=0.0313$, not
  $\frac8{15}\cdot\frac27=0.152$. Both returns need the same halving
  count, $e\equiv5\pmod{12}$.

The patterns of 5 along steps $0,\dots,4$, read left to right, with
counts over the 2,000,000 values $x\le6\cdot10^6$ in $G$:

| Pattern | Exact density | Expected | Count, $c=+1$ | Count, $c=-1$ |
|---|---:|---:|---:|---:|
| 00000 | 6017/16875 | 713,125.9 | 713,133 | 713,109 |
| 10000 | 1168/16875 | 138,429.6 | 138,430 | 138,420 |
| 01000 | 91/1125 | 161,777.8 | 161,786 | 161,766 |
| 00100 | 49/1125 | 87,111.1 | 87,126 | 87,100 |
| 10100 | 56/1125 | 99,555.6 | 99,564 | 99,551 |
| 00010 | 91/1125 | 161,777.8 | 161,779 | 161,783 |
| 10010 | 14/1125 | 24,888.9 | 24,888 | 24,889 |
| 01010 | 8/75 | 213,333.3 | 213,326 | 213,339 |
| 00001 | 1168/16875 | 138,429.6 | 138,421 | 138,439 |
| 10001 | 197/16875 | 23,348.1 | 23,350 | 23,356 |
| 01001 | 14/1125 | 24,888.9 | 24,888 | 24,895 |
| 00101 | 56/1125 | 99,555.6 | 99,541 | 99,569 |
| 10101 | 64/1125 | 113,777.8 | 113,768 | 113,784 |

These are the 13 words without two adjacent ones. The other 19 words
have density 0 and count 0. For 7 there are again 13 words, and for
the pair $(5,7)$ all $169=13^2$ occur. No count lies in a cell of
density 0, for either sign. The counts are closer to the exact values
than random sampling would be (Pearson statistic 1.93 and 1.21 on 169
cells), as expected for unions of residue classes; this is a check of
the arithmetic, not a statistical test. The joint double return was
counted 1,787 and 1,785 times against 1,786.2 expected.

### 4.2 The two signs

**Proved.** Every density in §4.1 is the same for $c=+1$ and $c=-1$.
The [mirror lemma](Sign-mirror.md) gives $U_-(-x)=-U_+(x)$ with the
same halving count, and $r\mapsto-r$ is a bijection of $\mathbb Z/m$
fixing 0. This is the sign symmetry paragraph of
[Prime chains](Prime-chain-transfers.md) §3 in the present setting.
The checker compares the two laws as exact rationals. **No finite
divisibility pattern distinguishes the signs.** What distinguishes them
needs order or size: the cycles, the drops, the squares of §6.

### 4.3 Reading in level-2 coordinates

In original coordinates the parity word of $T_c$ is a sequence of fair
independent bits. In level-2 coordinates the parity word of
$\tilde U_2$ is the renewal process of the prime 5: never two evens in
a row, an even value followed two steps later by another with density
$8/15$. This is a change of partition, not of dynamics.

**Heuristic, with census.** If $n$ rather than $x$ is taken uniformly,
the start $x=S_2(n)$ is not uniform modulo 5: it is divisible by 5
exactly when $n$ is even. Assume the remaining residues are
equidistributed and independent of the 2-adic class, so the start has
weight $\frac12$ at $0\bmod5$ and $\frac18$ elsewhere, and
$\frac13,\frac19$ modulo 7. The chain then predicts every pattern
count. For $n\le10^7$: $S_2(n)\bmod5$ takes the values $0,1,2,3,4$
exactly 5,000,000, 1,250,038, 1,249,976, 1,249,953 and 1,250,033
times; the 169 joint patterns of (parity, divisibility by 3) agree
with the prediction with Pearson statistic 9.0 ($c=+1$) and 9.6
($c=-1$); "even at steps 0 and 2" occurs 2,666,767 and 2,666,453 times
against $\frac4{15}\cdot10^7$. In $x$-density the same event has
density $8/75$. The equidistribution assumption was not proved here.

## 5. Sizes: averages and first drops

Normalisation: the classical average is $\ln\frac34=-0.287682$ per
odd-to-odd step $U_c$, which is $\tfrac12\ln\frac34$ per step of
$T_c$. All averages below are per $U$-step.

### 5.1 Averages over $x$

**Proved.** Over odd $x$ with natural density the mean of
$\ln(U_c(x)/x)$ is $\ln3-2\ln2=\ln\frac34$, because the mean halving
count is 2.

**Proposition 6 (proved; the interchange of limit and sum over primes
is sketched).** For $k=1,2$ put $h_k(x)=\ln L_k(x)-\ln x$. Over
$x\in G$ the mean of
$\ln L_k(U_c(x))-\ln L_k(x)$ is also $\ln\frac34$.

*Proof.* The difference from $\ln(U_c(x)/x)$ is $h_k(U_c(x))-h_k(x)$.
$h_k$ is a sum over prime powers $q^e\,\|\,x$ with $q\ge5$, and by
Proposition 5 applied to $m=q^e$ the density of $q^e\mid U_c(x)$
equals that of $q^e\mid x$. So each term has mean 0. For the tail,
at most $X/q^e+1$ odd $x\le X$ have $q^e\mid3x+c$, and the weights
$\ln(q/L_k(q))$ are $O(\text{gap}/q)$, so primes beyond $Q$ contribute
$o(1)$ uniformly in $X$ as $Q\to\infty$. ∎

Over all odd $x$ at level 1 the mean is instead
$\ln\frac34+\tfrac12\ln\frac32=\tfrac12\ln\frac{27}{32}=-0.084950$:
the input can be divisible by 3 and the output cannot.

Measured over $x\le6\cdot10^6$:

| | $c=+1$ | $c=-1$ | Limit |
|---|---:|---:|---:|
| $\ln(U(x)/x)$, odd $x$ | $-0.287682$ | $-0.287683$ | $-0.287682$ |
| level 1, odd $x$ | $-0.084949$ | $-0.084951$ | $-0.084950$ |
| level 1, $x\in G$ | $-0.287679$ | $-0.287684$ | $-0.287682$ |
| level 2, $x\in G$ | $-0.287677$ | $-0.287685$ | $-0.287682$ |

So for the natural density on $x$, under which the residue chains of
§4 are stationary, the three coordinates contract at the same rate.
This is forced: the difference is
$h(U(x))-h(x)$ and it telescopes along every orbit,
$$
 \ln\frac{\tilde U_k^{\,j}(n)}{n}
 =\ln\frac{x_j}{x_0}+h_k(x_j)-h_k(x_0),\qquad x_i=U_c^{\,i}(S_k(n)),
$$
with $-(1-\kappa)\ln x\le h_k(x)\le0$, $\kappa=\log2/\log3$ or
$\log2/\log5$ (**proved**, §1).

### 5.2 Averages over $n$

Taking $n$ uniform is a different question, because $x=S_k(n)$ is then
an atypical member of the image. Split one step into three parts:
$\ln(S_k(n)/n)$, $\ln(U(x)/x)$ and $h_k(U(x))$.

* **Proved.** The mean of $\ln(S_k(n)/n)$ is
  $A_k=\sum_i\ln\bigl(P(i+k)/P(i)\bigr)/(P(i)-1)$:
  $A_1=0.924137$, $A_2=1.844717$ (primes to $2\cdot10^7$).
* **Heuristic.** The middle part has mean $\ln\frac34$, and the last
  has mean
  $C_k=-\sum_{i\ge3}\bigl(1-\tfrac1{P(i-k)}\bigr)
  \frac{P(i)}{(P(i)-1)^2}\ln\frac{P(i)}{P(i-k)}$:
  $C_1=-0.288009$, $C_2=-0.517831$. That $C_1$ is close to
  $\ln\frac34$ is a coincidence of size, not an identity.

| $n\le10^6$ | Level 1, $c=+1$ | Level 1, $c=-1$ | Level 2, $c=+1$ | Level 2, $c=-1$ |
|---|---:|---:|---:|---:|
| $\ln(S_k(n)/n)$ | 0.924119 | 0.924119 | 1.844680 | 1.844680 |
| $\ln(U(x)/x)$ | $-0.287647$ | $-0.287652$ | $-0.287819$ | $-0.287525$ |
| $h_k(U(x))$ | $-0.287921$ | $-0.287988$ | $-0.517996$ | $-0.517613$ |
| **First step, total** | **0.348550** | **0.348479** | **1.038865** | **1.039542** |
| Predicted $A_k+\ln\frac34+C_k$ | 0.348446 | 0.348446 | 1.039203 | 1.039203 |
| Share with $\tilde U_k(n)>n$ | 65.6% | 65.6% | 70.2% | 70.2% |
| Second step | $-0.351480$ | $-0.351321$ | $-0.566938$ | $-0.567371$ |

**Census.** So over $n\le10^6$ the first step of the conjugate
*expands* on average, and two thirds of all $n$ increase. This is not
a different dynamics. By the telescoping identity the positive term
$-h_k(x_0)=\ln(S_k(n)/n)$ enters once, at the start, and the measured
second step is negative again. Later steps were not measured. The
answer to "is the conjugate
contracting on average" is: yes at the same rate $\ln\frac34$ in the
density of §5.1, and no for the first step in the density of $n$.
A mean log-step is a property of the pair (map, reference density),
and a relabelling changes the density.

### 5.3 First drops

For $2\le n\le10^6$ let $\tau_{\rm orig}$ be the least $i\ge1$ with
$U_c^{\,i}(S_k(n))<S_k(n)$ and $\tau_{\rm shift}$ the least $i$ with
$\tilde U_k^{\,i}(n)<n$. Both describe the same orbit.

| | Level 1, $c=+1$ | Level 1, $c=-1$ | Level 2, $c=+1$ | Level 2, $c=-1$ |
|---|---:|---:|---:|---:|
| Mean $\tau_{\rm orig}$ | 3.482499 | 3.496854 | 3.483015 | 3.495126 |
| Mean $\tau_{\rm shift}$ | 5.061970 | 5.088331 | 6.244396 | 6.249375 |
| Same time | 53.64% | 53.69% | 36.75% | 36.77% |
| Shifted later | 37.54% | 37.54% | 49.30% | 49.32% |
| Shifted earlier | 8.82% | 8.77% | 13.95% | 13.91% |
| Starts dropping at step 1, original | 499,996 | 500,003 | 500,049 | 499,950 |
| Starts dropping at step 1, shifted | 343,650 | 343,569 | 297,826 | 297,610 |
| Largest $\tau_{\rm orig}$ (at $n$) | 141 (375,081) | 150 (376,390) | 141 (155,570) | 146 (612,578) |
| Largest $\tau_{\rm shift}$ (at $n$) | 147 (645,040) | 159 (868,452) | 193 (922,500) | 210 (599,265) |

**Census.** For $c=+1$ every start drops in both coordinates. For
$c=-1$ the starts that never drop are the cycle minima, and they
differ: at level 1 they are $n=3,13$ (that is $x=5,17$) in original
order and $n=3,9$ ($x=5,25$) in shifted order; at level 2 they are
$n=2,11$ and $n=2,4$. The three exceptional starts at each level are
left out of the means. An independent recomputation in Python for
$n\le3000$ gives the same sums.

The first drop is defined by order, and order is what $S_k$ scrambles.
Nothing about the first-drop map of the inventory transfers.

## 6. Shift squares

A **shift square** at level $K$ is a pair $(x,j)$ with
$$
 U_c^{\,j}(S_K(x))=S_K\bigl(U_c^{\,j}(x)\bigr),
$$
for odd $x$ ($K=1$) or $x\in G$ ($K=2$). Equivalently
$\tilde U_K^{\,j}(x)=U_c^{\,j}(x)$: the conjugate and the original
agree at $x$ after $j$ steps. Write $y=U_c^{\,j}(x)$ and
$a=U_c^{\,j}(S_K(x))$, so the square says $a=S_K(y)$. It is
**terminal** when $y$ lies on a cycle. Let $D$ be the total halving
count along the orbit of $S_K(x)$ minus that along the orbit of $x$.
It is **parallel** when the two orbits have the same halving count at
every step.

### 6.1 Census

All $x\le10^7$ in the domain, all $1\le j\le20$, both signs. Each pair
is decided exactly: by size ($a<y$ is impossible), by comparing the
exponents of the 54 primes up to 251 in $y$ with those of their shifts
in $a$, or by complete factorisation of what is left of $y$. For
level 1, $c=+1$ these decided 42,490,840, 52,060,307 and 5,448,853
pairs. No pair was skipped, and no orbit value exceeded
$3.6\cdot10^{11}$.

| Level | $c$ | Pairs | Squares | Terminal | Nonterminal | from distinct $x$ | $D<0$ | $D=0$ | $D=1$ | $D=2$ | $D\ge3$ |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $+$ | 100,000,000 | 97,355 | 69,894 | 27,461 | 26,840 | 490 | 24,815 | 1,678 | 403 | 75 |
| 1 | $-$ | 100,000,000 | 73,029 | 49,453 | 23,576 | 23,020 | 89 | 22,377 | 857 | 209 | 44 |
| 2 | $+$ | 66,666,660 | 62,093 | 50,082 | 12,011 | 11,782 | 732 | 10,164 | 833 | 226 | 56 |
| 2 | $-$ | 66,666,660 | 40,781 | 30,837 | 9,944 | 9,857 | 377 | 8,896 | 524 | 117 | 30 |

For $c=+1$ a terminal square has $y=a=1$: both orbits have reached 1.
For $c=-1$ the second corner of a terminal square need not be on a
cycle; it is off the cycles in 2,596 (level 1) and 2,155 (level 2) of
them, for example $(33,11)$ with $y=41$, $a=43$.

Growth of the level-1 census with the bound, $j\le20$:

| $x\le$ | $10^4$ | $10^5$ | $10^6$ | $10^7$ |
|---|---:|---:|---:|---:|
| Nonterminal, $c=+1$ | 242 | 1,169 | 5,718 | 27,461 |
| Nonterminal, $c=-1$ | 128 | 817 | 4,303 | 23,576 |
| Terminal, $c=+1$ | 4,444 | 12,853 | 31,107 | 69,894 |
| Terminal, $c=-1$ | 2,406 | 7,538 | 19,954 | 49,453 |

The nonterminal count grows by a factor 4.8 to 4.9 per decade for
$c=+1$ and 5.3 to 6.4 for $c=-1$. No model was fitted.

The smallest nonterminal squares, as $(x,j)\to(y,a)$:

* Level 1, $c=+1$: $(9,4)\to(13,17)$, $(33,1)\to(25,49)$,
  $(51,1)\to(77,143)$, $(71,6)\to(103,107)$, $(91,6)\to(263,269)$,
  $(107,5)\to(103,107)$.
* Level 1, $c=-1$: $(15,1)\to(11,13)$, $(63,2)\to(35,77)$,
  $(71,3)\to(59,61)$, $(113,5)\to(53,59)$, $(127,2)\to(71,73)$.
* Level 2, $c=+1$: $(19,2)\to(11,17)$, $(37,5)\to(5,11)$,
  $(59,1)\to(89,101)$, $(65,6)\to(13,19)$.
* Level 2, $c=-1$: $(113,5)\to(53,61)$, $(287,3)\to(241,257)$,
  $(317,7)\to(167,179)$.

For instance $9\to7\to11\to17\to13$ and
$S_1(9)=25\to19\to29\to11\to17=S_1(13)$.

### 6.2 Structure

**Size relation (proved).** With $E$ the ratio of the two products
$\prod(1+c/(3z))$ over the odd terms of the two orbits,
$$
 \frac{S_K(y)}{y}=2^{-D}\,\frac{S_K(x)}{x}\,E .
$$
On the 240 listed nonterminal squares of level 1, $c=+1$,
$|\ln E|\le0.099$.

**Parallel squares (proved identity).** If the halving counts agree
step by step, with total $V$, then
$a-y=3^{\,j}\bigl(S_K(x)-x\bigr)/2^{V}$. For a prime $x=p$ at level 1
this reads: the gap after $p$, multiplied by $3^j/2^V$, is the gap
between $y$ and $S_1(y)$. Example: $U_+(761)=571$,
$U_+(769)=577$, and $571,577$ are consecutive primes; the gap 8
became $3\cdot8/4=6$.

**Census, all four cases.**

| | L1, $c=+1$ | L1, $c=-1$ | L2, $c=+1$ | L2, $c=-1$ |
|---|---:|---:|---:|---:|
| Parallel | 2,303 | 2,246 | 1,950 | 1,938 |
| $D=0$, not parallel | 22,512 | 20,131 | 8,214 | 6,958 |
| One-step squares ($j=1$) | 1,903 | 1,860 | 1,433 | 1,468 |
| $x$ prime, $D=0$, $y$ prime | 18,710 | 18,334 | 7,235 | 7,299 |
| $x$ prime, $D=0$, $y$ composite | 0 | 0 | 0 | 0 |
| $x$ prime, $D>0$ | 0 | 0 | 0 | 0 |
| $x$ prime, $D<0$ | 118 | 1 | 30 | 92 |
| Distinct landing values $y$ | 13,713 | 13,620 | 6,862 | 6,896 |

Three kinds are visible.

1. **Prime-gap squares.** A prime $x$ with $D=0$ landed on a prime
   $y$ in every one of the 51,578 cases. The size relation explains
   the direction but does not prove it: $S(x)/x$ is then
   $1+\text{gap}/x$, so $S(y)/y$ must be that close to 1, and a
   composite $y$ has $S(y)/y\ge1+2/\sqrt y$. Excluding composite $y$
   in general would need prime gaps below about
   $2\sqrt x\,(2/3)^{j/2}$, which is not known.
2. **Funnel squares.** $D\ge1$ needs $S(x)/x\ge2^D$ up to $E$, so $x$
   has small prime factors; in the census no prime $x$ has $D>0$. The
   landing values are small hubs. For level 1, $c=+1$ the busiest are
   $y=11$ (912 squares), 13 (736), 101 (499), 103 (491), 5 (466) and
   17 (459): both orbits are already in the funnel to 1, one position
   apart. This is the same effect as the unbalanced squares of
   [Translation null](Index-translation-null.md) §6 and the links with
   several sources of [Index ladders](Index-ladders.md) §6.3.
3. **$D<0$.** Here $S(y)/y\approx2^{|D|}S(x)/x\ge2$ up to $E$. A
   prime $y\ge5$ has $S_1(y)/y\le7/5$, and in the census $y$ is
   composite in all 579 level-1 cases; the first is
   $(257,9)\to(161,319)$ with $161=7\cdot23$. At level 2 a prime $y$
   does occur, in 460 cases for $c=+1$ and none for $c=-1$; the first
   is $(37,5)\to(5,11)$, where $S_2(5)/5=11/5$.

**Contrast with index ladders.** For the prime lookup,
[Index ladders](Index-ladders.md) proves that each $j\le21$ has
finitely many squares, because $P(n)/n\to\infty$ excludes large $n$.
For the shift $S_K$ there is no such argument: $S_K(x)/x$ comes
arbitrarily close to 1 on primes, and the census grows steadily. The
shift commutes with $U_c^{\,j}$ far more often than the lookup does,
and for an uninformative reason: on a prime $p$ the shift is the step
to the next prime, a perturbation of relative size $\text{gap}/p$.

The helper's list for $x\le4001$ (4,455 squares at level 1, 2,549 at
level 2, both signs together) equals an independent Python census
that factors by trial division. The 1,510 squares printed in the
recorded output (the first 40 of each class) were each rechecked in
Python. The complete lists are too long to record; the output holds a
checksum of every square found, and the helper writes the full list
when given a file name (`squares K X J file`).

## 7. Crossing index zero: the reflect convention

Let $F=\bigoplus_{i\in\mathbb Z}\mathbb Z e_i$ and let
$\sigma(e_i)=e_{i+1}$ be the two-sided shift, an automorphism of $F$.
The positive rationals $\mathbb Q_+$ are the free abelian group on the
primes. The reflect convention is the homomorphism
$\pi:F\to\mathbb Q_+$ with $\pi(e_i)=P(i)$, $\pi(e_0)=1$,
$\pi(e_{-i})=1/P(i)$. Its kernel is the set $N$ of **symmetric**
vectors, $a_i=a_{-i}$. The shift down by $k$ is
$R_k=\pi\circ\sigma^{-k}$ on $\bigoplus_{i\ge1}\mathbb Ze_i
\cong\mathbb Q_+$:
$$
 R_k(P(i))=P(i-k)\ (i>k),\qquad R_k(P(k))=1,\qquad
 R_k(P(i))=1/P(k-i)\ (i<k).
$$

**Proposition 7 (proved).** $R_k$ is a surjective homomorphism of
$\mathbb Q_+$. Its kernel is free of rank $k$, generated by $P(k)$ and
the products $P(k-i)P(k+i)$, $1\le i<k$. So $R_k$ is not injective for
any $k\ge1$.

*Proof.* $R_k(\prod P(i)^{a_i})=\prod_{m\ge1}P(m)^{a_{k+m}-a_{k-m}}$
with $a_i=0$ for $i\le0$. ∎

| $k$ | Generators of the kernel |
|---:|---|
| 1 | 2 |
| 2 | 3, 10 |
| 3 | 5, 21, 22 |
| 4 | 7, 55, 39, 34 |
| 5 | 11, 91, 85, 57, 46 |

The pairs $P(k-i),P(k+i)$ map to reciprocals of each other: that is
what "reflecting through index zero" does, and it is the definition,
not a consequence. The checker confirms that the integers up to 20,000
in the kernel are exactly the products of the generators ($k=2,3$).

**What fails (proved).** For every $k\ge2$ and both signs there is no
map $f$ with $f\circ R_k=R_k\circ T_c$ on the positive integers.

*Proof.* $R_k(1)=R_k(P(k))=1$. For $c=+1$, $R_k(T(1))=R_k(2)=1/P(k-1)$,
so equality would put $w=(3P(k)+1)/2$ in $2\ker R_k$. An integer in
$2\ker R_k$ is twice a product of generators with nonnegative
exponents, as the primes above $P(k)$ show. But $w$ is coprime to
$P(k)$ and $w<2P(k)$, while every other generator is at least
$2P(k+1)$; that leaves $w=2$. For $c=-1$, $T(1)=1$ and the same
argument leaves $(3P(k)-1)/2=1$. ∎

For $k=2$, $c=+1$: $R_2(1)=R_2(3)=1$ but $R_2(T(1))=\tfrac12$ and
$R_2(T(3))=R_2(5)=2$. The checker finds this pair $(1,P(k))$ as the
smallest witness for $2\le k\le8$.

**What does not need it.** On the image of $S_k$ no prime of index
$\le k$ occurs, so $R_k=L_k$ there and the conjugacies of §2 never
cross index zero. For $k=1$, $R_1=L_1$ everywhere. The crossing
matters only when the shift down is applied to numbers outside the
image.

**A Collatz step under $R_2$ (proved).** $R_2(3)=1$, $R_2(2)=\tfrac12$,
$R_2(5)=2$. So $R_2(3x)=R_2(x)$ and $R_2(x/2)=2R_2(x)$: the factor 3
disappears and halving becomes doubling. For odd $x$,
$R_2(U_c(x))=2^{v}R_2(3x+c)$. The multiplicative weight $3/2^v$ of a
step has become $2^{v}$. But $R_2(3x+c)$ is not a function of $R_2(x)$,
which is the failure above.

**What survives (proved).** $\sigma$ does not preserve $N$
($\sigma e_0=e_1$), so the two-sided shift does not act on
$\mathbb Q_+=F/N$. A Laurent polynomial $f(\sigma)$ preserves $N$
exactly when its coefficients are symmetric, $f_j=f_{-j}$: $N$ is the
fixed set of $\rho:e_i\mapsto e_{-i}$ and $\rho\sigma\rho=\sigma^{-1}$.
These are the polynomials in $\sigma+\sigma^{-1}$. The induced maps are
$$
 A_k:\ P(i)\mapsto P(i+k)\,P(i-k)\quad\text{(reflect convention)},
$$
with $A_1(n)=1,3,10,9,21,30,55,27,100,63,91,90$ for $n=1,\dots,12$.
$A_1$ is integer valued, and injective because
$b_{i+1}+b_{i-1}=0$ has no nonzero finitely supported solution. Also
$A_1\circ A_k=A_{k+1}\cdot A_{k-1}$ with $A_0(n)=n^2$ (checked for
$n\le1500$, $k\le4$). $A_2(2)=5/2$, so $A_k$ is not integer valued for
$k\ge2$. No use of $A_k$ for $3x\pm1$ was found.

## 8. The smooth version

[Translation null](Index-translation-null.md) §5 models $P(n+d)$ as
the time-$d$ map $\varphi_d$ of the flow $\dot x=\ln x$ applied to
$P(n)$. Since $\frac{d}{dt}\mathrm{li}(x)=1$ along the flow,
$\mathrm{li}$ is the index and $\varphi_t=\mathrm{li}^{-1}(\mathrm{li}
(\cdot)+t)$ on each of $(0,1)$ and $(1,\infty)$.

### 8.1 The fixed point and the two branches

**Proved (calculus).**

* $x=1$ is the only fixed point. It repels at rate 1 on both sides.
  Above 1 the flow moves up, below 1 it moves down.
* On $(1,\infty)$ the index $\mathrm{li}$ runs over all of
  $\mathbb R$. The flow exists for all time and never reaches 1:
  $\mathrm{li}^{-1}(s)=1+e^{\,s-\gamma}(1+o(1))$ as $s\to-\infty$.
  Index 0 is Soldner's constant $\mu=1.45136923488$, not 1.
* On $(0,1)$ the index runs over $(-\infty,0)$ only. The flow reaches
  $x=0$ in the finite time $-\mathrm{li}(x)$, which is $0.378671$ from
  $x=\tfrac12$.

| $s$ | 0 | $-1$ | $-2$ | $-5$ | $-10$ | $-20$ |
|---|---:|---:|---:|---:|---:|---:|
| $\mathrm{li}^{-1}(s)-1$ | 0.45136923 | 0.18825607 | 0.073268004 | 0.0037759509 | $2.5489896\cdot10^{-5}$ | $1.1572542\cdot10^{-9}$ |
| ratio to $e^{\,s-\gamma}$ | 0.80392 | 0.91143 | 0.96424 | 0.99811 | 0.99999 | 1.00000 |

So in the smooth picture the continuation of the lookup to negative
index stays in $(1,\mu)$ and approaches 1 only at index $-\infty$. The
value 1 that the reflect convention assigns to index 0 is, smoothly,
the value at $-\infty$.

### 8.2 The reciprocal

**Proved.** Under $y=1/x$ the field $\ln x$ becomes $y^2\ln y$. The two
agree to first order at 1: $\ln y=(y-1)-\tfrac12(y-1)^2+\dots$ and
$y^2\ln y=(y-1)+\tfrac32(y-1)^2+\dots$. Consequently
$$
 \varphi_t(x)\,\varphi_t(1/x)=1-2e^{t}(e^{t}-1)(x-1)^2+O((x-1)^3).
$$
At $t=1$ the coefficient is $2e(e-1)=9.3415485$:

| $x-1$ | 0.1 | 0.01 | 0.001 | 0.0001 |
|---|---:|---:|---:|---:|
| $\varphi_1(x)\varphi_1(1/x)$ | 0.912679764682 | 0.999074825579 | 0.999990667756 | 0.999999906594 |
| $(1-\text{product})/(x-1)^2$ | 8.7320 | 9.2517 | 9.3322 | 9.3406 |

No homeomorphism of $(1,\infty)$ onto $(0,1)$ can carry one flow to
the other for all time, because one is complete and the other is not.

**The exact mirror (proved).** Define $\sigma:(1,\mu)\to(0,1)$ by
$\mathrm{li}(\sigma(x))=\mathrm{li}(x)$. Then
$\sigma\circ\varphi_t=\varphi_t\circ\sigma$ wherever both sides are
defined. So the whole lower branch $(0,1)$ is an exact copy of the
negative-index part $(1,\mu)$ of the upper branch. $\sigma$ is tangent
to the reciprocal at 1 and differs at second order:
$x\,\sigma(x)=1-2(x-1)^2+\dots$

| $x$ | 1.4 | 1.1 | 1.01 | 1.001 | 1.0001 |
|---|---:|---:|---:|---:|---:|
| $\sigma(x)$ | 0.2847224073 | 0.8888504649 | 0.989898987 | 0.998998999 | 0.99989999 |
| $(1-x\sigma(x))/(x-1)^2$ | 3.7587 | 2.2264 | 2.0202 | 2.0020 | 2.0002 |

### 8.3 Is there an inflection where it becomes reciprocal?

Not in the literal sense. $\ln''=-1/x^2$ and
$\mathrm{li}''=-1/(x\ln^2x)$ are negative throughout, so neither the
field nor the index function has an inflection, and
$\mathrm{li}^{-1}$ is convex. What exists, each **proved**:

1. a **fixed point** at $x=1$, where the direction of the flow
   reverses and where the reciprocal is the symmetry of the linearised
   flow (§8.2);
2. a **critical point** at $x=e$, where the slope $\ln x$ of the
   lookup passes 1 and $x-\mathrm{li}(x)$ has its minimum
   $e-\mathrm{li}(e)=0.823164012103$ (§8.4);
3. in the discrete setting, reciprocals **by definition** of the
   reflect convention (§7), which destroys the conjugacy.

None of these is a theorem about primes becoming reciprocal at an
index. The discrete convention $P(0)=1$, $P(-i)=1/P(i)$ agrees with
the smooth flow only to first order, and only near a point that the
smooth lookup reaches at index $-\infty$.

### 8.4 Translated lookups and levels

**Where a translated lookup reverses (proved).** Since $P(m)-m$ is
nondecreasing, and increasing from $m=2$, for each $D\ge1$ the lookup
$n\mapsto P(n-D)$ moves $n$ down exactly for $n$ below the threshold
$D+\min\{m:P(m)-m\ge D\}$. The smooth lookup
$n\mapsto\mathrm{li}^{-1}(n-D)$ has fixed points where
$n-\mathrm{li}(n)=D$: none for $D<0.8232$, and for larger $D$ an
attracting one in $(1,e)$ and a repelling one above $e$. They are born
at $x=e$.

| $D$ | 1 | 2 | 3 | 4 | 5 | 6 | 10 | 100 | 1000 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Discrete threshold | 2 | 5 | 7 | 9 | 10 | 11 | 17 | 133 | 1197 |
| Discrete fixed points | 2, 3 | 5 | 7 | — | — | 11 | 17 | — | — |
| Smooth repelling point | 3.8802 | 6.4896 | 8.4825 | 10.2913 | 12.0009 | 13.6461 | 19.8578 | 138.1098 | 1207.1894 |
| Smooth attracting point | 1.9085 | 1.2325 | 1.0791 | 1.0284 | 1.0103 | 1.0038 | 1.0000693 | | |

**Iterated index (proved).** $x-\mathrm{li}(x)\ge0.8232$ on
$(1,\infty)$, so iterating $\mathrm{li}$ from any $x>1$ leaves
$(1,\infty)$ after finitely many steps. The number of steps is a
**smooth level** $\Lambda(x)$, and $\Lambda(x)$ is the number of terms
of the smooth tower $\theta_0=1$, $\theta_{m+1}=\mathrm{li}^{-1}
(\theta_m)$ below $x$. $\Lambda=2,3,6,8,13,17,21$ at
$x=2,3,10,10^2,10^6,10^{12},10^{18}$.

The discrete counterparts are the tower $T_0=1$, $T_{m+1}=P(T_m)$,
the level $\lambda(n)$, the number of tower terms in $[2,n]$, which is
the number of times the prime-counting function must be applied to
reach 1, and the height of the prime-index tree of $n$
([dictionary](Prime-tree-geometry.md)).

**Proved.** $\mathrm{height}(n)\le\lambda(n)$ for every $n\ge1$: a
tree of height $h$ contains a prime whose index has height $h-1$, so
by induction $n\ge T_h$. **Census:** for $n\le10^6$ equality holds
161 times and the largest difference is 8.

| $m$ | $T_m$ | $\theta_m$ | $\Lambda(T_m)$ | $T_m/\theta_{m+2}$ |
|---:|---:|---:|---:|---:|
| 1 | 2 | 1.9690475 | 2 | 0.5314 |
| 2 | 3 | 2.7932168 | 3 | 0.5758 |
| 3 | 5 | 3.7635718 | 4 | 0.6321 |
| 4 | 11 | 5.2102544 | 6 | 0.767 |
| 5 | 31 | 7.9098655 | 7 | 0.8964 |
| 6 | 127 | 14.342105 | 9 | 1.05 |
| 7 | 709 | 34.583164 | 10 | 1.141 |
| 8 | 5381 | 120.96 | 11 | 1.205 |
| 9 | 52,711 | 621.25409 | 12 | 1.241 |
| 10 | 648,391 | 4466.6846 | 13 | 1.268 |
| 11 | 9,737,333 | 42,483.251 | 14 | 1.29 |
| 12 | 174,440,041 | 511,517.84 | 15 | 1.31 |
| 17 | 2,586,559,730,396,077 | $1.7857\cdot10^{12}$ | 20 | 1.387 |
| 23 | 28,785,866,289,100,396,890,228,041 | $6.5150\cdot10^{21}$ | 26 | 1.452 |

**Census.** For $6\le m\le23$, $\theta_{m+2}<T_m\le\theta_{m+3}$: the
discrete tower runs two to three smooth levels ahead, and the ratio
$T_m/\theta_{m+2}$ rises slowly from 1.05 to 1.452, by about 0.01 per
term at the end. The rows not shown are in the recorded output. The
terms up to $T_{11}$ are recomputed by the checker;
$T_{12},\dots,T_{23}$ are quoted from OEIS A007097 and were not
recomputed.

## 9. Literature check

The container cannot reach oeis.org. OEIS entries were read in the
public GitHub mirror `oeis/oeisdata` at commit `33ecb2b` (16 December
2026). Other items were found by web search with generic mathematical
queries; where only a title was seen this is said.

**Already known.**

* $S_1$ is [A003961](https://oeis.org/A003961) ("Completely
  multiplicative with a(prime(k)) = prime(k+1)"). Its comments state
  the bijection between all numbers and the odd numbers (Zumkeller,
  2001) and that [A064989](https://oeis.org/A064989) is a left inverse
  (Karttunen, 2014). A064989 is $L_1$ with the kill convention.
  $S_2$ is [A357852](https://oeis.org/A357852), and the array of all
  $S_k$ is [A242378](https://oeis.org/A242378). So Proposition 1 is
  known.
* [A048673](https://oeis.org/A048673), $(S_1(n)+1)/2$, is a
  permutation of the positive integers with inverse
  [A064216](https://oeis.org/A064216). In these terms
  $\tilde U_1(n)=\mathrm{A064989}(\mathrm{A048673}(2n))$ for $c=+1$.
* The Doudna sequence [A005940](https://oeis.org/A005940) and its
  inverse encoding [A156552](https://oeis.org/A156552) give a bijection
  between the positive integers and the nonnegative integers under
  which the prime shift corresponds to doubling.
* **Collatz in prime-factorisation coordinates is in OEIS.**
  [A341515](https://oeis.org/A341515) and
  [A341516](https://oeis.org/A341516) (Karttunen, 2021) are the Collatz
  map and $T$ conjugated by A156552, with the conjecture restated as
  reaching the cycle $[2,5,3]$ or $[2,3]$; A341516 has the formula
  "If n is odd, then a(n) = A064989(n)".
  [A352890](https://oeis.org/A352890) to A352899 (Karttunen, 2022)
  continue this, including the number of steps to reach a
  smaller value in the conjugated coordinates
  ([A352891](https://oeis.org/A352891),
  [A352894](https://oeis.org/A352894)). The conjugating bijection there
  is the Doudna encoding, not $S_k$, so the maps differ from
  $\tilde U_1,\tilde U_2$; the idea, and the fact that drop times
  change, are the same.
* The arrays [A254051](https://oeis.org/A254051) (Jeffery and
  Karttunen), [A254055](https://oeis.org/A254055) and
  [A254101](https://oeis.org/A254101) (Karttunen), all of January
  2015, express the odd Collatz step through A003961.
* The tower is [A007097](https://oeis.org/A007097), the primeth
  recurrence, noted there as the Matula–Goebel numbers of paths. The
  tree height is [A109082](https://oeis.org/A109082), listed as a left
  inverse of A007097. So the inequality of §8.4 is at most a
  rephrasing. $P(m)-m$ is [A014689](https://oeis.org/A014689), and
  $\mu$ is [A070769](https://oeis.org/A070769).
* The residue chain of §4 is an instance of the Markov chains on
  congruence classes for generalised Collatz maps: K. R. Matthews and
  A. M. Watts, *A Markov approach to the generalized Syracuse
  algorithm*, Acta Arith. 45 (1985), 29–42
  ([EuDML](https://eudml.org/doc/205953)); G. M. Leigh, *A Markov
  process underlying the generalized Syracuse algorithm*, Acta Arith.
  46 (1986), 125–143.
* Of today's other notes: the mirror lemma of
  [Sign mirror](Sign-mirror.md) §1 is the standard identification of
  $3x-1$ with $3x+1$ on the negative integers, whose known cycles
  through $-1,-5,-17$ are listed in the
  [Wikipedia](https://en.wikipedia.org/wiki/Collatz_conjecture) and
  [MathWorld](https://mathworld.wolfram.com/CollatzProblem.html)
  articles. The towers of [Index ladders](Index-ladders.md) are
  A007097. The smooth lookup $\mathrm{li}^{-1}$ of
  [Translation null](Index-translation-null.md) §5 is the standard
  approximation to the $n$th prime.

**Searched for and not found.** The terms of $\tilde U_1$ and
$\tilde U_2$ (both signs, first ten values) and of $A_1$ do not occur
in any data line of the mirror, and no formula of the form
A064989(3·A003961(n)+1) was found. No paper on $3x+1$ conjugated
through the prime shift, on the shift squares of §6, on the
index-ladder squares, or on the reflect convention was found. Absence
from a search is not evidence of novelty, and none is claimed.

**Not checked.** A web search returns several 2026 preprints on
coordinate systems for Collatz dynamics, among them arXiv:2607.01718
(title seen: "A Coordinate System for Collatz Dynamics"). They could
not be opened from here and nothing is asserted about their content.

The helper's primality proofs beyond its sieve rest on J. Sorenson and
J. Webster, *Strong pseudoprimes to twelve prime bases*, Math. Comp.
86 (2017), 985–1003
([AMS](https://www.ams.org/mcom/2017-86-304/S0025-5718-2016-03134-8/)):
no composite below $2^{64}$ passes the strong test to the first twelve
prime bases.

## 10. Limits

* **Not done.** A proof of the equidistribution behind §4.3 and the
  constants $C_k$ of §5.2. A model for the number of shift squares.
  Squares beyond $j=20$ or $x=10^7$, and level 3, which is not a
  conjugate (§2.3). First drops beyond $n=10^6$. A reading of the
  unopened preprints of §9.
* **By hand.** The proofs of Propositions 2, 3, 5 and 7 and of the
  no-factor-map statement are short and were written, not machine
  checked beyond the finite ranges stated. The tail estimate in
  Proposition 6 is a sketch.
* **Smallest unresolved case.** Whether a prime $x$ can have a
  balanced ($D=0$) shift square landing on a composite $y$. None
  exists for $x\le10^7$, $j\le20$, either sign, either level; the
  first candidate range is $x>10^7$.
* **Second unresolved case.** Whether $\Lambda(T_m)=m+3$ continues at
  $m=24$, the first tower term not listed in OEIS A007097. No proof
  that the offset stays 3 was attempted.
* **What would change the conclusions.** A prime $x$ with a balanced
  square on a composite $y$ would remove the prime-gap reading of
  §6.2. A pattern count for $x=S_2(n)$ that departs from the product
  law at larger $n$ would remove §4.3 and the predicted means of §5.2.
  A source treating $\tilde U_1$ or $\tilde U_2$ directly would move
  §2 from "not found" to "known". A sign difference in a divisibility
  pattern is impossible by §4.2, so any sign difference reported in
  such terms would indicate an error.

## 11. Reproduce

~~~
python3 experiments/index_shift_conjugates.py > /tmp/index_shift_conjugates_results.json
cmp /tmp/index_shift_conjugates_results.json experiments/index_shift_conjugates_results.json
~~~

Python 3 with numpy, and g++ with C++17. The script compiles the helper
into a temporary directory and removes it. It takes about one minute on
one core and 0.22 GB. Two runs on the same machine gave byte-identical
output. Every computed number in this note is in the recorded output,
or is a rounding of one there, and the script asserts
the exact statements: the conjugacy identities, the kept shares of
§2.3, the laws of §4 as rationals, the equality of the two signs, the
kernel lists, the series coefficients of §8.2 to within 0.1%, the
tower inequalities, that no square pair is undecided, and the
agreement of the helper with independent Python recomputations on
small ranges. The averages are floating point, rounded to six
decimals.
