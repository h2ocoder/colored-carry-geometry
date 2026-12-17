# Four large rank losses must be far apart

16 December 2026 · [Constants and algebra](../experiments/rank_loss_spacing.py)
· [Earlier fixed windows](Successor-rank-loss.md)
· [High-rank integer exteriors](Rank-loss-exteriors.md)
· [Rational obstruction](Rank-rational-balanced.md)

For an odd integer $z$ coprime to six put
$R(z)=\prod_{p^e\parallel z}\pi(p)^e$ with $\pi(p)$ the prime index.
Call a position **marked** if $R(z)\le z^{9/10}$. Logs are natural.
Consider positive odd states $2^{a_i}x_{i+1}=3x_i+1$, starting
coprime to six. There is no bound on $a_i$ unless specified.

## What the fourth mark would cost

Let $m$ be a lower bound on all states from the first to the
fourth mark. Let $d$ count the odd steps between these positions,
$A$ their total halvings. Put
$$
 b=\frac{\log 11}{10\log(11/5)}=0.3041249\ldots,\qquad c=\log(3/2).
$$
As $m\to\infty$ the following statements hold uniformly.

* Four marks require
  $A\ge ((4b-1)/((1-b)\log 2)-o(1))\log m>0.448\log m$.
* If each $a_i\le4$, then
  $d\ge ((4b-1)/(c+(1-b)\log(16/3))-o(1))\log m>0.137\log m$.
* If all four marked values are at most $m^\theta$ for any fixed
  $\theta<3/(4(1-b))=1.0777796\ldots$, then $d/\log m\to\infty$,
  even with uncapped exponents.
* From a cycle minimum the fourth mark takes more than
  $0.767\log m$ forward odd steps, without a cap (§4).

For any hypothetical family of nontrivial integer cycles of odd
period $s$ and minimum $m\to\infty$,
$$
  \sum_{\text{marked }i}\log x_i\le(c/b+o(1))s,\qquad
  \#\{\text{marks}\}\le (1.333219+o(1))s/\log m.
$$
There is no effective numerical onset in these statements.
They give upper bounds on how many marks there can be. We have
no lower bound forcing even one from integer closure.
The finite examples in §§6–7 show both behaviors, including
four consecutive marks at 141-digit values. [Linear-period
rational returns](Successor-balanced.md) also separate small
real error from exact denominator cancellation.

## 1. A valuation bound at a fixed number of arbitrary positions

Let $0=i_0<i_1<\dots<i_{k-1}=d$ be **any** fixed number $k\ge2$
of positions, with possibly growing gaps. Here they need not be
marked. Write $x=x_0$, $A_i=\sum_{j<i} a_j$, $A=A_d$,
$[z]_S=\prod_{p\in S}p^{v_p(z)}$ for a fixed finite set $S$
of primes at least five. We prove
$$
 \sum_{j=0}^{k-1}\log[x_{i_j}]_S
       \le \log x+cd+o(\log x+d).                                \tag{1}
$$
We take the segment minimum to infinity. The number of positions
and the set $S$ stay fixed. In contrast to the
[fixed-window theorem](Successor-width.md), the distance between
the selected positions is unrestricted.

Use the rational coordinates
$$
 Y_i=2^{A_i}x_i/3^i=x+\sum_{j<i}2^{A_j}/3^{j+1}.
$$
For an arc $u<v$, define its positive integer offset
$$
 C_{uv}=\sum_{j=u}^{v-1}3^{v-1-j}2^{A_j-A_u}.
$$
Then $Y_v-Y_u=2^{A_u} C_{uv}/3^v$. With $\ell=v-u$ and
$B=A_v-A_u$, the bound $A_j-A_u\le B-(v-j)$ gives
$$
   C_{uv}\le 2^{B-\ell}(3^\ell-2^\ell),\qquad
   C_{uv}/2^B<(3/2)^\ell .                                     \tag{2}
$$

Suppose a fixed positive multiple of $\log x+d$ violates (1)
infinitely often. Pass to a subsequence with each marked-index
difference in $A_i$ bounded or tending to infinity. Among rational
linear subspaces containing infinitely many of the vectors of the
$k$ selected $Y_i$, choose one of minimal dimension and restrict
to its members. Thus no additional fixed nonzero linear relation
on this space holds infinitely often.

