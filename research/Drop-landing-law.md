# How many odd first drops end at one time?

[Exact checker](../experiments/drop_landing_law.py) ·
[Prescribing the gcd](Drop-common-landing.md) ·
[Which endings coexist?](Drop-suffix-decoder.md) ·
[Sampling one trajectory](Drop-internal-sampling.md)

Take one stretch of a Collatz trajectory. From each odd input draw
an arrow to the first later value strictly below it, if reached in
the stretch. At a time with value $y$, let

- $K$ count incoming arrows,
- $M$ count those with distance $x-y$ divisible by three.

An endpoint is an **occurrence** of $y$. Two visits to the same
integer are counted separately. Use shortened time, with one step
for $x/2$ or $(3x+1)/2$. Every time after a step enters the
denominator, including times with no incoming arrows.

Here is the limiting table for the initial segment of **one**
trajectory from a uniformly sampled large integer. Section 4
specifies the segment and proves convergence of its frequencies.

| $k$ | At least $k$ arrows | Exactly $k$ | Exactly $k$ and all share 3 | All share 3 given exactly $k$ |
|---:|---:|---:|---:|---:|
| 1 | 0.356842302 | 0.237370622 | 0.060003488 | 0.252783969 |
| 2 | 0.119471679 | 0.097118304 | 0.037366786 | 0.384755342 |
| 3 | 0.022353376 | 0.021112392 | 0.002377621 | 0.112617339 |

Thus at about 9.71% of sampled times two odd inputs drop there
and no others do. At **38.48% of those times** the two distances
have a common factor of three. The fractions for one, two and
three arrows show how strongly the divisibility test depends on
the number of arrows. The displayed rounding is certified in §3.

There are two other sampling questions. Inside a uniformly chosen
long dropping family the same formula works with a different bit
probability. At the **final** time of such a family one must fix
the total height. Section 5 gives that separate law. None of these
probabilities describes uniform sampling on a hypothetical cycle.

## 1. Read the arrows backwards

Put $\alpha=\log_2 3$, $A=\alpha-1$, $n_i=\lfloor i\alpha\rfloor$
and $h_i=i\alpha-n_i$. Bit 1 has height $A$, bit 0 has height
$-1$. A symbolic first drop has positive height at every nonempty
proper prefix and negative height at the end. The height is the
logarithm of the affine slope. No nonempty segment has height zero.

Begin with independent bits extending indefinitely into the past,
with probability $\theta$ of 1 and $q=1-\theta$ of 0. We use
$\theta=1/2$ or $\theta=1/\alpha$. Read the previous bits in
reverse order, **keeping** their heights, and let $S_j$ be the
sum of the first $j$ read. An arrow of length $j$ requires

$$
             S_j<0,\qquad S_j>S_i\quad(1\le i<j).              \tag{1}
$$

Indeed the proper forward prefix heights are exactly $S_j-S_i$.
If the last step was a 1, no arrow qualifies. If it was a 0,
$S_1=-1$ accounts for the immediate even start $2y$, which we
exclude. Remove this 0 and restart the reversed sum at zero.
Each new strict upper record then gives an odd start, provided
its height stays below **one**. A new record must be made by a 1.

Call the path from zero through the first strictly positive sum
a ladder. Let $\mu$ be the distribution of its height, counting
only paths that succeed. For fair bits $\mu$ can have mass less
than one. A failure terminates the records. Each success restarts
the same independent experiment on fresh bits. The height lies
in $(0,A]$. A ladder with $i$ ones has length $n_i$ and height
$h_i$. In forward order it is exactly an indecomposable stripped
word of [the ending criterion, §1](Drop-suffix-decoder.md).

Write $\langle\lambda\rangle=\lambda([0,1))$ for any height
measure. A star denotes convolution, so heights add, and the
zeroth power puts unit mass at zero. Then

$$
 \boxed{\Pr(K\ge k)=q\langle\mu^{*k}\rangle\quad(k\ge1),
        \qquad \mathbb E K=\theta.}                            \tag{2}
$$

The tail formula follows from the record description. For the
mean, sum the probability of an odd first drop of length $j$
ending here over $j$. By translation this equals the probability
that a fixed position begins an odd first drop of some length.
The walk reaches negative height almost surely, by negative
drift for fair bits and the
[bounded exit argument, §4](Drop-ternary-phases.md) at zero drift.

