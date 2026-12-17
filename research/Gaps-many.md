# A fixed number of mismatches cannot cover a long arc

16 December 2026 · [Exact identities and tests](../experiments/gaps_many.py)
· [Two-gap residues](Gaps-signed.md) · [Previous phase estimate](Denominator-phase.md)
· [Rational examples passing every pairwise spacing test](Gaps-combinatorial.md)

Consider a primitive positive rational Collatz return with $s$ odd
steps, $N$ halvings and common reduced denominator $h$.
Assume $\alpha=\log_2 3<N/s<2$. Write $g=\gcd(N,s)$.
For each $0<\ell<s$ satisfying $\ell N\equiv g\bmod s$, let
$k_\ell$ count the cyclic windows of $\ell$ consecutive odd steps
whose halving sum differs from $\lfloor\ell N/s\rfloor$.
Let $\bar k$ be the average over these $g$ shifts.

**Theorem.** For any sequence of such primitive returns with
$s\to\infty$ and $\bar k=O(\sqrt s)$,
$$
                   \liminf\frac{\bar k\log_2 h}{N}\ \ge\ \frac12.   \tag{1}
$$
In particular, in any sequence of nontrivial positive **integer**
cycles with least odd periods tending to infinity,
$$
                    \frac{\bar k}{\sqrt s}\longrightarrow\infty.
$$
There is no exponent cap. For coprime counts there is only one
shift. In the general case the second statement concerns the
average. Section 4 also gives a result for individual shifts.

The constant in the earlier square-root bound can therefore be
made arbitrarily large for sufficiently large integer periods.
The proof is ineffective. It gives neither a rate of divergence
nor a finite period from which a given improvement holds.
It leaves open integer cycles with sufficiently dense mismatches.

## 1. Sparse sums at binary cuts

All logarithms below are binary. Fix $r$ and $\eta>0$. Let
$B\ge1$ be an integer, $U\ne0$ an integer, and $h$ a positive
integer prime to six. Consider
$$
 W_c=U+h\sum_{t_j<c}\epsilon_j b_j,\qquad
 b_j=2^{t_j}3^{-v_j},\quad
 0\le t_j<B,\quad 0\le v_j\le B,\quad \epsilon_j=\pm1,
$$
with $d\le r$ terms. Cuts include **all** terms of the same
binary exponent together. Assume $W_c\ne0$ at every integer
$0\le c\le B$ and $v_2(W_B)\ge B$. Then
$$
           (1-\eta)B\le\log|U|+d\log h+C_{r,\eta}.                \tag{2}
$$
In particular an earlier exact cancellation followed by a late
term cannot be ignored. It is precisely the nonzero-cut hypothesis
that will prevent that exception.

**Proof.** The case $d=0$ follows by divisibility. Otherwise suppose
a sequence violates (2) by an unbounded amount. Pass to a subsequence
with $B\to\infty$, fixed $d$ and signs, and
$\log|U|+d\log h\le(1-\eta)B$. Take a rational linear subspace of
minimal dimension containing infinitely many of the tuples
$(U/h,b_1,\ldots,b_d)$, and restrict to it. On this subspace no
further nontrivial fixed linear relation holds infinitely often.

