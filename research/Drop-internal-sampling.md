# Reading a dropping class inside one orbit

[Length spacings](Drop-length-decoder.md) ·
[Suffix witnesses](Drop-suffix-decoder.md) ·
[Family counts and limits](Drop-ternary-phases.md)

A long orbit can supply repeated observations of a shorter dropping
class. The starting positions matter. If we take **all** internal
drops, their starts need not be uniform modulo three. In particular,
after the first odd step every state is nonzero modulo three, whereas
the original two-drop formula averaged the first start over all three
residues.

There is a simple way to obtain a clean sample. At each position
immediately after an odd shortened step, restart the first-drop test
at that position. Keep the completed drops of one chosen level.
For each, record whether its distance is divisible by three. A
position can be tested even if it lies inside a longer excursion
above some earlier start.

The resulting labels are independent Bernoulli observations with
parameter $T_s$ in two word models, conditional even on the positions
of the hits. The proof is a substitution argument. The single-orbit
applications below specify the sampling of the orbit and the small
exceptional sets needed to pass from words to positive integers.

## 1. Words and the exact sampling lemma

Set $\alpha=\log_2 3$, $A=\alpha-1$, $p=1/\alpha$ and $q=1-p$.
A bit 1 sends an odd input to $(3x+1)/2$, and a bit 0 halves an
even input. Give these bits additive heights $A,-1$. Write

$$
 n_s=\lfloor s\alpha\rfloor,\quad h_s=s\alpha-n_s,\quad
 k_s=n_s+1,\quad L_s=s+k_s .
$$

For $s\ge1$ let $\mathcal W_s$ be the words of length $k_s$ with
$s$ ones, positive height at each nonempty proper prefix and
negative height at the end. Their last bit is 0. They are the
infinite first-drop families with $L_s$ ordinary operations.
Let $W_s=|\mathcal W_s|$, and put

$$
 w_s=W_s p^s q^{n_s-s}\asymp s^{-3/2}.
$$

The estimate follows from [the positive-walk calculation, §4](Drop-ternary-phases.md)
at height $h_s\in(0,1)$, where the renewal function is bounded
above and below. A uniform member of $\mathcal W_s$ has probability
$T_s$ of landing at 2 modulo three.

Work with either of the following random strings.

1. Independent bits with probability $\theta\in(0,1)$ of a 1.
2. The stripped word of a uniform outer family of level $l$.
   This is $n=n_l$ independent bits at $\theta=p$, conditioned
   on positive partial heights and endpoint $h_l$. The compulsory
   final 0 is left outside the observed string.

In a fixed interval of $b$ bits, count all occurrences of

$$
                            1\,W,\qquad W\in\mathcal W_s,      \tag{1}
$$

wholly inside the interval. The initial 1 is a marker. The local
drop begins **after** it. Denote the number of occurrences by $M_s$.

**Sampling lemma.** Conditional on their positions and on all bits
outside the $W$ portions, the selected words are independent and
uniform on $\mathcal W_s$. This holds also conditional on $M_s$
alone, ordering the words by position.

**Proof.** Two words of $\mathcal W_s$ cannot overlap at a positive
shift less than $k_s$. The second would start above the first
starting height, yet reach the first ending height below both
starts before its own proper prefixes finish. At shift $k_s$ the
second marker would be the last bit of the first word, which is 0.
Thus the marked occurrences are disjoint.

Replace any of the selected words by arbitrary elements of the
same family set. Each replacement keeps its marker, endpoint
displacement and counts. In the conditioned model it also keeps
all outer heights positive. All its internal proper prefixes stay
above its own starting height. No new marked occurrence can appear,
because it would have to intersect a retained occurrence. Therefore
every tuple of replacements gives exactly the prescribed positions
and exterior, and all tuples have the same weight. $\square$

The same argument without markers gives independent uniform
words at all unmarked hits of a fixed level. The marker in (1)
is useful for interpreting the arithmetic. If $u\to v$ is the
drop, then $u\equiv 2\bmod3$ by the preceding odd step. If $J$
is the trailing-zero count after deleting the last zero from $W$,

$$
             v\equiv2^{-J-2}=(-1)^J\pmod3,\qquad
             3\mid u-v\quad\Longleftrightarrow\quad J
                          \text{ is odd}.                     \tag{2}
$$

Consequently the number of positive tests, conditional on $M_s$,
is exactly binomial with parameters $(M_s,T_s)$ in the word models.
This statement is joint over occurrences at **one** level.
Independence across levels is unnecessary and is not assumed.

