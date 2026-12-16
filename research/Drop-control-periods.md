# Passing the prime tests while missing integer closure

[Integer checks](../experiments/drop_control_periods.py) ·
[Earlier rational cycles](Drop-rational-cycles.md) ·
[Local integrality](Cycle-finite-primes.md) ·
[Counting shared destinations](Drop-landing-tree.md)

Can a prime simultaneously reveal itself in two first-drop
distances to one landing and expose a missing factor in the
cycle equation? On the family below the two tests separate
exactly. Entire growing sets of odd primes can miss **both**
signals, even when all the tested primes above three divide
the original denominator to high powers.

The construction uses positive rationals with odd denominators.
They make the same parity decisions as integers. A residue at
a prime is used only when the reduced denominator is a unit at
that prime. All distances and comparisons are actual ones.

## 1. One ascent and one descent

Take $a,b>0$ and the shortened parity word
$$
       1^a(10)^b,\qquad s=a+b,\qquad N=a+2b,
       \qquad D=2^N-3^s>0.
$$
There are $s$ odd inputs. Let $C$ denote the offset numerator
of the full word, whose map is $(3^s x+C)/2^N$. Put
$$
 F=3^a-2^a,\qquad G=4^b-3^b,\qquad D=2^aG-3^bF.
$$
Write $A(x)=(3x+1)/2$, $B(x)=(3x+1)/4$. In the shifted
coordinates $A(x)+1=(3/2)(x+1)$ and
$B(x)-1=(3/4)(x-1)$. The solution $m=C/D$ of
$B^b(A^a(m))=m$ therefore satisfies
$$
 \boxed{m+1=\frac{2^{a+1}G}{D},\qquad
        m-1=\frac{2\cdot3^b F}{D}.}                             \tag{1}
$$

In particular $m>1$. Every designated odd state really is odd.
Rotate the word to any designated odd input. Its fixed equation
has the same denominator $D$, and its offset numerator is odd
because only the first 1 contributes an odd term. Thus all
designated odd inputs have odd numerator and denominator. The
extra bit between the odd states of a $B$ step necessarily
starts at an even state. Every state has the same reduced
denominator $d$, since $D$ is coprime to six and the two
steps preserve the denominator. From (1),
$$
              d=\frac{D}{\gcd(F,G)}.                            \tag{2}
$$
The odd states rise strictly to $A^a(m)$, then decrease
strictly to $m$. The minimum occurs only once, so this is
a least period.

Each $B$ step from $x$ descends to $y=B(x)$ after an
intermediate state above $x$. This gives one first drop at each
of the $b$ descending landings. The $a-1$ ascent starts
$A^i(m)$ for $1\le i<a$ also have first drops, necessarily at
one of those landings. At most one can join any given landing.
Indeed all starts joining $x\to y$ must be between $y$ and $x$,
where $x/y<4/3$. Successive ascent starts have ratio greater
than $3/2$. Hence there are **exactly $a-1$ shared landings**
and each has exactly two incoming odd starts.

## 2. Which primes can be shared?

Suppose $p\ge5$ and put $f=v_p(F)$, $g=v_p(G)$, $t=v_p(D)$.
The following tests apply to the same orbit.

| Orders | Local closure | Number of shared landings with both gaps divisible by $p$ |
|---|---|---|
| $f<g$ | $t=f$, $m\equiv-1\pmod p$ | $0$ |
| $f>g$ | $t=g$, $m\equiv1\pmod p$ | $\lfloor(a-1)/\operatorname{ord}_p(3/2)\rfloor$ |
| $f=g=t$ | $m\not\equiv\pm1\pmod p$ | $0$ |
| $f=g<t$ | Missing power $p^{t-f}$ in $C$ | Residue undefined |

**Proof.** Unequal orders in $D=2^aG-3^bF$ force the
smaller order. Equations (1) and (2) then give the second
column and both equal-order cases. In particular the only
failure is cancellation when $f=g$ and $t$ is larger.

When locally integral, the descending gap is $x-y=(x-1)/4$.
The relation $B(x)-1=(3/4)(x-1)$ shows that this gap
vanishes modulo $p$ at any descent if and only if
$m\equiv1\pmod p$. In that case it vanishes at every descent
and every landing is $1\bmod p$. By the equation for $A$,
the joining ascent start $A^i(m)$ is then $1\bmod p$ exactly
when $(3/2)^i\equiv1\pmod p$. Counting those indices proves
the table. $\square$

At 3 the descending landings are $1\bmod3$, and every
joining ascent start is $-1\bmod3$. At 2 both gaps are even
at every shared landing. These two primes never divide $D$.

For example take $a=48$, $b=68$. The minimum is between
20 and 21. There are 47 shared landings.

| $p$ | $f$ | $g$ | $t$ | Shared at $p$ |
|---:|---:|---:|---:|---:|
| 5 | 1 | 2 | 1 | 0 |
| 7 | 1 | 1 | 1 | 0 |
| 13 | 1 | 0 | 0 | 11 |
| 17 | 1 | 0 | 0 | 2 |

