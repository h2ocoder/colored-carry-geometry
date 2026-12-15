# When two powers can stay above their starts together

[Prime classes](Prime-classes.md) · [First drops](Exceptional-power-descent.md) · [Finite checks](../experiments/paired_powers.py) · [Output](../experiments/paired_powers_results.json)

Let $T(x)=x/2$ at even inputs and $T(x)=(3x+1)/2$ at odd inputs.
Write $\tau(x)$ for the first positive time at which $T^j(x)<x$,
allowing infinity. Call $m$ **late for both** $p,q$ if

$$
\min(\tau(p^m),\tau(q^m))>\lfloor\log_2m\rfloor .
$$

The bases can be any positive integers congruent to 3 modulo 4.
Put $d=v_2(p+1)$ and $e=v_2(q+1)$, ordered so that $d\le e$.

**Equal depths.** If $d=e$, there are just two obstructions to
arbitrarily large exponents late for both.

* $p\not\equiv q\pmod{32}$ and $d\in\{2,3\}$.
* $d=4$ and $q\equiv7p+6\pmod{256}$.

In either case at least one power drops by step 8 for every
positive $m$. In every other equal-depth case there is a constant
$c_{p,q}>0$ such that for all large $K$ the block
$[2^K,2^{K+1})$ contains at least

$$
c_{p,q}2^{0.64K}
$$

exponents late for both. This lower bound also holds for
$d\ge3, e\ge6$, for $d=2,e\ge7$, and for the pair 7 and 11.
We give sufficient conditions for unequal depths without claiming
a full classification in that case.

## One exponent bit controls two decisions

Use odd $m$. Its residue modulo $2^r$, $r\ge1$, fixes the first
$i=d+r$ input parities of $p^m$ and the first $j=e+r$ of $q^m$.
Indeed changing $m$ by $2^r$ changes the input at valuations
$d+r,e+r$ respectively, by successive squaring. Shared parity
steps remove exactly one factor of two from a difference.

Write $s,t$ for the respective counts of ones so far, and put
$\alpha=\log_2 3$. The margins $s\alpha-i,t\alpha-j$ measure
the log base 2 of the slope on each prefix. Keeping them positive
at all positive times guarantees strict growth above each start.
At $r=1$ each input word consists of $d$ or $e$ ones followed
by a zero, since $T(x)+1=3(x+1)/2$ at odd inputs. The initial
margins are $h(d),h(e)$ where $h(d)=(\alpha-1)d-1>0$.

Let $x=T^i(p^m), y=T^j(q^m)$. The two choices of the next
exponent bit toggle both current parities $b,c$. Write
$g=b\mathbin{\mathrm{xor}}c$. Define odd residues modulo 4 by

$$
A=3^s p^m\frac{p^2-1}{2^{d+1}},\qquad
B=3^t q^m\frac{q^2-1}{2^{e+1}},\qquad z=[A\ne B\pmod4].
$$

Changing $m$ to $m+2^r$ adds $A,B$ to $x,y$ modulo 4.
For example the exact first increment is
$3^s p^m(p^{2^r}-1)/2^{d+r}$. The normalized last factor is
constant modulo 4 for $r\ge1$, by squaring and $d+r\ge3$.
The signs $A,B$ do not depend on the undecided bit.

After the decision the new value of $z$ is
$z'=z\mathbin{\mathrm{xor}}g$, because each odd input
contributes a factor of 3. Also the parity of $T(x)$ is bit 1
of $x$ (numbering from zero). Adding $A$ flips this bit by
$b\mathbin{\mathrm{xor}}[A\equiv3\pmod4]$, and likewise for
$y$. Thus **the two bit choices give opposite values of the next
mismatch $g'$ exactly when $z'=1$**. This rule concerns the
next mismatch regardless of later exponent bits.

## Extending a safe prefix

A prefix with positive margins throughout admits indefinite
extensions of positive margins under either condition below.

* $z=0$ and both margins exceed 1.
* $z=1$, both margins exceed 1, and the larger exceeds 2.

On a match choose both inputs odd. On a mismatch with $z=0$
choose the bit forcing the next pair to match. This is possible
because $z'=1$. At the following mismatch, now with $z=1$,
give the odd input to the side that lost the previous mismatch.
This returns $z$ to zero. The two mismatches and at least one
intervening match give each side at least two ones in three
decisions, gaining at least $2\alpha-3>0$. Neither side loses
more than one unit at any intermediate time. Extra matches help.
If starting with $z=1$, allocate the first unpaired loss to the
larger margin, reaching the first condition.

