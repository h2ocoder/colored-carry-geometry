# Index ladders: where the prime lookup commutes with a fixed number of steps

17 December 2026 · read at commit `0ad3f3b` · [Census](../experiments/index_ladders.cpp)
· [Thresholds and analysis](../experiments/index_ladders.py)
· [Recorded output](../experiments/index_ladders_results.json)
· [The five-step square at 23](Drop-index-square.md) · [Question Q2](Research-questions-2026-12-16.md)

Write $P(n)$ for the $n$th prime, $P(1)=2$. For $c=\pm1$ let
$T_c(x)=x/2$ for even $x$ and $T_c(x)=(3x+c)/2$ for odd $x$, so
$T=T_{+1}$ is shortened Collatz. A **square** at $(n,j)$ is an index
$n\ge2$ and a step count $j\ge1$ with
$$
 T_c^{\,j}(P(n))=P(T_c^{\,j}(n)).
$$
Put $m=T_c^{\,j}(n)$. The square **lands on the link** $m\to P(m)$.
[The square at 23](Drop-index-square.md) is $(n,j)=(23,5)$ with $c=+1$,
landing on $20\to71$. A **ladder** for $(a,b)$ and $j$ is the set of
levels $k\ge0$ with $T_c^{\,j}(P^k(a))=P^k(b)$. A square at $(n,j)$ is
levels 0 and 1 of the ladder for $(n,m)$.

Two labels are used throughout.

- A square is **terminal** when $m$ lies on a cycle of $T_c$: $\{1,2\}$
  for $c=+1$, and the cycles through 1, 5 and 17 for $c=-1$.
- Let $a$ and $b$ count the odd inputs among the first $j$ along the
  orbits of $n$ and of $P(n)$, and put $\Delta=a-b$. A square is
  **balanced** when $\Delta=0$.

Only commutation with $T_c^{\,j}$ for a fixed $j$ is studied here. The
first-drop map does not enter.

## 1. Results

| # | Statement | Status |
|---|---|---|
| 1 | For $c=+1$, $T^5(P(n))=P(T^5(n))$ with $n\ge2$ holds exactly for $n=3,23,97$. For $c=-1$ no $n\ge2$ works. | Proved, using the external bounds (D) of §3.2 |
| 2 | For every $j\le21$ and both signs the squares are exactly those of §4. | Proved, using (D) |
| 3 | For every $j\le29$ and both signs the squares with $\Delta\le0$ are exactly those of §4. | Proved, using (D) |
| 4 | Lists of all squares with $j\le40$ and $n\le2\cdot10^8$ (one lookup), $n\le10^7$ (two lookups). No pair was skipped and none is unresolved. | Bounded census, using (D) only for lookups beyond the table |
| 5 | In that range exactly one ladder holds on three consecutive levels: $2554\to10$ under $T^{35}$. | Bounded census, $n\le10^7$ |
| 6 | Counts for thirteen translated lookups. The untranslated count is inside the range of the other twelve in every column. | Bounded census |

Q2 asked for a classification of the five-step identity. Row 1 answers
it. The value $n=3$ is terminal, and $n=97$ was not recorded in the
earlier notes.

## 2. The five-step identity

**Theorem 1.** Let $n\ge2$. Then $T^5(P(n))=P(T^5(n))$ if and only if
$n\in\{3,23,97\}$. For $T_{-1}$ the same identity has no solution $n\ge2$.

| $n$ | Orbit of $n$ | Orbit of $P(n)$ | Parity words | $a=b$ | Lands on |
|---:|---|---|---|---:|---|
| 3 | 3, 5, 8, 4, 2, 1 | 5, 8, 4, 2, 1, 2 | 11000, 10001 | 2 | $1\to2$, terminal |
| 23 | 23, 35, 53, 80, 40, 20 | 83, 125, 188, 94, 47, 71 | 11100, 11001 | 3 | $20\to71$ |
| 97 | 97, 146, 73, 110, 55, 83 | 509, 764, 382, 191, 287, 431 | 10101, 10011 | 3 | $83\to431$ |

In the form $32m=3^an+C$, $32P(m)=3^bP(n)+C'$ of Q2 the three rows read
$32=27+5$ and $64=45+19$; $640=621+19$ and $2272=2241+31$;
$2656=2619+37$ and $13792=13743+49$. All three are balanced.

The proof has two parts. Section 3 shows that no square with $j=5$
has $n\ge815\,865$, for either sign. The census checks every
$2\le n<815\,865$ with exact table lookups. For $j=5$ every lookup in
that range stays inside the table, so (D) is used only for
$n\ge815\,865$.

Three remarks on the list.

- The regression input 27 of Q2 satisfies $T^5(27)=71=T^5(83)$, but
  $P(27)=103$, $T^5(103)=263$ and $P(71)=353$. So 27 joins the orbit of
  83 and is not a square.
