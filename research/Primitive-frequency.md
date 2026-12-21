# The first period that can lose every primitive frequency

21 December 2026 · [Grid argument](Three-axis-divisibility.md) · [Parity cube](E8-parity-cubes.md) · [Exact calculation](../experiments/primitive_frequency.py) · [Results](../experiments/primitive_frequency_results.json) · [Switches](Walsh-switches.md) · [Dyadic orders](Dyadic-cycles.md) · [Squaring the denominator](Squared-denominators.md)

For a positive rational cycle of least period $n$ use integer
numerators $x_t$ and their common positive odd denominator $q$ in
lowest terms. Write $y_t=x_t/q$ and $a_t=x_t\bmod2$, so that

$$
                   2y_{t+1}=3^{a_t}y_t+a_t .
$$

A primitive frequency is a primitive $n$th root $\zeta$ with
$\sum_{t=0}^{n-1}x_t\zeta^t\ne0$. By rationality either every
primitive root works or none does. A trace can have least period
$n$ without having any primitive frequency.

**Proposed classification.** The first possible loss of all primitive
frequencies is $n=120$. There are six exceptional positive rational
cycles at this period up to rotation. All have denominator
$213\,771\,625$ and rank $88$. Their shifted parity cubes visit
both kinds of two-axis masks allowed for a common center.

More generally let $p<r$ be odd primes. At period $8pr$ the
exceptional cycles are exactly the family below. Every proper divisor
of $8pr$ occurs as an active order and none of these cycles can be a
nontrivial positive integer cycle. **Necessity** uses the
[stronger global grid argument](Three-axis-divisibility.md), which
still needs independent review. The constructions, spectra, exclusion
of integer closure for the family and reproduction of its 720 words
at period 120 can be checked without that argument.

[Twelve other examples](Split-pairs.md) at period 120 have the same
rank and retain **all** primitive frequencies. Adding opposite points
detects the difference. This note classifies only the loss of primitive
frequencies.

## 1. The words and their positive cycles

Choose nonconstant bits $b$ on $\mathbb Z/p$ and $c$ on $\mathbb Z/r$.
In chronological order for $0\le u<2pr$, concatenate

$$
 (\alpha_u,1-\alpha_u,\beta_u,1-\beta_u),\qquad
 \alpha_u=(u\bmod2)\oplus b_{u\bmod p},\qquad
 \beta_u=(u\bmod2)\oplus c_{u\bmod r}.                           \tag{1}
$$

The bit symbols inside a block use block index $u$. Their positions
on the original trace are $4u$ and $4u+2$. To check primitivity
it suffices to rule out periods $n/2,n/p,n/r$. The first flips all
bits. The others shift one nonconstant bit list by a generator
and leave the other unchanged. The weight is $n/2$, so the usual
positive rational solution exists and follows the indicated bits.
For any pair of opposite bits starting with $a$,

$$
                      4y_{t+2}=3y_t+2-a .
$$

On pair boundaries all the states therefore lie strictly between
1 and 2. Indeed the two maps are strict contractions toward 1 or 2,
and both occur. This immediately excludes integer closure. The
$n/2$ distinct pair-boundary numerators lie strictly between $q$
and $2q$, so $q>n/2$.

Here are formulas requiring only the two short lists. Set
$f(u)=(-1)^{b_{u\bmod p}}$, $g(u)=(-1)^{c_{u\bmod r}}$. Let
$U,V$ be the rational periodic solutions of

$$
                 9U+16U^+=-f,\qquad 9V+16V^+=-g,             \tag{2}
$$

where $+$ denotes advance by one block. For example

$$
 U(0)=-\frac{\sum_{i=0}^{p-1}16^i9^{p-1-i}(-1)^i f(i)}
                  {16^p+9^p}.
$$

Write $Z_t=2y_t-3$. The pair map gives
$4Z_{t+2}=3Z_t+(-1)^a$. It follows from (2) and uniqueness that

$$
 Z_{4u}=(-1)^u(3U+4V),\qquad
 Z_{4u+2}=(-1)^u(-4U^++3V).                                \tag{3}
$$

Consequently the reduced denominator satisfies

$$
 q\mid\operatorname{lcm}(16^p+9^p,16^r+9^r)
      =\frac{(16^p+9^p)(16^r+9^r)}{25}.
$$

