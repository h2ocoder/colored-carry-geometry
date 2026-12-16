# A product obstruction on the same integer cycle

[Exact checker](../experiments/cycle_product_band.py) · [Four-prime obstruction](Product-exceptions.md)

Let $x_i$ be the odd states in a positive integer cycle of least
odd period $s$, with $2^{e_i}x_{i+1}=3x_i+1$. Let $m,M$ be their
minimum and maximum. A shortened step $T$ includes one division
by two. All binary tests below count shortened steps.

**Computer-assisted theorem.** In either range below there are at
least $s/10^6$ states in **each** of the classes $27,11,19\bmod32$.

| Odd-state height restriction | Range of the odd period |
|---|---|
| $M\le4m$ | $2^{36}\le s\le2^{16384}$ |
| $M\le(9/2)m$ | $2^{350}\le s\le2^{16384}$ |

In the first row the assumption $s\ge2^{36}$ is automatic if
$m\ge2^{71}$. Moreover, for $M\le4m$ and $2^{512}\le s\le2^{16384}$,
the same counts hold even with these additional upper cutoffs.

| Residue modulo 32 | Upper cutoff | First drop |
|---:|---:|---:|
| 27 | $2^{1/2}m$ | Later than step 5 |
| 11 | $2^{7/8}m$ | Step 5 |
| 19 | $2^{5/4}m$ | Step 4 |

Choose distinct $u,v$ from the first row and $w,z$ from the
next two. Then **all four are on one trajectory**, with

$$
uvw\equiv27^2\cdot11\equiv19\equiv z\pmod{32}.
$$

The first three survive four steps. The fourth must fall at four,
as does their product. Since $T^4(z)=(9z+5)/16\ge m$,
this forces $z\ge(16m-5)/9$. The extra height is precisely
what permits this drop on a cycle. The same logic gives
$w\ge(32m-23)/27$ from its fifth step. Three factors from
the first row alone would require residue $27^3=3\bmod32$
for a matching state. That class is absent here.

These statements force a congruence, not equality of the
integers. A cycle can absorb the forced drop without going
below its minimum. The result does not rule out such a cycle.

## 1. Word restrictions

The periods in the table imply $m\ge2^{35}$ by counting
distinct odd integers in the band. Thus $e_i\le3$ since
$3M+1<16m$. Reading the first five parities gives

| Residue | Parities | Word of odd-step exponents |
|---|---|---|
| 27 | 11011 | $1,2,1$ |
| 11 | 11010 | $1,2,2$ or $1,2,3$ |
| 19 | 11001 | $1,3$ |

The missing residue 3 would require $1,e$ with $e\ge4$.
Fix one row to count. If there are $H$ occurrences then at
least $s-(k+1)H$ of the $s$ windows of $k$ consecutive
exponents have no occurrence contained in the window. We
bound these avoiding windows by $0.97s$ with $k\le21000$.
This proves the counts since $0.03/21001>10^{-6}$.
The same argument applies to occurrences below a height cutoff.

Write $\rho=\log_2(3/2)$, $P=643173071355$, $Q=2^{40}$.
Then $0<\rho-P/Q<1/Q$. In any window set
$h_0=0$, $h_{j+1}=h_j+P/Q-(e_j-1)$. We have

$$
\log_2(x_j/m)=\log_2(x_0/m)+h_j+\epsilon_j,
\qquad 0\le\epsilon_j\le k(1/Q+1/(2m)).
$$

Indeed the additional log increment per step is
$\log_2(1+1/(3x_j))<1/(2m)$. Twice this error bound
is less than $2^{-20}$ for our ranges. Use ideal widths

$$
W=2+2^{-20}\quad\text{or}\quad W=1+2(P+1)/Q+2^{-20}
$$

