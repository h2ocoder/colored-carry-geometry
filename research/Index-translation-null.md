# A null model for prime-index returns under index translation

17 December 2026 · [Checker](../experiments/index_translation_null.cpp)
· [Driver and exact constants](../experiments/index_translation_null.py)
· [Results](../experiments/index_translation_null_results.json)
· [Return census](Drop-index-returns.md) · [Index meetings](Prime-index-meetings.md)
· [Square at 23](Drop-index-square.md) · [Index ladders](Index-ladders.md)

Starting commit `0ad3f3b`.

Put $P(n)=p_n$ and, for $c=\pm1$, let $T_c(x)=x/2$ for even $x$ and
$T_c(x)=(3x+c)/2$ for odd $x$. For $x>n\ge1$ let $L_c(x,n)$ be the
first term of the $T_c$ orbit of $x$ that is at most $n$, when there
is one. Call $n$ a **level-$k$ return index** when $L_c(P^k(n),n)=n$,
and a return index **for the translated lookup $d$** when
$L_c(P(n+d),n)=n$. Level 1 with $d=0$ and $c=+1$ is the return index of
the [return census](Drop-index-returns.md). A return that takes $k$
shortened steps, $s$ of them odd, has **signature** $(k,s)$ and
**ratio** $R=2^k/3^s$.

The question here is what an index-preserving return is worth as
evidence. The answer needs the chance that an arbitrary start of the
right size returns to $n$, so most of the note is about that chance.

**Status of the statements.** Section 1 and the band inequality in
section 5 are proofs. Sections 2 to 6 are otherwise heuristic models
tested against exact censuses with the cutoffs stated. No statement
here concerns whether orbits terminate, and none is claimed to be new;
I did not search the literature.

**Summary.**

1. Multiples of 3 are never return indices, at any level or translation.
   Nothing else is excluded by a congruence. Each backward word reaches
   one residue class of $n$ modulo $3^s$, and the power of 2 dividing
   $n$ plays no part.
2. The share of starts that return to $n$ averages $\kappa/n$ with
   $\kappa=1.990499$, a heuristic constant that the exact count matches
   to 0.03%. The share depends strongly on $n$ modulo powers of 3.
   The index 23 is a hub for $c=+1$: 43.2% of starts enter $[1,23]$ at 23.
3. Through $n=5\cdot10^7$ the true lookup $d=0$ gives 29 returns
   ($c=+1$) and 24 ($c=-1$) with $n\ge20$. The 24 translated lookups
   give 21 to 45 and 19 to 39. Three predictions give 27 to 29.
   **The true lookup is not distinguishable from a translated one.**
4. The model expects 0.23 indices $n\ge20$ that return under both signs.
   One is seen, at 23. Four of the 25 lookups have one.
5. Under either sign a return of ratio $R$ sits where $P(n)/n$ crosses
   $R$, below the crossing for $c=+1$ and above it for $c=-1$. A
   corrected smooth model places these crossings to within 0.4% at level
   1 ($n>10^4$) and 0.6% at level 2 ($n>2000$).

## 1. Exact constraints

Let $F_c(x)$ be the first orbit value strictly below $x$, when there is
one. Among $x\le10^9$ it is undefined only at 1 for $c=+1$, and only at
1, 5 and 17 for $c=-1$. Those are the least members of the three cycles
$\{1\}$, $\{5,7,10\}$ and $\{17,25,37,55,82,41,61,91,136,68,34\}$.

**Lemma 0 (records).** For $x>n$, $L_c(x,n)=n$ exactly when
$n=F_c^{\,b}(x)$ for some $b\ge1$.

*Proof.* The values $F(x)>F^2(x)>\dots$ are the strict running minima of
the orbit after $x$. The first value at most $n$ is smaller than every
earlier value, so it is a running minimum. Conversely, if $n$ is a
running minimum then every earlier value exceeds $n$. $\square$

So the starts that return to $n$ are the descendants of $n$ in the tree
with parent map $F_c$. The checker uses this form. It needs no bound on
how high an orbit climbs.

**Lemma 1 (gate).** Let $n\ge1$ and $L_c(x,n)=n$ with $x>n$. The term
before the first occurrence of $n$ is $2n$.

*Proof.* That term $y$ exceeds $n$ and $T_c(y)=n$. If $y$ is odd then
$y=(2n-c)/3\le(2n+1)/3\le n$, a contradiction. So $y=2n$. $\square$

The event is therefore "the orbit reaches $2n$ before any value at most
$n$".

**Lemma 2 (multiples of 3).** If $3\mid n$ and $n\ge3$, the starts
$x>n$ with $L_c(x,n)=n$ are exactly $x=2^in$, $i\ge1$. No prime is
among them, so no multiple of 3 is a return index at any level or for
any translated lookup.

