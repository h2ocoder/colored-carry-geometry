# Three ways to index a dropping orbit

[Family table through length 19](../experiments/drop_prime_indices.csv) ·
[Exact checker](../experiments/drop_prime_indices.py) ·
[Distribution of common divisors](Drop-gap-distribution.md)

Use the ordinary Collatz operation count $h$ of the
[2024 paper, §3](https://vixra.org/pdf/2403.0077v1.pdf#page=4).
The [earlier paper](https://vixra.org/abs/2309.0109) uses stopping
classes. See also the [Dropping Dictionary](https://whycollatzworks.com/explore/dropping-dictionary.html)
for the binary input and ternary destination descriptions.

For $x>1$ stop as soon as the value $d$ is strictly below $x$.
The drop distance is $g=x-d$. Compress an odd operation and its
forced halving into a 1. A halving alone is a 0. There are $s$ ones,
$k$ bits and $h=k+s$ ordinary operations. The last value may be even.
A **family** means all starts with exactly the same first-drop word.
Write $P(j)$ for the $j$th prime with $P(1)=2$.

Here are three distinct indices.

1. Order the families at a given length by their least starting integer.
2. Order **all** starts of that length and select positions $P(j)$.
3. Factor an integer such as $x$, $g$ or the offset $C$ below, and
   label each prime by its index. A prime start need not have prime
   position in the ordered dropping set.

## 1. What the first families look like

All parameters $t$ in the table run from zero upwards. The last column
is the spacing from this start to the very next start in the ordered
set, counting the wrap to the next group.

| $h$ | Slot | Word | Start $x$ | Destination $d$ | Drop $g$ | $C$ | Next spacing |
|---:|---:|:---:|---:|---:|---:|---:|---:|
| 3 | 1 | 10 | $5+4t$ | $4+3t$ | $1+t$ | 1 | 4 |
| 6 | 1 | 1100 | $3+16t$ | $2+9t$ | $1+7t$ | 5 | 16 |
| 8 | 1 | 11010 | $11+32t$ | $10+27t$ | $1+5t$ | 23 | 12 |
| 8 | 2 | 11100 | $23+32t$ | $20+27t$ | $3+5t$ | 19 | 20 |
| 11 | 1 | 1110100 | $7+128t$ | $5+81t$ | $2+47t$ | 73 | 8 |
| 11 | 2 | 1111000 | $15+128t$ | $10+81t$ | $5+47t$ | 65 | 44 |
| 11 | 3 | 1101100 | $59+128t$ | $38+81t$ | $21+47t$ | 85 | 76 |

For length eight the representatives are $11=P(5)$ and $23=P(9)$.
Recall the [prime-index carry](Prime-index-carries.md) replacing
$p^2$ by $P(p)$. Applied to the **indices**, $9=3^2$ carries to 5.
This equality is particular to the example. At length eleven
the two prime representatives $7$ and $59$ lie two links apart on
$7\to17\to59$. The middle representative is composite.

The checker obtains the counts below by exhaustive residue splitting
with first-drop inequalities. No assumption about convergence is used.

| Ordinary operations $h$ | 1 | 3 | 6 | 8 | 11 | 13 | 16 | 19 | 21 | 24 | 26 | 29 | 32 | 34 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Families | 1 | 1 | 1 | 2 | 3 | 7 | 12 | 30 | 85 | 173 | 476 | 961 | 2652 | 8045 |

## 2. The three arithmetic progressions

Put $U=2^k$, $V=3^s$, $D=U-V$. If the ones occupy positions
$t_0<\cdots<t_{s-1}$ counted from zero, define
$$
 C=\sum_{j=0}^{s-1}3^{s-1-j}2^{t_j}.
$$
Appending a zero leaves $C$ unchanged, and appending a one after
$i$ bits changes $C$ to $3C+2^i$. Iteration gives
$$
                     Ud=Vx+C,\qquad Ug=Dx-C.                    \tag{1}
$$
The word selects one residue $x\equiv-CV^{-1}\pmod U$.
Indeed the two lifts of any prefix give current values differing by
the odd number $3^{s_{\rm prefix}}$, so the next parity picks one lift.
At each proper prefix survival requires $D_i x\le C_i$ with the
corresponding counts. The final drop requires $Dx>C$.
These tests are exact because $3x+1$ itself cannot first cross
down through the original start while the current input is at least
that start.

Any proper prefix with $D_i>0$ puts an upper bound on $x$.
Otherwise the word gives an infinite family precisely when $D>0$.
In this latter case if the least start is $a$ and its drop is $b$,
all triples are
$$
      (x,d,g)=(a,a-b,b)+t(U,V,D)\qquad(t=0,1,2,\ldots).       \tag{2}
$$
For any two distinct starts, the length of their common shortened
parity prefix is exactly $v_2(x-x')$, provided their future parities
are read without stopping. While parities match, each step removes
one factor of two from their difference. At the first odd difference
the decisions disagree. Thus both the ordinary spacing and its
binary valuation carry information.

At a fixed $h>1$ any infinite family has $3^s<2^k<2\cdot3^s$,
since its last bit is zero and every proper prefix has slope above
one. Thus $k=\lceil s\log_2 3\rceil$ and $s$ is unique at that $h$.
The statement here allows finite exceptional families at other
counts without assuming they exist. None occur through $h=34$.
With $R$ infinite families the sorted slots eventually repeat every
$R$ starts, translated by $U$. This follows by moving beyond all
finite exceptions and the beginnings of all the progressions.
In the checked table the periodicity starts at position one.

## 3. A common reduced ratio across every family

**Theorem.** For fixed $s\ge1$, $k=\lceil s\log_2 3\rceil$, each
infinite family has a largest attainable $\gcd(x,d)$, equal to $C$.
The reduced start and destination at this maximum range over the
**same list** for every family. If $s\ge3$, these are exactly the
reduced pairs that occur across all infinite families with these counts.

Since the first bit is 1 and the last one contributes $2^{t_{s-1}}$
modulo three, $\gcd(C,6)=1$. As $x$ is odd, (1) gives
$$
                   \gcd(x,d)=\gcd(x,g)=\gcd(x,C).
$$
In particular every prime power that can be shared by $x$ and $d$
divides $C$. If $p^e\mid C$, exactly one class of $t$ modulo $p^e$
makes $p^e$ divide both, by (2).

Choose positive $a>b$ solving $Ub=Va+1$.
There are infinitely many such pairs. Take
$a\equiv -V^{-1}\pmod U$ with $Da>1$ and set $b=(Va+1)/U$.
Then for **each** offset $C$,
$$
                     (x,d,g)=C(a,b,a-b).                       \tag{3}
$$
This triple satisfies (1), the correct parity congruence and the
strict drop. All proper prefixes expand. Also $\gcd(a,b)=1$, so
the common divisor is $C$. Conversely any start attaining this
divisor reduces to a solution of that same equation.

For uniqueness at $s\ge3$, the two words
$1^s0^{k-s}$ and $1^{s-1}010^{k-s-1}$ are both admissible,
since $3^{s-1}>2^s$ and the remaining final zeros decrease the
slope to its first crossing. Their odd offsets differ by $2^{s-1}$,
so they are coprime. For a reduced pair $(a,b)$ in every family,
$Ub-Va$ must divide every offset by (1). It is positive, hence one.

**Length eight.** The offsets are consecutive primes $23=P(9)$
and $19=P(8)$. The common reduced list is
$(13+32j,11+27j)$ for $j\ge0$. Its first member yields
$$
 299\xrightarrow{\;46\;}253,\qquad 247\xrightarrow{\;38\;}209.
$$
The two triples are respectively $23(13,11,2)$ and $19(13,11,2)$.
The notation describes a ratio of endpoints. The actual first
drop of 13 is to 10. For each matched pair of families the starting
separation is $|C_i-C_j|a$, the destination separation is
$|C_i-C_j|b$, and the drop-distance separation is $|C_i-C_j|(a-b)$.
This also gives identical normalized shapes in the earlier paper's
Pythagorean construction, since the three side formulas are homogeneous.

## 4. Prime positions in the ordered dropping set

With positions numbered from one, a family in slot $i$ has ranks
$i+Rt$ in the checked sets. A prime rank greater than $R$ must
lie in a slot coprime to $R$. For length eight, every prime rank
except 2 selects the $11+32t$ family. For length eleven, every
prime rank beyond 3 selects the first or second family.

For length nineteen the arithmetic also selects a **prime in the
drop distance**. Here $s=7$, $k=12$, $R=30$ and
$$
       D=4096-2187=1909=23\cdot83=23\cdot P(23).
$$
By (2) each family has fixed gap residues modulo 23 and 83.
Exactly one of the 30 families has a gap divisible by 23.
No family has a gap divisible by 83. The exceptional family is
$$
 \begin{aligned}
   i+Rt&=8+30t, &w&=111111000100,\\
   x&=1087+4096t, &d&=581+2187t,\\
   g&=506+1909t=23(22+83t).
 \end{aligned}
$$
Consequently **no prime-numbered position in the ordered length-19
set has a drop divisible by either prime**. This also applies to
positions $P(P(j))$ and further iterates. Yet the first start of
this exceptional family is itself $1087=P(181)=P(P(42))$.
Its first gap is $506=2\cdot11\cdot23$.

The finite certificate is the list of initial gaps, in slot order.
One can check the two primes directly here.

~~~text
107  178  215  286  409  435  474  506  573  668
767  793  832  849  864  946 1026 1043 1095 1205
1207 1354 1386 1453 1464 1535 1658 1712 1822 1893
~~~

The general test is $\gcd(g,D)=\gcd(C,D)$ since $U$ is a unit
modulo $D$. For $p\nmid D$ each power $p^e$ divides the gap
on exactly one class of $t$ modulo $p^e$. For $p\mid D$, every
gap in a family agrees modulo the full $p$-part of $D$.

A gap does not always identify a unique family. Through length
24 all the gap residues at each length are distinct. At length
26 there are 476 families but only 474 residues modulo 6487.
Both 28319 and 28327 first drop by 2802. Adding $65536t$ to
both starts keeps their gaps equal, increasing each by $6487t$.

### Prime positions predict repetitions

For a first drop $x\to d$ with gap $g$ and $k$ shortened bits, the
number of consecutive copies of the same first-drop word, including
the first, is
$$
                     1+\lfloor v_2(g)/k\rfloor .               \tag{4}
$$
The next start $d$ has the same first $k$ decisions exactly when
$2^k\mid g$. Given a match, each proper prefix map $F(y)=ay+b$
has $b\ge0$, so $F(d)/d\ge F(x)/x\ge1$. No earlier drop appears.
The full word sends $d$ to $d-(V/U)g$. Thus the new gap is
$Vg/U$ and $v_2$ falls by exactly $k$. This proves (4).

For a family with ordered ranks $i+Rt$ and gaps $b+Dt$,
at least $r$ copies require exactly
$$
         t\equiv-bD^{-1}\pmod{2^{k(r-1)}} \qquad (r\ge2).
$$
The inverse exists because $D$ is odd. This gives a single
progression of ranks of modulus $R2^{k(r-1)}$. For infinite
families with eventual periodicity, use a common starting group
beyond all finite exceptions and number the intercepts accordingly.
The progression contains infinitely many prime ranks if and only
if the initial rank and modulus are coprime, by the prime number
theorem in progressions cited below.

**Example.** In the ordered length-eight set, positions
$52,44,37$ hold $823,695,587$. Their words are $11100,11100,11010$.
The first gap is $128$, with valuation 7, predicting two copies.
For any odd rank $j$, including every prime rank above two, we have
$$
 x_j=16j-5,\qquad g_j=(5j-3)/2,\qquad w_j=11010 .
$$
Thus $w_j$ repeats on the very next drop iff $j\equiv39\pmod{64}$.
The first prime example is $103=P(27)$, with consecutive drops
$1643\to1387\to1171$ of sizes 256 and 216. The second start has
rank 87. Only the initial rank was required to be prime. Among
prime ranks the limiting proportion with at least $r$ copies is
$2^{-5(r-1)}$, since there is one odd residue modulo
$2^{5(r-1)+1}$ giving that many copies.

## 5. Every finite prime chain can occur in the gap stride

Fix $M>1$ coprime to six. It can include arbitrary powers of
any finite list of primes at least five. Infinitely many $s$
give $M\mid D$, with $k=\lceil s\log_2 3\rceil$.
Indeed choose $s$ a multiple of $m=\varphi(M)$ so that $k$ is
also a multiple of $m$. For $s=mn$ this happens whenever
$\{n\log_2 3\}>1-1/m$, infinitely often by irrational rotation.
Euler's theorem gives $2^k\equiv3^s\equiv1\pmod M$.

At every sufficiently large such level, **each residue modulo $M$
is the gap residue of an entire infinite family**. To see this
take $q=M-1$, $s\ge2q+1$ and construct
$$
       1\ (110\text{ or }101)^q\ 1^{s-1-2q}\ 0^{k-s-q}.
$$
Each triple has multiplier $9/8$, and the dip inside 101 leaves
the slope above one because of the initial 1. The terminal zeros
bring the slope below one only on the last bit. Switching triple
$j$, numbered from zero, from 110 to 101 increases $C$ by
$$
                 2^{2+3j}3^{s-3-2j},
$$
a unit modulo $M$, independently of other switches. Starting from a
singleton set of residues, union with a translate by any unit adds
at least one residue until all are present. Otherwise the set would
be invariant under an additive generator. Since $Ug\equiv-C\pmod M$,
the same coverage holds for $g$. In particular choosing
$M=\prod p^{a_p+1}$ permits prescribed exact valuations $v_p(g)=a_p$
simultaneously across a whole family, at infinitely many lengths.

The checker obtains smaller examples by tracking the actual subset
sums. In each row the listed number of switches already covers
**every** residue modulo $M$.

| $h$ | $s$ | $k$ | $M$ | Switches |
|---:|---:|---:|---|---:|
| 78 | 30 | 48 | $19\cdot67$ | 13 |
| 99 | 38 | 61 | $7\cdot17$ | 18 |
| 368 | 142 | 226 | $5\cdot11$ | 8 |
| 2560 | 990 | 1570 | $5\cdot11\cdot31$ | 14 |
| 2580 | 998 | 1582 | $23\cdot83$ | 15 |

Thus the restriction at 19 does not persist at 2580 even for
the very same prime pair. This table concerns all families, with
no restriction on the ranks of their starts.

## 6. Distribution over long first drops

Take all starts up to $X$ with a first drop of ordinary length
$h=s+\lceil s\log_2 3\rceil$. Let $X$ tend to infinity **first**.
At each fixed length the surviving infinite words are equally
weighted, since all have the same stride. Then send $s$ to infinity.

For every fixed $M>1$ coprime to six, $(x,g)$ becomes uniform on
the $M^2$ residue pairs. A short argument for the offset part is
to condition independent bits on having the required count and
all proper prefix slopes above one. In disjoint fours the choices
1110 and 1101 are interchangeable and contribute a unit difference
to $C$. Thus averaging a nonconstant character modulo $M$ over
one such switch costs a factor at most $\cos(\pi/M)$. There are
linearly many potential positions. The conditioning costs only a
polynomial factor. Equation (1) then converts uniform offsets and
independent uniform starting residues to uniform pairs.

[The detailed proof](Drop-gap-distribution.md) also permits growing
moduli and bounds the tail over large primes. Its consequence for
the entire gcd is
$$
 \Pr(\gcd(x,d)=r)\longrightarrow
 \begin{cases}
 9/(\pi^2r^2),&\gcd(r,6)=1,\\
 0,&\text{otherwise}.
 \end{cases}
$$
For comparison the fixed-length coprime proportions at lengths
26, 29, 32 and 34 are approximately 0.90146, 0.91840, 0.90804 and
0.91526. These are averages of $\varphi(C)/C$ over the families,
since the start is uniform modulo its odd offset $C$.

**Prime starts.** The gap alone also tends to uniform modulo
$M$ if the starts are restricted to primes, in the same order of
limits. At fixed $s$ every word with positive density selects
one odd class modulo $2^k$. By the
[prime number theorem in arithmetic progressions for fixed moduli](https://www.math.tau.ac.il/~rudnick/courses/sieves2015/fixed%20progressions.pdf),
all words still receive equal limiting weight. Conditional on each
word the prime start is uniform on units modulo $M$, using the
same theorem modulo $2^k M$. For every such residue of $x$, the
offset law makes $(Dx-C)/2^k$ uniform modulo $M$. No assertion
about the distribution of iterated prime indices is required.

These limiting statements concern different starting integers.
They neither force a first drop for every start nor establish
independence along a single trajectory.

## Verification

~~~bash
python3 experiments/drop_prime_indices.py
~~~

The checker splits each current residue into its two lifts and
retains the full surviving interval of starts. A prefix with
$D_i>0$ splits this interval at $\lfloor C_i/D_i\rfloor$.
It visits every possible first drop of length at most 34, including
potential finite exceptions. It tests all 12,449 resulting families,
normalizes every odd-start family, and checks the 57-row table
through length 19. It verifies the subset-sum calculations and
directly runs all 8,192 words in the 13-switch example. The
analytic arguments are written proofs, without proof-assistant
verification.

The table uses $P(j)$ in factorizations and one-based positions.
Its reduced columns give the first pair from (3), shared by all
infinite families of a length. The even-start row has no such
entry. Run with `--write-csv` to regenerate the table.
