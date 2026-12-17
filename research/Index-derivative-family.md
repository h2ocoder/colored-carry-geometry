# The index derivative of affine maps: what in $DT_\pm$ belongs to $3x\pm1$ and what to "prime, affine map, index product"

17 December 2026 · read at commit `e7616ee`
· [Checker](../experiments/index_derivative_family.py)
· [Helper](../experiments/index_derivative_family.cpp)
· [Recorded output](../experiments/index_derivative_family_results.json)
· [Index-derivative tower](Index-derivative-tower.md) · [Index-translation null](Index-translation-null.md)
· [Index-shift conjugates](Index-shift-conjugates.md) · [Index ladders](Index-ladders.md)

Write $P(n)$ for the $n$th prime, $P(1)=2$, and $\pi(x)$ for the number
of primes up to $x$. Put
$$
 R(m)=\prod_{q^e\,\|\,m}\pi(q)^e ,
$$
the product of the prime indices of $m$; it is completely
multiplicative, $R(2)=1$, $R(3)=2$, $R(P(n))=n$. The
[tower note](Index-derivative-tower.md) defines the derivative
$Df=R\circ f\circ P$ and studies $DT_c(n)=R(3P(n)+c)$ for $c=\pm1$.
This note puts those two maps into the family
$$
 D_{a,b}(n)=R\bigl(a\,P(n)+b\bigr),\qquad a\ge1,\ b\ne0,\ \gcd(a,b)=1 ,
$$
and asks which properties of $DT_\pm=D_{3,\pm1}$ are shared by the
whole family.

**Notation used throughout.** For a map $(a,b)$ and $n\ge1$ put
$p=P(n)$ and $m=ap+b$. For a prime $q$ put $w(q)=\ln\bigl(q/\pi(q)\bigr)>0$,
the **index loss** of $q$, and for an integer $m\ge1$
$$
 L(m)=\ln\frac{m}{R(m)}=\sum_{q^e\|m}e\,w(q).
$$
The **drift** at $n$ is $X(n)=\ln\bigl(D_{a,b}(n)/n\bigr)$. The
**decade** $k$ is the range $10^{k-1}<n\le10^k$ (decade 1 is
$2\le n\le10$). A **cofactor shape** $k$ means $m=kq$ with $q$ the
largest prime factor of $m$.

**The family.** $a\in\{1,2,3,4,5,6,7,9,11,13\}$ with $b=\pm1$, and
$(3,\pm5)$, $(3,\pm7)$, $(1,\pm2)$: 26 maps. Five more multipliers,
$(15,1),(17,1),(19,1),(21,1),(8,1)$, are used for the drift only.

**Convention at $n=1$.** $D_{a,b}(n)=R(aP(n)+b)$ for every $n\ge1$
with $aP(n)+b\ge1$, and $D_{a,b}(1)=1$ when $2a+b<1$; in the family
that happens only for $(1,-2)$ and $(3,-7)$. So here
$D_{3,1}(1)=R(7)=4$ and $D_{3,-1}(1)=R(5)=3$. The tower note instead
sets $DT_c(1)=1$. That convention is used below only where the tower
note's numbers are reproduced (§4.3). The two conventions differ only
at $n=1$; the effect on the cycles is stated in §7.

**The pilot.** Before this note was written, a quick run over the
starts up to $10^6$ gave a table of mean drift, share of increases,
number of cycles and share of unresolved starts for most of the
family, and a guess for the shape of the drift. It was not checked and
is not in the repository. "The pilot" below means that run; §5.2 and
§7.4 say what of it is confirmed and what is corrected.

Each statement is marked **proved**, **census** (true in a stated
range only) or **heuristic**. Statements marked proved may use
published theorems; these are named where they are used and listed in
§10. Nothing here is claimed to be new, and nothing is said about
whether Collatz orbits terminate. The comparisons of §§4, 6, 7, 8, 9
were specified in a block written before any computation; the block
and every change made after seeing data are in §11.

## 1. Results

| # | Statement | Status |
|---|---|---|
| 1 | $a=1$ is rigid: $D_{1,\pm1}(n)<n$ for all $n\ge2$; $D_{1,-2}(n)<n$ for all $n\ge2$ except the fixed point $12$; $D_{1,2}(n)\le n+1$. | Proved, given the published inequality $\pi(xy)\ge\pi(x)\pi(y)$ (§2); census to $10^7$ without it |
| 2 | $X(n)=\ln(m/n)-L(m)$, and the mean of $X$ over $n\le N$ is at most $-\tfrac12(\ln\ln N)^2+O(\ln\ln N)$ for every $(a,b)$. The mean drift tends to $-\infty$ for every multiplier: there is no critical multiplier in the limit. | Proved (uses Bombieri–Vinogradov) |
| 3 | Two predictions of the mean drift by decade from the densities $q/(q-1)^2$, with no fitted constant. Largest error over the 26 maps in decades 6 to 8: 0.0047 (model A) and 0.0012 (model B); the sampling error is 0.0002 to 0.0011. The anchor $-1.4229$ is reproduced as $-1.4218$ (A). | Heuristic models; census $n\le10^8$. The form of model B was fixed with data in view (§11.3) |
| 4 | Shape of the curve: mean drift $\approx-\tfrac12(\ln\ln n)^2+\ln\ln n+\ln a-\kappa+e_w(a,b)$ with $\kappa\approx1.229$. The pilot's guess has the right two leading terms and is off by $-1.8$ to $-1.5$ for $3x\pm1$ in decades 3 to 8, not by a constant. | Heuristic; census |
| 5 | At a fixed scale the sign of the mean drift depends on $a$: in decade 7 it is negative for $a=2,3,4,5,7,9,11,13,17,19$ and positive for $a=6,8,15,21$; for $(4,\pm1)$ it is positive in decades 5 and 6 and negative from decade 7 on. | Census; heuristic beyond $10^8$ |
| 6 | Mechanism: a prime has small index loss, $w(p)\approx\ln\ln p$; its image $ap+b$ has the index loss of a typical integer, $\approx\tfrac12(\ln\ln m)^2$. For a typical odd $x$ the same step has mean tending to $\tfrac32\ln\tfrac32-2\ln2=-0.7781$. | Limit proved; census ($-0.8170$ in decade 7) |
| 7 | Census of the 26 maps. By the predeclared rule $3x\pm1$ is **not distinguishable** from the comparison maps by number of cycles, largest basin share, basin entropy or longest transient. | Census |
| 8 | Random models with fixed seeds: outside the range of 40 seeds in 5 of 42 primary comparisons, all five for $(1,\pm2)$; none for $a\ge2$. | Census with random-model control |
| 9 | For every $(a,b)$ and every $r$ there are only finitely many cycles of length $r$. For $a\ge2$ and large $n$, $D_{a,b}(n)>n$ exactly when $m=kq$ with $q$ prime and $k$ in a finite set $S_{a,b}$. | Proved (not effective; uses the prime number theorem and bounds of Rosser and Schoenfeld) |
| 10 | For $b\in\{\pm1,\pm5,\pm7\}$ and $n>10^7$: $D_{3,b}(n)>n$ if $(3P(n)+b)/2$ is prime and $D_{3,b}(n)<n$ otherwise. With the census this gives the complete lists of fixed points, and it settles the question left open in §7.2 of the tower note. | Proved (explicit bounds of Dusart, finite checks by the checker); census below $10^7$ |
| 11 | What is special about $a=3$: for odd $b$ prime to 3, $S_{3,b}=\{2\}$, so for large $n$ the derivative rises only at the Collatz step itself, when $(3p+b)/2$ is prime. For odd $a\ge5$ and odd $b$ the set also contains $4$; for even $a$ it contains $1$; $S_{2,\pm1}=\{1,3,5,7\}$. | Proved |
| 12 | Fixed points: a count over a window (the fibre heuristic) matches the family total for $n\le10^6$ (111 expected, 99 found) but predicts infinitely many, which row 9 refutes. A count by cofactor shape agrees with row 9; out of sample it located four fixed points of $D_{2,\pm1}$ near $2.28\cdot10^7$, beyond the census bound. | Heuristic; census; one predeclared out-of-sample test |
| 13 | $R$ is OEIS A003963. None of 56 strings of first terms of the family occurs in the data lines of a local copy of the OEIS. | Search of a local copy; not a novelty claim |

## 2. The maps with $a=1$

**Input from the literature (not re-proved here).** For integers
$x,y\ge2$ one has $\pi(xy)\ge\pi(x)\pi(y)$, except for
$\{x,y\}=\{5,7\}$ and $x=y=7$. See §10 for the sources and for how
far I checked them.

**Lemma 1 (proved, given that inequality).** $R(m)\le\pi(m)$ for every
$m\ge2$ except $m=35$ and $m=49$, where $R(35)=12>\pi(35)=11$ and
$R(49)=16>\pi(49)=15$.