respectively. The spread $D=\max h_j-\min h_j$ is strictly
less than $W$. For a fixed word the possible final log heights
are in an interval of length less than $W-D$. Indeed the
initial log height lies between $-\min h_j-\max\epsilon_j$
and $\log_2(M/m)-\max h_j$, and the final error costs at
most one further copy of the error bound.

Two distinct windows with the same exponent word have final
values differing by a nonzero multiple of $2\cdot3^k$.
Subtract their recurrences, using coprimality to 2 and oddness
of the final values. Distinctness follows from least period.
Thus at most one such window is possible when $3^k\ge2m$.
For $M\le4m$ and $m\le m_0$ we also use the sharper estimate

$$
\#\{\text{windows with this word}\}-1
< \frac{7m_0}{5\cdot3^k}(W-D).
$$

This follows by the mean value theorem, since a unit of log
height costs at most $M\ln2<2.8m_0$ in absolute height.

## 2. Counting exponent words without listing them

Let $A(U,k)$ be the number of avoiding words over $1,2,3$
of length $k$ with ideal spread strictly below $U$.
The minimum of $h_j$ is unique because $P$ is odd and $k<Q$.
Anchor it at zero at index $i$. In units of $1/Q$ the two
sides are walks in $[0,QU)$ with increments $P-Q(e-1)$ on
the right and their negatives on the left.

To avoid a row of the table, keep the length of the longest
suffix matching a proper prefix of a forbidden word, starting
at zero. Reject completed matches. For each possible state at
the anchor, count the left walks backwards along the reversed
automaton edges ending in state zero, and the forward right
walks ending in any state. Multiply and sum over anchor
states and $0\le i\le k$. This is exactly the recurrence
in `anchored` and `number`. If $k>512$ we may upper bound
$A(W,k)$ by the product of the counts for consecutive blocks
of length 512 and the final remainder.

For the sharper multiplicity estimate, take
$\Delta=\lfloor 5Q3^k/(7m_0)\rfloor/Q>0$. A word occurring
at least $j+1$ times must have $D<W-j\Delta$. Consequently
the total number of avoiding windows is at most

$$
\sum_{j\ge0: W-j\Delta>0} A(W-j\Delta,k).
$$

Once a summand vanishes the rest vanish as well.

## 3. Arithmetic control of the minimum

Put $n=\sum_i(e_i-1)$. Multiplication gives

$$
0<n-s\rho=\sum_i\log_2(1+1/(3x_i))<s/(2m).
$$

The checker brackets $\rho$ by taking the ratio of the series
for $\ln(3/2)$ and $\ln2$. For $t=5,3$ respectively these are
$2\sum_{j\ge0}t^{-2j-1}/(2j+1)$. It floors terms scaled by
$2^b$ in the half-log series until the first term below one.
The total error is bounded by one per retained term and two
for the tail by a geometric series.

