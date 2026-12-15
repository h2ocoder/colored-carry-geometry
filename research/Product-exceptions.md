# Four primes, eight starts, two sharp limits

[Product grid](Product-differences.md) · [General product criterion](Three-product-control.md) · [Finite checks](../experiments/four_primes.py) · [Output](../experiments/four_primes_results.json)

We use $T(n)=n/2$ on even inputs and $T(n)=(3n+1)/2$ on odd
ones. One step includes one division by two. Let $\tau(n)$ be
the first positive time below the start, or infinity. A start
survives through $L$ if $\tau(n)>L$.

Take the four prime powers

$$
A=3^a,\qquad B=7^b,\qquad C=11^c,\qquad D=19^d.
$$

The question is how many of the following can stay up together.

$$
A,\ B,\ C,\ D,\ ABC,\ ABD,\ ACD,\ BCD .
$$

These are the eight products using an odd number of factors.
With odd exponents all other nonempty products are 1 modulo 4
and drop at step two. All exponents below are positive.

| Choice of exponents | Universal upper bound | Attainable for every finite $L\ge8$ |
|---|---|---|
| Independent | At most seven survive step 4 | Seven survive through $L$ |
| All equal | At most three survive step 8 | Three survive through $L$ |

The independent maximum has a short constructive proof. The common
maximum uses an exact finite game with a separate check of its
invariant. In both results the exponents can change with $L$.

## 1. Why one of the eight must fall

Even one even exponent gives an individual drop at step two.
For odd exponents the three values $A,C,D$ all equal 3 modulo 8.
Each is therefore 3 or 11 modulo 16. The first case has parity
word 1100 and drops at step four, since $T^4(x)=(9x+5)/16<x$
for $x>1$. The second case has word 1101 and stays up through
step four. If all three stay up, then

$$
ACD\equiv 11^3\equiv3\pmod{16}.
$$

This forces $ACD$ down at step four. In particular the obstruction
already occurs among $A,C,D,ACD$.

## 2. Every one of those four can be the only early drop

Take $L\ge5$. We first construct **two** residues $X,Y$ with
$v_2(X+1)=2$ and $v_2(Y+1)=3$ for which

$$
X,\qquad Y,\qquad YX^2
$$

all survive through $L$ by positive slopes. Here a prefix of
$j$ decisions with $s$ odd inputs has slope $3^s/2^j$.
If this is greater than one, the iterate is strictly above the
start because the constant term is nonnegative. Write
$\alpha=\log_2 3$ and call $s\alpha-j$ the margin.

Use $X\equiv3\pmod8$, $Y\equiv7\pmod{16}$ initially.
The words start 110, 1110, 1111 respectively, since
$YX^2\equiv15\pmod{16}$. Now extend $X$ from $i-1$ bits to $i$
and $Y$ from $i$ to $i+1$, starting at $i=4$.
Toggling a new bit changes the next parity of that input and
also the next parity of $YX^2$. For the squared input use

$$
(X+2^{i-1})^2-X^2=2^i(X+2^{i-2}),
$$

whose valuation is $i$. Sharing $j$ low bits gives exactly the
first $j$ parity decisions, since each matching decision removes
one factor of two from a difference.

There are four available vectors of next parities. They comprise
all vectors with one prescribed parity of the number of zeros.
Choose 111 if available. Otherwise there is a choice of which
one path takes a zero. Give the first such zero to $YX^2$,
the second to $Y$, the third to $X$, and repeat.

Even if the first three zeros occur on consecutive rounds, the
initial margins $4\alpha-4,3\alpha-4,2\alpha-3$ in this order
can absorb the respective worst losses $1,2-\alpha,3-2\alpha$.
Every full group of three compulsory zeros gains $2\alpha-3>0$
on each path. Extra 111 rounds only help. Continue until even
the shorter prefix for $X$ has length $L$.

