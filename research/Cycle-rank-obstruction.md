# A single returning cycle cannot keep its binary offsets aligned

[Rank order](Cycle-order-extension.md) · [Exact checks](../experiments/cycle_rank_obstruction.py)

Take a positive integer cycle with $s>1$ distinct odd inputs $x_i$,
minimum $m$, and $2^{e_i}x_{i+1}=3x_i+1$. Write $N=\sum e_i$,
$t_0=0$, $t_{i+1}=t_i+e_i$, and $t_{i+s}=t_i+N$. Put
$$
 \rho_i=\ln(1+1/(3x_i)),\qquad
 \mu=(N/s)\ln 2-\ln 3=\frac1s\sum_i\rho_i>0 .
$$
The exact mean is where returning to the same state enters.
For a shift $0<d<s$ and an integer $n$ define
$$
 k_i=t_{i+d}-t_i-n,\qquad
 J=\#\{0\le i<s:k_i\ne0\}.
$$
Thus $J$ counts starting positions where the next $d$ odd steps
use a total number of halvings different from $n$.

**Theorem.** For every integer $L\ge0$, put
$$
 C_L=\frac{6\cdot3^L}{1+2\cdot3^L/m},\qquad
 B=s\,|dN/s-n|\ln2+2d(s-d)\mu .
$$
Then
$$
 \boxed{\displaystyle
 (L+1)J\ \ge\ 3m\left(s\mu-\frac{B}{C_L}\right).}          \tag{1}
$$
If $d\ln3\ge n\ln2$, one may use the sharper
$B=(dN-sn)\ln2$. No upper bound on height is needed.

## 1. The real and integer constraints on the same visits

Use the signed discrepancy
$$
 D_i=\ln(2^{k_i}x_{i+d}/x_i)
     =(dN/s-n)\ln2+\sum_{j=0}^{d-1}\rho_{i+j}-d\mu .
$$
Let $P_i$ be the sum in this expression. Since $0\le P_i\le s\mu$
and its mean is $d\mu$, the chord bound for the convex function
$|P_i-d\mu|$ on that interval gives
$$
 \sum_i |P_i-d\mu|\le2d(s-d)\mu,\qquad \sum_i|D_i|\le B.
$$
If $d\ln3\ge n\ln2$, every $D_i$ is positive, so the sum of
absolute values is exactly $(dN-sn)\ln2$.

Now suppose $k_{i-L}=\cdots=k_i=0$. Consecutive offsets differ
by $e_{j+d}-e_j$, so the two actual trajectories used exactly
the same exponents in the preceding $L$ steps. Subtraction gives
$$
 2^{t_i-t_{i-L}}(x_{i+d}-x_i)
      =3^L(x_{i-L+d}-x_{i-L}).
$$
The difference at $i$ is even, divisible by $3^L$, and nonzero
by least period. Therefore
$$
 |D_i|=|\ln(x_{i+d}/x_i)|
 \ge \ln(1+2\cdot3^L/x_i)
 \ge \frac{2\cdot3^L/x_i}{1+2\cdot3^L/m}
 \ge C_L\rho_i .
$$
Here a downward change gives at least the same absolute log
difference as an upward change of the same size.

The aligned endpoints consequently carry total $\rho_i$ at most
$B/C_L$. Every remaining endpoint is within $L$ positions after
a nonzero offset. There are at most $(L+1)J$ such endpoints,
each carrying $\rho_i<1/(3m)$. This proves (1). It also gives a
location constraint. The union of these forward intervals must
carry at least $s\mu-B/C_L$ of the total correction, regardless
of overlap.

## 2. Two useful choices of the shift

* If $G=\gcd(s,N)>1$, take $d=s/G$ and $n=N/G$. The constant
  term in $D_i$ disappears. The bound becomes
  $$
  \frac Js\ge \frac{3m\mu}{L+1}
  \left(1-\frac{d(1-d/s)(1+2\cdot3^L/m)}{3^{L+1}}\right).
  $$
  This compares successive turns of the reduced rational rotation.