Along this extension each side gets at least $2n/3-2$ ones in
$n$ new decisions, by splitting into the paired groups, extra
matches and at most two unpaired mismatches. This constructs
compatible finite prefixes. It does not assert that the infinite
bit string is the expansion of a positive integer.

To count actual exponents, extend a seed of $r$ bits by
$n=\lceil 3(K+1)/(2\alpha)\rceil+3$ bits. Since $3/(2\alpha)<1$,
for large $K$ this uses fewer than $K$ bits and both controlled
words end before step $K$. Each side has accumulated more than
$K/\alpha$ ones, enough to keep every remaining slope positive
through $K$ even if all subsequent inputs are even. The unassigned
bits of $m$ give $2^{K-r-n}$ choices in the block. This gives the preliminary exponent
$1-3/(2\alpha)$. The last section improves it to $0.64$.

## Equal depths

If the bases agree modulo $2^{d+2}$ then $z=0$ initially.
Keep choosing matched ones through $v_2(p-q)$ decisions, or
indefinitely for identical bases. If the first disagreement
is at index $l\ge5$ counting from zero, the two margins
$(l-1)\alpha-l$ exceed 1 and $z$ is still zero. When $d\ge6$
even the initial margins exceed 2.

For $d=2,3$ with $v_2(p-q)<5$ there is an earlier mismatch.
For $d=2$ at index 3 one side then has word 1100, or at index
4 one side has 11010 unless both already had 1100. For $d=3$
the losing prefix is 11100. Each produces a first slope below 1.

The remaining cases are $d=4,5$ and $v_2(p-q)=d+1$.
For any desired bit precision $d+r$ write
$P=2^d-1$ and $p\equiv P^a,q\equiv P^{au}\pmod{2^{d+r}}$
with $a,u$ odd modulo $2^r$. Such exponents exist uniquely,
since the odd powers run through precisely the class of $P$
modulo $2^{d+1}$ by the valuation formula. We have $u\equiv3\pmod4$.
Replace $m$ with $w=am\bmod2^r$, so the inputs are represented
by $P^w,P^{uw}$. The value of $z$ is preserved too, as the two
normalized increments are multiplied by the same odd factor
$a$ modulo 4. This follows from the odd geometric sum for
$(P^{2a}-1)/(P^2-1)$, and $r\ge2$ in the table.

The following seeds use $u,w$ modulo $2^r$. The last three columns
give the final counts of ones and the sign bit. Each row can be
checked using just $d+r$ low bits of each input.

| $d$ | $r$ | $u$ | $w$ | $s$ | $t$ | $z$ |
|---:|---:|---:|---:|---:|---:|---:|
|4|4|3|15|7|6|0|
|4|4|11|13|6|7|0|
|4|5|31|13|7|7|1|
|4|6|15|13|8|7|0|
|4|6|47|3|7|8|0|
|5|3|3|5|7|6|0|
|5|4|15|1|7|7|1|
|5|5|7|1|8|7|0|
|5|5|23|7|7|8|0|

All have positive prefix margins and end in one of the extension
conditions. The sole omitted class is $d=4,u\equiv7\pmod{16}$,
equivalently $q\equiv p^7\equiv7p+6\pmod{256}$.
For $w=1,3,5,7,9,11,13,15$ respectively, one side has first
slope below 1 at time $7,8,8,7,7,8,8,7$.
This follows by applying the parity word test to
$15^w,15^{7w}\bmod256$.

To verify *actual* drops, at a first slope crossing with $s$
ones at positions $i_0,\ldots,i_{s-1}$, the numerator constant is
$C=\sum_k3^{s-1-k}2^{i_k}\le s3^{s-1}$ since $2^{i_k}\le3^k$
at earlier prefixes. At crossing times $4,5,7,8$ the thresholds
$s3^{s-1}/(2^j-3^s)$ are $6/7,27/5,108/47,405/13$.
Inputs above these thresholds drop. The small candidates 3
and 15 drop directly at times 4 and 7 respectively. Even
exponents always drop by time 2.

## Unequal depths

At $r=1$ for $p=2^d k-1$, $k$ odd, use the representative
$m=1$. Then $x=(3^d k-1)/2$, and $A\equiv3^d k\pmod4$
except for $d=2$, when the sign reverses. Consequently after
the first aligned choice $z'=0$ when both depths exceed 2, and
$z'=1$ when just one is 2.

For $d\ge3,e\ge6$, giving the first aligned one to the smaller
depth yields margins at least $h(3)+\alpha-1$ and $h(6)-1$,
both above 1. Now $z'=0$. For $d=2,e\ge7$ give the first two
ones to the smaller depth. Both margins exceed 1. If the second
decision was a mismatch then $z$ has returned to zero. If it
was a match, the larger depth has margin at least
$h(7)-1+\alpha-1>2$.

