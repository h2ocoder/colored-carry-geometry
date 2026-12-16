# The exceptional split at length eight

[Reproduce the counts and figure](../experiments/drop_gap_phases.py) ·
[Common divisors of successive gaps](Drop-distance-law.md) ·
[Earlier family table](Drop-prime-indices.md)

Two families give a first drop in eight ordinary operations. They
start at $11$ and $23$ and land at $10$ and $20$. Every other start
in either family has the same destination modulo three as its
representative. **Eight is the only odd-start level whose infinite
families split evenly between the two possible residues.** The
majority at every other level can be read off before enumerating
a single family.

This note proves three statements.

1. A one-step change in the integer part of $s\log_2 3$ predicts
   which residue wins. This gives a test for two consecutive drops
   on the same orbit.
2. Ordering the levels by the fractional part instead gives a
   limiting profile. Its jumps are determined by the short drops
   themselves. Even for two drops at the same growing level, the
   probability that both gaps are multiples of three has no limit.
3. For the fraction of drops ending in at least four consecutive
   halvings, every level creates a strict jump. The set of subsequential
   limits is perfect, nowhere dense and has Hausdorff dimension at
   most $1/2$. This dimension statement concerns the halving statistic.

![Three statistics calculated by integer recurrence for levels 512 to 2048](drop-gap-phases.png)

The dots come from exact family counts, with rounding only for display.
The guides are at the phases of the two shortest odd-start levels.
The steps persist at arbitrarily large levels.

## 1. A finite rule

Use a 1 for $(3x+1)/2$ on odd inputs and a 0 for $x/2$ on even ones.
Stop immediately below the start, even at an even destination. Put

$$
 \alpha=\log_2 3,\quad A=\alpha-1,\quad
 n_s=\lfloor s\alpha\rfloor,\quad h_s=s\alpha-n_s,\quad n_0=0.
$$

Level $s\ge1$ means $s$ odd inputs and $k_s=n_s+1$ shortened
steps, or $s+k_s$ ordinary operations. A family is specified by
the parity word of a first drop. We count **infinite families**,
each once. Equivalently, sample uniformly up to $X$ conditional
on this level, then take $X\to\infty$.

To see the equivalence, the first $j$ bits with $a$ ones give an
affine map of slope $3^a/2^j$ and nonnegative intercept. A proper
prefix of slope below one bounds the possible starts. Slope one is
impossible at positive length. When every proper prefix expands,
the contracting full word works for every sufficiently large start in
its unique class modulo $2^{k_s}$. Each next parity picks one of
the two lifts, since adding $2^j$ changes the input after $j$ steps
by the odd number $3^a$. These facts also show that any infinite
odd-start family has the indicated step count. No claim is made
that there are no exceptional finite families.

Delete the final compulsory zero. The remaining word has length
$n_s$ with $s$ ones. Read a 1 as a step $+A$ and a 0 as $-1$.
Exactly the words with every nonempty partial sum positive qualify.
Their final height is $h_s\in(0,1)$. Call their number $W_s$.
Let $J$ be the number of trailing zeros **after deletion**, and
let $T_s$ be the fraction with $J$ odd. The last odd operation is
followed by $J+2$ halvings counting the one within the odd step.
Thus its destination $y$ satisfies

$$
 y\equiv 2^{-J-2}\equiv (-1)^J\pmod 3,\qquad
 T_s=\Pr(y\equiv2\pmod3).
$$

| Odd inputs $s$ | Ordinary length | $n_s-n_{s-1}$ | Families landing at 1 mod 3 | Families landing at 2 mod 3 |
|---:|---:|---:|---:|---:|
| 1 | 3 | 1 | 1 | 0 |
| 2 | 6 | 2 | 0 | 1 |
| 3 | 8 | 1 | 1 | 1 |
| 4 | 11 | 2 | 1 | 2 |
| 5 | 13 | 1 | 4 | 3 |
| 6 | 16 | 2 | 4 | 8 |
| 7 | 19 | 2 | 13 | 17 |
| 8 | 21 | 1 | 49 | 36 |

