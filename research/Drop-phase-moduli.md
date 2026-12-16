# Joint control of the two endpoints modulo auxiliary integers

16 December 2026 · [Exact checker](../experiments/drop_phase_moduli.py)
· [Phase](Drop-phase-lock.md) · [Joint rank](Drop-joint-rank.md)

Fix a proper paired segment of $J$ pairs with the
[whole-line floor counts](Drop-phase-lock.md). Independently switch
each pair between $(1,2)$ and $(2,1)$, holding the count sequence and
both starting endpoints fixed. Read the left flank forward and the
right flank backward. The following results concern **formal affine
maps**, including reductions of rational numbers where permitted.

1. Divide the changes of the two inner endpoints from the all-$(1,2)$
   choice by 5. For $(M,6)=1$, every residue pair modulo $M$ occurs
   with relative frequency $(1+o(1))/M^2$ as $J\to\infty$ provided
   $\log(2M)\log\log(4M)=o(J)$. The estimate is uniform over all
   such floor segments and target pairs.
2. For a full standard word with numerator offset $C$ and
   $D=2^N-3^s$, one can thus arrange $C\equiv Dm\bmod 5M$ for
   any prescribed integer $m$ with $5\mid Dm$.
3. For each fixed $0<\gamma<1/2$ the
   [polynomial-count near returns](Drop-polynomial-line.md)
   can simultaneously have $m'=C/D\equiv m$ modulo **every**
   integer at most $N^\gamma$ coprime to six. This includes
   cancellation of all denominator factors at those primes. They
   can still have $N-o(N)$ bits in the reduced denominator,
   full joint rank on a long subsegment and $0<|m'-m|<2^{-\Omega(q)}$.
   For $\gamma\le1/3$ the same congruences hold even without the
   coprimality condition, using the exposed binary and ternary digits.

These congruences are at the minimum. They do not assert avoidance
of common first-drop distance factors at any additional primes,
nor that the integer $m$ follows the whole word. The near returns
in §4 deliberately fail a binary test after the exposed run.

## 1. How the two endpoint residues move

Write the counts of pair $i$ as $b_{1i},b_{2i}$, let
$S_i=b_{1i}+b_{2i}$, and index pairs from $0$ to $J-1$.
By direct composition of the [standard flanks](Drop-phase-lock.md),
the forward and inverse slopes are respectively
$$
       \mu=3^{10}/2^{13},\qquad \nu_i=2^{3S_i+1}/9^{S_i-1}.
$$
Switching pair $i$ from $(1,2)$ to $(2,1)$ adds $45/64$ to its
left output and $(45/64)\kappa_i$ to its inverse right output,
where $\kappa_i=2^{3b_{2i}+3}/3^{2b_{2i}+1}$. As the slopes
are unchanged, the total endpoint change divided by 5 is exactly
a subset sum of
$$
          w_i=\frac9{64}\left(\mu^{J-1-i},\
                             \kappa_i\prod_{j>i}\nu_j\right).
$$
Division is in $\mathbb Z[1/6]$ **before** reduction, so multiples
of five in $M$ are allowed. Both coordinates are units modulo $M$.

For a frequency $(a,b)\in(\mathbb Z/M)^2$ use circle coordinates
$x_i=a w_{i,1}/M$, $y_i=b w_{i,2}/M$ after reducing the numerators.
With $h=b_{2i}+b_{1,i+1}$ their adjacent ratios give
$$
       A x_{i+1}=B x_i,\qquad C_h y_{i+1}=D_h y_i,\qquad
 (A,B,C_h,D_h)=(3^{10},2^{13},2^{3h+1},9^{h-1}).
$$
Here $h=7$ or 8, and **both occur in every six consecutive pairs**.
Indeed the intervening ten counts (omit the first and last layers)
contain one or two threes, with no adjacent threes. This follows
by differencing floors, since $1/9<6-1/g<1/8$.
The two determinants are coprime since the following identities hold.
$$
 \Delta_h=A D_h-B C_h=3^{2h+8}-2^{3h+14},\qquad
 \Delta_8-8\Delta_7=3^{22},\qquad 3\nmid\Delta_7 .
$$
The change in the relative multipliers is essential to the proof.

## 2. A short segment detects every nonzero joint frequency

Take $M\ge2$ and $W=\lceil\log_2 M\rceil+8$. There is an absolute
$\epsilon>0$ such that every $W$ consecutive indices contain one
with $\|\theta_i\|\ge\epsilon$ for $\theta_i=x_i+y_i$, unless the
frequency is zero. Norm means distance to the nearest integer.

Put $T=|\Delta_7\Delta_8|$ and take
$$
 \eta=\frac1{2\max_h\{A+B,C_h+D_h\}},\qquad
 \epsilon=\frac{\eta}{2T\max_h(A C_h+A D_h+B C_h)} .
