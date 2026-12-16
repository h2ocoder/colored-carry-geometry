# Height, first-drop distances divisible by three and common destinations

[Prescribing a prime-index chain](Drop-common-landing.md) ·
[Exact checker](../experiments/drop_cycle_dichotomy.py) ·
[Earlier cycle motifs](Drop-shared-gaps.md) ·
[Window counting](Cycle-height-exclusion.md)

Write the distinct odd visits in a least positive integer Collatz period as
$x_0,\ldots,x_{s-1}$, with indices read cyclically. Put $m=\min_i x_i$ and
$$
     2^{e_i} x_{i+1}=3x_i+1,\qquad e_i\ge1.
$$
A first drop from $x$ ends at the first iterate $y<x$. Its distance is
$g=x-y$. We record one bit per halving, writing a 1 if the halving
immediately follows $3x+1$. An ordinary length counts both operations
separately. The destination may be even.

**Computer-assisted theorem.** Assume $m\ge2^{71}$ and $m\le4115s^2$.
Let $B$ count the odd visits satisfying at least one of the following
conditions, counting any overlap once.

* The visit exceeds $16m$.
* Its actual first drop has $3\mid g$ and one of the six bit strings
  $10$ or $(110)^r1100$ for $0\le r\le4$.

Then
$$
                         \boxed{B>s/150.}
$$
Thus, if the odd visits all lie in $[m,16m]$, more than one in 150
have a distance divisible by three at ordinary length 3, 6, 11, 16,
21 or 26. If none has a drop of this kind, more than one in 150
must exceed $16m$. The theorem leaves open whether such a cycle exists.
It does not force two consecutive drops to share a divisor.

The size assumption $m\le4115s^2$ follows for $s\le2^{16384}$ and
$m\ge2^{71}$ from the [continued fraction bound](Cycle-product-band.md),
§§3–4. The proof below uses the size assumption directly and imposes
no separate ceiling on the period or the largest state.

## 1. Reading divisibility from the incoming step

The incoming exponent tells us the starting residue exactly,
$$
                x_i\equiv 2^{-e_{i-1}}=(-1)^{e_{i-1}}\pmod3.
$$
Likewise the number of halvings since the **last** multiplication
in a drop fixes the destination residue. For example, the odd step
from 23 to 35 uses one halving, and 35 starts the shortened path
$$
                  35\to53\to80\to40\to20.
$$
The start and destination are both $-1\bmod3$. The distance is 15.

| Bits from $x_i$ | Ordinary length | Exponents starting at $e_{i-1}$ that imply $3\mid g$ |
|---|---:|---|
| $10$ | 3 | $(\text{even},\ \ge2)$ |
| $(110)^r1100$ | $5r+6$ | $(\text{odd},\ (1,2)^r,\ 1,\ \ge3)$ |

Here $(1,2)^r$ means $r$ repetitions of the pair. In the first row
there are two halvings since the last multiplication, so the destination
is $1\bmod3$. In the second row there are three, so it is $-1\bmod3$.
The inequalities on the last exponent allow the drop to end before
the next odd state.

Both rows give true first drops throughout the stated range. In
the second row each $110$ has slope $9/8$ and $1100$ has slope
$9/16$. All nonempty proper prefix slopes exceed one. The final
slope $(9/8)^r(9/16)$ is below one through $r=4$. For $10$ the
two slopes are $3/2$ and $3/4$. To check the additive terms, start
with $(U,V,C)=(1,1,0)$ representing $(Vx+C)/U$. A zero doubles $U$.
A one replaces $(U,V,C)$ by $(2U,3V,3C+U)$. The checker verifies
$(U-V)2^{71}>C$ at each of the six ends. All earlier terms exceed
the start by the prefix slopes and positivity. The extra intermediate
multiplication in ordinary time can only increase an odd input.

