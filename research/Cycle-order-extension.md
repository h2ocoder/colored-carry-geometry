# Recovering the order at arbitrary height

[Earlier height bound](Cycle-period-divisors.md) · [Exact arithmetic checks](../experiments/cycle_order_extension.py)

Let a nontrivial positive integer cycle have distinct odd states $x_i$,
minimum $m=x_0>1$, least odd period $s$, and $2^{e_i}x_{i+1}=3x_i+1$.
Put
$$
 N=\sum_i e_i,\qquad p=N-s,\qquad G=\gcd(s,N)=\gcd(s,p).
$$
Multiplying $3<3+1/x_i<4$ around the cycle gives $0<p<s$.
Reduce each state to the interval $[2m,4m)$ by a power of two.
In increasing order of these reduced values, write
$$
 z_j=\lfloor\log_2(X_j/m)\rfloor,\qquad
 c_j=2^{1-z_j},\qquad Y_j=c_jX_j,\qquad
 2m=Y_0<\cdots<Y_{s-1}<Y_s=4m,
$$
where $X_j$ is the odd state at rank $j$, rather than time $j$.
Distinct odd states cannot differ by a power-of-two factor.

**Theorem.** Supply $s,N$ and the following labels in rank order
$$
 L_j=\begin{cases}
 0& z_j=0\ \text{or}\ 1,\\
 z_j& z_j\ge2.
 \end{cases}
$$
Thus only the ranks and layers of the states above $4m$ have to be
specified. No upper bound on the largest state is assumed. These data
determine the permutation of ranks induced by the odd step, even
when reduction changes the order of the images. They also determine
all fractional parts $\{Y_j\}$. At most **one additional integer**
is needed to recover every state. It is a specified gap between
successive integer parts of the reduced states.

In fact, for fixed data, distinct cycles have minima differing by
at least $s/(2G)$. Hence a closed interval $[B,C]$ contains at most
$1+\lfloor 2(C-B)G/s\rfloor$ such minima. The result does not count
the possible label lists or exclude all nontrivial cycles.

## 1. Sorting the images from their powers of two

Let $U_j=3Y_j+c_j$ and let $A_0<\cdots<A_{s-1}$ be the increasing
rearrangement of the $U_j$. Each $U_j$ belongs to $[6m,12m)$,
since $X_j\le 2^{z_j+1}m-1$. Its ratio to the reduced successor is
$2^{e_i+z_{\rm next}-z_j}$, necessarily 2 or 4. This ratio is 2
for successors at least $3m$ and 4 for the rest. The images are
distinct and the sum of their exponents is $N$, so exactly $p$
ratios are 4. With $r(k)=(k+p)\bmod s$ this gives
$$
 A_k=2^{a_k}Y_{r(k)},\qquad a_k=1+[k+p\ge s].               \tag{1}
$$
We need to match each sorted output $A_k$ with its input $U_{J_k}$.

Extend $v_2$ to dyadic rationals by subtracting the denominator's
exponent. Define
$$
 w_k=\min(1,a_k+1-L_{r(k)}),\qquad
 \ell_j=\min(1,2-L_j).
$$
The first is exactly $\min(1,v_2(A_k))$, while $\ell_j$ is a lower
bound on $\min(1,v_2(U_j))$. Clipping at 1 removes the ambiguity of
label zero in both expressions.

Suppose $i<j$ but $U_j<U_i$. The correction $c_i$ exceeds $c_j$,
so $d=z_j-z_i>0$. In original integers the reversal reads
$$
 X_j=2^d X_i+b,\qquad b>0\text{ odd},\qquad 3b+1<2^d .
$$
Thus $d\ge3$ and $v_2(3X_j+1)=v_2(3b+1)<d$. Consequently
$$
 v_2(U_j)\le -z_i<\ell_i,\qquad
 0<Y_j-Y_i<(c_i-c_j)/3<2/3.                               \tag{2}
