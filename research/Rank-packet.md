# Prescribing cancellation in the return fraction

16 December 2026 · [Exact certificate](../experiments/rank_packet.py)
· [Balanced construction](Successor-balanced.md)

Write $\theta=\log_2 3$, $\rho=8/9$, $p=\lceil q\theta\rceil$,
$d=p-q\theta\in(1/4,1/3)$ and $D=2^p-3^q$. For a cyclic word of
$q$ odd steps, all exponents one or two, let $A_i$ be the sum of
the first $i$ exponents, $A_q=p$. Set
$$
 C=\sum_{i<q}3^{q-1-i}2^{A_i}.
$$
The return value is $C/D$. Let $C_i$ be the corresponding numerator
after rotation by $i$ steps. Logs without subscripts are natural.

**Theorem.** Take the counts, integer $m$, and exposed steps from
§1 of the [balanced construction](Successor-balanced.md).
For all sufficiently large such counts one can prescribe
$$
 \gcd(C,D)=G,\qquad n_0=C/G\equiv u_0\pmod M
$$
under either of the following sets of conditions. In both cases
$G\mid D$, $\gcd(M,6)=1$, and $\gcd(u_0,\gcd(M,D/G))=1$.
Put $W=10^{-8}q/\log q$.

1. For arbitrary such counts, require $\log(GM)\le W$.
2. On the subsequence $q=100r$, $p=100s$, put $F=2^s-3^r$.
   Require only $\log(LM)\le W$, where $L=G/\gcd(G,F)$.
   In particular all divisors of $F$ are available and
   $\log F=(\log3)q/100+O(1)$. Such counts exist at every
   sufficiently large exterior depth by taking $s=\lceil r\theta\rceil$
   with $s-r\theta\in(1/400,1/300)$ in the required size range.
   This uses the same irrational rotation as the balanced construction.

All the following conclusions hold simultaneously for each allowed
choice, with the word allowed to depend on the choice.

* The period is $q$, all proper states exceed the minimum $m'=C/D$,
  $20m\le q\le21m$, and $0<|m'-m|<14\rho^{\lfloor m/2\rfloor}$.
  The integer exteriors of depth $h\sim\log m/\log9$ are unchanged.
* Every numerator $n_i=C_i/G$ is coprime to $D/G$ and has
  $\log R(n_i)/\log n_i=1-o(1)$ uniformly, where $R$ multiplies
  prime indices with repetition. The exposed integer trajectories
  have this same high-rank property.
* For a desired mark $z\bmod M$ on the rational minimum itself,
  take $\gcd(M,D/G)=1$ and $u_0\equiv zD/G\bmod M$. The marked
  residues at every exposed state then propagate by its fixed
  affine map, invertibly since $M$ is prime to six. In particular
  one can use $z=m$.

**Keeping prescribed prime marks.** Fix any nonempty finite set
$S$ of primes at least five. In part 2 take $H_0$ to be the lcm of
$\ell-1$ for $\ell\in S$ and take $r=H_0 t$, $s=H_0\lceil t\theta\rceil$
with $1/(400H_0)<\lceil t\theta\rceil-t\theta<1/(300H_0)$.
Again irrational rotation supplies these counts. Every $\ell\in S$
divides $F$, and the lifting-the-exponent identity gives
$v_\ell(D)=v_\ell(F)+v_\ell(100)$. One can therefore take either
$$
 G=F\prod_{\ell\in S}\ell^{v_\ell(100)}
 \quad\text{or}\quad
 G=\prod_{\ell\in S}\ell^{v_\ell(D)}.
$$
The first includes the exponential factor, the second cancels
precisely the primes in $S$. Both have $L\le100$, with $D/G$
coprime to every member of $S$. Thus one can also make
$m'\equiv m\bmod M$ for any $M$ supported on $S$ with
$\log(100M)\le W$. At every exposed step the corresponding
integer and rational states then agree modulo $M$.

These are rational cycles. Their reduced numerators satisfy
$2^{a_i}n_{i+1}=3n_i+D/G$. The estimates leave $D/G$ exponential
and give no integer return.

## 1. Relative mixing by recording the carries

Suppose the varying part of a variable $Y$ modulo $P\ge2$,
$\gcd(P,6)=1$, contains $N\ge q/1000$ consecutive independent
fair binary choices with coefficients $v(8/9)^j$, $0\le j<N$,
where $v$ is a unit modulo $P$. Condition on the other choices.
For $\log P\le10W$, every residue has probability
$$
                        P^{-1}(1+O(q^{-25})).                  \tag{1}
$$

