# Where the local three-sum reset stops

The [signed sums proof](Nine-signs.md) uses a three-term reset to keep equal sums from surviving an exposed minimum. Its local mechanism has a sharp phase boundary
$$
 W_*=4\beta-1,\qquad \beta=1-\log_3 2,\qquad
 3^{1+W_*}=81/16=5.0625 .
$$
For $\beta\le W<W_*$ the reset persists. For **every** real $H>81/16$ there are six finite, distinct, positive integer Collatz fragments, of arbitrarily large common length, with the following properties.

* Their initial values are arbitrarily close in relative terms. The left three sum to the same number as the right three. The two final sums also agree.
* Every visited value is coprime to 3, all visited values are distinct across rows and times, and the overall maximum divided by the minimum is less than $H$.
* Strict normalized order holds throughout. The largest normalized row reaches the overall minimum and is then alone on the lower level. The normalized sum difference survives that lone correction.

These are separate fragments. The argument does not require that the six rows be cyclic shifts of one orbit, or that any row return to its own start. This establishes a limitation of the **local** proof. [Prime fragments](Prime-fragments.md) exhibit the same failure for six certified prime starts. It does not preclude a stronger argument using all exposures or a common period. The threshold concerns the allowed phase interval. In applying the reset to an actual cycle one must also account for the padding needed to align the starts. The statement does not require settling the equality case.

[Python construction](../experiments/three_sum_barrier.py) · [Exact output](../experiments/three_sum_barrier_results.txt).

## 1. Why the existing reset works below the boundary

Use the shortened map $2x'=3^b x+b$, $b=x\bmod2$. Write $Y=2x+1$ and $Z=3^{1-e}Y$ with levels $e\in\{0,1\}$. As in the signed sums proof let $z_t$ advance by $\beta$ modulo one, and take $c_t=1$ when $z_t+\beta<1$, otherwise 0. Then
$$
 b_t=c_t+e_{t+1}-e_t,\qquad
 2Z_{t+1}=3^{c_t}Z_t+3-2e_{t+1}.
$$
Level 1 is allowed only at variable positions $z_t\in[0,W]$. Compare two triples. Let $D$ be the right sum of normalized states minus the left sum, and $\delta$ the left count of level 1 minus the right count. All differences $D$ are even. From a variable time to the next one, over a gap $d$ containing $k$ multiplier bits equal to 1,
$$
 2^d\mid D_t,\qquad D_{t+d}=3^kD_t/2^d+\delta_{t+d}.
$$

Put $a=1-2\beta$, $c=3\beta-1$ and $u=W-\beta$. For $\beta\le W<2a$ the variable return map is

| Current phase | Next phase | $d$ | $k$ |
|---|---|---:|---:|
| $[0,u]$ | $z+\beta$ | 1 | 1 |
| $(u,a)$ | $z+c$ | 3 | 2 |
| $[a,W]$ | $z-a$ | 2 | 1 |

Indeed $0<2c<a<\beta$, $a+c=\beta$, $2a=\beta+a-c$, and $2a+\beta<1$. These strict comparisons follow from $0.36907024642<\beta<0.36907024644$, as checked in [nine_bounds.py](../experiments/nine_bounds.py).

If $W<\beta+c=W_*$, then $u<c$. A fresh nonzero difference starting from zero can occur only just before a gap of 1 because $|\delta|\le3$. The next two phases after such a position $z$ are $z+\beta$ and $z+c$. The latter lies in $(u,a)$ as $u+c<2c<a$. Thus the gaps are $1,2,3$, and divisibility gives successive bounds $2,4,0$ at variable positions. At an exposed minimum with $z_A<c$ and $|\delta_A|=1$ the other two positions of such a run cannot intervene. A fresh difference of absolute value 1 contradicts evenness. This uses the same short lookahead as the original argument.

## 2. A nonzero difference for any strictly larger phase width

It is enough to choose an auxiliary width $W$ satisfying
$$
 \beta+c<W<\min(2a,\log_3 H-1).
$$
Fix $z_t=\{t\beta\}$, so $z_0=0$ will be the minimum exposure. We construct levels only for a finite interval of times. All rows will have level zero outside the displayed run. By irrationality, there is an arbitrarily early negative time $S<-10$ with $0<z_S<u-c$, and an arbitrarily late positive time $R>10$ with $u-c<z_R<u$. Irrationality follows from unique factorization of powers of two and three. The density used here also follows by taking an arbitrarily small nonzero rotation step modulo one by pigeonholing, then using multiples of that step to meet any open interval, in either time direction.

Starting at $S$ the first five variable times have offsets $0,1,3,4,6$, with phases $z_S,z_S+\beta,z_S+c,z_S+c+\beta,z_S+2c$. Here $z_S+2c<a$ and $z_S+2c>u$. The two consecutive-choice pairs allow

| Offset from $S$ | 0 | 1 | 3 | 4 | 6 |
|---|---:|---:|---:|---:|---:|
| $\delta$ | 2 | 1 | 3 | 3 | $-1$ |
| $D$ | 2 | 4 | 6 | 12 | 8 |

From offset 6 onward the following rule maintains the difference at variable times for as long as desired.
$$
 D_t=\begin{cases}8&z_t<a,\\12&z_t\ge a.\end{cases}
