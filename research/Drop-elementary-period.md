# An elementary period bound for every positive integer cycle

[Exact checker](../experiments/drop_elementary_period.py) ·
[Rational avoidance family](Drop-rational-cycles.md) ·
[Finite continued fractions](Cycle-product-band.md)

The [rational examples](Drop-rational-cycles.md) avoid two odd
first drops of distance divisible by three landing at the same
position. To rule out integer examples of that form, one needs to
know that $2^N-3^s$ cannot be too small. The same calculation gives
a bound for any positive integer Collatz cycle.

Use one step for each halving, combining an odd multiplication
$3x+1$ with its first halving. Let $s$ be the number of odd
inputs in a least period of $N$ steps and $m$ the minimum.

**Theorem.** Every such cycle with $s\ge2$ satisfies
$$
                         \boxed{m<s^{20}.}
$$
There is no period cutoff, assumption about previous computer
verification of the Collatz conjecture, or bound on the height of
the excursion. The proof uses elementary inequalities and finite
integer checks.

The advantage here is an explicit bound for every $s$. For
comparison, the [earlier finite calculation](Cycle-product-band.md),
§3, gives $m<4115s^2$ through $s=2^{16384}$. The
[odd-range argument](Cycle-odd-range.md), §3, obtains the stronger
asymptotic estimate $m\ll s^{5.116201}$ using an external theorem
on logarithms for sufficiently large coefficients. Neither external
logarithm estimates nor the earlier computer calculation are inputs
to the proof below. The bound $m<s^{20}$ leaves substantial room for
a hypothetical cycle.

## 1. Why a separation bound controls the minimum

The odd steps satisfy $2^{e_i}x_{i+1}=3x_i+1$ with $\sum e_i=N$.
Multiplying around one period gives
$$
 0<\Lambda=N\ln2-s\ln3
    =\sum_{i=0}^{s-1}\ln\left(1+\frac1{3x_i}\right)
    <\frac{s}{3m}.                                             \tag{1}
$$
Thus the higher the minimum, the closer $2^N$ must be to $3^s$
in relative terms.

**Separation lemma.** For any positive integers $s,N$ with
$2^N>3^s$, let $k$ be the least positive odd integer with
$10^k\ge2s$. Then
$$
   \boxed{\Lambda>\frac{1}{2\cdot10^{949k/50}}.}                \tag{2}
$$
In particular $2^N-3^s>3^s/(2\cdot10^{949k/50})$, by
$e^\Lambda-1>\Lambda$.

Since $10^k<200s$, (1) and (2) imply
$$
  m<\frac{2s}{3}(200s)^{18.98}
       <2^{145}s^{19.98}.                                     \tag{3}
$$
For $s>2^{8192}$ this is smaller than $s^{20}$ since
$50\cdot145<8192$. Section 4 covers the remaining periods.

## 2. Two integrals that give a nonzero integer

The key is to represent the two logs $\ln(3/2)$ and $\ln(4/3)$
with the **same coefficient**. Their linear combination
$$
       (N-2s)\ln(3/2)+(N-s)\ln(4/3)=\Lambda
$$
then isolates precisely the quantity in (1). We choose signs so
the integer left after clearing denominators is strictly positive.

If $N>2s$, then $\Lambda>s\ln(4/3)>s/4$ and (2) holds. Otherwise
$s<N\le2s$. For the odd $k$ in (2) set
$$
 \begin{aligned}
 d&=11k,\qquad
 P(x)=(x-2)^{7k}(x-3)^{11k}(x-4)^{4k}
                =\sum_{j=0}^{2d}c_jx^j,\\
 I_a&=\int_a^{a+1} \frac{P(x)}{x^{d+1}}\,dx,\quad a=2,3,\\
 L&=2^{7k}\operatorname{lcm}(1,\ldots,d).
 \end{aligned}
$$
We have $I_2<0<I_3$. The coefficients alternate in sign because
all the roots are positive, and $c_d<0$ because $d$ is odd.

Termwise integration gives
$$
 I_a=c_d\ln\frac{a+1}{a}+
       \sum_{j\ne d}\frac{c_j}{j-d}
                       \big((a+1)^{j-d}-a^{j-d}\big).
