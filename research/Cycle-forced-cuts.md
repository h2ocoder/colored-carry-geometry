# An orbit must contain many matched cuts as well as mismatches

[Exact checks](../experiments/cycle_forced_cuts.py) ·
[Mismatched windows](Cycle-rank-obstruction.md) ·
[Return divisibility](Cycle-block-rigidity.md)

A cut at $i$ and another $h$ odd steps later pick out two actual
integers $x_i,x_{i+h}$ on the same cycle. In the two cases below,
a positive fraction of these pairs have to agree on the number
of halvings between them and belong to the lowest height interval.

**Theorem.** Assume a positive integer cycle of least odd period
$s$ and minimum $m\ge2^{71}$. Let $N$ be the sum of its exponents.
For each row at least the stated number of oriented starting
positions $i$ satisfy all three conditions
$$
 \sum_{j=0}^{h-1}e_{i+j}=n,\qquad x_i,x_{i+h}<2m,\qquad
 0<|x_i-x_{i+h}|<Q.
$$

| $s$ | $N$ | $h$ | $n$ | Required positions | $Q$ |
|---:|---:|---:|---:|---:|---:|
| 72,057,431,991 | 114,208,327,604 | 65,470,613,321 | 103,768,467,013 | 211,300,000 | 61,000,000,000 |
| 144,114,863,982 | 228,416,655,208 | 72,057,431,991 | 114,208,327,604 | 422,600,000 | 33,000,000,000 |

For every such pair at least one of the preceding 22 exponents
differs. Indeed otherwise the gap is divisible by $2\cdot3^{22}$
by subtraction, larger than either bound on $Q$. The
[opposite estimate](Cycle-rank-obstruction.md) forces more than
2% of all starting positions to have a halving sum different
from $n$. Both requirements apply simultaneously at arbitrary
maximum height. Neither row is asserted to be realized.

## 1. A counting inequality

Use natural logs unless a base is shown. Write
$$
 \mu=(N/s)\ln2-\ln3,\qquad
 \rho_i=\ln(1+1/(3x_i)),\qquad w_i=m/x_i .
$$
Returning to the same integer gives $\sum_i\rho_i=s\mu$.
Since $\ln(1+z)<z$ for $z>0$, this forces
$$
                     \overline w>3m\mu.                        \tag{1}
$$
Let $k_i$ be the halving sum over $h$ steps minus $n$. Set
$\epsilon=hN/s-n$. Directly from the steps,
$$
 \ln(2^{k_i}x_{i+h}/x_i)=
 \epsilon\ln 2+\sum_{j=0}^{h-1}\rho_{i+j}-h\mu .
$$
Its absolute value is at most
$$
 B=\max\{\epsilon\ln 2+(s-h)\mu,\ h\mu-\epsilon\ln 2\}.
$$

Suppose $P_i\le1$ is an upper bound for both
$2^{-\{\log_2(x_i/m)\}}$ and $2^{-\{\log_2(x_{i+h}/m)\}}$,
where braces mean fractional part. It bounds both weights.
For $k_i\ne0$, one value is at least $2e^{-B}$ times the other
when $B<\ln2$. Thus the smaller weight is at most $e^BP_i/2$.
If either value reaches $2m$, its weight is at most $P_i/2$,
regardless of $k_i$. Let $R$ count the remaining pairs, with
$k_i=0$ and both values below $2m$. We have
$$
 w_i+w_{i+h}\le(1+e^B/2)P_i+\tfrac12[\text{pair counted in }R].
$$
Each visit occurs twice on summing. By (1),
$$
 \boxed{\displaystyle\frac{R}{s}>
 4\left(3m\mu-\frac{1+e^B/2}{2}\overline P\right).}             \tag{2}
$$
This inequality uses the actual distribution of heights. No
independence hypothesis about neighboring visits enters it.

## 2. Bounding the two phases together

Put $W=72057431991$, $T=114208327604$. The pairs are
$(s,N)=(gW,gT)$ for $g=1,2$, with $\gcd(W,T)=1$.
Choose time zero at the minimum. The ideal phase at time $i$
is $r_i/W$, where $r_i=iT\bmod W$. The actual log phase before
taking its fractional part differs from $r_i/W$ by an integer
and an error of absolute value at most $s\mu/\ln 2<2/W$.
This follows since the partial correction sum and its mean
prediction both lie in $[0,s\mu]$.

For the first row $r_{i+h}=r_i+1\bmod W$, and for the second
$r_{i+h}=r_i$. For $r_i<W-3$ neither ideal phase plus its
error can reach one. A negative phase wraps upward, decreasing
the reciprocal bound. Hence use
$$
 P_i=\min(1,e^{s\mu}2^{-r_i/W})
$$
for these indices and $P_i=1$ on the three remaining ranks.
Each rank occurs $g$ times. The left Riemann sum for $2^{-t}$
on $[0,1]$ differs from its integral by at most $1/W$. Thus
$$
 \overline P\le
 \frac{1/(2\ln2)+1/W}{1-s\mu}+3/W.
$$
Using $e^B\le1/(1-B)$, the checker certifies
$$
 3m\mu>0.541743758,\qquad
 \frac{1+e^B/2}{2}\overline P<0.541010642.
$$
Consequently $R/s>0.0029324$. Multiplying by the two periods
gives the stated conservative counts.

The [height distribution estimate](Cycle-excursion-cost.md)
applies since both periods are in its continued fraction range.
It gives $m<0.327\ln2/\mu<2.964\cdot10^{21}$. For a counted pair
the log ratio has magnitude at most $B$, so the positive gap is
less than $2mB/(1-B)$. The checker verifies both bounds on $Q$.

## 3. What the cuts imply for the primes of a return

In the second row both halves have the same counts at every
counted position. Reversing the orientation gives the same pair,
so there are at least **211,300,000 distinct unordered pairs**.
For $U=2^n,V=3^h$ let $C_i,C_{i+h}$ be the affine constants of
the two **half** words. At each of these pairs,
$$
 C_i-C_{i+h}=(U+V)(x_{i+h}-x_i),\qquad
 C_i+C_{i+h}=(U-V)(x_{i+h}+x_i).
$$
Every prime power in $U+V$ must divide the difference. After
division its quotient must be even, nonzero and smaller in
absolute value than 33 billion. The same factors are tested
many times. The rotations share arithmetic information, so the
number of cuts does not count independent chances to fail.

For the first row one cannot require a split into two contracting
blocks. Indeed $W(T-W\log_2 3)<1$. If a proper block of $a$
odd steps and $b$ halvings and its complement both had slope
below one, then $0<b-a\log_2 3<T-W\log_2 3$. Subtract
$(a/W)(T-W\log_2 3)$ to get $|Wb-aT|<1$, impossible for
$0<a<W$ by coprimality. The weight argument still forces the cuts
in the first row without any such assumption.

~~~bash
python3 experiments/cycle_forced_cuts.py
~~~
