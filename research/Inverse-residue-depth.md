# How many odd inverse steps suffice to reach every residue?

15 December 2026. [Prime-parent obstructions](Prime-parent-modes.md) ·
[Prime indices](Prime-index-meetings.md) ·
[Constructor and checks](../experiments/inverse_residue_depth.py) ·
[Output](../experiments/inverse_residue_depth_results.json)

Fix any positive odd target $y$ coprime to three. Trace back through
$G_e(x)=(2^e x-1)/3$, with $e\ge1$ and an integral result. Each such
step undoes one application of the odd map $U$ and costs $e$ steps
of the shortened map $T$. We require every ancestor to remain a unit
modulo 3. For $m\ge5$ coprime to six put

$$
 h=\operatorname{ord}_m(2),\quad H=\operatorname{lcm}(2,h),\quad
 b=1+v_3(h),\quad B=3^b,\quad L=3H.
$$

**Theorem.** At each exact odd depth

$$
 r\ge b+3+\lceil\log_3 m\rceil
$$

every class modulo $m$ occurs among the ancestors. We can simultaneously
prescribe any unit class modulo $B$. All exponents can be chosen in
$[3,L+2]$, so the odd ancestors increase strictly as we go backwards.
The number of odd steps needed is $O(\log m)$, while the total shortened
clock in the construction is bounded by $(6h+2)r$. This cost can be large.