**Theorem 1.** Except for $T_3=1/2$,

$$
 \operatorname{sign}(2T_s-1)=2(n_s-n_{s-1})-3.
$$

**Proof.** For $s\ge2$ let $j_0=n_s-1-n_{s-1}\in\{0,1\}$.
The number $N_j$ of words with $J=j$ is the count of positive
prefixes with $s-1$ ones and length $n_s-1-j$, followed by
$1\,0^j$. Positivity at the final height suffices for that
suffix. Thus $N_j=0$ before $j_0$. Starting at $j_0$, the counts
are nonincreasing. Indeed each shorter prefix extends by a zero
to a longer one while its length stays at most $n_{s-1}$.

Pair $N_{j_0}$ with $N_{j_0+1}$, then $N_{j_0+2}$ with
$N_{j_0+3}$, and continue. For $s\ge5$ the second pair is
strict. Its longer prefix can end in 1, since a positive prefix
with $s-2$ ones and length $n_{s-1}-3$ exists. This length lies
between $s-2$ and $n_{s-2}$, and putting the ones first works.
After appending 1 the resulting prefix is missed by the extension
by zero. The first four rows finish the proof. $\square$

**Two successive drops.** Write $x\to y\to z$ for two actual
first drops at prescribed levels $s,t$ and $g=x-y$, $f=y-z$.
Here and below repeated arrows restart the first-drop test at
the boundary. In the limit over starts the two words are
independent and uniform. Each concatenation selects one class
modulo $2^{k_s+k_t}$ with only a bounded initial segment missing.
The initial $x$ is independently uniform modulo three.

Both gaps are multiples of three exactly when $x,y,z$ agree
modulo three. Hence

$$
 \boxed{\Pr(3\mid\gcd(g,f))
 =\frac{T_sT_t+(1-T_s)(1-T_t)}3
 =\frac{1+(2T_s-1)(2T_t-1)}6.}                 \tag{1}
$$

The probability is above $1/6$ for matching increments and
below $1/6$ for different increments, unless either length is
eight, in which case it is exactly $1/6$. For instance, lengths
11 and 19 yield $47/270$ and lengths 13 and 19 yield $103/630$.
The same formula gives $1/3$ for lengths 3 and 3, and zero for
lengths 3 and 6.

## 2. The limiting profile and its jumps

The probability space used to count words below is auxiliary.
Set $p=1/\alpha$, $q=1-p$. Choose independent steps $+A,-1$
with probabilities $p,q$, giving a walk $S_n$ of mean zero.
Write $u_n(v)$ for the probability of ending at $v$ with every
nonempty partial sum positive, and $u_0(0)=1$. Define

$$
 H(x)=\sum_{n\ge0}\sum_{0\le v<x} u_n(v),\qquad
 w_s=W_s p^s q^{n_s-s}.
$$

The strict inequality matters. Put $H(x)=0$ for $x\le0$.
On $0<x\le1$ this becomes $H(x)=1+\sum_{h_s<x}w_s$.
Indeed every positive endpoint below one identifies its unique
level, since $\alpha$ is irrational. Section 4 proves

$$
 H(1)=1/q,\qquad H(x)=O(1+x)\ (x>0),\qquad
 u_n(v)=\frac{H(v)+O_K(n^{-1/2})}{\sqrt{2\pi pq}\, n^{3/2}}
 \quad (0<v\le K)                                           \tag{2}
$$

uniformly over endpoints attainable at time $n$. Conditioned on positivity
and endpoint $h_s$ at time $n_s$, all our words have identical
weight. Deleting $j$ final zeros is bijective with positive walks
to $h_s+j$ in $n_s-j$ steps. For each fixed $j\ge0$ and sufficiently large $s$ this gives

$$
 \Pr_s(J\ge j)=q^j\frac{u_{n_s-j}(h_s+j)}{u_{n_s}(h_s)}
 = q^j\frac{H(h_s+j)}{H(h_s)}+O_j(s^{-1/2}).                \tag{3}
$$

