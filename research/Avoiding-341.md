# Avoiding 11 and 31 in a narrow band

[Joint upper bound](Mixed-341.md) · [Exact checker](../experiments/avoiding_341.py) · [Words and examples](../experiments/avoiding_341_results.json)

For $3x+1$, each odd step has the form $2^e x'=3x+1$. We track
the primes 11 and 31 separately. Both divide 341, so avoiding
each of them makes the entire score in the joint upper bound zero.

**A narrow threshold.** For every odd integer start $X>1$, staying within
$[X,2.453355X]$ for 95,596 odd steps forces a hit of 11 or 31.
With factor 2.453365 one can avoid both for arbitrarily many steps. The last section proves this with exact finite checks. The
shorter examples below explain the construction with factor 2.5.

**Rational cycles.** There are infinitely many distinct cycles of
positive rationals with odd numerator and denominator satisfying all
of the following conditions.

* Every step uses exactly one or two halvings.
* All reduced numerators and denominators are coprime to 341.
  Every reduced denominator is divisible by 7.
* The largest state is less than $5/2$ times the smallest.
* The minima tend to infinity along the family. The average number
  of halvings approaches $\log_2 3$ from above.

**Integer paths.** For every positive integer $L$ there is a positive odd
integer $y_0<1364\cdot3^L$ whose next $L$ odd steps use only one or
two halvings and whose states $y_0,\ldots,y_L$ are all coprime to 341.
Every later state through this window satisfies

$$
y_0<y_j<\tfrac52 y_0,\qquad 1\le j\le L.
$$

Thus no fixed window forces even one of these prime hits before a
drop, under these size and division restrictions. The integer start
can change with the window. The rational cycles carry a factor of 7
in their denominators. Neither result supplies an infinite escaping
integer orbit or an integer cycle.

## Two words meeting at one residue

Use $\alpha=\log_2 3$. For a word of positive exponents write
$E_j$ for the sum of its first $j$ digits and
$\Delta_j=j\alpha-E_j$. The multiplicative part through step $j$
is $2^{\Delta_j}=3^j/2^{E_j}$.

Read these words from left to right, one halving count per digit.

~~~text
A   11221212122211221212212121221212212122122112212121222
B   11221212122122121221212212122112212121222
~~~

Both words take 263 back to 263 modulo 341, using
$r\mapsto(3r+1)2^{-e}$. Every intermediate residue is coprime to
341. The checker lists all the residues and compares the prefix
multipliers by exact fractions. An entry $(j,E_j)$ identifies a prefix.

| Word | Full word | Smallest multiplier | Largest multiplier |
|---|---|---|---|
| $A$ | $(53,84)$ | $(41,65)$ | $(9,13)$ |
| $B$ | $(41,65)$ | $(29,46)$ | $(9,13)$ |

Put $d=53\alpha-84>0$ and $c=65-41\alpha>0$.
Word $A$ raises the discrepancy by $d$ and word $B$ lowers it by $c$.
Their ratio $d/c$ is irrational because $\alpha$ is irrational and
$53\cdot65-41\cdot84=1$.

## Controlling the size throughout a long word

Choose positive counts $a,b$ of $A,B$, each congruent to 1 modulo 30,
so that

$$
0<\eta=bc-ad<c
$$

tends to zero. Indeed for $a=1+30k$ the fractional parts of
$(ad/c-1)/30$ are dense by irrational rotation. Take them approaching
1 from below and set $b=1+30\lceil(ad/c-1)/30\rceil$.
The word has length $s=53a+41b$ and total halvings $N=84a+65b$,
so $N-s\alpha=\eta$.

At the start set a running value $z=c$. Update it by adding each
digit's discrepancy $\alpha-e$. At each block boundary choose
$A$ if $z<c$ and $B$ if $z>c$. At equality either choice is allowed.
The initial blocks may be $AB$ or $BA$. Both end at $d$ after two
blocks and can use exactly the same suffix.