At $\theta=1/\alpha$ the same exit argument with signs reversed
shows the first ladder succeeds almost surely. As $A<1$, it
always fits. Thus in the interior law for a long dropping family
$$
  \Pr(K\ge1)=1-1/\alpha,\qquad
  \mathbb E[K\mid K\ge1]=1/(\alpha-1).
$$
For a deterministic count of occupied times see
[the first-drop tree](Drop-landing-tree.md).

Arbitrarily large multiplicities have positive probability.
For any $k$ choose $0<h_i<\min(A,1/k)$ by irrational rotation.
The word with all $i$ ones first and then $n_i-i$ zeros is
indecomposable, so repeating its reversal $k$ times works.
Nevertheless $\Pr(K\ge k)^{1/k}\to0$. For any $t>0$ the tail
is at most $qe^t(\int e^{-tu}\,\mu(du))^k$. Take the upper
limit of the $k$th roots, then let $t$ grow. The measure has no
mass at zero.

## 2. Where a shared factor of three enters

The state immediately after a 1 is $-1$ modulo three. Each
subsequent 0 flips the sign. When a ladder begins with $a$
zeros in reverse reading order, mark it with
$\sigma=(-1)^{a+1}$. Write $\mu_+$ and $\mu_-$ for the two
parts of $\mu$ split by this sign. On a fresh stretch of
backward bits the first 1 is almost surely present, even if
a ladder never succeeds. Its sign probabilities are

$$
        \pi_-=\frac{1}{1+q},\qquad \pi_+=\frac{q}{1+q},
$$

by summing the geometric probabilities $\theta q^a$.

Number the odd starts $x_1,x_2,\ldots$ from nearest to farthest
back in time. The deleted 0 flips the first sign once more.
Hence $r=y\bmod 3$ in $\{+1,-1\}$ is **minus** the first
ladder sign. The residue of $x_i$ is the sign read immediately
after ladder $i$ in reverse order. In particular, when another
ladder succeeds this is the sign of ladder $i+1$.

For $r=\pm1$ set
$$
 \nu_r(z)=\mu_{-r}+z\mu_r,\qquad
 f_r(z)=1-\pi_r+z\pi_r .
$$
The complete law for $k\ge1$ is
$$
 \boxed{
 \mathbb E[{\bf1}_{\{K=k,\,y\equiv r\bmod3\}}z^M]
 =q\left\langle
      f_r(z)\,\mu_{-r}*\nu_r(z)^{*(k-1)}
                  -\mu_{-r}*\nu_r(z)^{*k}
            \right\rangle .}                                 \tag{3}
$$
For $K=0$ we always have $M=0$.

**Proof.** Count at least $k$ ladders below the threshold. The
first must have sign $-r$. The next $k-1$ mark the first $k-1$
distances, each with a factor $z$ precisely when its sign is $r$.
The final sign is on fresh bits, giving $f_r(z)$. Subtract cases
where one more ladder fits below one. In those cases that ladder
itself marks the $k$th distance, so the subtraction contains no
extra independent sign. This distinction matters when conditioning
on the exact count. $\square$

For example, take $\eta=\mu_+*\mu_-$. The first two distances
can both be divisible by three only with opposite signs on the
first two ladders. Commutativity and $\pi_++\pi_-=1$ give

$$
 \begin{aligned}
 \Pr(K\ge2,\ 3\mid x_1-y,\ 3\mid x_2-y)
     &=q\langle\eta\rangle,\\
 \Pr(K=2,\ M=2)&=q\langle\eta-\eta*\mu\rangle .
 \end{aligned}                                               \tag{4}
$$

The first probability in fair bits is $0.043904129$ to nine
places. On that event the conditional probabilities of
$y\equiv r$ are exactly $\pi_r$, since the two possible orders
give equal convolution masses before the last sign is read.

## 3. A certificate for the table

The [checker](../experiments/drop_landing_law.py) keeps integer
counts of paths through $T=792=n_{500}$ steps. At time $t$
retain the number of ones $i$ and the sign, initially unset,
of each path that has yet to cross above zero. Appending 0
continues it. Appending 1 sets any unset sign to $(-1)^{t+1}$
and crosses precisely when $n_{i+1}\ge t+1$. In that case
the new length equals $n_{i+1}$, and the path contributes to
the corresponding sign at height $h_{i+1}$. For convolutions,
keep a pair $i,j$ exactly when $n_{i+j}=n_i+n_j$.
This is equivalent to $h_i+h_j<1$, and product counts can
then be stored at $i+j$ with common fair weight $2^{-n_{i+j}}$.