For example the two length-eight families have words $11010$ and
$11100$. In a marked sample only the second gives a multiple of
three for the distance. The two choices are equally likely even
when one conditions on the exterior of every selected word.

## 2. From an internal distance to a probability about two drops

For $M_s>0$ use the fraction $\widehat T_s$ of positive tests and

$$
 F(t)=\frac{t^2+(1-t)^2}{3},\qquad
                  \widehat C_s=F(\widehat T_s).
$$

The target $C_s=F(T_s)$ is the **original** limiting probability
that both distances of two consecutive level-$s$ drops are
divisible by three, with the initial integer sampled uniformly up
to a growing cutoff. This is a plug-in estimate of that probability.
It uses one distance per hit and does not require a second equal
drop immediately afterwards. In particular $\widehat C_s$ need
not be unbiased. For $M_s\ge2$ an unbiased alternative, conditional
on the count, is one third of the proportion of unordered pairs
of labels that agree.

Since $|F'|\le2/3$ on $[0,1]$, for $0<u\le1$ and every $M_s>0$,

$$
 \Pr\left(|\widehat C_s-C_s|>2u/3\mid M_s\right)
 \le\Pr\left(|\widehat T_s-T_s|>u\mid M_s\right)
 \le 2e^{-2M_su^2}.                                           \tag{3}
$$

The [two-spacing rule](Drop-length-decoder.md) has a positive
uniform margin for $s\ge8$. In its units of probability, each
$C_s$ is more than $6\cdot10^{-6}$ from both thresholds.
This follows by substituting the four bounds and the six small
fractions in that proof. Thus $u=9\cdot10^{-6}$ suffices in
(3). This worst-case bound can require enormous samples.