For any base $p$ of depth $f=v_2(p+1)\ge2$, odd powers of $p$
fill exactly the depth-$f$ class at precision $L\ge f+1$.
This is the [odd-power relabeling](Prime-classes.md) from
$v_2(p^k-1)=f+v_2(k)$ for even positive $k$.
Hence we can realize $A,C,D\equiv X$ and $B\equiv Y$
modulo $2^L$. Then $ABC,ABD,BCD$ all have the word of $YX^2$.
Only $ACD$ drops early.

To make a chosen singleton among $A,C,D$ the sole early drop,
set it equal to $X^{-1}$ modulo $2^L$ instead. Its depth is
still two. Now $ACD$ equals $X$ and each triple containing $B$
equals either $Y$ or $YX^2$ at this precision. The changed
singleton equals $11^{-1}=3\bmod16$, so it drops at step four.

The same proof works for **any three bases of depth two and
one of depth three**. It also gives at least $c\,2^{1.80K}$
independent exponent tuples per choice of early drop in
$[2^K,2^{K+1})^4$ for all sufficiently large $K$, surviving
through $K$ on the other seven paths. Indeed the
[three-path count](Three-product-control.md#3-counting-simultaneous-delays)
gives that many pairs of exponents for $X,Y$ in the block.
The argument there keeps positive margins through $K$. Each
residue pair arises at most $2^{2+3}$ times in the block, and
the required labels on all four factors can be realized there.
The [product counting proof, §5](Product-mixing.md) strengthens
this lower bound to $c'2^{(3h-1)K}K^{-9/2}$ where
$h=0.9499555\ldots$ is the binary entropy at $1/\log_2 3$.

## 3. Equal exponents change the answer

Set $a=b=c=d=m$. The eight bases in order are

$$
3,7,11,19,231,399,627,1463.
$$

Even $m$ gives eight drops at step two. For odd $m$ the low six
bits of $m$ determine the first eight decisions for each base,
by successive squaring. Every first slope crossing through step
eight gives a true first drop here, as in the
[small-start check](Paired-powers.md). Checking the 32 odd
residues gives the **entire list** for which at least three
starts survive through eight.

| $m\bmod64$ | Surviving bases, each raised to $m$ |
|---|---|
| 5, 37 | 7, 11, 399 |
| 39, 47 | 19, 399, 627 |
| 55 | 399, 627, 1463 |

There are no four survivors at step eight. At step seven
there can still be four, for example when $m=7$.
Already this finite test forces $399^m$ to be among every
triple with a longer delay.

**All three rows admit arbitrarily long simultaneous delays.**
For each triple below use the indicated low $r$ exponent bits.
In the last column the entries are the odd counts through
$r+v_2(p+1)$ decisions for the respective bases $p$.

| Bases | $r$ | $m\bmod 2^r$ | Odd counts |
|---|---:|---:|---|
| 7, 11, 399 | 54 | 2480154791628997 | 43, 42, 43 |
| 19, 399, 627 | 43 | 8096215475815 | 35, 37, 35 |
| 399, 627, 1463 | 42 | 328650699959 | 36, 35, 35 |

The [seed checker](../experiments/four_primes.py) tests positive
margins at every prefix and final margins above 10 by integer
comparison. The [three-path game](Triple-game.md) then extends
these bits to any finite deadline. Each triple even admits
at least $c\,2^{\eta K}$ common exponents $2^K\le m<2^{K+1}$
with all three first drops greater than $K$, where
$\eta=1-11/(7\log_2 3)>0$. The claim is for each triple as a set.
No claim is made about every residue within a row.

## 4. Actual first-drop examples

The entries below are direct first-drop times, using integers.

| Start | $(a,b,c,d)=(67,101,21,103)$ | $a=b=c=d=951$ |
|---|---:|---:|
| $A$ | 21 | 5 |
| $B$ | 32 | 5 |
| $C$ | 18 | 4 |
| $D$ | 20 | 7 |
| $ABC$ | 34 | 5 |
| $ABD$ | 16 | 29 |
| $ACD$ | 4 | 35 |
| $BCD$ | 16 | 24 |

The [saved examples](../experiments/four_primes_results.json)
also include four independent tuples through step 128.

In both constructions one may arrange that **all eight eventually
drop** while preserving any given finite delay pattern above.
For a common exponent, freeze enough low bits to preserve the
required decisions. Pick a surviving path, then use further bits
to force consecutive even inputs on that path until its slope is
below one. Each new exponent bit freely toggles the next decision
on that path. Freeze the extension and repeat on the next path,
retaining every crossing already obtained. In the independent
case work at a common input precision $i$ above all depths. One
new bit of any factor in the selected product toggles its next
decision. Advance the other factors to the same precision and
continue. Finally choose exponents in the resulting classes large
enough that every start exceeds $3^J$ for the largest crossing
time $J$. The additive numerator is less than $3^j$ at step $j$,
so all the crossings force genuine drops. This last construction
allows the exponents to grow beyond the block used for counting.

## 5. A sharp threshold for factors of the same depth

Suppose now all bases have depth $d$ and their positive odd
exponents may vary independently. Require **every** product of
an odd number of factors to survive the same arbitrary deadline.

| Depth | Largest possible number of factors for arbitrarily long joint delays |
|---|---:|
| 2 or 3 | 2 |
| 4 or 5 | 6 |
| At least 6 | At least 6, with upper bound $2^{\lceil d\log_2 3\rceil-d}-2$ |

The upper bounds follow from the
[sharp first-opportunity theorem](Subproduct-threshold.md).
Two factors impose only the two singleton tests and each can
independently prescribe all ones after its forced prefix.

For the six-factor lower bound take any depth $d\ge4$.
At every finite precision we can arrange that
$X,X^{-1},X^3$ have positive margins through the desired step.
To see this, write $P=2^d-1$. The [seed check](../experiments/four_primes.py)
uses $X=P^m$ modulo $2^{d+r}$ for $4\le d\le23$. For each
depth it verifies a seed for $X,X^{-1},X^3$ with margins above
10. For $d\ge24$ take $X=P$ at precision $d+4$. All three
residues have depth $d$, so the first $d$ inputs are odd and
even four consecutive losses leave margin at least
$d(\alpha-1)-4>10$. Now use the power-function case of the
[three-path game](Triple-game.md), with $X$ as the free variable.
The inverse always means a modular inverse at the finite
precision required.

Realize four prime powers with residue $X$ and two with residue
$X^{-1}$. The possible sums of an odd number of the signs
$+1,+1,+1,+1,-1,-1$ are exactly $-1,1,3$. Hence all 32 products
of an odd number of these six factors survive. Any smaller number
of factors follows by discarding some. This proof concerns
arbitrary finite delays, not one fixed tuple for all deadlines.

## Further results and checks

* [The $3^a5^b$ grid](Product-differences.md) permits every
  two-position separation at arbitrary finite deadlines.
  Three positions can force a drop by step five.
* [A test for any number of factors](Three-product-control.md)
  classifies the simultaneous delay of all factors and the full
  product. It also treats powered products $xy^{2^r}$.
* [Signed exponents](Sparse-products.md) give a sharp bound of
  788 steps for an infinite family of $3^a5^b$.
* [Product counts](Product-interval-bound.md) compare a
  two-dimensional box of exponent pairs with ordinary odd starts.
* [Products of surviving residues](Product-mixing.md) give
  uniform representation bounds and joint-delay counts.

To reproduce the numerical examples and the small seed tests,
use Python 3.9 or later with assertions enabled. The computer-assisted
extension has its own [reproduction instructions](Triple-game.md).

```bash
set -e -o pipefail
python3 experiments/four_primes.py | cmp - experiments/four_primes_results.json
python3 experiments/three_product_control.py
python3 experiments/subproduct_threshold.py
```

A drop of one subproduct has no known implication here for the
first drop of another. In particular these results do not prove
descent of every Collatz start.
