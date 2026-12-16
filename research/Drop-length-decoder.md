# Two spacings from one divisibility probability

[Phase recovery proof](Drop-phase-recovery.md) ·
[Integer certificate](../experiments/drop_phase_recovery.py) ·
[Original family table](Drop-prime-indices.md)

The list of ordinary first-drop lengths with infinitely many odd
starts begins

$$
 3,\ 6,\ 8,\ 11,\ 13,\ 16,\ 19,\ 21,\ 24,\ 26,\ 29,\ 32,\ 34,\ldots
$$

Take two consecutive first drops on one orbit, both of the same
prescribed level. Let $C_s$ be the fraction of starts for which
**both distances** are divisible by 3, in the limit over starts.
That single number tells us the two spacings between the **three
preceding entries of the length list**. These are separate objects.
The three earlier lengths are entries in the ordered dictionary,
not earlier visits of the sampled orbit.

![The previous two spacings across the four phase intervals](drop-phase-recovery.png)

## 1. Exact decoding from level eight onward

Count one operation for $3x+1$ and one for each halving. Put

$$
 \alpha=\log_2 3,\quad n_s=\lfloor s\alpha\rfloor,\quad
 h_s=s\alpha-n_s,\quad L_s=s+n_s+1.
$$

The $s$th length is $L_s$. Each drop at this level has $s$
odd inputs and $n_s+1$ halvings. Take a uniform positive start
$x\le X$, conditional on consecutive first drops $x\to y\to z$
with these counts on **each** drop. At $y$, restart the test
for going strictly below the current start. Then

$$
 C_s=\lim_{X\to\infty}\Pr(3\mid x-y,\ 3\mid y-z
                       \mid\text{both drops at level }s).
$$

Equivalently, if $T_s$ is the fraction of infinite families
at level $s$ landing at 2 modulo 3, then
$C_s=[T_s^2+(1-T_s)^2]/3$. See [the derivation](Drop-ternary-phases.md).
The table is a finite-level theorem about this limiting density.
An empirical frequency from a finite sample may have estimation error.

**Theorem.** For every $s\ge8$, so $L_s\ge21$, the following
decodes $(L_{s-2}-L_{s-3},L_{s-1}-L_{s-2})$ exactly.

| Probability of a shared factor 3 | Previous spacings in order |
|---|---|
| Below 16.951% | 2 then 3 |
| Between 16.951% and 17.2% | 3 then 3 |
| Above 17.2% | 3 then 2 |

No equality at a threshold is possible for these levels. The
cutoffs are convenient separating values, not unique constants.
This specific rule fails at level 7. At that level the preceding
lengths are 11, 13, 16 and $C_7=229/1350>0.16951$.

| Current level | Current length | Exact $C_s$ | Three preceding lengths | Spacings |
|---:|---:|---:|---|---|
| 8 | 21 | $3697/21675$ | 13, 16, 19 | 3, 3 |
| 9 | 24 | $16165/89787$ | 16, 19, 21 | 3, 2 |
| 10 | 26 | $57605/339864$ | 19, 21, 24 | 2, 3 |

### Proof

Use the notation of [the phase proof](Drop-phase-recovery.md).
Write $A=\alpha-1$, $b=2\alpha-3$, $c=3\alpha-4$.
For $j\ge2$, $L_j-L_{j-1}$ is 3 if $h_j<A$ and 2 otherwise.
Substitute $h_{s-i}=\{h_s-iA\}$ for $i=1,2$. This gives the
following partition. The final column is the starting height for
the shortened reverse bridge in §2 of the phase proof, after
removing an initial forced up step when $h_s<A$.

| $h_s$ | Spacings | $x$ in the reverse walk |
|---|---|---|
| $(c,1)$ or $(0,b)$ | 2, 3 | $(c,2A)$ with 1 omitted |
| $(A,c)$ | 3, 3 | $(A,c)$ |
| $(b,A)$ | 3, 2 | $(2A,\alpha)$ |

Here $x$ denotes an auxiliary height only. None of these cuts
can equal $h_s$ for $s\ge8$, by irrationality.

