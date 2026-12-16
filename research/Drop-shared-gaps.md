# What a prime can carry through successive first drops

[All 60 pairs of lengths 19 and 8](../experiments/drop_19_to_8.csv) ·
[Exact checks](../experiments/drop_shared_gaps.py) ·
[How the shorter words fit inside 19](Drop-word-insertion.md) ·
[Earlier family table](Drop-prime-indices.md)

Starting at $x$, stop the first time the orbit falls strictly below
$x$. Call the destination $y$ and the distance $g=x-y$. Start again
at $y$ and call the next distance $h$. Lengths count ordinary
operations. Binary words use one bit per halving, with a 1 when
$3x+1$ came immediately before that halving. The destination may
be even.

## The result on one orbit

Consider these two successive first drops. Arrow labels give lengths.

$$
 50{,}013{,}247 \xrightarrow{19} 26{,}703{,}851
                  \xrightarrow{8} 22{,}531{,}375.
$$

Their distances have a common divisor with a prime-index connection.

$$
 \begin{aligned}
 23{,}309{,}396 &= 31{,}372\cdot743,\\
  4{,}172{,}476 &= 31{,}372\cdot133,\\
 31{,}372 &= 4\cdot11\cdot23\cdot31
           = 2\cdot506\cdot P(11),
 \end{aligned}
$$
where $P(j)$ is the $j$th prime. This is the **largest possible**
common divisor for these two particular words. Across all 60
possible choices of a length-19 word followed by a length-8 word,
this pair alone allows both distances to be multiples of 506.

The maximum depends on the chosen pair. At the maximum for each pair, the **entire
list of reduced distance pairs is identical**, starting at
$(743,133)$. This is a statement about two drops along one orbit.
It differs from the [earlier normalization](Drop-prime-indices.md)
of a start and its destination.

## 1. Two words give a linear equation for two distances

For a word with $s$ ones in $k$ bits use
$$
 U=2^k,\qquad V=3^s,\qquad D=U-V,\qquad
 F(x)=\frac{Vx+C}{U}.
$$
Appending a zero leaves $C$ unchanged. Appending a one after $j$
bits changes $C$ to $3C+2^j$. Start at $C=0$.
We consider words with infinitely many first-drop starts. Equivalently,
$D>0$ and every nonempty proper prefix has slope greater than one.
A proper prefix of slope below one would bound all possible starts.
Slope one is impossible at positive length. Each word determines a
single starting residue modulo $U$ by parity lifting, and within
it the full drop requires $Dx>C$.

Let $a,b$ be two such words. For actual successive drops
$x\to y\to z$ with $g=x-y$ and $h=y-z$ the middle state satisfies
$$
              D_a y=V_a g+C_a,\qquad D_b y=U_b h+C_b .
$$
Eliminating $y$ gives
$$
 \boxed{D_b V_a g-D_a U_b h=D_a C_b-D_b C_a=:L.}             \tag{1}
$$
In particular $\gcd(g,h)$ divides $L$. The right side vanishes
only for identical words, as shown in §3.

**When $\gcd(D_a,D_b)=1$, every positive integer solution of (1)
is realized by these two successive first drops.** Indeed the two
expressions for $y$ agree, and the denominator of this rational
number must divide both $D_a$ and $D_b$. Thus $y$ is integral,
and $x=y+g$ and $z=y-h$ solve the two affine equations.
Both are positive, the latter by its affine equation. Integrality
selects the required parity words because each multiplier $V$ is
odd. All proper prefixes expand, and the prescribed gaps are positive.

For distinct words in this coprime case the two coefficients of
$g,h$ in (1) are coprime. This uses $D_a,D_b$ odd and prime to
three for odd-start words. It also holds for the single even word
with $D=1,V=1$. Bézout's identity gives positive solutions to
$$
     D_b V_a u-D_a U_b v=\operatorname{sign}(L)
$$
by shifting both entries along the positive homogeneous solution.
Each solution is coprime. Multiplying by $|L|$ attains the bound
on the common divisor. Conversely every pair attaining it arises
this way. Thus for fixed counts and sign, the reduced pairs are
independent of the words' offsets.

## 2. The complete length-19 to length-8 classification

There are 30 families at length 19 and two at length 8, with no
additional finite ones by the exact first-drop interval check.
For the former, $(U_a,V_a,D_a)=(4096,2187,1909)$. For the latter,
$(U_b,V_b,D_b)=(32,27,5)$. We have $1909=23\cdot83$ and
$83=P(23)$. All length-19 offsets lie between 2059 and 3767.
The length-8 offsets are 23 and 19. In every case (1) becomes
$$
 10{,}935g-61{,}088h=L=1909C_b-5C_a>0 .
