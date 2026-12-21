# What three bits of a cyclic trace reveal

21 December 2026 · [Two families](Split-pairs.md) · [Wire cost](Sums-of-delays.md) · [Walsh switches](Walsh-switches.md) · [Explorer](../experiments/e8_explorer.html) · [Program](../experiments/check_dyadic_cycles.py) · [Output](../experiments/dyadic_cycle_results.json) · [Squaring the denominator](Squared-denominators.md)

The first two bits see the linear recurrence of the parity word.
**At the third bit the product of two successive parities enters.**
On the two families of rational cycles from the eight-state calculation,
this can change the required order from linear in $p+r$ to linear
in $pr$. The modulus here is a power of two, independent of the reduced
denominator. The first observation applies with denominator one too.

For a periodic integral sequence $x$ of period $n$ write $\rho_h(x)$
for its minimum order of monic recurrence modulo $2^h$. Equivalently
it counts the nonzero Smith factors of $(x_{i+j})_{i,j\bmod n}$ with
valuation **strictly below** $h$. The [cyclic tensor theorem](Sums-of-delays.md#the-cyclic-case)
gives the corresponding minimum wire cost of an integral model of
$x_{i+j+k}$ modulo $2^h$ as $\tfrac32\log_2\max(1,\rho_h(x))$.

Here are the exact orders for all 18 examples of period 120, six per row.

| Pairs in each four-step block | $2$ | $4$ | $8$ | $16$ | $32$ | $64$ | $128$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Both split | 29 | 29 | 61 | 87 | 87 | 87 | 88 |
| Common on three levels | 31 | 31 | 63 | 71 | 71 | 87 | 88 |
| Common on five levels | 31 | 31 | 63 | 79 | 79 | 87 | 88 |

The [explorer](../experiments/e8_explorer.html) calculates the orders
from the integer matrix. In the modulus selector choose prime 2.
The proof below derives **all depths** on an infinite class of examples.
It is a paper argument. It is independent of the proposed classification
of all cycles with missing interactions.

## 1. The first nonlinear term on any cycle

Write $S$ for forward shift, $a_i=x_i\bmod2$ and
$2x_{i+1}=3^{a_i}x_i+qa_i$ with $q$ odd. Products of two streams
below are entrywise. On either branch,

$$
              3(2S-1)x=qa+4a(Sx).
$$

Thus modulo eight the right side is $q(a+4a(Sa))$. Since
$3(2S-1)$ has a polynomial inverse at every finite dyadic precision
by the geometric sum, applying it preserves the cyclic shift module.
Multiplication by $q$ also preserves it. We get

$$
 \rho_h(x)=\rho_h(a)\quad(h=1,2),\qquad
 \rho_3(x)=\rho_3(a+4a(Sa)).                                \tag{1}
$$

There is no general equality $\rho_1(a)=\rho_2(a)$. An example
below has values 25 and 37. The point of (1) is that the state and
the parity word have the same order **at the same precision**
through two bits.

## 2. A formula for all powers of two

Let $p,r$ be distinct odd primes and $b,c$ nonconstant bit lists of
lengths $p,r$. Put $f_u=(-1)^{b_u}$ and $g_u=(-1)^{c_u}$, with
periodic indexing. Fix $\eta=-1$ for [two split pairs](Primitive-frequency.md)
and $\eta=1$ for [one common pair](Split-pairs.md). At block $u$ take
the bits

$$
    (a,1-a,d,1-d),\quad (-1)^a=\eta^u f_u,\quad
    (-1)^d=(-1)^u g_u,\quad 0\le u<2pr .
$$

The positive rational cycle has length $n=8pr$. We work on its
numerator sequence $x$. Its denominator $q$ is odd.

Assume the shifts of $b$ over $\mathbb F_2$, after removing the
constant component, span the full $(p-1)$-dimensional zero-sum
space. Make the corresponding assumption for $c$. Equivalently
$\sum b_i X^i$ is nonzero at every nontrivial $p$th root in
$\overline{\mathbb F}_2$, and similarly for $c$. A list with just
one 1 always works. At lengths 3 and 5 every nonconstant list works,
since the nontrivial roots form one squaring orbit in each case.

**Theorem.** The valuations of the nonzero Smith factors of the cyclic
matrix are given by the following table. The notation $j^{[k]}$ means
$k$ occurrences of the valuation $j$. Each row is **per character**
of the indicated odd order. Count entries less than $h$ to get
$\rho_h(x)$.

| Odd order | Characters | Both split | Common on $p$ |
|---|---:|---|---|
| $1$ | $1$ | $0^{[5]},3^{[2]},6$ | $0^{[7]},6$ |
| $p$ | $p-1$ | $0^{[4]},3^{[4]}$ | $0^{[4]},3^{[4]}$ |
| $r$ | $r-1$ | $0^{[4]},3^{[4]}$ | $0^{[4]},5^{[4]}$ |
| $pr$ | $(p-1)(r-1)$ | $2^{[4]}$ | $2^{[4]}$ |

In particular the first two orders are $4(p+r)-3$ or $4(p+r)-1$.
At the third bit they become **$4pr+1$ or $4pr+3$**. All
$4(pr+p+r-1)$ rational dimensions are visible at seven bits.
The last row admits an exact formula even without the binary
span hypothesis. See Section 5.

## 3. Splitting off the odd characters

Work over the integers $\mathcal O$ of a finite unramified extension
of $\mathbb Q_2$ containing all $pr$-th roots of unity. These exist
by lifting the simple roots in a finite residue field. The uniformizer
is still two. Extending scalars preserves the Smith valuations.
Identify time with its residues modulo $8$ and $pr$. Reversing the
column index turns the cyclic matrix into multiplication in the group
ring. Fourier transformation on the odd part is integrally invertible
because $pr$ is odd. **Keep the eight positions together.** For an
odd character $\lambda^{pr}=1$, the resulting operator, up to a unit,
is multiplication in

$$
 \mathcal A=\mathcal O[T]/(T^8-1),\qquad
 V(T)=\frac1{pr}\sum_{t=0}^{8pr-1}(x_t/q)\lambda^{-t}T^t .
$$

The common unit factors $q,pr$ do not affect valuations. Put
$\lambda^4=\alpha\beta$ with $\alpha^p=\beta^r=1$, and
$w=\lambda^{-1}T$. A hat denotes the average with character
$\alpha^{-u}$ on the $p$ axis, $\beta^{-u}$ on the $r$ axis,
or their product on both. Bars denote ordinary averages.

### The two folded polynomials

Let $16\eta F^+-9F=f$ and $-16G^+-9G=g$ with periods $p,r$,
respectively, and $+$ denoting advance by one block. Put
$\theta=\eta^u$, $\delta=(-1)^u$. The [two-step formula](Primitive-frequency.md#1-the-words-and-their-positive-cycles)
gives the following four profiles for $Z_t=2x_t/q-3$.

$$
 \begin{aligned}
 Z_{4u}   &=3\theta F+4\delta G,\\
 Z_{4u+1} &=Z_{4u}+1/2-2\theta f-3fF/2-2\theta\delta fG,\\
 Z_{4u+2} &=4\eta\theta F^++3\delta G,\\
 Z_{4u+3} &=Z_{4u+2}+1/2-2\delta g-3gG/2-2\eta\theta\delta gF^+ .
 \end{aligned}                                               \tag{2}
$$

For $V=V_0+T^4 V_1$ with degrees of $V_0,V_1$ below four, set
$V_+=V_0+V_1$ and $V_-=V_0-V_1$. To get the coefficient of $w^j$
in $V_+$, take the part of $Z_{4u+j}+3$ in (2)
unchanged by $u\mapsto u+pr$, then apply the odd character average. For $V_-$ use the part changing sign,
stripping off $\delta$ before averaging. This follows by pairing
$u$ with $u+pr$ in $V$ and using $T^4=\pm1$ in the two reductions.
There is no division by two left in this rule.

A polynomial in $\mathcal A$ is a unit exactly when its value at
$T=1$ is odd, since the residue algebra is
$k[T]/(T+1)^8$, $k=\mathcal O/(2)$.

**Computation for a single odd axis.** Suppose the coefficientwise
valuations of $V_+,V_-$ are $a,b$ (the minimum among coefficients),
one equal to 1 and the other larger. Suppose both become units of
$\mathcal A$ after division by these powers of two. Then the Smith
valuations are $0^{[4]},(a+b)^{[4]}$. Indeed, modulo two,
$V_0=V_1$ is a unit because exactly one of $V_\pm/2$ survives.
Thus $V$ and $V_0-T^4V_1$ each have rank four modulo two. Their
product is $V_+ V_-$, a unit times $2^{a+b}$. Taking the inverse
over the fraction field therefore reverses the valuations and
subtracts them from $a+b$ for the second factor. This proves the claim.

### Nontrivial characters

We record the computations to make the small powers of two
in the table checkable. For a nontrivial $p$ character put
$B=\widehat b\bmod2$, and similarly $D=\widehat c\bmod2$ on $r$.
Both are nonzero when used. In the residue expressions let
$z=\lambda^{-1}\bmod2$, and omit reduction signs on $\alpha,\beta$.
We have

$$
 \widehat f=-2\widehat b,\qquad
 \widehat F=\widehat f/(16\eta\alpha-9),\qquad
 \widehat{F^+}=\alpha\widehat F.
$$

Use $-16\beta-9$ for $G$. At a nontrivial $p$ character,
$\widehat{fF}$ is divisible by $32$ with
$\widehat{fF}/32\equiv(1+\alpha)B\bmod2$.
Indeed $fF=-1/9+(16\eta/9)fF^+$, and
$fF^+\equiv-ff^+/9\bmod16$. Expand $f=1-2b$.
The corresponding formula holds for $gG$.

For each single-axis row, the following entries give the exponent
of two to remove and the value at $T=1$ modulo two afterwards,
respectively. They follow by retaining in (2) only the indicated
nonconstant component and averaging out the other axis.

| Character and family | $V_+$ | $V_-$ |
|---|---|---|
| $p$, both split | $2,\ z(1+z^2\alpha)B$ | $1,\ (1+z)B$ |
| $r$, both split | $2,\ z(1+z^2)D$ | $1,\ z^2(1+z)D$ |
| $p$, common on $p$ | $1,\ (1+z)B$ | $2,\ z(1+z^2\alpha)B$ |
| $r$, common on $p$ | $4,\ z^3(1+\beta)D$ | $1,\ z^2(1+z)D$ |

For instance the last $V_+$ has only the term
$-3w^3\widehat{gG}/2$. In the first row $V_+$ has the leading
terms $-2w\widehat f\,\bar G+2w^3\bar g\,\alpha\widehat F$.
All displayed residues are nonzero, using $\alpha=\lambda^4$
on the $p$ axis and the odd orders. This proves the $p,r$ rows.

When both characters are nontrivial, only the two terms with factor
$\theta\delta$ survive. Thus in $\mathcal A$,

$$
 V=-(1-\eta T^4)\widehat f\,\widehat g\,w
   \left(\frac{1}{-16\beta-9}
          +\frac{\eta w^2\alpha}{16\eta\alpha-9}\right).     \tag{3}
$$

The parenthesis is a unit since $1+z^2\alpha\ne0$ in the residue
field, by looking at the $r$ component. The map $1-\eta T^4$
has four unit factors and rank four. This proves the $pr$ row.

## 4. The eight-position component at the trivial odd character

Now $\lambda=1$. All averages are rational with odd denominator.
There is no span assumption in this part. Write $L=\overline{fF}$,
$M=\overline{gG}$. We have

$$
 \bar F=\bar f/(16\eta-9),\quad \bar G=-\bar g/25,\qquad
 L\equiv M\equiv-1/9\bmod16,\quad L+M\equiv-2/9\bmod32.
$$

The first two means are odd. The last congruence follows because
both deviations from $-1/9$ are 16 times odd elements, by (2)
and the defining recurrences for $F,G$.

Modulo two, $V$ is the projection of the parity sequence. The
operator $T^4+1$ adds opposite positions. With both pairs split
it gives the all-ones sequence, so $V$ has rank five, since
$T^4+1=(T+1)^4$ and the all-ones polynomial is $(T+1)^7$.
With one common pair it gives $00110011$ in slot order, a polynomial
divisible by $(T+1)^5$ and no higher power. Thus $V$ has rank
seven in this case.

Here are the valuations at the eighth roots, normalized by
$v_2(2)=1$ and counted per root.

| Family | $1$ | $-1$ | $\pm i$ | Primitive eighth roots |
|---|---:|---:|---:|---:|
| Both split | 3 | 2 | 2 | $3/4$ |
| Common on $p$ | 3 | 1 | $1/2$ | $1/4$ |

To verify them, take the folded polynomials from (2). When both
pairs split, the coefficients of $V_+$ in ascending order are

$$
 3,\quad 7/2-3L/2-2\bar f\bar G,\quad
 3,\quad 7/2-3M/2+2\bar g\bar F.
$$

The two products of means are equal and odd. The odd-position
coefficients have sum $22/3$ modulo 16 and difference of valuation
two. When the first pair is common, the coefficients of $V_+$ are

$$
 3+3\bar F,\quad 7/2+3\bar F-2\bar f-3L/2,\quad
 3+4\bar F,\quad 7/2+4\bar F-3M/2 .
$$

Here $14\bar F=2\bar f$. In particular the value at 1 in both
families is $40/3$ modulo 16. In the common case the real and
imaginary coefficients at $i$ are both odd, giving valuation
$1/2$ by taking the norm. For a primitive eighth root $\zeta$,
$1+\zeta$ has valuation $1/4$. Modulo two the two $V_-$
polynomials are respectively $(1+T)^3$ and $T^2(1+T)$.
Evaluation at $\zeta$ gives the last column since both indicated
valuations are below one.

The valuations sum to 12 and 6, respectively, so these are the
determinant valuations. The second case has seven unit factors
and is finished. For the first, the largest Smith valuation is
six. Indeed every coefficient of $V^{-1}$ in the group algebra
over $\mathbb Q_2$ is an inverse Fourier sum divided by eight.
The term at $1$ has uniquely lowest valuation $-3$ before that
division. Thus the smallest power of two clearing the inverse is
$2^6$.

To determine the other two valuations, put
$H=(T-1)(1+T^4)$. The coefficients of $V_+$ are all 3 modulo
four, by the first list above. Write
$V_+=3(1+T+T^2+T^3)+4Q$. Then $HV=4HQ$ in $\mathcal A$.
Modulo two, the ideal generated by $V$ is $(T+1)^3$ by its
rank five. It contains $HQ$, since $H$ reduces to $(T+1)^5$.
So $HQ\equiv PV\bmod2$ with $\deg P<5$, by reducing $P$
modulo the degree-five annihilator. Hence $(H-4P)V=0\bmod8$,
a monic relation of degree five. Exactly five factors survive
modulo eight. The two remaining positive valuations have sum
six and are each at least three, finishing the first row.

## 5. An estimate without the binary span assumption

Even when some characters disappear from the lists modulo two,
(3) determines all the mixed valuations. Write
$\ell_b(\alpha)=v_2(\widehat b)$, $\ell_c(\beta)=v_2(\widehat c)$
for nontrivial roots. These are finite, since the character
sums of a nonconstant rational list of prime length cannot
vanish in characteristic zero. Each mixed character supplies
four copies of

$$
                       2+\ell_b(\alpha)+\ell_c(\beta).         \tag{4}
$$

Let $k$ be the number of ones in $b$. The product of
$\sum b_j\alpha^{-j}$ over all nontrivial $p$th roots is a
nonzero integer. Its valuation is the sum of the $\ell_b$, since
$p$ is odd. Over the complex numbers the sum of the squared
absolute values over the same roots is $pk-k^2$. Bounding the
product by the quadratic mean gives

$$
 \frac{\sum_{\alpha\ne1}\ell_b(\alpha)}{p-1}
        \le L_b:=\tfrac12\log_2\left(\frac{k(p-k)}{p-1}\right).
$$

Define $L_c$ with $r$ in the same way. In particular, for $h>2$

$$
 \rho_h(x)\ge 4(p-1)(r-1)
      \left(1-\frac{L_b+L_c}{h-2}\right).                    \tag{5}
$$

Indeed each missing mixed character has
$\ell_b+\ell_c\ge h-2$. There is no independence assumption
on the observed states. For $h\ge2+\lceil\log_2(pr)\rceil$ at
least half the mixed contribution survives. Thus even **arbitrary**
nonconstant input strings of these prime lengths force aggregate
cost $\tfrac32\log_2 n-O(1)$ at logarithmic precision.
The exact formula at depth three uses the stronger span hypothesis.

## 6. Checks and scope

```bash
python3 experiments/check_dyadic_cycles.py | diff -u experiments/dyadic_cycle_results.json -
```

The program checks (1) on 1,578 marked primitive words of lengths
two through ten giving positive cycles. It calculates the layers
directly from the shift matrices, including all eighteen period-120
examples, the eight-position projections, and further examples at
periods 168, 264 and 280. With both pairs split and input lists
`100` and `1101000` the seven-point list has binary span
three after centering. The first seven orders are then
$25,37,61,107,119,119,120$. This tests the role of the span
hypothesis. For comparison, lists `100` and `1000000` give
$37,37,85,119,119,119,120$.

These families lie outside the integral cycles by the two-step
interval argument. They provide examples of what a simultaneous
approximation must control. Equation (1) is available on a
hypothetical integer cycle. The short-list description, and thus
the complete Smith table, are special to the displayed words.
