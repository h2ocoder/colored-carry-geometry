# Ternary information and the missing shift constraint

16 December 2026 · [Exact checker](../experiments/decode_ternary.py)
· [Signed dynamics](Gaps-dense.md) · [Both residues](Gaps-signed.md)

For two odd paths $x,y$ with simultaneous exponents $a,b$, write
$$
 x'=(3x+1)/2^a,\qquad y'=(3y+1)/2^b,\qquad e=d+b-a.
$$
The current discrepancy is $d$, the next is $e$. With
$d^\pm=\max(\pm d,0)$ let
$$
 z=2^{d^+}y-2^{d^-}x,\qquad
 E(d)=2^{d^+}-2^{d^-},\qquad T=a+d^--e^-.
$$
Then
$$
        2^T z'=3z+E(d),\qquad
        a=T-d^-+e^-,\qquad b=T-d^++e^+.                     \tag{1}
$$
These variables are the physical signed differences. On a true
inverse-shift comparison $y_i=x_{i+\ell}$. Here we test what
can be recovered **before** that identification.

* Even the exact signed state and arbitrarily many ternary digits
  of the two rows' past can admit exponentially many paired futures.
  This still holds with odd exponents at most three, equal total
  counts, discrepancy sum one and identical signed endpoints.
* Even closing the signed recurrence and both rows separately
  admits a false identification. We give two positive rational
  cycles with equal exponent histograms and an integer signed
  difference at *every* position. Their individual reduced
  denominators grow exponentially. The exponent cap is five.
* A scalar test using the entire phase comparison detects the
  latter construction. It also gives a lower bound for the
  maximum signed difference in a true comparison.

Neither construction gives a nontrivial integer cycle.

## 1. Exact local alternatives and simultaneous past

For a nonzero integer $3z+E(d)$ put $K=v_2(3z+E(d))$.
Since $z'$ is odd exactly when $e\ne0$, the choices are

* $T=K$ and any $e\ne0$ for which both exponents in (1) are positive,
* $|d|+1\le T<K$ and $e=0$.

When the argument of the valuation vanishes one may use only
the second alternative, with $K=+\infty$. Additional alphabet
restrictions can be applied to $a,b$ afterwards. At three the
recurrence specifies $2^Tz'\equiv E(d)\bmod3$. In fact every
forward signed state is specified once the choices have been
made. No further local obstruction at three is hidden here.

**Lifting lemma.** Every finite string of the stated choices,
starting with an integer $z_0$ of the correct parity, lifts to
two paths of positive odd integers. Their initial values can also
be fixed modulo any specified power of three compatible with
the initial signed equation and with being units at three.
In particular a given realizable finite past of both rows can
be preserved, with its exponents and any specified ternary
precision on its starting values.

At the end choose odd integers $x_n,y_n$ on the prescribed line.
This is possible by the parity condition and one coefficient
being one. The integer parameter on that line changes the pair by
$(2^{d_n^+},2^{d_n^-})$ times the parameter. Use even parameter
changes to preserve oddness. Invert both paths over the rationals.
Equation (1) propagates the given $z_i$ backwards. The initial
$x_0$ is affine in this parameter with slope a power of two
divided by $3^n$. Thus integrality and the specified class modulo
$3^r$ can be imposed on $x_0$ by a congruence modulo $3^{n+r}$.
The signed equation gives the compatible class on $y_0$ and
makes it integral at three as well. Every intermediate value
has denominator dividing a power of three by backward iteration
and a power of two by forward iteration. Hence all are integers,
odd by the inverse equations and units at three by the forward
equations. Increase the parameter to make all values positive.
An earlier fixed history only requires increasing $r$ to cover
the divisions by three. The same proof works simultaneously
at any fixed auxiliary moduli coprime to six.

This concerns each finite history, with actual starts free to
change within the required classes. Fixing all ternary digits
of the two *individual* integers would already specify them.

## 2. A switch invisible at both signed endpoints

Start at $d=1$. The two paired words below both end at $d=1$.
Strings are chronological, beginning at the left.

| Choice | First row | Second row | Successive $T$ |
|---|---|---|---|
| A | 13113311 | 31111133 | 13112132 |
| B | 11331131 | 11133113 | 11232122 |