Call a vertex **marked** if it is counted by $B$. Any path of unmarked
vertices avoids both rows in its internal exponent word. The incoming
exponent is part of each forbidden pattern. This distinction lets us
detect divisibility even when the same drop word can occur at other
residues elsewhere.

## 2. How many words can avoid the marks?

An unmarked vertex lies in $[m,16m]$. Each exponent leaving it is at
most five since $3(16m)+1<64m$. A path of $j$ exponents has $j+1$
vertices. On any path, writing $\alpha=\log_2 3$, we have
$$
 \log_2(x_{i+1}/x_i)=\alpha-e_i+\delta_i,\qquad
 0<\delta_i=\log_2(1+1/(3x_i))<1/(2m).
$$
The last bound uses $\ln 2>2/3$. All log heights on an unmarked path
are within four units of one another.

For $j\le72$ use integer increments $\Delta=P-Qe$, where
$Q=2^{20}$ and $P=1661954$. The checker verifies
$|P-Q\alpha|<1/2$ and $Q/(2m)<1/2$. Thus the error per increment
relative to the true log change in units of $1/Q$ is below one.
Any two partial sums on the path differ by at most $4Q+72$ in
absolute value.

Let $A_j$ count words obeying the two forbidden-pattern rules, the
alphabet $\{1,\dots,5\}$ and this integer spread bound. They include
all unmarked words of length $j$. The dynamic program starts with
the empty word. It stores the longest suffix that is a proper prefix
of any forbidden pattern. On appending a digit, reject any forbidden
suffix, then update the stored suffix. This suffices because removing
the appended digit from any newly matched suffix leaves a prefix
that was already a suffix before the update.

The other two coordinates are the current partial sum minus its
minimum and the maximum minus the current sum. Starting at $(0,0)$,
update them by
$$
              (a,b)\mapsto(\max(0,a+\Delta),\ \max(0,b-\Delta)).
$$
Reject if their new sum exceeds $4Q+72$. Add the counts of every
transition reaching the same triple. The checker gives the following
values and verifies the bounds over the full indicated ranges.

| $j$ | $A_j$ |
|---:|---:|
| 19 | 31,683 |
| 53 | 5,657,013,510 |
| 54 | 7,985,697,721 |
| 69 | 1,385,437,447,698 |
| 72 | 3,929,739,097,515 |

Write $D_j$ for the number of distinct unmarked $j$-edge words on
the cycle, with $D_0\le1$. Then
$$
\begin{aligned}
 D_j&\le5{,}657{,}013{,}510 &&(0\le j\le53),\\
 D_j&<0.001048\,3^{j/2} &&(j\ge54),\\
 D_j&<23(3/2)^j &&(j\ge0).
\end{aligned}                                                    \tag{1}
$$
For the second inequality, check $54\le j\le72$ and use
$A_{19}<3^{19/2}$. Any longer word splits into blocks of length
19 and one remaining block of length 54 through 72. For the third,
check lengths 0 through 68 and use $A_{69}<(3/2)^{69}$. Splitting
can only overcount, since it ignores restrictions across cuts. This
also ensures that the rounding allowance is used only on short paths.

## 3. Distinct low endpoints need distinct words

Choose $k$ least with $2\cdot3^k>15m$. If two $k$-edge exponent
words agree, their starting difference $d$ and ending difference $d'$
satisfy
$$
                  2^{\sum e_i}d'=3^k d.
$$
Thus $3^k\mid d'$, and $d'$ is even. Distinct endpoints in
$[m,16m]$ cannot have the same word. This applies even to paths
whose intermediate heights are unrestricted. By minimality of $k$,
$$
      2\cdot3^{k-1}\le15m\le15\cdot4115s^2,\qquad
      s>3^{k/2}/305.                                           \tag{2}
$$

There is also an elementary lower bound for $s$. Sum the log
increments over the period and set $N=\sum e_i$. Then
$$
 \frac{103768467013}{65470613321}<\alpha<\frac Ns
       <\alpha+2^{-72}<\frac{10439860591}{6586818670}.
