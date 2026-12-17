# Derivative orbits against real orbits: coupling, the shadow, and where the earlier structures sit

17 December 2026 · read at commit `e7616ee`
· [Checker](../experiments/index_derivative_orbits.py)
· [Census helper](../experiments/index_derivative_orbits.cpp)
· [Recorded output](../experiments/index_derivative_orbits_results.json)
· [Index-derivative tower](Index-derivative-tower.md) · [Index ladders](Index-ladders.md)
· [Index-translation null](Index-translation-null.md) · [Sign mirror](Sign-mirror.md)
· [The five-step square at 23](Drop-index-square.md)

Write $P(n)$ for the $n$th prime, $P(1)=2$, and $\pi(p)$ for the index
of a prime $p$. For $c=\pm1$ let $T_c(x)=x/2$ for even $x$ and
$T_c(x)=(3x+c)/2$ for odd $x$, and for odd $x$ let $U_c(x)$ be the odd
part of $3x+c$, so $U_c(x)=(3x+c)/2^{v}$ with $v=v_2(3x+c)$. Let
$R(n)=\prod_{p^e\|n}\pi(p)^e$; it is completely multiplicative with
$R(2)=1$, $R(3)=2$ and $R(P(n))=n$. The **derivative** of $T_c$ is
$DT_c=R\circ T_c\circ P$, so $DT_c(1)=1$ and, because $R(2)=1$,
$$
 DT_c(n)=R(3P(n)+c)=R(U_c(P(n)))\qquad(n\ge2).
$$

Fix $n\ge2$ and $p=P(n)$. This note compares two sequences:

- the **derivative orbit** $a_k=DT_c^{\,k}(n)$;
- the **shadow of the real orbit** $b_k=R(U_c^{\,k}(p))$.

Both start at $a_0=b_0=n$. Further terms used throughout:

- The **coupling length** $\lambda_c(n)$ is the largest $k\ge0$ such
  that $U_c^{\,i}(p)$ is prime for all $0\le i\le k$, and $\infty$ if
  all are prime. The **$T$-coupling length** $\ell_c(n)$ is the largest
  $k$ such that $T_c^{\,i}(p)$ is prime for all $0\le i\le k$. A
  $T$-step between odd primes is a $U$-step with $v=1$, so
  $\ell_c\le\lambda_c$.
- The **index deficit** is $\gamma(x)=\ln(x/R(x))=\sum_{q^e\|x}e\,w(q)$
  with $w(q)=\ln(q/\pi(q))>0$. (The checker calls it `g`; the letter
  $g$ means something else in the [tower note](Index-derivative-tower.md).)
- The **shadow ratio** of an odd $x$ is $\rho(x)=R(3x+c)/(2R(x))$.
- A step $z\to DT_c(z)$ is **coupled** when $U_c(P(z))$ is prime and
  **soft** when it is composite.
- $\Omega(x)$ is the number of prime factors of $x$ with multiplicity.

Each statement is marked **proved**, **census** (true in a stated range
only) or **heuristic**. Nothing here is claimed to be new; I did not
search the literature. No statement concerns whether Collatz orbits
terminate. The tests were specified in a block written before any of
them was computed; §9 lists that block's tests and every change made
after results had been seen.

## 1. Results

| # | Statement | Status |
|---|---|---|
| 1 | $a_k=b_k$ for all $k\le\lambda_c(n)+1$, and $a_k=\pi(U_c^{\,k}(P(n)))$ for $k\le\lambda_c(n)$. Whenever the real orbit sits on a prime, its shadow moves by one step of $DT_c$. In prime coordinates the derivative orbit is "one real odd step, then replace the value $y$ by the prime $P(R(y))$". | Proved |
| 2 | $\ell_c(n)\le v_2(P(n)+c)-1$. Up to $n=10^8$ the longest $T$-chains have 7 steps ($c=+1$, from $P(2\,667\,203)$) and 6 steps ($c=-1$); the longest finite $U$-chains have 14 and 12 steps and both end at 1. | Proved; census |
| 3 | The counts of chains agree with the Bateman–Horn prediction: at $10^8$ the ratio is 0.9999 and 0.9997 for one $T$-step, every length up to 7 is within 1.1 standard deviations, and the ratios for one and two $U$-steps lie between 0.9994 and 0.9999. | Census against a heuristic |
| 4 | After the forced agreement the two sequences are not related beyond chance. Agreement at the first free step, the real orbit passing through the prime the derivative orbit jumps to, and later meetings all occur as often for the true index as for translated indices, for both signs. | Census with translated control; null by the predeclared rule |
| 5 | $\ln\rho(x)=\ln 3-(v+1)\ln 2+\ln(1+c/(3x))+\gamma(x)-\gamma(U_c(x))$. The mean of $\ln\rho$ is $-2.116$ at primes and $-0.937$ over all $x$ prime to 6 near $10^8$; the difference is the deficit $\gamma(x)$, which grows with $\Omega(x)$. Over complete orbits of $P(n)$, $n\le10^7$, the mean per odd step is $-0.930$ ($c=+1$) and $-0.958$ ($c=-1$), exactly $-\ln2-\ln(n/R(\text{end}))/\text{steps}$. $\ln(3/8)=-0.981$ is what is left when the two deficits and the terms $\ln(1+c/(3x))$ are dropped and the mean of $v$ is 2. | Proved identity; census; one heuristic line |
| 6 | For every prime $q\ge5$ and $i\ge1$ the density among primes $p$ of $q\mid U_c^{\,i}(p)$ exists and is given by a Markov chain on $\mathbb Z/q$: $1/(q-1)$ at $i=1$, $7/60$ for $q=5$, $i=2$. It is the same for both signs. Along orbits started at primes the deficit differs from that of a random integer of the same size by an alternating, decaying amount ($+0.04,-0.03,+0.01,\dots$) that is no longer visible after about eight odd steps. | Proved; census; the size of the amounts explained heuristically |
| 7 | A cycle of $DT_c$ has every step coupled exactly when the primes $P(z)$ form a cycle of $U_c$. Among the cycles found this happens once: $\{3,4\}$ of $DT_-$ is $\pi$ of the real cycle $\{5,7\}$. $DT_+(n)=1$ only for $n\in\{1,3\}$; $DT_-(n)=1$ exactly when $n=1$ or $P(n)=(2^a+1)/3$. | Proved |
| 8 | Every start $n\le3\cdot10^7$ of $DT_\pm$ reaches one of the cycles of the tower note; no new cycle appears. Of the earlier return indices only 20 lies on a cycle of $DT_c$; 23 is one step from the cycle $\{27,33\}$ of $DT_+$. The real orbit of $83=P(23)$ shadows the nine-cycle along $15\to20\to28\to36$ and the two-cycle along $33\to27\to33$, because it passes the primes $47,71,107$ and $137,103$. | Census; the last sentence proved by row 1 |
| 9 | Fates: the cycle of $DT_c$ reached by $n$ and the class of the real orbit of $P(n)$ are not shown to depend on each other (predeclared reading: no finding; one sign alone shows an excess, which does not recur on $10^7<n\le3\cdot10^7$). Basins: return indices and square sources are spread over the basins like matched neighbours, with one exception at the 5 % level among four tests (return indices, $c=-1$, $p=0.028$). | Census with controls; power stated in §6.5 |
| 10 | For $n\ge2$ exactly one of $(3P(n)+1)/2$, $(3P(n)-1)/2$ is odd, so no $n$ is $T$-coupled for both signs. $DT_+(n)\,DT_-(n)=R(9P(n)^2-1)$. Being $U$-coupled for both signs is rarer than independence would give (186 607 against 227 423 for $n\le10^7$) and matches the three-form Bateman–Horn prediction 187 049. The mirror $T_-(x)=-T_+(-x)$ gives no relation between values at positive indices. | Proved; census against a heuristic |

## 2. Coupling

**Proposition 1 (proved).** Let $n\ge2$, $p=P(n)$,
$x_k=U_c^{\,k}(p)$ and $\lambda=\lambda_c(n)$. Then
$DT_c^{\,k}(n)=\pi(x_k)$ for $0\le k\le\lambda$ and
$DT_c^{\,\lambda+1}(n)=R(x_{\lambda+1})$. Hence $a_k=b_k$ for all
$k\le\lambda+1$.