*Proof.* For odd $x$, $2T_c(x)=3x+c\equiv c\pmod3$, so an odd step never
lands on a multiple of 3. A multiple of 3 on an orbit is therefore
reached only by halving a multiple of 3, and by induction every earlier
term is a doubling of it. $\square$

**Lemma 3 (return tree).** Fix a parity word $w$ of length $k$ with $s$
odd steps whose last step is a halving. There is an integer $C_w\ge0$,
depending only on $w$, such that an orbit following $w$ from $x$ to $n$
has
$$
 x=x_w(n)=\frac{2^kn-c\,C_w}{3^s}.
$$
(a) $x_w(n)$ is an integer for exactly one residue class of $n$ modulo
$3^s$. (b) If $x_w(n)$ is an integer, its orbit does follow $w$.
(c) Write $z_i$ for the $i$th term and $(k-i,s_i)$ for the step counts
from $z_i$ to $n$. Then $z_i>n$ if and only if
$(2^{k-i}-3^{s_i})\,n>c\,C_i$ for the corresponding constant $C_i\ge0$.

*Proof.* (a) $2$ is invertible modulo $3^s$. (b) Apply the affine maps
of $w$ to $x$. Each $z_i$ has a power of 2 as denominator when computed
forward from $x$ and a power of 3 when computed backward from $n$, so
it is an integer. If $z_{i+1}=z_i/2$ is an integer then $z_i$ is even;
if $z_{i+1}=(3z_i+c)/2$ is an integer then $z_i$ is odd. (c) Solve
$n=(3^{s_i}z_i+cC_i)/2^{k-i}$ for $z_i$. $\square$

Call $w$ **scale-free admissible** when $2^{k-i}>3^{s_i}$ for every
$i<k$. By (c), for $c=-1$ such a word returns $x_w(n)$ to $n$ for every
$n$ in its class. For $c=+1$ it does so for every $n$ in its class
above a threshold depending on $w$, and no other word ever does. For
$c=-1$ a word that is not scale-free admissible works for at most
finitely many $n$. The class of $w$ for $c=-1$ is the negative of its
class for $c=+1$.

*Example.* Signature $(7,2)$ with an odd start has five words, with
$C_w=3+2^t$, $1\le t\le5$. They reach $n\equiv7,8,1,5,4\pmod9$ for
$c=+1$ and never $n\equiv2$. The three returns of that signature are
$308951\equiv8$, $308975\equiv5$, $308978\equiv8$.

**Lemma 4 (nothing else is excluded).** Let $n\ge2$ with $3\nmid n$.
For every $k\ge2$ with $(-1)^kn\equiv c\pmod3$ the odd number
$x=(2^kn-c)/3$ satisfies $L_c(x,n)=n$. One in three of these $x$ is a
multiple of 3 and the rest are coprime to 6.

*Proof.* $x$ is an odd integer exceeding $n$, $T_c(x)=2^{k-1}n$, and
halving does the rest. The residue of $x$ modulo 3 is fixed by
$2^kn$ modulo 9, which cycles with period 3 in the admissible $k$.
$\square$

So $3\nmid n$ is the only congruence condition on $n$ that the orbit
side can impose. Whether one of the starts is the prime $P(n+d)$ is a
question of size (section 5) and primality.

**Census.** The checker finds 785 pairs $(n,d)$ with $|d|\le12$,
$2\le n\le5\cdot10^7$, $P(n+d)\ge5$ and $L_+(P(n+d),n)=n$, and 740 for
$c=-1$. None has $3\mid n$. Every one satisfies the band inequality of
section 5. Among the 626 and 617 distinct indices $n\ge20$ the residues
modulo 8 are flat ($\chi^2=6.9$ and $2.8$ on 7 degrees of freedom).

**The cycles of $c=-1$.** $L_-(x,n)$ is undefined when the orbit of $x$
enters a cycle lying above $n$. For level 1 this happens for
$n\in\{3,4,7,9,11,12,13\}$, and for level 2 for
$n\in\{2,4,5,6,8,9,10,13\}$; these are not return indices. Lemmas 0 to
4 hold as stated for $c=-1$.

## 2. Hub weights

Let $S_c(n)$ be the set of starts $x>n$ with $L_c(x,n)=n$, and let the
**hub weight** $h_c(n)$ be its density.

**Existence is not proved.** $S_c(n)$ has one member $x_w(n)$ for each
word $w$ that works at $n$, so its density is a statement about how
many such words have $2^k/3^s\le Y$ as $Y$ grows. For $c=+1$, $S_+(5)$
is, apart from the starts $3\cdot2^i$, the set of
starts whose orbit passes through 5, and I know of no proof that such a
set has a density. The best lower bounds I am aware of are of the form
$X^{\theta}$ with $\theta<1$. I therefore report the measured quantity
$$
 h_c(n;X)=\frac1{\ln2}\sum_{x\in S_c(n),\;X<x\le2X}\frac1x ,