$$
The two outside fractions $p/q<r/t$ satisfy $qr-pt=1$. Therefore
$s=t(qN-ps)+q(rs-tN)\ge q+t=72057431991>2^{36}$. For the log
bounds the checker sums the first 40 terms of
$\ln n=2\sum_{a\ge0}u^{2a+1}/(2a+1)$ with $u=(n-1)/(n+1)$.
The remaining tail is at most $2u^{81}/(81(1-u^2))$.

Suppose $B\le s/150$. Of the $s$ cyclic windows with $k$ edges,
at least $s-(k+1)B$ avoid all marks. Their words are distinct.

* For $k\le95$, (1) and (2) give $D_k<s/3$. Use $s>2^{36}$
  through length 53 and $305\cdot0.001048<1/3$ thereafter.
  Yet the unmarked windows number at least $(1-96/150)s>s/3$.
* For $96\le k\le135$, (1) and (2) give
  $D_k/s<23\cdot305(\sqrt3/2)^{96}<1/50$. But the unmarked
  windows number at least $(1-136/150)s>s/50$.

## 4. Counting long paths that include marks

Suppose $k\ge136$. Keep all windows whose two endpoints are
unmarked. Their number $L$ is at least $s-2B\ge(74/75)s$. If
$h$ counts the marked interior positions of each retained window,
then $\sum h\le(k-1)B$, so their mean is at most $(k-1)/148$.

Fix one set of $h$ marked positions with $\ell$ nonempty runs.
A run of $r$ marks between unmarked vertices accounts for $r+1$
edges. The sum of these exponents is below
$4+(8/5)(r+1)$ by the log increments and the bounds on its two
endpoints. The intermediate vertices can be arbitrarily high.
The number of positive digit lists is at most
$$
         \binom{\lfloor4+(8/5)(r+1)\rfloor}{r+1}\le21^r .
$$
Indeed, the cumulative sums form a strictly increasing list within
that upper bound. Check $r=1,2$ directly. For $r\ge3$ bound the
binomial by $2^{4+(8/5)(r+1)}$, which is already below $21^r$
at $r=3$ and grows more slowly.

The remaining $\ell+1$ unmarked stretches contain $k-h-\ell$ edges
in total. By (1), for these fixed marked positions there are at most
$$
  21^h\,23^{\ell+1}(3/2)^{k-h-\ell}
      \le 23(3/2)^k\,215^h
$$
words, since $\ell\le h$ and $23\cdot21/(3/2)^2<215$.

Take $t=1/32000$. The words of the $L$ retained windows are distinct.
Convexity of $t^h$ and the mean bound give the lower estimate below.
Summing the count over subsets of the $k-1$ interior positions gives
the upper estimate.
$$
 \frac{74}{75}s\,t^{(k-1)/148}
   \le\sum_{\rm retained}t^h
   \le23(3/2)^k(1+215t)^{k-1}.
$$
The checker verifies $(3/2)(1+215t)t^{-1/148}<1.62$. Thus (2)
would give
$$
       \frac{74}{75}<23\cdot305(1.62/\sqrt3)^k
             \le23\cdot305(1.62/\sqrt3)^{136}<\frac{74}{75}.
$$
This excludes the remaining case and proves the theorem.

## 5. Two actual first drops with the same destination

There is a second use of the counting argument. It forces a choice
between height and a **pair** of overlapping drops. Start the first
test at an odd visit $x_i$ and the second at $x_{i+2}$, after the
shortened prefix $110$. In the following cases both tests stop at
exactly the same position in the orbit.

| Full drop | Last five bits | Example $x_i$ | Second start $x_{i+2}$ | Common destination |
|:---:|:---:|---:|---:|---:|
| $11011010$ | $11010$ | 379 | 427 | 361 |
| $11011100$ | $11100$ | 475 | 535 | 452 |