The limiting tails are bounded uniformly by $O((1+j)q^j)$.
Truncating the alternating sum for odd $J$ at a fixed index,
then taking that index to infinity, proves

$$
 T_s=T(h_s)+o(1),\quad T(h)=\frac{B(h)}{H(h)},\qquad
 B(h)=\sum_{j\ge1}(-1)^{j+1}q^j H(h+j),\quad 0<h\le1.     \tag{4}
$$

The convergence is along the entire sequence of levels. In
particular it also holds when the arguments approach a jump.

**An expression using only the finite families.** Within $(0,1)$
the cumulative functions $H$ and $B$ have jumps

$$
 \Delta H(h_s)=w_s,\qquad \Delta B(h_s)=w_s T_s.
$$

Here $\Delta$ is right limit minus left limit. For the second
identity, an atom of $H$ at $h_s+j$ comes from a positive word
of length $n_s-j$ with $s$ ones. Restoring $j$ zeros accounts
for exactly the mass $w_s\Pr_s(J\ge j)$ after multiplication by
$q^j$. Alternating the tails selects odd $J$. Every atom of
every shifted term in (4) in this interval arises this way.
The variations are summable by the linear bound in (2), so
there is no other contribution to increments. There are no
atoms at positive integers. Using $B(0+)=qH(1)-qB(1)$ gives

$$
 T(h)=\frac{B_0+\sum_{h_s<h} w_s T_s}{1+\sum_{h_s<h}w_s},
 \qquad B_0=\frac{1-q\sum_{s\ge1} w_s T_s}{1+q}.            \tag{5}
$$

Thus crossing the phase of a short level adds that very level's
distribution to the mixture. The length-3 word adds mass at
residue 1. The length-6 word adds mass at residue 2.

**Theorem 2.** Even when $s=t\to\infty$, the probability in
(1) has no limit.

**Proof.** Take $b=h_2=2\alpha-3$, strictly between 0 and $A$.
Throughout $0<h_s<A$ the increment is two. By Theorem 1,
$T_s>1/2$ there. The phases visit every open subinterval
infinitely often by irrational rotation. Write $T_-,T_+$ for
the left and right limits at $b$. Equation (4) gives $T_-\ge1/2$.
Also $T_-<1$, since $J=2$ has limiting mass
$p q^2 H(b+2-A)/H(b)>0$ on the left, by removing $100$
and applying (2). At $b$ the single stripped word $110$
contributes $w_2=p^2q$ with $T_2=1$, so

$$
 T_+=\frac{H(b)T_-+p^2 q}{H(b)+p^2 q}>T_-.
$$

The function $[x^2+(1-x)^2]/3$ is strictly increasing for
$1/2\le x\le1$. Approaching $b$ from the two sides therefore
gives different limits in (1). $\square$

The full gcd cannot have a limiting probability law. The
[divisor theorem](Drop-distance-law.md) also shows that even
the probability of coprimality oscillates. Averaging over
$s=1,\ldots,N$ removes the choice of phase. For example the
average of (1) for equal levels tends to
$\int_0^1[T(h)^2+(1-T(h))^2]\,dh/3$ by equidistribution of
irrational rotations and Riemann integrability of the profile.

### Magnitudes and a finite certificate

| $s$ | $h_s$ | Fraction landing at 2 mod 3 | Probability both gaps are multiples of 3, $s=t$ |
|---:|---:|---:|---:|
| 308 | 0.16845022 | 0.561647 | 0.169200 |
| 667 | 0.16998798 | 0.614782 | 0.175450 |
| 307 | 0.58348772 | 0.620180 | 0.176295 |
| 666 | 0.58502548 | 0.434400 | 0.169536 |

These are rounded finite-level values. The following are rigorous
enclosures for **one-sided limits** of $T$.

| Phase crossed | From below | From above |
|---|---:|---:|
| $h_2=2\alpha-3$ | [0.5491, 0.5704] | [0.6024, 0.6211] |
| $h_1=\alpha-1$ | [0.6093, 0.6249] | [0.4290, 0.4399] |