*Proof.* For a prime $x\ge3$, $DT_c(\pi(x))=R(3x+c)=R(U_c(x))$. Apply
this at $x=x_k$ for $k=0,1,\dots,\lambda$: if $DT_c^{\,k}(n)=\pi(x_k)$
then $DT_c^{\,k+1}(n)=R(x_{k+1})$, which is $\pi(x_{k+1})$ when
$x_{k+1}$ is prime. $\square$

**Proposition 2 (proved).** (a) If $U_c^{\,k}(p)$ is prime then
$b_{k+1}=DT_c(b_k)$. (b) Put $J(y)=P(R(y))$ for odd $y>1$; $J(y)=y$
when $y$ is prime. Then $P\circ DT_c=J\circ U_c\circ P$ on $n\ge2$ with
$DT_c(n)>1$.

*Proof.* (a) is the first line of the previous proof. (b)
$P(DT_c(n))=P(R(U_c(P(n))))$. $\square$

So the two sequences obey the same rule at every prime. They part at
the first composite value $y$ of the real orbit: the real orbit goes on
from $y$, the derivative orbit goes on from the prime $J(y)$, whose
index is $R(y)$. Over the composite values $y=U_c(P(n))$, $n\le10^7$,
the mean of $\ln(J(y)/y)$ is $-1.4522$ ($c=+1$) and $-1.4523$ ($c=-1$),
and $J(y)\ge y$ happens 4 and 6 times (census).

**Proposition 3 (proved).** If $\ell_c(n)\ge k\ge1$ then
$P(n)=2^{k+1}t-c$ for an integer $t$, and
$T_c^{\,i}(P(n))=3^i2^{k+1-i}t-c$ for $0\le i\le k$. Hence
$\ell_c(n)\le v_2(P(n)+c)-1$. For a prime $q\ge5$ the number of
residues of $t$ modulo $q$ for which one of these $k+1$ numbers is
divisible by $q$ is $\nu_k(q)=\min(k+1,\operatorname{ord}_q(3/2))$; it
is 0 for $q=2$ and 1 for $q=3$.

*Proof.* If $x=2^ju-c$ with $j\ge1$ then $(3x+c)/2=3\cdot2^{j-1}u-c$,
which is odd exactly when $j\ge2$. All of $T_c^{\,i}(P(n))$, $i\le k$,
are odd, so $2^{k+1}\mid P(n)+c$. The $i$th number vanishes modulo $q$
exactly when $t\equiv c\,2^{-(k+1)}(2/3)^i$, and these residues are
distinct for $i$ in a range shorter than the order of $3/2$. Modulo 3
only $i=0$ can vanish; modulo 2 nothing does. $\square$

**Infinite coupling.** $\lambda_c(n)=\infty$ means that the $U_c$-orbit
of $P(n)$ consists of primes. For $c=-1$ this happens when the orbit
reaches the cycle $\{5,7\}$ through primes. For $n\le10^7$ there are 42
such $n$ (52 for $n\le10^8$), the largest $n=7\,515\,545$,
$P(n)=132\,567\,499$ (census). For $c=+1$ no orbit in the census has
this property, since every real orbit examined reaches 1.

## 3. Coupling lengths: census and heuristic

The helper computed $\ell_c(n)$ and $\lambda_c(n)$ for every
$2\le n\le10^8$, that is for every odd prime up to $2\,038\,074\,743$.
Primality above the table is decided by Miller–Rabin with the seven
bases that are deterministic below $2^{64}$.

**Distribution (census, $n\le10^8$).**

| $k$ | $\ell_+=k$ | $\ell_-=k$ | $\lambda_+=k$ | $\lambda_-=k$ |
|---:|---:|---:|---:|---:|
| 0 | 93 629 853 | 93 630 973 | 86 780 897 | 86 782 134 |
| 1 | 5 878 295 | 5 877 637 | 11 233 319 | 11 231 997 |
| 2 | 456 443 | 455 911 | 1 681 677 | 1 682 182 |
| 3 | 33 025 | 33 095 | 256 438 | 256 231 |
| 4 | 2 265 | 2 260 | 39 812 | 39 554 |
| 5 | 106 | 114 | 6 389 | 6 423 |
| 6 | 11 | 9 | 1 155 | 1 125 |
| 7 | 1 | 0 | 212 | 219 |
| 8 | | | 55 | 55 |
| 9 | | | 18 | 19 |
| 10 | | | 13 | 3 |
| 11 | | | 9 | 4 |
| 12 | | | 3 | 1 |
| 13, 14 | | | 1, 1 | 0, 0 |
| $\infty$ | | | 0 | 52 |

So 13.2 % of all $n\le10^8$ have a coupled first step, 2.0 % a coupled
second step, and 6.4 % a first step that is a prime $T$-step.

**Where the chains start (census).** The least $n$ with $\ell_+(n)=k$,
$k=0,\dots,7$, are $3,2,4,11,318,10\,010,8677,2\,667\,203$; with
$\ell_-(n)=k$, $k\le6$: $2,3,21,1185,2069,1593,3\,849\,266$. The least
$n$ with $\lambda_+(n)=k$, $k\le14$:
$3,2,7,5,4,8,26,19,24,17,37,1588,170\,354,5\,639\,938,52\,910\,100$;
with $\lambda_-(n)=k$, $k\le12$:
$2,9,11,16,20,75,304,387,10\,786,141\,348,184\,432,126\,759,5\,337\,464$.

- The longest $T_+$-chain has 7 steps:
  $44\,102\,911\to66\,154\,367\to99\,231\,551\to148\,847\,327\to223\,270\,991\to334\,906\,487\to502\,359\,731\to753\,539\,597$.
  Here $44\,102\,912=2^8\cdot172\,277$, so the bound of Proposition 3
  is attained. The chain from $89\,599=P(8677)$ to $1\,020\,599$ is the
  longest for $n\le60\,000$, as stated in the task.
- The longest $T_-$-chain has 6 steps, from
  $65\,157\,121=P(3\,849\,266)$ to $742\,180\,321$.
- The longest finite $U_+$-chain starts at
  $1\,042\,776\,437=P(52\,910\,100)$ and runs through
  $97\,760\,291,\ 146\,640\,437,\ 13\,747\,541,\ 10\,069,\ 59,\ 89,\ 67,\ 101,\ 19,\ 29,\ 11,\ 17,\ 13,\ 5$
  to 1. The longest finite $U_-$-chain starts at
  $92\,205\,929=P(5\,337\,464)$ and ends $\dots,79,59,11$, then 1.
  Both records are orbits that stay prime all the way to 1. For
  $n\le10^7$ there are 114 such $n$ for $c=+1$ and 75 for $c=-1$.

**Heuristic (Bateman–Horn conjecture; every "predicted" value is
heuristic, the local factors are exact).** By Proposition 3 the
$k+1$ members of a $T$-chain are linear forms in $t$. The conjecture
gives
$$
 \#\{p\le x:\ \ell\ge k\}\ \approx\ \Bigl(\tfrac32\Bigr)^{k}S_k\int_3^x\frac{dp}{\prod_{i=0}^{k}\ln\bigl((3/2)^ip\bigr)},\qquad
 S_k=\prod_{q\ge5}\frac{1-\nu_k(q)/q}{(1-1/q)^{k+1}} .
$$
The factor $(3/2)^k$ collects the primes 2 and 3 and the change of
variable $dp=2^{k+1}dt$. The constants are the same for both signs:
$S_1,\dots,S_7=0.88022,\ 0.95275,\ 0.98398,\ 0.96493,\ 0.67919,\ 0.89714,\ 1.15237$
(products over primes below $10^8$). The primes with
$\operatorname{ord}_q(3/2)\le8$ are $5,19,13,211,7,29,71,97$ with
orders $2,3,4,5,6,7,7,8$. For a $U$-step with $v_2(3p+c)=a$ the forms
are $p$ and $(3p+c)/2^a$, every prime $q\ge5$ excludes two residues,
and the prediction is $(3S_1/2^a)\int dp/(\ln p\,\ln(3p/2^a))$. For two
$U$-steps with valuations $a_1,a_2$ a prime $q\ge5$ excludes three
residues, or two when $q\mid3+2^{a_1}$.

