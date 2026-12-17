# The census of $DT_c$ and $D^2T_c$: where they increase and where their orbits go

17 December 2026 · read at commit `e7616ee`
· [Checker](../experiments/index_derivative_census.py)
· [Census helper](../experiments/index_derivative_census.cpp)
· [Recorded output](../experiments/index_derivative_census_results.json)
· [Index-derivative tower](Index-derivative-tower.md) · [Index ladders](Index-ladders.md)

Write $P(n)$ for the $n$th prime, $P(1)=2$, and $\pi$ for its inverse,
the prime-counting function. For $c=\pm1$ let $T_c(x)=x/2$ for even $x$
and $T_c(x)=(3x+c)/2$ for odd $x$. Let
$R(m)=\prod_{q^e\,\|\,m}\pi(q)^e$ be the product of the prime indices
of $m$; it is completely multiplicative with $R(2)=1$, $R(3)=2$ and
$R(P(n))=n$. As in [the tower note](Index-derivative-tower.md) §7,
$$
 DT_c(n)=R(3P(n)+c)\ \ (n\ge2),\qquad DT_c(1)=1,\qquad
 D^2T_c(n)=R\bigl(R(3P(P(n))+c)\bigr)\ \ (n\ge1).
$$

The tower note followed every start $n\le10^7$ of these four maps to a
cycle and left one statement as a census: beyond $n=43\,451$
($c=+1$) and $43\,424$ ($c=-1$) the only increases of $DT_c$ are the
ones forced by a prime value of $(3P(n)+c)/2$. This note does three
things.

- Sections 3 to 5 turn that statement into a theorem, with an explicit
  one-step bound and a description of the preimages of a value.
- Sections 6 to 8 extend the census to $10^9$ for $DT_c$ and to $10^8$
  for $D^2T_c$ and describe the basins.
- Section 9 says what is now known about fixed points and 2-cycles
  beyond the census.

Each statement is marked **proved**, **census** (true in a stated range
only) or **heuristic**. "Proved, using (B)" means: proved from the two
prime-counting bounds of §3, which are an external input above
$7.2\cdot10^{10}$ and a computation below. Nothing here is
claimed to be new; apart from the bounds of §3 I did not search the
literature. No statement concerns whether Collatz orbits terminate.

## 1. Results

| # | Statement | Status |
|---|---|---|
| 1 | For $n\ge2$ put $u=(3P(n)+c)/2$. Then $DT_c(n)>n$ exactly when $u$ is prime or $n$ lies in a finite set $E_c$; $E_+$ has 1 731 members, the largest $43\,451$, and $E_-$ has 1 737, the largest $43\,424$. The fixed points of $DT_+$ are 1 and 210; those of $DT_-$ are 1, 270 and $41\,643$. | Proved, using (B). Without external input: proved for $n\le3\,005\,969\,292$, computed directly for $n\le10^9$ |
| 2 | $DT_c(n)<3n/2$ for every $n\ge3$, and $DT_+(2)=3$. | Proved, using (B) |
| 3 | $DT_c$ never takes the value 2. The preimages of $v$ are the $n$ with $3P(n)+c=2^jm$, $m$ running over a finite set $M(v)$. For $c=+1$ every orbit that reaches 1 from a start $n\ge2$ passes through 3. | Proved |
| 4 | Every start $n\le10^9$ of $DT_c$ reaches one of the cycles already known: 5 for $c=+1$, 8 for $c=-1$. No start is unresolved and no new cycle appears. | Census |
| 5 | The share of each basin among the starts of a decade changes by at most 0.11 percentage points from one decade to the next from $10^6$ on; for $c=+1$ the shares in the last decade are 70.84 %, 24.44 %, 1.63 %, 3.08 % and 0.001 %. The distribution of the first orbit value $\le1000$ settles down: between the last two decades its total variation distance is 0.004. | Census; the predeclared predictions S1 and S2 of §10 held |
| 6 | Among the starts up to $10^9$ the longest transient is 62 ($c=+1$) and 55 ($c=-1$), and it grows by about 5 per decade; the largest value visited is $14\,845\,242\,666$ and $12\,063\,758\,901$; no orbit rises above 15.2 times its start. | Census; the predeclared prediction S3 of §10 held |
| 7 | 69 ($c=+1$) and 56 ($c=-1$) of the values $v\le1000$ have no preimage $n\le10^9$. Only $v=2$ is proved to have none. | Census; proved for $v=2$ |
| 8 | Every start $n\le10^8$ of $D^2T_c$ reaches $\{1,2\}$ or $\{5,6\}$ ($c=+1$), or $\{1\}$, $\{4\}$ or $\{12\}$ ($c=-1$). | Census |
| 9 | $D^2T_c(n)>n$ exactly when $u=(3P(P(n))+c)/2$ is prime and $\pi(u)$ is a prime or three times a prime, or $n$ is one of 17 ($c=+1$) or 16 ($c=-1$) listed numbers, the largest $3625$ and $3438$. $D^2T_c$ has no fixed point other than 1, 4, 12 for $c=-1$. | Proved, using (B), for $n>10^8$; census for $n\le10^8$ |
| 10 | A 2-cycle $\{a<b\}$ of $DT_c$ that is not one of the six known ones has $a>10^9$, and $(3P(b)+c)/2$ is $17q$ with $27.24\le\ln P(a)\le29.87$ or $19q$ with $39.73\le\ln P(a)\le43.44$, $q$ prime. | Proved, using (B) and the census; the two windows were not searched |
| 11 | Whether every orbit of $DT_c$ is bounded, and whether the lists of cycles are complete. | Open; see the tower note §7.3 |

## 2. Definitions

Throughout, $n\ge2$ in statements about $DT_c$, $p=P(n)$ and
$$
 u=u_c(n)=\frac{3p+c}{2}.
$$
Since $p$ is odd, $u$ is an integer, $u>p$, and $DT_c(n)=R(2u)=R(u)$.
Also $2u\equiv c\pmod 3$, so **3 never divides $u$**.

- $U_c=\{n\ge2:\ u_c(n)\text{ is prime}\}$, as in the tower note. For
  $n\in U_c$, $DT_c(n)=\pi(u)>n$.
- For an integer $v\ge2$ with largest prime factor $b$, the **shape**
  of $v$ is $v/b$. Shape 1 means prime; shape 5 means $v=5b$ with a
  prime $b\ge5$.
- $r(s)=R(s)/s$. It is multiplicative, with $r(2)=\tfrac12$,
  $r(3)=\tfrac23$, $r(5)=\tfrac35$, $r(7)=\tfrac47$.
- An **orbit** is $n,f(n),f(f(n)),\dots$ for $f=DT_c$ or $D^2T_c$. A
  **cycle** is listed in orbit order from its least member. The
  **basin** of a cycle is the set of starts whose orbit enters it. The
  **transient** of a start is its number of steps to the first cycle
  member; cycle members have transient 0.
- **Decade $k$** is the set of starts $10^{k-1}<n\le10^k$.
- The **entry** of a start is the first value $\le1000$ on its orbit,
  the start itself if it is $\le1000$. The threshold 1000 was fixed by
  the task before any data.
- The **first excursion** of a start $n$ is the part of its orbit
  before the first value below $n$.
- A **preimage** of $v$ is an $n$ with $DT_c(n)=v$. The **in-degree**
  of $v$ up to $N$ is the number of preimages $n\le N$.
- The **margin** of an inequality at a point is the difference of its
  two sides there, counted positive when the inequality holds.
- **The prime table** is the helper's table of all primes below
  $72\,005\,713\,919$ (§6.1). There are $3\,005\,969\,292$ of them.

## 3. The two prime-counting bounds

**(B1)** $\pi(x)\ge\dfrac{x}{\ln x-1}$ for $x\ge5393$.

**(B2)** $\pi(x)\le\dfrac{x}{\ln x-1.1}$ for $x\ge60\,184$.

Both are due to Dusart: P. Dusart, *Autour de la fonction qui compte
le nombre de nombres premiers*, thesis, Limoges 1998, Théorème 1.10,
restated in P. Dusart, *Estimates of some functions over primes
without R.H.*, arXiv:1002.0442 (2010), Theorem 6.9. **I could not open
either text from this session.** The inequalities and their ranges are
quoted at second hand from search results, and the theorem numbers
were not read in the originals. Three facts limit what rests on that
quotation.

1. **Only prime arguments are used.** Every proof below applies (B1)
   and (B2) at primes only.
