# A shared past forces a forbidden forward difference

[Exact checker](../experiments/cycle_height_improve.py) · [Block construction](Cycle-four-band.md) · [Phase estimates](Cycle-phase-pair.md) · [Long periods](Cycle-rare-band.md)

Let $T(x)$ be $(3x+1)/2$ for odd inputs and $x/2$ otherwise.
In one least positive integer cycle write $s$ for the number
of odd states, $m,M$ for their minimum and maximum, and
$H_4$ for the number above $4m$.

**Computer-assisted theorem.** Suppose $m\ge2^{71}$ and
$s\le 2^{120}$. Then
$$
 \boxed{H_4>s/1000,\qquad M>4.00277m.}
$$
The [long-period argument](Cycle-rare-band.md) gives the same
frequency from $2^{105}$ through $2^{16384}$. The deduction
of the height from the frequency in §5 has no period bound.

Two visits with the same past have a difference divisible by
a power of three. There are enough visits to a short interval
to force a repeated past. The interval is narrow enough to
list every possible difference. We follow each difference
through the binary choices of both futures. When their next
blocks have unequal lengths, the next two together have the
same length, so the comparison can continue. In each of 155
period ranges this rules out every difference on the list.

## 1. Blocks and the population of a short arc

Write $x_i$ for successive odd states, occurring at shortened
times $t_i$, and put
$$
 \log_2(x_i/m)=z_i+\phi_i,\quad 0\le\phi_i<1,
 \quad q_i=t_i+z_i,\quad \beta=\log_2(3/2).
$$
Use the [block construction](Cycle-four-band.md), §§1–2.
Each index with $q_i-q_{i-1}=2$ defines a boundary at time
$q_i-1$ with phase $\theta=\phi_i/\beta\in[0,1)$. There are
$p=N-s>\beta s$ boundaries per least period of $N$ shortened
steps. Their nominal lengths are two or three shortened steps.
A boundary is usable if $x_i\le4m$. At most $H_4$ boundaries
are unusable. At a usable boundary the actual value is
$y=2m(3/2)^\theta$. These values for different boundaries in
one least period are distinct.

Between successive usable boundaries that are neighbors in
the full list the allowed decision words and the numerators
in $T^L(y)=(3^{L-1}y+C)/2^L$ are as follows.

| Length $L$ | Allowed decisions | Corresponding $C$ |
|---:|---|---|
| 2 | 10, 01 | 1, 2 |
| 3 | 110, 101, 011 | 5, 7, 10 |

For this table it suffices that both bounding cuts are usable.
Indeed the last odd time before a usable cut lies strictly
before the cut and the next odd time lies on or after it.
Thus the actual number of odd decisions between cuts agrees
with the nominal one.

Set $P=643173071355$, $Q=2^{40}$ and $e=10^6$.
By the [phase estimates](Cycle-phase-pair.md), §§1–2,
$P/Q<\beta<(P+1)/Q$. In a half-open arc $[l/P,h/P)$ of
width $w=(h-l)/P>1/50000$ there are more than
$s(P/Q)(w-1/50000)$ reference boundaries. Their usable values
have diameter at most
$$
 X=\left\lfloor 0.812 C_0 w(1+h/(2P))\right\rfloor
 \quad\text{if }m<C_0 .
$$
These estimates also hold with high states present. The
rotation estimate counts nominal boundaries, so does not
require usability. The diameter estimate uses usability only
at the reference boundary.

## 2. How many different pasts are available?

Take $f=120$ and choose $1\le n\le128$. Relative to a reference
boundary require all cuts with indices $-n$ through $f+1$ to
be usable. We account for the losses from this restriction.

Write $S_i$ for the signed nominal odd count from cut zero to
cut $i$. The phase identity of the block construction gives
$$
 \theta_i=\theta_0+S_i-i/\beta+\epsilon_i,\qquad
 |\epsilon_i|\le 2|i|/2^{71}.
$$
The checker verifies
$$
 128\left(\frac{Q}{P(P+1)}+\frac{2}{2^{71}}\right)<e/P,
 \qquad 2e<iQ\bmod P<P-2e\quad(1\le i\le256).
$$
Thus throughout the window the counts equal
$S_i=\lceil(iQ-t)/P\rceil$ for one real
$t\in[0,P)$ within $e$ of $P\theta_0$. Indeed the thresholds
$iQ\bmod P$ are circularly separated by more than $2e$, so
only one rounding can change. If necessary move $t$ across
that threshold in the required direction. The zero threshold
for $S_0$ never needs an adjustment.

Cut $[0,P)$ at $iQ\bmod P$ for $-n\le i\le0$ and trim each
interval by $e$ on both sides. For a resulting arc $[l,h)$
in these units, all lengths in the past are fixed. There are
$o=-S_{-n}=\lfloor(l+nQ)/P\rfloor$ odd decisions and hence
at most
$$
 V=2^{2n-o}3^{o-n}