For the longer reconstruction in §2 of the same proof, there are
absolute constants $c,c'>0$ such that for large $s$ and
$2\le m\le c s^{2/5}$ the probability of error in the preceding
$m$ spacings is at most $2\exp(-c'M_s/m^5)$, conditional on the
sample size. This uses only the labels and a requested precision.

**A distinction about consecutive gaps.** A direct version uses
occurrences $1\,W\,W'$ with $W,W'\in\mathcal W_s$. These patterns
also cannot overlap. The two individual words cannot overlap
partially, and a marker cannot coincide with their last zeros.
Applying the same substitution argument gives independent pairs
of uniform words. The **second** gap is divisible by three
precisely when the two destinations agree modulo three, of
probability $3C_s$. Both gaps are divisible by three with
probability $T_s^2$ in this marked sample. Confusing the latter
with $C_s$ introduces a bias. When pairs are demanded the hit
probability in independent bits is $\theta[W_s\theta^s
(1-\theta)^{k_s-s}]^2$, much smaller at large levels.

## 3. How many observations are available?

Under independent bits let

$$
 a_s(\theta)=\theta W_s\theta^s(1-\theta)^{k_s-s},\qquad
 d_s=k_s+1 .
$$

Here $a_s$ is the probability of (1) at a given possible position
and $d_s$ its length. Then

$$
 \begin{aligned}
 a_s(p)&=pq\, w_s\asymp s^{-3/2},\\
 a_s(1/2)&=2^{-d_s}W_s\asymp s^{-3/2}e^{-\lambda s},\\
 \lambda&=\alpha(\log 2+p\log p+q\log q)=0.05497947\ldots .
 \end{aligned}                                               \tag{4}
$$

Logs without a base are natural. The bounded fractional part
in $n_s$ contributes only a bounded factor.

There are explicit estimates with no logarithmic penalty for
one level. In the independent model write $a=a_s(\theta)$.
Then $\mathbb E M_s=(b-d_s+1)_+ a$, and whenever $ba\ge6$,

$$
                     \Pr(M_s<ba/24)\le e^{-ba/96}.            \tag{5}
$$

Indeed $d_s a\le1$ since any $d_s$ successive possible starts
have at most one hit. Use disjoint blocks of
$B=\lceil 2/a\rceil\le3/a$ bits. The expected number of hits
wholly within a block is at least one. Its variance is at most
its mean because intersecting patterns cannot coexist and
disjoint ones are independent. By Cauchy–Schwarz the probability
of a nonempty block is at least $1/2$. There are at least
$ba/6$ independent blocks. The elementary binomial lower-tail
bound at half the mean gives (5).

**Transfer to a uniform large family.** Use the middle third
of the stripped outer word, rounded inward, so $b=n/3+O(1)$.
Every event depending only on these bits has probability at most
a fixed constant times its probability under independent bits of
bias $p$. To see this, expose the middle third arbitrarily. The
outer event imposes three conditions.

- positivity on the first $\lfloor n/6\rfloor$ steps,
- positivity in reverse from $h_l$ on the last $\lfloor n/6\rfloor$
  steps, with signs reversed,
- exactly the required total number of ones on the remaining
  unexposed bits after these two parts are fixed.

Each survival costs $O(n^{-1/2})$. For either direction the
survival probability from height $z\ge0$ through $j$ steps is
$O((1+z)/\sqrt j)$. In fact the stopped first moment of the
surviving height is at most $z+1$ by bounded overshoot.
Separate heights above $\delta\sqrt j$ from smaller ones, use
the maximal binomial atom on the second half for the latter
and induct, as in [the walk estimate, §2](Drop-wedge-estimate.md).
The last count condition costs $O(n^{-1/2})$ by the same binomial
atom bound. These bounds give $O(n^{-3/2})$ for the outer event
given the middle, whereas its unconditioned probability is
$w_l\asymp n^{-3/2}$. This proves the transfer.

Thus in either word model, for an absolute $D$ ($D=1$ for
independent bits), $\mathbb E M_s\le Dba$ and

$$
 \Pr\left(M_s=0\text{ or }|\widehat T_s-T_s|>u\right)
 \le D e^{-ba/96}+2e^{-ba u^2/12}\qquad(ba\ge6).               \tag{6}
$$

The second term uses (3) directly under the model in question.
In particular $ba\to\infty$ gives consistency and $ba\to0$
gives absence with high probability by Markov's inequality.
Section 6 describes the transition at bounded positive $ba$.

## 4. Realizing the words as actual drops

The positivity test describes the slope of the affine map on a
word. Its first contracting prefix with $j$ bits and $t$ ones
satisfies

$$
 2^j v=3^t u+C,\qquad 0\le C\le t3^{t-1}
$$

when $t>0$. The bound follows because the position $b_i$ of each
one, indexed from zero, satisfies $2^{b_i}\le3^i$ before that
first contraction. For $t=0$ the offset is zero. Every expanding
prefix stays above the starting integer. At the contracting
prefix $2^j-3^t\ge1$, so if $u> B_S:=S3^{S-1}$ and $t\le S$,
then $v<u$. Thus for local starts above $B_S$, the symbolic test
and the actual first-drop test agree for all levels up to $S$,
including the exclusion of words that contract earlier.

**Ordinary integers.** Choose $x$ uniformly from $1,\ldots,X$
and set $n=\lfloor(1-\delta)\log_2 X\rfloor$ for any fixed
$0<\delta<1$. Use the first $b=n$ shortened bits.
Parity lifting puts each word in exactly one residue class
modulo $2^n$. Consequently the word distribution is within
$2^n/X$ in total variation of independent fair bits.
Every input in this part of the orbit is at least $x/2^n$.
Discarding $x\le2^n B_S$ therefore allows all tests up to $S$.
Add at most

$$
                       \frac{2^n(1+B_S)}X                    \tag{7}
$$

to the total error probability of **any simultaneous conclusion**
for these levels. This tends to zero for $S=o(n)$. The result
concerns the initial segment of one trajectory per sampled integer.
There is no assumption on the time to reach 1.

**A long first drop.** Choose a uniform admissible outer word at
level $l$, then use the middle third as above. Any start realizing
this outer drop stays above its original value until the last step.
At most $B_S$ outer words have even one representative at most
$B_S$, since distinct words have disjoint parity classes.
Thus, outside an additional exceptional fraction at most

$$
                               B_S/W_l,                      \tag{8}
$$

the conclusions hold for **every** positive integer realizing
the chosen outer drop. This fraction is exponentially small
for $S=o(n)$ by (4). If instead one first takes the original
start cutoff to infinity conditional on the outer level, the
outer words are exactly uniform in that limit and the small
representatives have zero limiting weight.

The exact binomial law is a statement about the abstract word
experiment. Equations (7) and (8) control errors in transferring
it to actual orbits. They are unconditional error bounds and
do not justify conditioning a finite integer sample on an
arbitrarily rare exterior.

## 5. Simultaneous levels and a larger observation

For a collection of levels one can sum (6), or the corresponding
decoder failure bounds, and then add (7) or (8) **once**.
For example, from a long first drop, all levels through
$S=o((n/\log n)^{2/3})$ give consistent estimates simultaneously,
with absolute errors

$$
             O\!\left(\sqrt{s^{3/2}\log n/n}\right)
$$

with probability tending to one. A sufficiently small constant
times $(n/\log n)^{2/3}$ still permits any prescribed fixed
accuracy with high probability. A single requested level has
a transition at $s\asymp n^{2/3}$.

For ordinary integers, all levels through $S$ give simultaneous
consistency if $n S^{-3/2}e^{-\lambda S}\to\infty$. To check
this for any fixed accuracy use (4). At $s=S-j$ the lower bound
for $na_s$ is at least a constant times its bound at $S$ times
$e^{\lambda j}$. The sum of the error bounds is then dominated
by a convergent geometric sum tending to zero. A single-level
transition occurs at

$$
           \lambda s=\log n-\tfrac32\log\log n+O(1),
           \qquad n=\lfloor(1-\delta)\log_2 X\rfloor .
$$

These thresholds differ because the fair parity process and the
positive walk with a prescribed long endpoint use different
weights on the same local words.

**Using the suffix of each hit.** The same independent samples
support the [suffix witness test](Drop-suffix-decoder.md).
For $1\le m\le s-2$ retain the last $n_{m+1}$ bits after deleting
each hit's final 0. Conditional on $M_s$, that test has error at
most $\exp(-c M_s m^{-3/2})$ for some absolute $c>0$.
Combining with (5) and the transfer gives the following bounds.
The first column of observations uses only the bit in (2).
The second requires the indicated additional parity data.

| Target | Distance divisible by three | Stripped suffix |
|---|---:|---:|
| Admissible history length $m$ | $2\le m\le c_0s^{2/5}$ | $1\le m\le s-2$ |
| Failure bound for large $s$ in the word experiment | $D e^{-ba/96}+2e^{-c_1 ba/m^5}$ | $D e^{-ba/96}+e^{-c_2 ba/m^{3/2}}$ |

Here $ba\ge6$, and the constants can change between bounds.
The histories are the spacings in the first-drop length list,
ending just before the selected level. They are not earlier
visits of the orbit.

- Inside a long drop, the distance-only bound permits
  $m\asymp(n/\log n)^{4/35}$ at
  $s\asymp(n/\log n)^{2/7}$ with sufficiently small constants.
  With suffixes one can instead take **all** $m=s-2$ previous
  spacings simultaneously at every $3\le s\le c_3(n/\log n)^{1/3}$
  with high probability for small enough $c_3>0$. Indeed the
  exponent in the second bound is then at least a large constant
  times $\log n$. For a single requested level $s=o(n^{1/3})$
  suffices for the full history.
- For ordinary integers, the same simultaneous full suffix recovery
  holds whenever $n S^{-3}e^{-\lambda S}\to\infty$. For example
  take $\lambda S\le\log n-(3+\epsilon)\log\log n$ for fixed
  $\epsilon>0$ and $3\le s\le S$. The geometric summation used
  above applies again.

These are sufficient rates for the specified tests. They do not
exclude more informative uses of an orbit.

## 6. Rare hits

For either word model, if $d_s=o(b)$ and $ba_s\to\beta\in(0,\infty)$,
the count $M_s$ converges in distribution to a Poisson variable
of mean $\beta$. In the independent model this follows directly.
For each fixed $r$ the $r$th factorial moment counts ordered
$r$-tuples of different hit positions. Overlaps contribute zero.
There are $(1+o(1))b^r$ disjoint placements, each with probability
$a_s^r$. These are the Poisson factorial moments and they determine
the limit.

For completeness, the following argument gives the same asymptotic
for the conditioned middle third. It explains why the positivity
constraint leaves the rare-hit scale intact.

**Insertion estimate.** Force any fixed number $r$ of disjoint
patterns (1) with specified words in the middle third, with
$L=r d_s=o(n)$. If $E$ is the outer positive endpoint event,
then uniformly in the choices,

$$
               \Pr(E\mid\text{forced bits})=\Pr(E)+o(n^{-3/2}).
                                                               \tag{9}
$$

Cut off the first and final $\lfloor n/4\rfloor$ bits. Require
survival in the first piece and reversed survival from the
prescribed end height in the last piece. Denote their inner
heights by $x,y$. These two independent endpoint measures each
have total mass $O(n^{-1/2})$, maximum atom $O(1/n)$ by splitting
in half, and first moment $O(1)$ by stopping. The remaining
connection probability is at most $C/\sqrt n$ by the free
binomial atom bound, also with the forced bits. Restricting
$x,y$ to $[\varepsilon\sqrt n,M\sqrt n]$ therefore costs at most
$O((\varepsilon+1/M)n^{-3/2})$ on either side of (9).

On this compact scale the middle connection requires one exact
binomial count. Deleting the forced bits changes the length by
$o(n)$ and the required displacement by $O(r)$, since each
block has total height $A+h_s-1$. The count remains integral
because we deleted actual step counts. Both endpoint probabilities
are of order $n^{-1/2}$ and have ratio $1+o(1)$ by Stirling's
formula, uniformly for fixed $\varepsilon,M$.

It remains to compare positivity conditional on these endpoints.
Take a uniform middle bridge with the forced counts deleted.
Reinserting the fixed blocks changes its minimum by $O(r)$.
Each inserted block stays within a bounded distance **below**
its own starting point, even if it rises very high, and all
the retained vertices are translated by bounded amounts. For
a comparison, insert instead a uniform shuffle of the deleted
step counts in uniformly selected slots among the full positions.
The result is a uniform unrestricted bridge by permutation
symmetry. Its minimum differs from the shortened minimum by at
most the largest absolute partial sum of the shuffled increments.
This is $O_{\Pr}(\sqrt L)$ uniformly. Indeed the shuffled word
is an independent-step word conditioned on a displacement $O(r)$.
On either half its likelihood ratio to independent steps is bounded
by the binomial maximal mass bound and Stirling. Apply Kolmogorov's
maximal inequality on the first half and reverse on the last.

Finally the probability that the shortened minimum belongs to
$[-d,d]$ is $O_M((d+1)/\sqrt n)$ for $d=o(\sqrt n)$.
If the minimum is attained in the first half, stop upon first
reaching height at most $d$ in that half. The path then has to
stay above $-d-1$ for at least a quarter of its length. Up to
three quarters of the length the conditional likelihood ratio
to independent bits is bounded by $O_M(1)$ by the same binomial
comparison. Apply the survival estimate of §3 from height at
most $2d+1$. For a late minimum reverse the bridge and apply
the identical argument from its other end. Choose $d$ with
$\sqrt L+1=o(d)$ and $d=o(\sqrt n)$. The two conditional
positivity probabilities thus differ by $o(1)$.

The middle connection probabilities differ by $o(n^{-1/2})$
on the compact scale. Average over the two outside pieces and
then send $\varepsilon$ down to zero and $M$ to infinity. This
proves (9). Dividing by $\Pr(E)\asymp n^{-3/2}$ shows that
disjoint placements contribute $(1+o(1))a_s^r$ uniformly,
as required. The same first two factorial moments show
$M_s/(ba_s)\to1$ in probability if $ba_s\to\infty$.
The exact binomial marking law also gives independent Poisson
limits for the two label counts along any subsequence on which
$T_s$ converges, with means $\beta T$ and $\beta(1-T)$.

## 7. What can be learned from the labels alone?

There is a matching lower bound in a deliberately reduced experiment.
A hidden level $s$ is large compared with $m^{5/2}$. Give an
observer exactly $B$ independent hit labels from (2), with no
positions, lengths, hit counts or other information about $s$.
Uniformly over such levels, the number of labels needed for the
preceding $m$ spacings at error probability at most
$\delta\le1/4$ is of order $m^5\log(1/\delta)$ for large $m$.
The upper bound is (3) and the length decoder.

For the lower bound take levels approaching $h_{m+1}$ from
opposite sides. The earliest of the requested comparisons
changes at this cut. By the [jump law](Drop-phase-recovery.md)
one can choose two arbitrarily large such levels with parameters
$t,t'$ separated by at most $C m^{-5/2}$, both bounded away
from zero and one. Their one-label affinity satisfies

$$
 \rho=\sqrt{tt'}+\sqrt{(1-t)(1-t')}\ge 1-C' m^{-5}.
$$

For $B$ labels the affinity is $\rho^B$. By Cauchy–Schwarz
applied to the sum and difference of the square roots of the two
probability mass functions, total variation is at most
$\sqrt{1-\rho^{2B}}$. Any decoder successful at both parameters
must have total variation at least $1-2\delta$, whence
$\rho^{2B}\le4\delta(1-\delta)$. Taking logarithms gives the
claimed lower bound. This does not bound the information in
the full binary path, as the suffix test illustrates.

All results here concern finite observed paths, high-probability
samples or the stated conditional distributions. They do not
give typicality for a hypothetical cycle or require the minimum
of an orbit to have a first drop.
