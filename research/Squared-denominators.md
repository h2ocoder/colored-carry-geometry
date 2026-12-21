# What survives when the denominator is squared?

21 December 2026 · [Sums of delays](Sums-of-delays.md) · [Short sums](Block-sums.md) · [Both families](Split-pairs.md) · [At two](Dyadic-cycles.md) · [Checks](../experiments/check_block_sums.py) · [Output](../experiments/block_sum_results.json)

At period 120 the shortest recurrence of the numerator trace has
order 30 or 32 modulo its reduced denominator $q$, and order 88
modulo $q^2$. Here is an unconditional bound on that change for
**arbitrary nonconstant input lists of distinct odd prime lengths**.
In particular the increase in tensor cost persists as both lengths
grow. We do not need the classification of all missing frequencies.

Let $p,r$ be the two prime lengths, $n=8pr$. Write $x_i/q$ for the
corresponding rational orbit, $x$ the integer numerator trace, and
$\rho_M(x)$ for the shortest monic recurrence order modulo $M$.
Equivalently this is the largest Smith count across prime powers
exactly dividing $M$, with [minimum wire cost](Sums-of-delays.md#the-cyclic-case)
$\tfrac32\log_2\max(1,\rho_M)$ on the three-time tensor $x_{i+j+k}$.

**Result.** Uniformly over both families as $pr\to\infty$,

$$
 \begin{aligned}
 q &\ \gg\ (pr)^{15},\\
 (29/30-o(1))\,4(p+r-2)
     &\ \le\ \rho_q(x)\ \le\ 4(p+r),\\
 (29/30-o(1))\,4(p-1)(r-1)
     &\ \le\ \rho_{q^2}(x)\ \le\ 4(pr+p+r-1).
 \end{aligned}                                              \tag{1}
$$

The first upper bound is $4(p+r)-2$ when both pairs split.
In particular the cost at $q^2$ minus the cost at $q$ is

$$
                \tfrac32\log_2\!\frac{pr}{p+r}+O(1).
$$

The logarithmic growth requires both primes to grow. The constant
in the denominator estimate can be very small. We give finite bounds
below. No binary span hypothesis is needed. We make no general
assertion of exact recovery at $q^2$.

## 1. Getting a large denominator from short signed sums

Let $b,c$ be the two bit lists, $f_i=1-2b_i$, $g_i=1-2c_i$.
Use $\eta=-1$ for [two split pairs](Primitive-frequency.md) and
$\eta=1$ for [one common pair](Split-pairs.md). In block $u$ the
four bits are $a,1-a,d,1-d$ with signs
$(-1)^a=\eta^u f_u$, $(-1)^d=(-1)^u g_u$. Write
$\theta=\eta^u,\ \delta=(-1)^u$. Subscripts on the lists are
understood cyclically. Define the periodic rational streams
of periods $p,r$ by

$$
          16\eta F^+-9F=f,\qquad -16G^+-9G=g,
$$

where $+$ denotes the next entry. With $Z_t=2x_t/q-3$, the
[two-step formulas](Dyadic-cycles.md#the-two-folded-polynomials)
give $Z_{4u}=3\theta F_u+4\delta G_u$.

Let $D_f$ be the least common denominator of the differences
$F_i-F_0$, and $D_g$ the analogue for $G$.
For $a=16\eta$, iteration gives

$$
 F_i=\frac{\sum_{j=0}^{p-1} a^j9^{p-1-j} f_{i+j}}
               {a^p-9^p},\qquad
 D_f\mid \frac{a^p-9^p}{a-9}.                               \tag{2}
$$

Indeed every numerator difference is divisible by $a-9$ since the
sum of the sign differences is zero. Both denominators are prime
to six. They divide $q$ individually. Vary $u$ on the $p$ axis
keeping its parity and its $r$ residue fixed. Subtract in the
formula for $Z_{4u}$. This gives $3q(F_i-F_j)\in\mathbb Z$,
and likewise $4q(G_i-G_j)\in\mathbb Z$ on the other axis.

In fact $D_f D_g\mid q$. When $\eta=1$ any common odd divisor
of $16^p-9^p$ and $16^r+9^r$ would force the $pr$-th power of
$16/9$ to be both 1 and $-1$. For $\eta=-1$ the gcd of the two
unshortened denominators is exactly 25. The ratio $16/9$ has
square one and odd powers $p,r$ equal to $-1$ modulo the gcd,
so it equals $-1$ there. Conversely 25 divides both expressions.
Dividing each by 25 in (2) gives coprime quotients.

Now $|F_i|\le1/7$ by taking the maximum absolute value in the
recurrence. Also $F_i$ has odd denominator and is odd modulo two.
Thus we have integers

$$
             V_i=D_f(F_i-F_0)/2,\qquad
             \max V_i-\min V_i\le D_f/7 .
$$

They obey $16 V_{i+1}=9\eta V_i-\eta D_f b_i+d_0$ with a common
integer $d_0$. The shifts of $b$ are independent over the rationals.
Its mean is nonzero and a nonconstant list of prime length cannot
vanish at a nontrivial $p$th root, by irreducibility. The [packing
lemma](Block-sums.md#1-the-integer-packing-lemma) applies with
$K=15$ and digit span one. Therefore, with the count in
[formula (4)](Block-sums.md#signed-coefficients),

$$
 D_f\ \ge\ \left\lceil \frac{7(H_p(15)-1)}{15}\right\rceil,
 \qquad D_g\ \ge\
 \left\lceil \frac{7(H_r(15)-1)}{15}\right\rceil.             \tag{3}
$$

For $p\ge15$ the lists using eight distinct positive and seven
distinct negative unit coefficients alone give
$\binom p8\binom{p-8}7$ choices. Thus $D_f\gg p^{15}$
with an absolute constant, including the finitely many smaller
primes by (3). Multiplying gives the first bound of (1).

| Length | Signed lists of mass one | Lower bound on $D_f$ |
|---:|---:|---:|
| 3 | 192 | 90 |
| 5 | 12,080 | 5,637 |
| 7 | 353,248 | 164,849 |
| 11 | 70,564,912 | 32,930,292 |

**The cutoff can be sharp.** With $b=100$ and $\eta=-1$, we
have $D_f=193$ and $V=(0,7,-9)$. Nonnegative sums of 15 terms
distinguish all lists of multiplicities. At 16 we have
$16 V_0=9V_1+7V_2$.

## 2. From a small matrix to a bound at every prime

For an integral matrix $H$ of rational rank $d>0$ with entries
of absolute value at most $C$, let $\rho_{\ell,h}$ count its
Smith factors of valuation less than $h$ at the prime $\ell$.
Let $\rho_M$ be the largest such count over $\ell^h\parallel M$.
For any nonzero $d$-rowed minor $D$,

$$
       M^{d-\rho_M(H)}\mid D,\qquad
       \rho_M(H)\ge d-\left\lfloor
            \frac{d\log(C\sqrt d)}{\log M}\right\rfloor.      \tag{4}
$$

Indeed the product of the $d$ nonzero Smith factors divides $D$.
At least $d-\rho_M(H)$ of them vanish at every exact prime power
of $M$. Apply Hadamard's inequality. The same base is used in
both logarithms.

Row and column operations, including rectangular restrictions,
cannot increase any of these counts. Over $\mathbb Z/\ell^h$
the count is the minimum number of generators of the image.
A quotient needs no more generators, and the same holds for
a submodule by looking at elements killed by $\ell$. The Smith
description proves the assertion about generators and that the
dimension of the elements killed by $\ell$ is the same number.

Write $X=(x_{i+j})_{i,j\bmod n}$. We construct two integer
matrices to which (4) applies. The matrices have small entries
independent of the large numerator values.

## 3. The first modulus separates the two lists

Modulo $q$ the numerator recurrence is homogeneous. Put
$B=3/4$, $A=B^2$ in $\mathbb Z/q$. As in the
[upper construction](Sums-of-delays.md#3-a-genuine-saving-and-its-disappearance),
the four values from block $u$ are

$$
      x_0 A^u(1,\ 1-\theta f_u/2,\ B,\ B(1-\delta g_u/2)).
$$

Group row and column indices as $4u+i,4v+j$ with $i,j<4$.
Divide the corresponding entry of $X$ by $x_0 A^{u+v}$ using
row and column units. We have $A^{2pr}=1$ modulo $q$ by closing
the homogeneous recurrence and $\gcd(x_0,q)=1$. Thus in slot
$i+j\bmod 4$ the remaining factor is $A^t$ times the corresponding
parenthesis, evaluated at block $u+v+t$, $t=\lfloor(i+j)/4\rfloor$.

Choose even block shifts $P_0,Q_0$ with residues $(1,0)$ and
$(0,1)$ on $(p,r)$. They exist by the Chinese remainder theorem.
Let $P,Q$ advance the row block by these amounts. Write
$\Delta b_i=b_{i+1}-b_i$, and likewise for $c$.
Stack the two row differences $P-1$ and $Q-1$ of the scaled
matrix. In each of the four row slots $i$ of the first copy,
the only surviving column slot satisfies $i+j=1\bmod 4$.
For the second copy it satisfies $i+j=3\bmod 4$. Remove the
unit $A^t$ or $A^tB$ on that row. The entries in the surviving
slots have the following integer lifts:

$$
       \eta^{u+v+t}\Delta b_{u+v+t},\qquad
       (-1)^{u+v+t}\Delta c_{u+v+t}.
$$

Call this rectangular matrix $H_1$. Its entries have absolute
value at most one. Its rational rank is

$$
                        d_1=4(p+r-2).
$$

Indeed, in each column slot the first row space consists of a
parity sign times the zero-sum functions on the $p$ axis.
All nonconstant characters occur by primality. The second uses
the $r$ axis instead. Their intersection is zero since one may
vary either residue with the other residue and the parity fixed.
The four slots have disjoint supports. This argument computes
rank over the rationals **after** choosing a small lift. It does
not assume semisimplicity modulo the denominator.

Since $H_1\bmod q$ is obtained by local operations on $X\bmod q$,
(4) gives

$$
             \rho_q(x)\ge d_1-
             \left\lfloor\frac{d_1\log\sqrt{d_1}}{\log q}
             \right\rfloor .                                \tag{5}
$$

## 4. The next modulus sees products of the lists

Now keep $X$ unscaled. On the trace itself let $P,Q$ denote
the shifts by $4P_0,4Q_0$ time steps. Form

$$
 y=\frac1{4q}(16\eta P-9)(-16Q-9)(P-1)(Q-1)x .
$$

The result is integral. To see why, the only mixed terms in
$x/q$ from the [four profiles](Dyadic-cycles.md#the-two-folded-polynomials)
are $-\theta\delta fG$ in slot 1 and
$-\eta\theta\delta g F^+$ in slot 3. The other terms disappear
under $(P-1)(Q-1)$. Apply the defining equations for $F,G$.
Thus at each block $u$, $y$ has zero entries in the even positions
and the following two odd positions:

$$
 \begin{aligned}
 y_{4u+1}&=-(-\eta)^u (16\eta\,\Delta b^+-9\Delta b)\Delta c,\\
 y_{4u+3}&=-\eta(-\eta)^u \Delta b^+(-16\Delta c^+-9\Delta c).
 \end{aligned}
$$

In particular $|y_t|\le25$. The rank of its cyclic matrix $H_2$
is exactly

$$
                        d_2=4(p-1)(r-1).
$$

For a nontrivial $p$th root $\alpha$ and a nontrivial $r$th root
$\beta$, the corresponding Fourier coefficients of both list
differences are nonzero. In the two odd slots the block character
$(-\eta\alpha\beta)^u$ therefore appears with magnitudes in the
ratio $|16\eta\alpha-9|:|{-16}\beta-9|$. These magnitudes differ.
Equality would give the same real part for $\eta\alpha$ and
$-\beta$, forcing equality or complex conjugacy of the two points
on the unit circle, impossible by their orders. Thus the two
coefficients cannot cancel at any of the four time characters
above that block character. There are no other block characters.
This counts the claimed rational rank.

For every $\ell^h\parallel q$ and integer $j\ge2$, applying the
row operator to $X$ gives $4qH_2$. Since $q$ is odd, this adds
exactly $h$ to each nonzero Smith valuation of $H_2$ at $\ell$.
Consequently

$$
 \rho_{q^j}(x)\ \ge\ \rho_{q^{j-1}}(H_2)\ \ge\
 d_2-\left\lfloor\frac{d_2\log(25\sqrt{d_2})}{(j-1)\log q}
             \right\rfloor .                                \tag{6}
$$

Taking $j=2$ in (6) and using $\log q\ge 15\log(pr)-O(1)$
in both (5) and (6) gives the lower bounds in (1).
The upper bounds follow from the [two recurrences and rational
ranks](Split-pairs.md#3-what-the-wire-cost-distinguishes).
One can also test fixed precision independent of $q$ via
[powers of two](Dyadic-cycles.md).

## 5. Reproduction and scope

```bash
python3 experiments/check_block_sums.py | diff -u experiments/block_sum_results.json -
```

The program checks the signed count on all nonconstant lists of
lengths 3 and 5 up to rotation and complementation, including
the failure at 16. It checks (3) also on lengths 7 and 11.
The local operations, integrality, small height, mixed rank and
prime-power counts are checked on twelve examples at periods
120, 168, 264 and 280. Some of the period-168 inputs fail the
binary span hypothesis of the dyadic formula. The script uses
integer powers to compute the floor terms in (5) and (6).

For example the two split lists `100` and `1101000` at period
168 give $q=52\,731\,156\,025$. Inequalities (5) and (6)
give 30 and 38. The measured orders are 38 and 120, with 48
on the mixed projection modulo $q$. All twelve examples regain
their rational order modulo $q^2$. The general lower bound
only counts a fraction of that order.

The [packing lemma](../lean/ColoredCarry/BlockSums.lean) is in
Lean. Its application here and the matrix bounds are written proofs.
For the integer Collatz problem $q=1$, so neither modulus in (1)
supplies a nontrivial test. These results quantify how much the
rational examples rely on their denominator. The
[integer carry-span bound](Block-sums.md#the-improved-bounds-for-integer-cycles)
uses the packing lemma directly on block boundaries.
