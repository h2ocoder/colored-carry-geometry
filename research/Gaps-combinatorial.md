# The square-root mismatch scale survives all pairwise spacing tests

16 December 2026 · [Exact checker](../experiments/gaps_combinatorial.py)
· [Phase lower bound](Denominator-phase.md)
· [Spacing](Drop-spine-spacing.md) · [CRT fit](Successor-balanced.md)

The lower bound of order $\sqrt s$ for the inverse shift cannot
be improved in order using just the following combination of
necessary conditions. We construct **rational** counterexamples
to that strategy, with a polynomially large minimum, small
positive drift and only exponents one and two.

**Theorem.** Take sufficiently large upper convergents $N/s$ of
$\alpha=\log_2 3$. There are positive rational cycles of least
odd period $s$ and total halving count $N$ such that

* For every $1\le t<s$ and $0<\ell<s$ with
  $\ell N\equiv t\pmod s$, the number $k_t$ of cyclic windows
  of $\ell$ exponents whose sum differs from
  $\lfloor\ell N/s\rfloor$ satisfies
  $|k_t-t|=O(\sqrt s)$, uniformly. In particular
  $k_1=\Theta(\sqrt s)$.
* All distinct pairs of states of the shortened map, including
  the even states, satisfy
  $$
            |x-y|\ge\sqrt s\,2^{v_2(x-y)}3^{v_3(x-y)}.
  $$
* The minimum $m'$ and an odd integer $m$ satisfy $m'\gg s$,
  $0<|m'-m|<2^{-\Omega(\sqrt s)}$. The same $\gg\log s$ odd
  exponents on each side of the minimum give a genuine integer
  path through $m$ with the other states strictly larger than $m$.
* The peak divided by the minimum is $2^{\Theta(\sqrt s)}$.
  The common reduced denominator is exactly $D=2^N-3^s$.

An initial segment of the phase shifts can therefore have few
mismatches even with simultaneous binary, ternary and real
separation at every pair. No statement is made about arbitrary
weighted sums or about integer closure.

## 1. The exponent word

Write $n=\lfloor\sqrt s\rfloor$, $a=N/s$, $\delta=N-s\alpha$,
so $0<\delta<1/s$. Let $F_i=\lfloor ia\rfloor$. Set
$$
 p=4000n,\quad b=7p,\quad H=F_b-11p,\quad
 r=\left\lceil H/(5-3a)\right\rceil,\quad e=s-3r .
$$
Here $H=(7\alpha-11)p+O(1)>370n$ for large $s$, and $r=O(n)$.
Since $0<5-3a<1$, $5r-\lceil3ra\rceil=H$ and $F_e-H=N-5r$.

Use $p$ blocks on the left and $r$ blocks on the right.

| Part | Allowed words | Sum |
|---|---|---:|
| Left, positions $[0,b)$ | 1121222 or 1122122 | 11 |
| Right, positions $[e,s)$ | 122 or 212, with final block 122 | 5 |

In the middle $[b,e)$ use the increments of $F$ with sparse
changes. Start at $j_0=b+3$, $j_{i+1}=j_i+n+i$, keeping
all positions $j_i$ for which $j_i+12\le e$. These markers
have distinct spacings in $[n,2n)$, since $j_n>s$.
Replace the 12 letters starting at each $j=j_i$ by a word of
the same sum, beginning with 21112 and having only twos
after that except for ones at zero-based offsets 6 and,
if needed, 8. This works since $F_{j+12}-F_j$ is 19 or 20.
The only occurrences of 111 fully in the middle are now at
$j_i+1$, because the floor increments have no consecutive ones.

Let $A_i$ be the sum of the first $i$ exponents. Then $A_s=N$,
and $A_i=F_i-H$ outside $O(n)$ exceptional indices in one turn.
The window discrepancy is exactly the usual floor carry of
adding $t$ to $iN\bmod s$ except when an endpoint is exceptional.
There are $t$ carries by coprimality. This proves the simultaneous
estimate on $k_t$.