The [checker](../experiments/drop_gap_phases.py) computes exact
counts through 2,048 and rational lower bounds on each residue's
weight. By $H(1)=1/q$, the entire omitted weight, including
roundoff, is bounded by $1/q_{\rm low}-1$ minus those lower
bounds. It is below 0.04. Allocate this budget arbitrarily
between the two residues on either side of the cut. At fixed $q$
formula (5) is linear-fractional with positive denominator,
so the bounds occur at vertices of that simplex, including
the option of using zero budget. At fixed allocation it decreases
with $q$. Testing the endpoints for $q$ suffices. Logarithms
are enclosed by a rational series with geometric remainder.
The certificate is independent of the proof of nonconvergence.

## 3. The last four halvings

The bottom panel of the figure has an additional ordering property.
Let $R_s=\Pr_s(J\ge2)$, and for $0<h<1$ put

$$
 R(h)=q^2 H(h+2)/H(h).
$$

**Theorem 3.** The profile $R$ is strictly decreasing, with a
downward jump at **every** $h_s$ and no continuous component of
variation. The set of subsequential limits of $R_s$ is a perfect,
nowhere dense compact set of Hausdorff dimension at most $1/2$.

**Proof.** Restoring two zeros as in §2 gives

$$
 R(h_s+)-R(h_s)=\frac{w_s}{H(h_s)+w_s}\big(R_s-R(h_s)\big).
                                                               \tag{6}
$$

We show $R_s<R(h_s)$ for each $s$. The identity

$$
 H(x)=p H(x-A)+q H(x+1)\qquad(x>0)                            \tag{7}
$$

follows by splitting positive paths by their last step. The
empty path contributes one and a final negative step requires
a previous height greater than one. The subtraction $qH(1)=1$
cancels the empty path. No positive path ends at exactly one.

Starting from $h=h_s$, take steps $-A,+1$ with respective
probabilities $pH(x-A)/H(x)$ and $qH(x+1)/H(x)$ at height $x$.
They sum to one and the walk stays positive. The probability
of starting with two up steps is $R(h)$. At time $n=n_s$,
condition on any attainable end $y>0$. All paths to $y$ that
stay positive are equally likely, since the $H$ ratios telescope
and the endpoint determines the step counts.

Compare this law with the uniform paths from $h$ to zero in
$n$ steps, positive before the end. They are precisely the
reversed stripped words with signs reversed. Their two-up
probability is $R_s$. For $n=1$ this is zero and the desired
inequality is strict. For $n\ge2$, pair a path to zero starting
with two up steps with a path to $y$ missing that event. The
first path is higher at time 2 and lower at time $n$. Their
height difference is a multiple of $\alpha$ changing by at most
$\alpha$ per step. Swap tails at the first meeting from time 2
onward. This is injective into pairs where the path to $y$ starts
with two up steps and the path to zero does not. Both paths obey
their positivity conditions. Counting pairs gives the weak
inequality for each $y$.

There is strict inequality for $y=h+n$, the all-up path.
A path to zero missing the two up steps is supplied by a
stripped forward word ending in $10$, with the remaining ones
first and then the remaining zeros before this suffix. The
prefix before $10$ has height $h+1-A>0$ and the counts are
available for $s\ge2$. Averaging over $y$ proves strictness.

The increments of $H(h)$ and $q^2H(h+2)$ on $(0,1)$ are sums
of atoms at $h_s$. The variation of their ratio on any interval
is bounded by a constant times the sum of their variations
there, since the denominator is at least one and both are
bounded. Its variation measure is therefore also purely atomic.
All jumps are negative by (6), and their locations are dense.
This proves strict decrease.

By (2), $w_s=O(s^{-3/2})$, and by (3),
$R_s-R(h_s)=O(s^{-1/2})$. Hence the jumps in (6) are $O(s^{-2})$.
The cluster set consists of the one-sided limits of $R$,
including the appropriate limits at 0 and 1. This follows from
(3), density and monotonicity. It is compact, and no value is
isolated because it can be approached strictly from at least
one side. Remove the first $N$ jump locations from the phase
interval. The closures of the images of the $N+1$ open
intervals cover the cluster set, including both sides of each
removed jump. Their diameters sum to $O(1/N)$ by the jump tail.
For $1/2<d<1$ the sum of their $d$th powers is at most

