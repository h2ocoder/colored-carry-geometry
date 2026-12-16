# Matching a product in binary and modulo three

[Integer checker](../experiments/cycle_product_transfer.py) · [Word counts and height estimates](Cycle-product-band.md)

Write $2^{e_i}x_{i+1}=3x_i+1$ for successive odd states of a
positive integer cycle. Let $m,M$ be their minimum and maximum
and $s$ their least period. The following results use the same
ranges as the product obstruction.

| Height restriction | Odd period |
|---|---|
| $M\le4m$ | $2^{36}\le s\le2^{16384}$ |
| $M\le(9/2)m$ | $2^{350}\le s\le2^{16384}$ |

**Theorem.** In either range, four distinct odd states on this
one cycle satisfy each of the following specifications, with
possibly different choices in the two rows.

| $u,v\pmod{32}$ | $w\pmod{32}$ | $z\pmod{32}$ | Conclusion |
|---|---:|---:|---|
| both 27 | 11 | 19 | $uvw\equiv z\pmod{96}$ |
| both 27 or both 11 | 11 | 19 | $uvw\equiv z\pmod{192}$ |

If $M\le4m$ and $2^{458}\le s\le2^{16384}$, the conclusion
modulo 192 holds with both $u,v\equiv27\pmod{32}$ for **every**
choice of $w\equiv11$ and $z\equiv19\pmod{32}$ on the cycle.

The modulus 192 combines six forward parity bits with one
piece of backward information. In particular the parity of the
exponent entering $z$ is the sum modulo two of the parities
entering the three factors. If $T$ denotes the shortened
Collatz step and $P_0=uvw$, then $P_0$ and $z$ first drop at
step four, while each factor survives through four steps. Also

$$
T^4(P_0)-T^4(z)=\frac{9(P_0-z)}{16}\equiv0\pmod{108}
$$

for the modulus-192 match. The product need not belong to the
cycle. The conclusion does not force a drop below $m$.

## Coding the four possible lifts

Each cycle state is a unit modulo three since it has a predecessor.
For $x_i\equiv r\pmod{32}$ with $r\in\{27,11,19\}$ give it the code
$(t,b)\in\mathbb F_2^2$ defined by

$$
x_i\equiv(-1)^t\pmod3,\qquad x_i\equiv r+32b\pmod{64}.
$$

Here $t=e_{i-1}\bmod2$. Write the code as $2t+b$, with addition
by bitwise XOR. The bound $e_i\le3$ from the companion note gives
the following exact table by iterating the odd recurrence.

| $r$ | Exponents starting at $x_i$ for $b=0$ | For $b=1$ |
|---:|---|---|
| 27 | $1,2,1,1$ | $1,2,1,2$ or $1,2,1,3$ |
| 11 | $1,2,3$ | $1,2,2$ |
| 19 | $1,3,1$ | $1,3,2$ or $1,3,3$ |

Let $A,B,C$ be the sets of codes in the three rows respectively
that each occur at least $s/10^7$ times. All three sets are
nonempty by the companion theorem and division into four lifts.
We can use a code up to three times with distinct states since
$s\ge2^{36}$. Since $27^2\cdot11\equiv19\pmod{64}$ and
$11^3\equiv51\pmod{64}$, a match modulo 192 exists if

$$
0\in A+A+B+C\qquad\text{or}\qquad1\in B+B+B+C.
$$

Indeed each extra $32b$ contributes $32b$ modulo 64 when
multiplied by odd factors. The high code bit simply adds modulo
two in products modulo three. A match modulo 96 with the
original factors exists if $A+A+B+C$ contains either 0 or 1.

## A short list of simultaneous exclusions

Failure modulo 96 forces $B,C$ to have constant, opposite high
bits by taking a repeated code in $A$. It also forces the high
bit in $A$ to be constant. There are four possible choices for
these three bit constraints.

For failure of both matches modulo 192, take a repeated code in
$A$ to see that $B,C$ cannot overlap. Taking three copies of a
code in $B$ shows that no code in $C$ equals a code in $B$
plus 1. Thus $B,C$ again have constant opposite high bits.
If $A$ has constant high bit this is one of the previous four
choices. Otherwise $A+A$ contains $h\in\{2,3\}$. To prevent
a match, every $b+c$ with $b\in B,c\in C$ must equal $h+1$
in the code group. So $B,C$ are singletons and $A$ is a coset
of $\{0,h\}$, since $A+A$ must omit $h+1$. There are sixteen
choices, two for $h$, two cosets and four choices of $b$.

For each of the twenty choices forbid all the table words with
a code outside the specified sets, prepending the digit
$e_{i-1}\in\{1,2,3\}$ to read its high bit.
Such a restriction would make fewer than $12s/10^7$ occurrences
of forbidden words on the cycle. Every occurrence belongs to
at most $k+1$ windows of $k$ digits. Thus for $k\le21000$ more
than half of all windows would avoid the forbidden words.

## Verifying the count

Use $k$ least with $3^k\ge2m$ and the ideal widths $W$ from
the [companion note](Cycle-product-band.md), §§1–3.
There $k\le21000$ and distinct windows have distinct words.
For each simultaneous exclusion the checker counts avoiding
words of spread less than $W$ by the same minimum-anchored
recurrence. The automaton stores the longest suffix which is
a proper prefix of any forbidden word. A completed forbidden
suffix rejects the transition.

Write $A_j$ for the count of length $j$, let $q=128$, and
$D_j=A_q^{\lfloor j/q\rfloor} A_{j\bmod q}$. For each row
below $2m<Ks^2$ by the continued fraction estimate. For the
first row the same rational series check up to the first
denominator exceeding $2^{64}$ gives maximum coefficient 55.

| Height ratio | Odd period | $K$ | $L$ |
|---|---|---:|---:|
| $\le4$ | $2^{36}$ to $2^{64}$ | 57 | 36 |
| $\le4$ | $2^{64}$ to $2^{16384}$ | 8230 | 64 |
| $\le9/2$ | $2^{350}$ to $2^{16384}$ | 8230 | 350 |

The checker verifies $A_q^2<3^q$ and for $1\le j\le2q$ either

$$
j\le q\ \text{ and }\ 2D_j<2^L
\qquad\text{or}\qquad
4K D_j^2<3^{j-1}.
$$

The second inequality persists on adding $q$ above the first
block. Hence $D_k<s/2$, a contradiction. The largest $A_q$
among these twenty checks has bit length 80 for ratio 4 and
85 for ratio $9/2$.

## Arbitrary targets in the longer range

For $M\le4m$ repeat the count at $q=768$, $K=8230$, $L=458$
for each of the following single exclusions.

1. No $27\pmod{64}$, regardless of high code bit.
2. No $59\pmod{64}$ with high bit zero.
3. No $59\pmod{64}$ with high bit one.

The three $A_q$ have bit lengths 591, 596 and 579 respectively.
Each excluded type must occur at least $s/(2\cdot21001)$ times.
In the first type at least half of these visits have the same
high bit. Thus $|A|\ge3$, and $A+A$ is the entire four-element
group because $A$ intersects every translate of itself.
This gives the claim for arbitrary $w,z$ by taking $u,v$ with
code sum equal to the code sum of $w,z$.

Run `python3 experiments/cycle_product_transfer.py` from the
project root with assertions enabled. It imports the integer
series and convolution helpers from `cycle_product_band.py`.
The two notes together give the hypotheses and the proof.