All block boundaries lie in $[0,c+d]$. After $a+b$ blocks the value
must be congruent to $c-\eta$ modulo $c+d$, because the two available
increments differ by $c+d$. As $0<c-\eta<c+d$, the endpoint equals
$c-\eta$. This also forces the actual counts to be $a,b$.

During $A$ the initial value belongs to $[0,c]$. During $B$ it
belongs to $[c,c+d]$. The prefix table now bounds $z$ everywhere by

$$
\underbrace{\min\{-c,c+29\alpha-46\}}_{19-12\alpha}
\le z\le
\underbrace{c+d+9\alpha-13}_{21\alpha-32}.
$$

The width $W$ of this interval therefore satisfies

$$
2^W=\frac{3^{33}}{2^{51}}<2.47.
$$

## Closing over the rationals and excluding the integers

A full word gives the affine map
$F(x)=(3^s x+C)/2^N$. Compute its constant starting at $C_0=0$
with $C_{j+1}=3C_j+2^{E_j}$. The table gives each block's
coefficients $(u,v)$ in $r\mapsto ur+v$.

| Word | Modulo 11 | Modulo 31 | Modulo 7 |
|---|---|---|---|
| $A$ | $(1,0)$ | $(22,26)$ | $(5,5)$ |
| $B$ | $(8,7)$ | $(13,6)$ | $(3,3)$ |

The total slope modulo these three primes is respectively 8, 7,
and 1. This follows by multiplying slopes and using
$a\equiv b\equiv1\pmod{30}$. Hence $D=2^N-3^s$ is coprime to 341
and divisible by 7. The first two blocks $AB$ and $BA$ act
modulo 7 by adding 4 and 6 respectively. Appending the common
suffix preserves their difference up to a nonzero multiplier.
At least one ordering has a nonzero final translation, so choose it.
This guarantees $7\nmid C$.

Since $\eta>0$, the fixed point $x_0=C/D$ is positive. All cyclic
rotations have the same $D$ and odd positive constants, as the first
term in the constant is odd and all later terms are even. Thus the
states are odd rationals and all indicated divisions are exact.
The factor of 7 in the reduced denominator persists at every step
because multiplying the numerator by 3 and adding the denominator
preserves its nonzero residue modulo 7. The fixed point modulo 341 is
unique since $D$ is invertible there. It must be 263. The residue
checks on the blocks give the required avoidance at every state.

Multiplying around this rational cycle yields

$$
\prod_{i=0}^{s-1}\left(1+\frac1{3x_i}\right)=2^\eta,\qquad
\min_i x_i\ge\frac1{3(2^\eta-1)}.
$$

In particular the minima tend to infinity and there must be
infinitely many distinct cycles. For $i<j$, the ratio $x_j/x_i$
is $2^{z_j-z_i}$ times a subproduct between 1 and $2^\eta$.
Consequently $\max x_i/\min x_i\le 2^{W+\eta}<5/2$ once
$\eta$ is sufficiently small.

## Lifting long stretches to positive integers

For a desired length $L$, take a cycle with $s>L$ and

$$
0<\eta<\min_{1\le j\le L}(\lceil j\alpha\rceil-j\alpha).
$$

Start at a position minimizing $z_i$ among $0\le i<s$.
Write $H_j$ for the first $j$ halving counts summed in this rotation.
For every $1\le j\le L$,

$$
-\eta\le j\alpha-H_j\le W.
$$

Indeed a prefix crossing the original endpoint gains a correction
of $-\eta$ and crosses at most once. The choice of $\eta$ excludes
every negative value in this interval, and irrationality excludes
zero. Thus every prefix multiplier lies in $(1,2^W]$.

