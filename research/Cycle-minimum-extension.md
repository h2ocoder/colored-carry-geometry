# A Fourier bound on the number of possible incoming paths

[Python checker](../experiments/cycle_minimum_extension.py) · [C++ helper](../experiments/cycle_minimum_extension.cpp) · [Block decomposition](Cycle-four-band.md) · [Phase estimates](Cycle-phase-pair.md)

Write $m$ for the minimum and $s$ for the number of odd states
of a positive integer Collatz cycle of least period $N$ under
the shortened map $T$. Thus each step includes one halving.
Let $H_R$ count odd states greater than $Rm$.

**Computer-assisted theorem.** If $m\ge2^{71}$ and $s\le2^{88}$, then
$$
 \boxed{H_{4.1}>s/100000.}
$$
In particular all the [31 earlier candidates](../experiments/cycle_phase_pair.csv)
are excluded **under the earlier height restriction** $M\le4m$.
This statement places no prohibition on their period counts at
sufficiently large heights.

The essential observation is that a short interval of heights
has to be visited often, while its possible incoming words give
a sum of explicit residues modulo a large power of three. We
bound the number of sums that can fit in *any* translated
interval of that width. The Fourier calculation counts all the
words in a finite product of lists. It makes no assumption of
randomness or independence on the actual cycle.

## 1. A phase interval and its required population

Use $\beta=\log_2(3/2)$, $p=N-s$ and
$P=643173071355$, $Q=2^{40}$, so $P/Q<\beta<(P+1)/Q$.
Assume $H_{4.1}\le s/100000$. For each successive upper
Stern–Brocot bound $a/b$ for $\beta$ in the
[phase estimates, §4](Cycle-phase-pair.md), take the entire
interval $b\le s<b+d$ where $d$ is the denominator of the
lower neighbor. The determinant-one argument gives $p/s\ge a/b$.
The reciprocal average in §1 there gives
$$
 m<\frac{0.348}{p/s-\beta}
 < m_0=1+\left\lfloor\frac{0.348 b}{a-b\beta_+}\right\rfloor .
$$
Here $\beta_+$ is the tighter rational upper bound supplied by
the checker. Discard intervals with $m_0\le2^{71}$.

We recall the [block construction, §§1–2](Cycle-four-band.md).
At the $i$th odd state $x_i$, occurring at time $t_i$, put
$\log_2(x_i/m)=z_i+\phi_i$ with $z_i$ integral and
$0\le\phi_i<1$. Then $q_i=t_i+z_i$ increases by one or two.
A block begins at $q_i-1$ when $q_i-q_{i-1}=2$. There are $p$
blocks. Each has length two or three and one or two nominal odd
visits respectively. Its phase is $\theta=\phi_i/\beta\in[0,1)$.
These nominal facts and the phase rotation remain valid at
arbitrary heights because they use the odd states and the $q_i$,
independently of their actual location in shortened time.

For a choice of $n\le128$ blocks before a reference boundary,
cut $[0,P)$ at $jQ\bmod P$ for $-n\le j\le0$, and remove
$10^6$ units from both ends of each resulting cell. Allow
further trimming from the left. Use one remaining interval
$[l,u)$, with $w=u-l$ and $w/P>1/50000$. For any reference
phase $\theta\in[l/P,u/P)$ the signed nominal odd count to
boundary $j$ equals
$$
 S(j)=\left\lceil(jQ-l)/P\right\rceil,\qquad -n\le j\le0.
$$
Indeed the phase there differs from
$\theta-jQ/P+S(j)$ by less than $10^6/P$, as in
[the phase estimates, §2](Cycle-phase-pair.md). This follows
by telescoping the nominal rotations, since every odd step
adds less than $2^{-72}$ to the ideal log increment.

Call an odd state high if it exceeds $4.1m$. Reject a reference
if any of the nominal odd visits from boundary $-n$ through
the first nominal odd visit at boundary zero, inclusive, is
high. Each high state can reject at most $2n+1$ references.
Before rejection there are at least $p(w/P-1/50000)$ references
by the uniform grid argument in the same §2. It uses only
the nominal rotation with bounded error. Thus, whenever the
coefficient of $b$ below is positive, there are at least
$$
 Z=1+\left\lfloor b\left(
   \frac P Q\left(\frac w P-\frac1{50000}\right)
   -\frac{2n+1}{100000}\right)\right\rfloor
$$
remaining references, since $p>\beta s$ and $s\ge b$.
The checker uses only intervals with $Z>1$.

## 2. Which words are available at width 4.1?

At an accepted reference the relevant odd visits have
$z_i\in\{0,1,2\}$. A visit with $z_i=2$ must satisfy
$\phi_i\le\log_2(41/40)<0.061\beta$. It can only be the first
nominal visit of a block, since an increment of one in $q_i$
would give $\phi_i\ge\beta$. Flag boundary $j$ if
$$
 (l-jQ)\bmod P < \lceil 0.061P\rceil+10^6 .
$$
The ideal phases vary increasingly without wrapping on the
trimmed interval. Hence every possible visit with $z_i=2$
is flagged. We trim so neither outside cut $-n,0$ is flagged.
At these cuts $t_{i-1}<q_i-1\le t_i$, so the segment between
them contains exactly the intended odd visits, even if states
elsewhere on the cycle are high. The input at the reference is
$$
 y=2^{1-z_i}x_i=2m(3/2)^\theta.
$$
These inputs are distinct, and by [the diameter bound, §2](Cycle-phase-pair.md)
their diameter is at most
$$
 X=\left\lfloor \frac{812m_0(2P+u)w}{2000P^2}\right\rfloor.
$$