$$
Since $10{,}935\cdot743-61{,}088\cdot133=1$, all positive
solutions after dividing by the maximum common divisor are exactly
$$
     (u,v)=(743+61{,}088t,\ 133+10{,}935t),\qquad t\ge0 .
$$
The preceding solution at $t=-1$ has negative entries. The
[table](../experiments/drop_19_to_8.csv) gives the maximum,
the first realizing path and the spacing of its successors for
every pair. Only the reduced pairs at the maximum are being
classified by this formula.

To track 506, call the following words $A,B,C$.

| Word | Length | Family slot | Least start | Affine offset |
|---|---:|---:|---:|---:|
| $A=111111000100$ | 19 | 8 | 1087 | 2507 |
| $B=11010$ | 8 | 1 | 11 | 23 |
| $C=11100$ | 8 | 2 | 23 | 19 |

The [insertion proof](Drop-word-insertion.md) shows why only $A$
among length-19 words permits a drop by a multiple of 23.
Its starts, destinations and distances are
$$
   x=1087+4096t,\qquad y=581+2187t,\qquad
   g=506+1909t=23(22+83t).
$$
Hence $506\mid g$ exactly for $22\mid t$, or equivalently
at ranks $8+660j$ within the length-19 set. The single-family
test does not guarantee anything about the **next** drop.

| Successive words | Largest common divisor | Factorization |
|---|---:|---|
| $A,B$ | 31372 | $2^2\cdot11\cdot23\cdot31$ |
| $A,C$ | 23736 | $2^3\cdot3\cdot23\cdot43$ |

Only the first allows a multiple of 506. One can see the failure
for $A,C$ at the single prime 11. If consecutive gaps were divisible
by 11, all three boundary values would have the same residue $r$.
Each word would require $Dr\equiv C_{\rm word}\pmod{11}$.
The required residues for $A,B,C$ are respectively 9, 9 and 6.

The exact progression of starts giving $A,B$ is
$x=74815+131072t$ with $t\ge0$. Here
$$
  g=34868+61088t,\qquad h=6241+10935t,\qquad
  \gcd(g,h)=\gcd(31372,t-381).
$$
Indeed both expressions vanish modulo 31372 at $t=381$, their
slopes are coprime, and (1) bounds the gcd. In particular both
distances are multiples of 506 exactly for $t\equiv381\pmod{506}$.
The first such pair also attains the maximum. Subsequent pairs
with both distances divisible by 506 need not attain it.

## 3. Any finite list of different patterns

**Theorem.** Prescribe a finite list of first-drop words, each
with infinitely many possible starts. Allow repetitions but require
at least two distinct words. Consider the starts whose initial
sequence of first drops is this list, without restricting what
happens afterwards. Put
$$
 d=\gcd_i D_i,\qquad G=\gcd_i C_i,\qquad
 H=\gcd_{i<j} |D_i C_j-D_j C_i|/d,\qquad J=\gcd(d,G).
$$
Here the division by $d$ applies to the entire gcd of minors.
Let $R$ be the largest divisor of $H/J$ coprime to $d/J$.
For the starts in increasing order, numbered $t=0,1,2,\ldots$,
the common divisor of **all** their successive distances is
$$
             \boxed{ J\,\gcd(R,t-t_0) }                       \tag{2}
$$
for some phase $t_0$ modulo $R$. In particular the maximum is $JR$.
The phase and the set of starting integers can change when the list
is rearranged. The maximum and the distribution of the gcd depend
only on which distinct words are present. For each divisor $f$ of $R$,
the fraction with gcd $Jf$ is $\varphi(R/f)/R$ over every full period.

**Proof.** The concatenated parity word gives one starting class
modulo $2^K$ with $K=\sum k_i$. The drop inequalities restrict
this progression to a nonempty tail because each boundary value
increases affinely with the initial start. Write the starting and
final values as
$$
          x_0=X+2^K t,\qquad x_n=Y+3^S t,\quad S=\sum s_i.
$$
All intermediate boundaries are integers. Every start in this tail
executes the prescribed words as actual first drops.

**Odd divisors.** For odd $m$, every gap is divisible by $m$ iff
all boundary values agree modulo $m$. By induction on the affine
maps this is precisely
$$
                 D_i x_0\equiv C_i\pmod m\quad\text{for all }i.
$$
Take integers $b_i$ with $\sum b_i a_i=1$, $a_i=D_i/d$.
Set $\beta=\sum b_i C_i$. The system is equivalent to
$$
          m\mid H,\qquad d x_0\equiv\beta\pmod m .
