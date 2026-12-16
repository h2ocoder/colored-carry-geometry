# How often a cycle must exceed twice its odd minimum

[Prime and binary tests](Binary-prime-balance.md) · [Narrow excursions](Forced-prime-visits.md) · [Two-sided word tests](Mixed-cycle-sieve.md)

Consider a nontrivial positive integer cycle of least odd period $s$,
with distinct odd states $x_i$ and
$$
 2^{e_i}x_{i+1}=3x_i+1,\qquad
 m=\min_i x_i,\qquad M=\max_i x_i,\qquad N=\sum_i e_i .
$$
All indices are cyclic. Throughout the note $\log$ means base two,
except for $\ln$. Put $\alpha=\log 3$, $\beta=\alpha-1$.

**Theorem.** Along any sequence of such cycles with $m\to\infty$,
$$
 \boxed{\displaystyle\liminf M/m\ \ge\ 2\cdot 3^{1/5.116201}
         = 2.4790594\ldots .}
$$
There is also a frequency bound. For $2\le R<4$ put
$\epsilon=\log(R/2)$, $q_R=s^{-1}\#\{i:x_i\ge Rm\}$, and
$A=\alpha/5.116201$. For any fixed $0<t<1$,
$$
 \boxed{\displaystyle\liminf q_R\ \ge
 \frac{A+\beta\log(1-t)-\epsilon\log(2-t)}
      {A-\log t}.}                                                   \tag{1}
$$

| $R$ | Choice of $t$ | Lower bound on $q_R$ for sufficiently large $m$ |
|---:|---:|---:|
| 2 | 0.0942 | 6.08% |
| 2.1 | 0.0737 | 4.38% |
| 2.25 | 0.0425 | 2.22% |
| 2.4 | 0.0126 | 0.58% |
| 2.45 | 0.004 | 0.17% |
| 2.47 | 0.001 | 0.04% |

The phrase "sufficiently large" matters. We give an elementary
finite test in §4. The asymptotic theorem does not identify a
starting threshold for the table, and it does not exclude all
cycles. The ratio is over odd states only.

## 1. A short inverse word distinguishes low states

Call a state low when $x_i<Rm$, high otherwise. Fix
$$
 L=\left\lceil\log_3\left(\frac{(R-1)m}{2}+1\right)\right\rceil .
$$
For each low endpoint, go back exactly $L$ visits to low states,
counting with repetitions around the cycle if necessary. Read
the forward exponents from the earlier visit to the endpoint.
Let $T$ denote this word's length in odd steps. It starts and
ends low. Among the $T$ states reached by steps of the word
exactly $L$ are low and $T-L$ high. Writing $q=q_R$, the mean
length over the $(1-q)s$ endpoints is
$$
 \overline T=L/(1-q).
$$
Indeed the successive gaps between low states sum to $s$, and
each gap contributes to exactly $L$ words with multiplicity.

The endpoints have *distinct words*. If two words agree, write
$E$ for their common total of halving counts. The affine iteration
formula, subtracted for the two words, gives
$$
 2^E(x_T-x'_T)=3^T(x_0-x'_0).
$$
Thus the difference of the endpoints is a multiple of $2\cdot3^T$
by coprimality and oddness. Its absolute value is less than
$(R-1)m<2\cdot3^L$. This proves equality of the endpoints, and
therefore of the positions by least period. This step uses both
integrality and the numerical height restriction.

## 2. Which words fit in the available heights?

Separate the integer and fractional parts of the log height:
$$
 \log(x_j/m)=z_j+\phi_j,\qquad z_j\ge0\text{ integral},
 \qquad 0\le\phi_j<1.
$$
The exact dynamics give
$$
 \delta_j=\log(1+1/(3x_j))\le D=1/(3m\ln 2),
 \qquad
 c_j=\lfloor\phi_{j-1}+\beta+\delta_{j-1}\rfloor,
$$
$$
 \phi_j=\phi_{j-1}+\beta+\delta_{j-1}-c_j,\qquad
 z_j=z_{j-1}+c_j+1-e_{j-1}.