Select a coordinate basis on the subspace from the $Y_i$, including
$Y_0,Y_d$, and write the basis positions in increasing order.
The endpoints are independent. If $A$ tends to infinity this
follows from their 2-adic orders $0,A$. If $A$ is bounded, pass
to a fixed word. Then $Y_d=x+c_0$ for a fixed $c_0>0$ and their
ratio cannot be constant. Write $I$ for the ordered basis and
$(u,v)$ for consecutive positions of $I$.

Use the [p-adic Subspace Theorem in the form recalled here](Successor-width.md#1-the-valuation-estimate)
on the basis vector. At infinity take $Y_0$ and the successive
differences $Y_v-Y_u$ of the basis. At 2 and 3 keep the basis
coordinates. All $x_i$ are units at both places, so the entire
product over these three places equals
$$
     x \prod_{(u,v)} \frac{C_{uv}}{2^{A_v-A_u}}
          \ \le\ x(3/2)^d .                                    \tag{3}
$$
In particular the cost of a large halving count cancels even
if it lies inside a long unobserved gap.

At each $p\in S$ use the following forms. Cluster the $k$ selected
positions by bounded $A$-difference and keep one $Y_i$ of greatest
$p$-valuation per cluster. Within a cluster every pair has bounded
overlap of its valuations. Indeed $p^{\min(v_p(x_u),v_p(x_v))}$
divides $C_{uv}$, bounded there by (2). The discarded valuations
therefore sum to $O(1)$. The kept forms are independent on the
chosen subspace. Their 2-adic orders are $A_i$, separated by
differences tending to infinity. Any fixed rational relation
would have a unique term of smallest 2-adic order. Complete to a
basis with coordinate forms, which are $p$-integral. There are
only finitely many choices, so one may fix them on a subsequence.
The local product at $p$ is at most a constant times
$p^{-\sum_j v_p(x_{i_j})}$.

Multiplying the vector by $3^d$ clears denominators with no change
to the product. Dividing out its integer gcd can only decrease
the product by the product formula. The resulting primitive
height is at most $4^d x$ since $2^{A_i}x_i\le4^i x$. Hence
the supposed violation gives a product below a fixed negative
power of the height. The Subspace Theorem forces a recurring
proper subspace, contrary to minimality. This proves (1).
The same proof allows the right side with $cd$ replaced by
the maximum of the log of the product in (3) after removing $x$,
over all subsequences of the selected positions retaining both
endpoints.

## 2. From valuations to spacing

Put $\lambda_p=\log(p/\pi(p))/\log p$. By the
[prime-order calculation](Successor-rank-loss.md#3-why-the-first-four-primes-by-cost-are-2-3-11-and-5)
the largest allowed $\lambda_p$ is $\lambda_{11}$, and they
tend to zero. For each fixed $\eta>0$ include all primes with
$\lambda_p>\eta$ in $S$. A mark satisfies
$$
  (1/10-\eta)\log z\le \lambda_{11}\log[z]_S .
$$
Apply (1) and then let $\eta$ decrease to zero. For fixed $k$
marked positions with $L_j=\log x_{i_j}$ this gives
$$
         b\sum_j L_j\le L_0+cd+o(L_0+d).                        \tag{4}
$$
Indeed all $L_j\le L_0+d\log 2$ for odd positive states, so
the passage from fixed $\eta$ to the asymptotic coefficient is
uniform.

For four marks take $L_*=\min_j L_j$. The exact step ratios
give $L_0-L_*\le (A-d)\log 2$. Rearranging (4) yields
$$
 (4b-1)L_*\le (1-b)(L_0-L_*)+cd+o(L_0+d).
$$
It suffices to handle $A=O(\log m)$ for the first assertion,
so $L_0\le L_*+O(\log m)$ and the error is $o(L_*)$.
Since $(1-b)\log2>c$ this proves the halving bound.
For the capped case $L_0-L_*\le d\log(16/3)$, giving the
second assertion by the same argument.

If the four values are at most $m^\theta$ and $d=O(\log m)$,
use (3) more precisely. For every basis gap
$$
  C_{uv}/2^{A_v-A_u}
   =x_v\left(1-\prod_{j=u}^{v-1}(1+1/(3x_j))^{-1}\right)
   \le d x_v/(3m).
$$
Bound the log of this factor by $\log x_v-\log m+O(\log(d+1))$.
The difference is nonnegative, so we can also include omitted
positions. Equation (4) with this refinement gives
$3\log m\le(1-b)\sum_{j=0}^3 L_j+o(\log m)$, proving the
third assertion.

## 3. Going around the whole cycle

If there is at least one mark, start at every mark in turn and
take $k$ consecutive marks on the periodically extended sequence,
repeating visits if necessary. Let $W$ be the sum of their log
sizes over one period, each marked visit counted once. Each
inter-mark gap occurs $k-1$ times across these windows.
Uniformity of (4) for fixed $k$ gives
$$
        bk W\le W+c(k-1)s+o(W+(k-1)s).
$$
First take the large-minimum limsup at fixed $k>1/b$ and then
send $k$ to infinity. This proves $W/s\le c/b+o(1)$. For marks
below $m^\theta$ in the third assertion one actually gets
$o(s/\log m)$ visits by summing gaps to the fourth such visit.

The real return identity and cyclic wraparound have thus been
used to restrict the available marks. Any proof forcing four
inside a shorter arc would need another lower-bound mechanism.
The [rational construction](Rank-rational-balanced.md) shows
why local integrality at any fixed list of primes is insufficient.

## 4. A longer exclusion interval starting at the minimum

In the forward direction from the minimum even uncapped exponents
give a bound in **odd steps**. If $k$ marks appear by time $d$,
with $k$ fixed and $kb>1$, then
$$
 d\ge \left(\frac{kb-1}{(1-b)c}-o(1)\right)\log m .
$$
In particular the fourth mark cannot appear by $0.767\log m$.
For the proof take $d$ to be the time of the last selected mark.
It suffices to consider $d=O(\log m)$. Include the initial
minimum as an extra position if unmarked and let $W$ be the sum
of logs of the $k$ marks. Discard the nonnegative prime contribution
of any extra position in (1). We obtain
$$
 bW\le \log m+cd+o(\log m),\qquad
 bW\le W-(k-1)\log m+o(\log m)
$$
using first (2), then the sharper gap estimate from §2 on every
basis gap. Eliminate $W$.

## 5. Counting only the rises between marked visits

One further improvement for cycles replaces the period in the
mass bound by the number $s_1$ of exponents equal to one.
For consecutive marks at positions $i,j$ on the periodic path put
$$
 U(i,j)=\log x_j-\min_{i\le t\le j}\log x_t.
$$
This quantity is subadditive under concatenation of arcs.
The gap formula in §2 gives
$\log(C_{ij}/2^{A_j-A_i})\le U(i,j)+\log(j-i)$.
In (3) any basis gap is a concatenation of consecutive marked
gaps. The log product cost beyond $\log x$ is therefore at most
their total $U$ plus $(k-1)\log d$ for the whole window.

Sum as in §3. If there are $r>0$ marks, the sum of $\log d$ over
these $r$ windows is at most $r\log((k-1)s/r)$ by concavity.
This is $o(s)$ for fixed $k$ by §3. The uniform error sums to
$o(s)$ as well. Let $k$ grow after taking the large-minimum limit.
It follows that
$$
 bW\le \sum_{\text{marked gaps}}U(i,j)+o(s)
       \le c s_1+o(s).
$$
The last step uses that only exponent one increases a state
above 1, adding $c+O(1/m)$ to its log. With all exponents at
most four the product identity gives
$s_1/s\le(4-\log_2 3)/3$. The error above is relative to $s$,
even if $s_1$ is small.

## 6. What a numerical search can and cannot see

Every $1<z\le2^{50}$ satisfies $R(z)\le z^{9/10}$, even without
coprimality restrictions. In fact this holds for **every** integer
whose prime factors are at most $2^{50}$. For $2^{14}\le j\le2^{45}$,
[Dusart's lower bound as quoted by Axler, (1.11)](https://cs.uwaterloo.ca/journals/JIS/VOL22/Axler/axler17.pdf#page=3)
gives $P(j)>j(\log j+1)$ since $\log\log j>2.1$.
The ratio $(\log j+1)/j^{1/9}$ is decreasing there and exceeds
one at $2^{45}$. Therefore $P(2^{45})>2^{50}$ and
$j^{10}<P(j)^9$ throughout the interval. The checker verifies
smaller indices by a sieve. Multiply over the prime factors.
For example the four consecutive odd states starting at
$2^{47}-1$ are all marked. The asymptotic qualification matters.

For a check in the opposite direction set $u=8t+6$ with
$t=16012798675272758$. Five consecutive odd states are
$$
  16u+1,\quad12u+1,\quad9u+1,\quad(27u+4)/2,\quad(81u+14)/4 .
$$
The counts are $2,2,1,1$ and the strict local minimum is
$1152921504619638631$. The checker certifies that **all five
are prime** by a full-order witness for each, verifying the
factorization of each predecessor by trial division.
All exceed $2^{60}$. For integers $n\ge2^{60}$,
$$
 \pi(n)\ge\frac{n-1-\log_2(n+1)}{\log_2 n}
   \ge \frac{0.99 n}{\log_2 n}>n^{9/10}.
$$
The first bound follows from the central binomial coefficient
with index $\lfloor n/2\rfloor$, bounded below by
$2^{n-1}/(n+1)$ and above by $n^{\pi(n)}$ using factorial
valuations. The last follows at $2^{60}$ and by monotonicity.
Thus all five are unmarked. This example is a local path only.

## 7. Four can still occur beyond 140 decimal digits

The threshold for four consecutive odd states cannot be silently
treated as small. The [exact checker](../experiments/four_witness.py)
constructs four with bit lengths $467,467,467,468$, all coprime to
six and all satisfying $R(z)<z^{9/10}$. Their halving counts are
$2,1,1$. This is an open path with no return asserted.

Take $x$ to be the least positive solution plus one full period of
$$
 x\equiv41\pmod{96},\qquad
 17^{29}\mid x,\quad5^{49}\mid3x+1,\quad
 29^{24}\mid9x+7,\quad11^{32}\mid27x+29.
$$
These are compatible by CRT. The last three expressions are the
numerators of the next three states over $4,8,16$ respectively.

To certify the rank inequality without factoring huge cofactors, use
$$
                 c/R(c)\ge1+(\log_2 c)/12.
$$
Indeed write $\vartheta(n)=\sum_{p\le n}\log p$ with natural logs.
Primes in $(\lceil n/2\rceil,n]$ divide the central binomial
coefficient, so $\vartheta(n)\le\vartheta(\lceil n/2\rceil)+n\log2$.
Induction gives $\vartheta(n)\le2n$ using $\log2<3/4$ for $n\ge4$
and direct base cases. Splitting at $\sqrt n$ gives
$\pi(n)\le\sqrt n+2\vartheta(n)/\log n\le5n/\log n$ for $n\ge2$.
For $p\ge2^{20}$ this yields $p/\pi(p)-1\ge(2/15)\log_2 p-1
\ge(\log_2 p)/12$. Smaller primes pass the stronger integer test
$\operatorname{bitlength}(p)\pi(p)\le12(p-\pi(p))$ in the checker.
Multiply the prime bounds and retain the constant and linear terms.
After removing every factor below $2^{20}$, the bound on the
remaining cofactor gives the asserted strict inequalities by exact
tenth powers.

## 8. An effective cycle bound with a much larger constant

There is also a completely elementary version of the order of
growth in §3. Let $S_0$ be the primes from 5 through $2^{256}$
and $J=|S_0|$. For primes above this cutoff,
$\pi(p)\ge p/(3\log_2 p)>p^{19/20}$ by the binomial bound and
monotonicity of $t^{1/20}/\log_2 t$ there. Therefore each mark
has some witness $p\in S_0$ with
$v_p(x_i)\log p\ge (\log x_i)/(20J)$. Assign it one such color.

For one color take successive marked visits $i,j$ of that color,
wrapping around, including a full turn for a singleton. On this
arc of $\ell$ odd steps and $B$ halvings, the offset is divisible
by the common power of $p$. By (2),
$$
 \frac{\min(\log x_i,\log x_j)}{20J}\le B\log2+c\ell .
$$
Also $\log x_i\le\log x_j+B\log2$. Thus summing around this color
and using $\sum_{\rm cycle}a_i\le2s$ from the product identity
bounds its sum of logs by
$s(20J(2\log2+c)+2\log2)$. Sum over at most $J$ colors.
This explicit bound holds for every positive nontrivial integer
cycle. Its large constant does not yield the four-position
spacing or the stronger asymptotic estimates in the earlier sections.