- $97=P(25)$ and $83=P(23)$. The square at 97 therefore lands on the
  **next link of the chain** $23\to83\to431$. It is levels 1 and 2 of
  the ladder for $(25,23)$. Level 0 fails by one, $T^5(25)=22$, and
  level 3 fails, $T^5(3637)=341\ne3001$.
- For $n=1$ and $c=+1$ the identity holds for every even $j$, because
  1 and $P(1)=2$ form the cycle. This is why $n\ge2$ is imposed.

## 3. Why large indices give no squares

### 3.1 Offsets

**Lemma.** Let $x\ge1$, $j\ge1$, and let the odd inputs among
$x,T_c(x),\dots,T_c^{\,j-1}(x)$ sit at positions $t_1<\dots<t_a$. Then
$$
 2^jT_c^{\,j}(x)=3^ax+c\,C,\qquad C=\sum_{i=1}^{a}3^{a-i}2^{t_i},
 \qquad 0\le C\le 2^{j-a}(3^a-2^a).
$$
The identity is an induction on $j$. The bound uses $t_i\le j-1-(a-i)$.
With
$$
 \rho_a=\frac{3^a}{2^j},\qquad \kappa_a=2^{j-a}\Bigl(1-\bigl(\tfrac23\bigr)^a\Bigr),
 \qquad \kappa=\kappa_1=\frac{2^{j-1}}3,
$$
this gives $\rho_a(x-\kappa_a)\le T_c^{\,j}(x)\le\rho_a(x+\kappa_a)$ for
both signs, and $\kappa_a$ decreases in $a$.

### 3.2 The external input

Write $F(k)=P(k)/k$ and
$u(k)=\ln k+\ln\ln k-1+(\ln\ln k-2)/\ln k$.

**(D)** For $k\ge688\,383$,
$$
 u(k)-\frac{0.1}{\ln k}\le F(k)\le u(k).
