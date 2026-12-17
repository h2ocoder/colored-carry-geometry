# The sign mirror: $3x-1$ as a control

17 December 2026 · [Exact checker](../experiments/sign_mirror.py)
· [Enumeration helper](../experiments/sign_mirror.cpp)
· [Output](../experiments/sign_mirror_results.json)
· [Inventory](Research-inventory-2026-12-16.md) · read at commit `0ad3f3b`

Write $T_+$ and $T_-$ for the shortened maps: halve an even number,
send an odd $x$ to $(3x+1)/2$ or $(3x-1)/2$. Write $F_\pm(x)$ for the
first value strictly below $x$ and $P(j)$ for the $j$th prime.
This note redoes the stride, cycle and factor-swap rows of the
[inventory](Research-inventory-2026-12-16.md) (§1 and §3) for $T_-$,
and says for each whether it mirrors exactly, changes, or breaks.
The square and return censuses are not redone here.

Each statement below is marked **proved** (paper argument plus a
finite exact check) or **census** (true in a stated range only).

**Results.**

* One identity, $T_-(-x)=-T_+(x)$, carries every residue statement
  across. Order, primality and prime rank do not carry over.
* The length-19 table mirrors with the slot order reversed. The single
  family whose gap is divisible by 23 moves from slot 8 to slot 23.
  The inventory statement that no prime-numbered position drops by
  a multiple of 23 therefore **breaks** for $3x-1$. For 83 it holds.
* The divisor bound for cycle counts extends to
  $3/2\le N/s<\log_2 3$ with exactly five exceptional pairs, all at
  $N/s=3/2$. Below $3/2$ it fails often.
* On the companion sequence $E_s=3^s-2^{k_s-1}$ no prime-index pair
  among 5,131 parents has equal debuts, and no joint debut equals an
  individual one.
* The swap minima 55 for $(23,83)$ and 52 for $(29,109)$ mirror exactly,
  with the same offsets. The least cofactors change.

Earlier notes use $3x-1$ as a control in other settings, for example
[cycle prime growth](Cycle-prime-growth.md) §6, which already lists the
cycle through 17. None redoes the rows treated here.

## 1. The mirror lemma

**Lemma 1 (proved).** For every integer $x$, $T_-(-x)=-T_+(x)$.

*Proof.* $x$ and $-x$ have the same parity. If even,
$(-x)/2=-(x/2)$. If odd, $(3(-x)-1)/2=-(3x+1)/2$. ∎

So $x$ follows a parity word under $T_-$ exactly when $-x$ follows it
under $T_+$, and all values are negated. For a word $w$ with $k$
letters and ones at positions $e_0<\dots<e_{s-1}$ put
$C_w=\sum_i 3^{s-1-i}2^{e_i}$. Then

| | Integers following $w$ | Value after $k$ steps |
|---|---|---|
| $T_+$ | $x\equiv-C_w3^{-s}\pmod{2^k}$ | $(3^sx+C_w)/2^k$ |
| $T_-$ | $x\equiv+C_w3^{-s}\pmod{2^k}$ | $(3^sx-C_w)/2^k$ |

**What carries over unchanged.** Which words occur; residue classes up to
negation; divisibility of $C_w$ and of $2^k-3^s$; any identity among
values after changing all signs.

**What does not.** Comparisons of size, so the *first drop*; least
positive members of a class; primality and prime rank of a particular
number.

**Lemma 2 (proved).** Let $x\ge1$ follow a prefix with $j$ letters,
$s_j$ ones and offset $C_j$.

* Under $T_+$: $T_+^j(x)<x$ iff $3^{s_j}<2^j$ and $x>C_j/(2^j-3^{s_j})$.
* Under $T_-$: $T_-^j(x)<x$ iff $3^{s_j}<2^j$, or $3^{s_j}>2^j$ and
  $x<C_j/(3^{s_j}-2^j)$.