$$
Process $k$ from left to right. **Take the first unused input $j$
with $\ell_j\le w_k$.** The real input is eligible. Every earlier
unused input forms a reversal with it, so (2) makes that input
ineligible. This proves the rule and recovers $J_k$. If the rule
fails or the permutation $J_k\mapsto r(k)$ is not one cycle,
reject the data.

## 2. Fractional parts need no extra data

Write $f_j=\{Y_j\}$, $Q_j=\lfloor Y_j\rfloor$ and $f_s=0$.
All $f_j$ have denominator dividing $D=2^{\max(1,\max_j L_j)-1}$.
The residues of $c_j$ modulo one are known, even for label zero.
The matched equations give
$$
 3f_{J_k}\equiv 2^{a_k}f_{r(k)}-c_{J_k}\pmod 1.            \tag{3}
$$
In the grid of multiples of $1/D$ modulo one, multiplication by 3
is invertible. Start all entries at zero and update all left sides
by (3) simultaneously, multiplying by the inverse of 3. After
$\log_2 D$ rounds any initial error vanishes. Indeed each update
of the error brings in at least one factor of 2 in the grid
numerator. When $D=1$ all fractional parts are zero. In particular
the data must give $f_0=0$.

## 3. A rounding rule survives arbitrary reversals

Despite the reordering, $0<A_j-3Y_j\le2$. This follows by sorting
the three lists in $3Y_j<U_j\le3Y_j+2$ separately. Therefore
$$
 2^{a_j}Q_{r(j)}=3Q_j+\tau_j+\epsilon_j,\qquad
 \tau_j=\lfloor 3f_j-2^{a_j}f_{r(j)}\rfloor+1,\qquad
 \epsilon_j\in\{0,1\}.                                     \tag{4}
$$
The floor plus one is essential when the expression is integral.

The first correction $b_0=A_0-3Y_0$ is known. If $J_0=0$, it is
2. Otherwise $u=J_0$ jumps over rank zero. Then $L_u\ge3$ and
$Y_u-Y_0=f_u$ by (2), so $b_0=3f_u+2^{1-L_u}$. For the extra
endpoint set
$$
 Q_s=2Q_0,\qquad \tau_s=2(b_0-2^{a_0}f_{r(0)}),\qquad
 \epsilon_s=0.
$$
This doubles the first equation in (4).

Let $D_j=Q_{j+1}-Q_j$ for $0\le j<s$. Subtract consecutive
equations in (4), using $Q_s=2Q_0$ at the change of exponent and
the doubled equation at the last rank. The result is
$$
 2^{a_j}D_{r(j)}=3D_j+\tau_{j+1}-\tau_j+\epsilon_{j+1}-\epsilon_j .
$$
The last two bits differ by at most one. Hence
$$
 \boxed{\displaystyle
 D_j=\left\lfloor
 \frac{2^{a_j}D_{r(j)}-\tau_{j+1}+\tau_j+1}{3}
 \right\rfloor.}                                           \tag{5}
$$
One known gap in each class modulo $G$ would suffice, because
$r$ has precisely these classes as its orbits.

## 4. Why at most one gap is free

Mark a cut $j$ between ranks $j$ and $j+1$ whenever a reversal
crosses it. In other words, some $i\le j<k$ satisfies $U_k<U_i$.
The wrap cut $s-1$ is unmarked. Every marked gap is already known,
since (2) implies
$$
 0<Y_{j+1}-Y_j<2/3,\qquad D_j=[f_{j+1}<f_j].
$$

Suppose two different residue classes of cuts modulo $G$ contain
no marks. At every unmarked cut the sorting permutation preserves
the prefix as a set. Thus it preserves every block obtained by
cutting at these two classes, including the end blocks. Color the
ranks by the two arcs of residues obtained by removing the
corresponding two edges on the circle of $G$ residues. Both colors
occur. Each block has constant color, so sorting preserves color.
The translation by $p$ preserves color as well, since $G$ divides
$p$. This contradicts the fact that the actual successor
permutation is one cycle. The argument includes $G=2$, where
removing both edges separates the two residues.