For fair bits $2^{S_t}$ has conditional expected multiplier
$(3/2+1/2)/2=1$. From a surviving height $S_T$, the probability
of ever crossing above zero is at most $2^{S_T}$, by stopping
at the crossing or a bounded deadline and letting the deadline
increase. Thus the omitted ladder mass satisfies

$$
 \delta\ \le\ 4^{-T}\sum_i c_i\,3^i
                 < 3.68\cdot10^{-16},                         \tag{5}
$$

where $c_i$ counts all surviving prefixes with $i$ ones.
Declare any crossing later than $T$ a failure while keeping
the sign determined by the first 1. The sign still has the
unconditional probabilities $\pi_r$. This experiment is exactly
(3) with truncated measures. Coupled on the same independent
ladder trials, any event for exactly $k$ arrows and their marks
can change only if the final bit is 0 and one of the first
$k+1$ trials has an omitted crossing. Its probability changes
by at most $q(k+1)\delta$. The checker uses rational bounds
also for the conditional ratios.

## 4. Frequencies along a single trajectory

Let $\mathcal L_\theta$ be the law of $(K,M)$ above. In a
segment of $n$ shortened steps compute the empirical law
$\widehat{\mathcal L}_n$ at times $1,\ldots,n$, using all odd
starts at times $0,\ldots,n-1$ whose first drops end by time
$n$. Include each time with equal weight. The following bounds
in total variation hold with probability tending to one.

| Sampling rule | $\theta$ | $\|\widehat{\mathcal L}_n-\mathcal L_\theta\|_{\rm TV}$ |
|---|:---:|:---:|
| Uniform integer in $[1,X]$, first $n=\lfloor(1-\epsilon)\log_2 X\rfloor$ steps, fixed $0<\epsilon<1$ | $1/2$ | $O((\log n)/\sqrt n)$ |
| Uniform infinite first-drop family of level $l$, first $n=n_l$ steps, $l\to\infty$ | $1/\alpha$ | $O((\log n/n)^{1/4})$ |

In the second row the estimate holds for **every** positive
integer realizing the sampled outer drop outside a set of families
of probability tending to zero. Its compulsory final 0 can be
included at an additional cost $O(1/n)$.

**Proof.** Fix $1\le R=o(n)$. At each time keep only symbolic
arrows of length at most $R$. Give an arrow its mark using the
preceding $R$ bits before its start. If these contain no 1, give
it an arbitrary mark. This is a function of $2R$ bits, and we
can ignore the first $2R$ times at cost $2R/n$.

Under independent bits the chance $b_R$ that a forward walk
has stayed positive for $R$ steps satisfies
$$
 b_R\le
 \begin{cases}
    e^{-cR}, &\theta=1/2,\\
    C/\sqrt R,&\theta=1/\alpha .
 \end{cases}
$$
The first bound follows from an exponential moment of the
negative-drift steps, the second from the
[survival estimate, §2](Drop-wedge-estimate.md). At a fixed
endpoint the expected number of omitted arrows is at most
$b_R$ by summing over their lengths. The expected number with
missing marks is at most $q^R$ by independence before a start.
Thus the local law differs from $\mathcal L_\theta$ by at most
$b_R+q^R$ in total variation.

On the finite path use an equivalent counting bound. **Each
long arrow can spoil only one endpoint.** The number of spoiled
times is at most the number of starts whose next $R$ bits have
no contraction, plus the number whose preceding $R$ bits lack
a 1, plus $O(R)$ boundary positions. These two counts have local
tests of means $b_R$ and $q^R$. This avoids having to condition
the entire past at a typical endpoint.

Here are concentration details including the whole joint law.
Split test positions into classes modulo $2R$, so windows in
each class are disjoint. For $m$ independent windows with
common local law $\rho$, the expected total variation error
is at most
$$
        \frac{1}{2\sqrt m}\sum_{k,j}\sqrt{\rho(k,j)}
                \le \frac{C}{\sqrt m}.
$$
The first bound uses the variance of each cell frequency.
The sum is uniformly bounded since $0\le j\le k$, and the
local $K$ is bounded by the untruncated count in the stationary
model, whose tail in (2) is exponentially small. Changing one
window changes the error by at most $1/m$. The bounded differences
inequality gives upper-tail bound $e^{-2mu^2}$ at excess $u$.
The same bound applies to each of the two spoiled-time tests.
Taking a union bound over the classes and tests gives, for any
fixed $D>0$, outside probability $O_D(n^{-D})$,
$$
 \|\widehat{\mathcal L}_n-\mathcal L_\theta\|_{\rm TV}
    \le C_D\left(b_R+q^R+R/n+\sqrt{R\log n/n}\right) .        \tag{6}
