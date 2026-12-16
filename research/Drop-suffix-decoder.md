# Two first drops with the same landing point

[Prescribing a prime-index chain](Drop-common-landing.md) ·
[Exact checks and orbit](../experiments/drop_suffix_decoder.py) ·
[Sampling within one orbit](Drop-internal-sampling.md) ·
[Distance ratios](Drop-distance-recovery.md) ·
[Ambiguity of prime tests](Drop-prime-ambiguity.md) ·
[Cycle restriction](Drop-cycle-dichotomy.md)

Start at 123 and stop the first time the orbit goes below 123.
The shortened trajectory is

$$
 123\to185\to278\to\mathbf{139}\to209\to314\to157\to236\to\mathbf{118}.
$$

Start instead at 139. It first drops below 139 at the **same** 118.
Count the multiplication and halving separately. The two drops have
lengths 13 and 8. Here are both ways a length-8 ending can occur
inside a length-13 drop. A 1 means $(3x+1)/2$, and a 0 means $x/2$.

| Outer start | Inner start | Common landing | Beginning | Ending |
|---:|---:|---:|:---:|:---:|
| 123 | 139 | 118 | 110 | 11010 |
| 219 | 247 | 209 | 110 | 11100 |

**The length-8 rule.** If a longer admissible first drop ends
in either of these five-bit strings, the three entries immediately
before its length in the ordered list of admissible lengths have
spacings **2 then 3**. No sampling is needed for this implication.
For 13 the preceding entries are 6, 8, 11. At 859 the first drop
to 776 ends in 11100, has length 26, and the preceding entries
are 19, 21, 24. These entries describe the list of lengths.
They need not have occurred earlier on the orbit.

There are two distinct questions here. Given one ending, which
longer drops can contain it? Given several endings from an unknown
common level, how reliably can we read off earlier length spacings?
The first has an exact counting answer. The second has a sharp
sample-size bound, including a lower bound even if one keeps much
longer endings.

## 1. The criterion for an ending

Put $\alpha=\log_2 3$, $A=\alpha-1$. Give each 1 height $A$
and each 0 height $-1$. The sum for a prefix is the logarithm
of its affine slope. A word is **admissible** if every nonempty
proper prefix has positive height and the complete word has
negative height. Equivalently these are the words that are first
drops for infinitely many positive starts. The affine intercept
is nonnegative. An earlier contraction would eventually drop,
and every sufficiently large start in the parity class of
an admissible word does realize the drop. See the
[parity lift and slope proof](Drop-word-insertion.md).

For $s\ge1$ ones put

$$
 n_s=\lfloor s\alpha\rfloor,\qquad h_s=s\alpha-n_s,\qquad
 L_s=s+n_s+1 .
$$

The last bit must be 0. Just before it the height is $h_s\in(0,1)$
and the word has used $n_s$ bits. Write $\mathcal P_s$ for the
positive words at that point, $\mathcal W_s=\mathcal P_s\,0$
for the complete words and $W_s=|\mathcal P_s|$. The ordinary
lengths $L_s$ start at

$$
 3,\ 6,\ 8,\ 11,\ 13,\ 16,\ 19,\ 21,\ 24,\ 26,\ 29,\ 32,\ldots
$$

**Theorem 1.** For $1\le i<s$, a level-$i$ first drop can end
together with an admissible level-$s$ drop exactly when $h_i<h_s$.
The number of outer words with this ending level is

$$
 \boxed{\quad \mathbf 1_{\{h_i<h_s\}}\, W_{s-i}W_i .\quad}          \tag{1}
$$

When possible, every one of the $W_i$ inner families occurs
equally often. More generally let $0=i_0<i_1<\cdots<i_t<i_{t+1}=s$
and $h_0=0$. The number of outer words having **at least** the
specified admissible ending levels $i_1,\ldots,i_t$ is

$$
 \mathbf 1_{\{0<h_{i_1}<\cdots<h_{i_t}<h_s\}}
             \prod_{j=1}^{t+1} W_{i_j-i_{j-1}}.                    \tag{2}
$$

Here and throughout, a level-$i$ ending means a member of
$\mathcal W_i$. The statements do not assume that every short
exceptional trajectory with an earlier contracting prefix belongs
to such a family.