No common cyclic subword at distinct positions can have length
$42n$ or more, for the choices on the sides made in §3.
Indeed a repeated word wholly in the middle of length $6n$
would contain two consecutive full markers, whose spacing
determines their location. A length-$6n$ word wholly in the
middle cannot match one wholly on a side, since the exponent
sums there differ from the corresponding lengths times
$a,11/7,5/3$ respectively by $O(1)$ and these slopes stay
separated. On the sides §3 forbids even much shorter matches.
Split both copies of a word of length $42n<s$ at their crossings
of $0,b,e$. There are at most seven pieces after taking both
sets of cuts, so some piece has length at least $6n$.
Since the discrepancy for $t=1$ has sum one, a largest gap
between nonzero discrepancies has length at least $s/k_1$,
and the two shifted paths agree for at least $s/k_1-2$
exponents by differencing adjacent zero discrepancies.
Thus $k_1\gg n$.

## 2. The real and integer minima

The unique rational return through position zero is
$$
 m'=\frac{S}{3(2^\delta-1)},\qquad
 S=\sum_{i<s}2^{A_i}/3^i .
$$
The rotated raw numerators are odd units at three by the
first and last terms of the offset formula. This gives
exact exponents, and coprimality gives primitivity.
Put $h_i=i\alpha-A_i$. Every nonempty proper prefix has
$h_i>0$. On the left each block adds $7\alpha-11>0$,
with positive internal prefix gains. In the middle
$h_i=H+O(1)$. On the right read backwards from $h_s=-\delta$.
Each reverse block adds $5-3\alpha>0$. The last 122 has
positive reverse partial gains, while the smallest reverse
partial gain for 212 is $3-2\alpha$, compensated by
$5-3\alpha$ from the final block. This proves strict
minimality at zero by the forward slopes.

The geometric sums on the two sides give $1\le S=O(1)$,
so $m'\asymp1/\delta\gg s$. The actual base-two log ratio
of the state at $i$ to $m'$ is in $[h_i,h_i+\delta]$ by
summing the positive corrections $\log_2(1+1/(3x))$, whose total
is $\delta$. This gives the stated height estimates.

