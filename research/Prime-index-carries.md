# Using exponents to choose a prime-index level

15 December 2026 · [Experiment](../experiments/prime_index_carries.py) ·
[Results](../experiments/prime_index_carries_results.json) · [Earlier index tests](Prime-index-meetings.md)

Let $P(i)=p_i$ be the $i$th prime and $P^e$ mean composition.
The first three rows of the array $P^e(i)$ are

|Level|1st|2nd|3rd|4th|5th|
|---|---:|---:|---:|---:|---:|
|1|2|3|5|7|11|
|2|3|5|11|17|31|
|3|5|11|31|59|127|

There are two independent operations here. One can run the odd
Collatz map $U$ on the column index, giving $3,5,1$ from column 3,
then read the corresponding entries of any row. Row one gives
$5,11,2$ and row two gives $11,31,3$. These are reindexed paths.
They need not be Collatz paths on the displayed primes.

Alternatively, for a factor $p_i^e$ select the entry $P^e(i)$.
That gives $3^2\mapsto P^2(2)=5$ and $5^1\mapsto P(3)=5$.
Multiplying the entries gives $45\mapsto25\mapsto11$.
The terminal value 11 has no repeated prime factor.

## Two rules that agree on 45

The literal lookup rule replaces every maximal power $p^e$ by
$P^{e-1}(p)$. Each nontrivial pass decreases the total number of
prime factors counted with multiplicity, so repetition terminates.

A second rule replaces any pair $p^2$ by $P(p)$, leaving other
factors alone. It also terminates and the final squarefree product
is independent of order. Indeed the primes split into disjoint chains
$p_0,P(p_0),P^2(p_0),\ldots$ where the initial prime has nonprime
index (including 1). Each prime has at most one predecessor and
indices strictly decrease on going back. On each chain let $a_j$
be the exponent at position $j$, starting at zero. The integer

$$
V=\sum_{j\ge0}2^j a_j
$$

is preserved by the pair rule. Its unique binary expansion specifies
exactly the surviving primes on that chain. For 45 the chain begins
$2,3,5,11$ and $V=2\cdot2+4=8$, so the result is 11. This is an
invariant of the pair rule alone. For example $U(45)=17$ belongs
to another chain. At $27=3^3$ the literal rule gives 11 while the
pair rule gives $3\cdot5=15$. Keeping the two rules separate matters.

## A test of the Collatz connection

For $p$ an odd prime and $q=P(p)$ both rules first send $p^2q$
to $q^2$. With $U$ skipping all even states, the first two pairs give

* $45\to17$ and $25\to19\to29\to11\to17$.
* $275\to413\to155$ and $121\to91\to137\to103\to155$.

For $p=7$, the first common odd value is 5. For $p=11$ it is 1.
Testing the first 10,000 odd primes gives the following table.
A control keeps $q$ fixed but replaces $p$ in the first start with
its previous or next prime. Omit even replacements and replacements
equal to $q$. The clock counts $T$ steps, halving once per operation,
and reports the larger of the two times to the first common odd value.

|First start|Pairs|Both times at most 10|Both at most 100|Median larger time|
|---|---:|---:|---:|---:|
|$p^2q$|10,000|2|64|228|
|Previous prime squared times $q$|9,999|0|49|228|
|Next prime squared times $q$|9,999|0|55|228|

The early coincidence in 45 is unusual. The identical medians give
no indication of a large typical speedup. These are descriptive data.
All sampled paths reached 1. No assumption about other paths is needed.

## A restriction on any meeting

For two odd starts $x,y$ sharing a divisor $q>1$ coprime to 6,
suppose $x/y$ is not a power of 2 times a power of 3, allowing
negative powers. If their shortened paths meet after $a,b$ steps
using $k,l$ odd inputs respectively, then

$$
q < 3^{\max(a,b)-\min(k,l)}.
$$

Indeed assume $a\le b$ by exchange. Writing the common state as $z$,
the affine identities give $2^a z=3^k x+C$ and $2^b z=3^l y+E$.
Hence $2^{b-a}C-E=3^l y-2^{b-a}3^k x$ is nonzero and divisible by
$q3^{\min(k,l)}$. Both nonnegative terms on the left are less than
$3^b$, since each length-$h$ additive constant is at most $3^h-2^h$
by induction. This proves the claim. For 45 and 25 the absolute
difference is 135 and $5\cdot3$ divides it.

The restriction holds for the controls too. It explains why a shared
large factor can delay a meeting. It supplies no reason why a prime
and its next level should always lead to an early meeting.