$$
 (N+1)^{1-d} O(N^{-d})=O(N^{1-2d})\ \longrightarrow\ 0.
$$

This proves the dimension bound and rules out any interval in
the cluster set. $\square$

## 4. Proof of the walk estimate

This is a self-contained specialization of the positive-walk
factorization. All estimates here are for the fixed two-step
distribution from §2.

**Finiteness.** Reversing a positive path makes its last endpoint
a strict upper record. Thus $H(x)$ counts the expected number of
strict records of height below $x$, including time zero. A record
followed immediately by a $+A$ step is another record. Such
successful record starts are spaced by at least $A$ in height.
Taking expectations gives $pH(x)\le\lceil x/A\rceil$ for $x>0$.

The centered walk exits the positive half-line almost surely.
Indeed stop after at least one step on leaving $(0,L)$. Exit
occurs almost surely by runs of negative steps. The stopped
process is bounded, and mean zero gives upper-exit probability
at most $1/(L+1)$ since the lower exit is at least $-1$.
Let $L\to\infty$. Summing the probabilities of the first failure
on the next negative step gives $qH(1)=1$.

**An exact identity.** Write $b_n(v)=\Pr(S_n=v)$ without a
positivity constraint. For $v>0$,

$$
 n u_n(v)=\sum_{j=0}^{n-1}\sum_{0\le y<v}u_j(y)b_{n-j}(v-y).  \tag{8}
$$

To derive it let $P$ denote the one-step distribution, and
$U_+,U_-$ the generating series in $z$ for paths staying
strictly positive or strictly negative, each with constant term
the unit mass at zero. The coefficients are measures on endpoints
multiplied by convolution. Splitting an unrestricted path at
its unique minimum and reversing the part before that minimum
gives $U_- U_+=(1-zP)^{-1}$. Uniqueness follows because no
nonempty path segment has zero displacement. In the formal
logarithm the nonconstant coefficients of $\log U_+$ have
positive support and those of $\log U_-$ negative support.
Keeping the positive part of $\sum_{r\ge1}z^r P^{*r}/r$,
differentiating and multiplying by $zU_+$ gives (8).

**Uniformity and error.** For $0<v\le K$ there are $O_K(1)$
attainable endpoints per time in $[0,K]$. The unrestricted
binomial masses are $O(n^{-1/2})$ uniformly. Let $M_n$ be the
maximum of $j^{3/2}u_j(y)$ for $1\le j\le n$ and $0<y\le K$,
including zero in the maximum. In (8) the part $j\le n/2$ is
$O_K(n^{-1/2})$ by finiteness of $H(K+1)$. The remainder is
$O_K(M_{n-1}/n)$ by summing $(n-j)^{-1/2}$. Thus

$$
 n^{3/2}u_n(v)\le C_K+C_K M_{n-1}/\sqrt n .
$$

For sufficiently large $n$ the second coefficient is at most
$1/2$, so induction bounds $M_n$. For $j\le n/2$ and attainable
$v,y$ in (8), the implied remaining count differs from its
binomial mean by $O_K(1)$ and is integral. For large $n$ it is
in range. Stirling's formula gives uniformly

$$
 \sqrt n\, b_{n-j}(v-y)=(2\pi pq)^{-1/2}+O_K((j+1)/n).
$$

The weighted errors sum to $O_K(n^{-1/2})$ using the bound
on $M_n$. The missing tail of $H(v)$ for $j>n/2$ has the same
bound. Multiplying (8) by $\sqrt n$ now proves (2).

## 5. What generalizes to other multipliers?

Take an odd multiplier $a\ge3$ with odd branch $(ax+\epsilon)/2$,
$\epsilon\in\{1,-1\}$. Use the same notation with
$\alpha=\log_2 a$, $A=\alpha-1$ and $l=\lfloor\alpha\rfloor$.
Again count infinite families. With the negative sign some small
starts may drop despite an expanding prefix, but every expanding
prefix eventually stays above the start and a contracting prefix
eventually drops. The family test by slopes is unchanged.

