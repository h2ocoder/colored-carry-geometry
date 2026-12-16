# Packing both ends of an odd Collatz window

[Exact checker](../experiments/cycle_height_packing.py) · [Earlier one-sided bound](Cycle-height-exclusion.md) · [Height and period estimates](Cycle-product-band.md)

Let the distinct odd states of a positive integer cycle be
$x_0,\ldots,x_{s-1}$, with cyclic indices and
$2^{e_i}x_{i+1}=3x_i+1$. Write $m=\min_i x_i$.

**Computer-assisted theorem.** If $m\ge2^{71}$ and
$s\le2^{16384}$, then
$$
 \boxed{\displaystyle
 \#\{i:x_i>3.65m\}>s/4000 .}
$$

In particular, a cycle with odd maximum at most $3.65m$ is
excluded in this range. The earlier $3.5m$ threshold still
gives a higher frequency at that lower height. Both results
place restrictions on possible cycles. The period cutoff remains.

The main observation concerns **repetitions of the same exponent
word**. If the word has $i$ digits of sum $E$, the differences
between two occurrences at the first and last odd states have
the form
$$
 \Delta x_{\rm first}=2^{E+1}q,\qquad
 \Delta x_{\rm last}=2\cdot 3^i q
$$
with the **same** integer $q$. This follows from subtracting
the iterated affine equations and using oddness. The past
restricts the first state modulo powers of three. The future
restricts the last one modulo powers of two. Both ends must
admit the same list of displacements $q$ simultaneously.
Section 4 makes this quantitative.

## 1. The height model

Set $R=73/20$. Call a state low if it is at most $Rm$ and let
$H$ count states that are not low. A run of low states has
internal digits in $\{1,2,3\}$ since $3Rm+1<16m$. At most
$wH$ of the $s$ windows with $w$ consecutive states contain
a high state. All counts below refer to windows within one
least period, wrapping around its end as needed.

Use $\rho=\log_2(3/2)$, $P=643173071355$, $Q=2^{40}$,
$\eta=2^{-20}$ and $W=\lfloor1.868Q\rfloor$. For
$X=\log_2(x/m)$ the increment for digit $e$ is
$$
 \rho-(e-1)+\log_2(1+1/(3x)).
$$
Replace this by $p_e/Q$ with $p_e=P-(e-1)Q$. The checker
verifies $0<\rho-P/Q<1/Q$ and
$21000(1/Q+2^{-72})<\eta$. At any chosen reference state
of a window, initialize an ideal log height to $X+\eta$.
Propagate it forward and backward with these replacement
increments. At distance at most 21000 from the reference state
the ideal height lies in $[X,X+2\eta]$ relative to the true
height there. Hence all low states have ideal heights in
$[0,W/Q]$ since $\log_2 R+2\eta<W/Q$.

Let $A_i$ count words of length $i$ over $\{1,2,3\}$ whose
ideal partial sums have spread strictly less than $W/Q$.
The strict inequality above makes this safe. As in the
[earlier proof](Cycle-height-exclusion.md), split at the
unique minimum to count these words. The function _anchored_
is used with the forbidden symbol 4, outside the alphabet.
The minimum is unique through length 1024 by coprimality of
$P,Q$.

We use the estimates $s>2^{36}$ and $2m<8230s^2$ from
[the band argument](Cycle-product-band.md), §§3–4. The
same continued fraction test is run in the checker. For
smaller periods we also use that with $n=\sum_i(e_i-1)$,
$$
 m<\frac{3}{8(n/s-\rho)}.
$$
This follows from the twelve-phase reciprocal estimate there.
It uses only the minimum. High states outside the windows
being counted are allowed throughout.

## 2. Small periods and the integral over endpoint heights

For $s\le 2^{320}$ bracket $\rho$ by Stern–Brocot neighbors
$p/q<\rho<a/b$ with $aq-bp=1$. For $b\le s<b+q$, the
rational $n/s>\rho$ cannot be strictly between the neighbors,
so $n/s\ge a/b$. When the upper neighbor changes, the next
interval begins at $b+q$. Using a rational upper estimate
$\rho_+$ from the logarithm series, put
$$
 C=1+\left\lfloor\frac{3b}{8(a-\rho_+b)}\right\rfloor >m .
$$
Discard intervals with $C<2^{71}$ and let $j$ be least with
$2\cdot3^j>3C$. The certificate checks $j<1024$.

To prove the theorem it suffices in each interval to bound
the number of all-low windows of some size $w$ by $V$ with
$$
  wb<4000(b-V).                                                   \tag{1}
$$
Indeed $s-wH\le V$ and $s\ge b$. The first test uses
$w=j+1$, $V=A_j$ because the possible final values for a
fixed word are spaced $2\cdot 3^j$ apart and span at most
$(R-1)m<3C$.

For a shorter incoming word of $k$ digits, let $I$ be the
interval of ideal heights of the last state consistent with
the whole word lying in $[0,W/Q]$. Initializing at the last
state, the possible range in actual values has length at most
$$
 C\int_I d(2^y),
$$
since the true log height there is $y-\eta$. The number of
occurrences is therefore at most one plus this length divided
by $2\cdot 3^k$. Let $L_k(y)$ count incoming words fitting
the interval at $y$ and put
$$
 V_k=A_k+\frac{C}{2\cdot 3^k}
          \int_0^{W/Q} L_k(y)\,d(2^y).
$$
This is a valid upper bound by summation. Any zero-length
feasible interval at exact spread $W/Q$ contributes no mass
and cannot contain an actual word under the strict estimate
in §1.

The integral is evaluated by splitting at points of the form
$(iP+t)/Q$ plus any integer in the required range, with
$0\le i\le k$ and $t=0,W$. These include all boundaries
where an ideal predecessor can meet zero or $W/Q$. On each
open interval, start at its midpoint and propagate counts
backward, subtracting $p_e/Q$ for each allowable digit.
Multiply by the upper bound on the difference of powers of
two at the ends. The same subdivision works for all smaller
$k$. The checker tests (1) using $V_k$ and $w=k+1$ for
$k=j,j-1,\ldots,j-14$ where available.

## 3. Refining either end

For intervals still unresolved, count central states with
$j+7$ previous and $j+12$ following odd states all low,
so $w=2j+20$. Start with an empty word at the center.
For an already specified consecutive subword containing
the center, write $i$ for its digit count and $D$ for the
sum of the $p_e$. Let $[l,h]$ be the allowable ideal heights
of the last state in units of $1/Q$. The first state's
interval in these units is $[l-D,h-D]$. Initially
$(i,D,l,h)=(0,0,0,W)$.

All instances of this word have their actual last states
in a range of length at most
$$
 C\left(2^{h/Q}-2^{\max(0,l/Q-2\eta)}\right).
$$
Let $N$ be one plus the floor of this bound divided by
$2\cdot3^i$, with the bound rounded upward. Each occurrence
has its own last state by least period. Relative to the
smallest last state, the occupied slot numbers form a subset
of $\{0,\ldots,N-1\}$ containing zero when nonempty.
At most $N-\lfloor N/3\rfloor$ slots can be occupied since
the first states are spaced by $2^{E+1}$ and none is
divisible by three. The latter follows from the incoming
odd step.

To refine this bound, either prepend or append a digit.

* Prepending changes $D$ to $D'=D+p_e$ and intersects
  $[l,h]$ with $[D',D'+W]$.
* Appending changes $D$ to $D'=D+p_e$ and intersects
  $[l+p_e,h+p_e]$ with $[0,W]$.

An empty intersection contributes zero. At a fixed node every
occurrence has exactly one preceding digit and one following
digit. Both sums of child bounds are valid, so take the
smaller of them and the slot bound. At $i=j$ stop with the
slot bound. Stopping earlier or skipping a test can only
weaken the estimate. This recursive upper bound depends
only on $(i,D,l,h)$, though the different words reaching
that configuration are counted with multiplicity. At most
$j$ digits on either side of the center have been read.

## 4. The simultaneous slot test

For small $N$ we take a further minimum, computed as follows.
The exponent sum is recovered as $E=i+(iP-D)/Q$.

**Earlier end.** For each possible list $f_1,\ldots,f_7$
of the seven digits immediately before the word, in reverse
order, put $S_t=f_1+\cdots+f_t$. The first state's residue is
$$
 x_{\rm first}\equiv\sum_{t=1}^7 3^{t-1}2^{-S_t}\pmod{3^7}.
$$
This follows by composition, since all powers of two are
invertible modulo $3^7$. Propagate the seven ideal steps
backward to determine the interval of first heights for
which they all fit. Keep this residue if that interval
intersects $[l-D,h-D]$ in the scaled units. The resulting
set is $B$.

**Later end.** Enumerate the odd inputs $1+2a$ with
$0\le a<2^{11}$. Each determines the first twelve shortened
decisions since equal parities at one step remove a factor
of two from a difference. In scaled units the ideal increment
is $P$ for an odd decision and $-Q$ for an even one. Test
the height constraint only at the odd inputs among these
decisions. Thus we take a superset of the possible choices,
even if the last halving run is incomplete. Keep $a$ in a set
$F$ if some initial height in $[l,h]$ passes. The assumptions
on the original window provide all the visits used here.

For each possible label $a$ in $F$, keep slot numbers $q$
with $a+3^i q\bmod 2^{11}\in F$. Independently for each
$b'$ in $B$, keep the numbers with
$b'+2^{E+1}q\bmod 3^7\in B$. By the pair of difference
equations at the start of this note, the actual occupied
slots must be contained in **one intersection** of these two
lists. The maximum intersection size over the possible
initial labels is therefore an upper bound. The implementation
uses integer bit masks with bit zero representing the first
occupied slot. It first tests $N\le8$ and, if needed,
repeats the calculation with $N\le36$.

## 5. Large periods

For $s>2^{320}$ let $k$ be least with $3^k\ge2m$. Then
$k\le21000$ and $3^{k-1}<8230s^2$. For $k\le1024$ the
certificate checks $2A_k<2^{320}$ or
$4\cdot8230 A_k^2<3^{k-1}$. Thus there are fewer than
$s/2$ all-low windows, by endpoint spacing. This gives
$H>s/2050$.

For $k>1024$, the checker establishes
$A_i\le2^{5+0.765i}$ through 1023, and $A_{1024}\le
2^{0.765\cdot1024}$. Splitting into pieces proves the first
bound for all $i$. Count $k$-digit windows with low endpoints
and $t\le k/2048$ high interior states. Given the $t$ locations
there are at most $t+1$ low runs. For each intervening run
of $h'\ge1$ high states the sum of the $h'+1$ digits from low
to low is at most $5h'$, since
$$
 (h'+1)\log_2 3+\log_2 R+(h'+1)/(2m)<5h'+1 .
$$
Encoding their partial sums as a subset gives at most $2^{5h'}$
choices. As the two endpoints are low, each full word has
at most one occurrence by endpoint spacing. The count is at most
$$
 2^{5+0.765k}\sum_{t\le k/2048}\binom kt\,2^{10t}
 \le 2^{5+(0.765+23/2048)k}
 < 2^{5+0.777k}<s/4.
$$
Insert the factor $2^{21(k/2048-t)}\ge1$ in the sum and
use $(1+1/2048)^{2048}<4$. The last inequality follows from
the lower bound on $s$ at $k=1025$ and $2^{1.554}<3$.
The other windows number at most $2H+2048H$ by counting
high endpoints and incidences of high interior states.
Thus $H>3s/(4\cdot2050)>s/4000$.

## Reproduction

Run the following from the repository root with Python 3.10
or later and assertions enabled.

```bash
python3 experiments/cycle_height_packing.py
```

All logarithm and power tests use integers. The bounds on
$2^{y/Q}$ in units of $2^{64}$ are obtained by taking forty
successive square roots of 2 with outward rounding and then
multiplying the selected bounds according to the bits of $y$.
The earlier logarithm-series and path-counting routines are
imported from the companion checkers.