Both are rearrangements of the formulas above. So for either sign every
sufficiently large start drops at the first prefix of slope
$3^{s_j}/2^j$ below one. The first-drop words are the same set $W(s)$
for both signs: $k=k_s=\lceil s\log_2 3\rceil$ letters, $s$ ones, slope
above one at every nonempty proper prefix. The stride triple
$(2^k,3^s,D_s)$ with $D_s=2^{k_s}-3^s$ is the same.

The small starts differ. Under $T_+$ a small start can drop *later*
than its class. Under $T_-$ a small start can only drop *earlier*, at a
prefix of slope above one, or never.

**Early drops (proved in a range).** If $x$ has an early drop under
$T_-$ with $k$ letters and $s$ ones, every prefix has slope above one,
which caps each $e_i$ by $\min(k-s+i,\lfloor i\log_2 3\rfloor)$ and
gives $x<C/(3^s-2^k)$ with $C$ at most the resulting sum. Maximising
over all $(s,k)$ with $s+k\le h$:

| Ordinary length at most | 19 | 55 | 256 |
|---|---:|---:|---:|
| An early drop needs $x$ below | 27.11 | 219.31 | 6143.2 |

A direct scan of $2\le x<65536$ finds **no** early drop, and exactly two
starts that never drop, 5 and 17, the minima of the two known cycles.
Hence every first drop of $T_-$ with at most 256 ordinary operations
lies at the first slope crossing. No statement is made for longer drops
of starts beyond 65536.

**Gaps.** On the family of $w\in W(s)$ with $U=2^k$, $V=3^s$, $D=U-V$:
$$
  U\,(x-F_+(x))=Dx-C_w,\qquad U\,(x-F_-(x))=Dx+C_w .
$$
For a prime $r\mid D$ the gap is divisible by $r$ iff $r\mid C_w$, for
either sign. **Which families have gaps divisible by a stride prime is
sign-free.** Only their positions change.

## 2. Length nineteen

Here $s=7$, $k=12$, $D=1909=23\cdot83$ and $|W(7)|=30$.

**Proposition 3 (proved).** Under $T_-$ the starts $x\ge2$ whose first
drop takes 19 ordinary operations are exactly the positive members of
30 classes modulo 4096. In increasing order of least member $x_0$ the
family in slot $i$ is
$$
   x=x_0+4096t,\qquad F_-(x)=d_0+2187t,\qquad x-F_-(x)=g_0+1909t,
$$
at position $i+30t$ of the ordered set, $t\ge0$. The least members are
$4096$ minus those for $T_+$, so **the slot order is reversed**:
slot $i$ for $3x-1$ is slot $31-i$ for $3x+1$.

*Proof.* A drop at a slope crossing with $s+k_s=19$ forces $s=7$.
An early drop of this length needs $x<27.11$, and none exists. Every
least member is at least 33, so Lemma 2 applies to every member. The
checker confirms positions and gaps for all 1,200 such starts below
163,840. ∎