At $a=24$, $b=36$, the orders at 7 instead satisfy $f=g=1$
and $t=2$. One factor of 7 survives in the denominator.

## 3. A growing set of primes can miss both signals

Write $\beta=\log_2(3/2)$ and use natural logarithms in growth
bounds. Fix any $0<\theta<1/2$ and $0<\varepsilon<1-2\theta$.

**Theorem.** There is a constant $c>0$ and an infinite sequence
of the periods in §1 with $s\to\infty$ satisfying all of the
following. Put
$$
       X=\left\lfloor c\sqrt{\ln s\,\ln\ln s}\right\rfloor,
       \qquad k_p=\left\lceil X/\log_2 p\right\rceil
       \quad(p\le X).
$$

* For **every** prime $5\le p\le X$,
  $v_p(D)=v_p(C)\ge k_p$. The entire period is integral at
  each of these primes, and the raw denominator really has
  the requested factors.
* No odd prime $p\le X$ divides both distances at **any**
  shared landing. The number of shared landings is
  $(1-\beta)s+O(1)$.
* There is a positive odd integer $n$ with
  $s^{\theta-\varepsilon}<n<3s^\theta$ and $n\to\infty$
  such that
  $$
    \boxed{|m-n|<s^{2\theta-1+\varepsilon},\qquad
          m\equiv n\pmod{p^{k_p}}\quad(p\le X).}               \tag{3}
  $$
  This includes 2 and 3.
* Nevertheless the reduced denominator satisfies
  $d>3^{\beta s}/s$. In particular the cycles are nonintegral.

Thus the minimum can be close to an integer both as a real
number and in a growing collection of prime-power tests.
The excursion is large. The construction places no bound on
the ratio of maximum to minimum independent of $s$.

### Choosing the congruences

Use a temporary cutoff $Y\ge5$, with
$h_p=\lceil Y/\log_2 p\rceil$ for $p\le Y$. Set
$$
 H=\prod_{p\le Y}p^{h_p},\qquad F_0=3^H-2^H,
 \qquad J=H\prod_{5\le p\le Y}p^{v_p(F_0)},
$$
where the products are over primes. We never need the prime
factors of $F_0$ outside the tested range. Each $p-1$ for
$p\le Y$ divides $H$ because each of its prime powers is at
most $Y$.

Require
$$
              s\equiv H,\qquad b\equiv0\pmod J,
              \qquad a=s-b.                                   \tag{4}
$$
For $5\le p\le Y$ write $f_0=v_p(F_0)$. By Fermat's theorem
and lifting powers,
$$
 f_0=v_p(3^{p-1}-2^{p-1})+h_p\ge h_p+1.
$$
Indeed for units $A,B$ agreeing modulo an odd prime, raising
both to the $p$th power increases the difference order by one
by the binomial expansion. Raising to an exponent coprime to
$p$ leaves that order unchanged. This proves the formula since
$p-1$ divides $H$.

Now $(p-1)p^{f_0}\mid J$, so $a\equiv H\pmod J$ gives
$F\equiv F_0\pmod{p^{f_0+1}}$. On the other hand
$$
      g=v_p(4^{p-1}-3^{p-1})+v_p(b)\ge1+h_p+f_0 .
$$
We are in the first row of the table. In particular
$m\equiv-1\pmod{p^{h_p}}$. At 2 and 3 equation (1) gives
$m\equiv-1\pmod{2^{a+1}}$ and $m\equiv1\pmod{3^b}$.

The modulus is small enough for a quantitative construction,
$$
                      \ln J=O(Y^2/\ln Y).                       \tag{5}
$$
Each prime contributes $O(Y)$ to $\ln J$ by the formula for
$f_0$ and $3^{p-1}-2^{p-1}<3^{p-1}$. For a short proof that
there are $O(Y/\ln Y)$ primes through $Y$, every prime in
$(u,2u]$ divides $\binom{2u}{u}\le4^u$ for integer $u$.
Sum the log bounds at powers of two up to the first above
$Y$. The total of the prime logarithms is $O(Y)$. Those
above $\sqrt Y$ each contribute at least $(\ln Y)/2$, and
there are at most $\sqrt Y$ smaller ones. This proves (5).

### Placing the minimum close to an integer

Take unbounded denominators $q$ of reduced fractions $r/q$
with $|\beta-r/q|<1/q^2$. Such fractions follow by the
pigeonhole argument on fractional multiples of the irrational
$\beta$, reducing the approximants to lowest terms.
Choose a fixed $0<\eta<\min(\theta,\varepsilon/5)$.
By (5) a sufficiently small fixed $c_0>0$ allows
$$
 Y=\left\lfloor c_0\sqrt{\ln q\,\ln\ln q}\right\rfloor,
                  \qquad H\le J\le q^\eta .