| | $c=+1$ observed | $c=-1$ observed | predicted | ratios |
|---|---:|---:|---:|---|
| $\ell\ge1$, $n\le10^7$ | 722 895 | 722 835 | 722 524.5 | 1.0005, 1.0004 |
| $\ell\ge1$, $n\le10^8$ | 6 370 146 | 6 369 026 | 6 370 946.7 | 0.9999, 0.9997 |
| $\ell\ge2$, $n\le10^8$ | 491 851 | 491 389 | 491 131.8 | 1.0015, 1.0005 |
| $\ell\ge3$, $n\le10^8$ | 35 408 | 35 478 | 35 573.6 | 0.9953, 0.9973 |
| $\ell\ge4$, $n\le10^8$ | 2 383 | 2 383 | 2 411.6 | 0.9882, 0.9882 |
| $\ell\ge5$, $n\le10^8$ | 118 | 123 | 115.9 | 1.02, 1.06 |
| $\ell\ge6$, $n\le10^8$ | 12 | 9 | 10.4 | 1.16, 0.87 |
| $\ell\ge7$, $n\le10^8$ | 1 | 0 | 0.9 | |
| $\lambda\ge1$, $n\le10^8$ | 13 219 102 | 13 217 865 | 13 220 768.8 | 0.9999, 0.9998 |
| $\lambda\ge2$, $n\le10^8$ | 1 985 783 | 1 985 868 | 1 986 941.9 | 0.9994, 0.9995 |

Every row at $10^8$ is within 1.1 Poisson standard deviations of the
prediction. At $10^7$ the largest deviation is 2.4 standard deviations
($\ell_+\ge3$: 5343 against 5171.0). Split by the valuation
$a=1,\dots,8$ of the first step, the ratios at $10^8$ lie between
0.9972 and 1.0020 for both signs. The two regression counts 722 895 and
722 835 of the task are the first row.

## 4. After decoupling

Let $y=U_c^{\,\lambda+1}(P(n))$ be the first value of the real orbit
that is not prime, and $m=R(y)$, so $a_{\lambda+1}=b_{\lambda+1}=m$.
If $y=1$ both sequences are 1 for ever. If $y$ is composite, the next
terms are $a_{\lambda+2}=DT_c(m)$ and $b_{\lambda+2}=R(U_c(y))$, and
nothing forces them to agree.

**How often they agree (census, $2\le n\le10^7$).** "Forced" means
$k\le\lambda+1$, or agreement for ever because the real orbit reaches 1
or the cycle $\{5,7\}$ through primes.

| $k$ | $a_j=b_j$ for all $j\le k$, $c=+1$ | of which not forced | $c=-1$ | of which not forced |
|---:|---:|---:|---:|---:|
| 1 | 9 999 999 | 0 | 9 999 999 | 0 |
| 2 | 1 508 402 | 76 | 1 507 881 | 89 |
| 3 | 259 964 | 23 | 259 619 | 35 |
| 4 | 46 403 | 4 | 45 913 | 13 |
| 5 | 8 640 | 1 | 8 414 | 4 |
| 6 | 1 799 | 1 | 1 706 | 2 |
| 7 | 478 | 0 | 465 | 1 |
| 8 | 195 | 0 | 192 | 0 |
| 10 | 116 | 0 | 125 | 0 |
| for ever | 114 | 0 | 117 | 0 |

The 117 are the 75 prime orbits ending at 1 and the 42 ending in
$\{5,7\}$. An agreement at the first free step that is not forced
occurs for 103 values of $n$ ($c=+1$) and 124 ($c=-1$). The first is
$n=274$, $c=+1$: $y=2639=7\cdot13\cdot29$, $m=240$,
$U_+(y)=3959=37\cdot107$ and $DT_+(240)=336=R(3959)$.

**Tests A, B′, B (predeclared).** The population is the set of
$2\le n\le N$ with $y$ composite and $m\ge33$. The true derivative
orbit continues from the index $m$. The control continues from $m+d$
instead. Translations with $3\mid d$, $d=\pm3,\dots,\pm30$, are called
like-for-like and decide the reading; 16 other translations are
reported in the recorded output. For each $d$:

- $E_d$ counts $DT_c(m+d)=R(U_c(y))$ (agreement at the first free
  step), $N=10^7$;
- $J_d$ counts "the prime $P(m+d)$ is one of $U_c^{\,j}(y)$,
  $1\le j\le24$", $N=10^7$;
- $M_d$ counts "no agreement at the first free step, and
  $DT_c^{\,i}(m+d)=R(U_c^{\,j}(y))\ge2$ for some $1\le i\le6$,
  $1\le j\le24$", $N=10^6$.

The predeclared reading: $d=0$ is *not distinguished* when its count
lies between the least and the greatest of the 20 like-for-like counts,
and an excess or deficit counts as a finding only if it occurs for both
signs.

| | $c=+1$: $d=0$ | like-for-like range | $c=-1$: $d=0$ | like-for-like range |
|---|---:|---:|---:|---:|
| Population ($N=10^7$; $10^6$) | 9 999 716; 999 769 | | 9 999 681; 999 744 | |
| A: $E_d$ | 103 | 90 to 151 | 124 | 92 to 161 |
| B′: $J_d$ | 107 | 63 to 233 | 82 | 59 to 129 |
| B: $M_d$ | 25 264 | 24 873 to 25 864 | 22 348 | 22 228 to 23 153 |
| B, $U_c^{\,j}(y)$ prime | 8 395 | 8 038 to 8 789 | 5 691 | 5 708 to 6 117 |
| B, same step $i=j$ (post hoc) | 544 | 408 to 640 | 464 | 458 to 580 |

**Reading: not distinguished in A, B′ and B for both signs.** The
predeclared variant "$U_c^{\,j}(y)$ prime" puts $d=0$ just below the
like-for-like range for $c=-1$ (5691 against a least value 5708; one of
the other 16 translations is lower still, 5652 at $d=8$) and
inside it for $c=+1$. By the rule this is not a finding. By decade of
$n$ every count for $d=0$ is inside the like-for-like range except $M$
for $c=-1$, $10^4<n\le10^5$ (4343 against 4357 to 4625).

So the derivative orbit meets the shadow of the real orbit again within
the window in 2.5 % ($c=+1$) and 2.2 % ($c=-1$) of the cases, and a
derivative orbit started from a neighbouring index does the same. No
exact index was missing in these tests: every value compared was
resolved (§10).

## 5. The shadow along real orbits

### 5.1 The identity

**Proposition 4 (proved).** For odd $x$ with $v=v_2(3x+c)$,
$$
 \ln\rho(x)=\ln 3-(v+1)\ln 2+\ln\!\Bigl(1+\frac{c}{3x}\Bigr)+\gamma(x)-\gamma(U_c(x)) .
$$
Along an orbit $x_0,\dots,x_s$ of $U_c$,
$\sum_{k<s}\ln\rho(x_k)=\ln R(x_s)-\ln R(x_0)-s\ln2$.

*Proof.* $R(3x+c)=R(U_c(x))$, $\ln R=\ln-\gamma$, and
$U_c(x)/x=(3+c/x)/2^v$. The sum telescopes. $\square$

The mean of $v$ is 2 over odd integers, so
$\ln3-(v+1)\ln2$ has mean $\ln(3/8)=-0.9808$. Everything else in the
mean of $\ln\rho$ is the difference of two index deficits.

### 5.2 One step: primes against all integers

**Census.** At the primes $P(n)$, $2\le n\le10^7$:

| | $c=+1$ | $c=-1$ |
|---|---:|---:|
| mean $v$ | 1.99990 | 2.00013 |
| mean $\gamma(p)=\ln(P(n)/n)$ | 2.82363 | 2.82363 |
| mean $\gamma(U_c(p))$ | 3.95893 | 3.95912 |
| mean $\ln\rho(p)=\operatorname{mean}\ln(DT_c(n)/n)-\ln2$ | $-2.11606$ | $-2.11641$ |

The means $-1.4229$ and $-1.4233$ of $\ln(DT_c(n)/n)$ are the
regression values of the task. The checker verifies the identity on
the sums.

Over **all** $x$ prime to 6 in $[10^8,10^8+3\cdot10^6)$ (one million
numbers, none dropped) the mean of $\ln\rho$ is $-0.93656$ ($c=+1$) and
$-0.93643$ ($c=-1$), with mean $\gamma(x)=4.04051$ and mean
$\gamma(U_c(x))=3.99624$ and $3.99611$. By the number of prime factors
of $x$ ($c=+1$; the values for $c=-1$ differ by at most 0.012):