$$
averaged over $X=2^{24},2^{25},2^{26},2^{27}$, with the spread (largest
minus smallest) across those four octaves. Every start up to $2^{28}$
is used; nothing is sampled. For $2\le n\le10^4$ the spread is 1.06% of
the value on average and at most 11.2%. Single values are quoted only
in that range, and the example of 23 below shows the spread is a lower
bound on the error.

**Hub weights at 23.** The first column is the exact count just
described. The others iterate $2\cdot10^7$ pseudo-random starts forward
in a single octave $[2^B,2^{B+1})$, an independent method that gives the
plain share of starts (mode `spot`). Their standard errors are 0.00011
and 0.00005.

| | Exact, $(2^{24},2^{28}]$ | Octave spread | Sample, $B=27$ | $B=40$ | $B=56$ |
|---|---:|---:|---:|---:|---:|
| $c=+1$ | 0.432433 | 0.00012 | 0.43237 | 0.43232 | 0.43266 |
| $c=-1$ | 0.045700 | 0.00006 | 0.04603 | 0.04581 | 0.04579 |

The share is not even inside an octave. For $c=-1$ and $B=27$ the four
quarters of the octave give 0.0457, 0.0463, 0.0433 and 0.0489. At
$B=40$ they agree to 0.0003. The weighting $1/x$ and the plain share
therefore differ at these sizes, and the octave spread understates the
error. I take $h_+(23)=0.4325\pm0.0003$ and
$h_-(23)=0.0458\pm0.0002$, so $23\,h_+(23)=9.95$ and
$23\,h_-(23)=1.05$.

**A constant for the average.** In the scale-free model the parity bits
of a start are independent and fair. A first-drop word has mean length
$E[\tau]=3.492652$ and mean log drop
$E[H]=\tfrac12\ln\tfrac43\cdot E[\tau]=0.5023867$. Both come from an
exact rational recursion to length 2500 (tail below $2\cdot10^{-42}$).
If successive first drops are independent, records occur at rate
$1/E[H]$ per unit of $\ln n$, which gives
$$
 \frac1{\ln(N_2/N_1)}\sum_{N_1<n\le N_2}h_c(n)\;\longrightarrow\;
 \kappa=\frac1{E[H]}=1.990499 .
$$
This is a **heuristic**. Measured: the mean of $n\,h_c(n)$ over
$100\le n\le10^6$ is 1.98994 ($c=+1$) and 1.99069 ($c=-1$). The sums
$\sum_{n\le N}h_c(n)$ are 17.56 and 14.88 at $N=10^4$ and grow by 4.53,
4.52, 4.57 and by 4.06, 4.61, 4.58 per decade, against
$\kappa\ln10=4.583$. The pilot's "about $2\ln N$" is $\kappa\ln N$.

**Dependence on $n$ modulo 3.** A first drop ends with $h\ge1$ halvings.
If the word has an odd step, the record it reaches is
$\equiv c\,(-1)^{h+1}\pmod3$. If the start is even the word is one
halving and the class flips. Let $q=0.3390090$ be the model mass of
words that begin with an odd step and end with an odd number of
halvings. The classes of successive records then form a two-state chain
with stationary shares $(1+2q)/3$ and $(2-2q)/3$, which predicts

| Mean of $n\,h_c(n)$, $100\le n\le10^6$ | $n\equiv c$ | $n\equiv-c$ | $n\equiv0$ |
|---|---:|---:|---:|
| Predicted, $\kappa(1+2q)$ and $\kappa(2-2q)$ | 3.3401 | 2.6314 | 0 |
| Measured, $c=+1$ | 3.3329 | 2.6232 | 0.0137 |
| Measured, $c=-1$ | 3.3325 | 2.6258 | 0.0137 |

The value 0.0137 is the doubling chain $2^in$ of Lemma 2, which has
density zero but is counted by the finite estimator.

**Modulo 9 and 27 (measured, not predicted).**

| $n \bmod 9$ | 1 | 2 | 4 | 5 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|
| $c=+1$ | 5.562 | 3.565 | 2.607 | 3.344 | 1.830 | 0.960 |
| $c=-1$ | 0.959 | 1.834 | 3.355 | 2.606 | 3.563 | 5.557 |

The second row is the first reversed, as the class negation in Lemma 3
requires. Modulo 27 the means run from 0.566 to 7.061 for $c=+1$, the
largest in the class of 10. The means by $n$ modulo 2, 4 and 8 all lie
between 1.983 and 1.994.