Indeed let $T=1+\lceil\log_9 P\rceil$, $b=\lfloor N/T\rfloor$.
At frequency $a\bmod P$ write $x_j$ for the centered fractional
representative of $av(8/9)^j\bmod P$ divided by $P$. The absolute
Fourier coefficient is $\prod_j|\cos(\pi x_j)|$. In one block of
$T$ entries, record the $T-1$ integers $9x_{j+1}-8x_j$ between
$-8$ and 8. The record determines the frequency. Two equal records
would give an initial numerator difference divisible by $9^{T-1}$
and of magnitude below $P$. The zero record thus occurs only at
frequency zero.

A nonzero recorded entry requires an endpoint with magnitude at
least $1/17$. One endpoint serves at most two entries. So with
$c=\cos(\pi/17)$, a block with $t$ nonzero entries contributes
at most $c^{t/2}$. Discard the incomplete last block. Applying
Hölder over the $b$ full blocks, the sum of absolute Fourier
coefficients at nonzero frequencies is at most
$$
                  (1+16 c^{b/2})^{T-1}-1 .
$$
Each block separately has at most $\binom{T-1}{t}16^t$ records with
$t$ nonzero entries. For large $q$, $T\le10^{-7}q/\log q$ and
$b\ge9000\log q$. Then $c\le\exp(-\pi^2/578)$ gives (1) by
Fourier inversion. The modulus one case is automatic.

## 2. A supply of digits for one exponential factor

Use §2 of the [balanced construction](Successor-balanced.md),
including its greedy first $\lfloor m/2\rfloor$ choices. For part 1
of the theorem just keep the remaining pairs free and skip to §3
with $F=1$. For part 2, fix those remaining pairs to 12. We
modify the middle run $1^U2^V$ following the $m$ pairs, before
the fixed suffix. In the notation there,
$$
 V=(\theta-1)(q-h-K-2m)+(2\theta-3)m+O(1),\quad
 U=q-h-K-2m-V .
