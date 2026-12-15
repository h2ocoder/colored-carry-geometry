# Unique low-bit records at interior positions

Use the shortened Collatz map $T(x)=x/2$ for even positive integers and $T(x)=(3x+1)/2$ for odd positive integers. For integers $k \ge 3$ and $L \ge 2$, observe the ordered record
$$
 W_{k,L}(x)=\big(|T^{i+1}(x)-T^i(x)|\bmod 2^k\big)_{i=0}^{L-1}.
$$
Write $K=k+L\ge 6$, $N=2^K$ and $R=2^{K-2}=N/4$.

## A local height test

For any row of the table, admit a start $x=x_0>2$ if there is a trajectory $x_{-b},\ldots,x_0,\ldots,x_f$ with all these entries in $[1,H]$ and indivisible by 3. Only these neighbors are constrained. When $f>L$, the extra forward values are a hypothesis on the trajectory beyond the measured record. When $f<L$, no cap on the remaining observations is needed.

| $K$ | Preceding steps $b$ | Forward steps $f$ | Cap $H$ |
|---|---:|---:|---:|
| even | 1 | 4 | $4R+3$ |
| odd | 1 | 5 | $6R+1$ |
| odd | 2 | 5 | $15R/2+1$ |

**Theorem.** Within each row the record $W_{k,L}$ is injective on the admitted starts. The two inputs may come from different trajectories.

Three direct applications follow.

* On any one orbit, two admitted positions with equal records must be the very same state. If they are at different times this proves a return. A distinct-state segment has pairwise different records at its admitted starts.
* On a nontrivial primitive positive cycle of maximum at most $H$, all records are different. Every state on such a cycle exceeds two and is indivisible by 3. Indeed the only cycle containing 1 or 2 is their two-cycle. An odd step produces a nonmultiple of 3 and all subsequent steps preserve that condition. The same indivisibility holds on an open positive orbit after the first odd step.
* Among $m$ distinct starts, if $e$ fail a chosen row, the number of distinct records is at least $m-e$. If all starts exceed two and all the relevant neighbors are indivisible by 3, let $E$ count the times above $H$ in the enlarged segment. Then $e\le (b+f+1)E$ since a single excessive state can spoil at most that many windows. The same bound works on a cycle with time counted cyclically.

## Arithmetic behind the proof

For clarity we derive the needed collision rule. Set $x_i=T^i(x)$, $d_i=|x_{i+1}-x_i|$, $a_i=x_i\bmod2$ and $p_i=d_i\bmod2$. Then
$$
 x_i=2d_i-a_i,\qquad a_{i+1}=a_i\mathbin{\mathrm{XOR}}p_i,
 \qquad d_{i+1}=(d_i+p_i)/2+a_i(d_i-p_i).
$$
Equal records force the two parity strings to agree throughout or to be complementary throughout. In the first case the initial difference is divisible by $N$. In fact the difference of the last observed gaps is the initial difference multiplied by $3^{a_0+\cdots+a_{L-2}}/2^L$, and is divisible by $2^k$.

In the complementary case, subtract the two gap recursions modulo $2^{k-1}$. At every $i<L-1$, one must have $d_i\equiv p_i\pmod{2^{k-1}}$. Since $k\ge3$, this forces the next gap to have the same parity. Thus the two records have a common $c\in\{0,1\}$ with all observed gaps of that parity and
$$
 d_{i+1}-c=(1+2a_i)(d_i-c)/2\quad (i<L-1).
$$
The divisibility of $d_{L-2}-c$ by $2^{k-1}$ now forces $2^{K-3}\mid d_0-c$. The starts, even one first, have the form
$$
 x=2c+jR,\qquad y=2c-1+j'R,\qquad
 j'\equiv(-1)^{L-1}j\pmod4.                                      \tag{1}
$$
Indeed the final observed gaps differ from $c$ by $2^{k-2}3^s j$ and $2^{k-2}3^{L-1-s}j'$ where $s$ counts the odd steps of the first path before its last observation. Equality modulo $2^k$ gives the congruence. Here $j,j'\ge1$ since both starts exceed two.

## Elimination of all collisions

The same-parity case is immediate at even $K$. Two distinct admitted starts are at least four, so their difference is smaller than $N$ under $4R+3$. At odd $K$ the cap is smaller than $2N$. If their difference is $N$, the larger start is greater than $N$ and its even predecessor would exceed the cap. It therefore has an odd predecessor, making it 2 modulo 3. But $N\equiv2\pmod3$, making the smaller start a multiple of 3.

For complementary parities, consider first $c=0$. Then $y=j'R-1$ undergoes at least $K-2$ successive odd steps, with
$$
 T^t(y)=(3/2)^t j'R-1\qquad(0\le t\le K-2).
$$
For even $K\ge6$ this gives $T^4(y)\ge81R/16-1>4R+3$. For odd $K\ge7$ it gives $T^5(y)\ge243R/32-1>15R/2+1$. The strict inequalities use $R\ge16$ and $R\ge32$, respectively.

It remains to treat $c=1$. A state $z$ can have even predecessor $2z$ and may have odd predecessor $(2z-1)/3$ only when $z\equiv2\pmod3$.

**Even $K$.** Here $R\equiv1\pmod3$ and $1\le j,j'\le4$. The odd start $y=1+j'R$ excludes $j'=2$ by divisibility by 3. If $j'=3$, its sole predecessor is $6R+2$, above the cap. If $j'=4$, its successor is $6R+2$. Thus $j'=1$. By (1), $j=1$ or 3. The first makes $x$ divisible by 3. The second gives $x=3R+2$ whose possible predecessors are $6R+4$ and $2R+1$, one above the cap and the other divisible by 3.

**Odd $K$.** Now $R\equiv-1\pmod3$ and $1\le j,j'\le7$. The odd start excludes $j'=1,4,7$ by divisibility by 3. For $j'\ge5$ its successor is at least $15R/2+2$. For $j'=3$ its only predecessor $6R+2$ already violates the one-predecessor cap. In the two-predecessor row the previous step would be from $12R+4$ or $4R+1$, one above the cap and the other divisible by 3. Thus $j'=2$, and (1) forces $j=2$ or 6. The first makes $x$ divisible by 3. For $j=6$ the possible predecessors are again $12R+4$ and $4R+1$. This proves the theorem.

## Boundary checks and limits

Each cap has an example at $H+1$ which satisfies its other local hypotheses. The following rows give two paths by listing their earliest required predecessor and the corresponding observed start. They demonstrate sharpness of the stated uniform local caps against increasing them by one across all parameter choices in the row.

| $k,L$ | $b$ | $H+1$ | Earliest inputs | Observed starts | Common record |
|---|---:|---:|---|---|---|
| 4,4 | 1 | 260 | 8 and 173 | 4 and 260 | 2,1,1,1 |
| 3,4 | 1 | 194 | 68 and 194 | 34 and 97 | 1,1,5,7 |
| 3,4 | 2 | 242 | 43 and 71 | 98 and 161 | 1,1,5,3 |

In the first example both starts occur on the single path from 173, at times 20 and 1 respectively, with maximum 260 through time 24. No common trajectory is claimed for the other two examples. These witnesses are not nontrivial cycles. No bound on the maximum of a hypothetical cycle follows from the theorem.

Run [interior_records.py](../experiments/interior_records.py) with Python 3.9 or newer and assertions enabled. For $6\le K\le15$ the direct check enumerates admissible states from every possible earliest required neighbor, without using formula (1). It tests 15 height profiles, 100 $(k,L,\text{profile})$ choices and 564,876 records, and verifies the three boundary examples.
