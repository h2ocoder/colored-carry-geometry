# Dense phase mismatches can pass both signed spacing tests

16 December 2026 · [Integer certificate](../experiments/gaps_obstruction.py)
· [Phase bound](Denominator-phase.md)
· [Pairwise spacing](Drop-spine-spacing.md)
· [Signed map and the joined residue test](Gaps-dense.md)

Let $s$ be the least odd period, $N$ the total halving count,
$A_j$ the prefix halving counts with $A_{j+s}=A_j+N$, and
$x_j$ the positive odd rational states. Write $a_j=A_{j+1}-A_j$
and $2^{a_j}x_{j+1}=3x_j+1$. For coprime counts put
$\ell=N^{-1}\bmod s$. At a shift $t=r\ell\bmod s$, $0<r<s$,
write
$$
 d_j=A_{j+t}-A_j-\lfloor tN/s\rfloor,\quad
 B_j=x_{j+t}-x_j,\quad
 Z_j=2^{d_j^+}x_{j+t}-2^{d_j^-}x_j,
$$
where $d^+=\max(d,0)$ and $d^-=\max(-d,0)$. For a nonzero rational
difference set $P(z)=2^{v_2(z)}3^{v_3(z)}$ and $Q(z)=|z|/P(z)$.

In addition to the ordinary difference $B$, one may track the
signed, rescaled difference $Z$. It satisfies the exact recurrence
$$
 2^{a_j+d_j^--d_{j+1}^-}Z_{j+1}
    =3Z_j+2^{d_j^+}-2^{d_j^-}.                                \tag{1}
$$
This follows by subtraction since
$d_{j+1}-d_j=a_{j+t}-a_j$. A nonzero integer has $Q\ge1$.

**Theorem.** Fix any $R\ge1$. There are infinitely many primitive
rational cycles with coprime odd counts, only exponents one and three,
and the following properties. All constants may depend on $R$.

* With $\alpha=\log_2 3$, the total drift
  $\delta=N-\alpha s\asymp1/s$ is positive. All $x_j\asymp s^2$.
  The minimum $x_0$ satisfies
  $0<|x_0-m|<\exp(-c(\log s)^2)$ for an integer $m$.
  The prescribed steps forward and backward from $m$ are valid on
  **both** sides to depth $h\sim\log m/\log 9$, with every other
  exposed state above $m$.
* Simultaneously for $1\le r\le R$ every constant run of $d_j$
  has bounded length. For odd $r$ **every** $d_j$ is nonzero.
  For even $r$ mismatches have positive lower density.
  Uniformly at every position,
  $$
     Z_j\asymp s,\qquad
     \operatorname{sign}B_j=
        \begin{cases}+1&d_j\le0,\\-1&d_j>0,\end{cases}
     \qquad
     Q(B_j),Q(Z_j)\gg s.
  $$
  The factor $P$ uses the full two and three valuations.
* At any chosen time, the rows shifted by $0,\ell,\ldots,R\ell$
  can **jointly** be realized by odd integers over a window of
  $\gg\log s$ steps each way, preserving both maps, the signs
  and the two valuations of both differences between every pair
  of rows. These local choices can depend on the window.

A later fixed multiple, chosen in the construction, fails a spacing
test. The theorem here concerns any prescribed finite list of nearby
phase comparisons. Section 7 extends the obstruction to a growing
list, with adjusted bounds. It provides neither globally consistent integer
states nor a counterexample to cycle exclusion.

## 1. Counts and phase positions

Choose a fixed odd integer $q>2R+3$. Put $\beta=(\alpha-1)/2$.
Choose coprime $b,s$ with $b\equiv1\bmod q$, $s$ odd divisible
by $q$, and $b-s\beta\asymp1/s$ positive. Here are details.
Take successive convergents $(p',u'),(p,u)$ of $\beta$, first below
then above. Set
$$
 (b,s)=a(p,u)-v(p',u').
