# When every phase comparison fails by one

16 December 2026 · [Exact checker](../experiments/gaps_dense.py)
· [Many gaps](Gaps-many.md) · [Signed residues](Gaps-signed.md)
· [Dense rational examples](Gaps-obstruction.md)

Suppose a primitive positive rational Collatz cycle has odd states
$x_i=y_i/h$, least odd period $s>1$ and $N$ halvings, with
$\gcd(N,s)=1$ and $\alpha=\log_2 3<N/s<2$. The $y_i$ are positive
odd units at three, each prime to the common reduced denominator
$h$, and $2^{a_i}y_{i+1}=3y_i+h$. Put
$$
 m=\min x_i,\quad M=\max x_i,\quad \delta=N-s\alpha,\quad
 D=2^N-3^s,\quad P=\lfloor\ell N/s\rfloor,\quad
 0<\ell<s,\quad \ell N=Ps+1.
$$
Write $A_i$ for cumulative halvings extended by $A_{i+s}=A_i+N$.
Define the phase discrepancies and signed integer numerators by
$$
 d_i=A_{i+\ell}-A_i-P,\quad
 z_i=2^{d_i^+}y_{i+\ell}-2^{d_i^-}y_i,\quad
 T_i=a_i+d_i^- -d_{i+1}^- ,
$$
with $d^\pm=\max(\pm d,0)$. The physical signed difference is $z_i/h$.

**The main restriction.** Call $i$ exceptional if at least one
of the following occurs.

* $|d_i|\ne1$ or $|d_{i+1}|\ne1$.
* The halving count $a_i$ is even.

For all sufficiently large $s$ with $0<\delta\le1$, we have the following alternative.
$$
 \#\{\text{exceptional positions}\} > 10^{-6}s,
 \qquad
 h\,\frac M m\,\left(1+\frac1{s\delta}\right)>s^{1/50}.           \tag{1}
$$
In particular for drift comparable to $1/s$ and bounded peak ratio,
a hypothetical integer cycle needs a positive proportion of
exceptions. The theorem permits unbounded exponents, including
at the exceptional positions. It applies when the first phase shift
has a mismatch at **every** position. It leaves open greater
excursions, much smaller drift and higher densities of exceptions.

The [dense rational examples](Gaps-obstruction.md) have no exceptions
at the first shift. In their formula (4) a delay can only occur
in the lower half of the phase circle. For $r=1$ adding $(s+1)/2$
moves between halves except at a single boundary, where the target
is zero and is never delayed. Thus the raw discrepancy $-1$ or $1$
can only stay put or reverse sign. Equation (1) forces a growing
denominator for these examples even without looking for their
later failed shift.

## 1. The denominator survives the signed difference intact

By subtraction, as in the [signed test](Gaps-signed.md),
$$
           2^{T_i}z_{i+1}=3z_i+h(2^{d_i^+}-2^{d_i^-}).           \tag{2}
$$
Each $T_i\ge1$ is the increment of
$\min(A_i,A_{i+\ell}-P)$, and $\sum_{i<s}T_i=N$.
Every $z_i$ is prime to $h$. Indeed in the ring modulo $h$,
$$
              2^P z_i\equiv 2^{d_i^-}(3^\ell-2^P)y_i .
$$
A common prime of $h\mid D$ and $3^\ell-2^P$ would give
$2^{\ell N}=2^{Ps}$ modulo that prime by raising to powers.
The exponents differ by one, an impossibility at an odd prime.
Thus a single rescaled difference has precisely the original
reduced denominator, even at prime powers.

The size can shrink dramatically. By multiplying the step ratios,
$$
 \log_2\frac{2^{d_i^+}y_{i+\ell}}{2^{d_i^-}y_i}
 = \frac1s-\frac{\ell\delta}{s}
         +\sum_{j=0}^{\ell-1}\log_2(1+h/(3y_{i+j})).
$$
The corrections over a full turn sum to $\delta$. One of the
two multipliers is one. Measuring from that unscaled end gives
$$
                    |z_i|\le hM(2^{\delta+1/s}-1).              \tag{3}
$$
We also have $m\le s/(3\delta\ln2)$ from the same product
and $\ln(1+t)\le t$.

## 2. A deterministic signed map in the exact case

Suppose there are no exceptional positions. Then $d_i=\pm1$
and every $a_i$ is odd. The signed odd numbers $v_i=d_i z_i/h$
in lowest terms follow
$$
 F(v)=(-1)^{t+1}(3v+1)/2^t,\qquad t=v_2(3v+1)=T_i.               \tag{4}