$$
Choose $n$ in $[q^\theta,2q^\theta]$ satisfying
$n\equiv-1\pmod{p^{h_p}}$ for $p\le Y$ other than 3,
and $n\equiv1\pmod{3^{h_3}}$. The interval eventually exceeds
$H$, so the Chinese remainder theorem suffices.

Set $\delta=\log_2((n+1)/(n-1))$. There exist integers
$s=H+Jt$ and $b=Jv$ with $q\le t<2q$ such that
$$
                    |b-\beta s-\delta|\le3J/q .                \tag{6}
$$
Indeed $tr/q$ on this range gives every point of a regular
grid modulo one and $|t\beta-tr/q|<2/q$. Aim at the point
$-(\beta H+\delta)/J$ and choose $v$ to remove the integer
part. In particular $q\le s\le 3q^{1+\eta}$. Also
$\Delta=b-\beta s$ is positive and comparable to
$\delta\asymp q^{-\theta}$, since $\eta+\theta<1$.
Thus $a,b$ are eventually positive, $b>\beta s$,
$D>0$, and (4) holds. Taking $c$ small enough in the theorem
gives $X\le Y$.

The formula for $m+1$ in (1) gives
$$
  m+1=\frac{2(1-(3/4)^b)}{1-2^{-\Delta}},
  \qquad n+1=\frac{2}{1-2^{-\delta}} .
$$
The derivative of $2/(1-2^{-x})$ is $O(x^{-2})$ near
$0^+$. By (6) and the exponential decay of $(3/4)^b$,
$$
              |m-n|=O(q^{2\theta-1+\eta})
                    <s^{2\theta-1+\varepsilon}
$$
for sufficiently large $q$. For the last comparison use
$s\le3q^{1+\eta}$ and
$2\theta-1+\eta<(1+\eta)(2\theta-1+\varepsilon)$.
The bounds on $n$ follow from the same inequalities for $s$.
This proves (3) and all the local assertions.

### Where the integer test wins

From (1) and (2) the positive integer $d(m-1)$ satisfies
$$
 d(m-1)=2\cdot3^b\frac{F}{\gcd(F,G)}\ge2\cdot3^b .
$$
Since $m<2s$ eventually and $b>\beta s$, we get
$d>3^{\beta s}/s$. One can already see the obstruction by
looking at the rising part alone. An integer minimum would
need $2^{a+1}\mid m+1$. Both tests use a depth growing
linearly with the word length. $\square$

## 4. What the control does and does not exclude

**Corollary.** In §3 one can also obtain an actual positive
integer trajectory through $n$ that agrees with the rational
period for $r$ odd transitions before the minimum and $r$
after it, where $r\ge c'\ln s$ for some $c'>0$. The matching
window has bits $(10)^r1^r$. At all corresponding states the
congruences in (3) persist and the maximum real discrepancy
tends to zero.

**Proof.** In the construction choose a small $\kappa>0$ with
$\kappa\ln6<\eta/2$ and
$\kappa\ln(3/2)<1-2\theta-\varepsilon$. Set
$r=\lfloor\kappa\ln q\rfloor$. In the definition of $H$
increase just the exponents at 2 and 3 by $r$, also increasing
the precision of the choice of $n$ there. This multiplies
$H$ and $J$ by $6^r$, since the formula for $f_0$ at $p\ge5$
depends only on the order of $H$ at $p$. Take $c_0$ small
enough that the original $J$ was at most $q^{\eta/2}$.
All earlier estimates therefore continue to hold.

From $n$ move forward by $A(x)=(3x+1)/2$ and backward by
$B^{-1}(y)=1+4(y-1)/3$. The congruences
$n\equiv-1\pmod{2^{h_2+r}}$ and
$n\equiv1\pmod{3^{h_3+r}}$ give odd integers in both
directions for $r$ steps. The backward transitions supply
valid two-halving predecessors. Comparing with $m$, each
forward step loses at most one binary digit and each backward
step at most one ternary digit. The even states between
consecutive backward odd states are twice the later state,
so they too have the required congruences. In real distance
the maximum error is at most
$2(3/2)^r |m-n|$, which tends to zero by (3), $s\ge q$
and the choice of $\kappa$. Since $s\le3q^{1+\eta}$,
this gives the stated window length. $\square$

This is a limitation of these specific tests. It does not show
that all odd primes can be avoided, that the integer $n$ follows
the entire word, or that the other height and word constraints
on integer cycles are satisfied. Indeed the linear-depth tests
just given exclude integer realizations of these examples.

Run `python3 experiments/drop_control_periods.py` from the
project root to verify the finite examples and both sides of
the shared-prime classification. In addition to 835 short
periods and three examples, the checker verifies three compressed
constructions from §§3–4. At $Y=23$ it obtains an odd period
with 3,534 binary digits and an integer $n$ with 668 binary
digits. The minimum differs from $n$ by less than $1/n^2$
and agrees with $n$ at every prescribed prime power. The
checker computes residues by modular exponentiation and
certifies the real estimate by rational log bounds. In the
third example it also runs the integer trajectory for 47 odd
steps on each side of $n$. The asymptotic construction is
proved above.