$$
These are
[Dusart's bounds as recorded by Axler, (1.10)–(1.11)](https://cs.uwaterloo.ca/journals/JIS/VOL22/Axler/axler17.pdf#page=3),
already used in [the successor-step note](Successor-steps.md). They are
**an external input and are not re-derived here**. The census program
tests (D) on every index of its table, $688\,383\le k\le203\,280\,221$,
and finds no violation. On that range $(F(k)-u(k))\ln k$ lies between
$-0.0733$ and $-0.00005$. The last index with $F(k)>u(k)$ is
$688\,382$, so the stated range is sharp for the upper bound.

Three elementary consequences are used.

- **(E1)** $F(k)\ge e_1(k):=\ln k+\ln\ln k-1$ for $k\ge2$.
- **(E2)** $F(k)\le e_2(k):=\ln k+\ln\ln k$ for $k\ge6$.
- **(U)** $u(y)-u(x)\ge\ln(y/x)$ for $y\ge x>1$.

(E1) and (E2) are checked by the program on the whole table. Beyond the
table they follow from (D), since $\ln\ln k\ge2.1$ and
$(\ln\ln k-2)/\ln k\le1$ there. (U) holds because $u=U(\ln k)$ with
$U'(v)=1+(v+3-\ln v)/v^2\ge1$. Also $F(k)\le2.2$ for $k\le5$.

### 3.3 The size relation

Let $(n,j)$ be a square, $p=P(n)$, $m=T_c^{\,j}(n)$. Then $b\ge1$
because $p$ is odd. Dividing the two instances of the Lemma,
$$
 \frac{F(m)}{F(n)}=3^{\,b-a}\Lambda,\qquad
 \Lambda=\frac{1+cC'/(3^bp)}{1+cC/(3^an)},\qquad
 1-\tau\le\Lambda\le\frac1{1-\tau},\quad \tau=\frac\kappa n<1.
$$
When $a=b$ the same holds with $\tau=\kappa_a/n$.

### 3.4 Three cases

Fix $N\ge688\,383$ with $N>\kappa$ and put $\tau_0=\kappa/N$. Suppose a
square has $n\ge N$. Each case below ends in a finite list of
inequalities **at** $N$. Each list is arranged so that it then holds
for every $n\ge N$.

**Case I, $b>a$.** Here $F(m)\ge3(1-\tau_0)F(n)\ge3(1-\tau_0)e_1(n)$
and $m\le Mn$ with $M=(3/2)^j(1+\tau_0)$. If $m\le5$ this contradicts
$3(1-\tau_0)e_1(N)>2.2$. If $m\ge6$, (E2) and
$\ln\ln(Mn)\le\ln\ln n+\ln M/\ln n$ give a contradiction as soon as
$$
 2-3\tau_0>0,\qquad
 (2-3\tau_0)(\ln N+\ln\ln N)-3(1-\tau_0)-\ln M\Bigl(1+\frac1{\ln N}\Bigr)>0 .
$$

**Case II, $b<a$.** Then $a\ge2$, $F(m)\le\sigma F(n)$ with
$\sigma=1/(3(1-\tau_0))$, and $m\ge\rho_a(n-\kappa_a)$. Put
$\mu_a=\rho_a(N-\kappa_a)$. By (E1) and (E2) there is a contradiction when
$$
 \mu_a\ge2,\qquad \sigma\Bigl(1+\frac1{\ln N}\Bigr)\le1,\qquad
 e_1(\mu_a)-\sigma\,e_2(N)>0 .
$$
The middle condition makes $e_1(\rho_a(n-\kappa_a))-\sigma e_2(n)$
nondecreasing in $n$.

**Case III, $a=b\ge1$.** Write $\rho=\rho_a\ne1$ and $t=\kappa_a/N$.

- $\rho<1$, test (A): $\rho(1+t)\le1$,
  $-\ln\rho>1+t(1+\ln N+\ln\ln N)$ and $(1-t)e_1(N)>2.2$. From (E1),
  (E2) and $m\le\rho(1+\kappa_a/n)n$ a square needs
  $-\ln\rho\le1+(\kappa_a/n)(\ln n+\ln\ln n)$, or $m\le5$.
- $\rho<1$, test (B): $\rho(N-\kappa_a)\ge688\,383$ and
  $-\ln\rho>0.1/\ln N+t(1+u(N))$. Now (D) applies to both $m$ and $n$.
  With (U) a square needs
  $-\ln\rho\le0.1/\ln n+(\kappa_a/n)(1+u(n))$.
- $\rho>1$: $\ln\rho>0.1/\ln N+\dfrac{\kappa_a}{N-\kappa_a}(1+u(N))$.
  With (D) at $n$ and at $m\ge n$, and (U), a square needs the reverse
  inequality at $n$.

One of (A), (B) must pass when $\rho<1$. In each sub-case the right
side decreases in $n$.

### 3.5 Thresholds

The analysis script evaluates these conditions with 40-digit decimals
and a margin $10^{-12}$, and finds by bisection a value $N_j$ at which
every condition holds while some condition fails at $N_j-1$.

**Conclusion of §3.** Given (D), for both signs there is no square
$(n,j)$ with $n\ge N_j$.

| $j$ | $N_j$ | $j$ | $N_j$ | $j$ | $N_j$ |
|---:|---:|---:|---:|---:|---:|
| 1 | 688 383 | 8 | 725 218 | 15 | 1 146 074 |
| 2 | 917 845 | 9 | 1 450 435 | 16 | 1 040 007 |
| 3 | 1 835 690 | 10 | 966 962 | 17 | 2 745 535 |
| 4 | 1 223 795 | 11 | 688 383 | 18 | 7 283 013 |
| 5 | 815 865 | 12 | 1 289 293 | 19 | 19 403 611 |
| 6 | 1 631 729 | 13 | 859 539 | 20 | 51 896 811 |
| 7 | 1 087 822 | 14 | 1 719 078 | 21 | 139 282 662 |

For $j\le15$ the threshold is set by the range of (D): either
$N\ge688\,383$ itself ($j=1,11$), or test (B), which needs
$\rho(N-\kappa_a)\ge688\,383$ for the class with $\rho$ just below 1.
For $j\ge16$ it is set by Case II with $a=2$, and it grows by a factor
of about 2.7 per step: $N_{22}=374\,955\,382$,
$N_{29}=408\,280\,203\,973$, $N_{40}\approx2.7\cdot10^{16}$.

**The numbers for $j=5$ at $N_5=815\,865$.** Here $\kappa=16/3$ and
$\tau_0=6.5\cdot10^{-6}$.

| Case | Class | Check |
|---|---|---|
| I | $b>a$ | $M=7.594$; the displayed quantity is $27.27>0$; $3(1-\tau_0)e_1(N)=45.67>2.2$ |
| II | $a=2,\dots,5$ | $\sigma(1+1/\ln N)=0.358\le1$; $\mu_2=229\,460.8$; $e_1(\mu_a)-\sigma e_2(N)\ge8.44$ |
| III (A) | $a=1$, $\rho=3/32$ | $-\ln\rho=2.367>1.0002$; $(1-t)e_1(N)=15.22>2.2$ |
| III (A) | $a=2$, $\rho=9/32$ | $-\ln\rho=1.269>1.0001$; $(1-t)e_1(N)=15.22>2.2$ |
| III (B) | $a=3$, $\rho=27/32$ | $\rho(N-\kappa_3)=688\,383.72\ge688\,383$; $-\ln\rho=0.1699>0.0075$ |
| III | $a=4$, $\rho=81/32$ | $\ln\rho=0.929>0.0074$ |
| III | $a=5$, $\rho=243/32$ | $\ln\rho=2.027>0.0074$ |

The class $a=b=3$ is the one that contains 23 and 97. It fixes $N_5$:
$\tfrac{27}{32}(N-\tfrac{76}{27})\ge688\,383$ exactly when $N\ge815\,865$.

## 4. Complete lists

**Theorem 2.** Assume (D). For $j\le21$ and each sign, the squares
$(n,j)$ with $n\ge2$ are exactly the ones below.

**Theorem 3.** Assume (D). For $j\le29$ and each sign, the nonterminal
squares with $\Delta\le0$ are exactly the balanced squares of §6.2
with $j\le29$: eight for $c=+1$ and six for $c=-1$. None has
$\Delta<0$. The terminal squares with $\Delta\le0$ and $j\le29$ are
164 squares from 33 sources for $c=+1$, the largest source being 1604,
and the two squares $(2,2)$, $(50,3)$ for $c=-1$. They are listed in
the recorded output.

Both follow from §3 and the census of §5, which covers every
$n\le2\cdot10^8\ge N_{21}-1$. For Theorem 3, Cases I and III hold at
$N=2\cdot10^8+1$ for every $j\le29$.

**Nonterminal squares, $c=+1$, $j\le21$** (36 squares; none for
$j=1,2,4,6,9,11,12$).

| $j$ | $n\to m$ | $\Delta$ |
|---:|---|---:|
| 3 | $107\to121$ | 0 |
| 5 | $23\to20$, $97\to83$ | 0 |
| 7 | $29\to20$, $37\to26$ | 0 |
| 8 | $123\to118$ | 0 |
| 10 | $25\to20$ | 0 |
| 13 | $753\to8$ | 1 |
| 14 | $326\to5$, $331\to5$, $1988\to10$ | 1 |
| 15 | $597\to5$ | 1 |
| 16 | $408\to5$, $2573\to10$, $2768\to11$ | 1 |
| 17 | $1236\to8$, $1251\to8$, $12363\to23$ | 1 |
| 18 | $528\to5$, $866\to8$, $868\to8$, $28000\to26$ | 1 |
| 19 | $540\to7$, $1588\to8$, $3318\to14$, $14000\to20$ | 1 |
| 20 | $693\to5$, $5922\to13$, $5926\to13$ | 1 |
| 21 | $474\to5$, $476\to5$, $2961\to10$, $5069\to16$, $20195\to22$, $20202\to22$, $107402\to38$ | 1 |

**Terminal squares, $c=+1$, $j\le21$.** All land on $1\to2$. Once
$T^j(n)=1$ and $T^j(P(n))=2$ the same holds at $j+2,j+4,\dots$. The
sources, with the first $j$ in brackets, are 3 (5), 6 (6), 16 (8),
4 (10), 8, 30, 42 (13), 186 (14), 36, 53 (15), 35, 74, 1704 (16),
19, 45, 288 (18), 32, 67, 212, 227 (19), 24, 416, 995, 1070 (20),
17, 40, 262 (21).

**Nonterminal squares, $c=-1$, $j\le21$** (23 squares).

| $j$ | $n\to m$ | $\Delta$ |
|---:|---|---:|
| 1 | $3\to4$ | 0 |
| 3 | $109\to122$, $226\to253$ | 0 |
| 11 | $105\to4$ | 1 |
| 12 | $2220\to14$ | 1 |
| 13 | $141\to4$ | 1 |
| 14 | $95\to4$, $12138\to20$ | 1 |
| 15 | $2008\to14$ | 1 |
| 16 | $127\to4$ | 1 |
| 18 | $170\to4$, $340\to8$, $1355\to11$, $1356\to11$, $5875\to16$ | 1 |
| 19 | $4048\to16$ | 1 |
| 19 | $4885\to4948$, $5013\to5077$, $11378\to11527$ | 0 |
| 20 | $46582\to32$ | 1 |
| 21 | $451\to4$, $5213\to16$, $25299\to26$ | 1 |

**Terminal squares, $c=-1$, $j\le21$** (28 squares, no recurrence).
$j=2$: $2\to1$. $j=3$: $50\to55$. $j=10$: $22\to1$. $j=11$: $16\to1$.
$j=12$: $156\to1$. $j=13$: $75\to5$, $107\to7$, $187\to5$.
$j=14$: $205\to1$. $j=15$: $56\to7$, $542\to10$. $j=16$: $103\to1$.
$j=17$: $70\to7$. $j=18$: $36\to5$, $51\to7$, $52\to7$, $126\to7$.
$j=19$: $26\to5$, $38\to7$, $94\to7$, $232\to1$, $575\to7$.
$j=20$: $30\to1$, $424\to1$, $49128\to34$, $49136\to34$.
$j=21$: $307\to1$, $5808\to17$.

The square $50\to55$ under $T_{-1}^3$ is balanced, and 55 lies on the
cycle through 17. By the definition above it is terminal.

## 5. Census to $j=40$

The program sieves all 203 280 221 primes below $2^{32}$ and treats
every pair $(n,j)$ with $j\le40$. Each pair ends in exactly one class.

- **Hit.** Equality confirmed by exact lookups.
- **Rejected inside the table.** Exact lookup.
- **Rejected beyond the table.** When $T^j(n)$ exceeds the number of
  tabulated primes, the target $P(T^j(n))$ exceeds the largest
  tabulated prime $4\,294\,967\,291$. The pair is rejected if
  $T^j(P(n))$ is at most that prime (elementary), or lies outside the
  window given by (D) (external input), or is composite (deterministic
  Miller–Rabin).
- **Unresolved.** Listed individually. There are none.

| Run | Pairs | Beyond table: too small | Beyond table: outside (D) | Unresolved | Squares | Terminal | Nonterminal |
|---|---:|---:|---:|---:|---:|---:|---:|
| $c=+1$, one lookup, $n\le2\cdot10^8$ | 7 999 999 960 | 455 293 338 | 148 431 044 | 0 | 4692 | 2260 | 2432 |
| $c=-1$, one lookup, $n\le2\cdot10^8$ | 7 999 999 960 | 455 439 179 | 148 429 393 | 0 | 2927 | 1291 | 1636 |
| $c=+1$, two lookups, $n\le10^7$ | 399 999 960 | 10 725 692 | 2 836 697 | 0 | 343 | 178 | 165 |
| $c=-1$, two lookups, $n\le10^7$ | 399 999 960 | 10 756 485 | 2 838 082 | 0 | 296 | 176 | 120 |

No pair reached the compositeness test. An independent Python census
with its own sieve reproduces every hit with $n\le30\,000$, $j\le40$
(2218 for $c=+1$, 633 for $c=-1$).

For $j\ge22$ the lists are **bounded statements only**: they hold for
$n\le2\cdot10^8$.

## 6. Structure

### 6.1 Three classes

| | $c=+1$ | $c=-1$ |
|---|---:|---:|
| Terminal squares | 2260 from 709 sources, all on $1\to2$ | 1291 from 1291 sources: 438 on 1, 429 on the cycle of 5, 424 on the cycle of 17 |
| Balanced, $\Delta=0$ | 10 | 6 |
| $\Delta=1$ | 2373, $13\le j\le40$, $210\le n\le193\,144\,480$, $4\le m\le443$ | 1559, $11\le j\le40$, $95\le n\le170\,460\,788$, $4\le m\le439$ |
| $\Delta=2$ | 49, $31\le j\le40$, $m\in\{4,5,7\}$ | 71, $33\le j\le40$, $m=4$ |
| $\Delta<0$, nonterminal | 0 | 0 |

By §3.3 a square has $F(n)=3^{\Delta}F(m)/\Lambda$. For $c=+1$ the
observed ratio $F(n)/(3^\Delta F(m))$ lies in $[1.0038,1.0930]$ for
$\Delta=0$, in $[0.9448,1.2218]$ for $\Delta=1$ and in
$[0.9451,1.2147]$ for $\Delta=2$. So a square with $\Delta\ge1$ pairs
a large index with a small one whose prime ratio is about
$3^{-\Delta}$ times as large. For $c=-1$ the range for $\Delta=1$ is
wider, $[0.9316,2.0353]$. The 16 squares above 1.3 all land on $m=4$,
where $2^{j-1}/3$ is not small against $n$.

[The earlier note](Drop-index-square.md) showed that a large square
with $j\le\beta\log_2n$, $\beta<1$, must have $\Delta\ge1$, and made no
assertion of existence. The census finds squares with $\Delta\ge1$ up
to $n\approx1.9\cdot10^8$, but **every one has $j>\log_2n$**. The least
value of $j/\log_2n$ is 1.13 for $c=+1$ and 1.03 for $c=-1$, and the
orbit of $n$ has at least four odd inputs for $c=+1$ and three for
$c=-1$. So none lies in the range of that statement. The open classes
of §9 do.

The number of $\Delta=1$ squares grows with $j$. For $c=+1$ the counts
for $j=13,\dots,21$ are 1, 3, 1, 3, 3, 4, 4, 3, 7, and for
$j=36,\dots,40$ they are 212, 227, 290, 449, 383.

### 6.2 Balanced squares

These are all balanced squares with $m\ne1$, $j\le40$, $n\le2\cdot10^8$.
By Theorem 3 the rows with $j\le29$ are complete over all $n$.

| Sign | $j$ | $n$ | $m$ | $P(n)$ | $P(m)$ | $a=b$ | $3^a/2^j$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| $+1$ | 3 | 107 | 121 | 587 | 661 | 2 | 1.125 |
| $+1$ | 5 | 23 | 20 | 83 | 71 | 3 | 0.844 |
| $+1$ | 5 | 97 | 83 | 509 | 431 | 3 | 0.844 |
| $+1$ | 7 | 29 | 20 | 109 | 71 | 4 | 0.633 |
| $+1$ | 7 | 37 | 26 | 157 | 101 | 4 | 0.633 |
| $+1$ | 8 | 123 | 118 | 677 | 647 | 5 | 0.949 |
| $+1$ | 10 | 25 | 20 | 97 | 71 | 6 | 0.712 |
| $+1$ | 29 | 501 | 377 | 3581 | 2591 | 18 | 0.722 |
| $+1$ | 34 | 581 | 377 | 4241 | 2591 | 21 | 0.609 |
| $+1$ | 34 | 582 | 377 | 4243 | 2591 | 21 | 0.609 |
| $-1$ | 1 | 3 | 4 | 5 | 7 | 1 | 1.5 |
| $-1$ | 3 | 50 | 55 | 229 | 257 | 2 | 1.125 |
| $-1$ | 3 | 109 | 122 | 599 | 673 | 2 | 1.125 |
| $-1$ | 3 | 226 | 253 | 1429 | 1607 | 2 | 1.125 |
| $-1$ | 19 | 4885 | 4948 | 47381 | 48023 | 12 | 1.014 |
| $-1$ | 19 | 5013 | 5077 | 48761 | 49411 | 12 | 1.014 |
| $-1$ | 19 | 11378 | 11527 | 120889 | 122533 | 12 | 1.014 |

The largest balanced source is 582 for $c=+1$ and 11378 for $c=-1$.
The three squares with $j=19$ use $3^{12}/2^{19}=1.0136$.

Of the nine odd balanced sources for $c=+1$, eight have
$n\equiv P(n)\pmod 4$; the exception is 123. All five prime sources
23, 29, 37, 97, 107 do. For $c=-1$ two of four odd sources do, and
neither prime source 3, 109.

### 6.3 Links with several sources

Two links receive more than one balanced square, both for $c=+1$.
"Shared" counts the final steps on which two orbits coincide.

| Link | Sources $(n,j)$ | Index orbits shared | Prime-side orbits shared |
|---|---|---:|---:|
| $20\to71$ | $(23,5)$, $(25,10)$ | 0 | 5 |
| $20\to71$ | $(23,5)$, $(29,7)$ | 0 | 1 |
| $20\to71$ | $(25,10)$, $(29,7)$ | 7 | 1 |
| $377\to2591$ | $(501,29)$, $(581,34)$ | 24 | 26 |
| $377\to2591$ | $(501,29)$, $(582,34)$ | 24 | 29 |
| $377\to2591$ | $(581,34)$, $(582,34)$ | 29 | 26 |

**The link $377\to2591$ is explained by orbit merging.** The three
squares share their last 24 steps on both sides: $T^5(501)=T^{10}(581)
=T^{10}(582)=47$, and the three prime-side orbits have all reached
$3023=T^5(3581)$ by then. In particular $T^5(4243)=3581=P(501)$. So
this is one event entered from three sources. $P(581)=4241$ and
$P(582)=4243$ are twin primes.

**The link $20\to71$ is only half explained.** Each pair agrees fully
on one side and on at most one step of the other.

- $T^3(25)=29$, so the index orbit of 25 runs through 29. But
  $T^3(97)=110\ne109$. The prime sides 97 and 109 meet only at 47, one
  step before 71.
- $T^5(97)=83$, so the prime side of 25 runs through the prime side of
  23. But $T^5(25)=22\ne23$. The index sides meet only at 20.

The same equation $T^5(97)=83$ is the index side of the square at 97
and the prime-side bridge between the squares at 25 and 23.

Counting all nonterminal squares, the busiest links for $c=+1$ are
$20\to71$ (143 squares, 21 values of $j$, $\Delta=1$ sources from
11 054 to 49 109), $26\to101$ (132), $107\to587$ (62), $28\to107$ (59),
$10\to29$ (53) and $92\to479$ (51). For $c=-1$ they are $4\to7$ (94),
$358\to2411$ (51) and $59\to277$ (50). There are 172 landing links for
$c=+1$ and 171 for $c=-1$. For $c=+1$ every $m$ from 4 to 50 that is
not a multiple of 3 is a landing index.

For the 143 squares on $20\to71$, the pair (index value, prime-side
value) takes 4 distinct values one step before landing, 27 five steps
before and 77 ten steps before. So shared final segments account for
about half of that count at depth ten. The rest are separate arrivals
inside the window of $n$ fixed by §6.1.

### 6.4 Chains

If $(n,t)$ is a square landing on $v$ and $(v,j-t)$ is a square, then
$(n,j)$ is a square. For $c=+1$ this accounts for 59 nonterminal
squares. Every one passes through a balanced source: 23 (7 squares),
29 (9), 37 (15), 107 (28). The first is $12363\to23$ in 17 steps
followed by $23\to20$ in 5. For $c=-1$ there are 13, through 109 (11)
and 226 (2). No square in range is a composition of two $\Delta=1$
squares.

A square can also land on the **next link** of a balanced source's
chain, as 97 does. For $c=+1$ there are 46 squares landing on
$P(n')\to P(P(n'))$ with $n'$ a balanced source. One is balanced, the
square at 97. The other 45 have $\Delta=1$ and $28\le j\le40$: 17 land
on $83=P(23)$, 23 on $109=P(29)$ and 5 on $157=P(37)$. For $c=-1$
there are none.

Among nonterminal squares, 48 for $c=+1$ and 26 for $c=-1$ have $n$
and $m$ both prime. For these the level below can be tested. It holds
once, in §6.5. For $97\to83$ it fails by one.

### 6.5 One ladder on three levels

~~~mermaid
flowchart LR
    a["2554"] -->|35 steps| b["10"]
    a -->|prime lookup| c["22871"]
    c -->|35 steps| d["29"]
    b -->|prime lookup| d
    c -->|prime lookup| e["260461"]
    e -->|35 steps| f["109"]
    d -->|prime lookup| f
~~~

For $c=+1$,
$$
 T^{35}(2554)=10,\qquad T^{35}(22871)=29,\qquad T^{35}(260461)=109,
$$
with $22871=P(2554)$, $260461=P(22871)$, $29=P(10)$, $109=P(29)$. The
odd counts are 17, 16, 15, so both squares have $\Delta=1$. Level 3
fails: $P(260461)=3\,656\,251$ and $T^{35}(3\,656\,251)=13\,742\ne599$.

A ladder holds on levels $k,k+1,k+2$ exactly when $(P^k(a),j)$ is a
square for one lookup and for two. Comparing the two censuses, **this
is the only such pair with $n\le10^7$ and $j\le40$**, for either sign.
Squares with $10^7<n\le2\cdot10^8$ were not tested one level up.

The three orbits pass through earlier examples. The orbit of 2554 ends
$23,35,53,80,40,20,10$, the whole index side of the square at 23. The
orbit of 22871 contains $509,764,382,191,287,431$, the whole prime side
of the square at 97, and ends at 29. The landing link $29\to109$ is
the source link of the balanced square $(29,7)$. No mechanism is
claimed for this.

### 6.6 The proportional-landing pairs

[The factor-replacement note](Drop-factor-pairs.md) finds that
$29\to109$ and $23\to83$ are the first two prime-index pairs $r\to P(r)$
admitting a proportional first drop, at 52 and 55 operations. Both 23
and 29 are balanced sources landing on $20\to71$.

[The triangle note](Drop-factor-triangle.md) lists the least duration
$h$ for 17 primes. Five of them are balanced sources.

| Source | 23 | 29 | 37 | 97 | 107 |
|---|---:|---:|---:|---:|---:|
| $h$ | 55 | 52 | 65 | 138 | 83 |
| Rank among the 17 values | 2 | 1 | 5 | 17 | 10 |

The two shortest durations are square sources, but the other three
sources are spread over the table and 97 has the longest duration.
The next shortest, 19 and 11, are not sources of any nonterminal
square. The proportional drops use ten-digit cofactors and 52 to 55
operations; the squares use five and seven shortened steps on the bare
indices. **The census gives no evidence of a link beyond the shared
labels 23 and 29.** A test designed in advance on more primes would be
needed to say more.

## 7. Two lookups

For $T_c^{\,j}(P(P(n)))=P(P(T_c^{\,j}(n)))$ with $n\le10^7$, $j\le40$:

| | Squares | Terminal | $\Delta=0$ | $\Delta=1$ | $\Delta=2$ | $\Delta=3$ | $\Delta=4$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| $c=+1$ | 343 | 178 | 1 | 34 | 98 | 32 | 0 |
| $c=-1$ | 296 | 176 | 0 | 45 | 44 | 24 | 7 |

The only balanced one is $T^2(6)=5$, $T^2(41)=31$. The nonterminal ones
with $j\le20$ are, as $(n,j)\to m$: for $c=+1$, $(6,2)\to5$,
$(28,9)\to5$, $(23083,16)\to257$, $(6196,17)\to107$, $(1122,19)\to44$,
$(172,20)\to4$; for $c=-1$, $(8251,9)\to145$, $(731,16)\to8$,
$(4814680,18)\to4462$. No theorem is proved for two lookups.

## 8. Translated lookups

As a control, replace the lookup by a translated one and count
$$
 T_c^{\,j}(P(n+d))=P(T_c^{\,j}(n)+d),\qquad n\le10^7,\ j\le40 .
$$
"Nonterminal" keeps its meaning, $T_c^{\,j}(n)$ off the cycles, and
$a,b$ count odd inputs from $n$ and $P(n+d)$. For $d<0$ the pairs with
$T_c^{\,j}(n)+d<1$ are undefined; they are counted in the recorded
output.

| $d$ | $c=+1$ nonterminal | balanced | balanced, $j\le12$ | nonterminal, $j\le20$ | $c=-1$ nonterminal | balanced | balanced, $j\le12$ | nonterminal, $j\le20$ |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $-6$ | 1395 | 3 | 3 | 25 | 1100 | 7 | 4 | 20 |
| $-5$ | 1634 | 2 | 2 | 25 | 1047 | 3 | 1 | 23 |
| $-4$ | 1821 | 3 | 3 | 21 | 1182 | 5 | 2 | 17 |
| $-3$ | 2137 | 7 | 4 | 35 | 1154 | 3 | 1 | 8 |
| $-2$ | 1767 | 6 | 5 | 32 | 979 | 4 | 2 | 11 |
| $-1$ | 1656 | 9 | 8 | 35 | 1284 | 3 | 3 | 17 |
| **0** | **1857** | **10** | **7** | **29** | **1112** | **6** | **3** | **20** |
| $+1$ | 1861 | 12 | 9 | 28 | 1134 | 4 | 3 | 15 |
| $+2$ | 2154 | 20 | 18 | 24 | 1372 | 4 | 2 | 10 |
| $+3$ | 2446 | 21 | 15 | 22 | 1391 | 13 | 11 | 14 |
| $+4$ | 2288 | 21 | 15 | 22 | 1582 | 11 | 6 | 9 |
| $+5$ | 1858 | 24 | 14 | 17 | 1406 | 32 | 8 | 11 |
| $+6$ | 1844 | 62 | 16 | 35 | 1355 | 26 | 5 | 9 |

These are counts only. In all eight columns the $d=0$ entry lies
between the least and greatest of the other twelve. The $\Delta$
profile differs with the sign of $d$: for $d>0$ only $\Delta\in\{0,1\}$
occurs, while for $d<0$ values up to 5 occur. There the ratio
$P(m+d)/m$ can be much smaller, for example $2/7$ at $d=-6$, $m=7$.

## 9. What is proved, what is counted, what is open

| Kind | Content |
|---|---|
| Elementary | The Lemma, the size relation, the three cases, (U), exact table lookups, rejections because the value is too small |
| External input | (D) for $k>203\,280\,221$. Used for $n\ge N_j$ and for census lookups beyond the table |
| Verified numerically | (D) for $688\,383\le k\le203\,280\,221$; (E1) for $2\le k$ and (E2) for $6\le k$ on the table |
| Proved given (D) | Theorems 1, 2, 3 |
| Bounded census | Everything for $j\ge22$ except Theorem 3; all of §6.3–§8; the three-level ladder count |

**Smallest unresolved case.** $j=22$, either sign, indices
$2\cdot10^8<n<374\,955\,382$ whose first 22 inputs include exactly two
odd ones. Then $b=1$, so $2^{22}$ divides $3P(n)+c$. Every other class
with $j=22$ is excluded at $n>2\cdot10^8$. Settling it needs exact
values of $P(n)$ on that range, that is, primes up to about
$8.2\cdot10^9$. **No inequality is missing**; the table is too short.

For larger $j$ the classes not excluded at $n=2\cdot10^8+1$ are all in
Case II.

| $j$ | 22 | 23 | 24 | 25 | 26 | 27 | 28 | 29 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Open classes $a$ | 2 | 2–3 | 2–3 | 2–4 | 2–5 | 2–6 | 2–7 | 2–11 |

For $j=30$ Case I and Case III with $a=1$ also fail at that $n$, and
for $j\ge31$ the argument has not started because $2^{j-1}/3>2\cdot10^8$.
Case II cannot be removed by a sharper prime estimate alone: squares
with $\Delta=1$ exist at $n\approx1.9\cdot10^8$, and the size relation
is satisfied near every $n$ with $F(n)\approx3F(m)$. A complete list
for a larger $j$ needs exact prime indices up to $N_j$, or an
arithmetic argument for words with few odd inputs.

**Results that would change the conclusions.**

- A violation of (D) at some $k>203\,280\,221$ would remove Theorems
  1–3 as stated.
- A square with $22\le j\le40$ and $2\cdot10^8<n<N_j$ would extend the
  lists of §5. A balanced one requires $j\ge30$.
- A second ladder on three levels, or any on four, would change the
  reading of §6.5 as an isolated event.

## 10. Reproduce

~~~
g++ -O2 -std=c++17 -o /tmp/index_ladders experiments/index_ladders.cpp
/tmp/index_ladders > /tmp/index_ladders_census.json
python3 experiments/index_ladders.py /tmp/index_ladders_census.json > /tmp/index_ladders_results.json
cmp /tmp/index_ladders_results.json experiments/index_ladders_results.json
~~~

The census takes about seven minutes on one thread and 0.9 GB. The
analysis takes about fifteen seconds and asserts the bound checks, the
absence of unresolved pairs, the thresholds, the list $\{3,23,97\}$,
the Q2 inputs 23, 20, 27 and both ladders. Two census runs gave
byte-identical output.