$$
At this stage the proof uses only the bits. For the full arrows
it needs agreement with symbolic first drops through length $R$.

For a uniform outer family the stripped word is the independent
centered walk conditioned on positivity and endpoint $h_l$.
The conditioning probability is $\asymp n^{-3/2}$ by the
[walk estimate, §4](Drop-ternary-phases.md), since all words
have equal weight. Choosing $D>3$ transfers the concentration
conclusion. For an ordinary uniform integer the parity word is
within $2^n/X$ in total variation of independent fair bits.

Finally put $B_R=R3^{R-1}$. As shown in the
[integer transfer, §4](Drop-internal-sampling.md), for inputs
larger than $B_R$ all first-drop tests through $R$ bits agree
with their slope tests. For ordinary integers discard the
fraction at most $2^n B_R/X$ with initial input $\le2^nB_R$.
For a uniform family discard at most $B_R/W_l$, where $W_l$
is the number of admissible words. Indeed all earlier states
are at least the initial input, and distinct words use disjoint
parity classes. Both additional errors tend to zero for $R=o(n)$
since $W_l$ grows exponentially. Now take $R$ a sufficiently
large multiple of $\log n$ for fair bits, or of order
$\sqrt{n/\log n}$ for centered bits. This proves the table.
$\square$

## 5. Conditioning on the outer landing itself

There is a separate exact law if the observed time **is** the
end of a level-$s$ first drop. Choose uniformly among its $W_s$
admissible families and include the outer start in $K$.
Use the symbolic arrows, equivalently the actual arrows on
sufficiently large lifts of each family. Write
$$
       w_s=W_s\theta^s q^{n_s-s}.
$$
Either bit probability works here. Let $E$ mean that all
**inner** starts have their distances divisible by three.
Then for $k\ge1$,
$$
 \begin{aligned}
 \Pr_s(K=k)&=\frac{\mu^{*k}(\{h_s\})}{w_s},\\
 \Pr_s(K=k,E,y\equiv r\bmod3)
       &=\frac{(\mu_{-r}*\mu_r^{*(k-1)})(\{h_s\})}{w_s}.
 \end{aligned}                                               \tag{7}
$$
Indeed reversing a positive stripped word makes its endpoint a
strict upper record. The total height $h_s$ forces exactly $s$
ones and $n_s$ bits by irrationality. Each admissible word has
weight $\theta^s q^{n_s-s}$, and the factors are the consecutive
ladders. There is no subtraction for a further ladder. If the
original integer is sampled uniformly up to a growing cutoff
conditional on the outer level, its residue modulo three is
independently uniform in the limit, by the odd modulus and
parity lifting. At fixed $s$, any exceptional starts are bounded.
The first contracting prefix has at most $n_s+1$ bits, and for
each such prefix its affine output is below the input for all
sufficiently large starts. Multiply the second formula by $1/3$ to require
the outer distance too.

| Ordinary length | Level | $W_s$ | Counts for $K=1,2,3,4,5$ | Families satisfying $E$ |
|---:|---:|---:|:---|---:|
| 8 | 3 | 2 | 0, 2, 0, 0, 0 | 2 |
| 13 | 5 | 7 | 0, 4, 3, 0, 0 | 3 |
| 19 | 7 | 30 | 30, 0, 0, 0, 0 | 30 |
| 21 | 8 | 85 | 0, 78, 6, 1, 0 | 43 |
| 26 | 10 | 476 | 0, 254, 213, 8, 1 | 209 |

The empty inner test is counted as true. These counts are
checked independently by testing every suffix of every positive
stripped word through level 10.

The oscillation between lengths 19 and 21 persists at arbitrarily
large lengths. At each successive record low of $h_s$ there can
be no inner ending at all by the
[phase criterion](Drop-suffix-decoder.md), which requires some
$h_i<h_s$ with $0<i<s$. Hence $K=1$ for **every** family at
that level. At the next level the phase is $h_s+A>A$ once
$h_s<1-A$. A single ladder cannot reach it, so **every**
family has $K\ge2$. Irrational rotation gives infinitely many
such adjacent pairs. This rules out any single limiting count
law at the outer landing even though the empirical law inside
the family converges.