For each class with a mark choose its first marked gap. If one
class has no mark, supply $D_j$ at its smallest rank. Apply (5)
backwards on every class, checking consistency on return. Recover
$Q_0=\sum_jD_j=2m$, then all $Q_j$ by addition. The odd part of
$Y_j=Q_j+f_j$ gives $X_j$, also for a dyadic denominator.
Check the minimum, sorted ranks, labels, distinct states, actual
odd steps and total exponent. These direct tests suffice for
acceptance.

## 5. Separation of possible minima

For two cycles with the same labels, all gaps in classes with
marks agree. If the remaining seed is larger, its difference is
a positive integer. Subtracting the equations before rounding gives
$$
 2^{a_j}\Delta D_{r(j)}=3\Delta D_j+\nu_j,\qquad |\nu_j|\le2 .
$$
A positive difference therefore stays positive on the entire
remaining class, which has $s/G$ members. Summing the gaps gives
$2\Delta m\ge s/G$ as claimed.

Even before validation, the provisional sum of gaps obtained by
applying (5) once around each class, stopping before overwriting
its seed, strictly increases with the free seed. Every rounding
step is nondecreasing and the seed itself occurs in the sum.
This permits binary search for a specified minimum or interval
of minima. Invalid seeds still require the consistency tests.

## 6. An exact alternative for the time order

Let $C$ count inversions in the sorted-image matching. Write $j_i$
for the rank at time $i$, $t_i$ for the accumulated exponent before
step $i$ with $t_0=0$, and
$$
 R_i=s(t_i+z_{j_i})+j_i,\qquad E_i=R_i-iN .
$$
If $J_k=j_i$, (1) gives
$$
 R_{i+1}=R_i+N+k-j_i,\qquad E_{i+1}-E_i=k-j_i.
$$
Thus the timing error is the accumulated displacement in the
sorting permutation. There are only two possibilities.

* If every residue class of cuts has a mark, **no seed is needed**
  and $C\ge G+1$. Indeed the number of marked cuts is at most $C$,
  since sorting by $C$ adjacent swaps must swap across each marked
  cut. The sign of the actual successor permutation is $(-1)^{s-1}$,
  while translation by $p$ has sign $(-1)^{s-G}$. Thus
  $C\equiv G-1\bmod 2$.
* If the class $b\bmod G$ has no mark, with $0\le b<G$, then
  $$
  \boxed{\qquad b+1-G\le E_i\le b.\qquad}
  $$
  In one period each of these $G$ values occurs exactly $s/G$ times.

For the second assertion place a cut after every integer congruent
to $b$ modulo $G$ on the entire integer line. The periodic lift of
the sorting permutation moves no rank across any such cut, since
every corresponding finite prefix is preserved and the lift
preserves each copy of the finite rank list. Translation by $N$
moves whole blocks to whole blocks. Subtracting $iN$ therefore
keeps $E_i$ in the block containing $E_0=0$. Finally $E_i\equiv
j_i\bmod G$ and each rank occurs once, proving the exact counts.

For $G=1$ even a single reversal removes the last seed. If there
is none, the exact rank at time $i$ is $iN\bmod s$.

## 7. A test comparing neighboring groups of times

Write $W=s/G$, $\Lambda=N/s-\log_2 3$ and take
$L>\log_2(1+1/(3m))$. For example $L=1/(2m)$ works
since $\ln 2>2/3$. Put $n=N/G$ and choose $1\le t<W$ with $tn\equiv1\bmod W$.
Suppose that for each of the
$G$ integers $d=t,t+W,\ldots,t+(G-1)W$ we have
$$
 \boxed{\displaystyle W\min\{d\Lambda,(s-d)(L-\Lambda)\}\le1.} \tag{6}