$$
For $m\ge3$ we have $c_j\in\{0,1\}$. In particular the next
label $z_j$ ranges from 0 to $z_{j-1}+c_j$ and all the labels
together with the $c_j$ determine the word. The starting label
is 0 or 1 since the start is low. At step $j$ the low labels
are 0 and, if $a_j=[\phi_j<\epsilon]=1$, also 1.

We first count words with fixed $c_j,a_j$. Give a transition
weight 1 when its new label is low and $t$ otherwise. Set
$b=1/(1-t)$ and weight the new height $k$ by $b^k$. For
$u=z_{j-1}+c_j$ the weighted sum over $0\le k\le u$ is
$$
 1+t\sum_{k=1}^u b^k=b^u
$$
when $a_j=0$. When $a_j=1$ and $u\ge1$, the extra weight of
label 1 adds $(1-t)b=1$, giving a sum at most $(2-t)b^u$.
The inequality also holds for $u=0$. Applying these bounds at
successive steps and dropping the final factor $b^{z_T}\ge1$
shows that the sum of the word weights is at most
$$
 2b\ b^{\sum_{j=1}^T c_j}(2-t)^{\sum_{j=1}^T a_j}.             \tag{2}
$$
The initial factor bounds $1+b$.

**Phase histories.** Uniformly over the paths and lengths $T\ge L$,
$$
 \sum c_j\le1+T(\beta+D),\qquad
 \sum a_j\le(\epsilon+o(1))T,
 \qquad
 \#\{(c_j,a_j)_{j=1}^T\}=2^{o(T)}.                             \tag{3}
$$
Here the errors per step tend to zero with $m$. The first estimate
is telescoping. To see the other two, split the path into blocks of
a large fixed length $B$ and a possible shorter end. Within a block
of initial phase $u$, the unwrapped position at step $j$ is
$F_j=u+j\beta+\Delta_j$ with $0\le\Delta_j\le BD$. The two
floors $\lfloor F_j\rfloor$ and $\lfloor F_j-\epsilon\rfloor$
determine the histories, by consecutive differences of the first
floor and by the difference between the two floors at each step.

For any fixed $B$ and sufficiently large $m$, $BD$ is smaller
than the least circular spacing of the points $j\beta$ for
$1\le j\le B$. As $u$ varies on the circle, each floor has a
possible ambiguity only on a short arc of length $BD$, ending
where $u+j\beta$ or $u+j\beta-\epsilon$ is integral.
For each of the two types of floors at most one step is
ambiguous. Partition $[0,1)$ at the arc endpoints. There are
at most $4B+1$ half-open intervals and, on each, at most four
possible histories of the two floor sequences. The same bound
holds for a shorter last block. Therefore the log count per
step is at most $(1/B+1/L)\log(16B+4)$.

On each full block $a_j=1$ requires that $u+j\beta$ modulo
one belongs to the arc $[-BD,\epsilon]$. The uniform fraction
in this arc is at most $\epsilon+o(1)$ as $B$ grows and then
$m$ is taken sufficiently large relative to $B$. For an elementary
justification take a reduced rational $p/v$ with
$|\beta-p/v|<1/v^2$. There are arbitrarily large such $v$ by
pigeonholing multiples of the irrational $\beta$. In a group of
$v$ consecutive positions the points are within $1/v$ of a
rotated equally spaced grid. Hence the fraction in the arc is
at most $\epsilon+BD+3/v$ up to a possible additional $v/B$
for incomplete groups. The last shorter block of the entire word
costs at most $B/L$ in the overall fraction. Choose $v$ large,
then $B$ large, then $m$ large. This proves (3) without assuming
that the accumulated drift over a whole period is small.

## 3. The cost of too few high states

Let $P_T$ count the low endpoints assigned words of length $T$.
They have distinct words and all have weight $t^{T-L}$. By
(2)–(3),
$$
 P_T t^{T-L}\le 2b^2\,2^{(\gamma+o(1))T},\qquad
 \gamma=\beta\log b+\epsilon\log(2-t).