Each row uses 14 halvings. The eight incoming discrepancies
sum to two in both choices. A has two positions of magnitude
three, B has none, and all others have magnitude one. Both
induce exactly
$$
                       z'=(3^8 z+3449)/2^{14}.
$$
This follows directly from (1). In particular the choices
differ at the very first step despite having the same outgoing
signed value even there. Interchanging rows and negating all
discrepancies mirrors this construction at $d=-1$, with constant
$-3449$.

For any large odd $s,N$ with $0<N-s\log_2 3\le1$ there are
at least $2^{2\lfloor(s-1)/32\rfloor}$ paired paths of length
$s$ with this ambiguity. All have the same exact initial
and final $(z,d)$, with $z$ positive throughout. Both rows have
total $N$, and $\sum d_i=1$ with $|d_i|=3$ at fewer than
$s/8$ positions and $|d_i|=1$ elsewhere.

To build a cell use a switch, seven equal-row steps at $d=1$,
the pair $(3,1)$ changing to $d=-1$, a mirrored switch, seven
equal-row steps there, and $(1,3)$ returning to $d=1$.
In both sets of seven take $j$ leading threes followed by
$7-j$ ones, with $j=1$ or 2. Thus a cell has length 32,
discrepancy sum zero and row totals $46+4j$. Put
$n=\lfloor(s-1)/32\rfloor$ and $r=s-32n$. Insert $(r-1)/2$
extra $(1,1)$ steps in each of the two padding stretches of
the first cell. Append one pair $(a,a)$ with $a=1$ or 3.
Choose $a$ to make $k=(N-50n-r+1-a)/4$ integral. Then
$0\le k\le n$ for large $s$ since $50<32\log_2 3<54$.
Take $j=2$ for $k$ cells. The padding changes no switch.
Spacing the $k$ choices by the increments of
$\lfloor ik/n\rfloor$ keeps all cumulative halving counts
within a fixed bound of slope $\log_2 3$.

The composite signed map is $(3^s z+C)/2^N$ with identical
$C$ for all choices. A unique initial class modulo $2^{N+1}$
gives an odd terminal integer. Backwards and forwards as in
§1 make all intermediate signed states integral. All are odd
by (1) since every discrepancy is odd. Choose a sufficiently
large positive member of the class to make them positive
simultaneously. For any chosen past length $H$ impose also
$z\equiv-1\bmod 3^{H+1}$. Both initial rows can then be
$-1\bmod3^{H+1}$ at $d=1$, admitting $H$ incoming exponents
one in each row. Section 1 lifts every choice. Restricting
the A switches to any fixed small positive fraction of all
switch slots still gives exponentially many possibilities.

For an independent small example the checker starts at
$(z,d)=(2023,1)$ and exhibits two 41-step paths of 65 halvings
per row. The first pairs are $(1,1)$ and $(1,3)$. They meet
at $(3119,1)$ after 25 steps and end at $(1997,1)$.
Each uses four discrepancies of magnitude three. The open
paths do not impose cyclic agreement of their two rows.

## 3. A scalar constraint on genuine shifts

If $y$ is a permutation of $x$ and $\sum d_i=1$, then
$$
       \sum_{i<s}\log_2\left(1+\frac{z_i}{2^{d_i^-}x_i}\right)=1. \tag{2}
$$
Indeed the expression inside the log is $2^{d_i}y_i/x_i$.
If $0<\delta=N-s\log_2 3<1$ put
$U=\max_i z_i/2^{d_i^-}$. Then
$$
             U\ge\frac{2^{1/s}-1}{3(2^{\delta/s}-1)}
                 >\frac1{3\delta}.                            \tag{3}
$$
To see this put $c_i=\log_2(1+1/(3x_i))$. The sum of $c_i$
is $\delta$ by the return equation. If $3U\le1$, (2) is at
most $\delta$, impossible. For $3U>1$ the function
$\log_2(1+3U(2^c-1))$ on $c\ge0$ is concave by differentiation.
Apply it as an upper bound term by term and use Jensen's
inequality. Strict convexity of $2^c$ gives the final comparison.

## 4. Closed signed paths with the wrong identification

