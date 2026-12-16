# How the drops of lengths 8 and 11 fit inside length 19

[Exact checker](../experiments/drop_word_insertion.py) ·
[Family table](Drop-prime-indices.md)

Starting from 1087, stop at the first value below 1087. The ordinary
Collatz path takes 19 operations and ends at 581. Two shorter first
drops occur inside it. The arrows below count ordinary operations.

$$
1087 \xrightarrow{4} 2447 \xrightarrow{2} 3671
\xrightarrow{8} 3098 \xrightarrow{1} 1549 \xrightarrow{4} 581 .
$$

The segment $2447\to1549$ is itself an 11-operation first drop.
Its middle eight operations are the first drop from 3671.

**Result.** Every length-19 first-drop word can be built by inserting
a length-8 word inside a length-11 word or conversely. Comparing the
fixed points of the shorter affine maps modulo 23 singles out the
word at 1087. The same comparison modulo 83 excludes all words.
Ordering the starting residues then places 1087 eighth. In particular
the divisibility test and the rank calculation are separate steps.

## 1. First drops and first crossings

Write a 1 for an odd step $(3x+1)/2$ and a 0 for an even step $x/2$.
For a bit string $w$, put $k=|w|$, let $s=s(w)$ count its ones
and write $h=k+s$ for its ordinary length. Define
$$
 U_w=2^k,\qquad V_w=3^s,\qquad D_w=U_w-V_w,
 \qquad F_w(x)=\frac{V_w x+C_w}{U_w}.
$$
Here $C_\emptyset=0$, $C_{w0}=C_w$ and $C_{w1}=3C_w+2^k$.
Thus $F_{uv}=F_v\circ F_u$ as affine maps. On actual inputs the
bits must also agree with parity. Each word selects the unique
class $x\equiv-C_w V_w^{-1}\pmod{U_w}$. Indeed the two lifts of
a prefix class to twice its modulus give current values differing
by an odd number, so exactly one lift realizes each next bit.

A **first crossing** is a word whose slope $V_w/U_w$ is below one
while every nonempty proper prefix has slope above one. These are
exactly the words giving infinitely many first drops. A prefix with
slope below one bounds the surviving starts by $D_i x\le C_i$,
where the subscript refers to that prefix. A crossing word survives
all proper prefixes and drops precisely when $D_w x>C_w$. The
uncompressed odd operation cannot produce an earlier drop.

For $s\ge1$ the last bit of a crossing is 0. Consequently
$k=\lceil s\alpha\rceil$ with $\alpha=\log_2 3$. The deficit
$\delta_s=k-s\alpha$ is in $(0,1)$. The crossing words of lengths
8 and 11, obtained by the prefix test, are

| Label | Word | $k$ | $s$ | $D_w$ | $C_w$ | Least start |
|---|---|---|---|---|---|---|
| $A_1$ | 11010 | 5 | 3 | 5 | 23 | 11 |
| $A_2$ | 11100 | 5 | 3 | 5 | 19 | 23 |
| $B_1$ | 1110100 | 7 | 4 | 47 | 73 | 7 |
| $B_2$ | 1111000 | 7 | 4 | 47 | 65 | 15 |
| $B_3$ | 1101100 | 7 | 4 | 47 | 85 | 59 |

At ordinary length 19 the unique crossing counts are $k=12,s=7$.
Section 4 also checks for finite exceptional families.

## 2. Deleting a shorter crossing

**Lemma.** Every first crossing of ordinary length greater than six
contains at least one of $A_1,A_2,B_3$ as consecutive bits.

**Proof.** The word starts with 11, since 0 and 10 already contract.
Assume there is no 11010. Before the first occurrence of 00 every
completed run of ones has length at least two. The first singleton
run would follow a run of at least two ones separated from it by
a single zero, giving 11010 at its ending zero.

There must be a 00. Otherwise, since the word ends in zero, there
are at most $s/2$ zeros. Contraction requires more than
$(\alpha-1)s>s/2$ zeros. Look just before the first 00. A run of
at least three ones gives 11100. A run of exactly two gives 1101100
using the previous run, unless the word starts with 1100, which
already contracts at ordinary length six. This proves the lemma.

