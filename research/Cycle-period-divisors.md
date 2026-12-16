# An exact order on one cycle and a one-integer reconstruction

[Arithmetic check](../experiments/cycle_period_divisors.py) · [Phase sieve](Cycle-phase-pair.md) · [Original 31 pairs](../experiments/cycle_phase_pair.csv)

Write $x_i$ for the odd states in a nontrivial positive integer
cycle, beginning at its minimum $x_0=m$. Let $M$ be its largest
odd state, $s$ its least odd period and $N$ the number of
halvings per period. Write
$$
  2^{e_i}x_{i+1}=3x_i+1,\qquad
  t_0=0,\qquad t_{i+1}=t_i+e_i,\qquad t_{i+s}=t_i+N.
$$
Continue the cycle and times along all integer indices.

**Theorem.** If $M<9m+2$, then $\gcd(s,N)=1$. In fact the
fractional parts of $\log_2(x_i/m)$ occur in exactly the order
of the residues $iN\bmod s$. There is no lower bound on $m$
apart from $m>1$ and no upper cutoff on the period. More
generally write $G=\gcd(s,N)$ and $H_R=\#\{i:x_i>Rm\}$.
Then at **every** height and period,
$$
 G-1\le H_8+H_{32}+H_{128}+\cdots.
$$
If $M\le16m$, then $H_9\ge G-1$ and $H_6\ge2(G-1)$.

This alone eliminates **eight** of the [31 candidate pairs](../experiments/cycle_phase_pair.csv)
for $M\le4m$ in the range of the [earlier sieve](Cycle-four-band.md).
For the other 23 pairs a single positive integer $g$ determines
the entire proposed cycle by nearest-integer rounding. The
number of possible values of $g$ for each of the 23 pairs is
strictly below $s/3$. A count of seeds does not by itself
rule out a remaining pair. For $4m<M\le8m$ the reconstruction
works with an additional set of ranks specifying the visits
above $4m$.

## 1. Comparing positions the same distance apart

Choose $0<d<s$ and any integer $n$. Put
$$
 k_i=t_{i+d}-t_i-n,\qquad
 X_i=2^{k_i}x_{i+d}-x_i .
$$
All $X_i$ are nonzero since the two odd states are distinct.
Subtract the odd-step equations to get
$$
 2^{e_i}X_{i+1}=3X_i+2^{k_i}-1.                             \tag{1}
$$
For $k_i=0,1,2$, $X_i$ is a nonzero integer and
$0\le 2^{k_i}-1\le3$. Thus the right side cannot have opposite
sign to $X_i$, and it cannot vanish. For negative $k_i$ multiply
by $-2^{-k_i}$ and interchange the two states. Thus any
sign change requires, after this interchange if necessary,
two odd states of the form
$$
 x=2^k y+a,\qquad k\ge3,\qquad
 0<a<(2^k-1)/3,\qquad a\text{ odd}.
$$
For $M\le16m$ the only option is $x=8y+1$. The next two odd
states after $x$ are $6y+1$ and $9y+2$, since $y$ is odd.
Thus for $M<9m+2$ there can be no sign change.

Now
$$
 \prod_{i=0}^{s-1}\frac{2^{k_i}x_{i+d}}{x_i}=2^{dN-sn}.
$$
Every factor is strictly on the same side of one, so $dN-sn$
cannot be zero. Taking $d=s/\gcd(s,N)$ and $n=N/\gcd(s,N)$
would contradict this if the gcd exceeded one.

### Counting sign changes at arbitrary heights

For $G>1$ take $d=s/G$, $n=N/G$. At each step $i$ sort
the $G$ distinct numbers
$$
 w_{i,j}=2^{t_{i+jd}-t_i-jn}x_{i+jd},\qquad 0\le j<G.
$$
At step $d$ the list is the original one with the labels
shifted by one and every value multiplied by the same
positive factor $2^{n-t_d}$. Indeed the expression is
periodic in $j$ with period $G$. Thus the sorted labels
have undergone a single $G$-cycle. At least $G-1$ pairwise
order reversals occurred in the $d$ steps. To see this,
the change of sorted order at each step can be achieved by
one adjacent swap per reversed pair, and multiplying by a
transposition changes the number of permutation cycles by one.