$$
Then the same exact timing interval of §6 follows. For $G=1$ the
single condition $st\Lambda\le1$ suffices regardless of $m$.

Indeed, put $u_i=t_i+\log_2(x_i/m)$ and $\eta_i=u_i-iN/s$.
The $\eta_i$ are periodic. Their successive differences are
$\rho_i-\Lambda$ with $0<\rho_i=\log_2(1+1/(3x_i))<L$.
For every chosen $d$, comparing the sum over $d$ steps and
the sum over the complementary $s-d$ steps gives
$$
 u_{i+d}-u_i-\lfloor dN/s\rfloor
 =1/W+\eta_{i+d}-\eta_i
 >1/W-\min\{d\Lambda,(s-d)(L-\Lambda)\}\ge0 .
$$

Group the times $i$ by $k=in\bmod W$. The group $V_k$ consists
of the $G$ numbers $k/W+\eta_i$ for its times. The chosen $d$
compare every member of one group with every member of the next,
so, writing $<$ between sets for strict pairwise order,
$$
 V_0<V_1<\cdots<V_{W-1}<V_0+1.
$$
Since $0\in V_0$, all sets except $V_0$ lie in $(0,1)$.
Let $q$ count the negative entries of $V_0$. Sorting modulo one
moves just those $q$ entries to the end. Thus ranks in group
$k>0$ run from $kG-q$ through $kG+G-1-q$. For group zero
the negative entries contribute an additional $-s$ to the lifted
rank via $\lfloor u_i\rfloor$. In all cases
$$
 -q\le E_i\le G-1-q .
$$
The displacements $E_{i+1}-E_i$ therefore keep the sorting
permutation within the blocks cut after residue $G-1-q$.
This proves the assertion.

A simple size criterion follows, because
$$
 \min\{d\Lambda,(s-d)(L-\Lambda)\}
 \le s\Lambda(1-\Lambda/L)\le sL/4.
$$
With $L=1/(3m\ln 2)$ it suffices that $12Gm\ln 2\ge s^2$.

For $m\ge2^{71}$, (6) certifies **28 of the [31 earlier pairs](../experiments/cycle_phase_pair.csv)** at
arbitrary height, including all eight with $G>1$. For the 20
certified coprime pairs even the first term $st\Lambda$ alone
suffices, giving the exact simple rotation with no size hypothesis.
The three pairs not decided by (6) are

| $s$ | $N$ |
|---:|---:|
| 209585477303 | 332185122221 |
| 1028166930505 | 1629606029332 |
| 16981022613318 | 26914284066007 |

For these three coprime pairs the order can differ from the
simple rotation only by **disjoint swaps of adjacent nominal ranks**,
again without a size hypothesis. Indeed let $i(j)=jt\bmod s$ and
$v_j=j/s+\eta_{i(j)}$ for all integers $j$. For $1\le k<s$ put
$d=kt\bmod s$. The same comparison gives
$$
 v_{j+k}-v_j>k/s-d\Lambda.
$$
In all three cases $s^2\Lambda<3$ and
$s(2t\bmod s)\Lambda<2$. Thus all separations $k\ge2$ preserve
order, using periodicity $v_{j+s}=v_j+1$ as well. Only neighboring
ranks can reverse, and no two such swaps can share an endpoint.
The order here is circular, so a swap can cross the origin.

The checker uses rational enclosures for $\log_2 3$ and
$L=2^{-72}$ where a size hypothesis is needed. These results
describe the listed pairs without imposing a height bound. The
earlier argument for completeness of the list requires a height
restriction. No existence or exclusion of a cycle follows from
the order tests alone.

## Checks

Run the checker from the project root.

~~~bash
python3 experiments/cycle_order_extension.py
~~~

It tests local sorting on actual odd integers with distinct images,
all transitive permutation and shift combinations through seven
ranks, and grid arithmetic and rounding on synthetic systems.
The fixed point 1 serves as a full reconstruction check. These
tests do not presume the existence of a nontrivial cycle.