For $s\le2^{16384}$ the resulting continued fraction through
the first denominator exceeding $2^{16384}$ has 9,598 terms
including the initial zero, and maximum coefficient 8,228.
The two rational endpoints have identical digits this far.
Thus $|n-s\rho|>1/(8230s)$. Indeed if $q\le s<q'$ are successive
convergent denominators, their signed errors have opposite signs
and their vectors form an integer basis. A vector of denominator
$s$ either is a multiple of the first, or its two basis
coefficients have opposite signs. In either case its absolute
error is at least that of the first, greater than $1/(q+q')$.
Use $q'\le8229q$. Hence $2m<8230s^2$.

Take the least $k$ with $3^k\ge2m$, so $k\le21000$ and
$s^2>3^{k-1}/8230$. For $s\ge2^B$ with $B=130,350$
respectively, `large` checks for each type that the word
bound $A_*$ from §2 satisfies

$$
2 A_*<2^B\qquad\text{or}\qquad 4\cdot8230 A_*^2<3^{k-1}.
$$

It suffices to test $k\le1024$, using only the second test
above 512. Increasing $k$ by 512 preserves that test since
$A(W,512)^2<3^{512}$. Thus at most half the windows avoid
the chosen row in these ranges.

## 4. Covering the smaller periods for the factor-four band

Here we improve the arithmetic constant. The twelve successive
fractional log heights from any start follow a translated grid
of spacing $1/12$ with forward errors less than $1/48$, since
$7/12<\rho<337/576$ and
$11(1/576+1/(2m))<1/48$. Their cyclic order is unchanged.
The $j$th sorted phase, indexed from zero, is at least
$j/12-1/48$ by comparing to the first phase. The mean of
$m/x$ over the twelve positions is thus at most

$$
\frac{2^{1/48}}{12}\sum_{j=0}^{11}2^{-j/12}
< \frac{64}{63\cdot12}\sum_{j=0}^{11}(17/18)^j <0.76.
$$

Average all such windows cyclically and use $\ln 2>0.69$ to
obtain $m<3/[8(n/s-\rho)]$.

Bracket $\rho$ by Stern–Brocot neighbors $p/q<\rho<a/b$,
starting from $0/1,1/1$. Between consecutive neighbors every
rational has denominator at least $q+b$ by determinant one.
Thus for $b\le s<q+b$, we have $n/s\ge a/b$. Each update
that replaces the upper endpoint gives one such interval,
and they cover all denominators through $2^{130}$.
The checker uses an upper bound $\rho_+$ from the series to set

$$
m_0=1+\left\lfloor\frac{3b}{8(a-\rho_+ b)}\right\rfloor .
$$

Every interval starting below $2^{36}$ has $m_0<2^{71}$,
also proving the assertion concerning a given minimum whenever
that minimum is at least $2^{71}$.

For each interval meeting $[2^{36},2^{130}]$ and each type,
`small` tests the sum from §2 at $k=\lfloor\log_3 m_0\rfloor$
or one less. All 489 checks are at most 0.97 times
$\max(b,2^{36})$. The largest certified fraction is
$33312730155/34382011328$.

## 5. Localizing the visits

Use $M\le4m$, $s\ge2^{512}$ and $k$ as in §3. For a cutoff
$2^C m$ use the upper log path $z+h_i$ with
$z=\log_2(x_0/m)+2^{-21}$. It lies in $[0,W)$ and dominates
the true log heights. Count only pattern occurrences beginning
where this upper path is strictly below $C$. This can only
reduce the number of marked visits.

The fractional part at time $i$ is $\theta_i=\{z+iP/Q\}$.
The layer $b_i$ is any nonnegative integer with
$b_i+\theta_i<W$. Consecutive layers prescribe
$e_i=1+\lfloor\theta_i+P/Q\rfloor+b_i-b_{i+1}$.
Only comparisons to $0,W,C$ at successive times matter, so
for $l$ positions there are at most $3l$ intercept cells cut
at $\{t-iP/Q\}$ for $t\in\{0,W,C\}$. All tests are constant
on the half-open cells including their left endpoints.

For each such cell the checker counts layer paths with no
marked occurrence. It uses the same automaton as before,
except that a new match may start only below the cutoff.
Let $B_j$ be the largest count for $j\le256$ positions over
cells, with $B_0=1$. Ignore constraints across block boundaries.
For $l=k+1$ the resulting bound is

$$
D_l=3l\, B_{256}^{\lfloor l/256\rfloor} B_{l\bmod256}.
$$

The checker tests $2D_l<2^{512}$ or $4\cdot8230D_l^2<3^{k-1}$
up through $l=1023$, using only the second test for $l\ge768$.
The second test persists on adding 256 because
$4B_{256}^2<3^{256}$ and $(l+256)/l<2$. Again fewer than
half of the windows avoid the marked occurrence.

Run `python3 experiments/cycle_product_band.py` with Python 3.9
or later and assertions enabled. The finite argument uses only
integer and rational arithmetic. It leaves larger periods and
wider cycles open.