An order reversal of labels $j<l$ obeys (1) with start
$i+jd$ and parameters $(l-j)d,(l-j)n$, after dividing by
the common positive scale of the first label. It therefore
requires the configuration $x=2^k y+a$ above. Charge the
reversal to $x$. Each state occurs only once in the lists at
steps $0\le i<d$. For fixed $x,k$ the state $y$ must be
$\lfloor x/2^k\rfloor$, so there is at most one such charge.
Also $k+1$ is impossible whenever $k$ is used. Indeed
$\lfloor x/2^k\rfloor$ is odd, giving remainder at least
$2^k$ modulo $2^{k+1}$. Thus the $j$-th smallest charged
exponent at $x$ is at least $3+2(j-1)$. Summing proves
the bound with thresholds $8,32,128,\ldots$.

When $M\le16m$, the charged $x$ are distinct and all
their second successors $9y+2>9m$ are distinct. Also
the $x=8y+1$ and their first successors $6y+1$ form two
disjoint sets above $6m$, being respectively 1 and 3
modulo four. This proves both stronger bounds.

## 2. Exact order, including the integer part

Assume $M<9m+2$. Set $u_i=t_i+\log_2(x_i/m)$. The sign calculation gives
$$
 \operatorname{sign}(u_{i+d}-u_i-n)
       =\operatorname{sign}(dN/s-n).
$$
In particular $\lfloor u_i\rfloor=\lfloor iN/s\rfloor$
for $0\le i<s$, using $u_0=0$. Subtract the floors and use
the sign calculation again with $n$ the difference of the
floors. This proves the asserted order. Thus if
$z_i=\lfloor\log_2(x_i/m)\rfloor$, we have
$$
 t_i+z_i=\lfloor iN/s\rfloor
$$
also at every other integer index by periodicity. No
approximation of a rotation is needed here.

## 3. Recovering the orbit from its last gap

Now assume $M\le4m$. Write $h=N-s$. The product
$2^N=\prod_i(3+1/x_i)$ gives $s/2<h<s$. At rank $j=iN\bmod s$
put
$$
 y_j=2^{1-z_i}x_i,\qquad c_j=2^{1-z_i}\in\{1,2\}.
$$
The endpoint $4m$ is even and $x_i$ odd. Thus $z_i\in\{0,1\}$.
By §2 the $y_j$ are strictly increasing from $y_0=2m$ to
$y_{s-1}<4m$. Set $y_s=4m$. The next odd step moves rank
$j$ to $j+h$ modulo $s$ and gives
$$
 2^{a_j} y_{(j+h)\bmod s}=3y_j+c_j,\qquad
 a_j=1+[j+h\ge s].                                          \tag{2}
$$

Define $d_j=y_{j+1}-y_j$ for $0\le j<s$.
For $j<s-1$, subtracting adjacent equations gives
$$
 2^{a_j}d_{(j+h)\bmod s}=3d_j+c_{j+1}-c_j.                  \tag{3}
$$
This still holds when $j+h=s-1$ because $y_s=2y_0$.
The additive difference is in $\{-1,0,1\}$. Therefore
$$
 \boxed{\quad d_j=\left\lfloor
 \frac{2^{a_j}d_{(j+h)\bmod s}+1}{3}\right\rfloor
 \quad (0\le j<s-1).\quad}                                  \tag{4}
$$

Specify $g=d_{s-1}=4m-y_{s-1}$. Reading (4) successively at
$j=s-1-h,s-1-2h,\ldots$ modulo $s$ recovers every other gap
before returning to $s-1$ by coprimality. Their sum is $2m$,
so this gives every $y_j$. The odd part must be $y_j$ if odd
and $y_j/2$ if even. The recovered states still need to have
the prescribed odd steps and total count. Checking the actual
equations, including the wrap, is sufficient. The function
`decode` in the checker implements this test for small inputs.

## 4. A size bound and a ternary restriction on the last gap

Take $r$ between 1 and $s-1$ with $rN\equiv1\bmod s$. Thus
$i=s-r$ maps to rank $s-1$. Put
$E_i=\sum_{k=0}^{i-1}\ln(1+1/(3x_k))$. Then
$E_s=N\ln2-s\ln3$, and §2 gives
$$
 \ln(4m/y_{s-1})=\frac{\ln2}{s}+\frac{i}{s} E_s-E_i.
$$
Each summand of $E_s$ lies between $\ln(1+1/(12m))$
and $\ln(1+1/(3m))$, an interval shorter than $1/(4m)$.
Comparing the two partial averages gives
$$
 \frac{i}{s}E_s-E_i < \frac{i(s-i)}{4ms}.
$$
By $1-e^{-v}<v$ for $v>0$,
$$
 \boxed{\quad 0<g<\frac{4m\ln2+r(s-r)}s.\quad}               \tag{5}
$$

There are further necessary restrictions on $g$. Equation (2)
at $j=s-1$ implies $y_{s-1}\equiv1$ or $2\bmod4$ according
as $c_{s-1}=1$ or $2$. Hence $g\equiv3$ or $2\bmod4$.