Let $p/q$ be the rational state at the rotated start and put
$R=341\cdot2^{H_L+1}$. Choose the unique integer $y_0\in[R,2R)$
congruent to $pq^{-1}$ modulo $R$. Through step $j$, the difference
between the integer and rational iterates is
$3^j(y_0-p/q)/2^{H_j}$. The congruence gives a multiple of
$341\cdot 2^{H_L+1-H_j}$ in rationals with odd denominators.
In particular every integer-path quotient is odd and integral,
since its forward formula has only a power-of-two denominator and
the difference formula gives an odd denominator. This also proves
that every residue modulo 341 agrees with the rational cycle.

The affine formula on the rotated path now gives

$$
1<\frac{y_j}{y_0}
=\frac{3^j}{2^{H_j}}
\left(1+\frac1{3y_0}\sum_{i=0}^{j-1}\frac{2^{H_i}}{3^i}\right)
\le 2^W\left(1+\frac{L}{3R}\right)<\frac52.
$$

For the last inequality use $R\ge341\cdot2^{L+1}$ and $L\le2^L$.
Finally $y_0<2R<1364\cdot3^L$ since $2^{H_L}<3^L$.


## Reproducible examples

The checker uses exact integer tests throughout. Displayed decimal
values are truncated. Both example words are primitive because
$\gcd(s,N)=1$.

| $a$ | $b$ | $s$ | $N$ | Smallest state | Largest state | Ratio |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 94 | 149 | 2119.64197 | 5210.84269 | 2.45835 |
| 331 | 61 | 20044 | 31769 | 515030.07358 | 1280303.08341 | 2.48588 |

For the first cycle, rotate to zero-based position 82. Even the
least positive representatives of the congruence work in the
following windows, as the checker verifies directly.

| Integer start | Odd steps above start | Halvings |
|---:|---:|---:|
| 1002055559239 | 20 | 31 |
| 58476645599564718637149050868492169441197058119 | 93 | 147 |

Run **python3 experiments/avoiding_341.py** to reproduce the JSON.

## How narrow can the band be?

Let $\mathcal R$ be the infimum of ratios $R$ for which there are
arbitrarily long odd integer paths starting at some $X>1$,
avoiding both 11 and 31 at every position and satisfying
$X<x_j\le RX$ at every later position in the window.
The start may vary. The following computer-assisted bounds have
gap $10^{-5}$.

$$
\boxed{2.453355\ \le\ \mathcal R\ \le\ 2.453365.}
$$

The lower endpoint itself fails. Write $R_{-}=2.453355$.
For **every odd integer $X>1$**, by odd step 95,596 at least one
of three things must have happened.

* The orbit has dropped below $X$.
* It has exceeded $R_{-}X$.
* A state, possibly $X$ itself, has been divisible by 11 or by 31.

In particular every nontrivial positive integer cycle must either
exceed this ratio of maximum to minimum or contain a multiple of 11
or 31. This is a disjunction. It does not force a simultaneous hit of
both primes, or a large frequency of hits.

### Lower bound for large starts

Set $K=95596$ and $T=10^{11}$. Assume $X\ge T$ and all states through
step $K$ lie in $[X,R_{-}X]$. No step can have $e\ge3$, since
$(3R_{-}X+1)/8<X$. Multiplication through each prefix gives

$$
1-\frac{K}{3T}\le
\left(1+\frac1{3T}\right)^{-j}
\le \frac{3^j}{2^{E_j}}
=\frac{x_j}{X}\prod_{i<j}\left(1+\frac1{3x_i}\right)^{-1}
\le R_{-}.
$$

Test the following finite recurrence with
$\ell=1-K/(3T)$ and $h=R_-$. At layer 0 put every unit modulo 341
in the set indexed by $E=0$. For each current residue $r$ at index
$E$ and each $e\in\{1,2\}$, put
$r'=(3r+1)2^{-e}\bmod341$ into the next layer at $E'=E+e$
if and only if