[Monks, Monks, Monks and Monks, Theorem 4.1 and Lemma 4.3](https://arxiv.org/pdf/1204.3904)
already establish reachability in arithmetic progressions. For moduli
coprime to six, Lemma 4.3 gives the upper bound
$(m-1)\operatorname{ord}_m(3/2)$ on the number of odd letters.
Here the proof constructs a path at every sufficiently large exact odd
depth with an explicit bound on each exponent. Special moduli can admit
far smaller bounds. Priority has not been established.

## 1. Removing the ternary restriction after a short prefix

For nominal exponents $a_1,\dots,a_r$ modulo $H$, specify a desired final
unit $z_r$ modulo $B$. Work backwards by

$$
 z_{i-1}=2^{-a_i}(1+3z_i)\pmod B.
$$

These are all units. If $z_0\equiv y\pmod B$, the nominal choices lift
to a unique path in the stated exponent interval with ending digit
$z_r\bmod B$. Indeed, given the current integer $x\equiv z_{i-1}$
modulo $B$, choose $e_i\equiv a_i\pmod H$ to give
$2^{e_i}x\equiv1+3z_i\pmod{3B}$. The three choices in the interval
produce all three lifts, since $v_3(2^H-1)=b$. This follows from
$4=1+3$ by cubing repeatedly and raising to an exponent prime to three.
Thus $G_{e_i}(x)$ is integral and has residue $z_i$ modulo $B$.
Modulo $m$, the chosen step is exactly the nominal affine update.
Also $e_i\ge3$ gives strict increase even at $x=1$.

When $r\ge b$, iterating the backwards recursion gives

$$
 z_0\equiv\sum_{j=1}^b 3^{j-1} 2^{-(a_1+\cdots+a_j)}\pmod B.
$$

Only the first $b$ nominal exponents matter. Put $a_2=\dots=a_b=0$ and
choose $a_1$ with $2^{a_1}y\equiv(B-1)/2\pmod B$. Such a choice exists
because 2 generates the units modulo $3^b$ and its order divides $H$.
The first $b$ steps now give a fixed residue $x$ modulo $m$, regardless
of every later nominal choice and of the terminal unit. Actual early
integer ancestors may change with these later choices.

## 2. A short explicit construction

Let $k=r-b-1\ge2+\lceil\log_3 m\rceil$. In the remaining $k+1$ steps
write $s_i$ for the sum of nominal exponents strictly after step $i$,
numbering these steps from 1. Thus $s_0$ is the total and $s_{k+1}=0$.
Take $s_0=0$ modulo $H$ and prescribe $s_1,\ldots,s_k$ freely.
Differences of the suffix sums recover all nominal exponents. If the
final ancestor is $w$, clearing denominators gives

$$
 3^{k+1}w\equiv x-3^k-\sum_{i=1}^k3^{i-1}2^{s_i}\pmod m. \tag{1}
$$

We only need $s_i\in\{0,1,2,3\}$. For $k\ge2$ the sums in (1)
represent every integer prime to three in

$$
 [A_k,D_k]=[8\cdot3^{k-2}-4,\ (33\cdot3^{k-2}-1)/2].
$$

For $k=2$, direct sums $u+3v$ with $u,v\in\{1,2,4,8\}$ cover the
units in $[4,16]$. Inductively $A_k=3A_{k-1}+8$ and
$D_k=3D_{k-1}+1$. For a given unit $N$ in the new interval choose a
matching low digit from $1,4$ or $2,8$ according to $N\bmod3$.
Both quotients $(N-u)/3$ land in the previous interval. They differ
by 1 or 2, so at least one is a unit. Apply induction to that quotient.

The interval contains at least $2m$ consecutive integers at the stated
depth. For any desired residue in (1), two representatives separated by
$m$ lie in it, and at least one is a unit modulo 3. This supplies the
digits and proves the theorem using the lift in §1. In particular taking
$m$ to be a product of primes above three and $w\equiv1\bmod m$
avoids that whole finite list. The resulting integer can have larger
prime divisors.

## 3. A Fourier law for this finite family of inverse choices

At each odd step choose uniformly among the exponents in $[3,L+2]$ that
give an integral ancestor coprime to three. There are exactly $H$ choices
at each step, since two out of every six consecutive exponents qualify.
This defines a specific measure on the inverse tree.

For $r\ge b$ the correspondence in §1 is bijective between these paths
and the nominal vectors satisfying the first-$b$ constraint paired with
a terminal unit modulo $B$. To invert, read the actual exponents modulo
$H$ and the final unit. All choices beyond the first $b$ nominal
exponents are therefore independent uniform residues modulo $H$,
independent of the residue $X_b$ reached modulo $m$. The integer
paths themselves remain coupled through their ternary lifts.

Let $A=\langle 2\rangle\subset(\mathbb Z/m)^*$,
$e_m(t)=\exp(2\pi i t/m)$ and $J(t)=|A|^{-1}\sum_{a\in A}e_m(at)$.
The subsequent process modulo $m$ applies $x\mapsto(ax-1)/3$ for
independent uniform $a\in A$. All divisions here use modular inverses.
For $s\ge1$ the Fourier coefficient conditional on $X_b=x$ is

$$
 \mathbb E[e_m(kX_{b+s})\mid X_b=x]
 =e_m(-k/3)J(kx/3^s)\prod_{j=2}^s J(-k/3^j). \tag{2}
$$

Indeed the cumulative products from the last multiplier backwards
are independent uniform elements of $A$, by an invertible triangular
change of variables. Expand the affine composition. For a prime $m$
where 2 is primitive, $J(k)=-1/(m-1)$ at nonzero frequencies.
Writing $q_i=\Pr(X_i=0)$ gives $q_{i+1}=(1-q_i)/(m-1)$ for $i\ge b$.
At $m=5$, $y=557$ the exponent interval is 3 through 14 and

$$
 q_i=\tfrac15+\tfrac3{10}(-\tfrac14)^{i-1},\qquad i\ge1.
$$

The first six proportions are $1/2,1/8,7/32,25/128,103/512,409/2048$.
This alternating signal describes divisibility by five in the selected
branches.

## 4. Uniform quantitative bound for composite moduli

Put $D=\lceil\log_2 m\rceil$. For $s\ge2$ one has

$$
 \max_z |m\Pr(X_{b+s}=z)-1|
 \le 2\left[(1+\exp(-(s-1)/(4D)))^D-1\right]. \tag{3}
$$

For $k\ne0\bmod m$ let $Z=e_m(ka)$ for uniform $a\in A$. Since $Z^2$
has the same law, the triangle inequality in squared form gives
$\mathbb E|Z-Z^2|^2\le4(1-|J(k)|^2)$. On the middle half of the unit
interval the squared difference is at least 2. Let $d(k)$ count
transitions among the first $D+1$ binary digits of $k/m$ for $1\le k<m$.
Under a doubling the next binary digit shifts left. Thus the expected
fraction of transitions in that window under uniform multiplication
by $a\in A$ equals the middle-half probability. There are no binary
endpoint ties since $m$ is odd. For $u>0$, this gives

$$
 |J(k)|^u\le \exp(-u\,\mathbb E_a d(ka)/(4D))
 \le \mathbb E_a\exp(-u d(ka)/(4D)).
$$

In $d(ka)$ take the residue modulo $m$. The first $D+1$ digits distinguish
all $k$, and no such word is constant since $1/m>2^{-(D+1)}$.
There are at most $2\binom{D}{j}$ words with $j$ transitions. Summing over
$k\ne0$ and using that $a$ permutes the residues gives the right hand
side of (3) with $u$ in place of $s-1$. By Hölder the sum of absolute
values in (2) over nonzero frequencies is at most
$\sum_{k\ne0}|J(k)|^{s-1}$, since each $-3^{-j}$ is a unit.
Fourier inversion proves (3), also after averaging over $X_b$.
In particular $s-1\ge4D(\log D+v)$ gives error at most
$2(\exp(\exp(-v))-1)$. This mixing bound and the exact reachability
bound of §2 address different questions.

## Checks and scope

The script checked 55,793 digit representations and 14,996 full paths
with 153,176 odd steps on the small grid, plus nine larger constructions.
For $m=2^{31}-1$, one constructed path from target 557 to residue 1
uses 24 odd steps and 2,977 shortened steps. It also compared 3,864
residue counts from the joint ternary process against both the marginal
transition and the independent convolution in (2). All comparisons use
integers. Six generations at 557 modulo five were enumerated directly.
These are paper arguments and finite checks, without Lean verification.

The exponent range depends on $m$. Equidistribution with these choices
does not imply the same result at a prescribed total clock, a bound on
the least ancestor's size independent of $m$, or primality. The construction
deliberately increases backwards, so it cannot supply a smaller ancestor
for a least-counterexample argument.