| $\Omega(x)$ | share | mean $\gamma(x)$ | mean $\gamma(U_+(x))$ | mean $\ln\rho$ |
|---:|---:|---:|---:|---:|
| 1 | 0.1628 | 2.855 | 4.038 | $-2.163$ |
| 2 | 0.3610 | 3.799 | 4.015 | $-1.197$ |
| 3 | 0.2997 | 4.439 | 3.985 | $-0.527$ |
| 4 | 0.1311 | 4.867 | 3.951 | $-0.062$ |
| 5 | 0.0365 | 5.154 | 3.914 | $+0.256$ |
| $\ge6$ | 0.0089 | 5.374 | 3.881 | $+0.515$ |

**Why $-2.1$ at primes and not $-0.98$.** By Proposition 4 the mean of
$\ln\rho$ is $\ln3-(\bar v+1)\ln2+\operatorname{mean}\gamma(x)-\operatorname{mean}\gamma(U_c(x))$
up to a term of size $10^{-7}$, where $\bar v$ is the mean of $v$; here
$\bar v=2$ to four decimals, which gives $\ln(3/8)$. A prime has the
single term $\gamma(p)=\ln(p/\pi(p))\approx2.8$, while $U_c(p)$ is an ordinary
integer with deficit about 4.0. The difference $-1.135$ is the whole
effect: $-0.981-1.135=-2.116$. Each further prime factor of $x$ adds a
term $w(q)\ge\ln(5/3)$ to $\gamma(x)$ and leaves $\gamma(U_c(x))$
almost unchanged, so $\ln\rho$ rises with $\Omega(x)$ and is positive
on average from $\Omega=5$ on. (Proved identity; the numbers are
census.)

**Why not exactly $-0.98$ in general (heuristic).** The mean of
$\gamma$ over integers prime to 6 grows with their size. The helper
computes it exactly in size bins by a divisor sum: 3.331 near $2^{20}$,
3.886 near $2^{25}$, 4.380 near $2^{30}$; the least-squares slope
against $\ln x$ over $2^{20}\le x<2^{32}$ is $\kappa=0.1478$. Since
$U_c(x)$ is smaller than $x$ by the factor $3/4$ on average in the
logarithm, the mean of $\gamma(x)-\gamma(U_c(x))$ should be about
$\kappa\ln(4/3)=0.0425$, which gives $-0.9383$. Observed: $-0.9366$
and $-0.9364$.

### 5.3 Complete orbits

**Census.** For each $2\le n\le10^7$ the helper follows the $U_c$-orbit
of $P(n)$ to the first member of a cycle ($1$ for $c=+1$; $1$, the
cycle of 5 or the cycle of 17 for $c=-1$). No orbit was cut; the
largest value met by the orbits of $P(n)$, $n\le3\cdot10^7$, is
$36\,335\,053\,288\,992\,293$ ($c=+1$).

| | $c=+1$ | $c=-1$ |
|---|---:|---:|
| odd steps in all | 637 368 936 | 519 880 698 |
| mean odd steps per start | 63.74 | 51.99 |
| mean $\ln\rho$ per odd step | $-0.93034$ | $-0.95810$ |
| part of the real orbit alone, $-\ln2-\sum\ln(P(n)/\text{end})/\text{steps}$ | $-0.97464$ | $-1.00136$ |
| part of the deficit, $\sum(\gamma(P(n))-\gamma(\text{end}))/\text{steps}$ | $+0.04430$ | $+0.04325$ |

By Proposition 4 the mean per odd step over these orbits is exactly
$-\ln2-\sum(\ln n-\ln R(\text{end}))/\text{steps}$; the table splits
it into the drift of the real orbit and the deficit of the starting
prime spread over the orbit. The first part is not $\ln(3/8)$ either:
it equals $\ln3-(\bar v+1)\ln2$ plus the mean of $\ln(1+c/(3x))$,
where $\bar v$ is the mean of $v$ along these orbits, and the last
term is not small at the small values near the end of an orbit. It is
positive for $c=+1$ and negative for $c=-1$, as the two numbers show. By decade of $n$ the mean for $c=+1$
moves from $-0.877$ ($10\le n<100$) through $-0.914$
($10^3\le n<10^4$) to $-0.931$ ($10^6\le n<10^7$); for $c=-1$ it is
between $-0.957$ and $-0.958$ from $n=10^4$ on.

Step by step along the orbit (sample of §5.5, $c=+1$) the mean of
$\ln\rho$ is $-2.116$ at the prime, then
$-0.864,\,-0.973,\,-0.909,\,-0.955,\,-0.914,\,-0.949,\,-0.921,\,-0.935$,
and between $-0.922$ and $-0.933$ for steps 9 to 15. For $c=-1$ it is
$-2.117$, then
$-0.866,\,-0.974,\,-0.910,\,-0.949,\,-0.926,\,-0.936,\,-0.929,\,-0.935$,
and between $-0.919$ and $-0.936$ for steps 9 to 15. The oscillation
is the one explained in §5.4 and §5.5.

### 5.4 Exact densities along orbits started at primes

**Proposition 5 (proved, using the prime number theorem in arithmetic
progressions).** Let $q\ge5$ be prime and $i\ge1$. The density among
primes $p$ of those with $q\mid U_c^{\,i}(p)$ exists and equals
$\delta_{q,i}=(\mu M^i)(0)$, where $\mu$ is the uniform distribution on
the nonzero residues modulo $q$ and $M$ is the Markov chain
$x\mapsto(3x+c)2^{-v}$ on $\mathbb Z/q$, $v\ge1$ taken with probability
$2^{-v}$. The same holds for prime powers $q^e$. The values do not
depend on the sign $c$.

*Proof.* Fix $v_1,\dots,v_i\ge1$ and $V=v_1+\dots+v_i$. The odd $x$
whose first $i$ valuations are $v_1,\dots,v_i$ form one residue class
modulo $2^{V+1}$, and on it $U_c^{\,i}(x)=(3^ix+cB)/2^V$ with an
integer $B$ depending only on the $v_j$. Whether $q$ divides this is a
condition on $x$ modulo $q$. Primes are equidistributed over the
reduced classes modulo $q2^{V+1}$, so the density of primes with these
valuations and with $q\mid U_c^{\,i}(p)$ is $2^{-V}$ times the share of
nonzero residues $r$ with $3^ir\equiv-cB$. Summing over the $v_j$ gives
the chain; the classes with $V>K$ have total density tending to 0 as
$K$ grows. The map $x\mapsto-x$ carries the chain for $c$ to the chain
for $-c$ and fixes 0 and $\mu$. $\square$

| $i$ | 1 | 2 | 3 | 4 | 5 | 6 | limit |
|---|---|---|---|---|---|---|---|
| $\delta_{5,i}$ | $1/4$ | $7/60$ | $211/900$ | $1109/6750$ | 0.2198 | 0.1839 | $1/5$ |
| $\delta_{7,i}$ | $1/6$ | $5/42$ | $15/98$ | $299/2058$ | 0.1440 | 0.1413 | $1/7$ |
| $\delta_{11,i}$ | $1/10$ | $179/2046$ | 0.0971 | 0.0920 | 0.0906 | 0.0922 | $1/11$ |
| $\delta_{13,i}$ | $1/12$ | $4091/49140$ | 0.0785 | 0.0683 | 0.0797 | 0.0775 | $1/13$ |

The limit is $1/q$ (proved): each map $f_v\colon x\mapsto(3x+c)2^{-v}$
permutes $\mathbb Z/q$, so the uniform distribution is stationary; the
group generated by the $f_v$ contains $x\mapsto2x=f_1f_2^{-1}(x)$ and
$x\mapsto3x+c$, whose commutator is the translation $x\mapsto x-c$, so
the chain is irreducible; and $f_1$ fixes $-c$, so it is aperiodic.
$\delta_{q,1}=1/(q-1)$: $q$ divides $U_c(p)$ exactly when
$p\equiv-c/3$, one of the $q-1$ nonzero classes.