For the equality, $16/9$ has both its $p$th and $r$th powers
equal to $-1$ modulo the gcd. Its square must be 1 since $p,r$
are coprime, hence the ratio itself is $-1$. Conversely 25 divides
both numbers. The formula for $q$ uses the odd denominator of
$Z_0=2x_0/q-3$.

## 2. Every proper order survives

We prove that the rank of the rational matrix $(x_{i+j})$ is exactly

$$
                     8pr-4(p-1)(r-1).                       \tag{4}
$$

Nonconstant frequencies can be tested on $Z$ instead of $x$.
Use $z^{8pr}=1$ and put $\lambda=z^4$. Study the four subsequences
at residues $0,1,2,3$ modulo four as functions of $u$.
At either even position and with sign $\chi=(-1)^a$ for its next
step, the original update reads

$$
              Z_{t+1}=Z_t+\tfrac12-\chi(2+Z_t/2).
$$

Each function of $u$ splits uniquely into a $pr$-periodic part
and a part changing sign on adding $pr$. By (3), the two even
subsequences are entirely in the latter part. The odd subsequences
at residues 1 and 3 have $pr$-periodic parts $(1-P)/2,(1-Q)/2$,
respectively, with

$$
                 P=f(3U+4V),\qquad Q=g(-4U^++3V).           \tag{5}
$$

All sign-changing parts are sums of $(-1)^u$ times a function on
$p$ or a function on $r$. In particular order $2pr$ is absent
in each subsequence. Thus no primitive $8pr$ frequency is present.

**Orders with two-part eight.** For a function $W$ on an odd-sized
cycle write $\bar W$ for its mean. From (2),
$\bar U=-\bar f/25$ and $\bar V=-\bar g/25$.
Both means are ratios of odd integers. The expression $3\bar U+4\bar V$
cannot vanish. Also $U,V$ are nonconstant. Thus $Z_{4u}$ itself
has active orders $2,2p,2r$ in $u$, by rationality and primality.
Decimation by four must obtain those frequencies from orders
$8,8p,8r$ in the original cycle.

**Odd block orders.** Let $\lambda$ have odd order $d>1$, so
$d=p,r$ or $pr$. If the full sum at $z$ vanishes, then
$\sum_u(P(u)+z^2 Q(u))\lambda^u=0$. Write
$z^2=\epsilon\lambda^j$ where $\epsilon=\pm1$ and $2j\equiv1\bmod d$.
The rational-valued function
$P(u)+\epsilon Q(u-j)$ then has vanishing Fourier coefficients
at **every** primitive $d$th root. The following three tests rule
that out.

First, for distinct $u,v$ on the $p$ axis we have
$v_2(U(u)-U(v))\equiv1\bmod4$. Indeed $U$ has odd denominator.
At the first differing sign the right sides of (2) differ by
$\pm2$, giving valuation one for the difference in $U$ there.
Each preceding agreement adds four to the valuation. Such a
disagreement occurs because the nonconstant list has prime length.
This proves injectivity of $U$ as well. The same statements hold
for $V$.

* For $d=p$, averaging over the $r$ coordinate would give a constant
  on $p$. Take two $p$ levels with the same sign $f$. The difference
  of the averaged $P$ is $3f$ times their difference in $U$.
  The difference of the averaged translated $Q$ is $-4\bar g$ times
  a difference in $U$ at translated levels. Their valuations are
  1 and 3 modulo four. They cannot cancel.
* For $d=r$, average over $p$ and take two $r$ levels with the same
  translated $g$. The averaged $P$ difference is $4\bar f$ times
  a difference in $V$. The translated $Q$ difference is three times
  the common sign times a translated difference in $V$. Again the
  valuations differ.
* For $d=pr$, all mixed differences between $p$ and $r$ would
  vanish, since the remaining orders divide $p$ or $r$.
  Take a pair on $p$ changing $f$ and a pair on $r$ preserving
  the translated $g$. The mixed difference of translated $Q$ is
  zero. That of $P$ is $4\Delta f\,\Delta V\ne0$.

This covers all roots with these three odd block orders, including
each possible two-part $1,2,4$ of the original order.

**Orders one, two and four.** The original mean is positive.
At each even residue the mean of $Z$ is zero. At each odd residue
it is positive, since $|P|,|Q|<1$ by (3) and the interval $(1,2)$.
Thus order two occurs. The two odd means differ, giving order four.
Indeed