**Deletion theorem.** Suppose $s>4$ and
$\delta_s>\delta_4=7-4\alpha$. Deleting the occurrence found in
the lemma leaves another first crossing.

Indeed $0<\delta_3<\delta_4$. The deleted factor has log slope
$-\delta_3$ or $-\delta_4$, so the remaining word still contracts.
The factor is strictly internal. A proper initial contraction is
impossible, and a terminal factor would leave a contracting prefix.
Every proper prefix of the remainder either is unchanged or gains
log slope by deletion. Thus all its nonempty proper prefixes expand.

For $s=7$ the deficits add exactly, $\delta_7=\delta_3+\delta_4$.
The remainder has the complementary length, 11 or 8. Hence it
suffices to try $A_1,A_2$ inserted into the three $B$ words, and
$B_3$ inserted into either $A$ word. A direct concatenation of two
crossings would already drop in slope at the end of the first.

For the converse test, write the host $B=uv$, the inserted crossing
$A$, and $I=uAv$. At an internal cut $j=|u|$, this is a first
crossing precisely when
$$
 \min_{j\le i<|B|}\big(s(B_i)\alpha-i\big)>\delta_{s(A)},
 \qquad B_i=\text{the prefix of }B\text{ of length }i .
$$
Inside $A$ every proper prefix expands. After completing $A$, each
remaining prefix of the host has lost exactly the displayed deficit.

## 3. Which insertions force a prime into every gap?

Write $d=F_I(x)$ and $g=x-d$. Since $U_I g=D_I x-C_I$,
$$
 \gcd(g,D_I)=\gcd(C_I,D_I).
$$
In particular, for a prime dividing $D_I$, divisibility of the gap
is constant throughout the family. To detect it from the shorter
words use the identity
$$
 D_B C_I-C_B D_I
 =2^{|u|}3^{s(v)}\big(D_B C_A-D_A C_{vu}\big).                 \tag{1}
$$
To prove it, let $f_B=C_B/D_B$ be the rational fixed point of
$F_B$. Then $F_u(f_B)$ is fixed by $F_{vu}$ and equals $C_{vu}/D_B$.
Inserting $A$ changes the value at that cut by
$(C_A-D_A F_u(f_B))/U_A$. Multiply by the slope of $F_v$ to get
$F_I(f_B)-f_B$, and clear denominators.

When $\gcd(D_I,D_B)=1$, the gcd of $C_I$ with $D_I$ is exactly
the gcd of the bracket in (1) with $D_I$. In particular for
$p\mid D_I$ with $p\nmid D_A D_B$, one has
$$
 p\mid g
 \quad\Longleftrightarrow\quad
 f_A\equiv F_u(f_B)\pmod p.                                    \tag{2}
$$
These are affine maps evaluated in a finite field. No parity
condition is imposed on the field elements.

At length 19, $D_I=4096-2187=1909=23\cdot83$. The following
rows start at each word's fixed point and apply its successive
bits, omitting the final return. Entry zero is the uncut fixed
point. Entry $j$ is the value at the cut after $j$ bits.

| Word | Modulo 23 | Modulo 83 |
|---|---|---|
| $A_1$ | 0, 12, 7, 15, 0 | 71, 24, 78, 39, 59 |
| $A_2$ | 13, 20, 19, 6, 3 | 37, 56, 43, 65, 74 |
| $B_1$ | 4, 18, 16, 13, 18, 16, 8 | 51, 77, 33, 50, 25, 38, 19 |
| $B_2$ | 19, 6, 21, 9, 14, 7, 15 | 42, 22, 75, 30, 4, 2, 1 |
| $B_3$ | 16, 13, 20, 10, 4, 18, 9 | 23, 35, 53, 68, 61, 9, 46 |