We use the [p-adic Subspace Theorem, Evertse's notes, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1)
in the rational coordinate form [recalled here](Successor-width.md#1-the-valuation-estimate).
For a coordinate basis on the chosen subspace and a fixed basis of
rational linear forms at each place $\infty,2,3$, the product of
all their local absolute values cannot be $\le 2^{-\epsilon B}$
infinitely often for any fixed $\epsilon>0$, provided the basis
vector has coordinates integral outside two and three and height
at most $2^{O(B)}$ after clearing denominators. Indeed clearing
powers of two and three leaves the product unchanged, and dividing
by the integer gcd can only decrease it. The theorem would force
a recurring proper subspace. In dimension one the same assertion
follows from the product formula. Below, heights are bounded as
required by clearing $3^B$ and using the assumed size bounds.

If $U/h$ is independent of the $b_j$ on the subspace, take a
basis consisting of this coordinate and a subset of the $b_j$.
Scale the whole basis by $h$ to obtain $(U,hb_{i_1},\ldots,hb_{i_m})$.
Use the coordinate forms except at two, where the first is replaced
by $W_B$. This is an invertible replacement because its coefficient
on $U$ is one. Each $b_j$ has product of absolute values one at
the three places. The resulting product is at most
$|U|h^m2^{-B}\le 2^{-\eta B}$, a contradiction.

Otherwise choose a basis of the subspace coordinates consisting
only of $b_i$. For any fixed nonzero linear form $L$ in this basis
and any basis coordinate $b_i$ occurring in it, we have
$$
              |b_i|_p\le |L|_p\,2^{o(B)},\qquad p=\infty,2,3.     \tag{3}
$$
Indeed replace the $i$th coordinate form by $L$ at that place only.
The product is exactly $|L|_p/|b_i|_p$, so the preceding argument
applies. Only finitely many forms will be used.

Now divide the basis into low and high binary exponents.
The division is justified by the following three observations.

* Apply (3) to $L=b_j$ for any original coordinate. Every basis
  term in its expansion has $t_i\ge t_j-o(B)$ at two. At infinity
  and three together, $2^{t_i}=|b_i|_\infty |b_i|_3\le
  2^{t_j+o(B)}$. Thus the expansion preserves $t_j$ up to $o(B)$.
* For $L=U/h$ the same last two places give
  $2^{t_i}\le |U|2^{o(B)}/h$ because $|U|_3\le1$ and $|h|_3=1$.
  All its terms have $t_i\le(1-\eta)B+o(B)$.
* For $L=W_B/h$ the place two gives $t_i\ge B-o(B)$ for
  every basis term. This form is nonzero by hypothesis.

Pass to limits for the finitely many $t_j/B$. Choose a number
$\tau$ strictly between $1-\eta$ and 1, different from every limit.
We may assume $0<\eta<1$. At $c=\lfloor\tau B\rfloor$ all the
terms in $W_c/h$ lie in the low part of the basis, and all the
remaining summands lie in the high part. Since $W_B/h$ has only
high terms, $W_c=0$ for every sufficiently late tuple. This is
the forbidden cut and proves (2).

## 2. Why no cut can vanish in a primitive return

Write $x_i=y_i/h$ at the odd positions. Then $y_i$ are distinct
positive odd integers prime to three and
$2^{a_i}y_{i+1}=3y_i+h$. These statements follow from the
[rotated return formula](Denominator-83.md#1-the-family-and-why-it-tests-cancellation).
Let $A_i$ be cumulative halving counts, extended by $A_{i+s}=A_i+N$.
For **any** shift $0<\ell<s$ choose $1\le P<N$ and set
$$
 d_i=A_{i+\ell}-A_i-P,\qquad p=(d_i)_+,\quad q=(-d_i)_+,\quad
 X=2^p y_{i+\ell},\qquad Y=2^q y_i .
$$
Run the shortened integer map $T_h(z)=(3z+h)/2$ for odd $z$,
$z/2$ otherwise. Let $n_Z(c)$ count odd inputs among the first
$c$ decisions from $Z$. Direct iteration gives
$$
 \frac{2^c T_h^c(Z)}{3^{n_Z(c)}}=
     Z+h\sum_{\substack{0\le t<c\\T_h^t(Z)\ \mathrm{odd}}}
                   \frac{2^t}{3^{n_Z(t)+1}} .
$$
Subtract the two identities. The difference $W_c$ on the right
has $U=X-Y$ and $v_2(W_c)\ge c$. All shortened states on either
path are units at three. Thus $W_c=0$ would force equal odd
counts by the three-adic valuation and then equal actual states.
Before both initial powers of two have been removed, positive
cuts have unequal odd counts, since one path began odd.
At cut zero the starts differ. After both have been removed the
positions in the shortened cycle are separated by
$A_{i+\ell}-A_i-p+q=P$ modulo $N$. Its least period is $N$,
since a shorter period would repeat an odd state within the
least odd period. This excludes every vanishing cut.

For a segment of $L$ odd steps take
$$
 B=\min\{p+A_{i+\ell+L}-A_{i+\ell},\ q+A_{i+L}-A_i\}.
$$
Only the first $L$ odd inputs of either path can contribute before
$B$. For odd index $j$ starting at zero the two binary exponents
differ by $d_{i+j}$, with common ternary denominator $3^{j+1}$.
If they agree, the corresponding terms cancel at **every** cut.
If $d$ is the number of nonzero discrepancies in this segment,
at most $2d$ individual terms remain. Their ternary exponents
are at most $B$ since an odd input at bit $t$ has index at most
$t$. Consequently, for fixed $r$, whenever $d\le r$,
$$
      (1-\eta) B\le \log|2^p y_{i+\ell}-2^q y_i|
                          +2d\log h+C_{2r,\eta}.                 \tag{4}
$$
There is no constraint on the size of a mismatch, on the distance
between mismatches, or on which track gets ahead. This also works
for segments longer than one period.

## 3. A local and a global estimate

For the rest of the proof take $P=\lfloor\ell N/s\rfloor$ or
$\lceil\ell N/s\rceil$. Write
$$
 e_i=A_i-\lfloor iN/s\rfloor,\quad f_i=e_i-\min e,\quad R=\max f,
 \qquad u_i=\min(f_i,f_{i+\ell}).
$$
Put $\Delta=N-\log(2^N-3^s)$ and $H=\log(sh)+\Delta$.
The [return sum bound](Denominator-phase.md#2-length-available-after-an-individual-mismatch)
gives $y_i<2^{R-f_i+H}$. Since
$d_i=f_{i+\ell}-f_i+\sigma_i$ with $|\sigma_i|\le1$,
both $f_{i+\ell}-p$ and $f_i-q$ are within one of $u_i$. Thus
$$
 \log|X-Y|\le R+H-u_i+1,\qquad
 B\ge LN/s+u_{i+L}-u_i-2 .
$$
For the second estimate expand each difference of $A$ into its
floor part and the change in $f$. Substitution in (4) proves
$$
 (1-\eta)(LN/s+u_{i+L})+\eta u_i
       \le R+\Delta+\log s+(2d+1)\log h+O_{r,\eta}(1).          \tag{5}
$$
This local condition keeps the phase level at both ends. For
$h=1$, any interval longer in nominal bits than
$(1+\epsilon)(R+\Delta+\log s)$ must eventually contain more
than any prescribed fixed number of mismatches, for fixed
$\epsilon>0$ as $s\to\infty$.

Let $k$ count the mismatches in one period at this shift. We have
$k\ge1$, since otherwise differencing the discrepancies gives
a periodic exponent word. For any fixed positive integer $r$
take $L=\lfloor rs/k\rfloor$. Some cyclic segment contains at
most $r$ mismatches by averaging over starting positions. Hence
$$
 (1-\eta)\frac{rN}{k}
       \le R+\Delta+\log s+(2r+1)\log h+O_{r,\eta}(1).          \tag{6}
$$
The [elementary logarithmic estimate](Drop-reset-height.md#1-a-sharper-elementary-height-estimate)
gives $\Delta=O(\log s)$ uniformly. Consequently for **any**
sequence of these shifts on which $k(R+\log s)=O(N)$ we have
$$
                \liminf k\log h/N\ge 1/2.                       \tag{7}
$$
Indeed multiply (6) by $k/(rN)$ and first take a lower limit
as $s\to\infty$. The $R+\Delta+\log s$ cost is bounded by a
fixed constant divided by $r$. The remaining constant vanishes
because $k/N=O(1/\log s)$. Now take $r$ arbitrarily large and
$\eta$ arbitrarily small. No growing-dimensional version of the
Subspace Theorem is used.

For inverse shifts the [level-count inequality](Denominator-phase.md#1-a-weighted-count-of-the-levels-reached-by-mismatches)
gives $R\le\bar k$. To recall the reason, group the indices by
$iN\bmod s$ in increasing phase order. Every level $0,\ldots,R$
occurs because $f$ falls by at most one per time step. On entering
a new phase, each previously unseen level costs an incoming
mismatch averaged over all $g$ possible shifts. At the wrap, each
source can match at most one chosen representative of distinct
initial levels, losing at most one unit in that average. Thus
$R+1\le1+\bar k$. Use (7) at a shift of least count
$k\le\bar k$ to obtain (1). If the claimed integer divergence
failed there would be a subsequence with bounded $\bar k/\sqrt s$,
contradicting (1) at $h=1$.

## 4. Individual shifts and compressed phase patterns

Put $M=|\ell N-Ps|$. In traversing indices by $\ell$, the
level $f$ changes only at a mismatch or one of the $M$ exceptional
floor increments. If $M>0$ every circuit has at least one such
increment by summing the floor differences around it. If $M=0$,
there may be many constant circuits, so the following bound is
claimed only for $M>0$. Each nonconstant circuit visits at most
as many distinct levels as its number of changes. Charge each
constant circuit to one exceptional floor increment. This gives
$R+1\le k+M$. Hence an integer cycle must satisfy
$$
     k(k+M+\log s)/s\longrightarrow\infty\qquad(M>0).           \tag{8}
$$
The assertion means uniform divergence over the allowed shifts
along any such sequence of cycles. It follows from (7) by
subsequence contradiction. In particular every shift with
$0<M=O(\sqrt s)$ has $k/\sqrt s\to\infty$.

For coprime counts there is another interpretation. List the
levels $e_i$ by phase $j=iN\bmod s$, giving a list $F_j$.
Extend it by $F_{j+s}=F_j+1$. Then the mismatch count for
$\ell N\equiv t\bmod s$, $1\le t<s$, with the floor choice of
$P$ is exactly the number of failures of $F_{j+t}=F_j$ on
one turn. Thus **no step size $t=O(\sqrt s)$ can predict all
but $O(\sqrt s)$ levels**, even if step one fails everywhere.
An example with every first comparison failing is in the
[checker](../experiments/gaps_many.py). It is exactly predicted
except at one position by step two, and has no cancellation.

This last test is adaptive. It can detect densely mismatched
first shifts, but requires a sparse comparison at some other
shift. Simultaneous density at every useful shift remains open.

For the last example let $N,s$ be odd coprime counts and
$b=(N-s)/2$. Take $A_i=i+2\lfloor ib/s\rfloor$.
At the first inverse shift, $\ell b\equiv(s+1)/2\bmod s$,
so the discrepancies are $-1,1$. At the second the step in
the $b$ phases is one, leaving exactly one discrepancy of two.
The [one-discrepancy subtraction](Successor-cancellation.md#1-a-shift-determined-by-the-total-counts)
then gives $\gcd(C,D)\mid 2^2-1$ and hence $\gcd(C,D)=1$.
This last argument is exact at finite counts.

Run python3 experiments/gaps_many.py. It checks the nonvanishing
binary cuts and the signed identity directly against shortened
iteration for every primitive word up to rotation through 14
halvings in the stated range. This gives 599 words, 54,352
arcs of $s+1$ steps and 805,072 positive cuts. It verifies the
last example for $(N,s)=(65,41)$ and $(24727,15601)$.
See [the dense case](Gaps-dense.md) for a different obstruction
when many mismatches persist.