Choose all right blocks randomly and independently except the
final block, with equal probabilities. Choose the first
$f=\lfloor(\log_2 s)/40\rfloor$ left blocks independently
in the same fashion. Impose the $7f$ forward steps at the
integer $m$ by terminal oddness modulo $2^{11f+1}$, and the
$3f$ inverse steps from the right by integrality modulo $3^{3f}$.
Choose a lift modulo $3^{3f+1}$ keeping the earliest predecessor
a unit at three, as in [the exterior construction](Successor-balanced.md#1-choose-the-exterior).
This gives a class of modulus $s^{(11+3\alpha)/40+o(1)}$.

Set $\rho=2^{11}/3^7$. Using the first left option as baseline,
the second in block $j$ adds $c\rho^j$ to $S$, with $c=2^5/3^4$,
because only the weight after the fourth letter changes.
Let $S_0$ use baseline choices from $f$ onwards. Pick $m$
in the above class such that
$$
 z=\frac{3(2^\delta-1)m-S_0}{c\rho^f/(1-\rho)}
       \in[0.46,0.54].
$$
This interval for $m$ has length $\gg s\rho^f$ exceeding
the modulus for large $s$. All prescribed integer states off
center exceed $m$. Forward slopes exceed one. In reverse the
slopes $L$ exceed one by a fixed margin as shown above, and
the additive loss divided by $L$ is bounded by a convergent
geometric sum since reverse prefix slopes grow geometrically
in blocks. Hence every reverse state is $L(m-O(1))>m$.

For each left choice $d=0,1$ from block $f$ onward update
$z\gets(z-(1-\rho)d)/\rho$. Use groups of four blocks.
In each group the first digit is an independent fair bit.
Choose each of the next three greedily, taking one precisely
if $z>1/2$. This returns $z$ to $[0.46,0.54]$. Indeed the
first update stays in $[0.42,0.58]$, three greedy updates
suffice since $0.42/\rho^3>0.46$, and crossing the midpoint
lands in $[0.46,0.54]$, which is greedy-invariant.
Stop after the last full group ending at or before $p/2$
and fill all remaining left blocks independently at random.
The absolute error in $S$ is $O(\rho^{p/2})$, so
$|m'-m|=2^{-\Omega(n)}$ as an upper bound, using
$1/\delta=s^{O(1)}$ by the [elementary estimate](Drop-reset-height.md#1-a-sharper-elementary-height-estimate).
Strict positivity of the error follows from §5.

## 3. Short repetitions on the two sides

Read the right and left sides as one interval in chronological
order through zero. The only deterministic right block is
the last. Before the fit, each initial left block is fresh.
Thereafter at least one in every four successive left blocks
is fresh, with the other choices determined by the revealed
past. In particular, choose $m$ by a fixed rule given the
right side and initial left blocks.

If two distinct length-$L$ words inside this interval agree,
each full fresh block in the later word is forced by the
preceding letters. To see this even for overlapping words,
the equality fixes the letter at each new position to the
letter a fixed positive distance earlier. Hence it fixes the
whole block from its past. There are at least $L/28-O(1)$
full fresh blocks. Sequential conditioning bounds the match
probability by $2^{-L/28+O(1)}$. Consequently, with probability
$1-o(1)$ both of the following hold.

* Every repeated word within the interval has length below
  $100\log_2 s$ by the union bound over $O(s^2)$ pairs.
* Within $K\log_2 s$ letters of zero on either side the
  repeated lengths are below $100\log_2\log_2 s$, for any
  chosen fixed $K$, by the union bound over $O_K((\log s)^2)$
  pairs.

These events imply the assertions on word lengths in §1.

## 4. Spacing and denominator

Write $x_i$ for the odd states. The only other shortened states
are $2x_i$ when the incoming exponent is two. If two positions
are compared, their binary valuation of the difference is at
most twice the common future exponent length of the underlying
odd states plus two. For odd states this follows by removing
the common forward exponents and then the smaller of two
differing exponents. For even pairs there is one extra factor
of two, and mixed parity has valuation zero.

The ternary valuation is at most one plus the common past
exponent length at the preceding odd positions. In fact
a state $2^u x_i$, $u=0$ or $1$, equals
$(3x_{i-1}+1)/2^{a_{i-1}-u}$, where $a_{i-1}$ is the incoming
exponent. The effective exponent is one or two and can be
recovered modulo three. A match removes one factor of three
and reduces the comparison to the preceding odd positions.
For two states attached to the same $i$, both valuations
of their difference are zero.

Thus $P=2^{v_2(x-y)}3^{v_3(x-y)}\le2^{160n}$ by §1. Let
$X=\max(x,y)$. If $X<m'2^{200n}$ both positions are on the
sides at distance $\gg n$ from the middle. The first event
of §3 gives $P\le s^{400}$. If $X<m's^{500}$ both positions
are within $O(\log s)$ of zero by the block gains, giving
$P\le(\log_2 s)^{400}$ by the second event with sufficiently
large fixed $K$. These uses include enough room around the
positions to test the past and future matches.

For the lowest range $X<m's^{500}$ take the arc along the
sides or through zero, with $O(\log s)$ odd steps. The
uncorrected log gain has magnitude $\gg(\log s)^{-11}$
by the same elementary estimate, and the correction is at
most $\delta<1/s$. A pure halving has log gain $-1$.
Thus $|x-y|\gg X/(\log s)^{11}$, sufficient since $X\gg s$.
For $X\ge m's^{500}$ the case $\min(x,y)\le X/2$ is
immediate. Otherwise take the arc in linear order between
the two positions avoiding zero. Each state there is
$\gg X$, since the log heights are within a bounded additive
error of an increasing line, a constant and a decreasing
line on the three parts. Thus the total correction there
is $O(s/X)$, whereas the uncorrected log gain has magnitude
$\gg s^{-11}$. It follows that $|x-y|\gg Xs^{-11}$, which
suffices in both remaining ranges.

## 5. Keeping the exact denominator

We prove $\gcd(C,D)=1$ for a positive fraction $\gg1/s$
of the choices, where $C=3^{s-1}S$ and $D=2^N-3^s$.
Freeze everything except the final $n$ left blocks. These are
independent fair choices and they have no effect on the specified
integer, since it was chosen with the unassigned letters set to
baseline. All the estimates that follow are uniform in the frozen
choices.

The coefficients in $C$ of the free bits, in order, are
$2^{11j+5}3^{s-7j-5}$ for $p-n\le j<p$. For a modulus
$M$ coprime to six and $2\le M\le\exp(400(\log s)^2)$
(with natural logs here), they are units with common ratio
$2048/2187$. At any nonzero Fourier frequency modulo $M$, take
the centered representatives of the frequency times these
coefficients divided by $M$. Call them $x_i$ in order.
In every interval of $1+\lceil\log_{2187} M\rceil$ terms at
least one has $|x_i|\ge1/4235$. Otherwise all the integers
$2187x_{i+1}-2048x_i$ there vanish, so the first nonzero
numerator would be divisible by $2187^{\lceil\log_{2187} M\rceil}$
despite having magnitude below $M$.

The absolute Fourier coefficient of the distribution is
$\prod_i|\cos(\pi x_i)|$, at most
$\exp(-\Omega(n/(\log s)^2))$ by disjoint intervals.
By Fourier inversion every residue therefore has probability
$1/M+O(\exp(-\Omega(n/(\log s)^2)))$.

For primes $P\mid D$ up to $s^3$, truncate inclusion-exclusion
for avoidance after the smallest odd order at least $100\log s$.
This gives a lower bound. Every product modulus fits the above
range, and even multiplying the error by $\exp(400(\log s)^2)$
is negligible. The ideal truncated sum differs from the full
product by at most
$$
   \sum_{j\ge100\log s} (3\log s)^j/j! = O(s^{-10}),
$$
since the sum of reciprocal primes here is at most $3\log s$.
The product of $(1-1/P)$ is $\gg1/s$ by comparison of the
$j$th prime with $j+1$ and the fact that $D$ has $O(s)$ prime
factors. Primes dividing $D$ in $(s^3,s^{100}]$ cost $O(s^{-2})$
in total by the same Fourier estimate.

For any larger prime, condition on all but
$t=\lfloor100\log s/\log2187\rfloor$ consecutive free bits.
After multiplication by a unit, the variable sums are
$$
               \sum_{i<t} b_i 2048^i 2187^{t-1-i},
               \qquad b_i\in\{0,1\}.
$$
They are below $2187^t$ by a geometric sum and are distinct
by dividing out the first differing power of 2048 then reducing
modulo two. Each such prime therefore costs at most
$2^{-t}=O(s^{-9})$. Thus the conditional probability of complete
coprimality is $\gg1/s$.

The second, shallow event in §3 depends only on frozen blocks
and holds with probability $1-o(1)$. Thus it holds jointly
with complete coprimality with probability $\gg1/s$. The
unconditional failure probability for the first event in §3
is $O(s^{2-100/28})=o(1/s)$. The desired choices therefore
exist. For them $D>1$ by the elementary logarithmic estimate,
so $m'$ is not the integer $m$.

The result concerns the power of $s$ in the mismatch estimate.
It leaves open stronger constants and restrictions using the
actual integrality of differences or other combinations of
boundary values. The [many-gap argument](Gaps-many.md) shows
that actual integer closure does force a stronger order.

## 6. Finite check and its scope

Run python3 experiments/gaps_combinatorial.py. It uses smaller
construction constants, with $s=79335$, $N=125743$, $p=1700$,
$r=657$, $f=1$ and 178 markers. The integer $m=7869511$
has valid seven forward and three inverse steps. The true minimum
differs by less than $2^{-63}$, with the full 125725-bit reduced
denominator. The inverse shift 31867 has 29730 mismatches and
the longest repeated cyclic exponent word has length 782.

This finite check tests the digit construction, strict minimum,
exteriors, markers and shift counts. The asymptotic spacing
theorem uses sufficiently large counts and successful choices
on the two sides. The finite example fails even binary separation
at positions 0 and 21, which the checker also verifies.