**Test E1 (predeclared, no decision rule).** For $7\le n\le10^7$,
$q\in\{5,7,11,13\}$ and $i=1,\dots,12$ the counts of $q\mid
U_c^{\,i}(P(n))$ were compared with $\delta_{q,i}$ times the number of
starts. For $i\le8$ the largest $\lvert z\rvert$ of the 32 scores is
1.20 ($c=+1$) and 1.21 ($c=-1$). Over all 48 it is 4.41 ($c=+1$,
$q=7$, $i=12$) and 2.26 ($c=-1$, $q=7$, $i=12$). The proposition is
about the limit of long ranges. At step 12 already 16 314 ($c=+1$) and
54 570 ($c=-1$) of the $10^7$ orbits stand on a cycle, where
divisibility is not random: 1 is divisible by no $q$, and 7 lies on a
cycle of $U_-$. The late scores measure this finite-range effect.

### 5.5 Is the deficit along an orbit that of a random integer?

**Test E2 (predeclared).** Sample: $n=100k$, $1\le k\le10^5$, steps
$i=0,\dots,16$, $x_i=U_c^{\,i}(P(n))$. The predeclared control is the
mean of $\gamma$ over the four translates $x_i\pm6$, $x_i\pm12$, and
$D_i$ is the mean difference. Tuples with $x_i<1000$ or with a prime
factor above $2^{32}$ are dropped and counted (30 496 and 910 of
1 700 000 for $c=+1$; 30 646 and 932 for $c=-1$).

After the first run a second reference was added (post hoc, §9): the
exact mean of $\gamma$ over **all** integers prime to 6 in the size bin
of $x_i$ (bins of ratio $9/8$ at most), written $D_i^{\rm bin}$. The
reason is that a translate of an affine image of a prime is not a
random integer. Values $x_i\ge2^{32}$ have no bin and are left out of
$D_i^{\rm bin}$ (none up to step 7, at most 335 of the $10^5$ at any
later step).

| step $i$ | $D_i$, $c=+1$ | $D_i$, $c=-1$ | $D_i^{\rm bin}$, $c=+1$ | $D_i^{\rm bin}$, $c=-1$ | $\Delta_i$ (predeclared) | $\Delta_i'$ (post hoc) |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | $-1.1819$ | $-1.1819$ | $-1.1418$ | $-1.1418$ | | |
| 1 | $+0.0437$ | $+0.0463$ | $+0.0388$ | $+0.0419$ | $+0.0792$ | $+0.0410$ |
| 2 | $-0.0378$ | $-0.0351$ | $-0.0291$ | $-0.0260$ | $-0.0515$ | $-0.0273$ |
| 3 | $+0.0177$ | $+0.0163$ | $+0.0098$ | $+0.0093$ | $+0.0209$ | $+0.0112$ |
| 4 | $-0.0176$ | $-0.0179$ | $-0.0142$ | $-0.0142$ | $-0.0262$ | $-0.0140$ |
| 5 | $+0.0096$ | $+0.0056$ | $+0.0079$ | $+0.0021$ | $+0.0152$ | $+0.0080$ |
| 6 | $-0.0108$ | $-0.0090$ | $-0.0086$ | $-0.0062$ | $-0.0126$ | $-0.0066$ |
| 7 | $+0.0061$ | $+0.0026$ | $+0.0053$ | $+0.0012$ | $+0.0070$ | $+0.0037$ |
| 8 | $-0.0037$ | $-0.0043$ | $-0.0043$ | $-0.0019$ | $-0.0064$ | $-0.0034$ |

The standard errors are 0.0011 at step 0, 0.0025 falling to 0.0022 for
$D_i$ and 0.0022 falling to 0.0020 for $D_i^{\rm bin}$ at steps 1 to 8.
From step 9 to 16 every $\lvert D_i^{\rm bin}\rvert$ is at most 0.0055
and at most 2.9 standard errors.

**Reading (predeclared rule, both references).** The mean of $D_i$
over steps 6 to 16, with the standard error taken over orbits, is
$-0.00027\pm0.00063$ ($c=+1$) and $-0.00088\pm0.00063$ ($c=-1$); with
exact bins $-0.00038\pm0.00056$ and $-0.00074\pm0.00055$. All four are
within 3 standard errors of 0: **in the bulk the orbit is like a
random integer prime to 6 of the same size**. The rule averages over
steps of both parities. Step 6 alone still shows the transient
($D_6^{\rm bin}=-0.0086\pm0.0020$ for $c=+1$). The distributions agree
as well as the means: in bins of width 0.25 the shares of
$\gamma(x_i)$, $6\le i\le16$, differ from those of the translates by at
most 0.0009 ($c=+1$) and 0.0007 ($c=-1$), the largest bin holding 11 %.
No test was declared for the histograms.

**The transient is the chain of §5.4 (census against a heuristic).**
Since $\gamma(x)=\sum_{q^e\mid x}w(q)$, the mean of $\gamma$ over any
set is $\sum_{q^e}w(q)\cdot(\text{share divisible by }q^e)$ exactly.
The predeclared prediction was
$\Delta_i=\sum_{q^e\le2000,\,q\ge5}w(q)(\delta_{q^e,i}-q^{-e})$, 317
prime powers. It has the right sign and decay and is about twice too
large. The reason is that the sum stops at 2000: a number of a given
size with one more small factor $q$ has a cofactor smaller by the
factor $q$, whose deficit is smaller by about $\kappa\ln q$. The
corrected sum
$\Delta_i'=\sum(w(q)-\kappa\ln q)(\delta_{q^e,i}-q^{-e})$ with the
measured $\kappa=0.1478$ of §5.2 agrees with $D_i^{\rm bin}$ within 2
standard errors at every step from 1 to 8 for $c=+1$. For $c=-1$ it
does so except at step 5, where the observed value is 2.9 standard
errors below it. $\Delta_i'$ was written down after the mismatch of
$\Delta_i$ was seen.

Two side observations (census). At step 1 the value $U_c(p)$ is prime
in 15.11 % ($c=+1$) and 14.96 % ($c=-1$) of the cases, against 17.12 %
for integers prime to 6 in the same bins. The ratios 0.882 and 0.873
are to be compared with the constant $S_1=0.880$ of §3, which is what
the heuristic of §3 gives for this ratio. At step 0 the predeclared
translates give $-1.182$ and the bins $-1.142$: the neighbours
$p\pm6$, $p\pm12$ of a prime have a larger deficit than random
integers, which is the flaw of the translate control.

## 6. The graph of $DT_c$

### 6.1 Census to $3\cdot10^7$ and the cycles step by step

**Census.** Every start $n\le3\cdot10^7$ reaches a cycle, for both
signs, and the cycles are those of the
[tower note](Index-derivative-tower.md): none is new. The regression
counts for $n\le10^7$ are reproduced exactly. The largest value visited
by starts up to $3\cdot10^7$ is 252 236 143 ($c=+1$) and 201 137 864
($c=-1$).

| $c$ | cycle | starts $\le10^7$ | starts $\le3\cdot10^7$ | share of these | coupled steps |
|---|---|---:|---:|---:|---|
| $+$ | $\{1\}$ | 7 086 213 | 21 267 915 | 0.7089 | |
| $+$ | $15\to20\to28\to36\to49\to55\to44\to30\to21$ | 2 443 819 | 7 321 560 | 0.2441 | 4 of 9 |
| $+$ | $27\to33$ | 162 465 | 489 142 | 0.0163 | 1 of 2 |
| $+$ | $\{210\}$ | 307 382 | 921 087 | 0.0307 | 0 |
| $+$ | $4592\to6607$ | 121 | 296 | 0.00001 | 1 of 2 |
| $-$ | $\{1\}$ | 6 047 496 | 18 154 699 | 0.6052 | |
| $-$ | $3\to4$ | 1 017 643 | 3 053 010 | 0.1018 | 2 of 2 |
| $-$ | $7\to9$ | 584 775 | 1 759 289 | 0.0586 | 1 of 2 |
| $-$ | $12\to15$ | 286 375 | 857 135 | 0.0286 | 0 |
| $-$ | $30\to36$ | 166 264 | 495 195 | 0.0165 | 1 of 2 |
| $-$ | $57\to66\to72$ | 1 821 320 | 5 453 529 | 0.1818 | 1 of 3 |
| $-$ | $\{270\}$ | 75 746 | 226 023 | 0.0075 | 0 |
| $-$ | $\{41\,643\}$ | 381 | 1 120 | 0.00004 | 0 |