2. **Both are verified on the prime table (computation).** The helper
   tests both for every real $x\le72\,005\,713\,919$. The right sides
   increase with $x$ and $\pi$ is a step function, so (B2) is tightest
   at a prime $q$ with index $k$, where it reads $q/k\ge\ln q-1.1$, and
   (B1) is tightest just below a prime, where it reads
   $q/(k-1)\le\ln q-1$. The primes up to $40\,001\,279$ are tested one
   by one. Above that, each block of 1920 integers is tested with the
   least and the largest possible value of each term. The stated
   ranges come out exactly: (B1) fails just below the prime 5393 and
   nowhere later, and (B2) fails at the prime $60\,169$ and nowhere
   later. The smallest margins are $0.00092$ for (B2), at $q=60\,223$,
   and $0.00044$ for (B1), just below $q=5399$; the block-wise margins
   are at least $0.030$ and $0.045$. The arithmetic is double
   precision, far finer than these margins.
3. **Above the prime table they follow from (D).** (D) is the external input
   of [Index ladders](Index-ladders.md) §3.2: for $k\ge688\,383$,
   $u(k)-0.1/\ln k\le P(k)/k\le u(k)$ with
   $u(k)=\ln k+\ln\ln k-1+(\ln\ln k-2)/\ln k$. (This $u(k)$ is the
   notation of that note and is not the $u$ of §2.)

**Lemma 0 (proved).** If (D) holds at an index $k\ge688\,383$, then
(B1) and (B2) hold at $x=P(k)$.

*Proof.* Put $\ell=\ln k$, $\lambda=\ln\ell$, $q=P(k)$, $g=q/k$, so
$\ln q=\ell+\ln g$. The function $g-\ln g$ increases for $g>1$.

(B2) at $q$ says $g-\ln g\ge\ell-1.1$. By (D),
$g\ge g_0:=\ell+\lambda-1+(\lambda-2.1)/\ell$, and
$\ln g_0=\lambda+\ln(1+s)$ with
$s=(\lambda-1)/\ell+(\lambda-2.1)/\ell^2$. With $\ln(1+s)\le s$,
$$
 g_0-\ln g_0-\ell+1.1\ \ge\ 0.1-\frac{1.1}{\ell}-\frac{\lambda-2.1}{\ell^2}.
$$
The last fraction is at most $\tfrac12e^{-5.2}<0.0028$ for every
$\ell$, and $1.1/\ell\le0.0819$ for $\ell\ge\ln 688\,383=13.44$. The
right side is at least $0.015$.

(B1) at $q$ says $g-\ln g\le\ell-1$. By (D), $g\le u(k)$, and
$\ln u(k)=\lambda+\ln(1+t)$ with
$t=(\lambda-1)/\ell+(\lambda-2)/\ell^2\in[0,\lambda/\ell]$. With
$\ln(1+t)\ge t-t^2/2$,
$$
 \ell-1-u(k)+\ln u(k)\ \ge\ \frac1\ell+\frac{\lambda-2}{\ell^2}-\frac{\lambda^2}{2\ell^2}
 =\frac1\ell\Bigl(1-\frac{(\lambda-1)^2+3}{2\ell}\Bigr),
$$
which is positive because $(\ln\ell-1)^2+3<2\ell$ for $\ell\ge13$. ∎

$P(688\,383)=10\,384\,261$ is far inside the prime table. So **the
external input of this note is (D) at the indices
$k>3\,005\,969\,292$**, the indices beyond the prime table. It is the
input the repository already uses, on a range that starts higher.

## 4. Where $DT_c$ increases

Put $C'=\dfrac{16\ln49}{49}=1.270798\ldots$ and
$\kappa=1+\ln\tfrac32=1.405465\ldots$.

**Lemma U (proved, using (B2)).** $R(v)\ln v\le C'v$ for every integer
$v\ge1$, with equality at $v=49$.

*Proof.* Induction on $v$. For a prime $v=q<60\,184$ the checker finds
$\max\pi(q)\ln q/q=1.255059$, at $q=113$. For a prime $q\ge60\,184$,
(B2) gives $\pi(q)\ln q/q\le\ln q/(\ln q-1.1)\le1.1111$. Let $v=ae$ be
composite with least prime factor $a$, so $e\ge a$. By induction
$R(e)\ln e\le C'e$, hence
$$
 R(v)\ln v=\pi(a)R(e)(\ln a+\ln e)\le C'\,e\,\pi(a)\Bigl(1+\frac{\ln a}{\ln e}\Bigr),
$$
and this is at most $C'ae$ as soon as
$\ln e\ge\pi(a)\ln a/(a-\pi(a))$.

- $a=2$: the condition is $e\ge2$.
- $a=3$: $e\ge9$. The other cases are $v=9,15,21$, with
  $R(v)\ln v/v=0.977,\ 1.083,\ 1.160$.
- $a=5$: $e\ge12$. The other cases are $v=25,35,55$: $1.159$,
  $1.219$, $1.093$.
- $a=7$: $e\ge14$. The other cases are $v=49,77,91$: $C'$, $1.128$,
  $1.190$.
- $a\ge11$: here $\pi(a)\le a/2$, so the condition is implied by
  $e\ge a$. (Primes above 3 are $\pm1$ modulo 6, so
  $\pi(x)\le x/3+2$, which is at most $x/2$ for $x\ge12$; and
  $\pi(11)=5$.) ∎

The checker also evaluates $R(v)\ln v/v$ for every $v\le3.1\cdot10^7$:
the maximum is $C'$ at 49 and the next largest value is $1.255059$.

**Theorem 1 (proved, using (B)).** Assume (B1) at every prime
$\ge5393$ and (B2) at every prime $\ge60\,184$. Let $n\ge2$ and let
$u=u_c(n)$ be composite.

- **(a)** If $u\ge U_A:=1\,877\,074$, then $DT_c(n)<n$.
- **(b)** For every composite $u$, $DT_c(n)<n$ unless $n\in E_c$,
  where $DT_c(n)>n$, or $n\in F_c$, where $DT_c(n)=n$. Here
  $F_+=\{210\}$, $F_-=\{270,\,41\,643\}$, and $E_+$, $E_-$ are finite
  sets with 1 731 and 1 737 members, the largest $43\,451$ and
  $43\,424$.

Together with $DT_c(n)=\pi(u)>n$ for prime $u$ this gives row 1 of §1.

*Proof of (a).* Let $b$ be the largest prime factor of $u$, $s=u/b\ge2$,
$x=\ln s$, $y=\ln b$. Then $3\nmid s$ and $DT_c(n)=R(s)\pi(b)$. Write
$p'=(2u-1)/3$; then $p=(2u-c)/3\ge p'$, and $x/(\ln x-1)$ increases
for $x>e^2$, so by (B1) at the prime $p$
$$
 n=\pi(p)\ \ge\ \frac{p}{\ln p-1}\ \ge\ \frac{p'}{\ln p'-1}\ >\ \frac{(2u-1)/3}{\ln u-\kappa}. \tag{1}
$$

*Case 1: $b\ge60\,184$.* By (B2), $\pi(b)\le b/(y-1.1)$. By (1) it is
enough that $R(s)\,b/(y-1.1)\le\frac{2u-1}{3}/(x+y-\kappa)$, that is
$$
 \tfrac32\,r(s)\,(x+y-\kappa)\ \le\ \Bigl(1-\frac1{2u}\Bigr)(y-1.1). \tag{2}
$$
The difference of the two sides of (2) increases with $y$ whenever
$\tfrac32r(s)<1-\tfrac1{2u}$, so it is enough to test the least $y$.

- $s=2$ and $s=4$: (2) holds at $y=\ln60\,184$ with margins $2.19$ and
  $5.79$.
- $s=7$: (2) holds at $y=\ln60\,184=11.00516$ with margin $0.0089$.
- $s\ge8$: then $r(s)\le\tfrac6{13}$. (A prime $s\ge17$ has
  $\pi(s)/s\le\tfrac13+\tfrac2{17}<\tfrac6{13}$, the primes 11 and 13
  give $\tfrac5{11}$ and $\tfrac6{13}$, and a composite $s$ prime to 3
  gives at most $(\tfrac35)^2$.) By Lemma U, $r(s)\,x\le C'$. So the
  left side of (2) is at most $\tfrac32C'+\tfrac9{13}(y-\kappa)$, and
  (2) holds at $y=\ln60\,184$ with margin $1.35$.
- $s=5$: (2) reads $0.9\,(\ln5+y-\kappa)\le(1-\tfrac1{10b})(y-1.1)$ and
  holds exactly for $y\ge12.835786$, that is for $b\ge375\,415$. Every
  $u=5b\ge1\,877\,074$ has such a $b$.