*Proof.* The checker verifies the statement for $m\le7\,400\,000$. Let
$m$ be larger and composite, $q$ its least prime factor and $m'=m/q$.
Then $m'\ge\sqrt m>49$, so by induction $R(m')\le\pi(m')$, and the
pair $(q,m')$ is not exceptional. Hence
$R(m)=\pi(q)R(m')\le\pi(q)\pi(m')\le\pi(m)$. For prime $m$ there is
equality. ∎

**Proposition 1 (proved, given the same inequality).** Let $n\ge2$,
$p=P(n)$.

- $D_{1,1}(n)=R\bigl((p+1)/2\bigr)\le\pi\bigl((p+1)/2\bigr)<n$ and
  $D_{1,-1}(n)=R\bigl((p-1)/2\bigr)<n$ for odd $p$; $D_{1,1}(1)=2$,
  $D_{1,-1}(1)=1$. Every orbit of $D_{1,1}$ ends in the cycle
  $\{1,2\}$ and every orbit of $D_{1,-1}$ ends at $1$.
- $D_{1,-2}(n)=R(p-2)\le\pi(p-2)<n$ unless $p-2\in\{35,49\}$, that is
  unless $n=12$, where $R(35)=12$. Every orbit ends at $1$ or at $12$.
- $D_{1,2}(n)=R(p+2)\le\pi(p+2)\le n+1$, with equality when $p+2$ is
  prime, and at $n=15$, where $p+2=49$.

The two exceptional values are the only places where the lemma could
fail, and they are checked directly: $(p\pm1)/2\in\{35,49\}$ gives
$p=71$ with $D_{1,-1}(20)=12$ and $p=97$ with $D_{1,1}(25)=16$. ∎

**Census.** Independently of the inequality, the helper finds for
$2\le n\le10^7$: no $n$ with $D_{1,\pm1}(n)\ge n$; no $n$ with
$D_{1,-2}(n)\ge n$ except $n=12$; and $D_{1,2}(n)-n\le1$, with
$738\,598$ increases. Of the starts up to $10^7$ under $D_{1,-2}$,
$9\,999\,989$ reach $12$ and $11$ reach $1$. $D_{1,2}$ has ten cycles
in this range: the fixed points $1,4,6,8,9,12,24,32$ and the 2-cycles
$\{10,11\}$ and $\{15,16\}$; $9\,999\,971$ starts reach $24$.

So the four maps with $a=1$ are governed by one inequality. They are
kept in the tables below but they say little about the other maps.

## 3. The drift identity and the local densities

**Identity (proved).** For every $n$ with $m=aP(n)+b\ge1$,
$$
 X(n)=\ln\frac{D_{a,b}(n)}{n}=\ln\frac mn-L(m)
 =\ln\frac mp+w(p)-L(m).
$$
This is the definition of $L$ and of $w$, with $R(m)=D_{a,b}(n)$ and
$\pi(p)=n$. The checker asserts it on every decade sum.

The first two terms are smooth: $\ln(m/p)=\ln a+O(1/p)$, and
$w(p)=\ln(p/n)$ is $\ln\ln p-1/\ln p+O(1/\ln^2p)$ by the prime number
theorem. All the arithmetic is in $L(m)$, a sum of the positive
weights $w(q)$ over the prime factors of $m$.

**Local densities.** Let $q$ be a prime and $j\ge1$. If $q\mid ab$
then $q^j\nmid aP(n)+b$ for all large $n$. If $q\nmid ab$ then among
the primes $p$ the proportion with $q^j\mid ap+b$ is
$1/\varphi(q^j)$, so the mean of the exponent of $q$ in $m$ is
$$
 \sum_{j\ge1}\frac1{q^{\,j-1}(q-1)}=\frac q{(q-1)^2}.
$$
What is proved and where:

- for a fixed $q^j$: **proved** (prime number theorem for arithmetic
  progressions);
- uniformly for $q^j\le(\ln x)^A$, primes $p\le x$: **proved**
  (Siegel–Walfisz);
- on average over moduli up to $x^{1/2}/(\ln x)^B$: **proved**
  (Bombieri–Vinogradov);
- for moduli between $x^{1/2}$ and $x$: **heuristic**. At the very
  top the density must fail, because the exponents satisfy
  $\sum_qe_q\ln q=\ln m$ exactly.

Put
$$
 S_1(z)=\sum_{q\le z}w(q)\frac q{(q-1)^2},\qquad
 S_2(z)=\sum_{q\le z}\ln q\,\frac q{(q-1)^2},
$$
$$
 e_w(a,b)=\sum_{q\mid ab}w(q)\frac q{(q-1)^2},\qquad
 e_{\rm mass}(a,b)=\sum_{q\mid ab}\ln q\,\frac q{(q-1)^2}.
$$
If the densities held for all primes up to $z$ and for none beyond,
the mean of $L(m)$ would be $S_1(z)-e_w(a,b)$ and the mean of
$\sum e_q\ln q$ would be $S_2(z)-e_{\rm mass}(a,b)$. For example
$e_w(3,\pm1)=\tfrac34\ln\tfrac32=0.3041$: the prime 3 never divides
$3p\pm1$. For odd $a$ and $b$ the prime 2 is not removed; it divides
$m$ always and costs $2\ln2$ on average.

**Proposition 2 (proved; uses the Bombieri–Vinogradov theorem).** For
every $(a,b)$,
$$
 \frac1N\sum_{n\le N}X(n)\ \le\ -\tfrac12(\ln\ln N)^2+O_{a,b}(\ln\ln N).
$$

*Proof.* Let $x=P(N)$ and $Q=x^{1/2}/(\ln x)^{B}$. Since every $w(q)$
is positive, $L(m)\ge\sum_{q\mid m,\ q\le Q,\ q\nmid ab}w(q)$. Summing
over the primes $p\le x$ and using Bombieri–Vinogradov for the one
residue class $ap+b\equiv0\pmod q$, with $w(q)\le\ln\ln x+2$,
$$
 \frac1N\sum_{n\le N}L(m)\ \ge\ \sum_{q\le Q,\ q\nmid ab}\frac{w(q)}{q-1}-o(1).
$$
By $\pi(q)<1.25506\,q/\ln q$ (Rosser and Schoenfeld),
$w(q)>\ln\ln q-0.2272$, and by Mertens' theorem with partial
summation $\sum_{q\le Q}(\ln\ln q)/q=\tfrac12(\ln\ln Q)^2+O(1)$. So
the mean of $L(m)$ is at least $\tfrac12(\ln\ln x)^2-O(\ln\ln x)$. The
mean of $\ln(m/n)=\ln(m/p)+w(p)$ is at most $\ln\ln x+O(1)$. ∎

A lower bound of the same shape should follow from the same tools
together with the fact that $m$ has at most two prime factors above
$Q$. It is not written out here and is not used; the finer statements
below are heuristic.

**Consequence (proved).** The mean drift of $D_{a,b}$ over $n\le N$
tends to $-\infty$ for every $a$ and $b$. A multiplier can make the
mean drift positive only on a bounded range of $n$.

## 4. Two predictions of the mean drift, and the measurement

### 4.1 Model A: sharp cut-off (heuristic, no fitted constant)

The cut $z^*$ is fixed by conservation of log-mass: for a decade with
mean $\mu$ and variance $\sigma^2$ of $\ln m$,
$$
 S_2(z^*)-e_{\rm mass}(a,b)=\mu,\qquad
 \Lambda(\mu)=S_1(z^*)-e_w(a,b),
$$
and the predicted mean of $L(m)$ is
$\Lambda(\mu)+\tfrac12\Lambda''(\mu)\sigma^2$. The predicted mean
drift is the measured mean of $\ln(m/n)$, which involves no
arithmetic of $m$, minus this. $S_1$ and $S_2$ are computed from the
prime table on the grid $z=2^{j/8}$. Beyond the table
($z>1.6\cdot10^{10}$) the sums are continued with the density
$(1-1/(2\sqrt t))/\ln t$ for primes; in the measured range that is
needed only for $(6,\pm1)$ in decade 8.

### 4.2 Model B: local densities below a cut, cofactors above (heuristic)

For primes $q\le y=2^{13}$ the local densities are used. A prime
factor $q>y$ of $m$ is counted through its cofactor $k=m/q$: the
proportion of $n$ with $ap+b=kq$, $q$ prime, is taken to be
$$
 \frac{c(k)}{k}\cdot\frac{1-1/(2\sqrt q)}{\ln q},\qquad
 c(k)=2C_2\prod_{\ell\mid kab,\ \ell>2}\frac{\ell-1}{\ell-2},
$$
for $k$ prime to $ab$ with $kab$ even, and $0$ otherwise;
$C_2=0.6601618\ldots$ is the twin prime constant. This is the
Bateman–Horn prediction for the pair of primes $p$ and $(ap+b)/k$,
which is a conjecture. The predicted mean of $L$ is the local part
plus the sum over $k<m/y$ of this proportion times $w(q)$, averaged
over the decade by a 16-point Gauss–Legendre rule in $n$. The same
proportions predict the mean of $\sum e_q\ln q$; its distance from the
true value $\ln m$, the **mass gap**, measures the error of the model
without reference to $R$. It lies between $-0.0008$ and $+0.0002$ in
all 88 rows where model B is evaluated. A second cut $y=2^{16}$ is
reported as a check in decades 7 and 8; it changes no residual by
more than 0.0001.

The form of model B was fixed while looking at data (§11).

### 4.3 Measurement (census)

The drift is measured for every $n$ in decades 1 to 7 (every fourth
$n$ in decade 7 for the multipliers with start bound $10^6$ and for
the five extra multipliers) and for every 32nd $n$ in decade 8. The
five extra multipliers have no decade 8: prime factors of $aP(n)+1$
would pass the table. For $3x\pm1$:

| map, decade | $n$ used | mean drift | s.e. | share $D(n)>n$ | model A | A resid. | model B | B resid. |
|---|---|---|---|---|---|---|---|---|
| $(3,+1)$, 1 | 9 | -0.1292 | 0.1757 | 0.5556 | -0.1636 | +0.0344 | – | – |
| $(3,+1)$, 2 | 90 | -0.2591 | 0.0672 | 0.5222 | -0.2808 | +0.0217 | – | – |
| $(3,+1)$, 3 | 900 | -0.5066 | 0.0268 | 0.2644 | -0.4937 | -0.0129 | – | – |
| $(3,+1)$, 4 | 9 000 | -0.7356 | 0.0089 | 0.1830 | -0.7368 | +0.0012 | – | – |
| $(3,+1)$, 5 | 90 000 | -0.9834 | 0.0031 | 0.1085 | -0.9817 | -0.0017 | – | – |
| $(3,+1)$, 6 | 900 000 | -1.2204 | 0.0011 | 0.0818 | -1.2194 | -0.0010 | -1.2208 | +0.0004 |
| $(3,+1)$, 7 | 9 000 000 | -1.4483 | 0.0004 | 0.0710 | -1.4472 | -0.0011 | -1.4483 | +0.0000 |
| $(3,+1)$, 8 | 2 812 500 | -1.6666 | 0.0007 | 0.0623 | -1.6645 | -0.0021 | -1.6655 | -0.0012 |
| $(3,-1)$, 1 | 9 | -0.2635 | 0.2053 | 0.4444 | -0.2194 | -0.0441 | – | – |
| $(3,-1)$, 2 | 90 | -0.3002 | 0.0713 | 0.4778 | -0.2839 | -0.0163 | – | – |
| $(3,-1)$, 3 | 900 | -0.5085 | 0.0265 | 0.2456 | -0.4939 | -0.0146 | – | – |
| $(3,-1)$, 4 | 9 000 | -0.7417 | 0.0089 | 0.1777 | -0.7368 | -0.0049 | – | – |
| $(3,-1)$, 5 | 90 000 | -0.9848 | 0.0031 | 0.1076 | -0.9817 | -0.0031 | – | – |
| $(3,-1)$, 6 | 900 000 | -1.2209 | 0.0011 | 0.0818 | -1.2194 | -0.0015 | -1.2208 | -0.0000 |
| $(3,-1)$, 7 | 9 000 000 | -1.4487 | 0.0004 | 0.0710 | -1.4472 | -0.0014 | -1.4483 | -0.0003 |
| $(3,-1)$, 8 | 2 812 500 | -1.6651 | 0.0007 | 0.0625 | -1.6645 | -0.0006 | -1.6655 | +0.0004 |

"Resid." is measured minus predicted. Model B is evaluated in decades
6 to 8 only.

**The anchor of the tower note.** The mean of $\ln(DT_c(n)/n)$ over
$2\le n\le10^7$ is $-1.42291$ for $c=+1$ and $-1.42326$ for $c=-1$
(tower note: $-1.4229$ and $-1.4233$). Model A, summed over the seven
decades with their counts, gives $-1.4218$ for both signs. Model B in
decades 6 and 7, with the measured values below, gives $-1.42295$ and
$-1.42297$. The value $-1.4229$ is thus an average of a curve that is
still falling: the decade means go from $-0.13$ to $-1.45$, and
decade 8 is at $-1.67$.

**The whole family.** Decade means, and measured minus predicted for
models A and B. $e_w$ is the constant of §3.

| map | $e_w$ | decade 6 | A | B | decade 7 | A | B | decade 8 | A | B |
|---|---|---|---|---|---|---|---|---|---|---|
| $(1,+1)$ | 0.000 | -2.2955 | +0.0023 | +0.0001 | -2.5509 | +0.0019 | -0.0000 | -2.7916 | +0.0011 | -0.0006 |
| $(1,-1)$ | 0.000 | -2.2947 | +0.0031 | +0.0008 | -2.5509 | +0.0019 | -0.0001 | -2.7912 | +0.0016 | -0.0002 |
| $(1,+2)$ | 1.386 | -1.1487 | -0.0010 | -0.0002 | -1.3836 | -0.0009 | -0.0001 | -1.6064 | -0.0004 | +0.0002 |
| $(1,-2)$ | 1.386 | -1.1484 | -0.0007 | +0.0002 | -1.3836 | -0.0009 | -0.0001 | -1.6069 | -0.0009 | -0.0003 |
| $(2,+1)$ | 1.386 | -0.5696 | -0.0014 | -0.0005 | -0.7948 | -0.0009 | -0.0002 | -1.0100 | -0.0005 | +0.0001 |
| $(2,-1)$ | 1.386 | -0.5690 | -0.0009 | +0.0001 | -0.7949 | -0.0010 | -0.0003 | -1.0103 | -0.0008 | -0.0003 |
| $(3,+1)$ | 0.304 | -1.2204 | -0.0010 | +0.0004 | -1.4483 | -0.0011 | +0.0000 | -1.6666 | -0.0021 | -0.0012 |
| $(3,-1)$ | 0.304 | -1.2209 | -0.0015 | -0.0000 | -1.4487 | -0.0014 | -0.0003 | -1.6651 | -0.0006 | +0.0004 |
| $(3,+5)$ | 0.464 | -1.1456 | -0.0047 | -0.0006 | -1.3659 | -0.0037 | -0.0002 | -1.5774 | -0.0033 | -0.0004 |
| $(3,-5)$ | 0.464 | -1.1452 | -0.0042 | -0.0001 | -1.3659 | -0.0036 | -0.0002 | -1.5770 | -0.0029 | +0.0001 |
| $(3,+7)$ | 0.413 | -1.1758 | -0.0041 | -0.0002 | -1.3980 | -0.0034 | -0.0002 | -1.6104 | -0.0025 | +0.0002 |
| $(3,-7)$ | 0.413 | -1.1759 | -0.0041 | -0.0002 | -1.3981 | -0.0034 | -0.0002 | -1.6108 | -0.0029 | -0.0002 |
| $(4,+1)$ | 1.386 | +0.0129 | -0.0013 | -0.0004 | -0.2043 | -0.0015 | -0.0009 | -0.4122 | -0.0012 | -0.0006 |
| $(4,-1)$ | 1.386 | +0.0135 | -0.0007 | +0.0002 | -0.2040 | -0.0013 | -0.0006 | -0.4111 | -0.0001 | +0.0005 |
| $(5,+1)$ | 0.160 | -0.8851 | -0.0013 | -0.0004 | -1.1101 | -0.0009 | -0.0002 | -1.3247 | -0.0003 | +0.0002 |
| $(5,-1)$ | 0.160 | -0.8852 | -0.0014 | -0.0005 | -1.1101 | -0.0009 | -0.0002 | -1.3255 | -0.0011 | -0.0005 |
| $(6,+1)$ | 1.690 | +0.5303 | -0.0034 | +0.0003 | +0.3281 | -0.0031 | -0.0000 | +0.1319 | -0.0033 | -0.0007 |
| $(6,-1)$ | 1.690 | +0.5297 | -0.0039 | -0.0002 | +0.3287 | -0.0025 | +0.0005 | +0.1323 | -0.0028 | -0.0002 |
| $(7,+1)$ | 0.109 | -0.6328 | -0.0005 | +0.0001 | -0.8559 | -0.0010 | -0.0006 | -1.0690 | -0.0011 | -0.0008 |
| $(7,-1)$ | 0.109 | -0.6331 | -0.0008 | -0.0003 | -0.8557 | -0.0008 | -0.0004 | -1.0686 | -0.0008 | -0.0005 |
| $(9,+1)$ | 0.304 | -0.2975 | -0.0013 | -0.0000 | -0.5112 | -0.0011 | -0.0001 | -0.7176 | -0.0018 | -0.0009 |
| $(9,-1)$ | 0.304 | -0.2972 | -0.0010 | +0.0003 | -0.5109 | -0.0008 | +0.0002 | -0.7168 | -0.0010 | -0.0001 |
| $(11,+1)$ | 0.087 | -0.2562 | +0.0001 | +0.0001 | -0.4739 | +0.0007 | +0.0007 | -0.6848 | -0.0008 | -0.0008 |
| $(11,-1)$ | 0.087 | -0.2567 | -0.0005 | -0.0004 | -0.4743 | +0.0002 | +0.0003 | -0.6828 | +0.0011 | +0.0011 |
| $(13,+1)$ | 0.070 | -0.1271 | +0.0003 | +0.0002 | -0.3445 | -0.0004 | -0.0005 | -0.5516 | +0.0005 | +0.0004 |
| $(13,-1)$ | 0.070 | -0.1269 | +0.0005 | +0.0004 | -0.3434 | +0.0007 | +0.0006 | -0.5522 | -0.0001 | -0.0002 |
| $(15,+1)$ | 0.464 | +0.2145 | -0.0038 | -0.0001 | +0.0130 | -0.0033 | -0.0002 | – | – | – |
| $(17,+1)$ | 0.059 | +0.0939 | -0.0007 | -0.0010 | -0.1203 | -0.0010 | -0.0013 | – | – | – |
| $(19,+1)$ | 0.051 | +0.1830 | +0.0003 | -0.0001 | -0.0289 | +0.0012 | +0.0009 | – | – | – |
| $(21,+1)$ | 0.413 | +0.4676 | -0.0043 | -0.0010 | +0.2694 | -0.0029 | -0.0001 | – | – | – |
| $(8,+1)$ | 1.386 | +0.5982 | -0.0010 | -0.0002 | +0.3901 | -0.0004 | +0.0002 | – | – | – |

The standard error of a decade mean is 0.0006 to 0.0011 in decade 6,
0.0002 to 0.0008 in decade 7 and 0.0005 to 0.0007 in decade 8. The
largest absolute residual over the 26 maps of the family, by decade:

| decade | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|
| model A | 0.212 | 0.051 | 0.022 | 0.010 | 0.0056 | 0.0047 | 0.0037 | 0.0033 |
| model B | – | – | – | – | – | 0.0008 | 0.0009 | 0.0012 |

Reading:

- Model B is within two standard errors of the measurement in all 88
  rows (31 maps); the largest residual is 1.7 standard errors. For
  the extra multipliers the largest residual is $-0.0013$, for
  $(17,+1)$ in decade 7.
- Model A has a systematic error of $-0.0025$ to $-0.0047$ for the maps
  where a prime $q\ge3$ divides $b$, or two odd primes divide $a$:
  $(3,\pm5)$, $(3,\pm7)$, $(6,\pm1)$, $(15,1)$, $(21,1)$. The sharp
  cut-off places all the missing mass at the top; model B does not
  have this error.
- The two signs $b=\pm1$ agree: for the ten multipliers and decades
  2 to 8 no difference of the two decade means exceeds two standard
  errors. For $3x\pm1$ the difference is $0.0003$ in decade 7 and
  $0.0015$ in decade 8, against standard errors of $0.0005$ and
  $0.0010$ for the difference.

**Where the mean of $L$ comes from.** Decade 7, $3x\pm1$: the
contribution of each range of primes $q$ to the mean of $L(m)$,
against the sum of $w(q)\,q/(q-1)^2$ over the range.

| primes $q$ | measured, $c=+1$ | measured, $c=-1$ | local density |
|---|---|---|---|
| $2$ | 1.38624 | 1.38638 | 1.38629 |
| $3$ | 0 | 0 | 0 |
| $5$ | 0.15965 | 0.15965 | 0.15963 |
| $7$ | 0.10881 | 0.10885 | 0.10881 |
| $[11,10^2)$ | 0.68325 | 0.68320 | 0.68318 |
| $[10^2,10^3)$ | 0.61969 | 0.61984 | 0.61974 |
| $[10^3,10^4)$ | 0.55249 | 0.55295 | 0.55269 |
| $[10^4,10^5)$ | 0.49363 | 0.49379 | 0.49370 |
| $[10^5,10^6)$ | 0.44509 | 0.44491 | 0.44508 |
| $[10^6,10^7)$ | 0.40514 | 0.40490 | 0.40500 |
| $[10^7,10^8)$ | 0.37120 | 0.37103 | 0.37155 |
| $[10^8,10^9)$ | 0.16309 | 0.16312 | 0.34351 |

Here $m<5.4\cdot10^8$. The local densities hold to four decimals up
to $q<10^7$, which is far above $\sqrt m\approx2\cdot10^4$, the range
where they are proved on average. They fail only in the last range,
where the prime $q$ is a large fraction of $m$. Every range of ten
between $10^2$ and $10^8$ contributes about $\ln10$ of log-mass and a
slowly falling amount of $L$: this is why $L$ grows like
$\tfrac12(\ln\ln m)^2$ and not like $\ln m$.

## 5. The shape of the curve and the multiplier at which the sign changes

### 5.1 Closed form (heuristic)

Numerically, with the prime table up to $1.6\cdot10^{10}$,
$$
 S_1(z)=\tfrac12(\ln\ln z)^2+\kappa+\frac1{\ln z}+\frac3{4\ln^2z}+\dots,\qquad
 S_2(z)=\ln z+c_2+o(1).
$$
The estimates of $\kappa$ at $z=2^{16},2^{20},2^{24},2^{28},2^{32}$
and at the top of the table are $1.23025$, $1.22957$, $1.22924$,
$1.22908$, $1.22900$, $1.22897$; those of $c_2$ are $0.65307$,
$0.65065$, $0.64996$, $0.64982$, $0.64977$, $0.64976$. So
$\kappa\approx1.229$ and $c_2\approx0.6498$; the fourth decimal of
$\kappa$ is not settled. Putting these forms into model A, without the
variance term, gives
$$
 X\approx\ln a+w(p)-\Bigl[\tfrac12(\ln u)^2+\kappa+\frac1u+\frac3{4u^2}\Bigr]+e_w(a,b),
 \qquad u=\ln a+\ln p-c_2+e_{\rm mass}(a,b).
$$
Since $w(p)=\ln\ln p+O(1/\ln p)$ and $\ln p=\ln n+\ln\ln n+o(1)$,
$$
 X\approx-\tfrac12(\ln\ln n)^2+\ln\ln n+\ln a-\kappa+e_w(a,b)
 +O\!\Bigl(\frac{(\ln\ln n)^2}{\ln n}\Bigr).
$$

### 5.2 The pilot's guess, corrected (census)

The pilot run guessed the shape $\ln a+\ln\ln n-\tfrac12(\ln\ln n)^2$.
The table gives the measured decade mean minus three forms, each
averaged over the decade: the pilot's guess; the **leading form**
$\ln a+w(p)-\tfrac12(\ln\ln p)^2-\kappa+e_w(a,b)$; and the closed
form of §5.1.

| map, decade | measured | minus pilot guess | minus leading form | minus closed form |
|---|---|---|---|---|
| $(3,+1)$, 3 | -0.5066 | -1.769 | -0.444 | -0.0118 |
| $(3,+1)$, 4 | -0.7356 | -1.689 | -0.361 | +0.0007 |
| $(3,+1)$, 5 | -0.9834 | -1.635 | -0.316 | -0.0022 |
| $(3,+1)$, 6 | -1.2204 | -1.586 | -0.280 | -0.0012 |
| $(3,+1)$, 7 | -1.4483 | -1.546 | -0.253 | -0.0012 |
| $(3,+1)$, 8 | -1.6666 | -1.513 | -0.232 | -0.0021 |
| $(3,-1)$, 7 | -1.4487 | -1.547 | -0.253 | -0.0016 |
| $(5,+1)$, 7 | -1.1101 | -1.719 | -0.281 | -0.0010 |
| $(1,+1)$, 7 | -2.5509 | -1.550 | +0.047 | +0.0017 |
| $(2,+1)$, 3 | +0.1444 | -0.713 | -0.470 | -0.0023 |
| $(2,+1)$, 7 | -0.7948 | -0.487 | -0.276 | -0.0010 |
| $(2,+1)$, 8 | -1.0100 | -0.451 | -0.252 | -0.0005 |
| $(13,+1)$, 3 | +0.5413 | -2.188 | -0.628 | -0.0030 |
| $(13,+1)$, 7 | -0.3445 | -1.909 | -0.381 | -0.0005 |
| $(13,+1)$, 8 | -0.5516 | -1.864 | -0.349 | +0.0005 |

(The recorded output has all six decades for the six maps.)

**Verdict on the pilot's guess.** Its two leading terms,
$-\tfrac12(\ln\ln n)^2+\ln\ln n$, and the term $\ln a$ are right. It
lacks the constant $-\kappa+e_w(a,b)$, which is $-0.925$ for
$3x\pm1$, $+0.157$ for $(2,\pm1)$, $-1.229$ for $(1,\pm1)$ and
$-1.159$ for $(13,\pm1)$, and it lacks a term of order
$-(\ln\ln n)^2/\ln n$, about $-0.5$ at $n=10^7$, which comes from
$\ln\ln p>\ln\ln n$. In the measured range the difference is therefore
not a constant: for $3x+1$ it moves from $-1.77$ to $-1.51$ over
decades 3 to 8, and it depends on the map. The closed form is within
$0.004$ of the measurement from decade 5 on for the six maps.

### 5.3 Sign of the mean drift (census; heuristic beyond $10^8$)

By Proposition 2 no multiplier keeps a positive mean drift. At a
given scale the sign is that of
$$
 \ln a+e_w(a,b)\;-\;\Bigl[\tfrac12(\ln u)^2+\kappa+\tfrac1u+\tfrac3{4u^2}-w(p)\Bigr],
$$
and the bracket grows like $\tfrac12(\ln\ln n)^2$. Two effects set the
order of the multipliers:

- **Parity.** For odd $a$ and odd $b$ the number $m$ is even and
  loses $2\ln2$ on average at the prime 2. For even $a$ it is odd and
  loses nothing there. So an even multiplier $a$ sits about where the
  odd multiplier $4a$ would: $e_w$ contains $2\ln2=1.386$.
- **Primes dividing $ab$.** Each odd prime $\ell\mid ab$ adds
  $w(\ell)\,\ell/(\ell-1)^2$ to $e_w$: $0.304$ for $\ell=3$, $0.160$
  for 5, $0.109$ for 7, $0.087$ for 11, $0.070$ for 13.

Measured decade means, $b=+1$ (the values for $b=-1$ agree within
$0.003$):

| $a$ | decade 5 | decade 6 | decade 7 | decade 8 | model A, decade 7 |
|---|---|---|---|---|---|
| 2 | -0.3356 | -0.5696 | -0.7948 | -1.0100 | -0.794 |
| 4 | +0.2381 | +0.0129 | -0.2043 | -0.4122 | -0.203 |
| 6 | +0.7365 | +0.5303 | +0.3281 | +0.1319 | +0.331 |
| 8 | +0.8126 | +0.5982 | +0.3901 | – | +0.391 |
| 9 | -0.0783 | -0.2975 | -0.5112 | -0.7176 | -0.510 |
| 11 | -0.0319 | -0.2562 | -0.4739 | -0.6848 | -0.475 |
| 13 | +0.0950 | -0.1271 | -0.3445 | -0.5516 | -0.344 |
| 15 | +0.4205 | +0.2145 | +0.0130 | – | +0.016 |
| 17 | +0.3166 | +0.0939 | -0.1203 | – | -0.119 |
| 19 | +0.4018 | +0.1830 | -0.0289 | – | -0.030 |
| 21 | +0.6705 | +0.4676 | +0.2694 | – | +0.272 |

The multipliers 15, 17, 19, 21 and 8 were chosen before any
computation to test the predicted sign change (§11). In decade 7:

- **Odd $a$, odd $b$:** the mean drift is negative for
  $a=3,5,7,9,11,13,17,19$ and positive for $a=15$ and $a=21$. Model A
  puts the first positive value among $a$ prime to 15 at $a=23$
  ($+0.131$). The order is not monotone in $a$ because of the primes
  dividing $a$: 15 is above 17 and 19.
- **Even $a$:** negative for $a=2,4$, positive for $a=6,8$; model A
  gives positive values for every even $a$ from 6 to 32.
- The sign changes inside the measured range for most maps. The last
  decade with a positive mean is 2 for $(5,\pm1)$; 3 for $(2,\pm1)$
  and $(7,\pm1)$; 4 for $(9,\pm1)$ and $(11,\pm1)$; 5 for
  $(13,\pm1)$; 6 for $(4,\pm1)$, $(17,1)$ and $(19,1)$. For
  $3x\pm1$ every decade mean is negative.

**Extrapolation (heuristic).** The closed form of §5.1, evaluated at
a single $n$, turns negative near $n=10^{8.1}$ for $(21,1)$,
$10^{8.4}$ for $(6,1)$, $10^{8.6}$ for $(8,1)$, $10^{11.9}$ for
$(12,1)$, $10^{18.6}$ for $(30,1)$ and $10^{37.8}$ for $(210,1)$. For
$(3,1)$ it gives $-1.73$ at $n=10^8$, $-3.70$ at $10^{20}$ and
$-9.32$ at $10^{100}$. None of this is checked beyond $n=10^8$.

## 6. The mechanism: from a prime to a typical integer

The step $n\mapsto D_{a,b}(n)$ starts at a prime $p$ and ends at
$m=ap+b$. By §4.3 the image $m$ has, up to the constants $e_w$, the
index loss of an unrestricted integer of its size. The source has the
index loss $w(p)$ of a prime. To separate the two ends, the same step
is taken from a general odd integer.

**Comparator (predeclared).** For each $n\le10^7$ draw one odd
integer $x=2\lfloor t/2\rfloor+1$ with $t=P(n)\,2^{u/2}$, $u$ uniform
in $(-1,1)$, seed 20261217. The statistic is the mean of
$\ln\bigl(R(3x+c)/(2R(x))\bigr)$ by decade of $n$, against the mean of
$\ln(DT_c(n)/n)-\ln2$. Both are
$\ln\tfrac32+(\text{loss of the source})-(\text{loss of the image})$
up to $O(1/x)$.

| decade | odd $x$, $c=+1$ | odd $x$, $c=-1$ | s.e. | cut-off model | prime, $c=+1$ | prime, $c=-1$ | mean $L(x)$ | mean $w(p)$ | mean $L(3x+1)$ | mean $L(3p+1)$ |
|---|---|---|---|---|---|---|---|---|---|---|
| 3 | -0.8296 | -0.8195 | 0.0269 | -0.8368 | -1.1997 | -1.2017 | 2.2972 | 1.9534 | 3.5324 | 3.5587 |
| 4 | -0.8386 | -0.8319 | 0.0099 | -0.8299 | -1.4288 | -1.4348 | 2.8424 | 2.2648 | 4.0865 | 4.0990 |
| 5 | -0.8256 | -0.8257 | 0.0035 | -0.8246 | -1.6765 | -1.6780 | 3.3189 | 2.4988 | 4.5500 | 4.5808 |
| 6 | -0.8208 | -0.8215 | 0.0013 | -0.8205 | -1.9136 | -1.9140 | 3.7426 | 2.6857 | 4.9688 | 5.0047 |
| 7 | -0.8170 | -0.8169 | 0.0004 | -0.8171 | -2.1415 | -2.1418 | 4.1265 | 2.8413 | 5.3490 | 5.3883 |

**Proposition 3 (proved).** For $x$ uniform among the odd integers up
to $X$ and $c=\pm1$,
$$
 \text{mean of }\ln\frac{R(3x+c)}{2R(x)}
 =\tfrac32\ln\tfrac32-2\ln2+O\!\Bigl(\frac{\ln\ln X}{\ln X}\Bigr)
 =-0.778097\ldots+o(1).
$$

*Proof.* $L(y)=\sum w(q)$ over the prime powers $q^j$ dividing $y$.
Among the odd $x\le X$ the number divisible by $q^j$ is $X/(2q^j)+O(1)$
for odd $q$ and $0$ for $q=2$. The number with $q^j\mid3x+c$ is
$X/2^j+O(1)$ for $q=2$, $0$ for $q=3$ and $X/(2q^j)+O(1)$ for
$q\ge5$. In the mean of $L(3x+c)-L(x)$ the main terms cancel for
$q\ge5$, the prime 2 gives $w(2)\sum_j2^{1-j}=2\ln2$ and the prime 3
gives $-w(3)\sum_j3^{-j}=-\tfrac12\ln\tfrac32$. The error terms sum to
at most $O(1)\cdot\sum_{q^j\le3X+1}w(q)=O(X\ln\ln X/\ln X)$, which is
$O(\ln\ln X/\ln X)$ per $x$. Finally
$\ln\bigl((3x+c)/(2x)\bigr)=\ln\tfrac32+O(1/x)$. ∎

**Reading (census).**

- From a typical odd integer the step has a bounded mean. It is
  $-0.8170$ in decade 7 and approaches its limit $-0.7781$ slowly; the
  cut-off model of §4.1, applied to integers, gives $-0.8171$ for
  decade 7 (added after the measurement, §11).
- From a prime the same step has mean $-2.14$ in decade 7 and falls
  without bound (Proposition 2).
- The image side is nearly the same in both: $L(3x+1)=5.349$ against
  $L(3p+1)=5.388$ in decade 7. The source side is not:
  $L(x)=4.126$ against $w(p)=2.841$. The difference of the two steps,
  $1.325$ in decade 7, is the difference of the source losses,
  $1.285$, plus $0.039$ from the image.

So the negative and growing drift of $DT_\pm$ is the statement "a
prime is replaced by a typical integer": the source loses only
$w(p)\approx\ln\ln p$, the image loses about $\tfrac12(\ln\ln m)^2$.
Nothing in it depends on the multiplier 3 except through the
constants $\ln a$ and $e_w(a,b)$.

## 7. Census of the family

### 7.1 Definitions and bounds (predeclared)

The helper holds every prime below $1.6\cdot10^{10}$; there are
$712\,799\,821$ of them. $D_{a,b}(n)$ is computed exactly when
$n\le712\,799\,821$ and every prime factor of $aP(n)+b$ is below
$1.6\cdot10^{10}$. A start is **unresolved** when its orbit reaches a
point where one of the two conditions fails. Unresolved starts are
counted and never dropped silently; an unresolved start is not known
to diverge.

Start bounds: $10^7$ for $(1,\pm1)$, $(1,\pm2)$, $(2,\pm1)$,
$(3,\pm1)$, $(3,\pm5)$, $(3,\pm7)$, $(5,\pm1)$; $10^6$ for
$(4,\pm1)$, $(6,\pm1)$, $(7,\pm1)$, $(9,\pm1)$, $(11,\pm1)$,
$(13,\pm1)$. For each map: $K$, the number of cycles reached; the
number of unresolved starts and the least one; $s_{\max}$, the largest
basin as a share of the resolved starts; $H$, the Shannon entropy in
bits of the basin shares; the longest **transient** (number of steps
from a start to the first point of its cycle) with its least start;
the share of $2\le n\le$ bound with $D(n)>n$; the mean drift over the
same $n$; and the largest value on an orbit that was resolved.

### 7.2 Table (census)

Sorted by mean drift. "1×5, 2×2, 5" means five fixed points, two
2-cycles and one 5-cycle.

| map | mean drift | share up | cycles $K$ | cycle lengths | unresolved (least) | $s_{\max}$ | $H$ | longest transient (start) | largest value on a resolved orbit |
|---|---|---|---|---|---|---|---|---|---|
| $(1,+1)$ | -2.5224 | 0.0000 | 1 | 2 | 0 | 1.0000 | 0.000 | 18 (6 632 334) | 10 000 000 |
| $(1,-1)$ | -2.5223 | 0.0000 | 1 | 1 | 0 | 1.0000 | 0.000 | 18 (9 146 633) | 10 000 000 |
| $(3,-1)$ | -1.4233 | 0.0725 | 7 | 1×2, 2×4, 3 | 0 | 0.7065 | 1.340 | 48 (8 728 144) | 96 321 075 |
| $(3,+1)$ | -1.4229 | 0.0725 | 5 | 1, 2×2, 6, 9 | 0 | 0.7086 | 1.100 | 49 (9 805 380) | 62 054 841 |
| $(3,-7)$ | -1.3733 | 0.0868 | 9 | 1×8, 6 | 0 | 0.8782 | 0.748 | 49 (7 849 328) | 70 170 114 |
| $(3,+7)$ | -1.3733 | 0.0868 | 10 | 1×5, 2×2, 3, 4, 9 | 0 | 0.5552 | 1.226 | 45 (6 315 923) | 125 601 378 |
| $(1,+2)$ | -1.3573 | 0.0739 | 10 | 1×8, 2×2 | 0 | 1.0000 | 0.000 | 34 (6 220 645) | 10 000 000 |
| $(1,-2)$ | -1.3573 | 0.0000 | 2 | 1×2 | 0 | 1.0000 | 0.000 | 42 (2 860 918) | 10 000 000 |
| $(3,+5)$ | -1.3413 | 0.0964 | 7 | 1×4, 3, 4, 6 | 0 | 0.6510 | 1.127 | 53 (4 915 866) | 67 411 947 |
| $(3,-5)$ | -1.3413 | 0.0964 | 7 | 1×5, 2, 3 | 0 | 0.8311 | 0.764 | 61 (3 354 446) | 62 484 492 |
| $(5,+1)$ | -1.0850 | 0.1551 | 8 | 1×5, 2×2, 5 | 0 | 0.8293 | 0.792 | 91 (8 222 249) | 421 321 760 |
| $(5,-1)$ | -1.0850 | 0.1551 | 12 | 1×6, 2×2, 3×2, 4, 22 | 0 | 0.8154 | 0.997 | 65 (7 404 341) | 302 749 126 |
| $(2,-1)$ | -0.7697 | 0.1718 | 17 | 1×5, 2×8, 3, 5×2, 8 | 0 | 0.6516 | 1.389 | 118 (8 047 650) | 659 133 054 |
| $(2,+1)$ | -0.7696 | 0.1718 | 21 | 1×19, 14, 20 | 4 (4 991 062) | 0.9727 | 0.212 | 144 (9 221 483) | 502 293 132 |
| $(7,-1)$ | -0.6076 | 0.2727 | 6 | 1, 2×2, 14, 31, 37 | 1 (993 058) | 0.6442 | 1.318 | 117 (748 270) | 336 852 054 |
| $(7,+1)$ | -0.6070 | 0.2725 | 11 | 1×5, 2, 3×3, 5, 40 | 0 | 0.6876 | 1.175 | 101 (830 085) | 409 693 271 |
| $(9,+1)$ | -0.2731 | 0.4234 | 7 | 1, 2×3, 7, 24, 59 | 623 (6 257) | 0.9801 | 0.165 | 450 (957 660) | 711 528 526 |
| $(9,-1)$ | -0.2726 | 0.4243 | 11 | 1×4, 2×4, 4, 12, 174 | 270 (41 595) | 0.9879 | 0.104 | 351 (941 030) | 699 220 587 |
| $(11,-1)$ | -0.2316 | 0.4297 | 19 | 1×10, 2×2, 3, 6, 7, 9, 11, 59, 62 | 363 (67 902) | 0.7712 | 1.153 | 317 (515 139) | 712 158 134 |
| $(11,+1)$ | -0.2312 | 0.4298 | 13 | 1×6, 2×2, 3×2, 10, 14, 63 | 145 (188 361) | 0.9407 | 0.388 | 276 (545 247) | 711 052 704 |
| $(13,+1)$ | -0.1024 | 0.4883 | 13 | 1×6, 2×2, 3, 4, 6, 13, 73 | 8 477 (2 398) | 0.8848 | 0.622 | 651 (973 725) | 710 580 771 |
| $(13,-1)$ | -0.1022 | 0.4886 | 10 | 1×2, 2×3, 4, 5, 134, 156, 169 | 259 662 (55) | 0.5010 | 1.796 | 279 (522 959) | 712 265 391 |
| $(4,+1)$ | +0.0380 | 0.4960 | 9 | 1, 2, 3, 4, 9, 36, 85, 210, 285 | 373 (49 868) | 0.4529 | 1.685 | 391 (558 715) | 712 575 422 |
| $(4,-1)$ | +0.0384 | 0.4960 | 10 | 1×2, 2, 3, 4, 9, 12, 13, 27, 120 | 769 (18 933) | 0.9628 | 0.289 | 753 (988 755) | 679 814 244 |
| $(6,-1)$ | +0.5527 | 0.7620 | 10 | 1×2, 2, 3×2, 4, 5, 6, 20, 29 | 997 534 (1) | 0.4181 | 1.915 | 66 (41 534) | 495 185 970 |
| $(6,+1)$ | +0.5531 | 0.7622 | 6 | 1×4, 4, 15 | 999 642 (1) | 0.4916 | 1.593 | 63 (872 617) | 706 975 461 |

For the maps with unresolved starts the last column is bounded by the
size of the table and is not a property of the map.

**Fixed points $n\ge2$ in the census** (all of them cycles of length
1 above; complete below the start bound except where starts are
unresolved): $(2,+1)$: 528, 544, 880, 1104, 1430, 2028, 2364, 5724,
7326, 19 296, 44 590, 45 969, 161 928, 162 224, 162 236, 162 308,
171 248, 176 780, 337 168. $(2,-1)$: 160, 280, 378, 396, 6612.
$(3,+1)$: 210. $(3,-1)$: 270, 41 643. $(3,+5)$: 3, 154, 348, 12 028.
$(3,-5)$: 3, 110, 198, 203. $(3,+7)$: 4, 306, 312, 41 034, 43 479.
$(3,-7)$: 4, 81, 91, 282, 300, 41 037, 41 304. $(5,+1)$: 4, 46, 2424,
5214, 159 484. $(5,-1)$: 24, 25, 30, 7840, 20 550, 2 048 816.
$(4,+1)$: 42 900. $(4,-1)$: 2232, 5040. $(6,+1)$: 103 664, 190 512,
516 428, 20 782 080. $(6,-1)$: 510 587, 594 776. $(7,+1)$: 464,
20 960, 21 860, 232 700, 2 613 975. $(7,-1)$: 673 820. $(9,+1)$:
66 330. $(9,-1)$: 44, 4720, 37 116, 90 558. $(11,+1)$: 312, 2187,
2706, 3706, 3762, 9801. $(11,-1)$: 54, 399, 1632, 4158, 11 520,
16 762, 25 152, 134 848, 816 004, 851 724. $(13,+1)$: 9120, 33 144,
222 264, 262 400, 416 220, 420 540. $(13,-1)$: 1776, 117 810. In
addition $n=1$ is a fixed point of $(1,-1)$, $(1,\pm2)$, $(3,-5)$
and $(3,-7)$. Fixed points above the start bound, such as
$20\,782\,080$, were met on orbits of smaller starts; the lists are
not complete above the bound.

**The convention at $n=1$.** With $DT_c(1)=1$ (tower note) $DT_+$ has
the cycles $\{1\}$, $\{15,\dots\}$ of length 9, $\{27,33\}$, $\{210\}$,
$\{4592,6607\}$, and $DT_-$ has eight cycles. With the convention of
this note $D_{3,1}$ has the 6-cycle $\{1,4,5,7,6,3\}$ in place of
$\{1\}$, with the same basin of $7\,086\,213$ starts, and $D_{3,-1}$
sends $1$ to the cycle $\{3,4\}$, so that it has 7 cycles instead of
8 and its largest basin has $6\,047\,496+1\,017\,643=7\,065\,139$
starts. No other entry of the table changes.

### 7.3 The predeclared rule

*Rule.* The comparison set $C$ is the set of the other maps run to
$10^7$ with no unresolved start. $3x\pm1$ is "distinguishable by $S$",
for $S\in\{K,s_{\max},H,\text{longest transient}\}$, only if
$S(3,+1)$ and $S(3,-1)$ both lie strictly outside
$[\min_CS,\max_CS]$ on the same side.

*Result (census).* $C$ has 11 maps: $(1,\pm1)$, $(1,\pm2)$, $(2,-1)$,
$(3,\pm5)$, $(3,\pm7)$, $(5,\pm1)$; $(2,+1)$ is excluded by its 4
unresolved starts.

| statistic | $3x+1$ | $3x-1$ | range over $C$ | distinguishable |
|---|---|---|---|---|
| $K$ | 5 | 7 | 1 to 17 | no |
| $s_{\max}$ | 0.7086 | 0.7065 | 0.5552 to 1 | no |
| $H$ (bits) | 1.100 | 1.340 | 0 to 1.389 | no |
| longest transient | 49 | 48 | 18 to 118 | no |

The same holds when the four maps with $a=1$, whose behaviour is
forced (§2), are removed from $C$ (not predeclared): the ranges
become 7 to 17, 0.555 to 0.878, 0.748 to 1.389 and 45 to 118. Then
$K=5$ for $3x+1$ is below the range, but $K=7$ for $3x-1$ is not, so
the rule still says no.

**Answer to the question of this section.** By the predeclared rule,
$3x\pm1$ is not distinguishable from the other maps by these four
statistics. What the table does show follows the order of the mean
drift (census, not tested): going down the table the longest transient
grows from 18 to several hundred, the longest cycle grows (9 for
$3x+1$, 22 for $(5,-1)$, 174 for $(9,-1)$, 285 for $(4,+1)$), the
largest value reached grows, and unresolved starts appear once the
drift is above about $-0.8$. Among the maps with $a\ge2$, $3x\pm1$ has
the most negative drift, and it has the shortest transients and the
smallest largest value together with $(3,\pm5)$ and $(3,\pm7)$. The
one property found here that separates $a=3$ from the other
multipliers is not statistical: it is Theorem 2 of §9.

### 7.4 Where the pilot table is confirmed and where it is not

For starts up to $10^6$ and the convention of this note:

- **Confirmed:** mean drift and share of increases for every pilot
  row, to the digits given; the numbers of cycles for $(2,\pm1)$,
  $(3,\pm1)$, $(3,\pm5)$, $(3,+7)$, $(5,\pm1)$, $(7,\pm1)$,
  $(9,\pm1)$, $(11,\pm1)$; the fixed points listed for $(3,\pm1)$ and
  $(5,\pm1)$; "everything reaches $\{1,2\}$" for $(1,+1)$; and
  "almost everything reaches 24, respectively 12" for $(1,\pm2)$.
- **Corrected: unresolved starts.** The pilot's counts came from a
  smaller table. With primes up to $1.6\cdot10^{10}$ the unresolved
  starts are $0$ and $1$ for $(7,\pm1)$ (pilot: 192 and 180); $623$
  and $270$ for $(9,\pm1)$ (pilot: about 2.7%); $145$ and $363$ for
  $(11,\pm1)$ (pilot: 3 to 4%); $8\,477$ and $259\,662$ for
  $(13,\pm1)$ (pilot: 47% and 61%); $373$ for $(4,+1)$ (pilot: 53%);
  $0$ and $0$ for $(2,\pm1)$ (pilot: 1 and 0). For $(6,\pm1)$ the
  pilot's "more than 99.9%" stands for $b=+1$ ($999\,642$) and is
  $99.75\%$ for $b=-1$ ($997\,534$).
- **Corrected: cycles.** $(13,\pm1)$ has 13 and 10 cycles here (pilot:
  16 and 8). $(4,\pm1)$ and $(6,\pm1)$, left blank by the pilot, have
  9, 10 and 6, 10 cycles among the resolved starts. At start bound
  $10^7$, $(2,-1)$ has 17 cycles, $(5,-1)$ has 12 with the new fixed
  point $2\,048\,816$, and $(3,-5)$ has 7.
- Wherever starts are unresolved the number of cycles is a lower
  bound for the range.

## 8. Random models

**Models (predeclared).** A model replaces $D_{a,b}$ by a random map
$f$ that is fixed once the seed is fixed; the randomness is a
splitmix64 hash of (seed, $n$, counter), seeds $1,\dots,40$.

- **S, shuffled index:** $f(n)=D_{a,b}(n')$ with
  $n'=\mathrm{round}(n\,2^{u/2})\ge1$, $u$ uniform in $(-1,1)$. The
  values are real values of the map, taken at a nearby index.
- **I, sieved integer:** $f(n)=R(ay+b)$ with
  $y=\mathrm{round}(P(n)\,2^{u/2})$, redrawn until $y\ge2$ and either
  $y\in\{2,3,5,7,11,13\}$ or $\gcd(y,30030)=1$. The prime is replaced
  by a nearby integer with no prime factor up to 13.

Both keep the size of the source and, for S exactly and for I
approximately, the residues that decide the small prime factors of
the image. Neither keeps the identity of the prime. Model S is run
for the 14 maps with start bound $10^7$, model I for $(3,\pm1)$ and
$(5,\pm1)$, all with starts up to $10^6$ and the census rules of §7.

**Reading (predeclared).** A real value is "inside" when at least
2.5% of the seeds are at or below it and at least 2.5% are at or
above it; with 40 seeds this means between the least and the largest
seed value. Primary statistics: $K$, $s_{\max}$, $H$. Secondary: mean
and longest transient. About 5% of the comparisons are expected
outside by chance.

| model | map | $K$ real | $K$ seeds: mean [min, max] | seeds $\le$ real | $s_{\max}$ real | seeds: mean | $H$ real | seeds: mean | longest transient real | seeds [min, max] | drift real / model | share up real / model |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S | $(1,+1)$ | 1 | 1.02 [1, 2] | 39 | 1.000 | 0.993 | 0.000 | 0.022 | 15 | [13, 18] | -2.2652 / -2.2653 | 0.0000 / 0.0000 |
| S | $(1,-1)$ | 1 | 1.00 [1, 1] | 40 | 1.000 | 1.000 | 0.000 | 0.000 | 16 | [15, 20] | -2.2642 / -2.2641 | 0.0000 / 0.0000 |
| S | $(1,+2)$ | 10 | 12.40 [8, 17] | 13 | 1.000 | 0.735 | 0.001 | 0.875 | 32 | [29, 44] | -1.1212 / -1.1210 | 0.0860 / 0.0443 |
| S | $(1,-2)$ | 2 | 11.00 [6, 18] | 0 | 1.000 | 0.752 | 0.000 | 0.857 | 38 | [26, 48] | -1.1209 / -1.1210 | 0.0000 / 0.0442 |
| S | $(2,+1)$ | 21 | 15.88 [10, 23] | 37 | 0.972 | 0.710 | 0.220 | 1.084 | 135 | [69, 136] | -0.5435 / -0.5433 | 0.2064 / 0.2230 |
| S | $(2,-1)$ | 14 | 16.05 [8, 30] | 16 | 0.653 | 0.684 | 1.387 | 1.196 | 110 | [66, 152] | -0.5428 / -0.5430 | 0.2065 / 0.2232 |
| S | $(3,+1)$ | 5 | 10.45 [4, 18] | 2 | 0.708 | 0.523 | 1.100 | 1.749 | 44 | [32, 52] | -1.1940 / -1.1942 | 0.0853 / 0.1119 |
| S | $(3,-1)$ | 7 | 10.57 [6, 19] | 4 | 0.707 | 0.524 | 1.338 | 1.759 | 44 | [33, 50] | -1.1946 / -1.1945 | 0.0852 / 0.1117 |
| S | $(3,+5)$ | 7 | 10.15 [2, 16] | 6 | 0.650 | 0.572 | 1.131 | 1.564 | 48 | [36, 59] | -1.1200 / -1.1200 | 0.1117 / 0.1335 |
| S | $(3,-5)$ | 6 | 10.43 [6, 21] | 1 | 0.832 | 0.598 | 0.761 | 1.573 | 57 | [38, 58] | -1.1197 / -1.1198 | 0.1119 / 0.1335 |
| S | $(3,+7)$ | 10 | 9.28 [2, 17] | 25 | 0.554 | 0.621 | 1.230 | 1.408 | 43 | [36, 58] | -1.1502 / -1.1502 | 0.1017 / 0.1254 |
| S | $(3,-7)$ | 9 | 11.25 [7, 19] | 12 | 0.878 | 0.549 | 0.751 | 1.730 | 45 | [34, 59] | -1.1502 / -1.1503 | 0.1017 / 0.1254 |
| S | $(5,+1)$ | 8 | 10.97 [6, 17] | 7 | 0.831 | 0.612 | 0.790 | 1.448 | 83 | [51, 93] | -0.8590 / -0.8592 | 0.1862 / 0.1938 |
| S | $(5,-1)$ | 11 | 11.75 [6, 18] | 20 | 0.814 | 0.636 | 1.002 | 1.493 | 60 | [49, 106] | -0.8590 / -0.8592 | 0.1859 / 0.1935 |
| I | $(3,+1)$ | 5 | 8.93 [5, 14] | 1 | 0.708 | 0.641 | 1.100 | 1.351 | 44 | [34, 55] | -1.1940 / -1.1866 | 0.0853 / 0.1116 |
| I | $(3,-1)$ | 7 | 9.40 [5, 15] | 13 | 0.707 | 0.603 | 1.338 | 1.467 | 44 | [35, 65] | -1.1946 / -1.1866 | 0.0852 / 0.1115 |
| I | $(5,+1)$ | 8 | 12.70 [7, 25] | 3 | 0.831 | 0.620 | 0.790 | 1.508 | 83 | [55, 90] | -0.8590 / -0.8507 | 0.1862 / 0.1962 |
| I | $(5,-1)$ | 11 | 10.85 [6, 18] | 25 | 0.814 | 0.621 | 1.002 | 1.392 | 60 | [48, 101] | -0.8590 / -0.8512 | 0.1859 / 0.1961 |

No model run had an unresolved start.

**Result (census with random-model control).**

- Model S, primary: 5 of 42 comparisons are outside. All five belong
  to $(1,\pm2)$: $s_{\max}$ and $H$ for both, and $K=2$ for $(1,-2)$
  against 6 to 18 in the model. These maps are monotone up to one
  step by Proposition 1, and the shuffle destroys that. For the ten
  maps with $a\ge2$: 0 of 30 outside.
- Model S, secondary: 0 of 28 outside.
- Model I: 0 of 12 primary comparisons outside; 1 of 8 secondary: the
  mean transient of $(5,+1)$ is $34.1$, above the largest seed value
  $32.4$.
- With $a\ge2$ that is 1 comparison outside among 70 (30 and 20 for
  model S, 12 and 8 for model I), where 3 or 4 are expected by
  chance. **By the predeclared reading the real maps
  with $a\ge2$ are not distinguished from either model.**

**Two observations made after seeing the table (not tests).**

- The number of cycles of $3x+1$ is at the edge: $K=5$ against 4 to
  18 in model S (2 seeds of 40 at or below 5) and 5 to 14 in model I
  (1 seed of 40). With 20 seeds of model I it read "outside"; see
  §11. Over the six maps $(3,b)$ the real $K$ sum to 44 against a
  model-S mean of 62. Splitting the cycles by their least member, the
  deficit is among the cycles with least member at most $10^4$ (37
  real against 54.4), not among the others (7 against 7.7).
- The models are not neutral in this direction. They reproduce the
  mean drift ($-1.1942$ against $-1.1940$ for $(3,+1)$ under S), but
  they have a larger share of increases, $0.112$ against $0.085$,
  because the jitter widens the distribution of $\ln(f(n)/n)$. More
  increases favour more cycles. So a real count below the model
  average is what the construction would produce even without any
  structure, and I draw no conclusion from it.

## 9. Fixed points and short cycles

A fixed point of $D_{a,b}$ is an $n$ with $R(aP(n)+b)=n$. The set
$R^{-1}(n)$, the **fibre** of $n$, is explicit: its members are the
numbers $2^jP(d_1)\cdots P(d_r)$, one for each $j\ge0$ and each way of
writing $n=d_1\cdots d_r$ with $2\le d_1\le\dots\le d_r$. So $n$ is a
fixed point exactly when $M_n=aP(n)+b$ is a member of the fibre of
$n$. In this section "found" counts fixed points $n\ge2$.

### 9.1 The window count (predeclared heuristic)

*Definition.* For each $n$ list the fibre members $m'$ with
$\lvert\ln(m'/M_n)\rvert\le\ln2$ that are **admissible**:
$m'\equiv b\pmod a$, $\gcd(m',b)=1$, and $m'$ even exactly when $ab$
is odd. Give each the weight
$$
 \kappa(m')\cdot\frac{a}{M_n\,(2-\tfrac12)} .
$$
The second factor is one over the number of integers
$\equiv b\pmod a$ in the window $[M_n/2,2M_n]$. The first is the usual
local correction for "$(m'-b)/a$ is prime" given the prime factors of
$m'$ (a product of factors $(\ell-1)/(\ell-2)$ and the twin prime
constant; the formula is in the helper). The sum of the weights over
$n$ in a decade is the expected number of fixed points if $M_n$ were
spread evenly over its window.

*Result (census against heuristic), the 22 maps with $a\ge2$,
$n\le10^6$.*

| decade | 1 | 2 | 3 | 4 | 5 | 6 | total |
|---|---|---|---|---|---|---|---|
| window count | 11.64 | 16.99 | 19.72 | 22.69 | 21.47 | 18.53 | 111.05 |
| found | 5 | 8 | 21 | 22 | 20 | 23 | 99 |

The totals agree. The maps do not: $(2,+1)$ has 19 fixed points
against 6.9 expected, $(3,+1)$ has 1 against 6.4, $(3,-1)$ has 2
against 6.5, $(11,-1)$ has 10 against 4.1. The Pearson statistic
$\sum(\text{found}-\text{expected})^2/\text{expected}$ over the 22
map totals is 53.6, where independent Poisson counts would give about
22. The fixed points are more clustered than the window count allows
(added after seeing data, §11).

For the three fixed points of $3x\pm1$ the window holds few
candidates: 8 admissible fibre members for $n=210$ (weight sum
$0.0084$), 9 for $n=270$ ($0.0076$) and 5 for $n=41\,643$
($1.4\cdot10^{-5}$).

*What the window count predicts if taken literally.* For $3x\pm1$ it
is 0.53 in decade 6. The same count read from the image side (the
"near-return" form, which needs no fibre list) gives 0.42 and 0.35 in
decades 7 and 8. That is roughly $3/k$ in decade $k$. If this
continues, the sum over $k$ diverges: **taken literally, the window
count predicts infinitely many fixed points**, for $3x\pm1$ and in the
same way for the other maps, whose total stays near 20 per decade.
Theorem 1 below shows that this is false for every map of the family,
and Theorem 2 that $3x\pm1$ has none beyond $41\,643$. The reason is in §9.2: the fibre members near $M_n$ are
not spread evenly. They sit at fixed ratios from $M_n$, and the window
count averages over ratios that never occur for large $n$.

### 9.2 Cofactor shapes (heuristic, with a predeclared out-of-sample test)

Write $M_n=kq$ with $q$ the largest prime factor, and $\rho=R(k)$.
Then $D_{a,b}(n)=\rho\,\pi(q)$, and $n$ is a fixed point exactly when
$$
 \rho\,\pi(q)=\pi(p),\qquad kq=ap+b .
$$
For a fixed $k$ put $q=P(j)$. The **index difference** of the shape
is
$$
 \Delta_k(j)=\pi\Bigl(\frac{kP(j)-b}{a}\Bigr)-\rho\,j .
$$
A fixed point of shape $k$ is a $j$ with $\Delta_k(j)=0$ for which
$(kP(j)-b)/a$ is an integer and a prime; then $n=\rho j$.

*Smooth picture.* With $\pi(x)\approx x/(\ln x-1)$ the equation
$\rho\,\pi(ap/k)=\pi(p)$ has at most one solution $p^*$:
$$
 \ln p^*=1+\frac{k}{k-a\rho}\,\ln\frac ka .
$$
A shape with $k-a\rho$ small and positive crosses late; a shape with
$k\gg a\rho$ has no crossing with $q>\sqrt m$. Near the crossing
$\Delta_k$ changes by about
$\rho\ln(k/a)/\bigl((\ln q-1)\ln p\bigr)$ per step of $j$, so each
integer value is taken about
$(\ln q^*-1)\ln p^*/(\rho\ln(k/a))$ times, and each time the chance
that $(kP(j)-b)/a$ is a prime is about $c(k)/(a\ln p)$, with $c(k)$
as in §4.2. The product is the **expected number of fixed points of
the shape**,
$$
 E_k=\frac{c(k)}{\lvert k-a\,R(k)\rvert}.
$$
This is the expression of the predeclared block, evaluated at the
crossing (the closed form was found after seeing data, §11).

*In sample (census).* Of the 99 fixed points with $a\ge2$ and
$n\le10^6$, 74 have $q>\sqrt{M_n}$. Fixed points of one shape come in
groups near the smooth crossing $n^*=\pi(p^*)$:

| $a$ | $k$ | $R(k)$ | $k-aR(k)$ | $n^*$ | fixed points of this shape |
|---|---|---|---|---|---|
| 2 | 9 | 4 | 1 | $1.52\cdot10^5$ | $(2,+1)$: 161 928, 162 224, 162 236, 162 308, 171 248, 176 780 |
| 2 | 15 | 6 | 3 | 6 403 | $(2,+1)$: 5724, 7326; $(2,-1)$: 6612 |
| 2 | 17 | 7 | 3 | $4.14\cdot10^4$ | $(2,+1)$: 44 590, 45 969 |
| 3 | 10 | 3 | 1 | $3.82\cdot10^4$ | $(3,-1)$: 41 643; $(3,+7)$: 41 034, 43 479; $(3,-7)$: 41 037, 41 304 |
| 3 | 14 | 4 | 2 | $1.22\cdot10^4$ | $(3,+5)$: 12 028 |
| 3 | 26 | 6 | 8 | 433 | $(3,+1)$: 210; $(3,+5)$: 348; $(3,+7)$: 306, 312; $(3,-7)$: 282, 300 |
| 5 | 82 | 13 | 17 | $1.46\cdot10^5$ | $(5,+1)$: 159 484 |
| 5 | 98 | 16 | 18 | $1.82\cdot10^6$ | $(5,-1)$: 2 048 816 |
| 6 | 2947 | 328 | 979 | $1.84\cdot10^7$ | $(6,+1)$: 20 782 080 |
| 7 | 198 | 20 | 58 | $2.15\cdot10^4$ | $(7,+1)$: 20 960, 21 860 |
| 11 | 24 | 2 | 2 | 3 379 | $(11,+1)$: 2706, 3706, 3762 |
| 13 | 1124 | 60 | 344 | $3.97\cdot10^5$ | $(13,+1)$: 416 220, 420 540 |

For the 32 fixed points with $q>\sqrt{M_n}$ and $n>30\,000$ the ratio
$n/n^*$ lies between 0.92 and 1.16. The recorded output lists the
shape of every fixed point found.

*Why the counts are clustered.* The number of $j$ with $\Delta_k(j)=0$
is itself random, and it is nearly the same for $b$ and $-b$:

| map | $k$ | $j$ up to | $j$ with $\Delta(j)=0$ | mean over levels $-20..20$ | smooth value | chance both prime | last $j$ with $\Delta<0$ |
|---|---|---|---|---|---|---|---|
| $(3,+1)$ | 10 | 100 000 | 12 | 25.7 | 39.1 | 0.090 | 14 497 |
| $(3,-1)$ | 10 | 100 000 | 11 | 25.7 | 39.1 | 0.090 | 14 497 |
| $(3,+1)$ | 14 | 100 000 | 6 | 11.3 | 17.7 | 0.090 | 3 213 |
| $(3,-1)$ | 14 | 100 000 | 6 | 11.3 | 17.7 | 0.090 | 3 213 |
| $(2,+1)$ | 9 | 400 000 | 47 | 42.4 | 29.1 | 0.091 | 44 493 |
| $(2,-1)$ | 9 | 400 000 | 45 | 42.4 | 29.1 | 0.091 | 44 493 |
| $(2,+1)$ | 11 | 5 000 000 | 43 | 51.3 | 39.5 | 0.037 | 4 566 904 |
| $(2,-1)$ | 11 | 5 000 000 | 43 | 51.3 | 39.5 | 0.037 | 4 566 904 |

"Mean over levels" is the average number of $j$ at which $\Delta_k$
takes a given value between $-20$ and $20$; "smooth value" is the
count from the smooth picture. For $3x\pm1$ and $k=10$ the difference
passes through 0 at 12 and 11 values of $j$, where 39 are expected,
so about one fixed point was to be expected instead of $E_{10}=3.5$;
there are 0 and 1. For $(2,\pm1)$, $k=9$, it is 0 at 47 and 45
values, where 29 are expected. With the chance $0.091$ per value that
makes about 4 fixed points expected for each sign instead of
$E_9=2.6$; there are 6 for $b=+1$ and none for $b=-1$. If the 45
values were independent trials, none would have probability about
$0.014$. This is one of eight rows, and I do not read more into it.

*Scans of single shapes (census).* The helper scans one shape exactly:
for each $j$ it tests whether $(kP(j)-b)/a$ is a prime and compares
indices. Rows marked * were specified in a second block written
after the family results were seen and before these scans were run
(§11); they lie beyond every census bound.

| map | $k$ | $R(k)$ | $k-aR(k)$ | expected | smooth crossing $n$ | $j$ scanned | sign change of $\Delta$ at $j$ | fixed points found |
|---|---|---|---|---|---|---|---|---|
| $(2,-1)$ | 9 | 4 | 1 | 2.64 | 1.52e+05 | 50 000 000 | 40 438 to 44 493 | none |
| $(2,-1)$ * | 11 | 5 | 1 | 1.47 | 2.02e+07 | 140 281 306 | 4 553 065 to 4 566 904 | 22 793 785 |
| $(2,-1)$ * | 13 | 6 | 1 | 1.44 | 4.13e+09 | 118 799 970 | none | none |
| $(2,+1)$ | 9 | 4 | 1 | 2.64 | 1.52e+05 | 50 000 000 | 40 438 to 44 493 | 161 928, 162 224, 162 236, 162 308, 171 248, 176 780 |
| $(2,+1)$ * | 11 | 5 | 1 | 1.47 | 2.02e+07 | 140 281 306 | 4 553 065 to 4 566 904 | 22 791 005, 22 793 585, 22 793 640 |
| $(2,+1)$ * | 13 | 6 | 1 | 1.44 | 4.13e+09 | 118 799 970 | none | none |
| $(3,-1)$ | 10 | 3 | 1 | 3.52 | 3.82e+04 | 50 000 000 | 1 to 14 497 | 41 643 |
| $(3,-1)$ | 14 | 4 | 2 | 1.58 | 1.22e+04 | 50 000 000 | 3 006 to 3 213 | none |
| $(3,+1)$ | 10 | 3 | 1 | 3.52 | 3.82e+04 | 50 000 000 | 13 412 to 14 497 | none |
| $(3,+1)$ | 14 | 4 | 2 | 1.58 | 1.22e+04 | 50 000 000 | 3 006 to 3 213 | none |
| $(5,-1)$ | 12 | 2 | 2 | 1.76 | 98.9 | 50 000 000 | 1 to 46 | 24, 30 |
| $(5,-1)$ | 42 | 8 | 2 | 2.11 | 1.56e+18 | 89 099 977 | none | none |
| $(5,-1)$ | 46 | 9 | 1 | 1.84 | 5.75e+42 | 79 199 980 | none | none |
| $(5,-1)$ * | 62 | 11 | 7 | 0.26 | 5.9e+08 | 64 767 576 | 59 618 139 to 59 630 863 | none |
| $(5,+1)$ | 12 | 2 | 2 | 1.76 | 98.9 | 50 000 000 | 26 to 46 | 4, 46 |
| $(5,+1)$ | 42 | 8 | 2 | 2.11 | 1.56e+18 | 89 099 977 | none | none |
| $(5,+1)$ | 46 | 9 | 1 | 1.84 | 5.75e+42 | 79 199 980 | none | none |
| $(5,+1)$ * | 62 | 11 | 7 | 0.26 | 5.9e+08 | 64 767 576 | 59 618 139 to 59 630 863 | none |

"Expected" is $E_k$. "Sign change" gives the first $j$ with
$\Delta_k(j)>0$ and the last with $\Delta_k(j)<0$; "none" means that
$\Delta_k$ keeps one sign over the whole scan; a first entry 1 means
that the difference is already positive at $j=1$, by accident of
small numbers. The fixed point is $n=R(k)\,j$.

*Outcome of the predeclared scans.*

- $(2,\pm1)$, $k=11$: predicted crossing near $n=2.0\cdot10^7$ with
  $1.47$ fixed points expected for each sign. Found: the sign change
  at $n=5j$ between $2.277\cdot10^7$ and $2.283\cdot10^7$, with the
  fixed points $22\,791\,005$, $22\,793\,585$, $22\,793\,640$ of
  $D_{2,1}$ and $22\,793\,785$ of $D_{2,-1}$. All four were confirmed
  in Python. The place is 13% above the smooth value, as for the
  in-sample shapes.
- $(5,\pm1)$, $k=62$: the block said "crossing near $6.3\cdot10^8$,
  at the end of the table, $0.26$ expected each"; the closed form in
  the checker gives $5.9\cdot10^8$. Found: the sign change at $n=11j$
  near $6.56\cdot10^8$, and no fixed point.
- $(2,\pm1)$, $k=13$: predicted crossing near $4\cdot10^9$, beyond
  the table, so no sign change and no fixed point in the scanned
  range. Found: none, up to $n=7.1\cdot10^8$.

The three predictions held. One of them (four fixed points where
$2\times1.47$ were expected) is a positive result; the other two are
weak tests.

*The two heuristics against each other (census).* In decade 7, for
the ten maps with $a\ge2$ and census to $10^7$, there is one fixed
point ($2\,048\,816$). The window count expects $5.4$; the shape
count expects $0.69$. In decades 1 to 6 both agree with the total:
$111.1$ (window) and $112.7$ (shapes, $k\le10^6$) against 99 found.

### 9.3 Finitely many cycles of each length (proved)

Two published bounds of Rosser and Schoenfeld are used:
$\pi(x)<1.25506\,x/\ln x$ for $x>1$, and $\pi(x)>x/\ln x$ for
$x\ge17$. Put $c_1=\ln1.25506=0.2272$. For every prime $q$,
$$
 w(q)\ge\ln\ln q-c_1,\qquad w(q)\ge w(3)=\ln\tfrac32,\qquad
 w(q)<\ln\ln q\ \ (q\ge17).
$$
The middle bound holds because $q/\pi(q)\ge\tfrac32$ for $q\le13$ by
inspection and $\ln\ln17-c_1>\ln\tfrac32$.

**Lemma A (proved).** $L(m)\ge\ln\ln m-c_0$ for every $m\ge2$, with
$c_0=c_1+\ln\tfrac43=0.5149$.

*Proof.* Let $m$ have $r$ prime factors counted with multiplicity and
largest prime factor $q$. Then
$L(m)\ge(r-1)\ln\tfrac32+\ln\ln q-c_1$ and
$\ln\ln m\le\ln r+\ln\ln q$. The function
$(r-1)\ln\tfrac32-\ln r$ of the integer $r\ge1$ has minimum
$\ln\tfrac34$, at $r=2$ and $r=3$. ∎

**Lemma B (proved).** For every $C$ there is $m_0(C)$ such that every
$m\ge m_0(C)$ with $L(m)\le\ln\ln m+C$ is of the form $m=kq$ with $q$
prime, $q>\sqrt m$, and $L(k)\le C+\ln2+c_1$. The set $K_C$ of
integers $k$ with $L(k)\le C+\ln2+c_1$ is finite.

*Proof.* Put $\omega(q)=w(q)/\ln q$. For $q\le31$,
$\omega(q)\ge\omega(7)=0.28758\ldots>0.2875$. The function
$\varphi(t)=(\ln t-c_1)/t$ decreases for $t\ge\ln31$, because
$\ln\ln31>1+c_1$, and $\omega(q)\ge\varphi(\ln q)$. So if all prime
factors of $m$ are at most $\sqrt m$, then
$$
 L(m)=\sum_{q^e\|m}e\,\omega(q)\ln q
 \ \ge\ \min\bigl(0.2875\ln m,\ 2\ln\ln m-2\ln2-2c_1\bigr),
$$
which exceeds $\ln\ln m+C$ for large $m$. Hence the largest prime
factor $q$ of $m$ exceeds $\sqrt m$, and with $k=m/q$,
$L(k)=L(m)-w(q)\le\ln\ln m+C-\ln\ln q+c_1\le C+\ln2+c_1$. $K_C$ is
finite by Lemma A. ∎

The checker verifies the numerical statements used here: the three
bounds on $w$ at every prime below $2^{29}$ (the least value of
$w(q)-\ln\ln q$ is $-0.22718$, at $q=113$), the minimum of $\omega$,
and Lemma A for $m\le7\,400\,000$ (the least value of
$L(m)-\ln\ln m$ there is $-0.2396$, at $m=49$).

**Theorem 1 (proved).** Let $a\ge1$, $b\ne0$, $\gcd(a,b)=1$ and
$r\ge1$. Then $D_{a,b}$, defined at the $n$ with $aP(n)+b\ge1$, has
only finitely many cycles of length $r$.

*Proof.* (i) *One step cannot gain much.* For $p\ge17$, by Lemma A,
$X(n)=\ln(m/p)+w(p)-L(m)\le\ln(m/p)+\ln\ln p-\ln\ln m+c_0$, and
$m\ge p/2$ for large $p$. So there is a constant $B=B(a,b)$ with
$X(n)\le B$ for all $n$.

(ii) Let $n_1,\dots,n_r$ be a cycle, $n_{i+1}=D(n_i)$. The drifts sum
to zero, so each $X(n_i)\ge-(r-1)B$, and the members lie within a
factor $e^{(r-1)B}$ of each other. A cycle is determined by its least
member, so if there were infinitely many cycles of length $r$, there
would be cycles all of whose members exceed any given bound. For such
a cycle
$$
 L(m_i)=\ln\frac{m_i}{n_i}-X(n_i)\le\ln\ln m_i+C,\qquad C=C(a,b,r).
$$

(iii) By Lemma B, $m_i=k_iq_i$ with $q_i$ prime, $q_i>\sqrt{m_i}$
and $k_i$ in the finite set $K_C$. Then
$D(n_i)=R(k_i)\,\pi(q_i)$ with $q_i=(ap_i+b)/k_i$, and by the prime
number theorem $\pi(q_i)/\pi(p_i)\to a/k_i$. Hence
$$
 X(n_i)=\ln\frac{a\,R(k_i)}{k_i}+o(1)
$$
uniformly, as the least member of the cycle grows.

(iv) Summing over the cycle, $\sum_i\ln\bigl(aR(k_i)/k_i\bigr)=o(1)$.
The left side takes finitely many values, so for cycles with large
least member it is exactly $0$:
$$
 a^r\prod_iR(k_i)=\prod_ik_i .
$$

(v) Each $k_i$ divides $ap_i+b$, so $\gcd(k_i,a)=1$. For $a\ge2$ the
displayed equation is then impossible. For $a=1$ it forces
$R(k_i)=k_i$, that is $k_i=1$, for every $i$, since $R(k)<k$ for
$k\ge2$. Then every $m_i=p_i+b$ is prime and
$D(n_i)=\pi(p_i+b)$ is larger than $n_i$ for every $i$ if $b>0$ and
smaller for every $i$ if $b<0$, which is impossible on a cycle. ∎

The proof gives no bound: $m_0(C)$ and the rate in (iii) were not
made explicit, except for $a=3$, $r=1$ in §9.4.

**Rising shapes.** Call $k$ **admissible** for $(a,b)$ when
$\gcd(k,ab)=1$ and $k$ is even exactly when $ab$ is odd. Put
$$
 S_{a,b}=\{k\ \text{admissible}:\ k<a\,R(k)\}.
$$
It is finite by Lemma A, since $k<aR(k)$ means $L(k)<\ln a$.

**Corollary 1 (proved, not effective).** Let $a\ge2$. There is $n_0$
such that for $n\ge n_0$: $D_{a,b}(n)>n$ if $aP(n)+b=kq$ with $q$
prime and $k\in S_{a,b}$, and $D_{a,b}(n)<n$ otherwise.

*Proof.* If $X(n)\ge0$ then steps (ii) and (iii) with $r=1$ give
$m=kq$ and $X(n)=\ln(aR(k)/k)+o(1)$ with $k$ in a finite set. The
numbers $\ln(aR(k)/k)$ are not $0$, because $\gcd(k,a)=1$ and
$a\ge2$. So for large $n$, $X(n)\ge0$ forces $k<aR(k)$ and
$X(n)>0$. For large $n$ the cofactor of the largest prime is
admissible: it is prime to $a$, prime to $b$ (a prime dividing $b$
and $ap+b$ divides $ap$) and has the parity of $m$. Conversely, for
each of the finitely many $k\in S_{a,b}$ the same formula gives
$X(n)>0$ once $n$ is large. ∎

So the increases of every map of the family are, from some point on,
exactly the $n$ for which $aP(n)+b$ is a rising cofactor times a
prime. The sets are small and explicit:

- $S_{3,b}=\{2\}$ for every odd $b$ prime to 3: $2<3R(2)=3$, while
  $4>3R(4)=3$ and $2q>3\pi(q)$ for every prime $q\ge5$. The only
  rising shape is $(3p+b)/2$ prime, the step of the $3x+b$ map itself
  (Proposition 4(A) of the tower note).
- $S_{2,\pm1}=\{1,3,5,7\}$: an odd $k$ needs $L(k)<\ln2$, and only
  $w(3)$, $w(5)$, $w(7)$ are below $\ln2$.
- For odd $a\ge5$ and odd $b$, $S_{a,b}$ contains $2$ and $4$, and
  $6$ when $3\nmid ab$. For even $a$ it contains $1$.

The shapes just outside $S_{a,b}$, with $k-aR(k)$ small and positive,
are the ones that cross late in §9.2: $k=10,14$ for $a=3$;
$k=9,11,13$ for $a=2$; $k=42,46$ for $a=5$.

### 9.4 The case $a=3$ made explicit (proved, with finite checks by the checker)

Two published bounds of Dusart are used: $\pi(x)>x/(\ln x-1)$ for
$x\ge5393$ and $\pi(x)<x/(\ln x-1.1)$ for $x\ge60\,184$. The checker
verifies both for every $x<2^{29}$.

**Theorem 2.** Let $b\in\{1,-1,5,-5,7,-7\}$ and $n>10^7$. If
$(3P(n)+b)/2$ is prime then $D_{3,b}(n)>n$. Otherwise
$D_{3,b}(n)<n$. In particular $D_{3,b}$ has no fixed point above
$10^7$.

*Proof.* Let $p=P(n)\ge P(10^7+1)=179\,424\,691$, $m=3p+b$ and
$u=\ln m\ge u_0=20.1039$. If $m/2$ is prime then
$D(n)=\pi(m/2)>\pi(p)=n$. Assume now $D(n)\ge n$; we show that $m/2$
is prime.

*Step 1.* $D(n)\ge n$ means $L(m)\le\ln(m/p)+w(p)$. Here
$\ln(m/p)<\lambda=1.09862$, and by the first bound of Dusart
$w(p)<\ln(\ln p-1)$ with $\ln p<u-1.09861$. So
$$
 L(m)<F(u):=\lambda+\ln(u-2.09861).
$$

*Step 2: $m$ has a prime factor above $\sqrt m$.* Otherwise
$L(m)\ge u\cdot\min\omega(q)$ over the primes $q\le\sqrt m$. For
$q\le60\,184$, $\omega(q)\ge\mu_0=0.208344$ (computed). For larger
$q$ the second bound of Dusart gives
$\omega(q)>\ln(t-1.1)/t$ with $t=\ln q$, which decreases for
$t\ge11$. So $L(m)\ge\min\bigl(\mu_0u,\ 2\ln(u/2-1.1)\bigr)$, the
second term being needed only when $\sqrt m>60\,184$, that is
$u>u_1=22.01$. Both exceed $F(u)$: $\mu_0u_0=4.19>F(u_0)=3.99$ and
$\mu_0>1/(u_0-2.09861)$; and $(u/2-1.1)^2>e^\lambda(u-2.09861)$ at
$u_1$ with $u_1/2-1.1>e^\lambda$. This contradicts Step 1.

*Step 3: the cofactor.* Write $m=kq$, $q$ prime, $q>\sqrt m$. Then
$L(k)<F(u)-w(q)$. If $q\ge60\,184$ then
$w(q)>\ln(u/2-1.1)$ and
$L(k)<\lambda+\ln2+\ln\bigl(1+0.10139/(u_0-2.2)\bigr)$. If
$q<60\,184$ then $u<u_1$ and $w(q)\ge2.1925$, the least value of $w$
on the primes between $\sqrt{m_{\min}}$ and $60\,184$ (computed), so
$L(k)<F(u_1)-2.1925$. In both cases
$$
 L(k)<L_{\max}=1.89743 .
$$
Moreover $k$ is even, prime to 3 and prime to $b$. The set $K_b$ of
such $k$ is finite and is listed by the checker: every prime factor
has $w\le L_{\max}-\ln2$, which leaves $2,5,7,\dots,53$, and $K_b$
has 20 members for $b=\pm1$, 16 for $b=\pm5$ and 17 for $b=\pm7$, the
largest being 106.

*Step 4: each cofactor.* Let $k\in K_b$ and $\rho=R(k)$, so
$D(n)=\rho\,\pi(q)$. The checker finds $k<3\rho$ only for $k=2$, and
$k=3\rho$ never. Let $k>3\rho$. If $q<60\,184$ then
$D(n)\le\rho\cdot\pi(60\,184)=6076\rho<10^7<n$ (checked for every
$k$). If $q\ge60\,184$ then by the two bounds of Dusart
$\rho\,\pi(q)<\pi(p)$ follows from
$\theta(\ln p-1)<\ln p-\ln(k/3)-1.1$ with
$\theta=(3\rho/k)(1+2\cdot10^{-8})<1$, that is from
$$
 \ln p>T_k=\frac{1.1+\ln(k/3)-\theta}{1-\theta}.
$$
The largest $T_k$ is $14.04$ (for $k=10$), then $12.48$ ($k=14$) and
$8.34$ ($k=26$), against $\ln p\ge19.005$; the terms of size
$10^{-8}$ that come from $b$ are absorbed in this margin. So
$D(n)<n$ for every $k\in K_b$ except $k=2$, and $D(n)\ge n$ leaves
only $k=2$: $m/2$ is prime. ∎

**Census below $10^7$.** The helper counts the $n\le10^7$ with
$D_{3,b}(n)>n$ and $(3P(n)+b)/2$ not prime, and the census of §7 has
no unresolved start for these six maps.

| $b$ | members of $K_b$ | fixed points $n\ge2$ | increases with $(3p+b)/2$ composite, $n\le10^7$ | the last one |
|---|---|---|---|---|
| $+1$ | 20 | 210 | 1 731 | 43 451 |
| $-1$ | 20 | 270, 41 643 | 1 737 | 43 424 |
| $+5$ | 16 | 3, 154, 348, 12 028 | 448 | 12 846 |
| $-5$ | 16 | 3, 110, 198, 203 | 458 | 12 775 |
| $+7$ | 17 | 4, 306, 312, 41 034, 43 479 | 1 708 | 43 433 |
| $-7$ | 17 | 4, 81, 91, 282, 300, 41 037, 41 304 | 1 712 | 43 490 |

**Corollary 2 (Theorem 2 with the census).**

- The fixed points in the table are all the fixed points $n\ge2$ of
  these six maps. In particular $DT_+$ has the fixed point 210 and
  $DT_-$ has 270 and $41\,643$, and no others apart from $n=1$ under
  the tower note's convention.
- For every $n>43\,451$: $DT_+(n)>n$ exactly when $(3P(n)+1)/2$ is
  prime. For every $n>43\,424$: $DT_-(n)>n$ exactly when
  $(3P(n)-1)/2$ is prime. This answers the question that §10 of the
  tower note calls its smallest open statement, and turns the census
  statement of its §7.2 into a theorem. The counts $1\,731$ and
  $1\,737$ and the last cases agree with that note.

Theorem 2 says nothing about cycles of length 2 or more.

A parallel note, [Index-derivative census](Index-derivative-census.md),
was committed while this one was being written. Its results table
states the same equivalence for $b=\pm1$, with the same exceptional
counts ($1\,731$ and $1\,737$, largest $43\,451$ and $43\,424$) and
the same fixed points. I saw only its results table and did not use
it; the two arguments were not compared.

### 9.5 What is predicted, and what would falsify it

- **Infinitely many fixed points?** No, for every map of the family
  (Theorem 1). The window count of §9.1 says yes and is refuted. The
  shape count of §9.2 says no for $a=3$, in agreement with Theorem 2:
  no shape of $(3,b)$ with $k\le10^6$ crosses above $n=10^8$.
- **Where the next fixed points should be (heuristic).** Among the
  shapes with $k\le10^6$ and $q>k$ at the crossing, those whose
  smooth crossing lies above $n=10^8$ are: for $(2,\pm1)$ only $2p\pm1=13q$, with about $1.4$
  fixed points expected for each sign near $n=4\cdot10^9$ to
  $5\cdot10^9$; for $(5,\pm1)$ the shape $5p\pm1=62q$ (expected
  $0.26$, crossing near $6.6\cdot10^8$, scanned in §9.2 without a
  hit), $5p\pm1=42q$ (about $2.1$ each, near $n=1.6\cdot10^{18}$) and
  $5p\pm1=46q$ (about $1.8$ each, near $n=6\cdot10^{42}$). For the
  multipliers $4,7,9,11,6,13$ there are $83$, $31$, $209$, $8\,581$,
  $27\,667$ and $41\,833$ such shapes, with expected totals between
  $9.0$ and $30.5$ for each map; for them the list is cut at
  $k=10^6$ and is not complete.
- **What would falsify the shape count.** A fixed point of
  $(2,\pm1)$ or $(5,\pm1)$ above $10^8$ with $q>\sqrt m$ whose shape
  is not one of those named, or lies far from its crossing. A scan of
  $2p\pm1=13q$ through $n=10^{10}$ in which the index difference does
  not change sign. Or, over many shapes of other maps, a total far
  from the sum of the $E_k$; the dispersion of §9.1 shows that single
  shapes cannot test it.
- **What is not predicted.** Cycles of length at least 2. Theorem 1
  bounds their number for each length, without a bound that could be
  computed, and no heuristic count for them was made.

## 10. Literature and external inputs

### 10.1 Search of a local copy of the OEIS

The search reads the 402 872 sequence files of a local copy of the
OEIS data and treats their text as data. The command is in §13; its
result goes to stderr and is not part of the recorded output.

- $R$ is A003963, "Fully multiplicative with a(p) = k if p is the k-th
  prime." 456 files of the copy mention A003963.
- Searched for: the first 12 values from $n=1$ and the first 11 values
  from $n=2$ of each of the 26 maps (52 strings), and the first 12
  values of $DT_\pm$ with $DT_c(1)=1$ and of $D^2T_\pm$ from the tower
  note (4 strings). Each string is looked for as a run of consecutive
  terms in the data lines (%S, %T, %U) of every sequence.
- Found: none of the 56 strings. As a positive control the first 12
  values of $R$ itself are found, in A003963 and in A228731, which
  begins with the same terms.
- No sequence name in the copy contains "A003963" together with
  "prime" and one of "3*", "3 *", "3p".

This says that these strings are absent from this copy. It does not
say that the maps have not been studied, and no such claim is made. A
sequence that lists a map of the family with other initial terms, or
fewer than 11 terms, would be missed.

### 10.2 Published results used and not re-proved

Each is used only where named. The citations are from memory or from
a search summary, as stated; I did not read the sources in full.

1. $\pi(xy)\ge\pi(x)\pi(y)$ for integers $x,y\ge2$ with the two
   exceptions $\{5,7\}$ and $\{7,7\}$. Used for Lemma 1 and
   Proposition 1. One generic web search returned a summary of two
   sources: J. E. Cohen, *Integers* 22 (2022), paper A106, reported to
   prove the statement for integers with exactly these two exceptions;
   and Mincu and Panaitopol, *J. Inequal. Pure Appl. Math.* 9 (2008),
   reported to prove $\pi(xy)>\pi(x)\pi(y)$ for real
   $x,y\ge\sqrt{53}$. I saw the summary, not the papers. The checker
   verifies Lemma 1 for $m\le7\,400\,000$ and the conclusions of
   Proposition 1 for $n\le10^7$ without this input.
2. Rosser and Schoenfeld (*Illinois J. Math.* 6, 1962):
   $\pi(x)<1.25506\,x/\ln x$ for $x>1$ and $\pi(x)>x/\ln x$ for
   $x\ge17$. Used for Proposition 2, Lemmas A and B, Theorem 1.
   Checked by the checker at every prime below $2^{29}$.
3. Dusart (thesis, Limoges 1998; *C. R. Math. Rep. Acad. Sci. Canada*
   21, 1999): $\pi(x)>x/(\ln x-1)$ for $x\ge5393$ and
   $\pi(x)<x/(\ln x-1.1)$ for $x\ge60\,184$. Used for Theorem 2.
   Checked by the checker for every $x$ up to the largest prime below
   $2^{29}$; the proof needs them for all larger $x$.
4. The prime number theorem (Theorem 1, Corollary 1), the prime number
   theorem for arithmetic progressions, the Siegel–Walfisz theorem and
   the Bombieri–Vinogradov theorem (§3), Mertens' theorem
   (Proposition 2).
5. The Bateman–Horn conjecture, in the form "the number of $p\le x$
   with $p$ and $(ap+b)/k$ both prime is about
   $c(k)\,x/(k\ln x\ln(ax/k))$". This is a conjecture. It is used only
   in statements marked heuristic: model B and the shape count.

## 11. What was fixed before the data, and what was changed afterwards

### 11.1 The predeclared block

The block below was written on 17 December 2026 before any census,
model run or drift measurement of this note. It is printed in the
recorded output under `predeclared` and is copied here unchanged.

~~~
PREDECLARED (written 17 Dec 2026 before any census, model run or drift measurement of mine; the only data seen
is the pilot table in the brief and the tower note).

Family (fixed): a in {1,2,3,4,5,6,7,9,11,13} with b=+-1; (3,+-5); (3,+-7); (1,+-2).  26 maps.
Convention: D(n) = R(a P(n) + b) for all n >= 1 with a P(n)+b >= 1; if 2a+b < 1 (only (1,-2),(3,-7)) put D(1)=1.
Tower convention (D(1)=1) is run in addition for (3,+-1) only, for the regression anchors.

Start bound: 10^7 for the maps the pilot resolved completely or nearly: (1,+-1),(1,+-2),(2,+-1),(3,+-1),(3,+-5),(3,+-7),(5,+-1).
             10^6 for (4,+-1),(6,+-1),(7,+-1),(9,+-1),(11,+-1),(13,+-1).
Unresolved: a start whose orbit reaches an n with P(n) beyond the prime table, or with a prime factor of a P(n)+b beyond it.
Never cut silently; report the count and the least unresolved start.

G1 comparison: by decade of n (10^(k-1), 10^k], k=1..7 (n>=2), mean of ln(D(n)/n) measured against
  predicted = mean ln(m/n) [exact] - predicted mean L(m), where predicted mean L(m) comes from local densities
  q/(q-1)^2 for primes q not dividing ab, with a cut-off fixed by the exact identity sum e ln q = ln m
  (log-mass conservation).  Report measured - predicted for every map and decade.  No tuning constant.
  A refinement of the top of the tail by cofactors (two-prime heuristic) may be added; if so both are reported.

G3 statistics per map (resolved starts only for shares): K = number of cycles reached; s_max = share of largest
  basin; H = Shannon entropy (bits) of basin shares; longest transient; share of n with D(n)>n; largest value
  visited; unresolved count.
G3 rule: comparison set C = the other maps run to 10^7 with no unresolved start.  3x+-1 is called
  "distinguishable by S" (S in {K, s_max, H, longest transient}) only if BOTH S(3,+1) and S(3,-1) lie strictly
  outside [min_C S, max_C S] on the same side.  Also report the family table sorted by measured mean drift.

G4 models (random maps; seeds 1..n_seeds; hash = splitmix64 of (seed, n, counter)):
  S ("shuffled index"): f(n) = D(n'), n' = round(n * 2^(u/2)), u uniform in (-1,1); n'>=1.
  I ("sieved integer"): f(n) = R(a y + b), y = round(P(n) * 2^(u/2)) redrawn until y>=2 and (y in {2,3,5,7,11,13}
     or gcd(y,30030)=1).
  Same census rules and tables as the real map, starts <= 10^6.
  Maps: model S for the 14 maps with start bound 10^7; model I for (3,+-1),(5,+-1).
  Statistics: primary K, s_max, H; secondary mean transient, longest transient.
  Reading: the real value is "inside" when at least 2.5% of seeds are <= it and at least 2.5% are >= it.
  With many comparisons about 5% are expected outside by chance; report the count.

G5: expected fixed points per decade from the fibre count with window factor 2 (|ln(m'/(aP(n)+b))| <= ln 2),
  weight kappa(m') a / (M_n (2 - 1/2)); compare with the fixed points found, per map and summed over the family.

ADDED BEFORE ANY COMPUTATION (same sitting):
G1 extra, drift only, no census: (a,+1) for a in {15,17,19,21} and (8,+1), to test the predicted sign change
  (critical multiplier).  For the six multipliers with start bound 10^6 the decade (10^6,10^7] of the drift is
  measured on every fourth n.
G2: comparator x(n) = odd integer 2*floor(t/2)+1 with t = P(n) * 2^(u/2), u uniform in (-1,1), one per n <= 10^7,
  seed 20261217; statistic = mean of ln(R(3x+c)/(2R(x))) by decade of n, against mean of ln(DT_c(n)/n) - ln 2.
G5 theory (worked out on paper before any computation): for large n a fixed point needs a P(n)+b = k q with q a
  large prime and k from a finite list; each k has at most one "crossing scale"; expected number per shape
  C_k / |1/ln p - R(k) a /(k ln q)| / (ln p ln q).  To be compared with the fixed points found.
~~~

The pilot table of the brief had been seen before the block was
written; the choice of family and of start bounds follows it.

### 11.2 The second block

Written after the family results were seen and before the scans it
names were run. Recorded under `predeclared_scans`.

~~~
PREDECLARED SHAPE SCANS (written 17 Dec 2026 after the family results were seen, before these scans were run).
Out of sample (beyond every census bound):
  (2,+-1), k=11 (R=5, k - aR = 1): smooth crossing n ~ 2.0e7, heuristic expected number 1.47 for each sign.
  (5,+-1), k=62 (R=11, k - aR = 7): smooth crossing n ~ 6.3e8, at the end of the table; expected 0.26 each.
  (2,+-1), k=13 (R=6, k - aR = 1): smooth crossing n ~ 4e9, beyond the table: no fixed point expected in the
     scanned range, and the index difference pi((k P(j) - b)/a) - R(k) j should keep one sign there.
In sample: (2,+-1), k=9 (the six fixed points 161928..176780 of (2,+1) have this shape).
~~~

### 11.3 Changes made after seeing data

The recorded output has the list under `changes_after_data` (17
entries). The same content, merged into 14 items and put in the order
of the sections:

1. **Table limit.** The first runs used prime tables below
   $2.2\cdot10^9$ and $6.4\cdot10^9$. They left many unresolved
   starts for $a\ge9$, so the limit was raised to $1.6\cdot10^{10}$.
   Start bounds were not changed.
2. **Decade 8 (§4).** The decade $10^7<n\le10^8$, sampled on every
   32nd $n$, was added after the first full run. The block names
   decades 1 to 7.
3. **Model A (§4.1).** The variance term was in the first version.
   The continuation of the sums beyond the prime table, needed only
   for $(6,\pm1)$ in decade 8, was added after the first full run
   stopped there.
4. **Model B (§4.2).** This is the "refinement by cofactors" that the
   block allows; its form was fixed after seeing data. The first
   version took the density of primes near $q$ as $1/\ln q$ and missed
   the log-mass identity by $+0.036$ (cut $2^{10}$) and $+0.010$ (cut
   $2^{13}$) for every map. The density was replaced by
   $(1-1/(2\sqrt q))/\ln q$, which closes the identity to about
   $-0.0007$. The cut $2^{13}$ was chosen after cut $2^{10}$ left
   residuals of $-0.0015$ to $-0.0022$. Both models were developed
   while looking at decades 4 to 8 of eleven of the maps. So the
   agreement of model B is partly in sample: the form of the tail
   density and the cut were chosen with the data in view, though
   neither is a fitted number.
5. **Extra multipliers (§5.3).** Their decade 8 is not measured.
6. **Mean over $2\le n\le10^7$ (§4.3).** The comparison of the two
   models with the anchor of the tower note was added last.
7. **Mechanism (§6).** The cut-off model for a general odd integer
   and the limit of Proposition 3 were added after the measured step
   had been seen. The predeclared statistic is the measured mean.
8. **Census (§7).** A second table with every map at starts up to
   $10^6$ is in the recorded output (not in the block) so that all 26
   maps can be read on one scale. The rule was evaluated as written.
   The variant of the rule without the maps with $a=1$ (§7.3) is not
   predeclared.
9. **Seeds (§8).** The block fixes no number of seeds. A development
   run used 100 seeds for model S and 40 for model I; the recorded
   run uses 40 and 40 to keep the run time down. An intermediate
   version used 20 seeds for model I. There the number of cycles of
   $(3,+1)$ read "outside" (real 5, seeds 6 to 13); with 40 seeds the
   range is 5 to 14 and it reads "inside". That one reading depends
   on the number of seeds.
10. **Cycles split by least member (§8).** Added after seeing that
    the real maps have fewer cycles than model S.
11. **Fixed points, heuristics (§9.1, §9.2).** The near-return form
    of the window count and a narrower window $\ln1.1$ were added
    after the window count turned out to exceed the fixed points
    found. The table of shapes of the fixed points found, the closed
    form $E_k=c(k)/\lvert k-aR(k)\rvert$, the comparison of the two
    heuristics in decade 7, the dispersion statistic and the count of
    the $j$ with $\Delta_k(j)=0$ were added after seeing data.
12. **Shape scans (§9.2).** The scans of $k=11,13$ for $(2,\pm1)$ and
    $k=62$ for $(5,\pm1)$ were specified in the second block before
    they were run. The other scans are in sample.
13. **Theorems (§9.3, §9.4).** Theorem 1 and Theorem 2 were proved
    after the data had been seen; the block has only the heuristic
    picture of shapes. Theorem 2 was first written for $b=\pm1$ and
    for fixed points only. The statement about increases, the maps
    $(3,\pm5)$ and $(3,\pm7)$, and the helper's count of increases
    with $(3p+b)/2$ composite were added afterwards.
14. **Run time.** A full run of an earlier command list took 651 s on
    a loaded machine. To shorten it the scans of the shapes
    $k=22,26,34,38,46$ of $(3,\pm1)$ were removed and the in-sample
    scans were cut at $j=5\cdot10^7$. The removed and shortened scans
    had found the fixed points 210 ($k=26$) and 270 ($k=46$), which
    the census has, and nothing beyond the census bound.

Two readings in the text were made after seeing the tables and are
marked there as not being tests: the two observations at the end of
§8 and the remark on $(2,\pm1)$, $k=9$, in §9.2.

## 12. Limits

- **Ranges.** Census: starts up to $10^7$ for 14 maps and up to
  $10^6$ for 12 maps (§7.1). Drift: every $n\le10^7$ (every fourth
  $n$ in decade 7 for 17 maps), every 32nd $n$ in decade 8, no decade
  8 for the five extra multipliers. Random models: starts up to
  $10^6$, 40 seeds. Window count: $n\le10^6$; near-return form to
  $10^8$. Shape scans: to the $j$ given in §9.2. The prime table ends
  at $1.6\cdot10^{10}$. Nothing is claimed outside these ranges
  except the statements marked proved.
- **External input.** The published results of §10.2. Lemma 1 and
  Proposition 1 rest on an inequality that I know from a search
  summary only. Theorem 2 rests on the two bounds of Dusart beyond
  $2^{29}$. Model B and the shape count rest on the Bateman–Horn
  conjecture and are heuristic.
- **Independent checking.** The Python checker has its own sieve
  (primes below $2^{29}$) and its own table of $R$ (to
  $7\,400\,000$). It recomputes $D_{a,b}(n)$ for $n\le30\,000$ for
  every map and both conventions ($990\,000$ values compared), the
  census for starts up to $2000$ (equal for 17 maps; for 9 maps
  Python's table is too small and what it resolves agrees), every
  cycle of the census that its tables reach (230 cycles with 1408
  points; 12 further cycles have a point beyond them and were not
  re-walked), the 15 fixed points of the shape scans, the prime sums
  $S_1$, $S_2$ at 217 grid points, and all the finite checks of §2,
  §9.3 and §9.4. The regression anchors of the tower
  note are asserted. The remaining full-size counts (basin sizes,
  transients, drift sums above Python's range, the random models,
  the window count, the scans) rest on the helper alone.
- **Proofs.** The proofs of Propositions 2 and 3, Theorem 1 and
  Theorem 2 were written and checked by me in this session and have
  had no second reader. Theorem 1 is not effective. Theorem 2 has
  finite parts that only the checker has verified.
- **Smallest unresolved cases.** Unresolved starts: $(2,+1)$ has 4,
  the least $4\,991\,062$; $(7,-1)$ has 1, $993\,058$; $(9,\pm1)$:
  least $6257$ and $41\,595$; $(11,\pm1)$: $188\,361$ and $67\,902$;
  $(13,\pm1)$: $2398$ and $55$; $(4,\pm1)$: $49\,868$ and $18\,933$;
  $(6,\pm1)$: the start $1$. For these maps the number of cycles is a
  lower bound, and an unresolved start is not known to diverge. For
  $3x\pm1$: whether there is a cycle of length at least 2 beyond the
  ones met by starts up to $10^7$; Theorem 1 says only that there are
  finitely many of each length. For $(2,\pm1)$: whether the shape
  $2p\pm1=13q$ has a fixed point near $n=4\cdot10^9$. The fourth
  decimal of $\kappa$.
- **Unexplained.** Why the fixed points of one shape come in groups
  of very different size for $b$ and $-b$ (six against none for
  $(2,\pm1)$, $k=9$) beyond what the count of zero crossings gives.
  Why the real maps $(3,b)$ have fewer small cycles than model S
  (§8); the models are not neutral there.
- **Not done.** No effective form of Theorem 1 or Corollary 1. No
  lower bound to match Proposition 2. No explicit version of Theorem 2
  for other multipliers; for $a=2$ and $a=5$ it would have to start
  above the late crossings ($4\cdot10^9$ and $6\cdot10^{42}$). No
  complete list of fixed points above the start bounds for $a\ne3$.
  No heuristic count of cycles of length at least 2. No decade 9. No
  claim that the lists of cycles are complete, and no statement about
  whether orbits of $D_{a,b}$, or Collatz orbits, are bounded.

**Results that would change the conclusions.**

- A fixed point $n>10^7$ of $D_{3,b}$ for $b\in\{\pm1,\pm5,\pm7\}$, or
  an $n>10^7$ with $D_{3,b}(n)\ge n$ and $(3P(n)+b)/2$ composite,
  would contradict Theorem 2; it would mean an error in the proof or
  a failure of one of the two quoted bounds.
- An integer pair violating $\pi(xy)\ge\pi(x)\pi(y)$ other than the
  two exceptions would reopen Lemma 1 and Proposition 1 beyond the
  checked ranges.
- A census to a larger bound in which $K$, $s_{\max}$, $H$ or the
  longest transient of both $3x+1$ and $3x-1$ fall outside the range
  of the comparison maps on the same side would change row 7.
- Residuals of model B that grow beyond the sampling error in decade
  9, or a mass gap that leaves $\pm0.001$, would show that its
  agreement in decades 6 to 8 is tuned (§11.3, item 4).
- A fixed point above $10^8$ of $(2,\pm1)$ or $(5,\pm1)$ with
  $q>\sqrt m$ and a shape not listed in §9.5, or an index difference
  for $2p\pm1=13q$ that does not change sign below $n=10^{10}$, would
  refute the shape picture of §9.2.
- With more seeds, a real value of $K$, $s_{\max}$ or $H$ for a map
  with $a\ge2$ outside the central 95% of the seeds in clearly more
  than 5% of the comparisons would change row 8. The count of cycles
  of $3x+1$ is the nearest case.

## 13. Reproduce

~~~
python3 experiments/index_derivative_family.py > /tmp/index_derivative_family_results.json
cmp /tmp/index_derivative_family_results.json experiments/index_derivative_family_results.json
~~~

Needs Python 3 with numpy and `g++` with C++17. The checker compiles
the helper with `g++ -O2 -std=c++17` into a temporary directory, runs
it once and removes the directory. It uses one core.

Run time: 7 min 46 s and 7 min 14 s in the two final runs (466 s and
434 s), on one core of a 4-core machine shared with two other jobs. An
earlier run under heavier load took 10 min 51 s. Peak memory: 1.23 GB
for the helper and 1.13 GB for the Python process, one after the
other. The two final runs gave byte-identical output, and the recorded
file is that output: it was produced by the checker and helper as
they stand in the working tree. All randomness comes from fixed seeds. Printed
floats are rounded to six significant digits; on another machine or
compiler the last digit of a sum of logarithms could differ.

The OEIS search of §10.1 is separate and prints to stderr:

~~~
python3 experiments/index_derivative_family.py --oeis /path/to/oeisdata
~~~

It took 20 s on the local copy.