The nine-cycle of $DT_+$ in prime coordinates, with the value
$U_+(P(z))$ of each step:
$47\to71$ (prime), $71\to107$ (prime), $107\to161=7\cdot23$,
$151\to227$ (prime), $227\to341=11\cdot31$, $257\to193$ (prime),
$193\to145=5\cdot29$, $113\to85=5\cdot17$, $73\to55=5\cdot11$. So
$15\to20\to28$ and $36\to49$ and $55\to44$ are coupled steps, and the
other five are soft. In $27\to33$ the step $33\to27$ is coupled
($137\to103$) and $27\to33$ is soft ($103\to155=5\cdot31$). The
fixed point 210 is $1291\to1937=13\cdot149$, and $4592\to6607$ is
$44\,119\to66\,179$ (prime), $66\,179\to99\,269=53\cdot1873$.

For $DT_-$: $\{3,4\}$ is $5\to7$, $7\to5$; $\{7,9\}$ is
$17\to25=5^2$, $23\to17$ (prime); $\{12,15\}$ is $37\to55=5\cdot11$,
$47\to35=5\cdot7$; $\{30,36\}$ is $113\to169=13^2$, $151\to113$
(prime); $\{57,66,72\}$ is $269\to403=13\cdot31$,
$317\to475=5^2\cdot19$, $359\to269$ (prime); the fixed points are
$1733\to2599=23\cdot113$ and $501\,257\to751\,885=5\cdot150\,377$.

**Proposition 6 (proved).** A cycle $z_1\to\dots\to z_r\to z_1$ of
$DT_c$ with all $z_i\ge2$ has every step coupled if and only if
$P(z_1)\to\dots\to P(z_r)\to P(z_1)$ is a cycle of $U_c$.

*Proof.* If every $U_c(P(z_i))$ is prime then
$z_{i+1}=DT_c(z_i)=\pi(U_c(P(z_i)))$. The converse is clear. $\square$

Among the cycles above this happens exactly once: $\{3,4\}$ of $DT_-$
is the real cycle $5\to7\to5$ of $U_-$. Its basin holds 10.2 % of the
starts.

### 6.2 Gates

Call the **gate** of a start $n$ the last index on its orbit before
the cycle.

**Proposition 7 (proved).** Let $n\ge2$. (a) For each $z$ the set of
integers $y$ prime to 6 with $R(y)=z$ is finite, and $DT_c(n)=z$
exactly when $U_c(P(n))$ lies in it. (b) $DT_+(n)=1$ only for $n=3$.
(c) $DT_-(n)=1$ exactly when $P(n)=(2^a+1)/3$ for an odd $a\ge3$.
(d) $DT_-(n)\in\{3,4\}$ exactly when $U_-(P(n))\in\{5,7\}$: every
step into the cycle $\{3,4\}$ is coupled.

*Proof.* (a) $U_c(p)$ is prime to 6, because $3p+c\equiv c\pmod3$. An
integer $y$ prime to 6 with $R(y)=z$ is a product of primes $P(d_i)$,
$d_i\ge3$, with $\prod d_i=z$. (b), (c) $R(y)=1$ for odd $y$ only when $y=1$, and
$U_c(p)=1$ means $3p+c=2^a$. For $c=+1$ this is
$p=(2^k-1)(2^k+1)/3$ with $a=2k$, which is prime only for $k=2$,
$p=5$. (d) By (a) the only $y$ prime to 6 with $R(y)=3$ is $5$ and
with $R(y)=4$ is $7$. $\square$

So every start in the basin of 1 of $DT_+$ passes the index 3: its
derivative orbit ends $\dots\to3\to1$, that is at the prime 5 (census:
7 086 212 starts, one gate). For $DT_-$ the gates of 1 are the indices
of the primes $(2^a+1)/3$. Eight of them are used by starts up to
$10^7$: $n=2,5,14,124,399,4552,15\,898,203\,095$, the primes
$3,11,43,683,2731,43\,691,174\,763,2\,796\,203$ with
$a=3,5,7,11,13,17,19,23$; 97.15 % of the basin enters at $n=5$
(census).

The other cycles are entered through few gates as well (census,
starts $\le10^7$): the nine-cycle through 42, of which the index 66
(the prime 317, entering at 28) carries 81.6 %; $\{27,33\}$ through
11, of which 112 carries 80.2 % and 23 carries 19.4 %; $\{3,4\}$ of
$DT_-$ through 4 (the indices 28, 8, 878 and 1 739 231 of the primes
107, 19, 6827 and 27 962 027; 28 carries 89.2 %). The largest gate
carries 73.0 % for $\{210\}$ (index 192), 99.6 % for $\{7,9\}$
(index 19), 87.4 % for $\{12,15\}$ (index 249), 86.2 % for
$\{30,36\}$ (index 25), 90.8 % for $\{57,66,72\}$ (index 111) and
60.3 % for $\{270\}$ (index 604).

### 6.3 Where the earlier structures are

A **return index** is an $n$ whose prime $P(n)$ has $n$ as the first
value at most $n$ on its $T_c$-orbit
([Index-translation null](Index-translation-null.md)). A **square** at
$(n,j)$ is $T_c^{\,j}(P(n))=P(m)$ with $m=T_c^{\,j}(n)$; $n$ is its
**source**. It is **nonterminal** when $m$ is not on a cycle of $T_c$,
and **balanced** when the orbits of $n$ and of $P(n)$ have the same
number of odd members among their first $j$
([Index ladders](Index-ladders.md), which lists the squares with
$j\le40$). The helper recomputes
the return indices up to $3\cdot10^7$: 35 for $c=+1$ and 25 for
$c=-1$, equal to the earlier lists; 33 and 23 lie below $2\cdot10^7$,
all of those below $10^7$, and only 2 and 23 are on both lists. The
checker verifies each listed nonterminal square whose indices are in
its table (2173 of 2432 for $c=+1$, 1329 of 1636 for $c=-1$).

**Return indices (census).** Of the 33 for $c=+1$: 23 lie in the
basin of 1, 8 in the basin of the nine-cycle
($20,46,227,466,788,5630,308\,975,627\,625$) and 2 in the basin of
$\{27,33\}$ ($23,94$). Only $n=20$ is on a cycle. $n=23$ has transient
1: $DT_+(23)=27$. Five have a real orbit that stays prime down to 1
($n=2,4,5,10,19$), so for them the two sequences agree for ever. Of
the 23 for $c=-1$: 9 lie in the basin of 1, 4 in that of $\{3,4\}$, 3
in that of $\{7,9\}$ (among them 23, with transient 2 and
$\lambda=3$), 1 in that of $\{30,36\}$ and 6 in that of
$\{57,66,72\}$. None is on a cycle. The full table, with transient,
coupling lengths and gate of each, is in the recorded output.

**The facts quoted in the task, in context (proved by Proposition 2).**
$P(15)=47$, $P(20)=71$, $P(28)=107$, and $47\to71\to107$ are two
$T_+$-steps between primes; they are the coupled steps $15\to20\to28$
of the nine-cycle. The real $U_+$-orbit of $83=P(23)$ is
$$
 83,\ 125,\ 47,\ 71,\ 107,\ 161,\ 121,\ 91,\ 137,\ 103,\ 155,\ 233,\ \dots,\ 5,\ 1
$$
with shadow $23,27,15,20,28,36,25,24,33,27,33,51,\dots$. At each prime
the shadow takes a $DT_+$-step: $15\to20\to28\to36$ follows the
nine-cycle for three steps, and leaves it because $161=7\cdot23$ is
not the prime $P(36)=151$; $33\to27\to33$ is once round the
two-cycle. The derivative orbit of 23 itself is $23\to27\to33\to27$:
it enters the two-cycle at once, because $125=5^3$ has $R=27$.
$T_+^{\,5}(83)=71$ is the five-step square at 23: it lands on the
index 20 of the nine-cycle.