*Case 2: $b<60\,184$.* Put
$\alpha=\min\ln(q/\pi(q))/\ln q$ over the primes $q<60\,184$, $q\ne3$;
the checker finds $\alpha=0.208344$, attained at $q=60\,169$. Then
$\pi(q)\le q^{1-\alpha}$ for every prime factor $q$ of $u$, so
$DT_c(n)=R(u)\le u^{1-\alpha}$. By (1) it is enough that
$u^{1-\alpha}<p'/(\ln p'-1)$. The logarithm of the ratio of the two
sides increases with $u$ once $\ln p'>1+1/\alpha$, and the inequality
holds for $u\ge1\,424\,329$.

So $R(u)<n$ for every composite $u\ge1\,877\,074$. ∎

*Proof of (b).* (a) covers $u\ge U_A$, that is $n\ge96\,562$. Below
that the statement is a finite computation, done twice. The Python
part of the checker tabulates $R$ and $\pi$ up to $3.1\cdot10^7$. It
finds 17 618 composite $u$ prime to 3 with
$R(u)\ge\pi\bigl(\lfloor(2u-1)/3\rfloor\bigr)$, the largest
$u=789\,535$. That is below $U_A$, so the Python table and the analytic
argument overlap on $[1\,877\,074,\ 3.1\cdot10^7]$. It then lists the
$n\le1\,299\,709$ with $u$ composite and $DT_c(n)\ge n$: these are
$E_c$ and $F_c$. The helper finds the same sets, with the same counts
by shape. ∎

**What the sets $E_c$ look like (computation).** By shape of $u$:

| Shape of $u$ | 5 | 7 | 11 | 13 | 17 | 19 | 23 | 25 | other |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $E_+$: members | 1 388 | 313 | 4 | 7 | 4 | 3 | 1 | 3 | 8 |
| $E_+$: largest $n$ | 43 451 | 12 808 | 94 | 371 | 144 | 207 | 120 | 76 | 164 |
| $E_-$: members | 1 393 | 319 | 5 | 5 | 3 | 3 | 1 | 1 | 7 |
| $E_-$: largest $n$ | 43 424 | 12 691 | 145 | 316 | 160 | 221 | 71 | 66 | 252 |

The other shapes are 29, 31, 35, 49, 65 for $c=+1$ and 31, 35, 49, 91,
343 for $c=-1$. The proof shows why shape 5 lasts longest: it is the
only shape for which (2) needs $b$ far above $60\,184$.

**Which part rests on what.**

| Range of $n$ | What is used |
|---|---|
| $n\le10^9$ | Nothing external. The helper computed every $DT_c(n)$: no increase with $u$ composite beyond $E_c$ and no fixed point beyond $F_c$ (census; prediction S4 of §10). |
| $n\le3\,005\,969\,292$ | The proof above. It uses (B1) at $P(n)$ and (B2) at primes below $P(n)$. These lie in the prime table, where both bounds are verified. Nothing external. |
| all $n$ | The proof above with (B1), (B2) at all primes: an external input above the prime table, by Lemma 0 the input (D). |

**Corollary 1 (proved, using (B)).** The fixed points of $DT_+$ are 1
and 210. The fixed points of $DT_-$ are 1, 270 and $41\,643$.

**Theorem 2 (proved, using (B)).** $DT_c(n)<\tfrac32n$ for every
$n\ge3$. For $n=2$: $DT_+(2)=3$ and $DT_-(2)=1$.

*Proof.* If $u$ is composite then $DT_c(n)\le n$ by Theorem 1, except
on $E_c$, where $n\le43\,451$. If $u$ is prime and $u\ge60\,184$, then
$p\ge40\,123$. By (B2) at $u$ and (B1) at $p$,
$DT_c(n)/n\le(u/p)\,(\ln p-1)/(\ln u-1.1)$. Here
$u/p\le\tfrac32(1+\tfrac1{3p})$ and
$\ln u\ge\ln p+\ln\tfrac32-\tfrac2{3p}$, so $\ln u-1.1\ge\ln p-0.6946$
and
$$
 \frac{DT_c(n)}{n}\ \le\ \frac32\Bigl(1+\frac1{3p}\Bigr)\frac{\ln p-1}{\ln p-0.6946}\ <\ \frac32 ,
$$
the last step because $(\ln p-1)/(3p)<0.3054$.
The cases left have $n\le43\,451$. The checker tests $2\,DT_c(n)<3n$
for every $3\le n\le1\,299\,709$. ∎

The bound is approached but not attained. Up to $10^9$ the largest
ratio is $1\,472\,903\,217/999\,438\,685=1.47373$ for $c=+1$ and
$1\,472\,903\,298/999\,438\,738=1.47373$ for $c=-1$ (census). For
prime $u$ the proof gives the two-sided estimate
$$
 \frac32\Bigl(1-\frac{0.5055}{\ln p-0.5945}-\frac1{3p}\Bigr)\ \le\ \frac{DT_c(n)}{n}\ <\ \frac32 ,\qquad p=P(n)\ge60\,184, \tag{3}
$$
whose left half uses (B1) at $u$ and (B2) at $p$. So on $U_c$ the
ratio tends to $\tfrac32$ (proved, using (B)); whether $U_c$ is
infinite is open.

## 5. Small values and preimages

**Proposition 3 (proved).**

- **(a)** $DT_c(n)=v$ exactly when $3P(n)+c=2^jm$ with $j\ge1$, $m$
  odd, and $R(m)=v$. Such $m$ are prime to 3, so they are the
  products $P(i_1)\cdots P(i_t)$ with all $i_\nu\ge3$ and
  $i_1\cdots i_t=v$. They form a finite set $M(v)$.
- **(b)** $DT_c(n)\ne2$ for every $n$: $M(2)$ is empty, because the
  only prime with index 2 is 3.
- **(c)** $DT_+(n)=1$ only for $n=1$ and $n=3$. So every orbit of
  $DT_+$ that reaches 1 from a start other than 1 and 3 ends
  $\dots\to x\to3\to1$ with $P(x)=(5\cdot2^j-1)/3$, $j$ odd.
  $DT_-(n)=1$ exactly for $n=1$ and for the $n$ with
  $P(n)=(2^j+1)/3$.
- **(d)** For $c=+1$ and $v=16$, $M(16)=\{49,53\}$. The member 49
  gives no preimage: $(49\cdot4^i-1)/3=(7\cdot2^i-1)(7\cdot2^i+1)/3$
  is composite for $i\ge1$. So 16 has a preimage exactly if
  $(53\cdot2^j-1)/3$ is prime for some odd $j$.

*Proof.* (a) $R(2^jm)=R(m)$, $3\nmid3P(n)+c$, and $R$ of a product of
primes is the product of their indices; index 1 is the prime 2 and
index 2 is the prime 3. (b) follows. (c) $M(1)=\{1\}$, so $DT_c(n)=1$
means $3P(n)+c=2^j$. For $c=+1$, $j=2i$ is even and
$P(n)=(2^i-1)(2^i+1)/3$ is prime only for $i=2$, where it is $5=P(3)$.
$M(3)=\{5\}$ gives the form of $P(x)$. (d) $16=16=4\cdot4$ are the
only factorisations into factors $\ge3$, and $P(16)=53$, $P(4)^2=49$. ∎

**Census.** Up to $n=1\,299\,709$ the preimages of 3 under $DT_+$ are
$2,6,16,147,480,19\,478,249\,842,908\,940$, and the in-degree of 3 up
to $10^9$ is 8, so there is no further one below $10^9$. About 70.8 %
of all starts up to $10^9$ pass through these eight numbers. For $c=-1$
the in-degree of 1 up to $10^9$ is 10: the start 1 and the indices of
the nine primes $(2^j+1)/3$ with $j\le31$.

## 6. The census of $DT_c$ to $10^9$

### 6.1 How it was done

The helper holds the prime table as a bitmap of the primes below
$72\,005\,713\,919$, in which $\pi(x)$ and $P(k)$ are exact lookups. It visits the primes
$p=P(n)$ in order and factors every $(3p+c)/2$ by a sieve over the
residue classes of $p$. The starts are handled in increasing order. If
$DT_c(n)<n$ the start inherits the record of $DT_c(n)$. Otherwise its
orbit is followed, value by value, until it falls below $n$ or closes a
cycle. Values above the prime table are handled by an on-demand sieve
that continues the table and keeps only the number of primes in each
block; primality there is decided by a Miller–Rabin test followed by
trial division up to the square root, so nothing rests on a
probabilistic test.