**Largest hubs.** By weight among $n\le64$, for $c=+1$:
$h(2)=h(4)=1$ within the range tested, then 5 (0.938), 10 (0.747), 20
(0.461), **23 (0.432)**, 46 (0.340), 11 (0.254), 61 (0.225). For
$c=-1$: 17 (0.348), then 2, 4 and 8 (0.327), 5 (0.325), 7 (0.269), 34
(0.247). The values $h_-(2)=0.3268$, $h_-(5)=0.3252$ and
$h_-(17)=0.3480$ are the shares of starts ending in the cycles of 1, 5
and 17, and sum to 1.0000. Relative to the mean, for $n\le10^4$ the
largest $n\,h_c(n)$ are

| $c=+1$ | 3844 | 2845 | 1424 | 4774 | 6733 | 1256 |
|---|---:|---:|---:|---:|---:|---:|
| $n\,h_+(n)$ | 27.2 | 24.8 | 24.4 | 23.5 | 20.9 | 20.4 |

| $c=-1$ | 3878 | 1124 | 2878 | 7324 | 9197 | 7042 |
|---|---:|---:|---:|---:|---:|---:|
| $n\,h_-(n)$ | 27.5 | 26.4 | 25.5 | 23.5 | 22.7 | 22.5 |

3844, 2845 and 6733 are $\equiv10\pmod{27}$; 3878 and 1124 are
$\equiv17$.

**Dependence on the size of the start.** A prime start has
$x/n\approx P(n)/n$, between 3.5 and 20 in the census range. For
$1000\le m\le10^4$ and starts coprime to 6, $m$ times the share of
starts with $x/m$ in a half-octave cell that return to $m$ is 2.30,
1.81, 2.18, 1.86, 2.12, 1.90, 2.08, 1.93 for the cells from ratio 2 to
32 ($c=+1$; the other sign agrees to 0.02), and within 1% of 2.00 from
ratio 256 on. So $\kappa/n$ is right to about 10% at the ratios that
matter.

## 3. Predicted and observed counts

Let $O_d(N)$ be the number of $n\in[20,N]$ that are return indices for
the lookup $d$. Three predictions, each a **heuristic**:

* **Uniform.** Each $n$ returns with chance $\kappa/n$, giving
  $\kappa\ln(N/20)$.
* **Staircase.** A scale-free word with an odd start and signature
  $(k,s)$ contributes about $2\cdot3^{-s}/\mu$ returns, with
  $\mu=\ln P-R\approx1+1/\ln n$ at the crossing of section 5. The
  factor $3^{-s}$ is the residue class, $2/\ln P$ is the chance that an
  odd start is prime, and $\ln P/\mu$ counts the class members whose
  start has the right index. Sum over the signatures with
  $P(20)/20<R\le\mathrm{li}^{-1}(N)/N$.
