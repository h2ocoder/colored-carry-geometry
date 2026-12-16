# A rational cycle can pass any fixed finite list of local integrality tests

[Exact example and tile checks](../experiments/cycle_finite_primes.py) ·
[Earlier rational control](Cycle-rational-control.md)

For an exponent word $e_0,\ldots,e_{s-1}$ put
$$
 E_j=\sum_{i<j}e_i,\qquad N=E_s,\qquad
 D=2^N-3^s,\qquad C=\sum_{j=0}^{s-1}3^{s-1-j}2^{E_j}.
$$
Here $D$ is the **unreduced** denominator. Closing the word over
the integers requires $D\mid C$.

**Theorem.** Fix a finite set $S$ of primes $p\ge5$. For each $p$
choose integers $k_p,a_p\ge1$ and any residue $z_p$ modulo $p^{a_p}$.
Choose any prime $r\ge5$ outside $S$. There are positive rational
cycles $2^{e_i}x_{i+1}=3x_i+1$ with least odd period $s$ tending
to infinity and all of the following properties.

* For each $p\in S$,
  $v_p(C)\ge v_p(D)\ge k_p$ and $x_0\equiv z_p\pmod{p^{a_p}}$.
  Every state is $p$-adically integral. If $z_p$ is a unit, then
  $v_p(C)=v_p(D)$.
* $r\mid D$ but $C\equiv1\pmod r$. The reduced denominator
  retains $r$, so none of the states is an integer.
* The minimum $m$ tends to infinity, the maximum is below $64m$,
  and at least $s/20$ visits exceed $(243/32)m$.
* Each $e_i$ is 1 or 2. All cyclic windows of
  $20(3\lceil\log_2(s/20)\rceil+2)$ consecutive exponents
  are distinct.

Primes 2 and 3 cannot divide $D$ and already satisfy local integrality.
The theorem concerns a **fixed** finite set. It leaves room for a
test that chooses its primes from the word or its denominator.

## 1. Choosing the totals

Choose $H$ divisible by 20, $r-1$ and all $\varphi(p^{k_p})$,
where $\varphi$ is Euler's totient. Set
$$
 D_*=4^H-3^H,\quad b_p=v_p(D_*)\ge k_p,\qquad
 M=r\prod_{p\in S}p^{b_p+a_p}.
$$
Euler's theorem also gives $r\mid D_*$. Choose
$$
 s=H+20\varphi(M)u,\qquad N\equiv 2H\pmod{\varphi(M)},\qquad
 0<\Delta=N-s\log_2 3\longrightarrow0
$$
along a sequence of increasing positive integers $u$. This is possible
because $(s\log_2 3-2H)/\varphi(M)$ advances by the irrational number
$20\log_2 3$ modulo one. Take phases tending to one from below and
round up in that progression.

Then $D>0$, $D\equiv D_*\pmod M$, and $v_p(D)=b_p$. It remains to
arrange the single Chinese remainder condition
$$
 C\equiv D z_p\pmod {p^{b_p+a_p}}\quad(p\in S),\qquad
 C\equiv 1\pmod r.                                               \tag{1}
$$
For a cyclic shift let $C_i$ denote its numerator. Direct
cancellation gives $2^{e_i}C_{i+1}=3C_i+D$. Each $C_i$ is odd,
so $x_i=C_i/D$ follows the stated rule with exactly $e_i$ binary
divisions. Since $D$ is coprime to six, $\gcd(C_i,D)$ is independent
of $i$. Thus (1) gives every asserted divisibility condition after
division, including the assertions about the whole orbit.

## 2. A choice at every twentieth exponent

Let $n=s/20$, $k=\lceil\log_2 n\rceil$. Take $n$ sufficiently
large that $n>3k+2$, $n\ge M-1$, $11n<N-s<12n$ and $\Delta<1/2$.
Partition the word into $n$ tiles of 20 exponents. Tile $b$, numbered
from zero, contains
$$
 t=\lfloor(b+1)(N-s)/n\rfloor-\lfloor b(N-s)/n\rfloor
 \in\{11,12\}