| Slot | Word | $C$ | $x_0$ | $d_0$ | $g_0$ | Slot for $3x+1$ | $x_0$ there | $g_0$ there |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 111110011000 | 2539 | 33 | 17 | 16 | 30 | 4063 | 1893 |
| 2 | 111010111000 | 3187 | 185 | 98 | 87 | 29 | 3911 | 1822 |
| 3 | 110111011000 | 3223 | 421 | 224 | 197 | 28 | 3675 | 1712 |
| 4 | 111011100100 | 2963 | 537 | 286 | 251 | 27 | 3559 | 1658 |
| 5 | 111110010100 | 2795 | 801 | 427 | 374 | 26 | 3295 | 1535 |
| 6 | 111010110100 | 3443 | 953 | 508 | 445 | 25 | 3143 | 1464 |
| 7 | 111101011000 | 2683 | 977 | 521 | 456 | 24 | 3119 | 1453 |
| 8 | 111110110000 | 2219 | 1121 | 598 | 523 | 23 | 2975 | 1386 |
| 9 | 110111010100 | 3479 | 1189 | 634 | 555 | 22 | 2907 | 1354 |
| 10 | 111110101000 | 2347 | 1505 | 803 | 702 | 21 | 2591 | 1207 |
| 11 | 110111110000 | 2903 | 1509 | 805 | 704 | 20 | 2587 | 1205 |
| 12 | 111101010100 | 2939 | 1745 | 931 | 814 | 19 | 2351 | 1095 |
| 13 | 111111010000 | 2123 | 1857 | 991 | 866 | 18 | 2239 | 1043 |
| 14 | 110111101000 | 3031 | 1893 | 1010 | 883 | 17 | 2203 | 1026 |
| 15 | 111101110000 | 2363 | 2065 | 1102 | 963 | 16 | 2031 | 946 |
| 16 | 111111001000 | 2251 | 2241 | 1196 | 1045 | 15 | 1855 | 864 |
| 17 | 111110100100 | 2603 | 2273 | 1213 | 1060 | 14 | 1823 | 849 |
| 18 | 110110111000 | 3511 | 2309 | 1232 | 1077 | 13 | 1787 | 832 |
| 19 | 111011011000 | 2899 | 2393 | 1277 | 1116 | 12 | 1703 | 793 |
| 20 | 111101101000 | 2491 | 2449 | 1307 | 1142 | 11 | 1647 | 767 |
| 21 | 110111100100 | 3287 | 2661 | 1420 | 1241 | 10 | 1435 | 668 |
| 22 | 111100111000 | 2971 | 2865 | 1529 | 1336 | 9 | 1231 | 573 |
| **23** | **111111000100** | **2507** | **3009** | **1606** | **1403** | **8** | **1087** | **506** |
| 24 | 110110110100 | 3767 | 3077 | 1642 | 1435 | 7 | 1019 | 474 |
| 25 | 111011010100 | 3155 | 3161 | 1687 | 1474 | 6 | 935 | 435 |
| 26 | 111101100100 | 2747 | 3217 | 1717 | 1500 | 5 | 879 | 409 |
| 27 | 111011110000 | 2579 | 3481 | 1858 | 1623 | 4 | 615 | 286 |
| 28 | 111100110100 | 3227 | 3633 | 1939 | 1694 | 3 | 463 | 215 |
| 29 | 111111100000 | 2059 | 3713 | 1982 | 1731 | 2 | 383 | 178 |
| 30 | 111011101000 | 2707 | 3865 | 2063 | 1802 | 1 | 231 | 107 |

The two $g_0$ columns sum to 1909 in every row. Neither sign has a
small-$t$ exception at this length.

**Divisibility by 23 and 83.** Only $C=2507=23\cdot109$ is divisible by
23, and no $C$ is divisible by 83. So for both signs exactly one family
has gaps divisible by 23 and none by 83. For $3x-1$ it is
$$
  \text{position }23+30t,\qquad x=3009+4096t,\qquad
  x-F_-(x)=1403+1909t=23\,(61+83t).
$$