Modulo 83 the two sets of rows have no common value. Modulo 23
the fixed point 0 of $A_1$ never occurs in a $B$ row, and the
fixed point 16 of $B_3$ never occurs in an $A$ row. The fixed
point 13 of $A_2$ gives exactly two candidate cuts.

* Cut 1 of $B_3$ fails. The first eight bits of the insertion
  contain five ones and $3^5<2^8$.
* Cut 3 of $B_1$ works. The word is
  $111\,[11100]\,0100=111111000100$. In (1) the rotation
  $vu=0100111$ has offset 358. The bracket is
  $47\cdot19-5\cdot358=-39\cdot23$.

This proves uniqueness of the family with $23\mid g$ among the
crossings, without testing a list of 30 gaps.

## 4. Why the family occupies slot eight

The starting class is $x\equiv D_I^{-1}C_I\equiv221C_I\pmod{4096}$.
For the selected word $C_I=2507$, giving 1087. Each surviving
word has a representative strictly between 1 and 4096 meeting the
drop inequality. The table counts each resulting word only the
first time it appears, reading rows from top to bottom.

| Inserted | Host | Allowed cuts | New words | New starts below 1087 |
|---|---|---|---|---|
| $A_1$ | $B_1$ | 1–6 | 5 | 2 |
| $A_1$ | $B_2$ | 1–6 | 6 | 1 |
| $A_1$ | $B_3$ | 4–6 | 3 | 1 |
| $A_2$ | $B_1$ | 1–6 | 4 | 1 |
| $A_2$ | $B_2$ | 1–6 | 5 | 1 |
| $A_2$ | $B_3$ | 4–6 | 3 | 0 |
| $B_3$ | $A_1$ | 4 | 1 | 0 |
| $B_3$ | $A_2$ | 2–4 | 3 | 1 |

To exclude additional finite families the checker independently
splits the two parity lifts of every surviving class through 19
ordinary operations. At each prefix with $D_i>0$ it records starts
above $C_i/D_i$ as drops and keeps those at or below it. This
interval calculation returns exactly the same families at 8, 11
and 19, all infinite.

The seven earlier starts are $231,383,463,615,879,935,1019$.
Consequently, for $t\ge0$, the selected family has
$$
 \begin{aligned}
 \text{rank}&=8+30t, & x&=1087+4096t,\\
 d&=581+2187t, & g&=506+1909t=23(22+83t).
 \end{aligned}
$$
Every such rank is composite. Hence no prime rank has a gap divisible
by either 23 or 83. With $P(j)$ the $j$th prime, the inserted
word's offset is $19=P(8)$, its least start is 23 and $83=P(23)$.
The equality between the index of 19 and the slot follows here
from the ordering calculation. The insertion theorem alone gives
no general equality of these indices.

## 5. What the shorter words do on the actual orbit

Deleting the brackets in $111\,[11100]\,0100$ leaves $B_1=1110100$,
which takes 7 to 5. It cannot be applied to 1087 as its first-drop
word. After the first three bits, 7 reaches the even value 26,
whereas 1087 reaches the odd value 3671. Deletion constructs a
different parity word, generally on a different start.

There is also a second representation $11\,[1111000]\,100$.
This gives a relation between two **actual** inner ranks. Put
$L=19+72t$. After two and three shortened steps from $x$ above,
the values are respectively
$$
 y=(9x+5)/4=15+128L,\qquad
 z=(3y+1)/2=23+32(6L).
$$
The $B_2$ drop from $y$ ends at $10+81L$. The $A_2$ drop from
$z$ ends at twice that value. These are first drops relative to
their own starts, as their words and starting classes show.
Thus their ranks in the respective ordered sets satisfy
$$
 j_{11}=2+3L,\qquad j_8=2+12L=4j_{11}-6 .
$$
The same relation holds for every $B_2$ start, since its word is
$1\,[11100]\,0$. At $t=0$ the two inner ranks are
$59=P(P(7))$ and 230, while the outer rank is 8.

Run the checks with Python 3.10 or later and assertions enabled.

~~~bash
python3 experiments/drop_word_insertion.py
~~~