$$
Indeed $H=\gcd_i(C_i-a_i\beta)$, since these differences are
integer combinations of the minors $a_i C_j-a_j C_i$ and vice
versa. Also $G\mid H$, so $J\mid H$ and $J\mid\beta$.
For $m\mid H$ solvability requires and suffices that
$\gcd(d,m)\mid G$, since $C_i\equiv a_i\beta$ and the $a_i$
have gcd one. Prime by prime, this condition and $m\mid H$
are equivalent to $m\mid JR$. Indeed for a prime occurring to
higher order in $d$ than in $G$, the exponent is capped by its
order in $G$. For all other primes the cap is its order in $H$.

**Power of two.** Distinct words cannot be proper prefixes of
each other, since one would contract before the other word ends.
Let $r$ be the length of the longest prefix shared by all the
words. Then $r<\min_i k_i$. The fractions $C_i/D_i$ have odd
denominators and reduce modulo $2^{k_i}$ to the starting classes
of their words. The common prefix forces congruence modulo $2^r$,
and some pair differs at the next bit, hence disagrees modulo
$2^{r+1}$. This proves $H>0$ and $v_2(H)=r$ because $d$ is odd.
It also proves that all boundaries except possibly the last agree
modulo $2^r$, and some pair of them disagrees at the next bit.
Thus simultaneous divisibility by $2^e$ is impossible for $e>r$.
For $e\le r$ it requires only $x_n\equiv X\pmod{2^e}$. Since
$3^S$ is odd this selects exactly one residue of $t$.

**Combining the tests.** The odd part of $JR$ is attainable
by the odd test and the free odd residues of $x_0$. The even
part is attainable by the terminal test. Combine the resulting
conditions on $t$ by the Chinese remainder theorem, choosing
$t_0$ attaining $JR$. For each odd $m\mid JR$, subtract the
congruence at $t_0$. The new condition is
$m\mid d(t-t_0)$, equivalent to $m\mid J(t-t_0)$ since
$\gcd(d,JR)=J$. At two, $J$ is odd and the terminal test gives
the same criterion. Every possible common divisor divides $JR$. This proves (2).

If just one pattern is prescribed $n$ times, the argument with
two different words no longer applies. Instead the successive
gaps have ratio $V/U$. Their gcd is the first gap divided by
$U^{n-1}$, since $U,V$ are coprime. With initial start $x_0$,
this gcd equals $(Dx_0-C)/U^n$ and increases by $D$ between
successive possible starts. In particular it is unbounded.

**Consequence at 506.** For an arbitrary finite number of consecutive
first drops, restrict each length to 8 or 19 and each distance to
a multiple of 506. The permitted word lists are precisely all
strings using $A,B$, together with pure repetitions of $C$.
For mixed $A,B$ the maximum is 31372 in any order. The residues
modulo 11 exclude mixing $C$ with either. Pure repetitions of
each word work because the odd congruence modulo 253 is solvable
for each and the final parity can be set odd. Thus there are
$2^n+1$ such lists of length $n$, each realized by infinitely many
starting integers. These are different finite paths. A strictly
decreasing sequence of positive integer boundaries cannot continue
indefinitely.

## 4. A drop inside another drop

Here is a different way for primes to pass between families. Write
an outer first-drop word $W=P I Q$ with an inner first-drop word
$I$. Suppose deleting $I$ leaves a first-drop word $H=P Q$ and
the **next actual first drop** after $W$ has word $H$. Denote the
three drop distances by $g_W,g_I,g_H$, using the start after $P$
for the inner one. Put $a_T=3^{s(T)}/2^{k(T)}$ for any piece $T$.
Then
$$
                 g_H=a_Q(a_P g_W-g_I).                        \tag{3}
$$
In particular, for every prime $p\ge5$ and power $p^e$, divisibility
of any two distances by $p^e$ forces divisibility of the third.
Equivalently the two lowest of their three $p$-adic valuations
are equal.

To see this, let $y=x-g_W$ be the outer destination. Since
$F_I(F_P(x))=F_P(x)-g_I$, one has $y=F_H(x)-a_Q g_I$.
The next destination is $F_H(y)=F_H(x)-a_Pa_Qg_W$.
Subtract. Here $F_H(x)$ is an evaluation of the affine formula,
without requiring its bits to match the orbit at $x$.

For instance take the length-19 word
$111\,[11100]\,0100$ and then the length-11 word $1110100$.
The consecutive drops from 25663 go to 13703 and then 8672.
Within the first, the length-8 drop from 86615 goes to 73082.
The three distances satisfy
$$
 128\cdot5031=81\cdot11960-24\cdot13533,\qquad
 \gcd(5031,11960,13533)=13 .