**Square sources (census).** Of the 1798 sources $n\le10^7$ of
nonterminal squares for $c=+1$: 1287, 438, 31, 42 and 0 lie in the
five basins in the order of the table of §6.1; of the 1101 for $c=-1$:
699, 98, 56, 34, 15, 189, 10 and 0. One source is on a cycle for each
sign: the fixed point 210 of $DT_+$ (square $T_+^{\,25}(210)=4$,
$T_+^{\,25}(1291)=7$), and $n=3$ for $c=-1$. The latter is the only
square with $j=1$ in the lists of either sign: a square with $j=1$ says
$DT_c(n)=T_c(n)$ with a coupled step, here $3\to4$ of the cycle
$\{3,4\}$. The sources of the
five-step squares of $c=+1$ are $3$ (the gate of 1), $23$ (one step
from $\{27,33\}$) and $97$ (basin of 1, transient 16). Of the ten
balanced squares of $c=+1$ three land on $m=20$, an index of the
nine-cycle; their sources $23,25,29$ lie in the basins of $\{27,33\}$,
the nine-cycle (transient 1) and the nine-cycle (transient 3).

### 6.4 Test C: do the fates depend on each other?

**Predeclared.** For $31\le n\le10^7-30$ let $\beta(n)$ be the cycle of
$DT_c$ reached by $n$ and $\chi(n)$ the class of the real orbit of
$P(n)$: for $c=+1$ the first value at most 23 on its $T_+$-orbit
(eight classes), for $c=-1$ the cycle it enters (three classes).
Classes with fewer than $10^4$ members are merged. $X^2_d$ is the
Pearson chi-square of the table of $(\beta(n+d),\chi(n))$; the
reading is by the position of $X^2_0$ among the 20 like-for-like
translations, as in §4.

| | $X^2_0$ | degrees of freedom | like-for-like range | reading |
|---|---:|---:|---:|---|
| $c=+1$, predeclared range | 34.94 | 28 | 15.80 to 45.69 | not distinguished |
| $c=-1$, predeclared range | 44.89 | 14 | 4.45 to 27.80 | excess |
| $c=+1$, $10^7<n\le3\cdot10^7-30$ (post hoc) | 28.69 | 28 | 19.39 to 44.99 | not distinguished |
| $c=-1$, $10^7<n\le3\cdot10^7-30$ (post hoc) | 9.85 | 14 | 6.05 to 31.30 | not distinguished |

**Reading: no finding.** The rule required an excess for both signs.
The excess for $c=-1$ alone is real on the predeclared range ($X^2_0$
is the largest of all 37 translations), so three checks were added
after seeing it (§9). On the disjoint range twice as long it does not
recur. Summed within the classes of $\min(v,6)$,
$v=v_2(3P(n)+c)$, the statistic for $d=0$ is 84.7 on 84 degrees of
freedom for $c=-1$, rank 18 of 37, and 191.2 on 168 for $c=+1$, inside
the like-for-like range 128.0 to 221.6. Split by the transient of $n$,
the dependence is strong for both signs at transients 1 to 3 (for
$c=+1$: 149.1 on 28 degrees of freedom from the 416 starts with
transient 2). That is the exact tie of §6.2: for a start close to its
gate the real orbit passes one of the few numbers $y$ with $R(y)$ equal
to the gate. For $c=-1$ the starts with transient at least 10 give 35.5
on 12 degrees of freedom. I do not have an explanation for that last
number beyond chance, and the second range speaks for chance.

### 6.5 Test D: are the earlier structures spread over the basins differently?

**Predeclared.** $S$ is a list of indices: (i) the return indices up
to $10^7$, (ii) the sources $n\le10^7$ of nonterminal squares. Each
$s$ is compared with the indices $s+6j$, $1\le\lvert j\rvert\le100$,
inside $[2,10^7]$ and outside $S$ (matched in size and in residue
modulo 6; at least 95 per $s$). The primary statistic is the number of
$s$ in the basin of the fixed point 1, against the exact
Poisson-binomial distribution with the shares of the comparison sets,
two-sided.

| list | size | in the basin of 1 | expected | sd | $p$ | power at shifts $-0.1,-0.2,-0.3$; $+0.1,+0.2,+0.3$ |
|---|---:|---:|---:|---:|---:|---|
| return indices, $c=+1$ | 33 | 23 | 22.03 | 2.68 | 0.852 | 0.22, 0.65, 0.94; 0.18, 0.74, 1.00 |
| square sources, $c=+1$ | 1798 | 1287 | 1273.0 | 19.2 | 0.483 | 1.00 throughout |
| return indices, $c=-1$ | 23 | 9 | 14.49 | 2.31 | 0.028 | 0.13, 0.44, 0.81; 0.10, 0.43, 0.92 |
| square sources, $c=-1$ | 1101 | 699 | 668.1 | 16.2 | 0.059 | 1.00 throughout |

**Reading.** By the predeclared rule: no difference shown for three
lists, and a difference at the 5 % level for the return indices of
$c=-1$, which lie in the basin of 1 less often than their neighbours
(9 of 23 against 14.5 expected). The power column says what the test
could see: with 33 or 23 indices a shift of the basin share by 0.1 is
detected in one case out of five to ten, a shift by 0.2 in two cases
out of three ($c=+1$) or less than half ($c=-1$). For the square
sources a shift by 0.1 would have been detected with certainty. Four
primary tests were run; the chance that the least of four independent
$p$-values is 0.028 or less is 0.107 (remark added post hoc). The other
sign does not show the effect. I report the $c=-1$ deviation as
unconfirmed.

Post hoc sensitivity: for $s\le600$ the comparison set is one-sided
and not matched in size. Restricted to $s>600$ the four tests give
15 of 19 against 13.4 ($p=0.61$), 1269 of 1769 against 1253.3
($p=0.42$), 4 of 13 against 7.9 ($p=0.042$) and 691 of 1090 against
660.7 ($p=0.062$).

Secondary statistics (predeclared, uncorrected). The other basins give
$p\ge0.11$ in all 22 cases. The share with $\lambda\ge1$ is higher for
the square sources of $c=+1$ than for their neighbours (380 against
329.8, $p=0.002$) and not for $c=-1$ (194 against 192.0). The mean
transient is shorter for the return indices of $c=-1$ (10.6 against
14.2, $p=0.003$) and for the square sources of $c=+1$ (18.66 against
19.26, $p=0.0001$); for the other two lists $p=0.13$ and $0.08$. The
square sources are not ordinary indices in one respect that I checked:
their mean $v_2(3P(n)+c)$ is 2.745 and 2.759 instead of 2. I did not
test whether that accounts for the secondary deviations.

## 7. The two signs

**Proposition 8 (proved).** Let $n\ge2$ and $p=P(n)$.
(a) Exactly one of $v_2(3p+1)$, $v_2(3p-1)$ equals 1: the first when
$p\equiv3\pmod4$, the second when $p\equiv1\pmod4$. Hence
$\ell_+(n)\ge1$ requires $p\equiv3\pmod4$, $\ell_-(n)\ge1$ requires
$p\equiv1\pmod4$, and no $n$ has both.
(b) $R(3p)=2n$ and $DT_+(n)\,DT_-(n)=R(9p^2-1)$: the two derivatives
are the values of $R$ at the two neighbours of $3P(n)$, whose odd
parts are coprime.
(c) With $P(-n)=-P(n)$ and $R(-m)=R(m)$, the mirror
$T_-(x)=-T_+(-x)$ reads $DT_-(n)=DT_+(-n)$.

*Proof.* (a) $3p+1\equiv2\pmod4$ exactly when $p\equiv3\pmod4$.
(b) $R$ is completely multiplicative. (c) is a restatement of the
definition. $\square$

Part (c) relates $DT_-$ at $n$ to $DT_+$ at the negative prime
$-P(n)$. It gives no relation between the values of the two maps at
positive indices, and I found none: in the census $DT_+(n)=DT_-(n)$
for 33 values of $n\le10^7$ (the first are 483, 506, 695), and
$DT_+(n)>DT_-(n)$ for 5 001 270.

**What is equal (proved or census).** The densities of §5.4 and the
Bateman–Horn constants of §3 are the same for both signs (proved). The
census agrees: 722 895 and 722 835 prime half-steps, 1 508 325 and
1 507 784 coupled first steps, means $-1.42291$ and $-1.42326$ of
$\ln(DT_c(n)/n)$, and the tables of §3, §4 and §5.

**What differs (census, with the reason where there is one).**

- $DT_+$ has 5 cycles and $DT_-$ has 8; the basin of 1 holds 70.9 %
  and 60.5 % of the starts.