$$
possible past words from cut $-n$ to zero by the table.

Let $B$ be the maximum number of points $iQ\bmod P$ for
$0\le i\le n+f+1$ in a circular arc of length $h-l+2e$
in the same units. Each unusable cut destroys at most $B$
reference positions in our arc. To see this, fix its phase
and solve the phase identity for $\theta_0$ for each possible
relative position of that cut. These positions give the same
grid of shifts up to translation, with errors less than $e$
in scaled units. The checker counts $B$ using the shortest
spans of consecutive points on this grid. If $H_4\le s/1000$,
the number of surviving visits therefore exceeds
$$
 s\left(\frac P Q (w-1/50000)-\frac B{1000}\right).
$$
We choose an arc making this at least $V$. Two surviving
visits must have exactly the same past word. Subtraction of
the affine equations for that word gives a positive difference
of reference values of the form
$$
 d=3^o k,\qquad 1\le k\le\lfloor X/3^o\rfloor .              \tag{1}
$$
Here the powers of two in the denominator are units modulo
three. Both visits have usable forward windows.

## 3. Comparing two different futures

The length at cut $i$ is $1+S_{i+1}-S_i$. Generate all possible
forward length lists through cut $f$ by cutting the expanded
arc $[l-e,h+e]$ at $iQ\bmod P$ for $1\le i\le f+1$.
Evaluate the ceiling formula at each left endpoint. At a
threshold the value is that of the interval immediately to
its right. Including an extra endpoint only enlarges the list.

Use every ordered pair of lists. Start with the difference
$d$ in (1). When the next two lengths agree, say both equal
$L$, try every update
$$
 d'=(3^{L-1}d+C-C')/2^L
$$
using the table. Discard nonintegral results. When the lengths
$i,j$ disagree at a common cut, they are followed by $j,i$,
respectively. This is checked on the lists by comparing
the cumulative counts at each cut, starting with equal counts.
The two-block update now has length five and three odd inputs.
The available constants on the first side are
$$
 C_{ij}=3^{j-1}C_i+2^i C_j,
$$
and those on the other side are $C_{ji}$. Try
$d'=(27d+C_{ij}-C_{ji})/32$, again requiring integrality.
In both cases a zero difference is impossible since applying
the same number of steps to distinct members of one cycle
keeps them distinct. Both signs of a nonzero result are kept.

The implementation records for each difference a bit mask
of the ordered pairs of lists still possible. Each move uses
the intersection with the mask of list pairs giving those
lengths and adds the result to the union mask for the new
difference, one or two cuts ahead. An unequal-length move
beginning at $f-1$ may end at $f+1$, which explains the
additional usable cut. The check requires empty sets at both
$f$ and $f+1$. An actual pair would survive all its prescribed
moves, so this excludes (1).

## 4. Period coverage

Let $p=N-s$. By the [reciprocal bound](Cycle-phase-pair.md),
§1, $m<0.348/(p/s-\beta)$. It uses the global minimum
and the rotation of fractional log heights, allowing high
states. Take consecutive Stern–Brocot neighbors
$u/v<\beta<a/b$ with $av-bu=1$. For $b\le s<b+v$ we must
have $p/s\ge a/b$ by the determinant. This yields
$$
 C_0=1+\left\lfloor\frac{348b}{1000(a-b\beta_+)}\right\rfloor
$$
using a rational upper estimate $\beta_+$ from the logarithm
series. As the upper neighbor changes, the successive ranges
abut. The checker stops when $b+v>2^{120}$ and omits
$C_0\le2^{71}$. For each remaining range it uses $b$ in place
of $s$ in §2 and chooses an eligible arc minimizing the size of
the list (1). All tests are integer or rational inequalities.

| Check | Result |
|---|---:|
| Period ranges | 155 |
| Initial differences tested | 4,143,086 |
| Largest list | 782,380 |
| Last layer tested on any branch | 100 |

The same minimum and period bounds are used for all differences
in each range. The individual heights of the cycle members
are never enumerated.

## 5. The forced excursion

Suppose $M\le4.00277m$. Every odd state above $4m$ has
fractional log height $\phi_i$ in an arc of width at most
$$
 \log_2(1+277/400000)<(277/400000)/0.693.
$$
The phases of all odd visits advance by $\beta$ plus an
error in $(0,2^{-72})$. The checker verifies that
$a/b=31421748/53715833$ is reduced and within $10^{-16}$
of $\beta$. In any $b$ consecutive visits the phases lie
within circular distance $E=b(10^{-16}+2^{-72})$ of a
translated uniform grid. Thus the proportion in the arc
is at most $(277/400000)/0.693+2E+1/b<1/1000$.
Average over all cyclic starting points for the same bound
on the full cycle. This contradicts the frequency result.

Run the following with Python 3.10 or later from the
repository root with assertions enabled.

~~~bash
python3 experiments/cycle_height_improve.py
~~~