**Proof.** Delete the one shared final 0. If the last $n_i$ bits
form a member of $\mathcal P_i$, what came before must have
height $h_s-h_i>0$. Conversely if $h_s>h_i$, then
$n_s-n_i=n_{s-i}$ and $h_s-h_i=h_{s-i}$. Concatenate **any**
member of $\mathcal P_{s-i}$ with **any** member of $\mathcal P_i$.
All nonempty prefixes are positive, and one final 0 drops the
height below zero. This construction is reversible. Iterating it
from the shortest ending proves (2). On an actual outer first
drop the inner start is at least the outer start, the common
landing is below both, and every proper prefix of the inner word
expands. Thus the inner drop is genuine. $\square$

For the table at the beginning, $s=5$ and $i=3$. There is one
stripped level-2 prefix and there are two level-3 endings. This
explains why the two examples exhaust the possible words of
that form. At level 10, exactly $30\cdot2=60$ of the 476 words
have the same type of ending.

### Exactly which endings, including all absences?

Call a stripped word indecomposable if it has no nonempty proper
suffix of positive partial heights. Let $I_s$ count them.
In a stripped word cut at each position whose height is smaller
than the height at **every** later position, including the initial
and final positions as cuts. Heights are distinct by irrationality.
Each nonfinal cut begins a positive suffix. Conversely every positive
suffix starts at such a cut. Its height is below 1 and so belongs
to a unique $h_i$. The heights at successive cuts strictly increase.

The portions between cuts are indecomposable. A positive proper
suffix of a portion could be continued through all later portions
with positive partial heights, giving a missing cut. Conversely
concatenating indecomposable portions under the phase condition
of (2) introduces exactly the indicated cuts. Thus replacing $W$
by $I$ in (2) counts the words with **exactly** the specified
proper ending levels. Classifying by the last portion gives

$$
 I_s=W_s-\sum_{\substack{1\le i<s\\ h_i<h_s}} W_{s-i} I_i .
$$

In fact $I_s>0$ precisely for $s=1$ or $h_s<A$. When $s>1$
and $h_s>A$, the lowest height after time zero is attained before
the end, since the first step has height $A$. When $h_s<A$ put
all the ones first. Every interior height exceeds the last height,
so no positive proper suffix exists.

### Prime factors of distances to the same landing