- 1 is entered through one gate for $c=+1$ and through the primes
  $(2^a+1)/3$ for $c=-1$ (Proposition 7).
- Only $c=-1$ has a cycle with every step coupled and starts that stay
  coupled for ever, because among the cycles of $U_\pm$ reached in the
  census only $\{5,7\}$ of $U_-$ consists of primes (Proposition 6).
- The real orbits end differently, so the budget of §5.3 differs:
  $-0.930$ against $-0.958$ per odd step.

**Joint coupling (census against a heuristic).** For $n\le10^7$ the
first step is $U$-coupled for both signs at once for 186 607 values of
$n$. If the two events were independent the count would be 227 423.
The Bateman–Horn prediction for the three forms $p$, $(3p+1)/2^a$,
$(3p-1)/2^b$ (one of $a,b$ is 1; every prime $q\ge5$ excludes three
residues) is 187 049; the ratio observed to predicted is 0.9976. The
deficit against independence comes from the small primes: for each
$q\ge5$ the residues $-1/3$ and $1/3$ of $p$ are both lost.

## 8. Answer to the question

The derivative orbit and the real orbit of $P(n)$ are the same thing
for exactly as long as the real orbit stays prime, plus one step
(row 1). That lasts one more step for 15.1 % of the $n\le10^7$, two
for 2.6 %, and for ever for about one $n$ in $10^5$; the counts are
those of prime tuples (§3). After the first composite value the
derivative orbit restarts from another prime, and from then on it
behaves towards the real orbit like the derivative orbit of a
neighbouring index (§4, §6.4).

Of the earlier structures the derivative map sees exactly those that
are made of prime steps: the pair $47\to71\to107$ is a piece of the
nine-cycle, the five-step square at 23 lands on that cycle, the single
one-step square of the earlier lists is the coupled cycle $\{3,4\}$, and return indices
whose orbit is prime throughout are fully coupled. Beyond that the
return indices and the square sources sit in the basins like their
neighbours, with the one unconfirmed deviation of §6.5.

## 9. Predeclared tests and changes after seeing data

The block `PREDECLARED` in the checker was written on 17 December 2026
before any of its statistics had been computed, and is reproduced
verbatim in the recorded output. It specifies tests A, B′, B (§4), C
(§6.4), D (§6.5), E1 (§5.4) and E2 (§5.5), with ranges, controls and
readings. Nothing in it was changed. Changes and additions made after
results had been seen:

1. **E2, second reference.** The exact bin means $D_i^{\rm bin}$ were
   added because the translate control is not a sample of random
   integers. The predeclared statistic and reading are reported next
   to it.
2. **E2, corrected prediction.** $\Delta_i'$ was written after
   $\Delta_i$ had turned out twice too large.
3. **Second range and larger prime table.** The tables were extended
   from $10^7$ to $3\cdot10^7$ to locate the earlier lists and to
   repeat test C. With primes tabulated below $2^{32}$ three starts of
   $DT_+$ were unresolved (21 585 573, 25 000 737, 29 687 828: their
   orbits reach an index $m$ with $(3P(m)+1)/2$ a prime above
   $2^{32}$). The table was extended to $2^{33}$, which resolves them.
   No count for $n\le10^7$ changed. E2 keeps its bound $2^{32}$.
4. **Test C.** The second range, the sum within classes of $v$ and the
   split by transient were added after the one-sign excess was seen.
5. **Test D.** The restriction to $s>600$ and the remark on four tests
   were added afterwards.
6. **Test B.** The count with $i=j$ was added to the predeclared
   variants.
7. **E1.** The largest score over steps 1 to 8 alone and the count of
   starts already on a cycle were added to explain the late scores.
8. **Bookkeeping.** Statistics of the graph "to $3\cdot10^7$" are taken
   over exactly the starts up to $3\cdot10^7$; decades of $n$ in the
   tables of §4 are $(10^{k-1},10^k]$. Neither enters a test.

## 10. Limits

- **Ranges.** Coupling lengths: $n\le10^8$. Tests A, B′, C, D, E1 and
  the censuses of §5 and §6: $n\le10^7$; test B: $n\le10^6$; test E2:
  $10^5$ orbits, 17 steps; the window of §5.2: $10^6$ integers near
  $10^8$; the graph of $DT_c$, the replication of test C and the
  location of the lists: $n\le3\cdot10^7$. Nothing is claimed outside.
- **Exactness.** Primes are tabulated below $2^{33}$. No value of
  $DT_c$ needed in any census lacked an exact index, no real orbit was
  cut, and no start up to $3\cdot10^7$ failed to reach a cycle; the
  recorded output lists these counts, all zero. A value with a prime
  factor above the table can only occur on the real side of tests A,
  B′, B, where it is larger than every index it is compared with. The
  E2 tuples dropped are counted in §5.5.
- **External inputs.** The return indices and the squares are read
  from the recorded outputs of the two earlier notes. The return
  indices are recomputed here. The squares are verified, not searched
  for: 259 and 307 records with an index above $3\cdot10^7$ are not
  verified, and none of them enters a test. Primality above the table
  uses Miller–Rabin with base sets known to be deterministic in the
  ranges used. The predictions of §3 and §7 assume the Bateman–Horn
  conjecture; the Euler products are cut at $10^8$, which changes them
  by less than $10^{-7}$ in relative size.
- **Independent checking.** The Python checker shares no code with the
  helper. On a small run ($n\le20\,000$, graphs to $30\,000$, coupling
  to $10^5$, test B to 3000) it recomputes every table, array and
  count of the helper and asserts equality. At full size it checks
  with its own sieve the valuations for all $n\le3\cdot10^7$, the
  indicators $\ell\ge1$, $\ell\ge2$, $\lambda\ge1$, $\lambda\ge2$ for
  all $n\le10^7$, 2000 values of $DT_c$ and about 390 complete orbits
  per sign, and all regression values. The remaining full-size counts
  rest on the helper.
- **Smallest unresolved cases.** None inside the ranges. The first
  objects not examined are $n=10^8+1$ for coupling and
  $n=3\cdot10^7+1$ for the graph. The smallest open statements: is
  there an $n$ with $\ell_c(n)\ge8$ (the prediction is 0.9 chains of
  7 steps up to $10^8$); and is the deviation of §6.5 for $c=-1$
  real.
- **Not done.** No search for later meetings beyond 6 derivative
  steps and 24 real steps (test B). No test of the secondary deviations of
  §6.5. No proof that the lists of cycles are complete or that orbits
  of $DT_c$ are bounded. The fates of test C use only the classes
  named there.

**Results that would change the conclusions.**

- A count for $d=0$ outside the like-for-like range **for both signs**
  in A, B′ or B on a longer range would end the null of §4. The
  nearest thing seen is the prime variant of B for $c=-1$.
- An excess of $X^2_0$ for $c=-1$ on a third range would make the
  excess of §6.4 a finding for that sign.
- More return indices are needed to settle §6.5; the 23 known for
  $c=-1$ below $2\cdot10^7$ cannot.
- A ratio in §3 drifting away from 1 on a longer range would
  contradict the heuristic used there; nothing here depends on it
  except the word "predicted".
- A start above $3\cdot10^7$ entering a new cycle would change the
  table of §6.1 and with it the classes of tests C and D.

## 11. Reproduce

~~~
python3 experiments/index_derivative_orbits.py > /tmp/index_derivative_orbits_results.json
cmp /tmp/index_derivative_orbits_results.json experiments/index_derivative_orbits_results.json
~~~

The checker needs Python 3.8 or later with numpy, and g++ with C++17.
It compiles the helper into a temporary directory, runs it on the
small and on the full range, and removes the directory at the end; the
directory holds about 1 GB while the checker runs. One run takes 3 min
40 s to 3 min 55 s on one core (217 s, 222 s and 235 s measured, with
other jobs on the machine); the helper takes about 2 min 30 s of it.
The helper peaks at 1.4 GB. The Python process peaks at 1.9 GB, after
the helper has ended. The last two runs, made with the final code,
gave byte-identical output, and the recorded file is that output. The
output contains floating-point sums rounded to six decimals, so
identity on another machine or compiler is not guaranteed. All counts
are integers.

`--reuse DIR` keeps the helper's output in `DIR` and reads it again on
the next run. It exists for development; the recorded file was made
without it.