**The prime-rank statement.** [The repo's statement](Drop-prime-indices.md)
is that no prime-numbered position of the length-19 set drops by a
multiple of 23 or 83. For $3x+1$ this holds for 23 because the positions
$8+30t$ are all even.

* For $3x-1$ and 23 it **breaks (proved)**. The positions $23+30t$
  are coprime to 30. The primes among them begin
  $23,53,83,113,173,233$, and there are infinitely many by Dirichlet's
  theorem. Position 23 is the start 3009, dropping by $23\cdot61$.
  Position $83=P(23)$ is the start 11201, dropping by $23\cdot227$.
* For 83 it **holds (proved)** for both signs, since no family qualifies.

That the slot is again a number from this story is the arithmetic
$8+23=31=|W(7)|+1$. Nothing more is claimed.

## 3. Cycle counts

For $N\ge s\ge1$ put $q=2^N-3^s$. Let $B(N,s)$ be the number of
cycles of positive rationals, of $T_+$ if $q>0$ and of $T_-$ if $q<0$,
whose denominators divide $|q|$ and whose shortened and odd step counts
per period are in ratio $N:s$. Scaling by $|q|$, these are the cycles
of $z\mapsto(3z+q)/2^{v}$ on positive odd integers with that ratio, of
every least period. For $q>0$ this is the count of
[the 83-cycle note](Denominator-83.md). Write $E=-q$ when $q<0$.

**Exhaustive search.** A cycle's least scaled state $m$ satisfies
$(3m+q)^s\ge2^Nm^s$ for $q>0$. For $q<0$ every state is at least $E$,
because a positive rational below 1 only decreases under $T_-$, and
$(3m-E)^s\le2^Nm^s$. These bound $m$. Every odd candidate prime to 3 is
followed until it falls below its start, meets a cycle above its start,
or returns.

**Regressions (pass).** $B(12,7)=83$ with periods
$7,14,21,28,42,84$ occurring $66,8,5,2,1,1$ times, 80 cycles of
denominator 1909 and 3 of denominator 83, and stop counts
$2299,159,4$ on the repo's candidate range.

**Theorem 4 (proved).** Let $3/2\le N/s<2$, $q=2^N-3^s$, and let
$Q$ divide $|q|$ with $Q^3\le q^2$. Then $B(N,s)\ge Q$, except for the
eight triples in this table.

| $N$ | $s$ | $E=9^{s/2}-8^{s/2}$ | $B(N,s)$ | Necklaces | Divisors $Q$ with $Q^3\le E^2$ and $Q>B$ |
|---:|---:|---|---:|---:|---|
| 9 | 6 | $217=7\cdot31$ | 11 | 10 | 31 |
| 12 | 8 | $2465=5\cdot17\cdot29$ | 49 | 43 | 85, 145 |
| 15 | 10 | $26281=41\cdot641$ | 225 | 201 | 641 |
| 18 | 12 | $269297=7\cdot17\cdot31\cdot73$ | 1147 | 1038 | 1241, 2263, 3689 |
| 24 | 16 | $26269505=5\cdot17\cdot29\cdot10657$ | 32439 | 30667 | 53285 |

Equality $B=Q$ occurs only at $(N,s,Q)=(12,7,83)$ and at the trivial
$(3,2,1)$, where $E=1$. All exceptions have $q<0$ and $N/s=3/2$
exactly. **For $3/2<N/s<\log_2 3$ the inequality is strict with no
exception.** The half $\log_2 3<N/s<2$ is the repo's theorem, recomputed.

*Proof.* (i) Each cyclic binary word with $N$ letters and $s$ ones is
the parity word of one positive cycle, $C_w/(2^N-3^s)$ or
$C_w/(3^s-2^N)$. Different necklaces give different cycles. So
$$
 B(N,s)\ge \mathrm{Neck}(N,s)=\frac1N\sum_{d\mid\gcd(N,s)}\varphi(d)
 \binom{N/d}{s/d}\ge\frac1N\binom Ns .
$$
(ii) Let $N\ge60$. With $u=s/N\in(1/2,2/3]$ the entropy bound gives
$\binom Ns\ge2^{NH(u)}/(N+1)\ge3^N2^{-2N/3}/(N+1)$. For $q>0$,
$q^{2/3}<2^{2N/3}$ and it suffices that $3^{3N}>2^{4N}(N(N+1))^3$.
For $q<0$, $E^{2/3}<3^{4N/9}$ and it suffices that
$3^{5N}>2^{6N}(N(N+1))^9$. Both hold at $N=60$, and they persist because
$27N^3>16(N+2)^3$ and $243N^9>64(N+2)^9$ from $N=60$ on.
(iii) For $N<60$ the test $\binom Ns^3>N^3q^2$ settles all but 38
pairs. For those, the largest eligible divisor is below the necklace
count except at seven pairs: $(3,2)$, $(9,6)$, $(12,7)$, $(12,8)$,
$(15,10)$, $(18,12)$, $(24,16)$.
(iv) Exact counts at those seven give the table and the two equalities. ∎

The closest call in (iii) is $(36,24)$: largest eligible divisor
34,441,589 against 34,769,374 necklaces.

**Below $3/2$ (census, $s\le12$).** The checker lists $B$ and the count
for every divisor, for all $s\le N<2s$, $s\le12$, both signs: 26 pairs
with $q>0$ and 52 with $q<0$. For $q>0$, $B$ exceeds the largest
eligible divisor everywhere except the equality at $(12,7)$. For $q<0$:

* $B(s,s)=1$ always (proved): mean one forces the all-odd word, whose
  only cycle is the fixed point 1. The bound then fails whenever
  $3^s-2^s$ has an eligible divisor above 1, for instance $(4,4)$ with
  $65=5\cdot13$.
* With $s<N<3s/2$ the bound fails at $(5,4)$, $(7,5)$, $(8,6)$, $(9,7)$,
  $(9,8)$, $(10,8)$, $(10,9)$, $(12,9)$, $(11,10)$, $(12,10)$, $(14,10)$,
  $(12,11)$, $(14,11)$, $(13,12)$, $(14,12)$, $(15,12)$, $(16,12)$.
  Examples: $B(7,5)=3$ against $Q=23$; $B(14,10)=79$ against $Q=1219$.
* One nontrivial equality: $B(11,9)=5$ with $E=17635=5\cdot3527$.

The necklace count grows like $2^{NH(s/N)}$ and $E^{2/3}$ like
$3^{2s/3}$. They balance at $N/s\approx1.3209$. Below that ratio the
argument of Theorem 4 cannot work for large $N$.

**The neighbours of 1909.** $D_7=1909$ and $E_7=3^7-2^{11}=139$, and
$1909+139=2^{11}$. $B(11,7)=36$: thirty cycles of odd period 7, four of
period 14, two of period 21. One is integral, with odd members
$17,25,37,55,41,61,91$. The other 35 have denominator 139, which is
prime, so the only eligible divisor is 1.
Also $E_{12}=3^{12}-2^{19}=7153=23\cdot311$, the number in the
[reset identity](Drop-prime-phase.md): $B(19,12)=3052$, with 8 cycles of
denominator 23 and 136 of denominator 311.

## 4. Stride debuts

$D_s$ is the gap stride of first-drop families for **both** signs (§1).
The [debut test](Drop-stride-chains.md) on $D_s$ is therefore sign-free
and mirrors exactly, including the joint first hit of 23 and 83 at
$s=7$.

The companion for $3x-1$ is the cycle denominator on the other side of
$\log_2 3$:
$$
  E_s=3^s-2^{k_s-1}>0,\qquad D_s+E_s=2^{k_s-1}.
$$
So $\gcd(D_s,E_s)=1$: no odd prime divides both at the same $s$.
The first values of $E_s$ are
$1,1,11,17,5\cdot23,7\cdot31,139,5\cdot17\cdot29,3299,41\cdot641,
5^2\cdot19\cdot97,23\cdot311$.

Let $d^+(r)$ and $d^-(r)$ be the least $s\ge1$ with $r\mid D_s$ and
$r\mid E_s$.

**Exact exponents.** With $A=\lfloor2^{90}\log_23\rfloor$,
$k_s-1=\lfloor sA/2^{90}\rfloor$ whenever this equals
$\lfloor s(A+1)/2^{90}\rfloor$. The helper stops if the two differ, which
did not happen. $A$ is recomputed with 80-digit arithmetic and checked
against the bit lengths of $3^s$ for $s\le20000$. Minimality of each
debut is recomputed independently for parents up to 1000.

**Census.** Parents are the 5,131 primes $5\le p\le50000$. All debuts
exist. The largest is 654,480,989.

| Test | $D_s$, sign-free (repo result reproduced) | $E_s$ |
|---|---|---|
| $d(p)=d(P(p))$ | only $(23,83)$, at 7 | **none** |
| Joint debut equals an individual debut | $(7,17)$, $(19,67)$, $(23,83)$, $(37,157)$, $(15641,171697)$ | **none** |

For those five pairs the $E$-debuts are $(6,4)$, $(11,97)$, $(5,85)$,
$(28,711)$ and $(17190,25764)$. In particular $d^-(23)=5$ and
$d^-(83)=85$.

For scale, if a prime $r$ divided each term independently with
probability $1/r$, the expected counts over these parents would be 0.34
equal debuts and 1.90 joint coincidences. This is a crude reference and
not a null model. The zeros on $E_s$ are compatible with it.

## 5. Replacing a factor

Ask for odd $a$ with $F_-(pa)=pb$ and $F_-(qa)=qb$.

**Templates are sign-free (proved).** If both drops use words of $W(s)$
with offsets $C_1,C_2$, then $p\mid C_1$, $q\mid C_2$ and
$C_1/p=C_2/q=c$. A template is a pair of words of $W(s)$ with offsets
$pc,qc$, the same object for both signs. The cofactors are
$$
  a\equiv+3^{-s}c\pmod{2^k},\qquad b=(3^sa-c)/2^k ,
$$
the negative of the class for $3x+1$. The helper regenerates the
family sizes $|W(s)|$ for $s\le23$ and the repo's templates: none for
$s<20$; $(29,109)$ at $s=20$ with $c=122492677$; $(23,83)$ at $s=21$
with $c=501439237,548014405,598346053$.

**Different clocks (proved).** Suppose the two drops take at most 55
ordinary operations, with counts $(k_1,s_1)$ and $(k_2,s_2)$, and that
$\min(p,q)\,a\ge526$. Starts above 219 have no early drop of this
length (§1), so each word lies in some $W(s_i)$ with $s_i\le21$.
Before a first drop every odd input $y$ is at least the start $x$, so
$$
 -\frac{s}{3x-1}\le\log\frac{F_-(x)}{x}-(s\log3-k\log2)<0 .
$$
Both paths have the same ratio $b/a$. Hence
$|(s_1-s_2)\log3-(k_1-k_2)\log2|<21/1577<1/75$, while every nonzero
$|i\log3-j\log2|$ with $|i|\le21$ exceeds $1/75$. So the counts agree
and the two words form a template. Smaller cofactors are covered by a
direct scan: for odd $a\le20{,}000{,}001$ there is no proportional
landing of any duration, for either pair and either sign.

**The minima mirror exactly.**

| Pair | Minimum ordinary duration, both signs | Least cofactor at the minimum, $3x+1$ | Least cofactor at the minimum, $3x-1$ |
|---|---:|---:|---:|
| 23, 83 | 55 | 2208772057 | 3982020647, with $b=2424543632$ |
| 29, 109 | 52 | 3073883595 | 1221083701, with $b=991312694$ |

All twelve witnesses, six per sign, are verified on the actual paths.
A longer duration could have a smaller cofactor. That was not searched
beyond the scan above.

**Congruence modulo four (proved).** Under $T_-$ a start $3\bmod4$
drops in two shortened steps to $(3x-1)/4$, which is prime to every
factor of $x$ above 3. So proportional landings need
$pa\equiv qa\equiv1\pmod4$, hence $p\equiv q\pmod4$. The necessity
statement of [the prefix note](Drop-factor-prefix.md) mirrors with the
admissible class of $a$ exchanged. Its survival statement is a residue
statement and transfers by Lemma 1. It was not recomputed.

**Lists and prime powers.** Every finite list of counts $s\ge21$ occurs
for $3x-1$ as for $3x+1$ (proved, by negating the class of the
[ladder](Drop-factor-ladder.md)). For a cofactor $a=\ell^e$ with $\ell$
an odd prime:

* $3x-1$: attainable for some $\ell$ **iff $e$ is odd** (proved). Even
  $e$ gives $23a\equiv3\bmod4$. Odd powers permute odd residues.
* $3x+1$: the same argument gives **iff $4\nmid e$**. The ladder note
  and the inventory originally said $8\nmid e$. But
  $\ell^4\equiv1\bmod16$ for every odd $\ell$, and then
  $83a\equiv3\bmod16$ drops by 1100 to $(9\cdot83a+5)/16$. The checker
  confirms this for $e=4,8,12$ and all odd primes $\ell<2000$. Both
  notes were corrected to $4\nmid e$ on 17 December 2026.
* A pure power $a=23^e$ never works for $3x+1$. For $3x-1$ it
  **does** (proved): the three templates at $s=21$ need
  $e\equiv7308679$, $1862763503$ or $1726448623\pmod{2^{31}}$.

**Other rows.**

* The three-factor obstruction for $23,83,431$ mirrors exactly (proved):
  for each odd class of $a$ modulo 32 one of the three starts has a
  drop of at most five letters with offset prime to its factor.
  Checked directly for odd $a\le20001$.
* The [triangle](Drop-factor-triangle.md) witnesses for $(83,431)$ at
  $s=32$ and $(23,431)$ at $s=99$ mirror, verified on the actual
  paths. Equal-count minima are sign-free. The different-clock
  exclusion was redone only for durations up to 55.
* The gap-preserving line becomes $p=17+20t$, $q=27+32t$: the starts
  $15p,15q$ have equal gap $64+75t$ and durations 3 and 8. At $t=1$
  the primes are $37,59$ with gap 139.
* On $15p^{32}$ both starts are $3\bmod4$ and drop by the word 10 with
  the same landing parity. With cofactor $113\equiv-15\bmod128$ the
  repo's statement returns: same word 1111000, opposite landing
  parities.

## 6. Row by row

| Inventory finding | $3x+1$ (repo) | $3x-1$ (this note) | Verdict | Reason |
|---|---|---|---|---|
| Five-step square | $T^5(P(23))=P(T^5(23))=71$ | $T_-^5(23)=55$, $P(55)=257$, $T_-^5(83)=23$ | breaks | uses a prime rank; one instance only, census not redone |
| Two returns, counts $(59,36)$ | $n=20,23$ | not redone | n/a | return census is separate work |
| Merger identity | $T^4(x)=T^4(3x+2)=(27x+23)/16$, $x\equiv11\bmod16$ | $T^4(x)=T^4(3x-2)=(27x-23)/16$, $x\equiv5\bmod16$ | mirrors exactly | residue statement |
| Long merger family | $t=0$ gives $p=P(y)$ | $p=3\cdot2^{59}t-83$, $y=3^{37}t-23$, $t\ge1$; never $p=P(y)$ | changes | family mirrors; $p<4y$ rules out a prime lookup |
| Cofactor 15, word 1011000101 | $p=23$ gives $P(p)$ | needs $p\equiv1001\bmod1024$, result below $4p$ | breaks | positivity moves the class |
| First-drop stride $1909$ at $s=7$ | both primes debut at 7 | same | mirrors exactly | $D_s$ and $W(s)$ are sign-free |
| Length-19 slot | slot 8, positions $8+30t$ | slot 23, positions $23+30t$ | changes | order reversed |
| No prime position drops by a multiple of 23 | holds | fails at positions 23, 53, 83, … | breaks | 23 is prime to 30 |
| Same for 83 | holds | holds | mirrors exactly | no family for either sign |
| $3^{12}-2^{19}=23\cdot311$, $1245-F(1245)=311$ | holds | $F_-(1245)=700$, gap 545 | breaks | drop distance is an order statement |
| Exactly 83 cycles at 1909 | $B(12,7)=83=P(23)$ | $B(11,7)=36$ at $139$, one integral | changes | different denominator |
| $B\ge Q$, equality only $(12,7,83)$ | $\log_23<N/s<2$ | $3/2\le N/s<\log_23$ with five exceptional pairs; fails below | changes | Theorem 4 |
| Equal stride debuts | $(23,83)$ only | none on $E_s$ | changes | $E_s$ is a different sequence |
| Swap minimum 55, three offsets | $a=2208772057$ | same offsets, $a=3982020647$ | mirrors exactly | templates sign-free; class negated |
| Independent clocks | 55 optimal | 55 optimal | mirrors exactly | same two-logarithm gap |
| $(29,109)$ at 52 | holds | holds, $a=1221083701$ | mirrors exactly | same |
| Every finite list, $s\ge21$ | holds | holds | mirrors exactly | same |
| Prime-power exponent | $4\nmid e$ (repo corrected from $8\nmid e$) | $e$ odd | changes | residues of $a$ negated |
| Pure cofactor $23^e$ | never | exponent classes modulo $2^{31}$ | breaks | $23^e\equiv7\bmod16$ is the mirrored class |
| Gap-preserving line | $3+20t$, $5+32t$, gap $11+75t$ | $17+20t$, $27+32t$, gap $64+75t$ | changes | classes negated |
| Congruence modulo 4 | necessary | necessary | mirrors exactly | classes of $a$ exchanged |
| Three-factor obstruction | holds | holds | mirrors exactly | all odd classes modulo 32 |

A small census for the cofactor-15 row, primes $5\le p<100000$ and at
most 60 shortened steps: $T_-^j(15p)=P(p)$ only for $p=13$ and $337$.
The same census for $T_+$ gives $p=7,11,23,61$.

## 7. The identity $139=P(2\cdot17)$

$139=E_7$ is the denominator at $(11,7)$, the one integral cycle there
has minimum 17, and $139=P(34)$. One instance is not a pattern. A test
was fixed in the checker before any other cycle was examined.

*Population.* Odd $q$ prime to 3 with $|q|\le199$, both signs. Primitive
cycles of $z\mapsto(3z+q)/2^v$ reached from starts up to $20|q|+2000$.
For a cycle with minimum $m$, $s$ odd steps and $N$ halvings put
$\Delta=|2^N-3^s|$.

*Hypotheses.* H1: $\Delta=P(2m)$. H2: $m>1$, $\Delta$ is a prime below
$3\cdot10^6$, and $m$ divides the rank of $\Delta$.

*Result (census).* 251 primitive cycles. Leaving out the instance
itself, H1 has **0 hits in 250 trials**. H2 has **0 hits in 58
evaluable trials**, where 1.15 would be expected if ranks were uniform
modulo $m$.

The first version of H2 allowed $m=1$, where it holds vacuously, four
times. The condition $m>1$ was added after seeing that. It removes only
those cases.

The identity stays a single instance.

## 8. Limits

**Smallest unresolved cases.**

* Cycle counts with $s<N<3s/2$ and $s\ge13$, starting at $(14,13)$.
  No bound is proved there. Whether $(11,9,5)$ is the only nontrivial
  equality for $q<0$ is open.
* Does a $(23,83)$ template exist whose cofactor class is
  $3\bmod32$ for $3x-1$, equivalently $29\bmod32$ for $3x+1$? The
  five-letter tests allow two classes for each sign. All 34 templates
  with $s\le23$ lie in the other one, $7\bmod32$ and $25\bmod32$.
  This decides whether a pure power $83^e$, necessarily
  $e\equiv5\bmod8$, can be a cofactor for $3x-1$.
* Early drops of $T_-$ beyond 256 ordinary operations for starts above
  65536.

**What would change the conclusions.** An independent recount at
$(15,10)$, $(18,12)$ or $(24,16)$ reaching 641, 3689 or 53285 cycles
would remove an exception from Theorem 4. Those three counts come from
the helper alone. The smaller ones are recounted in Python. For §4, a
prime-index pair beyond 50,000 with equal debuts on $E_s$ would give
the 23, 83 coincidence a twin. With 0.34 expected in range, the present
zero is weak evidence either way.

**Reproduce.**

~~~
python3 experiments/sign_mirror.py > experiments/sign_mirror_results.json
~~~

Python 3.8 or later and `g++` with C++17. About 100 seconds on one
core, under 1 GB. The script compiles the helper into a temporary
directory and asserts every number quoted above.