**No orbit is cut silently.** A start is counted as unresolved if its
first excursion needs a prime above $4\cdot10^{12}$ or has 4000 steps.
The count of unresolved starts is **0** for both signs. The largest
prime needed anywhere was $380\,362\,331\,411$.

Checks made in every run:

- $\pi(10^3)=168$, $\pi(10^6)=78\,498$, $\pi(10^9)=50\,847\,534$ and
  $\pi(10^{10})=455\,052\,511$ from the prime table,
  $\pi(10^{11})=4\,118\,054\,813$ through the on-demand sieve, and
  $\pi(10^9)$ once more through the on-demand sieve of a run with a
  small table;
- $P(\pi(q))=q$ at 200 000 pseudo-random indices;
- a Python reference that shares no code with the helper: $DT_c(n)$
  for $n\le1\,299\,709$ and $D^2T_c(n)$ for $n\le10^5$, and a full
  census of the starts $\le10^5$ and $\le10^4$;
- a small helper run to $10^6$ whose table ends at $3.9\cdot10^7$, so
  that it works mostly above its table. It agrees with the Python
  reference on everything they share, and the main run agrees with it
  on every decade up to $10^6$;
- the regression anchors of the tower note at $10^6$ and $10^7$.

### 6.2 Cycles and basins (census)

Every start $n\le10^9$ reaches one of the cycles below. The columns
give the number of starts $n\le10^k$ in the basin.

**$c=+1$**

| Cycle | $10^{3}$ | $10^{4}$ | $10^{5}$ | $10^{6}$ | $10^{7}$ | $10^{8}$ | $10^{9}$ | Longest transient | Least start attaining it |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 654 | 7 012 | 70 409 | 708 406 | 7 086 213 | 70 880 117 | 708 433 796 | 62 | 637 261 596 |
| 15, 20, 28, 36, 49, 55, 44, 30, 21 | 271 | 2 492 | 25 096 | 244 958 | 2 443 819 | 24 415 815 | 244 420 123 | 45 | 642 907 678 |
| 27, 33 | 36 | 197 | 1 699 | 16 315 | 162 465 | 1 631 304 | 16 322 993 | 37 | 913 579 226 |
| 210 | 39 | 297 | 2 789 | 30 294 | 307 382 | 3 071 889 | 30 815 056 | 37 | 767 565 063 |
| 4592, 6607 | 0 | 2 | 7 | 27 | 121 | 875 | 8 032 | 12 | 831 925 413 |

**$c=-1$**

| Cycle | $10^{3}$ | $10^{4}$ | $10^{5}$ | $10^{6}$ | $10^{7}$ | $10^{8}$ | $10^{9}$ | Longest transient | Least start attaining it |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 639 | 6 111 | 60 743 | 604 769 | 6 047 496 | 60 538 358 | 605 076 558 | 55 | 954 881 940 |
| 3, 4 | 108 | 1 027 | 10 201 | 102 613 | 1 017 643 | 10 180 715 | 102 086 368 | 39 | 660 334 806 |
| 7, 9 | 31 | 470 | 5 705 | 57 830 | 584 775 | 5 875 022 | 58 719 287 | 42 | 774 949 157 |
| 12, 15 | 32 | 298 | 3 087 | 28 644 | 286 375 | 2 856 107 | 28 553 411 | 33 | 403 468 711 |
| 30, 36 | 18 | 195 | 1 720 | 16 939 | 166 264 | 1 650 152 | 16 486 700 | 33 | 447 257 495 |
| 57, 66, 72 | 157 | 1 827 | 17 836 | 181 637 | 1 821 320 | 18 142 882 | 181 467 089 | 50 | 746 925 874 |
| 270 | 15 | 72 | 707 | 7 535 | 75 746 | 753 109 | 7 575 272 | 30 | 902 671 195 |
| 41643 | 0 | 0 | 1 | 33 | 381 | 3 655 | 35 315 | 15 | 725 265 804 |

### 6.3 Extremes (census)

"Largest value" is the largest value on any orbit from a start
$\le10^k$; "largest ratio" is the largest (orbit maximum)/(start). Both
are attained on a first excursion, because a later maximum belongs to
a smaller start with a larger ratio.

**$c=+1$**

| Starts up to | Longest transient | Least start | Largest value | Least start | Largest ratio | Start |
|---|---:|---:|---:|---:|---:|---:|
| $10^{3}$ | 28 | 830 | 3 458 | 830 | 5.0000 | 11 |
| $10^{4}$ | 36 | 8 792 | 80 016 | 8 677 | 9.2216 | 8 677 |
| $10^{5}$ | 42 | 78 322 | 406 192 | 72 120 | 9.2216 | 8 677 |
| $10^{6}$ | 47 | 890 989 | 5 860 270 | 874 112 | 9.2216 | 8 677 |
| $10^{7}$ | 52 | 9 805 380 | 62 054 841 | 9 103 229 | 14.5757 | 2 667 203 |
| $10^{8}$ | 57 | 31 442 585 | 985 500 417 | 96 888 873 | 14.5757 | 2 667 203 |
| $10^{9}$ | 62 | 637 261 596 | 14 845 242 666 | 977 345 989 | 15.1893 | 977 345 989 |

**$c=-1$**

| Starts up to | Longest transient | Least start | Largest value | Least start | Largest ratio | Start |
|---|---:|---:|---:|---:|---:|---:|
| $10^{3}$ | 28 | 917 | 2 771 | 516 | 5.3702 | 516 |
| $10^{4}$ | 32 | 7 279 | 25 692 | 7 080 | 6.1356 | 1 593 |
| $10^{5}$ | 38 | 81 116 | 330 326 | 73 650 | 6.1356 | 1 593 |
| $10^{6}$ | 43 | 804 544 | 5 518 533 | 823 559 | 7.3490 | 126 759 |
| $10^{7}$ | 47 | 8 728 144 | 96 321 075 | 9 609 197 | 10.0238 | 9 609 197 |
| $10^{8}$ | 50 | 67 965 130 | 685 998 204 | 99 349 941 | 10.1223 | 42 272 172 |
| $10^{9}$ | 55 | 954 881 940 | 12 063 758 901 | 795 073 572 | 15.1731 | 795 073 572 |

The largest value for $c=+1$ is $\pi(380\,362\,331\,411)$. By Theorem
2 a ratio of 15.19 needs at least seven increases, since
$1.5^6<15.19$.

### 6.4 Increases and mean logarithm by decade (census)

"Above" counts the $n$ of the decade with $DT_c(n)>n$; "in $U_c$" those
with $u$ prime; the mean is of $\ln(DT_c(n)/n)$ over the decade.

| Decade | Starts | Above, $c=+1$ | in $U_+$ | not in $U_+$ | Share above | Mean ln | Above, $c=-1$ | in $U_-$ | not in $U_-$ | Share above | Mean ln |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9 | 5 | 4 | 1 | 55.56 % | $-0.1292$ | 4 | 3 | 1 | 44.44 % | $-0.2635$ |
| 2 | 90 | 47 | 20 | 27 | 52.22 % | $-0.2591$ | 43 | 17 | 26 | 47.78 % | $-0.3002$ |
| 3 | 900 | 238 | 142 | 96 | 26.44 % | $-0.5066$ | 221 | 127 | 94 | 24.56 % | $-0.5085$ |
| 4 | 9 000 | 1 647 | 1 109 | 538 | 18.30 % | $-0.7356$ | 1 599 | 1 040 | 559 | 17.77 % | $-0.7417$ |
| 5 | 90 000 | 9 766 | 8 697 | 1 069 | 10.85 % | $-0.9834$ | 9 686 | 8 629 | 1 057 | 10.76 % | $-0.9848$ |
| 6 | 900 000 | 73 618 | 73 618 | 0 | 8.180 % | $-1.2204$ | 73 606 | 73 606 | 0 | 8.178 % | $-1.2209$ |
| 7 | 9 000 000 | 639 305 | 639 305 | 0 | 7.103 % | $-1.4483$ | 639 413 | 639 413 | 0 | 7.105 % | $-1.4487$ |
| 8 | 90 000 000 | 5 647 251 | 5 647 251 | 0 | 6.275 % | $-1.6656$ | 5 646 191 | 5 646 191 | 0 | 6.274 % | $-1.6656$ |
| 9 | 900 000 000 | 50 650 423 | 50 650 423 | 0 | 5.628 % | $-1.8725$ | 50 650 127 | 50 650 127 | 0 | 5.628 % | $-1.8725$ |