The same cut has an arithmetic consequence. Write $v=P w$ for the
full outer word, a nonempty prefix $P$ and the full inner word $w$.
For any word $a$ write its map as $(V_a x+C_a)/U_a$, with
$V_a=3^{\#1}$, $U_a=2^{|a|}$, $D_a=U_a-V_a$. Let the two starts
be $x,z$ and their common destination $y$. Set $g=x-y,\ f=z-y$.
Then

$$
 \boxed{D_v f-V_P D_w g=D_w C_P+(V_P-U_P)C_w.}                 \tag{8}
$$

Indeed $D_v y=V_v g+C_v$ and $D_w y=V_w f+C_w$.
Eliminate $y$ and use $C_v=V_w C_P+U_P C_w$. The right side
is positive because $P$ expands and both complete drops contract.
In particular it is an explicit multiple of $\gcd(g,f)$.

If $\gcd(D_v,D_w)=1$, every positive integer solution to (8)
is attained. The two formulas for $y$ agree and their denominators
are coprime, so $y$ is a positive integer. Then $x=y+g$ has the
correct parity word by the affine congruence, and its state after
$P$ is $z=y+f$ by injectivity of the affine map of $w$.
Expansion of proper prefixes and positivity of the gaps prove
both first drops. The two coefficients on the left of (8) are
coprime, since $3\nmid D_v$. A positive Bézout solution with
right side 1 exists by shifting a solution along the homogeneous
equation. Scaling it attains the maximum gcd in (8).

| Outer and inner words | Ordinary lengths | Exact equation | Starts attaining the gcd bound | Landing |
|---|:---:|---|---:|---:|
| 11011010, 11010 | 13, 8 | $13f-45g=48$ | 1915, 2155 | 1819 |
| 11011100, 11100 | 13, 8 | $13f-45g=44$ | 1755, 1975 | 1667 |
| 11010, 10 | 8, 3 | $5f-9g=6$ | 43, 49 | 37 |
| 11100, 1100 | 8, 6 | $5f-21g=12$ | 311, 467 | 263 |

For the first two rows the distances distinguish the branches
through $13f-45g$. The ratio alone can agree. The two displayed
pairs reduce to $(2,7)$ in both cases.

**Three starts.** The last two rows apply inside the first two.
In fact the inner distance in each of those last two rows is
always divisible by three. In the 11010 word the last 10 starts
after the two halvings following the second multiplication,
and it ends two halvings after the final multiplication. Both
residues are 1 modulo three. In 11100 the last 1100 starts one
halving after the first multiplication and ends three halvings
after the third, so both residues are 2. Whenever the length-8
gap is divisible by three the shorter one shares the prime,
and (8) excludes a shared factor of nine.

The three distances in each full family admit a particularly
simple classification. Write $g_j$ for the gap at ordinary
length $j$ in this table. The parameter $t$ ranges over all
nonnegative integers.

| Outer start | $g_{13}$ | $g_8$ | Innermost gap | Gcd of all three |
|---|---:|---:|---:|---:|
| $123+256t$ | $5+13t$ | $21+45t$ | $g_3=39+81t$ | $\gcd(t-1,6)$ |
| $219+256t$ | $10+13t$ | $38+45t$ | $g_6=162+189t$ | $\gcd(t+2,4)$ |

The starts follow from the parity classes in the opening examples.
One increment of $t$ adds 256 to the outer start, 288 to the
level-3 start, 324 or 432 to the innermost start, and 243 to the
destination. This proves the three progressions. In the first
row the gcd divides $\gcd(48,6)=6$. All three
are even exactly when $t$ is odd, and all three are divisible by
three exactly when $t\equiv1\bmod3$. In the second row the gcd
divides $\gcd(44,12)=4$, and all three are $t+2\bmod4$.

At $t=1$ in the first row, the starts are 379, 427 and 481.
They first drop to **361**, with respective distances 18, 66
and 120. In the second row only the prime 2 can ever divide all three gaps. This
illustrates why placement in the binary word matters even when
the outer two lengths are identical.

![The first drops from three different starts coincide at 361](drop-common-landing.png)

## 2. Reading the length spacings

Hide $s$ and suppose $1\le m\le s-2$. The target, in chronological
order, is
$$
 (d_{s-m},\ldots,d_{s-1}),\qquad d_j=L_j-L_{j-1}.
$$
For $1\le r\le m$,
$$
 d_{s-r}=2+\mathbf 1_{\{\{h_s-rA\}<A\}}.                         \tag{3}
$$
Consequently $h_1,\ldots,h_{m+1}$ cut the phase circle into arcs
on which the answer is constant. These $m+1$ answers are distinct.
Indeed, put $u=\{h_s-(m+1)A\}$. The successive spacings minus two
are the differences of $\lfloor u+jA\rfloor$ for $j=0,\ldots,m$.
Their partial sums determine those floors. Each of the $m$ interior
cuts in the $u$ coordinate changes a floor, and the vector of floors
is coordinatewise nondecreasing. Rotating back gives the stated
cuts. No equality with a cut is possible for $s\ge m+2$.

**Decoder.** For each observation remove the compulsory last 0
and retain just the last $n_{m+1}$ bits.

1. For $1\le i\le m+1$, look for a suffix in $\mathcal P_i$
   among those observations.
2. Keep the **largest phase** $h_i$ seen, irrespective of the
   length of that ending. If there is none use 0.
3. Evaluate (3) immediately to the right of that phase.

There is a simpler implementation of step 1. Test only whether
the last $n_i$ bits have at least $i$ ones. More than $i$ would
give height greater than 1, impossible since the remaining prefix
is positive. If the suffix has height $h_i$ but a negative partial
height, removing that prefix leaves a shorter suffix of strictly
greater height, still below $h_s$. Such a suffix has $j<i$ ones
and length $n_j$, so the failed positivity check cannot affect
the largest phase. All comparisons of phases can be made exactly
by comparing $3^i/2^{n_i}$.

**For two spacings** the cuts in increasing order are
$h_2=0.169925\ldots$, $h_1=0.584962\ldots$, $h_3=0.754887\ldots$.
The intervals near zero and one are the same arc. Use the first
applicable row below, with the final 0 restored.

| Ending seen at least once | Prediction | Location if the closest lower cut was seen |
|---|:---:|---|
| 11010 or 11100 | 2, 3 | $h_3<h_s<1$ |
| 10 | 3, 3 | $h_1<h_s<h_3$ |
| 1100 | 3, 2 | $h_2<h_s<h_1$ |
| None | 2, 3 | $0<h_s<h_2$ if no lower cut exists |

The first row is a deterministic certificate by (1). For the other
rows a higher possible ending may simply be absent from the sample.
For example, a 11010 ending also ends in 10. The priority matters.

## 3. Reliability and a finite bound

Sample $B$ independent uniform members of $\mathcal W_s$ at the
same hidden level. Such samples occur conditionally inside a single
random path by the [substitution lemma](Drop-internal-sampling.md).
This is a distributional hypothesis. It does not hold automatically
on a specified deterministic path or a cycle.

Let $b$ index the largest phase among $h_1,\ldots,h_{m+1}$ below
$h_s$. If there is none, the answer is always correct. Otherwise
seeing just this one ending guarantees success. By (1),

$$
 \Pr(\text{error})\le (1-P_{s,b})^B,\qquad
 P_{s,b}=\frac{W_b W_{s-b}}{W_s}.                                \tag{4}
$$

There is no need to observe every smaller ending. To see the size
of this bound, put $p=1/\alpha$, $q=1-p$ and
$w_i=W_i p^i q^{n_i-i}$. The
[walk estimate, §4](Drop-ternary-phases.md) gives $w_i\asymp i^{-3/2}$.
Since $P_{s,b}=w_b w_{s-b}/w_s$, (4) gives
$\Pr(\text{error})\le\exp(-c B m^{-3/2})$ with an absolute $c>0$.

**Finite comparison.** To obtain the sharp two-spacing bound below,
we need an inequality valid for every finite level.

Let $H(x)$ be the sum, over all times including zero, of the
probabilities of positive walks with steps $A,-1$ of probabilities
$p,q$ ending in $[0,x)$. Put $H(x)=0$ for $x\le0$. By
[the walk identities, §§3–4](Drop-ternary-phases.md), for $x>0$
$$
 H(x)=qH(x+1)+pH(x-A),\quad 1\le H(x)\le\lceil x/A\rceil/p,
 \qquad H(1)=1/q .
$$
Use the reverse walk from $h_r$ taking $+1,-A$ with probabilities
$qH(x+1)/H(x)$ and $pH(x-A)/H(x)$ at $x$. Conditional on any
endpoint after a fixed number of steps it is uniform on the
positive paths to that endpoint, by telescoping.

For $r\ge2$ compare this walk with the uniform reversed stripped
level-$r$ path, which first reaches 0 at time $n_r$. Both first
take $j_0=n_r-1-n_{r-1}$ forced up steps. A down step any sooner
would reach a negative height. A down step immediately thereafter
leaves height $h_{r-1}$. Its probability for the finite path is
$W_{r-1}/W_r$, by removing these steps.

This probability is at least the corresponding one for the
positive reverse walk. To see it, condition the latter on ending
at $y>0$ at time $n_r$. Pair a path to zero taking up at the
decision with a path to $y$ taking down. Their order must reverse,
and the heights at equal times differ by multiples of $\alpha$
with changes of at most $\alpha$. Hence they meet. Exchange tails
at the first meeting after the decision, relabelling the paths by
their endpoints. This injects such pairs into pairs taking down
toward zero and up toward $y$. Cross multiplication and averaging
over $y$ prove

$$
 \frac{W_{r-1}}{W_r}
 \ \ge\ p q^{j_0}\frac{H(h_{r-1})}{H(h_r)} .
$$

Multiply for $r=s-i+1,\ldots,s$ when $h_i<h_s$. The powers of
$q$ add to $n_i-i$. Multiplication by $W_i$ gives
$$
 P_{s,i}\ge w_i\,\frac{H(h_s-h_i)}{H(h_s)}\ge q w_i .             \tag{5}
$$

If the closest lower cut is $h_2$, then $h_s<A$, so (5) improves
to $p w_2$. The three lower bounds for $b=1,2,3$ are therefore
$pq,\ p^3 q,\ 2p^3 q^2$, respectively.

## 4. Matching lower bound, even for longer endings

Fix $m$. Give the observer only $B$ independent stripped endings
of length $t$, where $t\ge n_{m+1}$ is fixed in advance. It may
depend arbitrarily on $m,B$ and the desired error $\delta$.
The hidden level ranges over all sufficiently large integers.
No full lengths, hit positions or exterior bits are given. The
least sample size sufficient uniformly over the hidden levels is

$$
 \boxed{\ \Theta\!\left(m^{3/2}\log(1/\delta)\right),
                  \qquad 0<\delta\le1/4.\ }                    \tag{6}
$$

The upper bound uses only the last $n_{m+1}$ bits. For the lower
bound take $i=m+1$ and levels whose phases approach $h_i$ from
either side, with $s$ arbitrarily large. These exist by irrational
rotation. The two targets are different by §2.

Reverse the observed bits. For a fixed prefix $\pi$ with $d$
ones and $t-d$ zeros, its final reverse height from $h$ is
$y=h+t-\alpha d$. Write $E_h$ for positivity at all $t$ steps
from $h$. The limiting probability formula at phase $h_s$ is
$$
 \Pr_s(\pi)=
 p^d q^{t-d}\,\mathbf 1_{E_{h_s}}\,
 \frac{H(h_s+t-\alpha d)}{H(h_s)}+o(1) .                        \tag{7}
$$
Indeed the rest of the stripped forward word has to stay positive
and end exactly at this new height. Divide its probability by
$w_s$ and use the [uniform walk estimate](Drop-ternary-phases.md)
at both bounded heights. The error goes to zero for fixed $t$.

Write $P_-,P_+$ for the two one-sided limiting laws. On crossing
$h_i$ the denominator increases by $w_i$, the mass of positive
walks ending at $h_i$. On the support of $P_-$ the numerator
does not jump. A boundary tie at step $j$ requires
$h_i+j-\alpha d_j=0$, forcing $j=n_i,\ d_j=i$. Such a path
was absent on the left. An atom of $H$ at the terminal height
would have to be an endpoint $a\alpha-\ell$ of a positive
forward walk, with $a$ ones and $\ell$ steps. Irrationality forces
$\ell=n_i-t\le0$. Equality requires the empty walk and terminal
height zero, again outside the left support.

It follows that
$$
 P_+=(1-\eta)P_-+\eta Q,\qquad
 \eta=\frac{w_i}{H(h_i)+w_i}\asymp i^{-3/2},
$$
where $Q$ is supported outside the support of $P_-$. The new paths
touch the limiting zero boundary at exactly step $n_i$. At that
step one has read a level-$i$ ending in reverse. Thus *all* the
new probability mass at this cut has a recognizable cause.

The overlap of the two product laws, the sum of their pointwise
minima, is exactly $(1-\eta)^B$. This is the least possible sum
of errors of a binary test, by choosing the larger mass at each
outcome. A decoder with error at most $\delta$ on every sufficiently
large level would give a test with sum of errors at most $2\delta$,
also in the limit since the observation alphabet is finite.
Therefore $(1-\eta)^B\le2\delta$, giving the lower bound in (6).

For comparison, retaining only the marked indicator of divisibility
by three costs order $m^5\log(1/\delta)$ observations in the
[corresponding reduced experiment](Drop-internal-sampling.md#7-what-can-be-learned-from-the-labels-alone).
Both comparisons hide the class length. If the full length or odd
count is available, the earlier spacings can be computed directly.
These sample bounds measure the information retained by the
observations, with no claim of a faster way to compute $L_s$.

### Exactly how many four-bit observations for 99 percent?

For $m=2$, with one common hidden $s\ge4$, the simple priority
rule in §2 needs **59** independent observations for a uniform
error below 0.01. A deterministic adjustment achieves **58**.
Even a randomized rule with 57 cannot do so. The four bits are
the last four **before** the compulsory 0. Here is the proof.

**The least probability of the decisive ending.** Put
$c=h_3$ and $\eta=w_3/H(c+)$. For $c<h<1$ define
$G(h)=w_3 H(h-c)/H(h)$. Then $G$ is nondecreasing.
Indeed at a cut $h_k>c$ the numerator and denominator increase
by $w_3 w_{k-3}$ and $w_k$ respectively. These are all the
jumps in this interval, since $h_k-c=h_{k-3}$ there, and
conversely $c+h_j<1$ implies $c+h_j=h_{j+3}$. The ratio of
the increments is $P_{k,3}$, at least $G(h_k)$ by (5).
All jumps therefore increase the ratio weakly. To justify this
for dense cuts, both functions are sums of atoms plus constants,
and the denominator is at least 1. Off a finite set of retained
atoms, the total variation of the ratio is bounded by a fixed
multiple of the two omitted masses, by the difference formula
for a quotient. Let the omitted masses tend to zero.

Thus $P_{s,3}\ge G(h_s)\ge G(c+)=\eta$ whenever $h_s>c$.
This bound is sharp by (7) as $h_s$ tends to $c$ from above.
The rational enclosures used below are
$$
 0.07620<\eta<0.07626,\qquad pq>0.2328,\qquad p^3q>0.092 .
$$

**Checking the first enclosure.** Start the reverse walk at
$c+$, keeping a path if all its limiting heights are nonnegative.
The probability of touching the limiting zero at step four is
$\eta$. Exactly two four-step paths do so, with weight $p^3q$
each before the harmonic factor. After $N=256$ steps, for $k$
downs let $C_k$ count the retained paths, $D_k$ those with the
touch, and $y_k=c+N-k\alpha$. For $k\ge3$, $D_k$ equals twice
the count from $0+$ in $N-4$ steps with $k-3$ downs. It vanishes
otherwise. Thus the sign of $\eta-z$ is the sign of
$$
 \sum_k (D_k-z C_k)\,A^{k_{\max}-k}\,\mu H(y_k+),
$$
where $k_{\max}$ is the largest feasible $k$ and $q/p=A$.
The [record bound](Drop-wedge-estimate.md#2-upper-records-and-the-reversed-walk)
gives $y_k\le\mu H(y_k+)\le y_k+A$ with a common $\mu>0$.
The checker uses the [earlier finite path counter](../experiments/drop_phase_recovery.py),
outward rounding of powers, and the less favorable endpoint of
each signed term to certify both strict signs.

**Simple rule.** The bounds on the three witnesses, with (4), give
error below 0.01 for 59 observations. At phases tending to $c$
from above, no level-3 ending but at least one level-1 ending
forces an error. The limiting error is therefore at least
$$
 (1-0.07626)^B-(1-0.2328)^B .
$$
This exceeds 0.01 for $1\le B\le58$. Check the two endpoints,
since successive differences of these powers change sign at
most once, from positive to negative.

**No rule can succeed at 57.** For the two limits at $c$ the
right law contains the left law with weight $1-\eta$, by §4.
If a rule gives the left answer with probability at least 0.99
on the left, its right error is at least $0.99(1-\eta)^B$.
This is above 0.01 for $B\le57$, including with any longer
fixed ending in §4.

**A rule attaining 58.** Use the priority rule with $B=58$.
Only if it reports $(3,3)$, let $K$ be the number with a level-1
ending. For $2\le K\le56$, order all $\binom{58}K$ choices of
their positions by any fixed ordering. Change the report to
$(2,3)$ if the observed positions are among the first
$\lfloor\binom{58}K/102\rfloor$ choices. In code, for zero-based
indices $i_1<\cdots<i_K$ use rank $\sum_{j=1}^K\binom{i_j}j$.
This counts earlier sets by their largest differing index.
All choices are equiprobable given $K$ and the absence of
level-3 endings, by permutation symmetry.

* With no lower cut or closest cut $h_2$, the change never fires.
  The error is at most $(1-0.092)^{58}<0.01$.
* With closest cut $h_1$, the error is at most
  $(1-0.2328)^{58}+1/102<0.01$.
* With closest cut $h_3$, the change can only help. Put
  $u=P_{s,3}$. If $u\ge0.08$, (4) suffices. Otherwise condition
  on no level-3 ending. Exactly half of the level-3 endings
  also end at level 1, by (1). Hence $K$ is binomial with
  parameter $r=(P_{s,1}-u/2)/(1-u)$, and $0.19<r\le1/2$.
  For the upper bound, a stripped word ending in 1 has a
  preceding stripped prefix of height $h_s-A<A$. That prefix
  must end in 0, since a 1 after a positive prefix would put it
  above $A$. Exchanging the final 01 for 10 gives an injection
  into the words ending in 0. Thus $P_{s,1}\le1/2$.

In the last case the conditional probability of $K$ outside
$[2,56]$ is at most
$$
 E=0.81^{58}+58(0.19)0.81^{57}+59/2^{58}<0.001
$$
by the respective binomial tails at $0.19$ and $1/2$.
On the remaining choices the change occurs with probability
at least $1/102-1/\binom{58}2$. The total error is at most
$$
 (1-0.07620)^{58}
 \left[1-(1-E)\left(1/102-1/\binom{58}2\right)\right]<0.01 .
$$
This last adjustment uses the order of a fixed number of
observations. It requires neither their positions in the orbit
nor an external source of randomness.

## 5. One deterministic trajectory, including the miss

The [checker](../experiments/drop_suffix_decoder.py) uses the first
$N=32768$ shortened steps from $2^{2N}+r$, where $r$ is the big-endian
integer given by the first 4096 bytes of SHAKE256 on the ASCII text
“Collatz first-drop suffixes”. This fixes a reproducible example.
Every state remains at least $2^N$, far above the threshold in
[the transfer proof](Drop-internal-sampling.md#4-realizing-the-words-as-actual-drops).
The program checks actual strict inequalities against the slope
test at each examined prefix.

Restart at **every** odd position, keep the complete drops at each
level $4\le s\le20$, and give the decoder only fragments from
one group at a time. No preceding marker is required for the
suffix experiment. The two-spacing test uses the first 59
observations in each group, or the whole group if smaller.

| Length | Hits | Length-8 endings in the sample | Decoded and actual pair |
|---:|---:|---:|:---:|
| 13 | 856 | 18 | 2, 3 |
| 19 | 227 | 0 | 2, 3 |
| 21 | 332 | 0 | 3, 3 |
| 24 | 143 | 0 | 3, 2 |
| 26 | 219 | 7 | 2, 3 |
| 50 | 27 | 0 | 2, 3 |

All 17 two-spacing answers agreed. Four groups had fewer than 59
observations. The adjusted 58-observation rule was also correct
on all 13 groups with enough hits. For a second test use all hits and each history size
$m=1,\ldots,s-2$. Sixteen levels gave all the correct answers.
At $s=19$, length 50, only the five shortest histories were correct.

**What was missing?** Only $h_{12}$ and $h_7$ are below $h_{19}$
among the preceding phases, in that order. Thus only lengths
32 and 19 can share the landing point as proper admissible
odd-start endings. Length 32 occurred twice and length 19 never
occurred. The missing cut first matters at $m=6$. A uniform
level-19 word would show this particular ending with probability
$$
 \frac{W_7 W_{12}}{W_{19}}=\frac{30\cdot2652}{1900470}
                         =\frac{204}{4873}.
$$
Under independent uniform sampling, missing it in 27 observations
has probability $(1-204/4873)^{27}\approx0.315$. This is a
comparison with the model. The selected integer is fixed.

## 6. Other odd multipliers

For $(ax\pm1)/2$ at odd inputs with odd $a\ge3$, take
$\alpha=\log_2 a$ and let $f=\{\alpha\}$. Positivity of slope
heights still describes the families for arbitrarily large starts.
Every fixed word has an affine intercept independent of the
start. With the minus sign a small start may drop despite an
expanding slope, so the actual nested-drop interpretation is
for sufficiently large representatives in that case.

The counting, decomposition and cut arguments are unchanged.
Use $A=\alpha-1$ for positive step heights. Replace the right
side of (3) by
$$
 1+\lfloor\alpha\rfloor + \mathbf 1_{\{\{h_s-r f\}< f\}}.
$$
The [positive walk proof, §§4–5](Drop-ternary-phases.md) applies
at each fixed multiplier. Equations (4)–(7) follow with constants
depending on $a$. The five-bit rule and the sharp 99 percent
thresholds refer specifically to $a=3$.

The checker exhausts every subset of proper ending levels through
$s=13$ at $a=3$, $s=7$ at $a=5$ and $s=6$ at $a=7$, using integer
comparisons throughout. Run it from the repository root.

~~~bash
python3 experiments/drop_suffix_decoder.py
~~~