$$
Indeed $z_i$ and $z_{i+1}$ are odd. In (2) the translation
is $hd_i$ and $d_{i+1}d_i=(-1)^{T_i+1}$ by oddness of $a_i$.
The signed orbit has least period $s$ since any repetition of
its exponent list has mean $N/s$ in lowest terms. This is a
different dynamical system, allowing negative states. We claim
no general convergence theorem for it.

**An inverse when $3^\ell>2^P$.** In this range the products
in §1 imply $z_i>0$, so $d_i=\operatorname{sign}(v_i)$.
An equivalent test for existence of an original integer cycle
in this class is a signed integer orbit of (4) with the given
counts whose signs $d_i$ satisfy
$$
            \sum_{j=0}^{\ell-1}T_{i+j}
                    =P+(d_i+d_{i+\ell})/2                       \tag{5}
$$
at every $i$. In fact take $a_i=T_i+(d_i-d_{i+1})/2$.
Every nonzero integer on a signed orbit has
$\operatorname{sign}(3v+1)=\operatorname{sign}v$, so a sign
change occurs exactly at even $T_i$. Thus $a_i$ is positive
and odd. Telescoping (5) gives exactly the required discrepancies.
The $a_i$ have the given total, hence a unique positive rational
return by the offset formula. Its transformed values satisfy the
same affine equations as the given $v_i$. Their full-turn slope
has magnitude $3^s/2^N<1$, so periodicity makes them identical.
Section 1 forces $h=1$. Necessity follows by summing $T_i$.
In particular the sign test is a separate constraint on a
candidate signed orbit.

## 3. Counting possible inputs with errors

Here we prove (1). Use binary logs, write $n=\log s$, and
suppose both alternatives fail. Then
$$
 hM\le s^{2.02},\qquad |z_i|<2^B,\qquad
 B=\lceil1.02n\rceil+3,\qquad J=\lceil2.02n\rceil+2 .
$$
These follow from §1 and $2^t-1\le2t$ for $0\le t\le2$.
Set $L=\lfloor5B/8\rfloor$, $b=\lceil n/2500\rceil$.

A positive proportion of the starts simultaneously satisfy

* $\sum_{j=0}^{L-1}T_{i+j}\le B$,
* at most $b$ exceptions occur in the next $J$ steps.

Indeed the first fails at a fraction at most
$LN/(sB)\le5\alpha/8+o(1)$ by averaging. The second fails at
a fraction at most $10^{-6}J/b\le0.00505+o(1)$. Their sum is
strictly below one.

We encode such a start, fixing the cycle but without using its
starting index as data. Record $d_i$, the exceptional locations
in the $J$ steps and the pair $a_j,a_{j+\ell}$ at each exception.
The starting discrepancy has $O(n)$ possibilities by §1 and the
ratio bound, since $|d_i|\le1/s+\delta+\log(M/m)$.
Each of the two lists of recorded counts sums to at most $10n$
for large $s$. Indeed $m\ge3^{s-1}/D\ge1/3$ at $\delta\le1$
by the return formula at the minimum. Thus
$2^{a_j}y_{j+1}\le6y_j$, and summing logs over $J$ consecutive
steps costs at most $J\log6+\log(hM)$.

For $u\le b$ exceptions the location and count lists therefore
have at most
$$
           \binom Ju\binom{\lfloor10n\rfloor}u^2
$$
possibilities, by counting positive lists with bounded sum.
Summing and including the starting discrepancy costs at most
$(0.021+o(1))n$ bits. For instance bound all three binomials
by $(10en/b)^b$ for $u\le b$ by monotonicity of the standard
bound, and use $25000e<2^{17}$.

Record also the first $L$ positive $T$ values, of sum $S\le B$.
Given these and the preceding information, all $d$ through
these steps are determined. At an exception use
$d_{j+1}=d_j+a_{j+\ell}-a_j$. Else $d_{j+1}^-$ is zero or one
and its parity is determined by $T_j=a_j+d_j^- -d_{j+1}^-$
since $a_j$ is odd. This also recovers $a_j$.
Iterating (2) now determines $z_i$ modulo $2^S$ since the
coefficient $3^L$ is odd. Include which representative it is.
For the combined cost of the $T$ list and this representative
there are at most
$$
  3\sum_{S=L}^{B}\binom{S-1}{L-1}2^{B-S}
      =3\sum_{j=L}^{B}\binom Bj
      \le 2^{(H_2(5/8)+o(1))B}
$$
possibilities. The identity counts binary strings by the position
of their $L$th one. The bound uses binary entropy, with
$H_2(5/8)<0.955$.