Over $2\le n\le10^9$: $57\,022\,300$ increases for $c=+1$, of which
$57\,020\,569$ in $U_+$ and 1 731 in $E_+$; $57\,020\,890$ for $c=-1$,
of which $57\,019\,153$ in $U_-$ and 1 737 in $E_-$. The mean of
$\ln(DT_c(n)/n)$ over $2\le n\le10^9$ is $-1.8494$ for both signs. From
decade 6 to decade 9 the mean of a decade falls by $0.23$, $0.22$ and
$0.21$. No model of this drift is offered here.

## 7. Structure of the basins

### 7.1 Shares by decade (census)

Share of each basin among the starts of decade $k$, in percent.

**$c=+1$**

| Cycle | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 70.6444 | 70.4411 | 70.8886 | 70.8645 | 70.8821 | 70.8393 |
| 15, 20, 28, 36, 49, 55, 44, 30, 21 | 24.6778 | 25.1156 | 24.4291 | 24.4318 | 24.4133 | 24.4449 |
| 27, 33 | 1.7889 | 1.6689 | 1.6240 | 1.6239 | 1.6320 | 1.6324 |
| 210 | 2.8667 | 2.7689 | 3.0561 | 3.0788 | 3.0717 | 3.0826 |
| 4592, 6607 | 0.0222 | 0.0056 | 0.0022 | 0.0010 | 0.0008 | 0.0008 |

**$c=-1$**

| Cycle | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 60.8000 | 60.7022 | 60.4473 | 60.4747 | 60.5454 | 60.5042 |
| 3, 4 | 10.2111 | 10.1933 | 10.2680 | 10.1670 | 10.1812 | 10.2117 |
| 7, 9 | 4.8778 | 5.8167 | 5.7917 | 5.8549 | 5.8781 | 5.8716 |
| 12, 15 | 2.9556 | 3.0989 | 2.8397 | 2.8637 | 2.8553 | 2.8553 |
| 30, 36 | 1.9667 | 1.6944 | 1.6910 | 1.6592 | 1.6488 | 1.6485 |
| 57, 66, 72 | 18.5556 | 17.7878 | 18.2001 | 18.2187 | 18.1351 | 18.1471 |
| 270 | 0.6333 | 0.7056 | 0.7587 | 0.7579 | 0.7526 | 0.7580 |
| 41643 | 0.0000 | 0.0011 | 0.0036 | 0.0039 | 0.0036 | 0.0035 |

From decade 6 on no share moves by more than 0.11 percentage points
from one decade to the next; the largest move is 0.101, for $\{3,4\}$
between decades 6 and 7. The movements are still far larger than the
standard deviation of a share of 900 million independent starts, which
is below 0.002 points. The starts are not independent: many orbits
merge early.

### 7.2 The shares come from the entry distribution (census)

Let $E_k(e)$ be the fraction of the starts of decade $k$ whose entry
is $e$. A start above 1000 with entry $e$ lies in the basin of $e$.
So, exactly,
$$
 \text{share}_k(C)=\sum_{e\le1000,\ e\in\text{basin}(C)}E_k(e)\ +\ \epsilon_k(C),
$$
where $\epsilon_k(C)$ is the fraction of starts whose orbit never goes
below 1001; it is nonzero only for the cycles $\{4592,6607\}$ and
$\{41\,643\}$, and is 0.0008 % and 0.0035 % in decade 9. The shares of
§7.1 are therefore explained by two things: which small numbers lie in
which basin, and how $E_k$ weights them.

**$E_k$ settles down.** The total variation distance
$TV_k=\tfrac12\sum_e\lvert E_k(e)-E_{k-1}(e)\rvert$ is

| $k$ | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|
| $TV_k$, $c=+1$ | 0.1773 | 0.0631 | 0.0221 | 0.0085 | 0.0040 |
| $TV_k$, $c=-1$ | 0.1769 | 0.0594 | 0.0237 | 0.0093 | 0.0037 |

From one decade to the next it is multiplied by a factor between 0.33 and 0.48.

**$E_k$ is concentrated and uneven.** In decade 9, for $c=+1$, 871 of
the numbers up to 1000 occur as an entry. The ten commonest carry
17.4 % of the starts and the hundred commonest 71.8 %. The ten
commonest are 756 (2.70 %), 432 (2.60 %), 420, 258, 549, 378, 972, 816,
768 and 468, all in the basin of 1. For $c=-1$, 883 numbers occur; the
ten commonest carry 17.3 % and the hundred commonest 72.1 %. They are
806 (2.96 %, basin of $\{7,9\}$), 900 (2.46 %, basin of 1), 960
(basin of $\{57,66,72\}$), 103, 76, 867, 864, 294, 420 and 729.

**The weighting matters.** Counting the numbers up to 1000 without
weights gives different shares from the ones observed:

| $c=+1$ | 1 | 15, … | 27, 33 | 210 |
|---|---:|---:|---:|---:|
| Numbers $\le1000$ in the basin | 65.4 % | 27.1 % | 3.6 % | 3.9 % |
| The same weighted by $E_9$ | 70.84 % | 24.44 % | 1.63 % | 3.08 % |

| $c=-1$ | 1 | 3, 4 | 7, 9 | 12, 15 | 30, 36 | 57, 66, 72 | 270 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Numbers $\le1000$ in the basin | 63.9 % | 10.8 % | 3.1 % | 3.2 % | 1.8 % | 15.7 % | 1.5 % |
| The same weighted by $E_9$ | 60.50 % | 10.21 % | 5.87 % | 2.86 % | 1.65 % | 18.15 % | 0.76 % |

For example the basin of $\{7,9\}$ holds 3.1 % of the numbers up to
1000 but 5.87 % of the starts of decade 9, and half of the 5.87 % comes
from the single entry 806.

**Heuristic, with a check.** An entry collects more starts when it has
more preimages above 1000. This was put as a prediction before the
number was computed (S6 of §10): the Spearman rank correlation, that
is the correlation of the ranks, over $e\le1000$, between $E_9(e)$ and
the number of preimages $w$ of $e$ with $1000<w\le10^9$, is at least
0.4. Observed: 0.75 for $c=+1$ and 0.77 for $c=-1$. The
prediction held. A rank correlation says that the two orderings agree;
it does not say why. Of the numbers up to 1000, 99 ($c=+1$) and 79
($c=-1$) have no preimage $w$ with $1000<w\le10^9$, and none of them
is the entry of a start of decade 9.

### 7.3 In-degrees and values without a preimage (census)

In-degrees up to $10^9$ of the first twelve values:

| $v$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $c=+1$ | 2 | 0 | 8 | 5 | 5 | 6 | 2 | 3 | 3 | 2 | 3 | 5 |
| $c=-1$ | 10 | 0 | 5 | 3 | 1 | 3 | 2 | 2 | 7 | 2 | 3 | 4 |

Number of values $v\le V$ with no preimage $n\le10^9$, and the largest
in-degree among $v\le V$ with the value that has it:

| $V$ | none, $c=+1$ | largest, $c=+1$ | none, $c=-1$ | largest, $c=-1$ |
|---|---:|---:|---:|---:|
| $10^{2}$ | 7 | 18 at 72 | 3 | 20 at 36 |
| $10^{3}$ | 69 | 70 at 900 | 56 | 76 at 720 |
| $10^{4}$ | 826 | 333 at 8 640 | 848 | 312 at 8 640 |
| $10^{5}$ | 10 632 | 1 321 at 90 720 | 10 775 | 1 347 at 90 720 |
| $10^{6}$ | 141 105 | 4 820 at 907 200 | 141 116 | 4 750 at 907 200 |
| $10^{7}$ | 1 993 231 | 10 849 at 9 979 200 | 1 995 387 | 10 768 at 9 979 200 |

The values $v\le1000$ without a preimage $n\le10^9$ are

- $c=+1$: 2, 16, 29, 41, 62, 74, 82, 103, 131, 149, 151, 155, 157, 193,
  206, 223, 241, 242, 253, 271, 302, 353, 359, 367, 382, 397, 401, 439,
  443, 457, 461, 463, 467, 482, 499, 547, 554, 559, 569, 577, 604, 607,
  629, 641, 647, 662, 679, 687, 701, 718, 758, 766, 773, 794, 809, 823,
  827, 835, 838, 859, 878, 898, 914, 953, 958, 961, 973, 977, 997;
- $c=-1$: 2, 26, 62, 106, 109, 127, 146, 173, 181, 218, 229, 307, 313,
  334, 353, 358, 367, 379, 386, 397, 475, 479, 482, 491, 521, 535, 538,
  562, 587, 601, 626, 659, 674, 679, 706, 709, 717, 719, 733, 761, 794,
  809, 817, 821, 842, 902, 907, 914, 934, 941, 947, 955, 967, 977, 979,
  989.