Set $U_s=\max(T_s,1-T_s)$, $U(h)=\max(T(h),1-T(h))$ and
$F(u)=[u^2+(1-u)^2]/3$. The symmetry forgets which residue
wins and $C_s=F(U_s)$. On $[1/2,1]$ the function $F$ is
strictly increasing. By the sign result in §3 and the ordering
in §4 of the phase proof, $U_s>U(h_s)$ for $s\ge8$.
In the second row $U(h_s)\ge1-T(A+)>0.56547$ using the
certified upper test at $0.43453$. In the third row
$U(h_s)\ge T(b+)>0.61446$.

For upper bounds in the first two rows, let $r_k$ be the
fraction of positive reverse prefixes with $k$ downs whose
initial up run is odd, from starting height $x$ in the last
column. The finite bridge ends after $N$ steps at $k=s$.
We have $U_s=1-r_s$ at that terminal row, since deleting
the forced up if needed always puts the majority in the even
category. At time 20, the largest possible values of $1-r_k$
over all available $k\ge1$ and the indicated heights are

$$
 \frac{2822}{4995}\quad\text{in the first row},\qquad
 \frac{2471}{4320}\quad\text{in the second row}.
$$

This is a finite computation. Split the height intervals at
$x=k\alpha-m$ for $1\le k\le m\le20$ and count by Pascal
addition, discarding prefixes at nonpositive height. The
[checker](../experiments/drop_phase_recovery.py) evaluates
every resulting cell with rational comparisons.

For later times, $1-r_k$ with $k\ge2$ is a weighted average
of two previous entries or inherits its only available parent.
For $k=1$ it equals $\lceil m/2\rceil/m$ at time $m>20$,
below both bounds. Thus neither maximum can increase. For
$s\ge14$ we have $N>20$ and no earlier height equality.
Allowing zero at the final endpoint preserves the same averaging
argument. The resulting inequalities are

$$
 F(2822/4995)<0.16951<F(0.56547),\qquad
 F(2471/4320)<0.172<F(0.61446).
$$

For $8\le s\le13$ the six exact fractions, in order, are

$$
 \frac{3697}{21675},\quad\frac{16165}{89787},\quad
 \frac{57605}{339864},\quad\frac{497941}{2770563},\quad
 \frac{1788205}{10549656},\quad\frac{33025717}{194166075}.
$$

Direct comparison finishes the proof. $\square$

## 2. A growing number of spacings

The same principle has an asymptotic extension. There are
absolute constants $a_0,a_1>0$ such that for all sufficiently
large $s$, and $2\le m\le a_0s^{2/5}$, knowing $C_s$ to
absolute error at most $a_1m^{-5/2}$ determines the previous
$m$ spacings

$$
       L_{j}-L_{j-1},\qquad j=s-m,\ldots,s-1.
$$

This is a separation result. No explicit numerical choices for
$a_0,a_1$ are asserted.

**Proof.** On the phase circle cut at $h_1,\ldots,h_{m+1}$.
The requested vector is constant on each open arc because
each individual comparison $\{h-iA\}<A$, $1\le i\le m$,
can change only at $h_i$ or $h_{i+1}$. In particular the seam
at phase zero is inside an arc. This explains why the spacing
ending at the current level was omitted.

Theorem 1 of [the phase proof](Drop-phase-recovery.md) gives
three strictly increasing pieces in the order from $(c,b)$
across the seam, then $(A,c)$, then $(b,A)$. Their probability
ranges are separated by fixed positive distances. Inside each
piece every additional cut through $h_{m+1}$ separates the two
sides by at least $d m^{-5/2}$ for a uniform $d>0$ by Theorem 2,
decreasing $d$ to include finitely many early cuts. Thus the
closed probability ranges of distinct arcs are separated by
at least $d m^{-5/2}$. By (5) of the phase proof and the bounded
derivative of $F$, $|C_s-C(h_s)|\le B/s$ for some constant $B$.
Choose $a_0,a_1$ so $B a_0^{5/2}+a_1<d/2$.
Only one arc can match the measured value. $\square$

The spacing strings are constrained by the same irrational
rotation. There are at most $m+1$ possibilities for $m$ spacings.
This result does not recover $m$ independent bits, the unknown
orbit of a particular integer or the existence of a drop for
every integer.

## 3. Reproduction

Run the following command from the project root.

~~~bash
python3 experiments/drop_phase_recovery.py
~~~

It verifies the finite inequalities supporting the induction and
compares all decoded pairs at levels 8 through 4,096 with direct
length differences. The induction is what covers larger levels.