$$
The sum becomes integral after multiplication by $L$. Indeed,
$|j-d|$ divides the least common multiple. For $j<d$ the endpoint
powers in the denominator also need to be cleared. The constant
term of $P$ has $15k$ factors of two and $11k$ factors of three.
Choosing $j$ variables in place of constants removes at most $2j$
factors of two and $j$ factors of three from each contribution.
Therefore $2^{7k}c_j$ is divisible by $2^{2(d-j)}$ and $3^{d-j}$,
enough for all three endpoints.

Now put $S=(N-2s)I_2+(N-s)I_3$. We obtain
$$
                 L(S-c_d\Lambda)\in\mathbb Z_{>0}.              \tag{4}
$$
The strict positivity follows from $S>0$, $c_d<0$ and $\Lambda>0$.

### Size of the two terms

For clarity, here are the three estimates needed in (4).

1. Section 3 proves
   $\operatorname{lcm}(1,\ldots,d)<3.025^d$. Thus $L<A^k$
   for $A=128(3.025)^{11}$.
2. Put $g(x)=|(x-2)^7(x-3)^{11}(x-4)^4/x^{11}|$.
   On $[2,4]$ we have $g(x)<4.023\cdot10^{-9}$. To check this,
   observe that
   $$
     xg'(x)/g(x)=\frac{7x}{x-2}+\frac{11x}{x-3}
                            +\frac{4x}{x-4}-11
   $$
   decreases strictly on each of $(2,3)$ and $(3,4)$.
   The checker brackets the two zeros respectively in
   $[2.304911,2.304912]$ and $[3.746838,3.746839]$ by exact
   signs. It bounds the absolute numerator factors by their
   maxima on each small interval and divides by the minimum
   denominator. Since the absolute integrand is $g(x)^k/x$,
   this gives $|I_a|<(4.023\cdot10^{-9})^k$.
3. All the terms of $P(-3)$ have the same sign. In particular
   $|c_d|\,3^d\le P(-3)$, so
   $$
      |c_d|\le C^k,\qquad C=\frac{5^7\,6^{11}\,7^4}{3^{11}}.
   $$

The two numerical tests are
$$
      A(4.023\cdot10^{-9})<1/10,\qquad (AC)^{50}<10^{949}.
$$
The absolute coefficients of $I_2,I_3$ in $S$ sum to $s$.
It follows that $0<LS<s/10^k\le1/2$, while
$L|c_d|<10^{949k/50}$. The positive integer in (4) is at least
one, so $L|c_d|\Lambda>1/2$. This proves (2).

## 3. An elementary least common multiple estimate

For real $y\ge1$ write
$\psi(y)=\ln\operatorname{lcm}(1,\ldots,\lfloor y\rfloor)$. Set $\psi(y)=0$ on $0\le y<1$.
We prove for $y\ge1$
$$
                     \psi(y)<y\ln(3.025).                      \tag{5}
$$

**Through one million.** At each prime power $p^a$ place the least
integer $w_p$ with $3^{w_p}\ge p^{10}$. For each integer
$1\le y\le10^6$ the sieve checks that the sum of these weights up
to $y$ is at most $10y$. Since
$\operatorname{lcm}(1,\ldots,y)=\prod_{p^a\le y}p$, the least
common multiple is at most $3^y$. Taking the integer part gives
the real-variable bound on this range.

**Beyond one million.** Put $F(y)=\ln(\lfloor y\rfloor!)$ and
$$
       G(y)=F(y)-F(y/2)-F(y/3)-F(y/5)+F(y/30).
$$
The weight on $\ln p$ from the prime power $p^a$ in this expression
is $f(y/p^a)$, where
$$
 f(t)=\lfloor t\rfloor-\lfloor t/2\rfloor-\lfloor t/3\rfloor
                       -\lfloor t/5\rfloor+\lfloor t/30\rfloor .
$$
It has period 30, takes values 0 and 1, and equals 1 on $[1,6)$.
The last two facts use only its first 30 integer values. Hence
$\psi(y)-\psi(y/6)\le G(y)$.

For $H(u)=u\ln u-u$, integration of $\ln t$ over consecutive
unit intervals yields
$$
 H(u)-\ln(u+1)\le F(u)\le H(u)+1+\ln(u+1)\quad(u>0).