Here even a periodic **integer** solution of (1), with
$\sum d_i=1$ and matching exponent histograms in the rows,
does not force a valid gluing. For infinitely many coprime
odd counts $(s,N)$ with $\delta\asymp1/s$ there are exponentially
many such signed paths with $1\le z_i\le8725$. They arise from
pairs of primitive positive rational cycles with denominator
$2^{\Omega(s)}$ in each row. Both cycles have all states
comparable to $s^2$. They fail (3).

Use the three explicit loops in the [checker](../experiments/decode_ternary.py).
Each starts and ends at $(z,d)=(121,-1)$ and stays in
$d\in\{\pm1,\pm3,\pm5\}$. The checker stores the incoming
discrepancies, with digit $j$ meaning $2j-5$. From these one
recovers every transition by the valuation in §1. Both rows
use only $1,3,5$ with identical counts of each exponent within
each loop. The last column is the first row's count of the
cyclic pair 51 minus the second row's count.

| Loop | Steps | Halvings | $\sum d_i$ | Maximum $z$ | Difference at 51 |
|---|---:|---:|---:|---:|---:|
| A | 78 | 124 | 0 | 3085 | 1 |
| B | 366 | 580 | 0 | 6563 | 3 |
| C | 129 | 205 | 1 | 8725 | 2 |

Concatenate one C with $p$ copies of A and $q$ copies of B.
All row words begin with one, so the last column adds under
concatenation and also rules out cyclic identification.
We need
$$
 (s,N)=(129,205)+p(78,124)+q(366,580).
$$
The two count vectors have determinant $-144$ and their ratios
straddle $\alpha=\log_2 3$. It suffices to take large coprime
counts with $(s,N)\equiv(129,205)\bmod144$ and
$N-\alpha s\asymp1/s$ positive. Then $p,q$ are positive
integers each comparable to $s$.