$$
Suppose all the norms in the segment are below $\epsilon$.
Subtracting $A D_h\theta_i$ or $B C_h\theta_i$ from
$A C_h\theta_{i+1}$ gives $-\Delta_h x_i$ or $\Delta_h y_i$.
Hence the centered representatives of $T x_i,T y_i$ have magnitudes
below $\eta$ throughout the segment except possibly at the last index.
Their recurrences are now exact over the reals, since the possible
integer errors have magnitude less than one. Both shrink by a factor
exceeding two at every step, since $2B<A$ and $2D_h<C_h$.
At the penultimate index their magnitudes are less than $1/M$,
so they vanish. All the multipliers are units on $M$-torsion,
so this propagates to the whole segment.

It follows that $T\theta_i=0$, hence $\theta_i=0$ by
$\epsilon<1/T$. Eliminating again shows that both coordinates are
annihilated by $\Delta_h$ at each corresponding index. Transport to
a common index using the unit recurrences. Coprimality of the two
determinants forces both coordinates to vanish, hence $a=b=0$.

## 3. Counting all pairs and enforcing the return congruence

Choose switches independently and fairly to count masks. A Fourier
coefficient of the endpoint distribution has absolute value
$\prod_i|\cos(\pi\theta_i)|$. Partition the circle into a central
cell $\|\theta\|<\epsilon/4$ and $B_0=O_\epsilon(1)$ other cells
of diameter strictly less than $\epsilon$. Two frequencies
with the same cell sequence in a $W$-window would have a difference
violating §2. Only the zero frequency has all central cells.

Put $K=\lfloor J/W\rfloor$ and $r=\cos(\pi\epsilon/4)<1$.
For the product $P$ in any one such window, summing $P^K$ over
nonzero frequencies is bounded by
$$
                       (1+B_0 r^K)^W-1 .
$$
Indeed each noncentral cell contributes at most $r$ and we may
sum over all codes other than the all-central one. Apply Hölder to
the $K$ disjoint windows and discard the remaining factors, which
are at most one. This gives the **same bound** for the sum of
absolute nontrivial Fourier coefficients. It tends to zero in the
claimed range since $K/\log(2W)\to\infty$. Fourier inversion gives
the pointwise estimate, also trivial for $M=1$. The constants here
are large. The proof makes no numerical prediction at 21 switches.

In a full standard word write $L I R$ in time order, with all the
switches in $L,R$ and $I$ the frozen middle. Apply $L$ and $R^{-1}$
to the proposed $m$ modulo $5M$, giving inner endpoints $x,y$.
All maps have unit slopes there. The standard tokens $O,A,Z$ have
offset numerators 5, so $5\mid C$. Thus $I(x)-y$ vanishes modulo
5 if $5\mid Dm$. Keep $x$ unchanged modulo $5M$ and move $y$ by
$I(x)-y$ via the two-coordinate theorem. This gives the desired
$C-Dm\equiv0\bmod 5M$. Frozen layers outside the switches merely
determine their two starting values. Any frozen layers further in
can be included in $I$.

## 4. A simultaneous obstruction with growing moduli

Use the unbounded family of [polynomial counts](Drop-polynomial-line.md),
with $m<q<m^{13/12}$, $N=3q+n$, $s=2q$, $\delta=n-qg\asymp1/m$.
We give details of the modifications to that proof.

**Make $5\mid D$.** Seek $q=4k-1$ and $n=4v_0+1$. The drift is
$1+g+4(v_0-kg)$. For the drift interval of width $w$ in §2 of that
proof, translate by $-(1+g)$ and divide by four. Given a convergent
$p/Q$ of $g$ with $Q>32/w$, choose $j/Q$ within $1/Q$ of the new
midpoint, $Q\le k<2Q$ satisfying $kp\equiv-j\bmod Q$, and
$v_0=(kp+j)/Q$. The error in the new interval is less than $3/Q$.
This changes only absolute constants in the choice of exterior
depth from $Q$ and preserves the exponent $13/12$. Since
$3q+n\equiv2\bmod4$ and $q$ is odd, $2^N\equiv9^q\bmod5$.
All outer zero lifts, uniqueness, finite hull tests and the
deliberate binary failure at the next layer persist.

**Preserve the real approximation.** Use the overlapping child
intervals through half the remaining line as in §5 of that proof.
For every subsequent standard completion we then have the
exponentially small positive distance asserted above and the two
landing tests at two and three. There are still $\sim n/2$
layers left. Reserve $J=\lfloor n/16\rfloor$ consecutive pairs
for §3, and a separate innermost block of $t$ nonterminal levels
for the denominator argument below. Other layers can be chosen
freely, for example from placements 1 and 2.

**Lift past the denominator.** For $H=N^\gamma$ put
$$
 M=\prod_{5\le p\le H,\ p\ {\rm prime}}
          p^{v_p(D)+\lfloor\log_p H\rfloor}.