Look backwards from $g$ across $k<s$ steps of (3), grouping
each forward pair of successive exponents $(1,2)$ together.
They are disjoint. A single step allows at most three possible
additive differences. For a pair beginning at rank $j$, let
$l=(j+h)\bmod s$. Then
$$
 8d_{(l+h)\bmod s}=9d_j+
 (3c_{j+1}+2c_{l+1})-(3c_j+2c_l).
$$
Both $j$ and $l$ are below $s-1$. In particular $j+h=l<s-1$
since $a_j=1$, so the step from $j+1$ also uses exponent one.
In either starting position if the first $c$ is two, the
normalized state has the form $2x$ for $x$ odd and the next
one is $3x+1$, even. Thus the second $c$ must then be two.
This leaves $\{5,7,10\}$ for each parenthesis. Their
differences have seven possibilities modulo nine.

Consequently if there are $b$ such pairs among the $k$ steps,
$g$ lies in at most $7^b3^{k-2b}$ classes modulo $3^k$.
Indeed each sequence of additive terms in (3) and the paired
version determines the final gap modulo $3^k$ by composition,
since two is a unit there. The seven differences are seven
actual integers, including zero. The parity test independently
cuts these classes to two lifts each modulo $4\cdot3^k$.

## 5. Reconstruction for $4m<M\le8m$

Use the same ranks with $y_j=2^{2-z_i}x_i$ and
$c_j=2^{2-z_i}$. Then $4m=y_0<\dots<y_{s-1}<y_s=8m$.
Equations (2) and (3) still hold but $c_j\in\{1,2,4\}$.
Supply the set $B$ of ranks with $x_i>4m$, equivalently
$c_j=1$. Given membership of $j$ and $j+1$, the term
$c_{j+1}-c_j$ in (3) belongs to one of four lists.

| $j\in B$ | $j+1\in B$ | List |
|---|---|---|
| No | No | $-2,0,2$ |
| No | Yes | $-3,-1$ |
| Yes | No | $1,3$ |
| Yes | Yes | $0$ |

Within each list the residues modulo three are distinct, so
the left side of (3) uniquely determines the term or gives
an impossibility. The last gap and $B$ now determine the
whole cycle by the same backwards procedure. The sum of the
gaps is $4m$. Divide each reconstructed $y_j$ by its largest
power of two to recover $x_i$, checking the claimed $B$ and
every step as before.

Here the logarithmic correction summands in §4 range from
$\ln(1+1/(24m))$ to $\ln(1+1/(3m))$, an interval shorter
than $7/(24m)$. Repeating the comparison of partial averages
with this width and upper endpoint $y_s=8m$ gives
$$
 g<\frac{8m\ln2+(7/3)r(s-r)}s.
$$
The set $B$ is confined to the ranks
$$
 0<j\le s\log_2(M/(4m))+\frac{7s^2}{96m\ln2}.
$$
Indeed its fractional log height is at most
$\log_2(M/(4m))$, whereas that height differs from $j/s$
by $(E_i-iE_s/s)/\ln2$, of absolute value below
$7s/(96m\ln2)$ by the same comparison with $i(s-i)\le s^2/4$.

## 6. Applying the factor-four tests to the phase list

The excluded period counts are as follows.

| $s$ | $N$ | $\gcd(s,N)$ |
|---:|---:|---:|
| 144114863982 | 228416655208 | 2 |
| 275056090624 | 435953589234 | 2 |
| 412584135936 | 653930383851 | 3 |
| 550112181248 | 871907178468 | 4 |
| 23143437377678 | 36681480381408 | 2 |
| 795120698740773566 | 1260236491051329530 | 2 |
| 411264437746797192512 | 651838711708843936730 | 2 |
| 62301922036380477739112 | 98746210150516109141562 | 2 |

For each remaining row use its strict upper bound on $m$ in
(5) with $\ln2<0.694$, rounding down to a bound $X$ on $g$.
The checker tries successive $k$ up to the first $3^k\ge X$.
An upper bound on the number of seeds at each $k$ is
$$
 7^b3^{k-2b}\min\!\left(
 \left\lceil X/3^k\right\rceil,\ 
 2\left\lceil X/(4\cdot3^k)\right\rceil\right).
$$
For each row the best of these bounds is below $s/3$.
This still allows very large sets of seeds. For example at
$s=72057431991$ we obtain $g\le127492026060$ and at most
$9338977620$ possible seeds. The calculation does not
iterate the proposed periods or test every surviving seed.

~~~bash
python3 experiments/cycle_period_divisors.py
~~~