These lists depend on the bound $10^9$: by Proposition 3(a) a value $v$
has a preimage as soon as $(2^jm-c)/3$ is prime for some $m\in M(v)$
and some $j$, and larger $j$ lie outside the census. The number of
values $v\le1000$ without a preimage $n\le10^k$ is

| $k$ | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|---:|
| $c=+1$ | 492 | 223 | 140 | 105 | 90 | 78 | 69 |
| $c=-1$ | 507 | 219 | 137 | 106 | 88 | 67 | 56 |

For $c=+1$, 21 values $v\le1000$ have their least preimage above $10^7$,
and for $c=-1$, 32. The largest least preimages are $n=746\,617\,463$
for $v=806$ ($c=+1$) and $n=960\,978\,843$ for $v=541$ ($c=-1$). Only
$v=2$ is proved to have no preimage.

The values with many preimages are those with many factorisations into
factors $\ge3$, such as $9\,979\,200=11!/4$: each factorisation gives
a member of $M(v)$.

### 7.4 Transients (census)

Mean and standard deviation of the transient over the starts of decade
$k$, and the longest transient among the starts $n\le10^k$.

| $k$ | Mean, $c=+1$ | SD | Longest | Mean, $c=-1$ | SD | Longest |
|---|---:|---:|---:|---:|---:|---:|
| 3 | 11.33 | 6.00 | 28 | 10.97 | 5.76 | 28 |
| 4 | 15.39 | 6.32 | 36 | 14.30 | 5.96 | 32 |
| 5 | 17.84 | 6.52 | 42 | 16.77 | 6.11 | 38 |
| 6 | 19.78 | 6.57 | 47 | 18.69 | 6.24 | 43 |
| 7 | 21.39 | 6.62 | 52 | 20.32 | 6.31 | 47 |
| 8 | 22.77 | 6.68 | 57 | 21.70 | 6.37 | 50 |
| 9 | 23.99 | 6.72 | 62 | 22.92 | 6.42 | 55 |

For both signs the mean grows by 1.38 from decade 7 to decade 8 and by
1.22 from decade 8 to decade 9, and the spread hardly changes. The most
frequent transient in decade 9 is 23 for $c=+1$ and 25 for $c=-1$; the
histograms of decade 9 are in the recorded output. The longest
transient grows by about 5 per decade. A straight line fitted to the
values for $10^3,\dots,10^7$ has slope 5.9 ($c=+1$) and 4.9 ($c=-1$)
and overshoots the values at $10^8$ and $10^9$ by 1.7 and 2.6, and by
2.3 and 2.2 (prediction S3 of §10).

## 8. The second derivative $D^2T_c$

### 8.1 Census to $10^8$

Every start $n\le10^8$ reaches one of the five cycles of the tower
note. None is unresolved.

| Map | Cycle | $10^{3}$ | $10^{4}$ | $10^{5}$ | $10^{6}$ | $10^{7}$ | $10^{8}$ | Longest transient | Least start attaining it |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| $D^2T_+$ | 1, 2 | 502 | 5 556 | 55 997 | 565 242 | 5 649 143 | 56 477 060 | 14 | 17 509 939 |
| | 5, 6 | 498 | 4 444 | 44 003 | 434 758 | 4 350 857 | 43 522 940 | 14 | 12 070 810 |
| $D^2T_-$ | 1 | 297 | 2 926 | 28 771 | 283 483 | 2 808 981 | 28 115 094 | 15 | 24 848 787 |
| | 4 | 624 | 6 302 | 62 785 | 632 323 | 6 347 347 | 63 420 315 | 18 | 69 407 689 |
| | 12 | 79 | 772 | 8 444 | 84 194 | 843 672 | 8 464 591 | 12 | 34 965 836 |

Shares by decade, in percent:

| Cycle | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|
| $D^2T_+$: 1, 2 | 56.1556 | 56.0456 | 56.5828 | 56.4878 | 56.4755 |
| $D^2T_+$: 5, 6 | 43.8444 | 43.9544 | 43.4172 | 43.5122 | 43.5245 |
| $D^2T_-$: 1 | 29.2111 | 28.7167 | 28.3013 | 28.0611 | 28.1179 |
| $D^2T_-$: 4 | 63.0889 | 62.7589 | 63.2820 | 63.5003 | 63.4144 |
| $D^2T_-$: 12 | 7.7000 | 8.5244 | 8.4167 | 8.4386 | 8.4677 |

| Starts up to | Largest value, $c=+1$ | Start | Largest ratio | Start | Largest value, $c=-1$ | Start | Largest ratio | Start |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| $10^{6}$ | 1 994 610 | 971 840 | 2.9218 | 400 824 | 1 957 876 | 954 082 | 2.0521 | 954 082 |
| $10^{7}$ | 20 754 863 | 9 995 973 | 2.9218 | 400 824 | 20 751 261 | 9 994 221 | 2.0763 | 9 994 221 |
| $10^{8}$ | 209 447 716 | 99 981 847 | 3.0213 | 42 575 517 | 208 933 071 | 99 736 887 | 3.0095 | 21 423 477 |

The mean transient in decade 8 is 6.18 ($c=+1$) and 6.50 ($c=-1$).
The entry distribution converges more slowly than for $DT_c$: the
total variation distance between decades 7 and 8 is 0.024 and 0.025,
and in decade 8 all 1000 ($c=+1$) and 999 ($c=-1$) of the numbers up to
1000 occur as entries. The mean of $\ln(D^2T_c(n)/n)$ over
$n\le10^8$ is $-5.2101$ for both signs.

### 8.2 Which starts increase

For $n\ge1$ put $m=P(n)$, $p=P(m)$, $u=(3p+c)/2$, so that
$D^2T_c(n)=R(DT_c(m))$ and $DT_c(m)=R(u)$. Say that $n$ is of

- **class A** if $u$ is prime and $\pi(u)$ is prime;
- **class B** if $u$ is prime and $\pi(u)=3q$ with $q$ prime.

Class A is the sufficient condition proved in the tower note §7.2:
there $D^2T_c(n)=\pi(\pi(u))>n$. The classes were defined after the
census to $10^7$ had been seen.

**Census.** For $n\le10^8$:

| Decade | Starts | Above, $c=+1$ | class A | class B | other | Share above | Above, $c=-1$ | class A | class B | other | Share above |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9 | 2 | 1 | 1 | 0 | 22.22 % | 0 | 0 | 0 | 0 | 0 % |
| 2 | 90 | 4 | 1 | 1 | 2 | 4.44 % | 6 | 2 | 0 | 4 | 6.67 % |
| 3 | 900 | 22 | 11 | 4 | 7 | 2.44 % | 17 | 12 | 1 | 4 | 1.89 % |
| 4 | 9 000 | 122 | 76 | 38 | 8 | 1.356 % | 120 | 85 | 27 | 8 | 1.333 % |
| 5 | 90 000 | 700 | 533 | 167 | 0 | 0.778 % | 699 | 518 | 181 | 0 | 0.777 % |
| 6 | 900 000 | 5 220 | 3 877 | 1 343 | 0 | 0.580 % | 5 272 | 3 923 | 1 349 | 0 | 0.586 % |
| 7 | 9 000 000 | 40 194 | 29 535 | 10 659 | 0 | 0.447 % | 40 272 | 29 822 | 10 450 | 0 | 0.447 % |
| 8 | 90 000 000 | 315 494 | 233 452 | 82 042 | 0 | 0.351 % | 317 438 | 234 733 | 82 705 | 0 | 0.353 % |

In total $361\,759$ increases for $c=+1$ ($267\,487$ of class A,
$94\,255$ of class B, 17 other; the start 1 is of class A) and
$363\,824$ for $c=-1$ ($269\,095$, $94\,713$ and 16). **Every start of
class A or B up to $10^8$ increases.** The other increases are, as
$n\to D^2T_c(n)$:

- $c=+1$: 35→40, 51→60, 159→172, 165→168, 182→192, 346→368, 422→438,
  638→654, 890→900, 1395→1424, 1590→1611, 1721→1749, 1869→1884,
  2135→2144, 2677→2688, 3091→3096, 3625→3633;
- $c=-1$: 17→18, 24→27, 48→50, 65→72, 141→144, 636→656, 665→681,
  783→804, 1100→1122, 1330→1341, 1785→1806, 2228→2244, 2697→2709,
  2803→2814, 3363→3375, 3438→3453.