$$
To sum over variable lengths put $u_T=1/(T(T+1))$, so
$\sum_{T\ge1}u_T=1$. The sum over low endpoints of
$u_T t^{T-L}2^{-(\gamma+o(1))T}$ is at most $2b^2$, using
one uniform error for all $T$. The arithmetic-geometric mean
inequality and $\overline{\log(T+1)}\le\log(\overline T+1)$
give
$$
 (1-q)s\le 2b^2(\overline T+1)^2\,
               2^{(\gamma-q\log t+o(1))\overline T}.             \tag{4}
$$

For the lower bound on $s$ multiply the step ratios around the
cycle. We have
$$
 0<N\ln2-s\ln3=\sum_i\ln(1+1/(3x_i))\le s/(3m).
$$
Since $N<2s$, necessarily $s\to\infty$ if $m\to\infty$. Use
[Bondareva, Luchin and Salikhov, Theorem 1](https://m.mathnet.ru/links/1d9b9977c1093c37b767dc2d807bd4a2/cheb619.pdf)
with coefficients $N,-s$ and constant term zero. For sufficiently
large coefficients the linear form is greater in absolute
value than $\max(N,s)^{-4.116201}$. Thus $m\ll s^{5.116201}$,
and $\log s\ge AL-O(1)$ since $L=\log m/\alpha+O(1)$.

If $q$ tends to 1 the lower bound in (1) is automatic. Otherwise
pass to a subsequence approaching its lower limit below 1. Take
logs in (4), divide by $L$, and use $\overline T=L/(1-q)$.
This yields $(1-q)A\le \gamma-q\log t+o(1)$, proving (1).
Whenever $\epsilon<A$, choosing $t$ sufficiently close to zero
makes the numerator in (1) positive. This proves the ratio
bound by taking $R$ up to $2^{1+A}=2\cdot3^{1/5.116201}$.

## 4. An elementary finite version

No lower bound on logarithmic forms is needed to test a specified
range. Assume $m\ge3$, $0<t<1$, $BD<1$ and $BD$ smaller than the
least spacing used in §2. Assume $BD+\epsilon<1$. Let $J_B$ be
the maximum count among the points $j\beta\bmod1$, $1\le j\le B$,
in a closed arc of length $BD+\epsilon$. Put
$$
 C=(16B+4)(2-t)^{J_B},\qquad
 \Gamma=(\beta+D)\log b+\frac{\log C}{B}.
$$
The same proof gives (4) with the uniform exponent
$\gamma+o(1)$ replaced by $\Gamma$, and the factor $2b^2$ replaced
by $2b^2 C$, using $\lceil T/B\rceil\le T/B+1$.
If $q=0$ all words have length $L$ and the sharper direct bound
$$
 s\le2\left((16B+4)2^{J_B}\right)^{\lceil L/B\rceil}
$$
follows by taking $t$ down to zero in (2) and counting histories
block by block. These bounds constrain a possible cycle's
excursions. They give no conclusion that a low state has to
equal a product of other states.

## 5. How many individual cycle starts miss a first-drop deadline?

Use the shortened map $T(x)=(3x+1)/2$ for odd inputs and $T(x)=x/2$
for even inputs. Write $\tau(x)$ for its first positive time below
$x$, or infinity. Independently of any bound on $M/m$, let
$$
 H_L=\#\{i:\tau(x_i)>L\},\qquad
 \rho_L=\min\left\{\frac nk:\ n,k\ge1\text{ integers},
                 n\le L,\ n/k>\alpha\right\},\qquad L\ge2.
$$
Then
$$
 \boxed{\frac{H_L}{s}\ \ge
    \frac{\rho_L-N/s}{\rho_L-1}.}                                 \tag{5}
$$
The bound becomes useful when $N/s<\rho_L$. The cycle product
gives $N/s\le\alpha+1/(3m\ln2)$. The table shows the limiting
lower bound as $m$ tends to infinity, rounded down.

| Shortened deadline $L$ | $\rho_L$ | Lower bound on $\liminf H_L/s$ |
|---|---:|---:|
| 2–4 | 2 | 41.50% |
| 5–7 | $5/3$ | 12.25% |
| 8–26 | $8/5$ | 2.50% |
| 27–45 | $27/17$ | 0.556% |
| 46–64 | $46/29$ | 0.212% |

The entries can be obtained using integer comparisons.
For each $1\le k\le L$ take the bit length of $3^k$ as the
smallest possible numerator, discarding it if larger than $L$.

**Proof.** Read the cycle repeatedly, consuming blocks of odd steps.
If the current start misses the deadline, consume one odd step
at a cost of at least one halving. Otherwise let $j\le L$ be the
first drop and $k$ the number of odd inputs through that step.
The affine slope $3^k/2^j$ must be below one, since the additive
term is nonnegative. Thus $j\ge k\rho_L$. Consume exactly $k$
odd steps, including any halvings after the drop through arrival
at the next odd state. Their halving cost is at least $j$.
This distinction matters when the first smaller value is even.

After consuming $U$ odd steps in whole blocks, at most
$UH_L/s+O(s)$ of them were singleton steps charged for missing
the deadline. The total cost is $UN/s+O(N)$ by periodicity.
Divide by $U$ and let $U$ tend to infinity to obtain (5).

**Sharpness for positive rational cycles.** Fix $L$ and write
$\rho_L=n/k$ in lowest terms. Use two blocks of odd-step digits:
the singleton $A=(1)$ and the length-$k$ word
$$
 B_i=\lfloor i\rho_L\rfloor-\lfloor(i-1)\rho_L\rfloor,
 \qquad 1\le i\le k.
$$
Every prefix of $B$ has average at most $\rho_L$ and every
nonempty suffix has average at least $\rho_L$. In a repetition
of these blocks, any start within $B$ crosses below slope one
by the end of that block, within at most $n$ shortened steps.
From a start at $A$, any prefix of $j\le L$ shortened steps
with $t$ odd inputs has $j\le 1+(t-1)\rho_L<t\rho_L$,
including a possibly unfinished last odd step. If the slope
were below one, this would contradict minimality of $\rho_L$.

Take a cyclic concatenation of $u$ copies of $A$ followed by $v$
copies of $B$ such that
$$
 \Delta=v(n-k\alpha)-u(\alpha-1)>0,\qquad \Delta\to0.
$$
Such positive integers exist by the irrationality of
$(n-k\alpha)/(\alpha-1)$. The word has $s'=u+vk$ odd steps
and $N'=u+vn$ halvings. Composing the word gives a unique
positive rational starting value $C/(2^{N'}-3^{s'})$ with
$C$ a positive odd affine numerator. Each rotation gives the
corresponding positive odd rational state, meaning numerator
and denominator are both odd. Hence the prescribed halving
counts are exact. The product formula gives
$m\ge1/[3(2^\Delta-1)]\to\infty$. For $m\ge3^L$ all the
slope crossings above give genuine drops, because the additive
numerator at time $j$ is bounded by $3^j-2^j$. Thus precisely
the $A$ starts miss the deadline and (5) is an equality.
Passing to a least period if needed does not change either ratio.
The rational examples do not establish sharpness for integers.

## 6. A product relation forces a later change modulo 3

There is a local bridge from the [subproduct test](Subproduct-threshold.md)
to actual steps of a cycle. Fix $d\ge2$ and mark positions of
depth $v_2(x_i+1)=d$. At such a position write $x_i=2^d u_i-1$
with $u_i$ odd. The first $d-1$ odd steps are ones, followed by
a digit $f_i=e_{i+d-1}\ge2$. Indeed on each odd shortened input
$T(x)+1=3(x+1)/2$, giving
$$
 T^d(x_i)=3^d u_i-1,\qquad f_i=1+v_2(3^d u_i-1).
$$
Put $g_i=1$ for $f_i=2$ and $g_i=-1$ for $f_i\ge3$. Then
$u_i\equiv(-1)^{d-1}g_i\pmod4$.

Suppose $k$ is odd and $i_1,\ldots,i_k,h$ are depth-$d$
positions, counted with multiplicity, satisfying
$$
 x_h\equiv\prod_{j=1}^k x_{i_j}\pmod{2^{d+2}}.                   \tag{6}
$$
In the product expansion every term of degree at least two in
$2^d$ vanishes. Therefore $u_h\equiv\sum_j u_{i_j}\pmod4$.
For $k$ signs their sum modulo four equals $(-1)^{(k-1)/2}$
times their product. This proves
$$
 g_h\prod_{j=1}^k g_{i_j}=(-1)^{(k-1)/2}.
$$
Let $b$ count, among these $k+1$ positions, the digits $f_i$
that are even and at least four. At time $d$ each odd state
satisfies $x_{i+d}\equiv(-1)^{f_i}\pmod3$ by the odd-step
equation. This agrees with $g_i$ except on the $b$ positions.
Since every unit is its own inverse modulo three,
$$
 \boxed{x_{h+d}\equiv(-1)^{(k-1)/2+b}
               \prod_{j=1}^k x_{i_j+d}\pmod3.}                    \tag{7}
$$

For a triple relation, **an odd number of the four terminal
digits must be at least three**. Hence $3M+1\ge8m$. If the
advanced states also obey the unmodified product relation
modulo three, then $b$ is odd, forcing $3M+1\ge16m$.
In particular under $3M+1<16m$, the two sides of (6) have
opposite signs modulo three after $d$ odd steps. Equation (6)
alone imposes no assumption that the original signs agreed.

### When the cycle itself supplies the residues

For $M\le27m/8$ and $m\ge7$ all digits are at most three.
There cannot be three consecutive ones, as these multiply
the starting state by more than $27/8$. Nor can a three
touch a digit of at least two. Indeed for either adjacent
order the two-step equation would give
$32m\le 9M+3+8\le243m/8+11$, impossible for $m\ge7$.

Call the last one in each run of ones a marked slot. These
are precisely the depth-two positions. They are **good** if
followed by a two ($11\bmod16$, surviving step four), and
**bad** if followed by a three ($3\bmod16$, dropping at step
four). Let $G$ be the good count and $B$ the number of threes.
Every three is preceded by a one, so $B$ is also the bad count.
The number of ones is $2s-N+B$. Since their runs have length
at most two and $B\le(N-s)/2$,
$$
 G\ge (2s-N-B)/2\ge (5s-3N)/4.
$$
Thus at least a fraction $(5-3\alpha)/4-o(1)>0.061-o(1)$ of
all odd slots are good as $m$ grows.

* If $B=0$, the product of any three good states is $3\bmod16$,
  a residue absent from the entire odd cycle. In particular this
  holds when $3M+1<8m$, with $G\ge(2s-N)/2$.
* If $B>0$, each bad state agrees modulo 16 with the product of
  **any three** good states. These are actual instances of (6)
  with $d=2,k=3$. After two odd steps, (7) forces opposite signs
  modulo three. The early drop has landed on the bad state,
  so no contradiction follows.

There is one further dichotomy in the mixed case $G,B>0$.
Either some triple of good states agrees with a bad state
modulo **48**, allowing repeated factors, or every good state
is $11\bmod48$ and every bad state is $19\bmod48$.
Indeed, if the sets of signs modulo three overlap then cube
one good state of a common sign. Its cube has the required
residue modulo both 16 and 3. If they are disjoint all good
states share one sign and all bad states the opposite.
A three followed by a string of ones whose last one is good
must occur: starting after any bad slot, pass successive bad
slots until the next good one. Since threes are isolated,
the good slot there is preceded by a three or a one and thus
has negative sign. This leaves exactly the two indicated
classes. When the relation holds modulo 48 the original signs
agree, so (7) genuinely reverses that agreement.

These tests locate where a product incompatibility can occur
within the cycle. A drop of a nonminimal state is allowed.
The missing implication is to place the forced drop at a state
for which it would go below the minimum.