$$
For $u\ge1$ use the integrals from 1 to $\lfloor u\rfloor$ and
to $\lfloor u\rfloor+1$ for lower and upper comparisons.
For $0<u<1$ use $-1\le H(u)<0$.
Substitution cancels the $y\ln y$ terms and gives
$$
 \begin{aligned}
 G(y)&\le cy+2+5\ln(y+1),\\
 c&=\tfrac7{15}\ln2+\tfrac3{10}\ln3+\tfrac16\ln5<0.9213.
 \end{aligned}
$$
Sum this estimate at $y,y/6,y/36,\ldots$ down to 1. For $y\ge10^6$
there are at most $1+\ln y/\ln6<\ln y$ terms and
$2+5\ln(y+1)<6\ln y$. As $(\ln y)^2/y$ decreases in this range,
$$
 \frac{\psi(y)}y\le\frac65c+\frac{6(\ln y)^2}{y}
 <\frac65(0.9213)+\frac{6\cdot14^2}{10^6}
 <1.1068<\ln(3.025).
$$
All logarithm comparisons here use rational bounds from 80 terms of
$2\sum_{j\ge0}v^{2j+1}/(2j+1)$ for $v=(x-1)/(x+1)$, with remainder
at most $2v^{161}/(161(1-v^2))$.

## 4. Removing the constant at small periods

Let $\alpha=\log_2 3$. We repeat the short continued-fraction
argument of [the earlier band calculation](Cycle-product-band.md),
using only the range needed here.

The checker computes the first 4748 continued-fraction terms
of $\alpha$ through the first convergent denominator above
$2^{8192}$. The largest partial quotient in this range is 8228.
To certify the digits, bound $\ln3$ and $\ln2$ by the same series
as above with $v=1/2,1/3$, scaling by $2^{16512}$. Floor each
positive term and stop at the first term below one in scaled units.
Add the number of previous terms plus two for the upper error,
since the remaining series is bounded by a geometric tail of
ratio at most $1/4$. The two resulting bounds on the ratio must
give identical digits at every step.

For $2\le s\le2^{8192}$ choose consecutive convergents $a/q,a'/q'$
with $q\le s<q'$. They form an integer basis and their signed errors
$q\alpha-a,q'\alpha-a'$ have opposite signs and decreasing absolute
values, by the continued-fraction recurrence. In the basis expansion
of $(N,s)$ either the second coefficient vanishes or the two
coefficients have opposite signs, since $0<s<q'$. Thus
$$
      |N-s\alpha|\ge |q\alpha-a|>\frac{1}{q+q'}
                     \ge \frac1{8230s}.
$$
For the strict inequality, the determinant has absolute value
$1=q'|q\alpha-a|+q|q'\alpha-a'|$. For the final one use
$q'\le8229q$. Now (1) and $\ln2>2/3$ give
$m<4115s^2<s^{20}$ for $s\ge2$. Together with (3) this covers
all the stated periods.

## 5. Applying the lemma to the avoidance family

The [rational construction](Drop-rational-cycles.md) has positive
integers $b,p$, $n=5b+p$, $s=2n$ and $N=3n+b$. The condition
$2^N>3^s$ implies $b>n\log_2(9/8)>(4/25)n$ and hence $p<n/5$.
For an integer cycle the fixed-point equation there requires
$$
       \Delta=2^N-3^s\ \mid\ 5(9^p-8^p).
$$
Consequently
$$
 \Lambda=\ln(1+\Delta/9^n)
         <5\cdot9^{-4n/5}<2^{3-12n/5}.
$$
But (2) gives $\Lambda>1/(2(400n)^{19})$. At $n=128$ this lower
bound exceeds $2^{-300}$ while the upper bound is below it.
The upper bound then decreases faster because
$(129/128)^{19}<2<2^{12/5}$. Below 128 the checker finds
231 admissible pairs $(n,b)$ and verifies
$\Delta>5(9^p-8^p)$ for each.

This supplies a second exclusion of the entire integer family.
It illustrates how the lower bound can be used even when no
upper bound on the period is available. A general cycle need
not satisfy this family's divisibility condition.

## Reproduction

From the project root run the following with Python 3.10 or later
and assertions enabled. Only the standard library is needed.

~~~bash
python3 experiments/drop_elementary_period.py
~~~