$$
We use one external estimate, [Yu's valuation bound as stated in
Theorem 4, p. 3](https://pub.math.leidenuniv.nl/~evertsejh/linearforms.pdf).
Apply it over the rationals to $2^N3^{-s}-1\ne0$ with two bases,
degree one, heights bounded by $\log p$ and maximum exponent $N$.
For $p\ge5$ it gives $v_p(D)\ll p\log N/\log p$ uniformly,
since $3^s$ is a unit. In particular $\log M=O(H^2\log N)$,
so $\log(2M)\log\log(4M)=o(J)$. The endpoint argument itself
does not use this external bound. It works for any modulus
satisfying the growth hypothesis at the start of this note.

After enforcing the congruence modulo $5M$, division by $D$
gives $v_p(m'-m)\ge\lfloor\log_p H\rfloor$ for each indicated
prime. This proves the simultaneous residue assertion, including
unit reduced denominators there. At two and three the original
padded modulus is available. Indeed for exterior depth $d_0$
its binary factor has logarithm base two $(13/2)d_0+O(1)$
and the ternary factor has logarithm base two
$(2/g-5)\log_2(3)d_0+O(1)$. Along the chosen subsequence
$\log_2 N=(c_M+c_a)d_0+O(1)$ in the notation of the polynomial
proof. Here $c_M+c_a=2\log_2(3)/g<19.5$ and both factors
exceed $N^{1/3}$ eventually. For example use
$1/6<g<1/5$, $3/2<\log_2 3<317/200$. This proves the extension
to all moduli up to $N^{1/3}$.

**Avoid accidental cancellation at other primes.** Take
$t=\lceil2\log_2(MN)\rceil=o(N/\log N)$. Vary the $t$ innermost
nonterminal placements independently between 1 and 2, initially
with the switches fixed to zero. Group by $C\bmod 5M$, at most
$5M$ groups. Choose one successful switch mask per group. This
works because the change in $C$ under a fixed mask is independent
of the central intercept. The slopes and lengths of both flanks
and the center are fixed, so the coefficient of the central
intercept is unchanged. This argument uses only the return
congruence, not common full endpoint data across the group.

Within a group, two different central words have distinct offsets
by parity lifting (the length and odd count are fixed, and their
binary words differ). The difference of their full offsets is
that central difference times powers of two and three, units
modulo $D$. The central offsets have $O(t)$ bits. Thus for any
$r_0=\lfloor\sqrt{N/t}\rfloor$ distinct members of the group,
their factors $g_i=\gcd(C_i,D)$ satisfy
$$
 \log_2\prod_i g_i
 \ \le\ \log_2\operatorname{lcm}_i g_i
              +\sum_{i<j}\log_2\gcd(g_i,g_j)
 \ \le\ N+O(t r_0^2).
$$
The first inequality follows prime by prime. Hence fewer than
$r_0$ per group cancel more than a sufficiently large constant
times $\sqrt{Nt}$ bits. Overall $5M r_0=o(2^t)$.
Since $\log_2 D=N-O(\log N)$, the reduced denominators of
the remaining examples have $N-o(N)$ bits. Keeping a separate
positive fraction of all levels freely variable gives exponentially
many distinct completions, by the unique minimum and the parsing
of standard words. This does not assert a typical denominator
over all switch masks.

**Optional simultaneous rank and timing constraints.** One can
reserve another $6L$ pairs for any convergent denominator $L$ of
$2/g$ with $2\le L\le n/1000$, allowing unbounded $L$.
Use $L$ zeros followed by $L$ ones there. The early difference
minor in [the rank proof](Drop-joint-rank.md) is an anti-identity,
so take $R=L$ and $h=2L+2$ in that proof. The late $b+L$ rows
and their columns fit, and $K_h-K_{2L}\ge64>7$. No bound on
the initial integer height is needed with this explicit early
minor. The rational orbit has the required local units, so rank
$2L$ is attained. A further separate positive fraction of layers
can be dedicated to timing. In a paired segment the phase visits
$(\rho,3\rho/2)$ with bounded gaps by irrational rotation, where
$\rho=2(6-1/g)$. Prescribe either sign independently at each such
pair with three pairs ahead by the [phase table](Drop-phase-lock.md).
These prescriptions hold for intercepts and do not imply that
rational endpoints obey integer rounding.

## 5. Finite check and limitation

Run `python3 experiments/drop_phase_moduli.py`. For
$n=1269,q=7468$ and a 32-pair segment, exact subset addition
reaches all 148,225 reduced pairs modulo 385 after the first
21 switches. The mask `0x1eee73` gives $m'\equiv5\bmod1925$
with a 23,660-bit reduced denominator. This small example tests
the affine and modular mechanisms independently of the asymptotic
construction. It is not a test of exponentially close real return.

Thus joint auxiliary congruences of substantial total size can
coexist with the earlier real and exterior tests. This still
leaves the possibility of an obstruction involving the full
denominator, a dependence between tests at many depths, or the
unread binary and ternary digits themselves.