The rest of the decoding requires no further bits. At any
nonexceptional step both $z_j,z_{j+1}$ are odd, so
$T_j=v_2(3z_j+h d_j)$ is forced. Recover $d_{j+1}$ and $a_j$
as before. At an exception the recorded pair specifies the
next discrepancy and hence $T_j$. In either case (2) propagates
the exact signed state. This determines all $J$ original
halving counts. Terminal oddness then fixes $y_i$ modulo
$2^{1+\sum a_j}$ over these steps. Since $0<y_i\le hM<2^J$
this identifies $y_i$ and hence its unique position by primitivity.

The total number of encodings is at most
$2^{(0.021+1.02\cdot0.955+o(1))n}=o(s)$, contradicting the
positive proportion of starts. This proves (1). The argument
uses only the parity prediction for $a_j$ at good steps. It
also works with any common prescribed parity schedule on the
$J$-step windows, or a family of $s^{o(1)}$ such schedules, by
recording the chosen schedule. In this variant one needs a
positive proportion of windows satisfying both bullet conditions
with the chosen schedule.

**Sharper exponent with no exceptions.** In this case (4) is
deterministic and the $s$ signed states are distinct. Write
$V=\max |z_i|$, $B=\lceil\log(2V+1)\rceil$ and
$L=\lfloor cB\rfloor$ with $1/2<c<1/\alpha$. As $s$ grows,
$V$ grows by distinctness. A positive proportion of starts have
their first $L$ values of $T$ summing to at most $B$, by averaging
and $N/s=\alpha+O(1/s)$. Each list of sum $S$ determines the
initial signed numerator $d_i z_i$ modulo $2^S$
by (4). The same binary-string count gives
$s\ll_c 2^{(H_2(c)+o(1))B}$. By (3) and the minimum bound,
$V\ll h(M/m)s(1+1/(s\delta))$. Taking $c$ up to $1/\alpha$,
$$
 h\frac{M}{m}\left(1+\frac1{s\delta}\right)
          \ge s^{1/H_2(1/\alpha)-1-o(1)}.
$$
The limiting exponent is approximately $0.05268$.
If all original exponents are one or three, then
$T_i=(a_i+a_{i+\ell})/2\in\{1,2,3\}$. Let $\rho>1$ satisfy
$\rho^{-1}+\rho^{-2}+\rho^{-3}=1$. The number of such lists of
any length summing to $S$ is at most $\rho^S$ by induction on
$S$. Stop each list the first time its sum reaches $B$. It
overshoots by at most two, and the signed input is unique in
$[-V,V]$ in its residue class. Thus $s=O(\rho^B)$, improving
the exponent further to $1/\log_2\rho-1$ (about $0.13747$).

## 4. Exact tests on 15,601 odd steps

Take $s=15601$, $N=24727$, $\ell=665$, $P=1054$.
Here $K=3^\ell/2^P>1$ and $K2^N/3^s<2$. The product formula
shows that at the minimum $d_i=-1$ in the exact class.
Since $\delta\ln2=\ln(2^N/3^s)>D/2^N$, its signed state satisfies
$$
 |v_i|<\frac{2s\,2^N}{3D}\left(K\frac{2^N}{3^s}-1\right)
          <35357 .
$$
Every signed integer output of (4) is odd and $-1\bmod3$.
The checker follows all 11,785 integers in this residue class
of magnitude at most 35,356 until they reach the fixed point
$-1$ or a previously certified path to it. All terminate.
This excludes the entire exact class at these counts, allowing
arbitrarily large odd exponents. These counts are small enough
that other minimum bounds already exclude integer cycles.

**What joining more gaps adds.** For the specific rational word
in [the dense example](Gaps-obstruction.md#6-a-finite-witness),
all 15,601 first-shift comparisons are mismatches and each
passes the ordinary and signed valuation spacing tests.
For an integer completion, require $0<z_i<U_i$ from (3) of
[the signed test](Gaps-signed.md), with $h=1$. For a radius
$r$, (2) read from $i-r$ to $i$ gives $z_i\bmod3^r$. From
$i$ to $i+r$ it gives $z_i\bmod2^{1+\sum T_j}$ with the sum
over those next $r$ steps, using the terminal parity.
Each is one class, so the two determine a least positive CRT
representative. The checker uses only the indicated local
coefficients and the global height bound.

| Radius each way | Separately impossible | Jointly impossible |
|---:|---:|---:|
| 1–4 | 0 | 0 |
| 5 | 0 | 975 |
| 6 | 0 | 14951 |

At position 3 and radius five the required residues are 143
modulo 243 and 203 modulo 512. The least positive joint value
is 113867, above the integer upper bound 106068. This uses
no comparison at a later phase shift. The table tests positions
independently. Passing at every position need not make their
representatives consistent.

Run python3 experiments/gaps_dense.py from the repository root.
The tests verify the signed reduction, its reconstruction, the
recorded-data decoder, the finite exclusion and the table.
The asymptotic estimates have no claimed numerical onset here.