$$

**A contrasting restriction on the 506 example.** For the outer
word $A$ the inner length-8 word $11100$ after three bits always
drops by $g_I=573+2160t$ when $x=1087+4096t$. If the next actual
word is $B=11010$ of length eight, the three distances have gcd
**one** for every such start. Indeed
$$
 2160g_A-1909g_I=-897,\qquad
 \gcd(897,31372)=23 .
$$
So only 23 could divide all three. But $23\mid g_B$ would force
$23\mid y$ by $32g_B=5y-23$. Since $23\mid g_A$ this implies
$23\mid x$, hence $t\equiv-3\pmod{23}$. In contrast
$23\mid g_I$ requires $t\equiv-1\pmod{23}$. The two requirements
cannot coexist on the same orbit. This applies even without the
extra requirement of divisibility by 506.

## 5. How special is the original product match?

For an ordinary first-drop length $j>1$ let $P_j^*$ be the
product of the least starts in its infinite families. This test generalizes the
observed example at length eight. For $j<k$ look
at position $j$ in the ordered set of length $k$, using one-based
positions. Is that drop exactly $2P_j^*$? The checker compares
the 78 pairs with both lengths occurring between 3 and 34.

| Earlier length $j$ | Later length $k$ | Drop at position $j$ | $2P_j^*$ |
|---:|---:|---:|---:|
| 3 | 21 | 50 | 10 |
| 6 | 34 | 240 | 6 |
| 8 | 19 | 506 | 506 |

These are all cases of divisibility in this range. Only the last
is equality. There is no claim of uniqueness beyond the check.

There is also a simple all-length restriction on the companion
identity $11\cdot23=2^8-3$. Among lengths with infinite odd-start
families, $P_j^*=2^j-3$ holds precisely for 3 and 8. The first
five cases $j=3,6,8,11,13$ give products $5,3,253,6195$ and
$274571625612375$. For $s\ge6$ there are at least $s-1$ families.
With $b=\lceil s\log_2 3\rceil$, use
$1^i0\,1^{s-i}0^{b-s-1}$ for $2\le i\le s$.
Each satisfies the proper-prefix test since $3^2>2^3$ and
the final zeros cross below one only on the last step. All these starts are
$3\bmod4$ because their words begin with 11. At $s=6$ the
product of the five smallest such positive integers is
$3\cdot7\cdot11\cdot15\cdot19=65835>2^{16}$. For each
additional odd input the product lower bound grows by a factor
at least 23 while $2^{s+b}$ grows by at most eight.

Since $3\equiv2^8\pmod{253}$, the divisibility test at length
19 can now be read as
$$
 \gcd(253,2^{12}-3^7)=\gcd(253,2^{44}-1)=23.
$$
The orders of two modulo 11 and 23 are respectively 10 and 11.
This explains why only the factor 23 can be fixed across the
length-19 family. The other factor, 11, depends on the start.
The rank 8 still requires the separate binary ordering calculation.

## 6. What is forced inside a hypothetical cycle?

There is a related restriction that does apply around an entire
cycle. Use the shortened binary word and let $s$ count its ones
and $N$ all its bits in a least positive integer period other than
the fixed odd state 1. Let $m$ be its smallest odd value. Define
$T$ to be the number of positions in the period beginning one of
the following three actual first-drop words.

| Bits | Ordinary length | Start class | Possible shared primes of start and destination |
|:---:|---:|---|---|
| 11010 | 8 | $11\bmod 32$ | 23 |
| 11100 | 8 | $23\bmod 32$ | 19 |
| 1101100 | 11 | $59\bmod 128$ | 5, 17 |

Each residue class realizes the drop starting at its first positive
member. The prime column follows from $\gcd(x,F(x))=\gcd(x,C)$
with offsets 23, 19, 85. The possible gcd is one or a divisor of
the indicated offset. In particular a shared prime is not required.

**Cycle theorem.** With no ceiling on the excursion height,
$$
    \left(15+\frac{3m+1}{m-1}\right)T
    \ge\sum_{x\text{ odd in the period}}\frac m x
    > 3m\big(N\ln 2-s\ln 3\big).                    \tag{4}
$$
Hence at least one such actual drop is unavoidable. For either
earlier test pair $(s,N)=j(72057431991,114208327604)$, $j=1,2$,
if $m\ge2^{71}$ then **more than one in 24 odd visits** begin
one of these three words. The two pairs are examples, not
an exhaustive list of possibilities.