In all of them except $n=17$ ($c=-1$) $u$ is prime and $\pi(u)$ has
shape 5, 7, 11, 13 or 25. The fixed points up to $10^8$ are 1, 4 and
12 for $c=-1$ and none for $c=+1$.

**Theorem 3 (proved, using (B)).** Assume (B1) and (B2) at all primes
in their ranges. For $n>10^8$: $D^2T_c(n)>n$ if $n$ is of class A or B,
and $D^2T_c(n)<n$ otherwise.

With the census this gives row 9 of §1.

*Proof.* Let $L=\ln m$; $n>10^8$ means $m>P(10^8)=2\,038\,074\,743$
and $L>L_0=21.4352$. By (B1) and (B2) at the prime $m$,
$$
 \frac{m}{L-1}\ \le\ n\ \le\ \frac{m}{L-1.1}. \tag{4}
$$
Put $\theta=\ln4/\ln7=0.7124$; then $\pi(q)\le q^\theta$ for the primes
$q\le19$. Write $l_{21}=\ln21$, $l_{23}=\ln23$. The numerical claims
below are evaluated by the checker; each is an inequality between
functions of $L$ whose difference increases with $L$, so the value at
$L_0$ decides.

*Step 1: $u$ composite.* Then $d:=DT_c(m)<m$ by Theorem 1, since
$m>43\,451$. Claim: $R(d)<n$.