For completeness take successive convergents $r'/u'<\alpha<r/u$,
in that chronological order. Impose $(s,N)=a(u,r)-b(u',r')$
in the desired classes using unimodularity. Choose
$1\le b\le144$ in its class and bounded $a>b$ coprime to $b$
in its own class. The residues cannot share a prime divisor
of 144 since 129 and 205 are coprime. For the remaining prime
divisors of $b$ impose $a\equiv1$ by CRT. These choices range
over a finite set. Thus $s\asymp u$ and the errors add,
with $1/(u+u')<\alpha u'-r'<1/u$ and $0<r-\alpha u<1/u$.
This gives all the count assertions.

Arrange A and B by the increments of $\lfloor jp/(p+q)\rfloor$,
using A for one. Keep the first half fixed. In the second half
independently interchange disjoint neighboring unlike pairs.
There are linearly many such pairs since the proportions stay
bounded away from zero and one, giving bounded runs. These
choices give distinct signed paths since AB and BA differ,
as is also checked directly. Every prefix still has bounded
drift, by the floor rule, the bounded total drift and the fixed
sizes of the three loops.

Each row therefore defines a positive rational cycle of least
odd period $s$ by the [return formula](Denominator-83.md).
The period follows by coprimality, and bounded prefix drift
gives states $\asymp s/\delta$ at every rotation. The rescaled
difference of these two cycles must be the prescribed $z$.
Both solve (1) periodically and the slope over a turn is
$3^s/2^N<1$. This proves every stated integer difference.
For large $s$ the uniform upper bound on $z_i$ contradicts
(3), as claimed, if one identifies the rows.

Finally the fixed initial A and B interval of length
$L=\lfloor(p+q)/2\rfloor$ loops has two identical subwords of
$t=\lfloor L/3\rfloor$ loops. In fact there are at most $t+1$
such subwords, by the $t$ thresholds of the initial fractional
phase for the successive floor sums. There are more starts.
Thus each row contains distinct odd starts with the same
$\Omega(s)$ subsequent exponents. Subtracting the equations
with their common reduced denominator $h$ gives a nonzero
integer numerator difference divisible by $2^{\Omega(s)}$.
Its size is $O(hs^2)$, proving $h=2^{\Omega(s)}$. The two
rows necessarily have the same denominator since their
rescaled difference is integral and both denominators are odd.

These examples isolate the missing global condition. A decoder
seeing the whole signed recurrence can test a proposed shift
by comparing the two full words. The failure proved here
concerns local prediction and replacing that final comparison
by separate row closure with the stated aggregate conditions.

## 5. What two adjacent signed observations determine in a genuine return

The preceding negative results concern fixed initial information or
separate row closure. With a simultaneous observation at the **next**
time one can recover much more in the actual inverse shift.

Use the [coprime counts and notation](Gaps-dense.md) with
$0<\ell<s$, $\ell N=Ps+1$, $K=3^\ell/2^P$, common denominator
$h$ and $y_i=x_{i+\ell}$ for the **second rational row**.
In this section $Z_i=h z_i$ is the integer signed numerator, so
$$
           2^{T_i}Z_{i+1}=3Z_i+hE(d_i).
$$
Suppose $K>1$, equivalently $\delta<1/\ell$. The following
conclusions allow unbounded halving counts and any discrepancy
magnitudes.

1. At every position except at most
   $O((s/\ell)\log(2\ell))=o(s)$, the pair $Z_i,Z_{i+1}$
   recovers $T_i$ and $d_i$ by the test below.
   The exceptional positions can be marked as side information.
2. If $\delta\le1/(\ell+2s)$ there are **no exceptions**.
3. At these decodable positions it suffices to give the binary
   scale and four fractional mantissa bits of both positive
   numerators, their residues modulo $3^k$, and $h\bmod3^k$,
   for $k\ge1$ with $2\cdot3^{k-1}>B\ge\max_i|d_i|$.
   The local test leaves at most a sign ambiguity at nonzero
   even discrepancies. The shift identity resolves **all** such
   ambiguities at once. Supplying $T_i,d_i$ at the marked
   positions suffices to recover both complete words. This extra
   information, including the marks, takes $o(s)$ bits and
   vanishes entirely under the small-drift condition in item 2.

Here is the test. Call a position good if
$$
                Z_i/h > (4/3) 2^{|d_i|}.                       \tag{4}
$$
At a good position
$$
               9/4 < 2^{T_i} Z_{i+1}/Z_i < 15/4 .             \tag{5}
$$
For either positive integer $Z$, knowing $p=\lfloor\log_2 Z\rfloor$
and $\lfloor16Z/2^p\rfloor$ bounds its value in an interval of
ratio at most $17/16$. Thus all feasible powers $2^{T_i}$
are in an interval of ratio at most
$(5/3)(17/16)^2<2$. There is exactly one when the position is
good. With the full signed values, $E(d_i)$ and hence $d_i$
are now exact by (1).

With the truncated data compute
$$
              E(d_i)\equiv (2^{T_i}Z_{i+1}-3Z_i)/h\pmod{3^k}.
$$
The order of two modulo $3^k$ is $2\cdot3^{k-1}$ since
$v_3(4^j-1)=1+v_3(j)$ by binomial expansion. In particular
residue zero means exactly $d_i=0$. Otherwise for either
specified sign there is at most one allowed magnitude, by
testing $2^{|d_i|}\equiv1\pm E(d_i)$. For odd $d_i$ the
sign is already determined by $E(d_i)\equiv\pm1\bmod3$,
and a nonzero residue divisible by three implies even $d_i$.
In the latter case distinguish the two signs only when both
are admissible. At the congruence level alone both can occur.
For $k\ge2$, $E(2)\equiv E(-(1+3^{k-1}))\bmod3^k$ since
$2^{3^{k-1}}\equiv-1\bmod3^k$. A conservative $B=N$ always
works since $0<A_{i+\ell}-A_i<N$ and $0<P<N$. In a bounded
height ratio one may take
$B=\lceil\log_2(M/m)+\delta+1/s\rceil$ by the signed ratio
formula, where $M,m$ are the largest and least odd states.

**Removing every sign ambiguity.** Given all the $T_i$, put
$$
            g_i=\sum_{j=i}^{i+\ell-1}T_j-P .
$$
Then in a genuine comparison
$$
            g_i=d_i^+-d_{i+\ell}^- .                           \tag{6}
$$
Indeed telescope $T_j=a_j+d_j^--d_{j+1}^-$ and use
$\sum_{j=i}^{i+\ell-1}a_j=P+d_i$. Since $\sum d_i=1$
there is at least one odd discrepancy, known uniquely by the
ternary test or by the exceptional data. Starting with any
known $d_i$, (6) forces the negative part at $i+\ell$.
It distinguishes the two remaining candidates whenever there
are two, since one is positive and the other negative.
Coprimality of $\ell,s$ propagates this throughout the period.
Equation (1) now recovers every exponent. For arbitrary input
one must check all equations and the return after decoding.

**Real estimates.** Put $c_j=\log_2(1+1/(3x_j))$,
$\kappa=\log_2 K$ and
$$
 \lambda_i=\log_2\frac{2^{d_i^+}x_{i+\ell}}{2^{d_i^-}x_i}
            =\kappa+\sum_{j=i}^{i+\ell-1} c_j .
$$
Then $\sum c_j=\delta$, $\kappa=(1-\ell\delta)/s>0$
and all $Z_i$ are positive. For $d_i\le0$ the quantity
$Z_i/(h2^{|d_i|})$ equals $x_i(2^{\lambda_i}-1)$.
For $d_i>0$ it equals $x_{i+\ell}(1-2^{-\lambda_i})$.
Each $x_j$ is at least $(1-(2/3)^s)/(2^\delta-1)$,
by the [return sum](Gaps-obstruction.md#1-counts-and-phase-positions)
at that rotation since its $r$th weight is at least $(2/3)^r$.
In the case $\delta\le1/(\ell+2s)$ one has
$\kappa\ge2\delta$. For $s\ge5$ it follows that
$$
 \frac{Z_i}{h2^{|d_i|}}\ \ge\
 \frac{(1-2^{-2\delta})(1-(2/3)^s)}{2^\delta-1}
 \ge 2\cdot 2^{-1/5}(1-(2/3)^5)>4/3 .
$$
No coprime counts with $s<5$ in the stated mean range have
this small drift. The two possibilities are $(N,s)=(5,3)$
and $(7,4)$.

For general $K>1$, the bounds $0<\kappa<1/s$ and the
[elementary logarithmic estimate](Drop-reset-height.md#1-a-sharper-elementary-height-estimate)
give $\kappa\gg\ell^{-11}$ and $\ell\to\infty$. We may
therefore assume $\lambda_i\le\kappa+\delta<1$.
At a failure of (4), take the controlling endpoint $j=i$
or $j=i+\ell$ in the two formulas above. Since
$1-2^{-\lambda_i}\ge\lambda_i/2$,
$$
   \lambda_i\le 8/(3x_j)=8(2^{c_j}-1)\le8c_j .
$$
Consider any $\ell$ consecutive starting positions. For failures
with $j=i$, list their starting positions in decreasing order.
At each such failure $8c_i$ is at least $\kappa$ plus all the
previously listed $c$ values, since they lie in the current
window. For failures with $j=i+\ell$, instead list the starts
in increasing order. Again all earlier controlling endpoints
are in the current window. In either list the sum, initialized
at $\kappa$, grows by a factor at least $9/8$ at each addition
and ends at most $\kappa+\delta$. Each list has
$O(\log(2\ell))$ entries. Partitioning the period proves
the exceptional count. Since $s\ll\ell^{11}$, spelling out each
exceptional index and its $T_i,d_i$ uses a total of
$O((s/\ell)\log^2(2\ell))=o(s)$ bits.

The test uses two adjacent observations. It gives no prediction
of the next observation from the present one alone. In particular
the eight-step switch is compatible with this distinction.

Run python3 experiments/decode_ternary.py. The checker verifies
the switches, actual integer lifts and closed loops. For the
word C followed by A and nine copies of B it finds two distinct
3,501-step rational rows, each with 5,549 halvings and a reduced
denominator of 5,545 bits. Their rescaled differences are integers.
The checker separately tests §5 on genuine shifted returns.
At $(s,N)=(306,485)$ take the floor increments of $iN/s$
and sort the first 15 into increasing order. All 306 positions
pass the real threshold and the truncated residue test leaves two
sign options at 12 positions. This is a count of congruence
options before imposing other constraints. The propagation (6)
resolves all 12 and reproduces the full exponent word.