$$
twos. The total is therefore correct. To label the tiles, write the
successive integers $0,1,2,\ldots$ in exactly $k$ binary digits,
most significant first, stopping after $n$ digits. A final incomplete
index is allowed. Set $c$ equal to the digit for an initial digit and
to two plus the digit otherwise.

Each tile has a switch $\theta\in\{0,1\}$. Its exponents equal 1
in the following zero-based slots and equal 2 in all remaining slots.
$$
 \{0,1,2,3,4,6,10+\theta,14+c\}
 \quad\text{and also slot 8 if }t=11.
$$
Every run of five 1s identifies the start of a tile. The slot in
$14,\ldots,17$ recovers $c$ regardless of the switch. Any $3k+1$
complete tiles contain a full index with the next initial digit
exactly $k$ tiles after its start. Indeed all gaps between initial
digits are $k$ except for at most one shorter gap at the seam.
A full index uniquely identifies its location. Thus equal exponent
windows of length $20(3k+2)$ must start at the same cyclic position.
A repeated rational state would repeat the future exponents, proving
least period $s$.

Begin with all switches zero. Changing one switch replaces
$(1,2)$ by $(2,1)$ at $i=20b+10$. Only $E_{i+1}$ increases by one.
Consequently the increment to $C$ is
$$
 d_b=3^{s-i-2}2^{E_i+1}.
$$
All increments are independent and are units modulo $M$.
The subset sums of **any** $M-1$ units modulo $M$ cover all residues.
Indeed start with $A=\{0\}$ and replace $A$ by $A\cup(A+d_b)$.
If this fails to grow, $A$ is invariant under a generator of the
additive group and already equals the whole group. Thus switches
can enforce (1) without changing the totals or the index labels.

## 3. The same height estimates for every switch setting

Write $\beta=\log_2(3/2)$ and
$\delta_i=\log_2(1+1/(3x_i))$. The exact product of the step
ratios gives $\sum_i\delta_i=\Delta$. At position $20b+j$, let
$w$ count twos in the first $j$ slots of tile $b$. Then
$$
 \log_2(x_{20b+j}/x_0)=
 \{b(N-s)/n\}-20b\Delta/s+
 (j\beta-w)+\sum_{i<20b+j}\delta_i .
$$
For all 16 tile types, $-1/2<j\beta-w<7/2$ for $0\le j\le20$,
as checked using $0.5849<\beta<0.5850$. The total spread is less
than $5+2\Delta<6$. Each tile's first five steps raise its starting
value by a factor greater than $(3/2)^5$. Finally $m>1$ once
$\Delta<\log_2(4/3)$, since the minimum alone would otherwise
exhaust the correction sum. Then $\delta_i>1/(4x_i)$, giving
$m>s/(256\Delta)$. This proves the growth and excursion claims.

## 4. An explicit finite example

The progressions in §1 are sufficient to obtain infinitely many
totals. For one example we can check the requirements on $D$
directly. Take $s=1,353,420$, $N=2,145,120$ and turn on just
the switches numbered $2,3,9,11,12,16$. The checker finds
$$
 M=5^3\cdot7^2\cdot11=67375,\qquad
 D\equiv59675,\qquad C\equiv26775\pmod M.
$$

| Prime | $v_p(D)$ | $v_p(C)$ | Consequence |
|---:|---:|---:|---|
| 5 | 2 | 2 | $x_0\equiv3\pmod5$ |
| 7 | 1 | 1 | $x_0\equiv4\pmod7$ |
| 11 | At least 1 | 0 | 11 survives reduction |

Here $0<\Delta<0.053$, so $m>99,000$. The distinguishing window
has length 1,060. The checker constructs the target by the Chinese
remainder theorem, finds the switches by exact subset sums, and
independently recomputes the resulting numerator modulo $M$ by
concatenating the actual tiles.

~~~bash
python3 experiments/cycle_finite_primes.py
~~~