$$
Impose $b\equiv1$, $s\equiv q\bmod 2q$ using unimodularity.
Choose $1\le v\le2q$ in its class, then $a>v$ in its class
coprime to $v$. No prime dividing $2q$ can divide both coefficients.
For the other prime divisors of $v$ impose $a\equiv1$ by CRT.
There are only finitely many classes so both coefficients are bounded
in terms of $q$. Then $s\asymp u$. The errors add and
$1/(u+u')<u'\beta-p'<1/u$, $0<p-u\beta<1/u$.
Unimodularity gives coprimality. Take $N=s+2b$, so
$\delta=2(b-s\beta)$ and $\gcd(N,s)=1$.

Write $n_j=jb\bmod s$ with residues in $[0,s)$. Define
$$
 A_j=j+2\lfloor jb/s\rfloor-2e_j,\qquad
 W_j=2^{A_j}/3^j=2^{\delta j/s-2n_j/s-2e_j},                    \tag{2}
$$
where $e_j$ is periodic binary, allowed to be one only at
$0<n_j<b-R$. The buffer of $R$ phases keeps a delay from
touching a wrap in the next comparison. Such a one exchanges adjacent exponents $31$ to $13$
across position $j$. These slots are disjoint since $b<s/2$.
Delay every allowed slot with $j\equiv0\bmod q$ and every slot
with $1\le n_j\le M$ for a fixed $M>\sup_s s\delta+2$.
Other optional delays in §4 use only $j\equiv R+1\bmod q$
and affect $o(s/\log s)$ slots. Thus for $0<j<s$,
$1/16\le W_j\le2^{-1/s}$ for all sufficiently large $s$.

The exact minimum follows from the return equation
$$
 x_0=\frac{\sum_{j<s}W_j}{3(2^\delta-1)},\qquad
 x_i=\frac{x_0+\sum_{j<i} W_j/3}{W_i}.                        \tag{3}
$$
Hence $x_i\asymp s^2$ and $x_i-x_0\gg s$ for every $0<i<s$.
These are genuine odd rational cycles. Each rotated numerator
$\sum_{j<s}3^{s-1-j}2^{A_{i+j}-A_i}$ over $2^N-3^s$ is odd
and prime to three, forcing the prescribed exponents.
The strict minimum also gives least period $s$.

## 2. Signs and both valuations

For $1\le r\le R$ the phase step $tb\bmod s$ is $r/2$ for even
$r$, $(s+r)/2$ for odd $r$, and
$$
 d_j=\frac{r-2(n_{j+t}-n_j)}s+2(e_j-e_{j+t}).                  \tag{4}
$$
In particular $|d_j|\le4$. For odd $r$ it is odd. On
$n_j/s\in(.36,.46)$ and $(.86,.96)$ it is respectively $-1$
and $1$, since both positions are outside all delay slots.
For even $r$ the first interval gives zero. At $j\equiv0\bmod q$
with $n_j/s\in(.11,.18)$ it gives two, since
$t\equiv r/2\bmod q$ and the target cannot be delayed.

These visits have bounded gaps uniformly in $s$. Indeed along
a fixed residue of $j\bmod q$ the rotations have step $qb/s$
tending to the irrational $q\beta$. Finitely many translates of
each open interval by this irrational rotation cover the circle
by compactness, and the cover persists under a sufficiently small
perturbation. This bounds all constant runs of $d$.

We also need the first-order real separation at $d=0$.
The sums of $W$ on arbitrary subintervals of a period equal their
length times the period mean plus $o(s)$, uniformly. To see this,
discard the $o(s)$ exceptional slots and replace $2^{\delta j/s}$
by one. On each residue class of $j\bmod q$ the remaining weight
is a fixed piecewise continuous function of $n_j/s$ up to $O(1)$
changed terms from replacing $b/s$ by $\beta$. For any fixed nonzero
integer frequency $k$ the geometric sums have magnitude at most
$2/|1-\exp(2\pi i kqb/s)|=O_{k,q}(1)$. Approximate the functions
from above and below by trigonometric polynomials with arbitrarily
small integral gap to obtain the assertion, also on wrapped intervals.

Put $c_i=\log_2(1+1/(3x_i))$. By (3),
$c_i=W_i/(3x_0\ln2)+O(s^{-3})$ and $\sum c_i=\delta$.
Thus
$$
 \log_2(x_{j+t}/x_j)
     =r/s-d_j+\sum_{i=j}^{j+t-1}c_i-t\delta/s
     =r/s-d_j+o(1/s).                                         \tag{5}
$$
This gives the claimed signs, $Z_j\asymp s$ and $|B_j|\gg s$.

Every run of equal exponents between the two rows lies within
a constant run of $d$. At the first different exponent the
binary valuation of the input difference is exactly one, by
subtracting $3x+1=2^a x'$ for odd outputs and $a=1,3$.
Likewise each state is $2\bmod3$, so after different exponents
the outputs are $8,2\bmod9$ respectively and the ternary valuation
is one. Equal steps add the exponent to the binary valuation
backwards and one to the ternary valuation forwards. Hence
$P(B_j)=O_R(1)$.

When $d_j=0$ this covers $Z_j$ as well. Otherwise $Z_j$ is odd.
For odd $r$ its ternary valuation is zero by the parity of $d_j$.
For even $r$, a nonzero discrepancy requires a delay or a phase
wrap, so $n_j\in[0,b-R)\cup[s-r/2,s)$. At the preceding index both
phases are away from all delays and do not wrap under the shift,
as $b/s\to\beta<1/3$. Thus $d_{j-1}=0$ and (1) gives
$v_3(Z_j)=1+v_3(B_{j-1})$. This proves both spacing bounds.

## 3. The integer exterior

Take $h=\lfloor(\log s-(\log s)^{3/4})/\log3\rfloor$ with natural
logs. Freeze the first and last $h$ steps. As in the
[balanced construction](Successor-balanced.md#1-choose-the-exterior),
impose terminal oddness forwards modulo $2^{A_h+1}$ and the
backward equations modulo $3^h$, lifting one ternary digit to
keep the earliest predecessor prime to three. This fixes a class
of integers modulo
$$
 2^{A_h+1}3^{h+1}=O(9^h)=o(s^2/(\log s)^2).
$$
One may additionally impose the same small-prime avoidance as in
that construction, multiplying the modulus by at most
$\exp(O(\sqrt h\log h))$ without changing the little-oh bound.
Then every integer on the exposed arc has prime-index product
retaining a fraction $1-o(1)$ of its log size.

For $m\asymp s^2$ in this class the exposed states are positive
odd integers. Every forward slope exceeds one. Backward slopes
$2^\delta/W_{s-j}$ for $1\le j\le h$ exceed one by $\gg 1/s$,
and all affine corrections are $O(h)$ by the bounded ratios
of weights. Hence all proper exterior states exceed $m$.

## 4. Tuning the minimum

Delaying a slot decreases $\sum W_j$ by
$(3/4)2^{\delta j/s-2n_j/s}$. We build independent choices with
successively smaller effects. Set
$$
 K=\lfloor(\log_2 s)/16\rfloor,\qquad L=2^K.
$$
There is a positive multiple $p$ of $q\lceil\sqrt s\rceil$,
at most $100Lq\lceil\sqrt s\rceil$, for which
$p b^{-1}\bmod s$ has a signed representative $v$ of magnitude
at most $s/(100L)$. This is the pigeonhole principle on the
first $100L+1$ multiples including zero. Then $q\mid v$.

For each order $a=0,\ldots,K$ use disjoint groups of slots
$$
 (j+i v,n_j+i p),\quad 0\le i<2^a,\qquad
 j\equiv R+1\bmod q,\quad
 s/4<j<3s/4,\quad .11s<n_j<.18s .
$$
The displayed pairs are actual times and phases without wrapping,
since $Lp=o(s)$. All are eligible and avoid the frozen exterior.
There are $\gg_q s$ possible bases by the interval distribution
argument in §2. Use $\lfloor s/(\log s)^2\rfloor$ groups of
order zero and $\lfloor s^{3/4}\rfloor$ of each positive order.
Choose the positive orders first. At most $O(s^{3/4}L^2)=o(s)$
bases are forbidden at any step since each used slot excludes
at most $L$ bases. Then choose the singletons. The total
number of reserved slots is $o(s/\log s)$.

Within one group delay either the even or the odd binary
digit-sum indices $i$. The difference of the two possible sums
has magnitude
$$
 \frac34 2^{\delta j/s-2n_j/s}F_a,\qquad
 F_a=\prod_{k=0}^{a-1}(1-\rho^{2^k}),\qquad
 \rho=2^{(\delta v-2p)/s}.
$$
This follows by expanding the product. All weights at order $a$
are bounded above and below by positive constant multiples of
$F_a$. For $a<K$,
$$
 c_q s^{-1/2}\le F_{a+1}/F_a\ll_q s^{-3/8}.
$$
Indeed $1-\rho^{2^a}\asymp 2^a p/s$ uniformly.
Thus $F_K\le\exp(-c(\log s)^2)$, and at every positive order
the total available change exceeds the largest single change
of the preceding order.

Start with the smaller sum for every group. Varying the
singletons alone spans an interval between the two extreme
values of $x_0$ of length $\gg s^2/(\log s)^2$ by (3).
Choose $m$ from §3 in the middle third of this interval.
In order zero add changes greedily without exceeding the target
sum $3m(2^\delta-1)$. The residual is at most the largest single
change. At every later order do the same, retaining this bound
with the new, smaller scale. This leaves
$|x_0-m|\ll sF_K$, as required.

Exact equality is excluded independently. For $r=2q$ the shift
adds $q$ to phase and preserves time modulo $q$. Away from
$O_q(1)$ edge phases and the $o(s/\log s)$ optional slots
and their translates, (4) is zero. Thus some run of zeros
has length $\omega(\log s)$, forcing that many shared exponents
up to one endpoint. Distinct integer inputs would differ by
a multiple of a power of two exceeding their $O(s^2)$ size.
An integral $x_0$ would make all inputs integral by the odd
step rule. This proves strict proximity and the later failure.

## 5. What local integer agreement means

Take any time and the $R+1$ positions shifted by $0,\ell,\ldots,R\ell$.
Around each use $H=\lfloor(\log s)/(4\log3)\rfloor$ steps
each way. These windows are disjoint for large $s$. Otherwise
some signed distance $0<|u|\le2H$ between centers would satisfy
$uN\equiv r\bmod s$ with $0<|r|\le R$. Thus $u\alpha$ would
be within $O_R(1/s)$ of an integer, contradicting the
[elementary logarithmic estimate](Drop-reset-height.md#1-a-sharper-elementary-height-estimate).

For each center independently prescribe its actual two-sided
exterior as in §3 to depth $H+C$ for a sufficiently large
constant $C=C(R)$. The modulus is $O_R(9^H)=O_R(\sqrt s)$
by (2). The rational center satisfies these congruences in the
rings of rationals with denominator prime to six, so take an
integer in the class within $O_R(\sqrt s)$ of it. If a window
contains the minimum, use the trajectory through $m$ instead,
which covers it with the extra margin since $2H+C<h$. We impose
no additional agreement with the exterior for other windows.

Bounded partial slopes preserve the $O_R(\sqrt s)$ error on
the whole window. All proper states are above $m$ and all
signs persist by the $\gg s$ separations. The extra $C$ steps
on both ends make the errors at every interior position divisible
by $2^C3^C$ in those rings. Taking $C$ larger than the bounded
valuations in §2 preserves the full valuations of $B$ and $Z$
for all pairs of rows. The recurrence (1) holds exactly on
these integer pieces. Agreement between patches chosen for
different times is unproved and fails globally for these examples.

## 6. A finite witness

Run python3 experiments/gaps_obstruction.py. This small example
uses the same delay operation with a different selection rule.
For $s=15601$, $N=24727$ and $\ell=665$, the rational minimum
is within $2^{-29}$ of $129088991$ from below. Eight integer
steps work on both sides, the peak is below six times the minimum,
and the full 24,712-bit denominator survives.

| Multiple | Mismatches | Minimum floor of $Q(B)$ | Minimum floor of $Q(Z)$ |
|---:|---:|---:|---:|
| 1 | 15601 | 199193 | 11470 |
| 2 | 4523 | 22 | 22 |
| 3 | 15601 | 199264 | 34409 |

The fourth multiple fails already at positions 19 and 2679,
which share at least 100 steps. The checker verifies the given
word, minima, signs, gcd, exact valuations and inequalities with
integers. The local realization at arbitrarily large depth is
the asymptotic assertion in §5.

## 7. A growing number of tested shifts

The obstruction persists for polynomially many neighboring phase
comparisons. Put
$$
                \gamma=\frac{\beta}{\alpha}
                       =\frac{\log_2 3-1}{2\log_2 3}.
$$

**Strengthening.** For any fixed $0<a<\gamma$ (about $0.1845$),
take $R=\lfloor s^a\rfloor$. There are examples with the same
counts, height, superpolynomial accuracy and integer exterior
as above. Every tested shift $1\le r\le R$ has $\gg s$
mismatches, all positions for odd $r$. Uniformly for these shifts
the sign formula in the theorem holds and
$$
          Z_j\asymp rs,\qquad Q(B_j),Q(Z_j)\gg s^\eta
$$
for some $\eta>0$. Constant runs now have length $O(\log s)$.
When $a<\gamma/2$ the simultaneous local integer conclusion
also holds for the $R+1$ rows. These are asymptotic existence
claims. The finite example in §6 uses a different rule.

### 7.1 Separate the times and reserve the tuning slots

Use the counts of §1 with **fixed** $q=5$. Keep (2), the eligibility
condition $0<n_j<b-R$ with this growing $R$, and the required
delays for $1\le n_j\le M$. Drop all residue-class rules for
delays. For any fixed $C$ and large $s$,
$$
   1\le r\le 4R+10\quad\Longrightarrow\quad
   \operatorname{dist}(r\ell,s\mathbb Z)>C\log s.               \tag{6}
$$
Indeed a short representative would approximate a multiple of
$\alpha$ within $O(R/s)$, impossible as in §5.

Reserve the groups of §4, dropping the condition on $j\bmod q$.
Require pairwise time separation $100\log s$ between the reserved
slots, also cyclically. Within a group the difference of two
times times $b/s$, reduced modulo one, has distance to an integer
at most $Lp/s=O(s^{-3/8})$ in the notation of §4. A nonzero
time difference $O(\log s)$ would contradict the same logarithmic
estimate applied to $\beta=(\alpha-1)/2$, since
$b/s=\beta+O(1/s^2)$. Between groups the count of excluded bases
only gains a factor $O(\log s)$, still $o(s)$ for positive orders
and then for the singletons. The reservation can therefore be made
before all other choices.

To force failure later, put $r_*=2(R+1)$, $t_*=r_*\ell\bmod s$.
Choose an interval $I$ of $\lceil3\log_3 s\rceil+2$ times
such that $I$ and $I+t_*$ miss all reserved slots and all phases
within $4R+M+10$ of $0,b,s$. These exclusions remove only
$o(s)$ starts by a union bound. The intervals are disjoint by (6).
The two phases at corresponding times differ by $R+1$ without
wrap, and have identical eligibility. Require $e_{i+t_*}=e_i$
on $I$. This gives $d_i=0$ there for $r_*$, hence shared
exponents with total halving sum $3\log_2 s+O(1)$ by (2).
This contradicts the integer spacing requirement for states of
size $O(s^2)$, independently of the remaining choices.

### 7.2 Avoiding long matches

Choose $0<\lambda<1$ with $a<\lambda\gamma$. For the local
integer conclusion take $\lambda<1/2$ as well.
Set $T=\lceil\lambda\log_3 s\rceil$.
Choose independent fair delay bits at all remaining eligible
positions, using a single bit for each prescribed pair in §7.1.
Reserved positions are left undecided.

For odd $r$, the two phase intervals in §2 still force both
signs at bounded gaps by ordinary irrational rotation. For even
$r$, every nonzero $d_i$ still has $d_{i-1}=0$ by the buffer.
We prevent $T$ consecutive zeros as follows. In each proposed
interval of $T$ consecutive positions consider sources $i$ with
an independent fair bit, omitting those whose target $i+t$
is reserved. There are at least $\beta T-O(1)$ such sources.
Indeed $n_i<b$ occurs $Tb/s+O(1)$ times by telescoping the
mechanical increments. The deleted edge phases at $0$ and $b$
cost $O(1)$ occurrences by (6) or the logarithmic estimate
applied directly to short multiples of $b/s$.
Reservations remove at most one time in each window.

At each retained source the target phase is obtained by adding
$r/2$ without wrapping. A zero discrepancy requires
$e_i=e_{i+t}$. The bad event is that all these equalities
hold. The source bits are independent of one another and of
all their targets by (6), applied also to $r_*\pm r$ to rule
out copied bits connecting the windows. Thus each event has
probability at most
$$
             p_0=O(2^{-\beta T})=O(s^{-\lambda\gamma}).
$$
An event involves at most $2T$ bits and each bit occurs at at
most two times. Each time belongs to at most $2RT$ tests.
The number of other events sharing a bit is $O(RT^2)$.

Here is the local lemma estimate with its probability bound.
Set $z=2p_0$ using a common upper bound for $p_0$. For large
$s$, $p_0\le z(1-z)^{O(RT^2)}$ with the degree bound just given.
Conditioning on avoidance of any list of other events makes the
conditional probability of an event at most $z$. Indeed induct on
the list size, first conditioning on all nonneighbors (which
leaves the event independent), then dividing by the probability
of avoiding the remaining neighbors. Successive conditioning and
the induction hypothesis bound that denominator below by
$(1-z)^{\#\text{neighbors}}$. Hence simultaneous avoidance
has probability at least
$$
   (1-z)^{sR}\ge \exp(-O(s^{1+a-\lambda\gamma})).               \tag{7}
$$
This avoids every prohibited run regardless of the reserved bits.

### 7.3 Preserve density and the real signs

For each even $r$, there are $\gg s$ pairs with both phases
in the interior of the eligible interval, say the source phase
between $.11s$ and $.18s$. Discard the reserved positions
and the two short copy intervals at either end of a pair.
The remaining edges have maximum degree two, so a greedy
matching gives $\gg s$ disjoint pairs. Their mismatches are
independent fair events. Fewer than a quarter mismatching costs
probability $\exp(-\Omega(s))$ by the elementary exponential
moment bound.

Also, with $0<2\kappa<\lambda\gamma-a$, simultaneously on
every interval the random weight sums deviate from their
expectations by at most $s^{1-\kappa}$ except with probability
$O(s^2\exp(-c s^{1-2\kappa}))$. In this estimate temporarily
fix all reserved bits to zero. Each sum is a sum of $O(s)$
independent contributions bounded by two, counting each copied
pair together. Both tail estimates follow by centering the
independent two-valued contributions, using
$\cosh u\le\exp(u^2/2)$ and optimizing the exponential Markov
bound. All exceptional probabilities combined are smaller than
(7). Choose a realization avoiding them.

The mean weights obey the interval distribution argument of §2,
now with expected delay factor $5/8$ on the allowed phase interval
and one elsewhere, up to $o(s)$ exceptional terms. Changing
reserved bits still costs $o(s)$ in every sum. Thus (5) holds
with uniform error $o(1/s)$ through $R$. This gives the signs,
$Z_j\asymp rs$ and $|B_j|\gg s$. Freeze the exterior and
tune the minimum by §§3–4. Strict inequality follows from
the copied interval of §7.1.

Finally the combined lengths of matching past and future
exponents at any tested pair total at most $T$ for large $s$.
Indeed the matching steps lie in a constant run of $d$. By
(2) a shared stretch of length $v$ has halving sum
$\alpha v+O(1)$. The valuation formulas of §2 now give
$P(B_j),P(Z_j)\ll3^T\ll s^\lambda$. This proves the claim with
$\eta=1-\lambda$. For $\lambda<1/2$ use
$H=\lfloor(1/2-\lambda)(\log_3 s)/2\rfloor$ in §5 with
extra depth $T+C$ for an absolute sufficiently large $C$.
The modulus $O(9^{H+T+C})$ is $o(s)$, and the margin supplies
$3^{T+C}$ and a binary modulus $2^{\alpha(T+C)+O(1)}$, enough
to preserve both valuations separately. Also $2H+T+C<h$,
and (6) separates the windows. Thus the same integer realization
works on each local window.