For instance, along the first shortened path
$$
379\to569\to854\to427\to641\to962\to481\to722\to361,
$$
361 is the first value below 379 and the first below 427. The full
drop takes 13 ordinary operations and the shorter one takes eight.

**Computer-assisted theorem.** Keep $m\ge2^{71}$ and $m\le4115s^2$.
Let $B_R$ count odd visits $x_i$ with $x_i>Rm$ or starting either of
the full words in the table. Each starting visit counts at most once.
The two conclusions hold independently.

| $R$ | Period assumption | Conclusion |
|---:|---:|---:|
| $4$ | $s\ge2^{208}$ | $B_4>s/700$ |
| $4.1$ | $s\ge2^{296}$ | $B_{4.1}>s/900$ |

For example, in the second row if $H_{4.1}$ visits exceed $4.1m$,
then more than $s/900-H_{4.1}$ visits at or below the threshold
start such a pair. Where the right side is negative the conclusion
permits zero pairs. The rows concern the union of the two words and
impose no particular divisor on these distances.

**Proof.** The two five-bit suffixes have slope $27/32$ and the
prefix has slope $9/8$. Every nonempty proper prefix of each of the
four tested words expands. The complete slopes $27/32$ and $243/256$
are less than one. As in §1 the checker verifies the affine offset
inequalities at $2^{71}$. Thus an occurrence is sufficient for both
actual first drops. Each occurrence has a unique full start, second
start and ending time, including when the destination is even.

Take the visits counted by $B_R$ as the marks. An unmarked stretch
has alphabet $\{1,2,3\}$ since $3(4.1m)+1<16m$. Its exponent word
avoids
$$
         (1,2,1,2,2),\qquad (1,2,1,2,3),\qquad (1,2,1,1,3).
$$
The first two finish the first row of the example table, and the
third finishes the second row. We use the [earlier anchored word
counter](../experiments/cycle_product_transfer.py) to handle the
longer blocks required here.