$$
The count correction on landing is 0 for gap 1 and $-1$ for gap 2. In the latter case $W-a<a$. For gap 3 the correction is $-1$ or 3 according as the landing is below $a$ or at least $a$. Every update respects the divisibility requirement. At time zero the preceding variable time is $-2$ with phase $a$, and the two-step multiplier is $3/4$. The exposed correction now gives
$$
 D_{-2}=12,\qquad D_0=3\cdot12/4-1=8.
$$

To finish, the last five variable times of interest are $R-5,R-2,R,R+1,R+3$. Their phases are $z_R+a-c,z_R+a,z_R,z_R+\beta,z_R+c$. In particular $u<z_R+a-c<a$. Deviate from the persistent rule at $R-2$.

| Offset from $R$ | $-5$ | $-2$ | 0 | 1 | 3 |
|---|---:|---:|---:|---:|---:|
| $\delta$ | As before | $-1$ | $-2$ | $-2$ | $-3$ |
| $D$ | 8 | 8 | 4 | 4 | 0 |

The last phase lies in $(u,a)$ because $z_R>u-c$ and $u+c<a$. Use zero corrections thereafter.

For every $t\ne0$, realize $\delta_t$ by placing level 1 on the first $\max(\delta_t,0)$ left rows and the first $\max(-\delta_t,0)$ right rows. At $t=0$ put level 1 on the first two left rows and all three right rows, leaving only the third left row at level zero. On consecutive variable times, $c_t=1$ and these level sets are nested in descending order. At the two initial pairs their counts are $2\to1$ and $3\to3$ on the left, at the last pair $2\to2$ on the right. In the maintained part the second column is all zero. A variable position followed by a forced position has $c_t=1$ since $W+\beta<1$. A forced position followed by a variable one has $c_t=0$. Hence every prescribed bit $b_t$ lies in $\{0,1\}$.

## 3. Lifting to six genuine integer fragments

Use a common finite interval $[l,r]$ enclosing the run, with forced positions at both ends. These may be taken arbitrarily far out. Let $T=r-l$. For each row $i$ the formal affine endpoint is
$$
 2^T x_{i,r}=3^s x_{i,l}+C_i .
$$
Here $s=\sum_{t=l}^{r-1}c_t$ is the same for all rows by telescoping the levels. Both endpoint levels are zero. The constructed $D_l=D_r=0$ implies $\sum_{i\le3} C_i=\sum_{i>3}C_i$. To see this, run the prescribed affine formulas from equal formal starting values without imposing parity yet. The normalized difference follows exactly the constructed recurrence. At either endpoint $Z=6x+3$, so equality of the normalized sums is equality of the actual sums.

Each row is realized by the single class $x_{i,l}\equiv-3^{-s}C_i\pmod{2^T}$. Indeed integrality at the end forces integrality after each prefix by reducing the endpoint numerator modulo its prefix power of two and cancelling the odd multiplier of the suffix. Every integral step has the prescribed parity. Add $x_{i,l}\equiv1\pmod3$ to keep all later values coprime to 3. By the carry identity the two sums of representatives agree modulo $P=3\cdot2^T$. Take representatives in $[0,P)$ and adjust the last one by their signed difference to obtain exact equality. Adding
$$
 10P(0,1,9,2,3,5)
$$
preserves equality and makes the third left row strictly largest, with all six distinct. Finally add $NP$ to every starting value, where $N$ is any sufficiently large integer.

To ensure strict normalized order throughout, one can increase the starting differences by replacing 10 by an arbitrarily large integer. At any fixed time their normalized differences are affine functions of that integer with nonzero leading coefficients of the original signs. Choose this factor large enough to maintain strict order at every one of the finitely many times, including the last. Then increase $N$.

The leading coefficient of $x_{i,t}$ as a function of $N$ is $P3^{z_t-z_l+e_{i,t}}$. This follows by telescoping the bits $b_t$ and $z_{t+1}-z_t=c_t-\log_3 2$. The unique smallest coefficient occurs in the third left row at time zero, since the other phases are strictly positive. The largest divided by the smallest is at most $3^{1+W}<H$. No two different times have the same coefficient, since their fractional phases differ. At a given time ties in leading coefficient occur only for equal levels, and strict normalized order then separates the actual values. All the asserted properties follow for sufficiently large $N$, including arbitrary relative closeness of the starts.

**Even the opposite exposure can be included.** Take $W$ outside the countable phase orbit so that every used high phase is strictly below $W$. After the difference returns to zero, choose a later variable time $Q$ with $u-c<z_Q<u$ so close to $u$ that $z_Q+\beta$ exceeds all earlier high phases. There is a gap of one, then a gap of two, then three. At $Q,Q+1,Q+3$ give corrections $2,1,-3$ by putting level 1 on the first two left rows, then the first left row alone, then all right rows. The successive differences are $2,4,0$. Use level zero elsewhere after the original reset. This obeys the same transition constraints. In the large common lift the smallest normalized row now uniquely attains the overall actual maximum, just as the largest normalized row uniquely attains the overall minimum. The examples in the checker use the original, shorter construction.

## 4. Reproduction

Run `python3 experiments/three_sum_barrier.py` with assertions enabled. The script uses exact rational phases $3^{z_t}$ and verifies the six actual trajectories, both three-sum equalities, all normalized differences, strict order, distinctness and the asserted height inequality. The example below 5.07 has 507 steps per fragment, 3,048 distinct states and maximum over minimum at most 5.067678. These examples check the construction, independently of any assumption about the existence of a nontrivial cycle.