$$
        \bar P-\bar Q=3(\overline{fU}-\overline{gV})
                            -\tfrac8{25}\bar f\bar g.
$$

Modulo 16 in the rationals with odd denominator, $fU$ and $gV$
both equal $-1/9$ by (2). The last term has valuation exactly
three, so the displayed difference is nonzero. This completes
the list of active orders, and counting the missing primitive
roots proves (4).

## 3. Why the first exception is at 120

This direction uses the [classification of blocks on a grid](Three-axis-divisibility.md).
With at most two distinct prime factors the
[two-shift argument](Adelic-cycles.md#4-a-lower-bound-on-r-forced-by-the-actual-branches)
already forces a primitive frequency. Four prime factors require
$n\ge210$. With exactly three, take the three prime sizes as axes.
Absence of a primitive frequency means every third mixed difference
vanishes on the grid. Put $M$ equal to the product of the three
primes and $g=n/M$. Each axis must occur, and each block has constant
total odd count on the grid.

Each nonempty block needs at least two **varying** steps. One varying
step surrounded by constant steps cannot have a uniform odd count.
If all blocks are singletons, the three axes need at least six
steps within a $g$-step turn. If a pair occurs, there must be at
least two different pairs to reach all three axes, since every
label contains a common even center. So $g\ge4$ and $n\ge120$.

At $n=8pr$ we have $g=4$. Each turn must be two pair blocks of two
steps and there are no constant steps. One pair involves axes
$2,p$, the other $2,r$. In each block the signs at its two times
are opposite by uniformity. Choose the first step of the $2,p$
block as time zero. Moving forward four steps translates by a
generator in every axis. Therefore at the beginning of block $u$
the sign is $(-1)^u$ times an arbitrary nonconstant sign on
$u\bmod p$. The other block gives the corresponding sign on
$u\bmod r$. This is precisely (1).

There are $(2^p-2)(2^r-2)$ words with this alignment. The offset of
the start of the $2,p$ block modulo four is determined by the
sequence of varying labels. Each of the four offsets gives a
disjoint set of the same size. The number of cycles up to rotation is

$$
                  \frac{(2^p-2)(2^r-2)}{2pr}.               \tag{6}
$$

This gives six for $p=3,r=5$. In this case the common multiple in
Section 1 is $213\,771\,625$. All 180 aligned choices attain this
denominator. The six minimal numerators are
$117063017,118556009,121565321,121932737,124559081,125067113$.
The finite calculation checks all these words with exact integers,
recovers their start independently by (2) and (3), and verifies all
proper orders by Fourier energies. It does not range over arbitrary
words of length 120. Exhaustiveness depends on the preceding argument.

## 4. An actual visit to the parity lattice

For `100` and `10000` the initial numerator is $306560617$.
Choose offsets $60i+40j+24k$ in order `000` through `111`.
Here are the observed parities, the active Walsh index $S$ and
the additional zero for $h=111$ from the
[transition rule](E8-parity-cubes.md#3-what-survives-one-step).

| Time | Eight parities | $S$ | $h\oplus S$ |
|---:|---|---|---|
| 0 | `11000011` | `110` | `001` |
| 1 | `00111100` | `110` | `001` |
| 2 | `10100101` | `101` | `010` |
| 3 | `01011010` | `101` | `010` |

At time zero the shifted Walsh vector is

$$
 (855086500,0,0,0,40595184,-45528700,-23260125,0).
$$

The sole odd coordinate is indeed number six, counting from zero.
The script verifies the exact update and both zeros at all 120
times for this choice of levels. The rational denominator matters
in the shift of the zeroth coordinate.

```bash
python3 experiments/primitive_frequency.py > /tmp/first.json
diff -u experiments/primitive_frequency_results.json /tmp/first.json
python3 experiments/primitive_frequency.py --first 00110 --second 0101111
```

This family gives exact rank information for the
[three-site cyclic tensor](Adelic-cycles.md), whose geometric value
under the cited theorem is $\tfrac32\log_2(8pr-4(p-1)(r-1))$.
It also separates the problem of losing a primitive frequency from
the problem of finding an integer orbit. At larger values of $g$
the block structure permits longer words, and the interval
argument for complementary pairs need no longer apply.
