# Closing a family of first drops at one destination

[Exact checks](../experiments/drop_return_cost.py) ·
[Finite construction](Drop-common-landing.md) ·
[Excursion counting](Cycle-excursion-cost.md)

A finite stretch can realize any common divisor of its drop
distances if we choose the stretch suitably. What changes when
the orbit has to come back?

* Fix the stretch, the total period counts and a common divisor
  $M$. The entire rest of the orbit has to hit **one residue
  modulo $M(2^N-3^S)$**. The prime powers in the two factors add
  their exponents even when the factors overlap.
* Repeating a block forces the starting value high. The return
  must climb from the cycle minimum to that starting value.
  For instance, at the test pair
  $(S,N)=(72057431991,114208327604)$ with minimum at least
  $2^{71}$, **a stretch of the form below with $K\ge64$ cannot
  contain even 5% of the odd inputs**.

The first assertion is an exact arithmetic test. The second
excludes a family of stretches without specifying any bits of
the return. Both allow the rest of the orbit to reach arbitrary
heights. Neither excludes all cycles.

## 1. The unknown part of a period

Use one bit per halving, with 1 standing for $(3x+1)/2$ and
0 for $x/2$. Write $\alpha=\log_2 3$ and $\beta=\alpha-1$.
Use the [common destination construction](Drop-common-landing.md#2-the-word-construction-and-its-cuts)
$$
      P^{K-1}Q0,\qquad K\ge2,\qquad
      n=\lfloor d\alpha\rfloor,\qquad 0<h=d\alpha-n<1/K.
$$
Each block $P,Q$ has $d$ ones in $n$ bits, and the height
(number of ones times $\alpha$, less the bit length) of each
nonempty proper prefix exceeds $h$. The starts of the blocks
are odd. Their values $x_0,\ldots,x_{K-1}$ increase strictly.
Write $y$ for the output of the final 0, possibly even.
We require $y<x_0$. All $K$ starts then have their first
strict drop at $y$, by the positive proper prefix heights
measured from each start. We allow other starts to land there too.

Write $U=2^n$, $V=3^d$, $E=V-U$, $D=2U-V$ and
$$
 P(x)=\frac{Vx+C}{U},\qquad Q0(x)=\frac{Vx+F}{2U},
 \qquad H=DC+EF,\qquad b=2UE,\qquad c=V^{K-1}D .
$$
All these constants are positive. Let $g=x_{K-1}-y$.
The [finite gcd calculation](Drop-common-landing.md#3-the-gcd-on-a-fixed-word)
gives an integer $z>0$ with
$$
 E x_i=U^{K-1-i}V^i z-C,\qquad
 cz-bg=H,\qquad \gcd_i(x_i-y)=\gcd(z,g).                         \tag{1}
$$
Indeed the successive differences are $U^{K-2-i}V^i z$,
by subtracting two copies of the $P$ equation and using
$\gcd(U,V)=1$. The first and last differences give (1)
together with the $Q0$ equation.

Consider a positive integer cycle of least period with $S$
odd inputs and $N$ halvings. The first drop from $x_0$ occurs
strictly before a full period has elapsed. Let $R$ be the
rest of the period, beginning at $y$ and ending at $x_0$.
Its affine map is $(V_R y+C_R)/U_R$ with
$$
 r=S-Kd,\quad \nu=N-Kn-1,\quad V_R=3^r,\quad U_R=2^\nu,\quad
 T=2^N-3^S=2U^K U_R-V^K V_R>0.
$$
Positivity of $T$ follows by multiplying the odd step equations.
The return contains the cycle minimum since every input before
$y$ in the stretch is at least $x_0>y$. In particular $r\ge1$.

## 2. One residue for the whole return

Fix a desired common divisor $M\mid H$. A divisor outside this
list is impossible by (1). Since $\gcd(b,c)=1$, choose the
least positive $j_*$ with
$$
 c j_*\equiv H/M\pmod b .
$$
Define
$$
 z_*=M j_*,\quad g_*=\frac{c z_*-H}{b},\qquad
 X_*=\frac{U^{K-1}z_*-C}{E},\qquad
 Y_*=\frac{V^{K-1}z_*-C}{E}-g_*,\qquad
 A_*=U_R X_*-V_R Y_*.
$$
These are integers. Reducing $c z_*\equiv H\bmod b$ modulo
$E$ and cancelling $D$ gives $V^{K-1}z_*\equiv C\bmod E$,
and $V\equiv U\bmod E$.

**Return test.** For a proposed $R$ of the specified counts
with $T>0$, an integer closing of the bits with all $K$
distances divisible by $M$ is equivalent to
$$
                 \boxed{C_R\equiv A_*\pmod{MT}.}                \tag{2}
$$
To require the indicated first drops, check $y<x_0$ as well.
To require a least period, exclude repetitions of a shorter word.
For **exact** gcd $M$, the arithmetic condition refines to
$\varphi(H/M)$ residue classes modulo $HT$, with $\varphi$
Euler's totient.

**Proof.** In (1), $M\mid z,g$ holds precisely on the progression
$$
 z=z_*+Mb t,\quad g=g_*+Mc t,\quad
 x_0=X_*+2U^K M t,\quad y=Y_*+V^K M t,\quad t\in\mathbb Z .
$$
The closing equation becomes $C_R=A_*+MTt$. Conversely, if
(2) holds, its integer quotient $t$ gives these values and
the intervening integral block starts by (1). A word of $k$
bits has integral affine output on exactly one input residue
modulo $2^k$, since its numerator slope is odd. This is its
parity class, so the intermediate bits really occur. The
resulting closed path is positive since its initial value is
the positive full-word offset divided by $T$. Consequently
$z>0$, so $t\ge0$ by the choice of $j_*$.

For exactness, choose integers $u,v$ with $ub+vc=1$. The matrix
with rows $(u,v),(c,-b)$ has determinant $-1$, so
$$
 \gcd(z,g)/M
   =\gcd\big((u z_*+v g_*)/M+t,\ H/M\big).
$$
Thus exactly $\varphi(H/M)$ choices of $t$ modulo $H/M$ pass
the exactness test. This counts arithmetic classes and makes
no claim that a given class contains an attainable offset. $\square$

A useful equivalent identity on any closing is
$$
 T z=V_R H+2U\big(C(U_R-V_R)+E C_R\big).                          \tag{3}
$$
Substitute $2UE y=V^K z-VC+EF$ and $E x_0=U^{K-1}z-C$
in the return equation. Formula (2) avoids dividing by $2UE$
in a residue ring where it might have no inverse.

### A prime shared by the two moduli

Take $K=3$, $P=11011101010$, $Q=11111100010$, $M=506$ from
[the finite example](Drop-common-landing.md#1-an-example-with-the-primes-11-and-23).
Here $H=6989884$, $j_*=449230$ and
$$
 X_*=6859056374619,\qquad Y_*=4176292121285 .
$$
So that example already starts at the smallest possible positive
lift with all three distances divisible by 506.

As a small test, try $R=1111110100001011$. This gives
$S=31$, $N=50$, $C_R=176105$, $A_*=202909245097272819$.
The residue test passes modulo 506. But $23$ divides both
506 and $T$, and
$$
 T\equiv115\pmod{529},\qquad
 C_R-A_*\equiv23\pmod{529}.
$$
So the proposed closing fails at the second power of 23.
The example isolates one local test. There are other reasons
to reject such small period counts.

### Several landings in one return

Now take **any** fixed stretch of $n_0$ bits with $d_0$ ones,
including one with several nested first drops. Write
$U_0=2^{n_0}, V_0=3^{d_0}$. From a reference start $X$ and
endpoint $Y$ the lifts give $X+U_0t$ and $Y+V_0t$.
Suppose the [joint gcd test](Drop-nested-compatibility.md#2-all-gcds-on-the-same-lift)
allows the residues $\mathcal A$ modulo $L$ on the stable tail.
For a candidate return put
$$
 A=U_R X-V_R Y,\qquad T=U_0U_R-V_0V_R>0.
$$
Substituting the two lifts gives the single equation $C_R=A+Tt$.
Thus closure on the tail with the prescribed gcds is equivalent to
$$
 C_R\bmod LT\in\{A+Ta\bmod LT:a\in\mathcal A\},
 \qquad (C_R-A)/T\ \text{in the stable tail}.
$$
As before, an integral output forces the return's prescribed bits.
The finite exceptional lifts can be checked separately.

For the [two landings at 7](Drop-nested-compatibility.md#1-a-conflict-at-7-inside-one-first-drop)
we have $X=2431$, $Y=1948$, $n_0=13$, $d_0=8$. If $v_7(T)=e$,
the test modulo $7^e$ says only whether $7^e\mid C_R-A$.
When that test passes, the next digit determines the **necessary**
residue of $t$ by dividing by $7^e$ and inverting $T/7^e$ modulo 7.
This selects the inner pair, the outer pair or neither.

For example, use 11 return bits with four ones. Then $T=16245775$
and $A=4820900$, congruent to 21 and 35 modulo 49, respectively.
Among the 330 words, 55 pass the test modulo 7. Their counts by the
residue of $t$ required at the next digit are

| Required $t\bmod 7$ | 0 | 1 | 2 (inner) | 3 (outer) | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Candidate words | 10 | 7 | 7 | 4 | 10 | 11 | 6 |

The returns $10101010000$ and $10110000100$ have offsets 175 and
343. Both pass modulo 7, but modulo 49 they select 2 and 3,
respectively. This is only a local test. In this small example
every offset is less than $A$, so none actually closes at $t\ge0$.

## 3. How many rearrangements pass one modular test?

Take $L>1$ dividing $MT$ with $\gcd(L,6)=1$. Fix a prefix and
a suffix of $R$ and vary the intervening $w$ bits uniformly over
all words with $k$ ones, where $0<k<w$. Put $q=k/w$.
For **every** residue $a$,
$$
 \left|\Pr(C_R\equiv a\bmod L)-\frac1L\right|
 \le (w+1)\exp\!\left(-\frac{4q(1-q)\lfloor w/2\rfloor}{L^2}\right).
                                                                    \tag{4}
$$
This counts candidate words before imposing closure. It assumes
no randomness of any actual orbit.

Pair consecutive free bits in disjoint pairs. Condition on the
number of ones in each pair and on the possible leftover bit.
The $t$ mixed pairs have independent fair orientations. Flipping
a pair from 10 to 01 increases the offset by $2^j3^l$, with $j$
the number of bits before the pair and $l$ the number of ones
after it. The increment is independent of the other orientations
and is a unit modulo $L$. Each nonconstant Fourier coefficient
of the conditional offset distribution therefore has absolute
value at most $\rho^t$, with $\rho=\cos(\pi/L)$. Indeed each
pair contributes a factor of absolute value
$|\cos(\pi a'2^j3^l/L)|\le\rho$ for $a'\not\equiv0\bmod L$.
Fourier inversion bounds the deviation from $1/L$ by $\rho^t$.

Under independent bits of mean $q$, the expected $\rho^t$ equals
$(1-2q(1-q)(1-\rho))^{\lfloor w/2\rfloor}$. Conditioning on
exactly $k$ ones costs a factor at most $w+1$ since $k$ is a
binomial mode. Now $1-\rho=2\sin^2(\pi/(2L))\ge2/L^2$ by
concavity of sine on $[0,\pi/2]$. This proves (4).

For the same three blocks and $M=506$, take
$(S,N)=5(72057431991,114208327604)$. Here $T\equiv99\bmod121$,
so $L=11^2\cdot23=2783$ divides $MT$. Since $M$ is even,
$y$ is odd. Fix the first bit of $R$ to be 1, leaving
$w=N-35$ bits with $k=S-22$ ones. Then $0.60<q<0.64$.
The fraction passing (2) **modulo 2783 alone** differs from
$1/2783$ by less than $2^{-30000}$. Other tests can be dependent,
so their pass fractions cannot simply be multiplied.

## 4. The distance back up from the minimum

Write $m$ for the cycle minimum. Let $X=\max(m,X_*)$ and put
$$
 \lambda=\log_{3/2}\frac{X+1}{m+1},\qquad
 L_0=\lfloor\lambda\rfloor,\qquad
 \ell=S-Kd-L_0,\qquad
 \Omega=3m(N\ln2-S\ln3).
$$
Here $X$ is a lower bound on $x_0$ by §2. Any smaller bound
at least $m$ can be used as well.

**Climb and product inequalities.** Take $I$ to be the first
$\ell$ odd inputs of the return. Then
$$
 \boxed{\quad S-Kd\ge\lceil\lambda\rceil,\qquad
 \Omega<\sum_{x\in I}\frac m x +3+Kd\,\frac mX .\quad}           \tag{5}
$$
The sum is at most $\ell$ unconditionally. Section 5 gives
a smaller bound on long arcs with large minimum.

**Proof.** From any odd input $a$ the next odd input $a'$ obeys
$a'+1\le(3/2)(a+1)$. The minimum is odd and lies on the return.
Thus reaching $x_0$ from it takes at least $\lceil\lambda\rceil$
odd steps. For the $j$th odd input $a_j$ back from $x_0$,
$1\le j\le L_0$,
$$
 a_j+1\ge(2/3)^j(X+1)\ge(3/2)^{L_0-j}(m+1).
$$
Hence $m/a_j\le(2/3)^{L_0-j}$, and the sum over these inputs
is less than 3. All $Kd$ odd inputs in the original stretch
are at least $x_0$. Take $I$ to be the remaining part of the
return. The exact product identity
$$
 \Omega=3m\sum_{\text{all odd inputs }x}\ln(1+1/(3x))
       <\sum_{\text{all odd inputs }x}m/x
$$
gives (5). $\square$

Here is a bound requiring only the counts and the divisor.
For $K\ge3$,
$$
        \log_2 X\ge (K-2)d\alpha+\log_2 M-2 .                    \tag{6}
$$
Indeed $U^{K-1}>V^{K-1}/2$ since $(K-1)h<1$. In the offset
$C=\sum_{j=0}^{d-1}2^{b_j}3^{d-1-j}$, the $j$th one starts
at position $b_j$ indexed from zero. Prefix heights give
$2^{b_j}\le3^j$, so $C\le dV/3$. Now $d\ge2$, and
$C/U^{K-1}\le(2d/3)3^{-(K-2)d}<1/2$. Since $z_*\ge M$ and
$E<V$, (6) follows.

By the [elementary period bound](Drop-elementary-period.md)
we have $m<S^{20}$, hence $m+1\le S^{20}$ by integrality.
Combining (5) and (6) gives
$$
 S\ge Kd+\frac{\alpha}{\beta}(K-2)d+
             \frac{\log_2 M-2-20\log_2 S}{\beta}.
$$
On any such sequence with $K\to\infty$, the upper limit of
$Kd/S$ is at most $\beta/(\alpha+\beta)<0.270$. This part
requires no excursion counting.

## 5. Localizing the excursion estimate

The following estimate is useful when the high stretch and
the climb have already been removed. Logs in this section are
binary except $\ln$. Suppose $m\ge2^{71}$ and $I$ is **any**
arc of $1\le\ell\le S$ consecutive odd inputs in a least period.
Put
$$
 n_0=\lceil\log_3(m/80)\rceil,\qquad
 a=\min\left(\frac{\log\ell-8.5}{n_0},\
                       0.8-\frac{1}{n_0\ln2}\right).
$$
Then
$$
 \sum_{x\in I}\frac m x
 \le 0.723\ell+184-
       \frac{\ell(a-0.19224)-0.8n_0-128}{7}.                    \tag{7}
$$

**Proof.** We use the description tree and finite estimates
from [the excursion count](Cycle-excursion-cost.md), §§1–3,
with the reciprocal penalty, $\lambda=7$, $b=1.4$ there.
The following explains the boundary changes in applying that
argument to one arc.

Write $\log(x_i/m)=z_i+\phi_i$ with integer $z_i\ge0$ and
$0\le\phi_i<1$. Let $P_i=2^{-\phi_i}-m/x_i$. Call an arrival
low if $z_i\le1$, and let $l$ count the low inputs in $I$.
Use only the $B=\max(0,l-n_0)$ low endpoints for which the
preceding $n_0$ low visits are all in $I$. The paths start at
the earliest of those preceding visits and end at the specified
endpoint. Their descriptions remain distinct and prefix-free,
as in the cited proof. Each transition is used at most $n_0$
times since it lies between two consecutive low visits or is
unused. Their total cost in negative log probabilities is at
least $B\log B$, taking $0\log0=0$.

Here are the upper bounds used for the same paths.

* Each path pays at most $8.5$ bits outside its charges per
  transition. The starting label and first phase bin cost 8
  bits, later bins are covered by a charge $7/2^{20}$ per
  transition, and the telescoping label term costs at most
  $\log(1.4)<0.5$ since both endpoints are low.
* Each transition arriving at $i$ costs at most
  $A_i+7P_i-0.8[z_i\ge2]$ after removing the telescoping term.
  Here $A_i$ includes the bin charge and the upper bound on
  the carry and log normalizer from the cited 665-phase table.
  These bounds depend only on the sorted position of the arrival
  phase in a group of 665 consecutive visits. They are nonnegative
  since the maximum allows starting and arriving label zero.
  The full charge is nonnegative too, since $z_i\ge2$ implies
  $P_i>3/8$.
* Partition $I$ into consecutive groups of 665 and extend the
  last group along the cycle as needed. Each complete group
  has $\sum A_i\le665\cdot0.19224$ and
  $\sum 2^{-\phi_i}<665\cdot0.723$ by the cited estimates.
  For the incomplete group discard the added charges, giving
  $\sum_I A_i\le0.19224\ell+128$. For the phase sum on the
  incomplete group use at most one per visit, giving
  $\sum_I 2^{-\phi_i}\le0.723\ell+184$.

Thus
$$
 B\log B\le8.5 B+n_0
 \left(0.19224\ell+128+7\sum_I P_i-0.8(\ell-l)\right).
$$
Put $u=B/\ell$. Use $l\le B+n_0$ and
$u\log u\ge-(1-u)/\ln2$. The coefficient
$$
 u\frac{\log\ell-8.5}{n_0}
   +(1-u)\left(0.8-\frac1{n_0\ln2}\right)
$$
is at least $a$. Consequently
$7\sum_I P_i\ge\ell(a-0.19224)-0.8n_0-128$.
Subtract from the phase sum to obtain (7). $\square$

## 6. A concrete excluded family

Take $(S,N)=(72057431991,114208327604)$ and $m\ge2^{71}$.
The [rational checks](../experiments/drop_return_cost.py) give
$\Omega>0.54174 S$ already at $m=2^{71}$. Since $\Omega<S$,
we have $m<2^{72}$ and $41\le n_0\le42$.

Suppose $K\ge64$ and $Kd\ge S/20$. By (6),
$X>2^{112}$, hence $Kd\,m/X<1$. Also
$$
 L_0\ge\frac{(K-2)d\alpha-74}{\beta}-1
        >2.624 Kd-128 .
$$
Thus $\ell<0.8188 S+128$. Conversely (5) gives
$\ell>\Omega-4>S/2>2^{35}$. In (7) we may therefore take
$a\ge26.5/42$. This yields
$$
 \sum_I m/x<0.661\ell+208,\qquad
 \Omega<0.661(0.8188 S+128)+212<0.54174 S ,
$$
a contradiction.

The excluded family has genuine finite examples. Take
$K=64$, $d=56294918$, $n=89225334$ and
$P=Q=1^d0^{n-d}$. The checker verifies $0<h<1/64$ and
$Kd>S/20$. Every nonempty proper prefix has height above $h$,
since the ones rise from $\beta$ and the zeros descend to $h$.
The finite construction supplies infinitely many realizations
with exact gcd one. None can lie in the specified period with
the stated minimum. The proof uses no claim that an arbitrary
cycle must contain a stretch with these parameters.

### Reproduction

Run `python experiments/drop_return_cost.py` with assertions
enabled. It checks the small return, modular and size constants,
and the finite excursion table used for (7). No expansion of
the large bit strings is needed.