**Proof.** Split the cyclic word into runs $1^{a_i}0^{b_i}$ with
$a_i,b_i\ge1$. Let $x_i$ be the first odd input in the run,
$w_i=m/x_i$, and $W_i$ the sum of reciprocal weights over all
its odd inputs. Each successive odd input in this run is at least
$3/2$ times the preceding one, hence $W_i\le3w_i$.
Call a run rising when $a_i\ge2,b_i=1$. Mark a run in exactly
these cases.

* It is rising and the next run has one 1. This yields 11010.
* It has $a_i\ge3,b_i\ge2$. This yields 11100.
* It has $a_i=2,b_i\ge2$ and the preceding run is rising. This
  yields 1101100, beginning in the preceding run.

Each mark gives a distinct occurrence. An unmarked run is either
rising or falling, the latter meaning $a_i=1$ or
$a_i=2,b_i\ge2$. A rising run cannot be followed by a falling
run if both are unmarked, by the first and third marking rules.

If there were no mark, all runs would have to be rising or all
falling. Each rising run increases the state by a factor at least
$9/8$. Each falling run has at least as many zeros as ones and
decreases it by a factor at most $\lambda^{a_i}$, where
$\lambda=(3+1/m)/4<1$. Neither can occur exclusively on a cycle.

Group each mark with the unmarked runs immediately preceding it,
back to the previous mark. Each group consists of a falling segment,
a rising segment and the marked run. Either segment can be empty.
Let $f$ count **odd inputs** in the falling segment, and let $l$
count **runs** in the rising segment. These two different counts
satisfy $\sum(f+2l+2)\le s$ since each rising and each marked
run has at least two odd inputs.

The following bounds are for a single group.

* A falling run with one odd input has weight at most
  $\lambda w_{i+1}$. One with two has weight at most
  $(5/3)\lambda^2 w_{i+1}\le(\lambda+\lambda^2)w_{i+1}$.
  Iterating backwards from the end of the falling segment,
  whose boundary has weight at most one, bounds the segment by
  $F(f)=\sum_{j=1}^f\lambda^j$.
* The rising segment together with the mark has weight at most
  $A(l)=15-12(8/9)^l$ times its initial weight. For $l=0$ use
  $A(0)=3$. In the first rising run put $b=(2/3)^{a_i}\le4/9$.
  Summing the geometric progression gives
  $W_i\le3(1-b)w_i$ and the single trailing zero gives
  $w_{i+1}\le2b w_i$. Induction bounds the total coefficient by
  $3(1-b)+2b A(l-1)$. This increases in $b$ since $A(l-1)\ge3$.
  Its value at $4/9$ is exactly $A(l)$.

Consequently the total reciprocal weight is at most the sum
of $F(f)+A(l)$ over all groups. Bounding each summand by
$\lambda/(1-\lambda)+15$ gives the left inequality in (4), since
the number of marks is at most $T$. The exact cycle product gives
$N\ln2-s\ln3=\sum_{x\text{ odd}}\ln(1+1/(3x))$. Using
$\ln(1+u)<u$ proves the right inequality.

**Sharper estimate for the two period pairs.** For $m\ge2^{71}$,
replace $\lambda$ by $b_0=0.75001$ in $F$, giving $F_0$. Put
$z=0.24$. The increments of $F_0$ fall below $z$ just after
$f=4$ and those of $A$ fall below $2z$ just after $l=9$.
The checker verifies both comparisons exactly. Hence
$$
 F_0(f)+A(l)\le C+z(f+2l-22),\qquad
 C=F_0(4)+A(9)<12.894 .
$$
Summing gives $\sum m/x\le zs+(C-24z)T$, with $C-24z>0$.
If $T\le s/24$, the mean would be at most $C/24<0.538$.
But the exact log intervals give
$3m(N\ln 2/s-\ln 3)>0.54174$ for these two pairs. This
contradiction proves the claim.

The positions counted here need not be consecutive, nor must their
gaps share a prescribed divisor. Establishing that stronger link
would require another argument.

## Checks and scope

~~~bash
python3 experiments/drop_prime_indices.py
python3 experiments/drop_word_insertion.py
python3 experiments/drop_shared_gaps.py
~~~

The last checker verifies the product comparison, the 60-row table,
3,192 ordered pairs of different words, 3,360 nonconstant triples,
and every string over $A,B,C$ through six words, at selected
starting values. It tests every start in a full gcd period of
31,372 terms for $A,B$. It also verifies the nested identities,
the marking rules for cyclic binary strings of lengths 2 through
15 and the rational bounds in §6. The general arguments are mathematical
derivations, without proof-assistant verification. They apply to
realized finite first drops. The minimum of a hypothetical cycle
would have no first drop, so the theorem alone cannot exclude it.