For the concrete pair $7,11$, take $m\equiv5\pmod{32}$. The
first eight decisions for 7 are 11101101 and the first seven
for 11 are 1101111. Both have six ones and positive margins
throughout, with final margins above 1 and 2 respectively.
Here the sign bit is zero, and the margins also suffice under
either value of the sign bit. The seed admits extensions, while
arbitrarily chosen higher bits need not give a long delay.

For other unequal depths a finite search can either find a seed
or show no surviving prefixes at a given depth. There is a useful
bound on the unresolved fraction of *relative exponent classes*
$u$ when normalizing the two bases separately by $2^d-1,2^e-1$.
At a surviving prefix fix its next four exponent bits to give the
first side four ones. The next four bits of $u$ can produce any
four decisions on the second side, since $w$ is odd and the
exponent-to-parity map is bijective at each successive bit.
One of the 16 choices matches all four ones, adding
$4(\alpha-1)>2$ to both margins. Hence after $n$ additional
bits the fraction with neither a seed nor extinction of the
positive-slope prefixes is at most $(15/16)^{\lfloor n/4\rfloor}$.
This proportion over residue classes makes no assertion about every
fixed pair of integers.

## A stronger count from the same choices

For **every** pair admitting a prefix with the extension conditions
above, the number of exponents late for both in a sufficiently large
block is at least

$$
\boxed{c'_{p,q}\,2^{0.64K}} .
$$

In particular this applies to 7 and 11. This is an asymptotic lower
bound. The constant produced by the following block argument is small.

First use the deterministic extension until both margins exceed
80,000. This is possible because $2\alpha/3>1$. Fix the resulting
$r$ low bits, with $r$ independent of $K$. From now on, balance
the ones over blocks of choices. We will use five streams of bits,
each with symbols good and bad.

**A match.** Read stream A. Choose 11 for good and 00 for bad,
except when the match is already committed by the rule below.

**A mismatch with $z=0$.** This opens a pair of mismatches.
One bit choice forces a match next. Let $P$ be the side receiving
the odd input under that choice. Importantly, $P$ is known
*before* choosing the bit. Read the next symbol of stream $B_P$,
using separate streams for the two possible sides.

* Good gives $P$ the one and forces a match next. Commit to 11
  at that match.
* Bad gives the other side the one and forces a mismatch next.

**A mismatch with $z=1$.** This closes the last open pair.
Read the next symbol of stream $C_P$ using the same $P$ that
was recorded on opening. Good gives the one to the side opposite
$P$, and bad gives it to $P$. If the construction begins with
$z=1$, handle the first unpaired mismatch deterministically at
cost at most 1 in either margin.

Each pair accounts for its two mismatches and, for good $B_P$
symbols, the committed 11. All other intervening matches are
accounted for by A. At any cutoff at most one pair is unfinished.

Make each stream from independent uniform blocks of 10,000 symbols
containing exactly 2,900 bad choices. This is a way of counting
available paths. Each full block of A gives both sides 7,100
ones in 10,000 decisions. For a given $P$, take 10,000 closed
pairs of that type in aligned blocks of $B_P,C_P$. The side $P$
gets 7,100 ones at openings and 2,900 at closings. The other side
gets 2,900 at openings and 7,100 at closings. Add the 7,100
committed matches to obtain **17,100 ones for each side in 27,100
decisions**. The gains in both margins are strictly positive since

$$
3^{7100}>2^{10000},\qquad 3^{17100}>2^{27100}.
$$

At a cutoff the incomplete blocks of A and the two types of pairs
can cost at most $10{,}000+2\cdot30{,}000$ in either margin,
including any pending pair. The initial reserve covers this and
the one unpaired mismatch.

Suppose $n$ decisions consume $a$ symbols of A and $b$ opening
symbols. At least $0.29b-20{,}000$ openings are bad, so

$$
n\le a+2.71 b+20{,}001.
$$

At least $b-1$ closing symbols have been read. The exponent bits
recover all consumed symbols. At an opening the current bit already
determines whether the next position is a match. Thus for
$M=\binom{10000}{2900}>2^{8672}$, each length-$n$ continuation
has probability at most

$$
M^{5-(a+2b-1)/10000}\le C\,2^{-0.64n}.
$$

Indeed at most five blocks are partially read, and
$0.64\cdot2.71\cdot10000=2\cdot8672$.
The reciprocal is a lower
bound on the number of distinct continuations. Take $n=K-r$ and
set bit $K$ of the exponent to 1. Every resulting exponent lies in
the required block and keeps both slopes positive through step $K$.

This proof gives many different **finite** exponents. An infinite
sequence of choices need not eventually have all zero high bits.