$$
\gcd(r',341)=1,\qquad \ell\,2^{E'}\le3^{j+1}\le h\,2^{E'}.
$$

Here $j$ is the current layer. The possible future transitions depend
only on $j,E,r$, so merging duplicate states loses no satisfying word.
The first empty layer is $K$. This computation uses integer shifts
and comparisons after clearing denominators. It also applies to positive
rational orbits with odd denominators coprime to 341 under the same
size restrictions.

### Excluding all small integer starts

For **every odd integer $3\le X<T$**, some state through step 28 lies
outside $[X,R_{-}X]$, even without imposing any prime restrictions.
This improves the short-window conclusion for every smaller ratio too.

The checker tries odd starts 3 through 999 directly. The maximum
first exit time is eight. For $1001\le X<T$, suppose the first 24
steps stay in the band. Again $e\ge3$ is impossible. Keep prefixes
for which each multiplier is between $1-24/(3\cdot1001)$ and $R_{-}$,
using the preceding argument. There are 256 words through step 24,
each with $E=37$ or 38. For its affine constant $C$, the necessary
condition that the final state be odd gives

$$
X\equiv(2^E-C)\,(3^{24})^{-1}\pmod {2^{E+1}}.
$$

The modulus exceeds $T$. These words yield only 68 possible starts
in the interval. Checking them gives a maximum first exit time of
28, attained by 96485827655.

### Upper bound with two longer words

The same recurrence constructs two new words starting and ending
at **125** modulo 341. Put

$$
d=31867\alpha-50508,\qquad c=24727-15601\alpha,\qquad
U=2.4533649.
$$

Both $d,c$ are positive. In this construction use the following
prefix multiplier bounds throughout each word.

| Word | Steps | Halvings | $\ell$ | $h$ |
|---|---:|---:|---:|---:|
| $A$ | 31867 | 50508 | $1$ | $U2^{-c}$ |
| $B$ | 15601 | 24727 | $2^{-c}$ | $U2^{-c-d}$ |

All endpoints of the bounds are rational numbers. For example
$2^{-c}=3^{15601}/2^{24727}$. Initialize the recurrence with only
the residue 125. At the last layer require residue 125, choosing
the smallest feasible total halving count. Work backwards through
the layers, choosing $e=1$ before $e=2$ whenever the predecessor
$((2^er-1)3^{-1},E-e)$ was reached. The checker reconstructs both
words this way, then replays each one from scratch and checks every
prefix. The JSON includes hashes of the digit strings for
reproducibility. The replay gives these affine actions.

| Word | Modulo 11 | Modulo 31 | Modulo 7 |
|---|---|---|---|
| $A$ | $(3,3)$ | $(6,26)$ | $(3,4)$ |
| $B$ | $(2,7)$ | $(24,8)$ | $(5,2)$ |

Use the earlier construction with these new $d,c$.
The identity $31867\cdot24727-15601\cdot50508=1$ guarantees
irrationality of $d/c$. For counts congruent to 1 modulo 30 the
three total slopes are 6, 20 and 1 respectively. Modulo 7 the
two initial orders translate by 1 and 3, so the same selection
argument keeps 7 in the reduced denominator.

The running value $z$ starts each $A$ in $[0,c]$ and each $B$
in $[c,c+d]$. The new prefix bounds put $2^z$ between 1 and $U$
at every step. Consequently the rational cycles have size ratio
at most $U2^\eta<2.453365$ for sufficiently small $\eta$.
Their minimum still tends to infinity.

The same rotation and integer lift give strict above-start paths
of every length $L$, still with $X<1364\cdot3^L$. For $L\ge25$ the
integer path has ratio bounded by

$$
U\left(1+\frac{25}{3\cdot341\cdot2^{26}}\right)<2.453365
$$

because $L/2^L$ decreases. For $L\le24$, the largest possible
$3^j/2^E\le U$ over $1\le j\le24$ and $j\le E\le2j$ is
$3^{21}/2^{32}$. Even multiplying by $1+1/2046$ keeps it below
2.453365. This proves the upper bound on $\mathcal R$.