$$
Replace the run by $1^{U'}$, then 64 words called packets, then
$2^{V'}$. Each packet has step count $r$ and exponent sum $s$.
Thus $U'=U-64(2r-s)>0.05q$ and $V'=V-64(s-r)>0.09q$ for large
$q$, by $K\le2m$, $m\le q/20$, $h=o(q)$ and $1.584<\theta<1.585$.

A packet consists of $5r-3s$ blocks 12 followed by $2s-3r$
blocks 122. Both counts are positive. Each block permits
interchanging the first two entries. The weight $2^{A_i}/3^i$
at the packet region's start is at most $\rho^m(2/3)^{U'}$.
Block factors are first $8/9$, then $32/27$, and the total
packet factor is $2^{d/100}$. Inside any block the factor is
at most $4/3$. Hence every weight in the region stays below
$3\rho^m$. The initial ones and final twos outside the replaced
portion have the same weights as before. The deleted portion
also had weights at most $3\rho^m$ by monotonicity on each run
and the unchanged endpoint weights. The change to the sum of
weights is at most $6q\rho^m=o(\rho^{\lfloor m/2\rfloor})$.
The strict proper slope conditions and the asserted real error
bound follow.

For each block position $j$ in a packet let $B_j,E_j$ be its
preceding step and exponent counts within that packet. Interchanging
12 to 21 changes exactly one term of $C$. Modulo $F$ the resulting
coefficient is independent of the packet since $2^s/3^r\equiv1$.
Up to one common unit the coefficients are
$$
                         w_j=2^{E_j}3^{r-B_j-3}.
$$
The final block has length three. Use the first 60 packets to allow
$30+d_j$ interchanges in each column with $|d_j|\le30$.
Group the last four packets as two disjoint adjacent pairs. In
each pair make exactly one interchange in each column. Thus
there are $32+d_j$ interchanges per column, leaving the choice
of which member in each reserved pair free.

The digits $d_j$ achieve every residue modulo $F$. Subtract the
fixed terms and the 32 baseline choices and divide by the common
unit. Represent the target by $|Z|\le F/2$. At column $j$ let
$z=3^{r-B_j-3}$. Maintain $|Z|/z\le27/2$, true initially since
$F<3^r$. For a nonfinal block with exponent sum $a=3$ or $5$,
choose $d_j\equiv Z/z\bmod2^a$ nearest the real $Z/z$, at
distance at most $2^{a-1}$. Thus $|d_j|\le30$. Replace $Z$ by
$(Z-d_j z)/2^a$. Its magnitude is at most $z/2$, giving the
invariant since the next $z$ decreases by a factor at most 27.
The last column has $z=1$ and finishes exactly.

For the remaining randomness, vary independently which member
of each reserved pair takes the interchange in each column.
The coefficient in $C$ is a power of two times a power of three
times $F$, by subtracting corresponding coefficients in adjacent
packets. Along the first $5r-3s>q/1000$ columns these differences
are in geometric progression of ratio $8/9$. Every cyclic rotation
leaves at least one entire reserved pair uncut and in the same
order, so the statement applies to each $C_i$ with possibly
different initial coefficient. In part 1 each rotation likewise
retains an uncut free interval of length at least $q/1000$.

## 3. Exact gcd, marks, and high rank

Set $J=\gcd(G,F)$, $B=F/J$, $L=G/J$, so $\gcd(L,B)=1$ and
$B\mid D/G$. Let $g=\gcd(B,M)$. Choose $t$ coprime to $B$ with
$t\equiv L u_0\bmod g$, possible by the assumed mark compatibility.
Prescribe $C\equiv Jt\bmod F$ by §2. With $F=1$ this is vacuous.
Then
$$
               C/J=t+B Y,\qquad Y=(C-Jt)/F.
$$
Each $C_i$ is divisible by $J$ by the step recurrence and
$\gcd(J,6)=1$. All $C_i/J$ are units at primes dividing $B$
by the same recurrence. The joint requirement $G\mid C$,
$C/G\equiv u_0\bmod M$ is one class for $Y$ modulo
$H=LM/g$, since $B Y\equiv L u_0-t\bmod LM$.
We have $\log H\le W$, and $Y$ satisfies (1) by §2.

On that class primes of $D/G$ dividing $BM$ cannot divide $C/G$.
For every other prime $\ell\mid D/G$, the progression
$Y=Y_0+Hj$ gives $C/G$ slope $BM/g$ in $j$, a unit at $\ell$.
Thus imposing divisibility by any squarefree product $a$ of these
primes gives exactly one class modulo $Ha$ for $Y$, even if
$a$ shares factors with $L$.

For such primes through $q^3$, truncate inclusion-exclusion for
avoidance at an odd order near $100\log q$. All moduli have log
at most $W+O(\log^2 q)$, so (1) applies. After multiplication
by $H$, the error is $O(q^{-25})\prod(1+1/\ell)=O(q^{-22})$.
The independent-model discarded tail is bounded by
$\sum_{j>100\log q-2}(3\log q)^j/j!<q^{-10}$ for large $q$.
The full product $\prod(1-1/\ell)\gg1/q$ by comparison of the
$j$th prime with $j+1$, as there are $O(q)$ prime factors of $D$.
The odd truncation gives a lower bound, so we retain probability
$\gg1/(qH)$.

For $q^3<\ell\le e^{8W}$, (1) bounds the joint event by
$2/(H\ell)$. For $\ell>e^{8W}$ condition on all but
$\lfloor8W/\log9\rfloor$ consecutive free choices in $Y$.
After multiplying by a unit their possible varying sums are
$\sum_{j<a} b_j8^j9^{a-1-j}$, where $a=\lfloor8W/\log9\rfloor$
and $b_j\in\{0,1\}$. They are below $9^a$ and distinct by reduction
modulo eight at the first differing digit. Thus each such prime
costs at most $2^{-a}$ even without imposing the class modulo $H$.
The total cost is $o(1/(qH))$. This proves exact cancellation.

Finally for every prime $5\le\ell\le\sqrt{\log q}$ outside the
divisors of $B$, take the least $\ell^e>Mq^4$. A bad row with
$\ell^e\mid n_i$ would require $L\ell^e\mid C_i/J$.
The free interval for that row has coefficients equal to $B$
times units at $L\ell^e$, with geometric ratio $8/9$. Formula
(1) bounds this probability by $2/(L\ell^e)$ since
$\log(L\ell^e)\le W+O(\log q)$. The union bound over all rows
and these primes is $o(1/(qH))$. Primes dividing $B$ were
already excluded. Thus all reduced numerators have small-prime
part of log at most
$O(\sqrt{\log q}(\log M+\log q))=o(q)$. Since
$\log(D/G)\gg q$, the [rank bound](Successor-rank-loss.md)
gives the claimed uniform limit. Coprimality with $D/G$
propagates under the recurrence, so the proximity is strict.

## 4. A necessary limit and a certificate

The final run of $b$ twos before the suffix has output $n/d'$
with $d'=D/G$, $1<n/d'=O(m)$ by the bounded inverse suffix
slopes. Reversing that run around the fixed point one gives
$3^b\mid n-d'$. Therefore $d'\gg3^b/m$.
Here $b=V>0.47q$ in part 1 and $b=V'>0.09q$ in part 2.
This rules out unrestricted cancellation in these families.
The general case of arbitrary exponentially large divisors of
$D$ is open.

Run python3 experiments/rank_packet.py from the repository root.
The exact example has $q=61200$, $p=97000$, $m=2971$, $h=2$ and
$F=2^{970}-3^{612}$. It realizes $G=5F/41$ of bit length 959,
with reduced denominator of bit length 96040,
$n_0\equiv23\bmod287$, and $0<|m'-m|<2^{-254}$.
The checker verifies the word, exterior, minimum, exact gcd,
mark and error. The uniform high-rank result is asymptotic.