**Residue ordering.** For any divisor $d>1$ of $a$, let
$r=\operatorname{ord}_d(2)$ and $j_0=n_s-1-n_{s-1}$. List
the following residues, one for each $i=0,\ldots,r-1$.

$$
             \epsilon\,2^{-j_0-2-i}\pmod d
$$

Their destination frequencies are nonincreasing in the displayed
order. All other residues have zero frequency. The first residue
is the unique most frequent for all sufficiently large $s$.

Indeed $y\equiv\epsilon\,2^{-J-2}\bmod d$. For $s\ge2$,
§1 still gives $N_{j_0}\ge N_{j_0+1}\ge\cdots$. Sum by classes
of $J-j_0$ modulo $r$. For strictness choose a multiple $b$ of
$r$ with $l\le b\le n_{s-1}-(s-1)$. The upper bound grows
without bound. Now $s-2\le n_{s-1}-b-1\le n_{s-2}$, so
the same extra prefix ending in 1 gives
$N_{j_0+b}>N_{j_0+b+1}$. For $s=1$ there is a single word
with $J=j_0$.

| Rule | Modulus | If $n_s-n_{s-1}=l$ | If $n_s-n_{s-1}=l+1$ |
|---|---:|---:|---:|
| $3x+1$ | 3 | 1 | 2 |
| $3x-1$ | 3 | 2 | 1 |
| $5x+1$ | 5 | 2 | 1 |
| $7x+1$ | 7 | 1 | 4 |

Entries give a most frequent destination, allowing small-level
ties. For $3x-1$ the exchange of labels leaves the entire
two-gap test (1) unchanged. For general $d\mid a$, replace
the numerator in (1) by the dot product of the two distributions
on residues modulo $d$ and divide by $d$ instead of three. This
follows from the same concatenation and initial-residue argument.

**The halving statistic.** The conclusion of Theorem 3 holds
for $J\ge l+1$, meaning at least $l+3$ final halvings. In (3)
and (6) use $j=l+1$ and profile $q^j H(h+j)/H(h)$.
In the path comparison, after $j$ steps the all-up prefix is
strictly higher than any other prefix. For $s=1$, $n_1<j$.
For $s\ge2$, a reversed path to zero missing the all-up prefix
comes from a stripped word ending in $1\,0^l$, with the other
ones first. It exists because $n_s-s\ge l$ and
$h_s+l-A>0$. The record, local estimate, strict jump and
dimension arguments are unchanged. Thus the same phenomenon
appears at a shifted threshold for $5x+1$ and $7x+1$.

## 6. Context and scope

- The parity classes and coefficient stopping time are classical.
  See [Terras (1976)](https://matwbn.icm.edu.pl/ksiazki/aa/aa30/aa3034.pdf)
  and the [project's earlier work on dropping times](https://vixra.org/abs/2403.0077).
- For the positive-walk framework see [Vatutin and Wachtel](https://arxiv.org/abs/0711.1302).
  A [public rStation discussion, equations P3–P17](https://rstation.ai/r/collatz/posts/61)
  already develops a moving phase and nonconvergence for residual
  survival times. [rStation 184](https://rstation.ai/problems/collatz/papers/184)
  addresses ternary laws under an avoidance condition involving
  smaller starts. These online research notes deserve comparison
  before any priority claim.
- The questions isolated here concern the terminal parity of the
  number of halvings at a prescribed level, the collision of two
  successive gap residues, and the strict jumps of the four-halving
  probability. The last result establishes a fractal property of a
  set of limiting frequencies. It says nothing about a fractal
  distribution of the indices of primes.
- All conclusions concern observed first drops or conditional
  limits of them. A minimum of a nontrivial cycle would never
  drop. These results alone cannot rule out such a cycle.

To regenerate the exact checks run
`python3 experiments/drop_gap_phases.py`. Add
`--plot research/drop-gap-phases.png` to recreate the illustration
with Matplotlib.