Put $Q'=2^{40}$ and $P'=643173071355$. For each exponent use the
increment $P'-Q'(e-1)$. Since $P'<Q'(\alpha-1)<P'+1$, the total
error relative to any true log change, in units of $1/Q'$, on up
to 1800 steps is below $1800(1+Q'/(2m))<2^{20}$. Require the
integer spread to be strictly less than $2Q'+2^{20}$ for $R=4$.
For $R=4.1$ add $\lceil Q'/28\rceil$ since $(41/40)^{28}<2$.

For these blocks the integer partial sums have a unique minimum.
Indeed $\gcd(P',Q')=1$ and the block length is smaller than $Q'$.
Translate the minimum to zero. For each possible position of the
minimum and each automaton suffix there, count the left and right
parts independently in the allowed height interval. On the left
follow the transitions backwards and require the empty suffix at
the initial vertex. On the right accept any terminal suffix. Sum
the products over minimum positions and suffixes. Each admissible
word occurs once because its minimum and suffix history are unique.
Denote the resulting count by $A_j$ for length $j$.

The following parameters are used separately for each row. Write
the period assumption as $s\ge2^p$ and the desired conclusion as
$B_R>s/b$.

| $R$ | $p$ | $b$ | Block length $n$ | $\lambda$ | $C$ | $D$ | $K$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 208 | 700 | 1024 | 1.675 | 53 | 137 | 620 |
| 4.1 | 296 | 900 | 1800 | 1.689 | 71 | 139 | 896 |

The checker verifies $A_n<\lambda^n$ and $A_j<C\lambda^j$ through
$j=n$. Splitting longer words into length-$n$ blocks and a remainder
bounds the number of unmarked words by $C\lambda^j$ for every $j$.
Choose $k$ least with $2\cdot3^k>(R-1)m$. As in §3 the words of
windows with unmarked endpoints are distinct, and $s>3^{k/2}/D$
since $3(R-1)4115<2D^2$.

Suppose $B_R\le s/b$. For each $1\le j<K$ the checker verifies
at least one of the following inequalities.
$$
 b A_j<(b-1-j)2^p,\qquad (bD A_j)^2<(b-1-j)^2\,3^j .
$$
Since $K<b$, for $k<K$ either inequality contradicts the existence
of at least $(1-(k+1)/b)s$ unmarked windows.

For $k\ge K$ repeat the argument in §4. A run of $r$ marked vertices
now has exponent sum below $57/28+(8/5)(r+1)$ between its two
unmarked neighbors, and so admits at most $10^r$ digit lists. For
$r=1,2$ use the same binomial bound as in §4. For $r=3$ the bound
by a power of two is below $2^9<10^3$ and grows by a factor below
10 per increment of $r$. For fixed marked positions with $h$ marks
in $\ell$ runs, the number of words is at most
$$
 10^h C^{\ell+1}\lambda^{k-h-\ell}
           \le C\lambda^k J^h
$$
where $C>\lambda$ and $10C<J\lambda^2$ for these choices.

| $R$ | $J$ | $t$ | $v$ |
|---:|---:|---:|---:|
| 4 | 190 | $1/130000$ | 1.707 |
| 4.1 | 250 | $1/220000$ | 1.7143 |

At least $(1-2/b)s$ windows have unmarked endpoints and their mean
number of internal marks is at most $(k-1)/(b-2)$. Applying convexity
as in §4 yields
$$
  (1-2/b)s\,t^{(k-1)/(b-2)}
       \le C\lambda^k (1+Jt)^{k-1}.
$$
The checker verifies
$$
 \lambda(1+Jt)t^{-1/(b-2)}<v<\sqrt3,\qquad
 CD(v/\sqrt3)^K<1-2/b.
$$
Together these force $(1-2/b)s<Cv^k<(1-2/b)s$, ruling out the last
case.

## 6. A shared prime at a common destination

The shorter words in §5 have an additional property. If an
eight-operation drop has distance divisible by three, one of its
suffixes is itself a drop to the same destination with distance
divisible by three. The following table gives all possibilities
at the large starts considered here.

| Eight-operation word | Suffix | Required start modulo 3 | Example starts | Destination | Distances |
|:---:|:---:|:---:|---:|---:|---:|
| $11010$ | $10$ | $+1$ | 427, 481 | 361 | 66, 120 |
| $11100$ | $1100$ | $-1$ | 23, 35 | 20 | 3, 15 |

Indeed the first suffix begins after $110$, hence at $+1\bmod3$,
and its destination also has that residue. The second suffix begins
after a single 1, hence at $-1\bmod3$, again the destination residue.
The proper prefix and final affine inequalities were checked in §§1
and 5. At length eight the only other possible initial patterns
would either drop earlier or have final slope above one. Equivalently,
at the first downward crossing an ordinary length of eight needs
three odd operations and five halvings. To avoid an earlier crossing
the first two bits must be 1 and the first four must contain three
ones. This leaves precisely the two rows.

**Computer-assisted theorem.** Assume $m\ge2^{71}$ and $m\le4115s^2$.
Count a visit once if it exceeds $Rm$ or begins one of the following
configurations. Use the configuration specified by the row.

* **Length 8.** The visit begins a drop in the table with the
  indicated starting residue, so both distances are divisible by 3.
* **Within length 13.** The visit begins $11011010$ at either
  residue or $11011100$ at $-1\bmod3$. Each contains two drops to
  its final destination with both distances divisible by 3.

Write $U_R$ for this union count, separately for each configuration.

| Configuration | $R$ | Period assumption | Conclusion |
|---|---:|---:|---:|
| Length 8 | 4 | $s\ge2^{115}$ | $U_4>s/375$ |
| Length 8 | 4.1 | $s\ge2^{138}$ | $U_{4.1}>s/425$ |
| Length 8 | 4.5 | $s\ge2^{595}$ | $U_{4.5}>s/2400$ |
| Within length 13 | 4 | $s\ge2^{304}$ | $U_4>s/950$ |
| Within length 13 | 4.1 | $s\ge2^{507}$ | $U_{4.1}>s/1750$ |

In particular, if fewer than $s/425$ visits exceed $4.1m$ in the
second row, that same cycle must contain an actual pair of drops
sharing the prime 3. These are overlapping first drops. The result
leaves open whether consecutive distances along repeated first
drops must share a prime.

To see the extra restriction in the last two rows, consider the
two full words separately.

* In $11011010$ the last five bits are $11010$ preceded by $110$.
  The eight-operation drop therefore starts at $+1\bmod3$ as
  required. The lengths sharing the prime are 8 and 3.
* In $11011100$ with start $-1\bmod3$, the last four bits are
  $1100$, whose start after $1101$ is $-1\bmod3$. Its destination
  also has residue $-1$. The lengths sharing the prime are 13 and 6.
  For example, the two starts 731 and 1235 first fall to 695.
  The eight-operation drop in this word starts at $+1\bmod3$,
  so its distance is **not** divisible by three.

**Proof of the counts.** Apply §5 with the marked vertices just
specified. At $R\le4.5$ the alphabet on an unmarked stretch is
still $\{1,2,3\}$ because $3(4.5m)+1<16m$. For the length-8 test
the forbidden exponent words are
$$
 (2,1,2,2),\quad(2,1,2,3),\quad(1,1,1,3),\quad(3,1,1,3).
$$
The first digit is the incoming exponent fixing the residue by §1.
For the test within length 13 the forbidden words are
$$
 (1,2,1,2,2),\quad (1,2,1,2,3),\quad
 (1,1,2,1,1,3),\quad (3,1,2,1,1,3).
$$
Here only the last two patterns require an incoming digit. A
pattern entirely inside an unmarked stretch always places the
relevant start inside that stretch. The argument never assumes that
an unmarked visit alone determines the incoming digit.

For $R=4.5$ the integer width bound is
$2Q'+\lceil17Q'/100\rceil+2^{20}$ since $9^{100}<2^{317}$.
The other two widths are as in §5. For any of the three widths a
run of $r$ marks between unmarked neighbors has exponent sum below
$2.17+(8/5)(r+1)$. The bound $10^r$ on digit lists remains valid.
The binomial bounds are 10 and 20 at $r=1,2$. The bound by a power
of two is below $2^9$ at $r=3$ and grows by less than a factor of
10 per additional mark.

For completeness, here are the parameters in the notation of §5,
in the same row order as the theorem. The checker repeats every
inequality of that section with the corresponding forbidden patterns,
including the test of every $1\le j<K$.

| Configuration | $R$ | $n$ | $\lambda$ | $C$ | $D$ | $K$ | $J$ | $1/t$ | $v$ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Length 8 | 4 | 512 | 1.638 | 30 | 137 | 350 | 112 | 42000 | 1.690 |
| Length 8 | 4.1 | 768 | 1.650 | 32 | 139 | 420 | 118 | 50000 | 1.697 |
| Length 8 | 4.5 | 1800 | 1.713 | 65 | 147 | 1800 | 222 | 530000 | 1.7232 |
| Within length 13 | 4 | 1800 | 1.690 | 79 | 137 | 920 | 277 | 260000 | 1.7143 |
| Within length 13 | 4.1 | 1800 | 1.709 | 60 | 139 | 1700 | 206 | 360000 | 1.7226 |

## Reproduction

Run the following from the project root with Python 3.10 or later
and assertions enabled. Keep the project files
[cycle_product_band.py](../experiments/cycle_product_band.py) and
[cycle_product_transfer.py](../experiments/cycle_product_transfer.py)
beside the checker. No external packages are needed.

~~~bash
python3 experiments/drop_cycle_dichotomy.py
~~~