* **Window.** Let $q'_c(m)$ be the share of composite starts coprime to
  6 in $[P(m-12),P(m+12)]$ that return to $m$. Predict
  $\sum_mq'_c(m)$, with variance $\sum_mq'(1-q')$ if indices are
  independent. This is the null model: it uses the true local
  structure and no prime.

| $N$ | $c$ | $O_0$ | Range of $O_d$ | Mean of $O_d$ | Window | Model s.d. | Uniform | Staircase |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $10^4$ | $+$ | 13 | 7–20 | 12.32 | 12.67 | 3.3 | 12.37 | 11.70 |
| $10^4$ | $-$ | 11 | 6–18 | 12.36 | 11.81 | 3.3 | | |
| $1.3\cdot10^6$ | $+$ | 21 | 13–33 | 21.56 | 20.75 | 4.4 | 22.06 | 21.50 |
| $1.3\cdot10^6$ | $-$ | 19 | 10–33 | 21.44 | 20.56 | 4.4 | | |
| $7\cdot10^6$ | $+$ | 26 | 18–39 | 25.00 | 24.22 | 4.8 | 25.41 | 24.89 |
| $7\cdot10^6$ | $-$ | 22 | 16–36 | 25.24 | 24.24 | 4.8 | | |
| $2\cdot10^7$ | $+$ | 27 | 18–40 | 26.16 | 25.16 | 4.8 | 27.50 | 26.29 |
| $2\cdot10^7$ | $-$ | 22 | 18–38 | 26.24 | 25.10 | 4.9 | | |
| $5\cdot10^7$ | $+$ | 29 | 21–45 | 28.56 | 27.10 | 5.0 | 29.32 | 28.63 |
| $5\cdot10^7$ | $-$ | 24 | 19–39 | 28.00 | 27.19 | 5.1 | | |

The uniform and staircase columns do not depend on the sign. At
$5\cdot10^7$ the true lookup ranks 9th of 25 for $c=+1$ and 18th for
$c=-1$, at $+0.4$ and $-0.6$ model standard deviations. **On this
evidence $d=0$ is an ordinary member of the family.**

The counts at $N=5\cdot10^7$ for each lookup:

| $d$ | −12 | −11 | −10 | −9 | −8 | −7 | −6 | −5 | −4 | −3 | −2 | −1 | **0** |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $c=+1$ | 26 | 22 | 21 | 26 | 29 | 34 | 28 | 27 | 39 | 26 | 28 | 33 | **29** |
| $c=-1$ | 29 | 30 | 24 | 24 | 24 | 20 | 29 | 31 | 26 | 30 | 34 | 28 | **24** |

| $d$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $c=+1$ | 31 | 27 | 45 | 27 | 21 | 30 | 25 | 35 | 30 | 24 | 26 | 25 |
| $c=-1$ | 28 | 28 | 33 | 30 | 30 | 19 | 24 | 22 | 26 | 37 | 39 | 31 |

The 25 counts are not independent draws. Small hubs recur: for $c=+1$
the index 20 returns for 13 of the 25 lookups, 23 for 12, 61 for 10.

**Earlier control reproduced.** For prime targets $5\le n\le50000$ and
$c=+1$ the lookups $P(n-1)$, $P(n)$, $P(n+1)$ give 3, 6 and 2 returns,
as in section 5 of the [return census](Drop-index-returns.md). Over the
25 lookups the count runs from 2 to 10 with mean 4.8.

**Full lists, $d=0$, $2\le n\le5\cdot10^7$.** For $c=+1$ there are 35,
the list of the [return census](Drop-index-returns.md). For $c=-1$
there are 25:
$$
\begin{gathered}
2,\ 22,\ 23,\ 35,\ 76,\ 98,\ 134,\ 248,\ 250,\ 479,\ 1592,\ 2636,\ 10454,\ 11890,\ 17063,\ 52769,\\
520595,\ 627623,\ 627793,\ 627847,\ 1323755,\ 1323778,\ 3602885,\ 20555126,\ 20555159 .
\end{gathered}
$$
The prime ones are 2, 23, 479 and 52769.

**Prime indices.** With chance $\kappa/n$ and the chance $1.5/\ln n$
that an index off the multiples of 3 is prime, the expected number of
prime return indices in $[20,5\cdot10^7]$ is
$1.5\,\kappa\,(\ln\ln N-\ln\ln20)=5.3$. Observed for $d=0$: 6 and 3.
Mean over the 25 lookups: 4.9 and 4.3.

**Residues.** Over all 25 lookups, 395 of 714 returns ($c=+1$) and 395
of 700 ($c=-1$) have $n\equiv c\pmod3$. Section 2 predicts 399.5 and
391.5. Modulo 9 the counts follow the hub means ($\chi^2=9.1$ and
$4.3$ on 5 degrees of freedom, ignoring the repeats).

**Primes against composite neighbours.** Over all 25 lookups the prime
starts give 714 returns where the composite rate predicts 677.4
($c=+1$), and 700 against 679.9 ($c=-1$). The pooled ratio is 1.04,
about 1.5 Poisson standard deviations, and the Poisson figure
understates the scatter. I do not count it as a difference. By residue
of the start modulo 6 the return rate varies by at most 3.5% either way.

**The largest count.** $P(n+3)$ under $c=+1$ gives 45, against a window
mean of 27.1. The 45 fall in 23 signatures; four signatures supply four
each. A Poisson tail gives 0.001 for one lookup and 0.05 for the largest
of 50. The 50 lookups share hubs and bands and are not independent
trials. The excess is unexplained.

**Level 2, $n\le3\cdot10^6$.** The lists for $d=0$ have 27 ($c=+1$) and
26 ($c=-1$) members from $n\ge2$. The only index in both is 11.

| $c$ | $O_0$, $n\ge20$ | Outer $P(P(n)+d)$ | Inner $P(P(n+e))$ | Control $P(P(n))+6j$ | Uniform |
|---:|---:|---:|---:|---:|---:|
| $+$ | 22 | 22–37, mean 28.2 | 13–31, mean 22.6 | 27.2 per lookup | 23.7 |
| $-$ | 24 | 17–33, mean 26.4 | 15–32, mean 23.2 | 25.5 per lookup | 23.7 |

The control uses the 24 starts $P(P(n))+6j$, $1\le|j|\le12$. For
$c=+1$ the true count is the lowest of the 25 outer translations, one
standard deviation under the control, and typical among the inner
ones. For $c=-1$ it is typical throughout. No difference is shown.

## 4. The double return at 23

$P(23)=83$ returns to 23 under both signs. Within the window model let
$q_c(m)$ be the share of all starts coprime to 6 in
$[P(m-12),P(m+12)]$ that return to $m$, and treat the two signs as
independent. The expected number of indices returning under both signs
is $\sum_mq_+(m)\,q_-(m)$, summed to $5\cdot10^7$:

| Range of $m$ | $m\ge3$ | $m\ge20$ | $m\ge24$ | $m\ge100$ |
|---|---:|---:|---:|---:|
| Expected double returns | 0.852 | 0.230 | 0.174 | 0.089 |

The terms fall like $\kappa^2/m^2$, so the tail beyond $5\cdot10^7$
adds less than $10^{-7}$. The value for $m\ge3$ is dominated by 5
(0.278) and 4 (0.235), where $q_+=1$. The largest terms for $m\ge20$:

| $m$ | 23 | 38 | 22 | 20 | 32 |
|---|---:|---:|---:|---:|---:|
| $q_+(m)$ | 19/40 | 9/44 | 3/38 | 19/37 | 3/42 |
| $q_-(m)$ | 2/40 | 5/44 | 9/38 | 1/37 | 8/42 |
| Product | 0.024 | 0.023 | 0.019 | 0.014 | 0.014 |

**Model expectation.** For $m\ge20$ the model expects 0.23 double
returns, which a Poisson reading turns into a 21% chance of at least
one. One is observed. Across the 25 lookups, four have a double return
with $n\ge20$ (at 23 for $d=-12$ and $d=0$, at 20 for $d=8$, at 22 for
$d=9$), a rate of 0.16. Counting all $n\ge3$ there are 14 in 25
lookups, 0.56 each, against 0.85.

**Given the hub.** 23 is the most likely single place for a double
return among $m\ge20$ and carries a tenth of the expectation. The
product of hub weights is $h_+(23)\,h_-(23)=0.0198$. Of the 25 primes
$P(11),\dots,P(35)$, twelve return to 23 under $c=+1$ and two under
$c=-1$. Those two are 31 and 83, and 31 lies on the $c=-1$ orbit of 83,
$83\to124\to62\to31\to46\to23$. Given that 83 returns under $c=+1$,
the model gives the $c=-1$ return a chance of about 1 in 20.

These are expectations under a stated model. They are not the
probability that the discovery was accidental. The model does not know
how the pair was found.

## 5. Where returns can occur

**Band inequality (proved).** Let a return from $p$ to $n$ have
signature $(k,s)$ with $s\ge1$ and ratio $R$. Then
$$
 0<-c\,\bigl(\ln(p/n)-\ln R\bigr)<\frac{s}{3n}.
$$

*Proof.* Each odd step multiplies by $\tfrac32(1+c/(3z))$ with $z>n$
the odd term, so $\ln(n/p)+\ln R=\sum\ln(1+c/(3z_i))$ over the $s$ odd
terms. For $c=+1$ each summand lies in $(0,1/(3n))$. For $c=-1$ each
lies in $(-1/(3n),0)$, since $z_i\ge n+1$. $\square$

For $c=+1$ this is inequality (1) of the
[return census](Drop-index-returns.md). The checker confirms it on
every return found, for every lookup and both signs.

**Same clusters, opposite sides.** Both signs need $P(n+d)/n$ within a
factor $e^{s/(3n)}$ of the same ratio $R$. The sign only chooses the
side: $P(n+d)<Rn$ for $c=+1$ and $P(n+d)>Rn$ for $c=-1$. As
$P(n)/n$ rises through $R$ it recrosses many times. The table gives
the first $n$ with $P(n)>Rn$ and the last $n$ with $P(n)<Rn$; $c=-1$
returns lie from the first on, $c=+1$ returns up to the second.

**Smooth location (heuristic).** Replace $P(n)$ by
$\mathrm{li}^{-1}(n)$ and solve $\mathrm{li}^{-1}(n)=Rn$. The corrected
column replaces $\mathrm{li}$ by
$\mathrm{li}(x)-\tfrac12\mathrm{li}(x^{1/2})-\tfrac13\mathrm{li}(x^{1/3})$.
"Expected" is the staircase value $2W3^{-s}/\mu$ of section 3.

| $(k,s)$ | $R$ | Expected | $\mathrm{li}^{-1}$ crossing | Corrected | First $P(n)>Rn$ | Last $P(n)<Rn$ | Returns $c=+1$ | Returns $c=-1$ |
|---|---:|---:|---:|---:|---:|---:|---|---|
| (32, 18) | 11.086 | 0.25 | 17,990 | 17,406 | 17,441 | 17,513 | 17452 | — |
| (13, 6) | 11.237 | 0.91 | 20,601 | 19,975 | 19,993 | 20,003 | 19996, 19997 | — |
| (48, 28) | 12.304 | 0.11 | 53,945 | 52,918 | 52,734 | 52,838 | — | 52769 |
| (7, 2) | 14.222 | 1.03 | 312,301 | 309,776 | 308,946 | 308,987 | 308951, 308975, 308978 | — |
| (34, 19) | 14.781 | 0.34 | 523,555 | 520,261 | 520,584 | 520,714 | — | 520595 |
| (15, 7) | 14.983 | 1.13 | 631,075 | 627,450 | 627,622 | 627,845 | 627625, 627626 | 627623, 627793, 627847 |
| (23, 12) | 15.785 | 0.76 | 1,328,766 | 1,323,450 | 1,323,617 | 1,323,754 | 1323577 | 1323755, 1323778 |
| (12, 5) | 16.856 | 1.39 | 3,612,131 | 3,603,235 | 3,602,618 | 3,602,891 | 3602674, 3602675, 3602887 | 3602885 |
| (39, 22) | 17.519 | 0.33 | 6,722,304 | 6,710,051 | 6,710,173 | 6,710,301 | 6710168 | — |
| (20, 10) | 17.758 | 1.05 | 8,413,692 | 8,399,935 | 8,400,990 | 8,401,087 | 8401010 | — |
| (28, 15) | 18.708 | 0.70 | 20,572,503 | 20,550,682 | 20,555,094 | 20,555,358 | 20555120 | 20555126, 20555159 |
| (9, 3) | 18.963 | 1.40 | 26,172,181 | 26,147,473 | 26,155,860 | 26,155,994 | 26155994 | — |

The plain crossing is high by 3% falling to 0.06%. The corrected one is
within 0.41% on every row and within 0.08% from $n=5\cdot10^5$ on. The
two-term formula (2) of the return census is low by 0.6% to 0.9% on the
rows above $10^5$.

**Translation (heuristic).** In the smooth model $P(n+d)$ is the start
$P(n)$ moved for time $d$ along $dx/dt=\ln x$. Solving
$\mathrm{li}^{-1}(n+d)=Rn$ gives
$$
 \frac{dn}{dd}=-\frac{\ln P}{\ln P-R}\approx-R .
$$
A unit translation moves the cluster down by about $R$ indices. For each
signature and sign with at least eight returns at $n\ge1000$ over the 25
lookups, a line was fitted to $n$ against $d$. Over the 45 fits the
ratio of fitted to predicted slope has median 0.96 and mean 1.00
weighted by the number of returns. Single fits scatter from 0.39 to
1.78.

**Level 2 (heuristic).** Solve
$\mathrm{li}^{-1}(\mathrm{li}^{-1}(n))=Rn$, with the same correction.

| $(k,s)$ | $R$ | $\mathrm{li}^{-1}\circ\mathrm{li}^{-1}$ crossing | Corrected | Returns $c=+1$ | Returns $c=-1$ |
|---|---:|---:|---:|---|---|
| (13, 4) | 101.14 | 2,614 | 2,456 | — | 2459, 2461 |
| (40, 21) | 105.11 | 3,073 | 2,902 | 2890 | 2902 |
| (48, 26) | 110.74 | 3,849 | 3,657 | — | 3671 |
| (29, 14) | 112.25 | 4,085 | 3,888 | 3889 | 3896 |
| (18, 7) | 119.86 | 5,495 | 5,266 | 5234 | — |
| (45, 24) | 124.58 | 6,577 | 6,327 | — | 6322 |
| (26, 12) | 126.28 | 7,013 | 6,754 | 6770 | — |
| (34, 17) | 133.03 | 9,021 | 8,728 | 8677 | — |
| (15, 5) | 134.85 | 9,644 | 9,340 | — | 9388 |
| (23, 10) | 142.06 | 12,531 | 12,186 | 12184 | — |
| (55, 30) | 174.99 | 38,896 | 38,287 | 38195 | — |
| (36, 18) | 177.38 | 42,074 | 41,441 | 41464 | — |
| (22, 9) | 213.09 | 129,750 | 128,638 | 128557 | 128591 |
| (30, 14) | 224.49 | 182,689 | 181,368 | 181210 | — |
| (65, 36) | 245.80 | 339,635 | 337,832 | — | 337804 |
| (27, 12) | 252.55 | 411,356 | 409,370 | — | 409445, 409450 |
| (54, 29) | 262.48 | 543,033 | 540,749 | — | 540661 |

These are the 17 signatures with $100<R\le270$ that carry a return.
The corrected crossing is within 0.62% of the returns on every row. The
plain one is high by 6% falling to 0.4%. With $L=\ln n$ and
$\ell=\ln L$ the expansion
$R\approx L^2+(3\ell-2)L+2\ell^2+\ell-4$ is low by 1.2 near $n=2500$
and by 0.6 above $n=10^5$, which is about 2% in $n$.

## 6. Commuting squares: a side scan

A square is $T^j(P(n))=P(T^j(n))$; the [square at 23](Drop-index-square.md)
has $j=5$. The census and proofs are in [Index ladders](Index-ladders.md),
for $j\le40$. This section adds a size heuristic and a scan over every
$j$.

Let $a$ and $b$ count the odd steps of $n$ and of $P(n)$ in the first
$j$ steps, and $m=T^j(n)$. A square needs
$P(m)/m\approx3^{\,b-a}P(n)/n$.

* **Balanced, $a=b$.** Here $m\approx\rho n$ with $\rho=3^a/2^j$ and
  $P(m)/m\approx P(n)/n$. Since $P(n)/n$ changes by about
  $\ln\rho$ between $n$ and $\rho n$, this forces $n$ to be small unless
  $\rho$ is very near 1. The square at 23 has $a=b=3$.
* **Unbalanced.** Both orbits reach a matched pair $(m,P(m))$ with
  small $m$ at the same step. Nothing prevents this for large $n$.

The scan (`--squares`) takes $3\le n\le3\cdot10^5$, every $j$, image
index at least 3, and stops when either orbit meets a cycle.

| $c$ | Balanced | Largest such $n$ | Unbalanced |
|---:|---:|---:|---:|
| $+$ | 11 | 582 | 8,155 |
| $-$ | 5 | 11,378 | 988 |

For $c=+1$ the eleven are
$n=23,25,29,37,94,97,107,123,501,581,582$, and none lies in
$(1000,3\cdot10^5]$. Ten are in the lists of Index ladders. The
eleventh is $94\to92$ under $T^{54}$ with $a=b=34$:
$T^{54}(491)=479=P(92)$. It lies beyond that note's range of $j$. For
$c=-1$ the five are in those lists, and three have $(j,a)=(19,12)$,
where $3^{12}/2^{19}=1.0136$. The unbalanced kind is common: for $c=+1$
there are 27, 190, 1,958 and 8,155 up to $10^3$, $10^4$, $10^5$ and
$3\cdot10^5$. It reflects both orbits funnelling through the same small
hubs and is not informative.

## 7. Limits

* **Not done.** Translations beyond $|d|\le12$. Level 2 beyond
  $3\cdot10^6$. A prediction for the means modulo 9 and 27. An
  explanation of the count 45 for $P(n+3)$.
* **Smallest unresolved case.** Whether $h_+(5)$ exists, that is,
  whether the starts whose orbit passes through 5 have a density. Every
  hub weight here is a finite measurement, and section 2 shows the
  measurement still moves in the fourth decimal between $2^{27}$ and
  $2^{56}$.
* **Smallest unresolved case for squares.** Whether a balanced square
  exists with $(j,a)=(65,41)$ or $(84,53)$, the next near coincidences
  of $3^a$ and $2^j$, beyond $n=3\cdot10^5$.
* **What would change the conclusion.** A prime-to-composite return
  ratio that stays near 1.04 with shrinking error at larger $N$. Or the
  true lookup leaving the range of the translated ones. Or a second
  index $n\ge20$ returning under both signs for $d=0$, which the model
  gives a chance of 2.3%.

## 8. Reproduce

```bash
python3 experiments/index_translation_null.py
```

Full run on one core: about 7 minutes, peak memory about 2.6 GB. It
compiles the checker in a temporary directory, runs it, prints fifteen
regression lines, and rewrites the results file.

```bash
python3 experiments/index_translation_null.py --quick
```

Reduced cutoffs, about 90 seconds, same regression lines, writes
nothing.

```bash
python3 experiments/index_translation_null.py --squares
```

The side scan of section 6, about 15 seconds.

The checker can be run alone. Each mode prints one JSON object.

```bash
g++ -O2 -std=c++17 -o /tmp/index_translation_null experiments/index_translation_null.cpp
```

```bash
/tmp/index_translation_null hubs 28 10000
```

```bash
/tmp/index_translation_null window 1000000000 50000000
```

```bash
/tmp/index_translation_null level2 3000000
```

```bash
/tmp/index_translation_null spot 23 20000000
```

The regression lines check: both pilot lists to $2\cdot10^7$; that the
first-drop table and direct forward iteration give the same $d=0$ lists
for $n\ge3$; the band inequality on every return; no return and no
model mass at a multiple of 3; 12 of 25 lookups returning to 23 under
$c=+1$; the earlier prime-target control; the sampled share at 23
within 3% of the exact count; and the mean of $n\,h_c(n)$ within 1% of
$\kappa$.