At every internal flag the checker verifies that the previous
and current blocks have nominal counts one and two, respectively.
Join them into a single piece. Such joins are disjoint.
All states with $z_i\le1$ occur inside their nominal blocks.
If the flagged first state has $z_i=2$, its time is $q_i-2$,
the second slot of the preceding length-two block. The preceding
odd visit must then use the first slot, while the next visit
uses one of the last two slots in the joined piece. This gives
the last two choices in the final row below.

| Length | Odd count | Allowed words, with one for odd |
|---:|---:|---|
| 2 | 1 | 10, 01 |
| 3 | 2 | 110, 101, 011 |
| 5 | 3 | A length-two choice followed by a length-three choice, or 11010, 11001 |

We allow every combination of these lists. Write $V$ for
the product of their sizes, $o$ for the total odd count,
and $B=3^o$. Require $X<B$.

## 3. The incoming residue as a sum on the circle

On a piece of length $L$ and odd count $k$, the map is
$(3^k x+C)/2^L$. To get $C$, start from zero and replace
$C$ by $3C+2^j$ at each odd decision in position $j$,
counting from zero. For piece $i$ in chronological order,
let $O_i$ count odd decisions up to and including that
piece and $L_i$ count shortened steps from its beginning to
the final reference. Iteration and reduction modulo $B$ give
$$
 \frac y B\equiv\sum_i C_i f_i\pmod1,\qquad
 f_i=\frac{2^{-L_i}\bmod 3^{O_i}}{3^{O_i}} .
$$
The initial value's coefficient vanishes modulo $B$.
Each of the $V$ words specifies one point on the circle,
with repetitions allowed. In particular two of the joined
words have $C=58$ and $C=31$, equal modulo 27. Distinct
reference inputs cannot share a residue because $X<B$.

Let $\mu$ put mass $1/V$ at each word's point. An arc of
length $\ell=X/B$ must contain mass at least $Z/V$.
Summing over whole lists, with each option counted separately,
gives
$$
 |\widehat\mu(h)|=
 \prod_i\left|\frac1{d_i}\sum_{C\text{ in list }i}
                  e^{2\pi\mathrm i h f_i C}\right|,
$$
where $d_i$ is the length of the list.

## 4. The arc cannot hold that many points

Take $H=\lceil17V/(10Z)\rceil$ and require $5HX\le3B$.
For $|t|\le\ell/2$ the following trigonometric polynomial is
bounded below.
$$
 F_H(t)=\frac1H\left|\sum_{j=0}^{H-1}e^{2\pi\mathrm i jt}\right|^2
 =\frac1H\left(\frac{\sin(\pi Ht)}{\sin(\pi t)}\right)^2
 \ge \frac{289}{400}H .
$$
Use continuity at zero. Indeed $\pi^2<10$, $H|t|\le3/10$
and $\sin x\ge x-x^3/6$ for these nonnegative arguments,
so the ratio in absolute value is at least $17H/20$.
Translate the polynomial to the arc midpoint and integrate
against $\mu$. Its constant coefficient is one and the
coefficients at $\pm h$ are $1-h/H$ for $1\le h<H$.
Nonnegativity gives
$$
 \frac{289}{400}H\frac Z V
 \le 1+2\sum_{h=1}^{H-1}|\widehat\mu(h)|.
$$
The checker verifies the strict reverse inequality for one
choice of interval and $n$ in every required period range.

## 5. Integer verification of the Fourier bound

For a list of $d$ constants and $v=hf_i\bmod1$, the squared
factor is
$$
 1-\frac4{d^2}\sum_{a<b}\sin^2(\pi(C_a-C_b)v).
$$
Set $G=2^{11}$, $A=2^{16}$ and $S=2^{46}$. Store
$q_i=\lfloor 2^{64}f_i\rfloor$. The top eleven bits of
$hq_i\bmod2^{64}$ give a bin $j$. The circular distance of
$v$ from $j/G$ is less than $2/G$ because $H<2^{30}$.
For $D=|C_a-C_b|$ the distance of $Dv$ to the nearest integer
is at least
$$
 G^{-1}\max(0,\min(r,G-r)-2D),\qquad r=jD\bmod G.
$$
Multiply this lower bound by $3.14<\pi$ to get $t$. The sine
at the true distance times $\pi$ is bounded below by
$t-t^3/6+t^5/120-t^7/5040$, by monotonicity on $[0,\pi/2]$
and the alternating series. Square and round down in units
of $1/A^2$. The displayed factor formula, rounding up and
then taking an upward integer square root, gives an upper
bound in units of $1/A$ for each bin.

The C++ helper starts each product at $S$, multiplies by
these table entries and divides by $A$ with upward rounding.
The product before division, including the rounding allowance,
is below $2^{63}$. Omitting further factors once the running
value is at most 1024 still gives an upper bound. If the sum
ever exceeds $S$, the row fails. This check also prevents
overflow of the sum. Only the phase multiplication uses
intentional reduction modulo $2^{64}$.

The 108 retained period intervals use a total of 42,573,075
for the sum of the $H$ parameters. The largest $H$ is
26,304,950. In every interval the computed upper bound on
the sum of the nonconstant character magnitudes for positive
frequencies below $H$ is less than $0.000709$.

Run with Python 3.10 or later, assertions enabled and a C++17
compiler. The Python script builds the helper in a temporary
directory when run without arguments.

~~~bash
python3 experiments/cycle_minimum_extension.py
~~~

Alternatively, pass a precompiled helper.

~~~bash
c++ -O3 -std=c++17 experiments/cycle_minimum_extension.cpp -o /tmp/cycle_minimum_extension
python3 experiments/cycle_minimum_extension.py /tmp/cycle_minimum_extension
~~~