- $d=1$: $R(d)=1$. $d$ prime: $R(d)=\pi(d)\le\pi(m-1)=n-1$.
- $d=S'b'$ with $b'$ the largest prime factor and $2\le S'\le20$. If
  $b'<60\,184$ then $R(d)\le d<1.3\cdot10^6<n$. Otherwise, by (B2)
  and $b'<m/S'$,
  $R(d)\le r(S')\,m/(L-\ln S'-1.1)$, and this is below $m/(L-1)$ when
  $r(S')(L-1)<L-1.1-\ln S'$. For $S'=2,\dots,20$ that holds for
  $L>6.26$ at the latest.
- $S'\ge21$ and $b'\ge23$. By Lemma U twice,
  $R(d)\le C'^2d/(\ln S'\,\ln b')$. If $d\ge m/e^3$ then
  $\ln S'+\ln b'\ge L-3$, so
  $\ln S'\ln b'\ge\min\{l_{21}(L-3-l_{21}),\,l_{23}(L-3-l_{23})\}=l_{21}(L-3-l_{21})$,
  and $C'^2(L-1)<l_{21}(L-3-l_{21})$ holds at $L_0$ with margin $13.9$. If
  $d<m/e^3$ then $R(d)\le C'd/\ln d<C'e^{-3}m/(L-3)<m/(L-1)$.
- $b'\le19$: $R(d)\le d^\theta<m^\theta<m/(L-1)$.

*Step 2: $u$ prime.* Then $k:=DT_c(m)=\pi(u)$ and, by Theorem 2 and
(3),
$$
 \tfrac32m(1-\varepsilon)\ \le\ k\ <\ \tfrac32m,\qquad
 \varepsilon=\frac{0.5055}{\ln p-0.5945}+\frac1{3p}.
$$
If $k$ is prime, $R(k)=\pi(k)>\pi(m)=n$: class A. Let $k=Sb$ with $b$
the largest prime factor and $S\ge2$.

- $S=3$ (class B): $R(k)=2\pi(b)$ and $b=k/3\ge\tfrac12m(1-\varepsilon)$.
  By (B1), $2\pi(b)\ge m(1-\varepsilon)/(L-\ln2-1+\ln(1-\varepsilon))
  >m(1-\varepsilon)/(L-1.6931)$. By (4) this exceeds $n$ when
  $(1-\varepsilon)(L-1.1)>L-1.6931$, that is
  $\varepsilon(L-1.1)<0.5931$. Since $\ln p>L$,
  $\varepsilon(L-1.1)<0.5055+L/(3p)<0.506$.
- $2\le S\le20$, $S\ne3$: $b=k/S>m/20\ge60\,184$, and by (B2) and
  $k<\tfrac32m$, $R(k)\le\tfrac32r(S)\,m/(L+\ln\tfrac32-\ln S-1.1)$.
  This is below $m/(L-1)$ when
  $\tfrac32r(S)(L-1)<L+\ln\tfrac32-1.1-\ln S$. The worst cases are
  $S=5$, which needs $L>14.04$, and $S=7$, which needs $L>12.49$; for every
  other $S$ it is enough that $L>8.4$.
- $S\ge21$ and $b\ge23$: $R(k)\le C'^2k/(\ln S\ln b)$ with
  $\ln S+\ln b=\ln k>L$, so
  $\ln S\ln b\ge\min\{l_{21}(L-l_{21}),\ l_{23}(L-l_{23})\}$, and
  $\tfrac32C'^2(L-1)$ is below that at $L_0$ with margin $6.5$.
- $b\le19$: $R(k)\le k^\theta<(\tfrac32m)^\theta<m/(L-1)$; at $L_0$ the
  logarithms differ by $2.86$.

In every case other than $S=1$ and $S=3$, $R(k)<m/(L-1)\le n$. ∎

So beyond the listed exceptions the increases of $D^2T_c$ are exactly
the classes A and B. In decade 8 class B is 0.351 ($c=+1$) and 0.352
($c=-1$) times as frequent as class A (census). **Heuristic:** if
$k=\pi(u)$ behaves like a random integer of its size, then $k=3q$ with
$q$ prime has density $\tfrac13/\ln(k/3)$ and $k$ prime has density
$1/\ln k$; the ratio $\tfrac13\ln k/\ln(k/3)$ is 0.352 at
$k=1.5\cdot10^9$, the size of $k$ in the middle of decade 8.

## 9. Fixed points and 2-cycles beyond the census

**Fixed points.** Corollary 1 settles them for $DT_c$, and Theorem 3
for $D^2T_c$: there are none beyond the census. No search was needed.

**2-cycles.** The census finds six 2-cycles of $DT_c$ with least
member $\le10^9$: $\{27,33\}$ and $\{4592,6607\}$ for $c=+1$, and
$\{3,4\}$, $\{7,9\}$, $\{12,15\}$, $\{30,36\}$ for $c=-1$.

**Proposition 5 (proved, using (B) and the census).** Let $\{a<b\}$ be
a 2-cycle of $DT_c$ other than these six. Then $a>10^9$,
$u=u_c(a)$ is prime, $b=\pi(u)$, and
$$
 u_c(b)=\frac{3u+c}{2}=\frac{9P(a)+5c}{4}=Sq
$$
with $q$ prime and either $S=17$ and $27.24\le\ln P(a)\le29.87$, or
$S=19$ and $39.73\le\ln P(a)\le43.44$.

*Proof.* A 2-cycle with $a\le10^9$ is the cycle reached by the start
$a$, so it is one of the six. Let $a>10^9$, $p=P(a)$, $L=\ln p>23.85$.
Since $DT_c(a)=b>a$ and $a\notin E_c$, $u$ is prime and $b=\pi(u)$.
Since $DT_c(b)=a<b$, $u_2:=u_c(b)$ is composite. Let $q$ be its
largest prime factor and $S=u_2/q\ge2$; then $3\nmid S$ and
$$
 a=\pi(p)=R(S)\,\pi(q),\qquad u_2=\tfrac94p\,(1+\eta'),\quad\lvert\eta'\rvert\le\eta:=\tfrac5{9p}.
$$
If $q<60\,184$ then $a\le u_2^{1-\alpha}$ as in Theorem 1, which is
below $p/(L-1)\le a$ for $L\ge23.85$. So $q\ge60\,184$, and (B1), (B2)
at $p$ and at $q$ give
$$
\begin{aligned}
 L+\ln\tfrac94-2\eta-\ln S-1.1\ &\le\ \tfrac94r(S)(1+\eta)(L-1), &\text{(I)}\\
 \tfrac94r(S)(1-\eta)(L-1.1)\ &\le\ L+\ln\tfrac94+\eta-\ln S-1. &\text{(II)}
\end{aligned}
$$
With Lemma U, (I) gives
$x(L+\ln\tfrac94-1.1-2\eta-x)\le\tfrac94C'(1+\eta)(L-1)$ for $x=\ln S$.
The left side is concave in $x$ and exceeds the right side at both
ends of $\ln25\le x\le L+\ln\tfrac94+\eta-\ln60\,184$ for every
$L\ge23.85$ (at $L=23.85$ and $x=\ln25$ by $0.14$). So $S\le24$. For
each of the fifteen $S\le24$ prime to 3, (I) and (II) are linear in $L$
apart from the terms in $\eta<10^{-10}$, and they give an interval:

| $S$ | $\tfrac94r(S)$ | $L$ from | $L$ to |
|---|---:|---:|---:|
| 17 | 0.9265 | 27.243 | 29.863 |
| 19 | 0.9474 | 39.737 | 43.437 |
| 23 | 0.8804 | 19.705 | 21.278 |
| 10, 14, 22 | 0.675, 0.643, 0.511 | | below 6.5 |
| 4, 8, 16, 20 | below 0.57 | | below 4.5 |
| 2, 5, 7, 11, 13 | above 1 | | below 2.9 |

Only $S=17$ and $S=19$ reach $L>23.85$. ∎

So no further 2-cycle has its least member below $2.5\cdot10^{10}$.
In terms of $a$ the first window is about
$2.6\cdot10^{10}\le a\le3.3\cdot10^{11}$. It was not searched: that
needs prime counts up to about $2\cdot10^{13}$, far outside the budget
of this note. The windows belong to the two $S$ for which
$\tfrac94r(S)$ is just below 1, namely $0.9265$ and $0.9474$. The same
mechanism with $\tfrac32r(5)=0.9$ is why shape 5 lasts longest in the
set $E_c$ of Theorem 1.

Nothing is proved here about cycles of length 3 or more beyond the
census, and the argument of the tower note §7.3 for why boundedness is
out of reach is unchanged.

## 10. Predeclared statistics and changes made after seeing data

The block below was written after the census to $10^7$ and the timings
of trial runs had been seen and before any output above $10^7$ was
inspected. It is in the checker verbatim.

| | Statistic | Prediction | Outcome |
|---|---|---|---|
| S1 | Share of each basin among the starts of decade $k$ | For every cycle with share at least 1 % in decade 7, the shares in decades 7 and 9 differ by at most 0.5 points | Held. Largest difference 0.025 points ($c=+1$), 0.072 points ($c=-1$) |
| S2 | $TV_k$ of §7.2 | $TV_9\le TV_8\le TV_7$ and $TV_9\le0.01$ | Held. $TV_9=0.0040$ and $0.0037$ |
| S3 | Longest transient $t_k$ among starts $\le10^k$; line fitted to $k=3,\dots,7$ | $\lvert t_k-\text{line}(k)\rvert\le4$ at $k=8,9$ | Held. Errors $-1.7,-2.6$ ($c=+1$) and $-2.3,-2.2$ ($c=-1$) |
| S4 | Number of $n\in(10^7,10^9]$ with $DT_c(n)\ge n$ and $u$ composite | 0 | Held; it is now also Theorem 1 |
| S5 | Increases of $D^2T_c$ outside classes A and B, fixed points, for $10^7<n\le10^8$; cycles | None; no new cycle | Held; the first part is now also Theorem 3 |

A second block, S6, was written after the first full run had been
inspected and before S6 was computed:

| | Statistic | Prediction | Outcome |
|---|---|---|---|
| S6 | Spearman correlation over $e\le1000$ between $E_9(e)$ and the number of preimages $w$ of $e$ with $1000<w\le10^9$ | At least 0.4 for both signs | Held: 0.75 ($c=+1$), 0.77 ($c=-1$) |

The thresholds 0.5 points, 0.01, 4 and 0.4 were chosen in advance,
without a model behind them, and were not changed.

**Changes made after looking at data.**

- The classes A and B were defined after the $D^2T$ census to $10^7$.
- Theorem 3 and Proposition 5 were formulated after the census to
  $10^9$ and $10^8$ had been seen. Their proofs use the census only on
  the stated ranges.
- After the first full run the helper was extended to count all starts
  of class A and of class B, increasing or not, so that "every start
  of class A or B increases" is a census statement and not an
  inference.
- The summaries of §7.2 (the ten commonest entries, the masses of the
  ten and hundred commonest, the ratio $TV_k/TV_{k-1}$) were chosen
  after seeing the data. They are descriptions, not tests.
- The list of values without a preimage was extended from the first
  40 to all values up to 1000, the least preimage of every value up to
  1000 was added, and S6 was added.
- The statistic of S6 for decade 7 (0.78 and 0.79) was printed by a
  test run to $10^7$ after S6 had been written and before its value
  for decade 9 was computed.
- The count of distinct entries in §7.2 now counts only numbers up to
  1000. In the first full run it also counted a cycle above 1000 as
  one entry, which gave 872 and 884 where §7.2 now has 871 and 883.
- The test of (B1), (B2) was corrected after reading the code, not
  after data: (B1) is now tested just below each prime, and the
  block-wise bounds take the logarithm at the correct end of each
  block. No conclusion changed.
- No prediction was replaced, and no threshold was changed. The first
  full run used an earlier version of the helper; every number that
  both versions print is the same.

## 11. Limits

- **Ranges.** $DT_c$: starts $n\le10^9$. $D^2T_c$: starts $n\le10^8$.
  In-degrees count preimages $n\le10^9$ only. The entry threshold is
  1000. Nothing is claimed about orbits of larger starts except
  Theorems 1 to 3, Corollary 1 and Proposition 5.
- **External input.** (B1) and (B2) at primes above $7.2\cdot10^{10}$,
  equivalently (D) at indices above $3\,005\,969\,292$. Dusart's
  texts were not opened; see §3. Below $7.2\cdot10^{10}$ the two
  bounds are a computation in double precision with margins of at
  least $4\cdot10^{-4}$.
- **Independent checking.** The Python reference shares no code with
  the helper. It covers
  $n\le1\,299\,709$ for the values of $DT_c$, the starts $\le10^5$ for
  its census, and all of the finite part of Theorem 1. The census
  counts above $10^6$ rest on the helper, on its agreement with the
  small run below $10^6$, and on the anchors of the tower note at
  $10^7$.
- **Smallest unresolved cases.** No start is unresolved. The first
  starts not examined are $10^9+1$ for $DT_c$ and $10^8+1$ for
  $D^2T_c$. The smallest open questions are: does 16 have a preimage
  under $DT_+$, that is, is $(53\cdot2^j-1)/3$ prime for some odd $j$
  (none with $j\le29$); and is there a 2-cycle in the first window of
  Proposition 5.
- **Not done.** No proof that orbits are bounded and no claim that the
  lists of cycles are complete. No search of the windows of
  Proposition 5. No statement about cycles of length at least 3 beyond
  the census. No model of the mean logarithm of §6.4 or of the shares
  of §7.1; the entry distribution is described, not derived. The
  second derivative was not taken beyond $10^8$ because $P(P(n))$
  would leave the prime table.
- **Heuristic statements.** Only two: the link between entries and
  in-degrees in §7.2, with its check S6, and the remark on the
  frequency of class B in §8.2.

**Results that would change the conclusions.**

- A violation of (D) at an index above $3\,005\,969\,292$ would remove
  Theorems 1 to 3, Corollary 1 and Proposition 5 for the $n$ whose
  proof uses that index. The census statements would stand.
- A start above $10^9$ whose orbit enters none of the listed cycles
  would change row 4 of §1. By Corollary 1 and Proposition 5 a new
  cycle is not a fixed point, and if it is a 2-cycle it lies in one of
  two explicit windows.
- A basin share in decade 10 more than 0.5 points away from its value
  in decades 7 to 9, or $TV_{10}$ above $TV_9$, would end the reading
  of §7 that the shares and the entry distribution have settled.

## 12. Reproduce

~~~
python3 experiments/index_derivative_census.py > /tmp/index_derivative_census_results.json
cmp /tmp/index_derivative_census_results.json experiments/index_derivative_census_results.json
~~~

The checker needs Python 3.8 or later with numpy, and g++ with C++17.
It compiles the helper into a temporary directory with
`g++ -O2 -std=c++17` and removes it at the end. It writes nothing into
the repository. One run takes about 15 minutes on one core (15 min
26 s and 15 min 13 s measured, with other jobs running on the same
machine). The helper peaks at 5.7 GiB of resident memory (6.1 GB) and
the Python process at 1.3 GiB; the two peaks do not coincide. Two runs
gave byte-identical output on the same machine. All counts are
integers. The means of logarithms and the margins are floating point
and are printed to at most six decimals, so identity on another machine
or compiler is likely but not guaranteed. The run makes 4 807
assertions.

`python3 experiments/index_derivative_census.py --quick` runs the same
code with the main census cut to $10^7$ and $10^6$, in about twenty
seconds. Its output is a smoke test and is not comparable with the
recorded file.