* If $G=1$, take $d$ with $dN\equiv1\bmod s$ and $n=(dN-1)/s$.
  When $sd\mu\le\ln2$, the sharper $B=\ln2$ applies. The
  [exact rank order](Cycle-order-extension.md#7-a-test-comparing-neighboring-groups-of-times)
  makes these pairs neighbors in the order of the odd inputs
  scaled by powers of two into $[2m,4m)$. Put
  $z_i=\lfloor\log_2(x_i/m)\rfloor$. Then
  $$
    k_i=z_i-z_{i+d}+[iN\bmod s=s-1].
  $$
  Indeed $t_i+z_i=\lfloor iN/s\rfloor$ in this order, with time
  zero at the minimum. Hence at least $J-1$ neighboring cuts
  change height layer, and at least $(J-1)/2$ states exceed $2m$.
  Every change of layer has at least one endpoint above $2m$.

## 3. Exact examples

The [earlier pair list](../experiments/cycle_phase_pair.csv) supplies
numerical examples. Take $m\ge2^{71}$, with no restriction on the
largest odd state. The checker uses $m=2^{71}$ as a lower bound
in the proof of (1), including in $C_L$.

| $s$ | $N$ | $d$ | $L$ | Required $J/s$ |
|---:|---:|---:|---:|---:|
| 72057431991 | 114208327604 | 65470613321 | 25 | $>0.0203$ |
| 144114863982 | 228416655208 | 72057431991 | 24 | $>0.0207$ |

The shift in the first row is the modular inverse of $N$ modulo
$s$. In the second it is exactly half the odd period. In each
case more than two percent of the starting positions must depart
from the proposed total of halvings.

For both examples the [timing interval](Cycle-order-extension.md#7-a-test-comparing-neighboring-groups-of-times)
applies. In the second example, groups of $G=2$ phase neighbors
correspond to times with equal $iN\bmod s$. The floor of
$t_i+\log_2(x_i/m)$ agrees with $\lfloor iN/s\rfloor$ outside
the group containing the minimum. Thus $k_i=z_i-z_{i+d}$ except
at most $G$ times. In both examples, writing $H_2=\#\{i:x_i>2m\}$,
we obtain
$$
 2H_2\ge J-G,\qquad H_2>s/100 .
$$

### A size consequence for both pairs

In fact **$m<3.13\cdot10^{21}$** in either example. Here is the
additional estimate used in the checker. Write $W=s/G$ and
$\phi_i=\{\log_2(x_i/m)\}$. The timing comparison gives
$\phi_i\ge(iN\bmod s)/s-s\mu/\ln2$. Indeed the accumulated
correction differs from its mean by at most $s\mu$ in natural
logs, and the exceptional negative entries of group zero are
moved up by one. Also $m/x_i\le 2^{-\phi_i}-[x_i>2m]/4$.
A left Riemann sum for $2^{-x}$ on $[0,1]$ overestimates its
integral by at most $1/W$. Since $s\mu<1$ in both examples,
$$
 3m\mu\le K-(J-G)/(8s),\qquad
 K=\frac{1/(2\ln2)+1/W}{1-s\mu}.
$$
Using $1/C_L=1/(6\cdot3^L)+1/(3m)$ in (1) gives
$$
 m\left(3\mu+\frac{3(s\mu-B/(6\cdot3^L))}{8s(L+1)}\right)
 \le K+\frac{G}{8s}+\frac{B}{8s(L+1)} .
$$
The numerical bound follows with the same $L$ and $B$ as above.

The test forbids excessive alignment on an actual cycle. It leaves
open a cycle with enough offsets, and it does not make the earlier
period list exhaustive at arbitrary height. Clustering of the
offsets can only reduce the union of intervals in §1.

~~~bash
python3 experiments/cycle_rank_obstruction.py
~~~
