# Averaging the fourth moment over the phase

[Exact checker](../experiments/cycle_energy_average.py) ·
[Four-piece argument](Cycle-fourth-moment.md) ·
[Finite analogue](Cycle-arc-extension.md)

**Theorem.** Let $m$ be the minimum of a positive integer Collatz
cycle, $s$ the number of odd visits in a least period of $N$ shortened
steps, and $H_R$ the number of odd visits above $Rm$. For all
sufficiently large $m$ the following implications hold independently.

| Assumption | Necessary size | Period approximation |
|---|---|---|
| $H_5\le s/10^6$ | $m>s^{2.02}$ | $0<N/s-\log_2 3<1/(2s^{2.02})$ |
| $H_{5.1}\le s/10^6$ | $m>s^{2.001}$ | $0<N/s-\log_2 3<1/(2s^{2.001})$ |

There is no specified ceiling on $s$. The starting threshold in
$m$ is ineffective, due to the $p$-adic Subspace Theorem used in
the four-piece argument. The result does not use an irrationality
exponent conjecture or a recent logarithm preprint.

We give the change to §§2–4 of the four-piece argument. Keep
base-two logs and $\alpha=\log 3$, $\beta=\alpha-1$, $\gamma=2\beta-1$.
Use $R=5$ or $5.1$, $e=\log(R/4)$, $d=16/10^6$ and $J=40$.
The numerical improvement comes from respecting the arithmetic
between neighboring groups of parity words.

## 1. Unit types

Use the same $4n$ blocks. Choose $n$ with rotation error
$\operatorname{dist}(n\gamma,\beta\mathbb Z)<0.003$ and restrict
the unscaled reference phase to $[0.38,0.56)$. All five cuts
then have phase strictly above $e<0.36$ and below $\beta>0.58$
for large $m$. The interval length remains $0.18$. As before
a positive fraction of all $s$ references survive with at most
$4nd$ recorded units.

Mark at $t\le e$. The next phase after a block of type $B$ is
$t+\gamma+O(1/m)$, with positive correction. Every marked
boundary starts a $B$ because $e<1-\beta$. It cannot follow a
free $B$. A block $A$ sends the phase below $\gamma+O(1/m)$,
so it is followed by at least one mark. There are at most three
consecutive marks, since $e<3\gamma$. Thus the units are a free
$B$ or $A_j$ with $j=1,2,3$ marked blocks attached. Their longest
length is 11, and the slot rule in §4 of the four-piece argument
gives 3, 8, 30 and 112 words respectively. A recorded unit costs
at most 11 bits. As there, actual outliers can change the odd
count of a recorded unit.

For the ideal rotation write $I=[e,\beta)$. Endpoints in this
ideal model have zero measure. For $t$ in the interior of $I$
let $P(t)$ be the next $J$ units starting at phase $t$.
The ideal map advances a block by $\gamma$ modulo $\beta$.
Unit starts are precisely the phases in $I$ up to endpoints.
Thus $P(t)$ is determined by at most $4J$ block advances.

## 2. Modular energy of an entire group

For a string $P$ of units let $E(P)$ be the number of ordered
quadruples of legal words on $P$ with
$C_1-C_2-C_3+C_4\equiv0\pmod{3^{O_P}}$ using their ordinary
affine numerators. Here $O_P$ and $L_P$ count odd slots and
total slots. We need
$$
 V=\frac1J\int_I \log E(P(t))\,dt,\qquad
 D=\sup_t \log\frac{\prod_{u\in P(t)} E(u)}{E(P(t))}
$$
where the supremum is over interiors of the ideal cells. Each
occurrence of a unit contributes one factor to the product.
Cauchy–Schwarz and division from the right as in §4 give $D\ge0$.

For a unit $u$ let $Q_u(z)$ count its signed quadruples of exact
difference $z$. Count quadruples of the entire string with difference
congruent to $2^{L_P}r$ modulo $3^{O_P}$ by $F(P,r)$. The recursion is
$$
 F(Pu,r)=
 \sum_{z\equiv2^{L_u}r\bmod 3^{O_u}}
 Q_u(z)\,F\left(P,\frac{2^{L_u}r-z}{3^{O_u}}\right),\qquad
 F(\varnothing,r)=1.
$$
Indeed the signed difference on the concatenation is
$3^{O_u}$ times the prefix difference plus $2^{L_P}z$. Reduce
modulo $3^{O_u}$, subtract and divide. This proves the recursion
and gives $E(P)=F(P,0)$. For example two consecutive copies of
$BA_2A_2$ have energy $130741008065886800$, strictly below
$398562100^2$.

## 3. Averaging the starting index

In each of the four pieces partition its units into successive
groups of $J$ units, allowing an initial and final fragment of
fewer than $J$ each. Average the logarithm of the upper bound on
integer coincidences over the $J$ possible offsets. Every offset
gives an upper bound, so the average is valid. The two fragments
cost $O(J)$ bits. Each complete length-$J$ window is used exactly
once across offsets.

For a complete group with a recorded unit, use the product of
the unrecorded single-unit energies. The recorded words are fixed
and cost one in the count. This gives a bound even if some odd
counts have changed, because the division argument uses the
actual count of every recorded unit. The increase in log cost
compared with the ideal group energy is at most $D$. For any one
offset there are at most $4nd$ affected groups across all pieces.

At a vanishing fraction of positions phase perturbation may change
the ideal group. Such positions are confined to shrinking
neighborhoods of finitely many thresholds for fixed $J$. Use
single-unit bounds there, contributing $o(n)$ log cost. For all
other positions the log energy, taken as zero at phases outside
$I$, is the step function integrated in §2. By uniform distribution
in block phase, the log of the product of the four coincidence
bounds is at most
$$
 (4n/\beta)V+4ndD+o(n).
$$
After taking fourth roots and allowing the group count for
recorded locations and their words, §§5–7 of the four-piece
argument give
$$
 \limsup\frac{\log s}{\log m}
 \le\frac{V+4\beta(H_2^*(d)+d(11+D/4))}{3\alpha}.
$$
The bounded unit length 11 replaces eight in the frequency-span
estimate there and changes only its implied constant.

## 4. Checking the integrals

In the variable $x=2^t$ the step is multiplication by $9/8$,
dividing by $3/2$ if necessary. Pull back $1,R/4,4/3$ by up to
$4J$ steps. The checker sorts the resulting rational endpoints
in $[R/4,3/2]$ and evaluates the pattern at an interior point
of each interval. An interval from $x$ to $y$ has phase length
$\log(y/x)$. Exact rational comparisons suffice, and the logs
are bounded by the series used in the four-piece checker.

| $R$ | Patterns | $D$ below | Upper rate strictly below |
|---:|---:|---:|---:|
| 5 | 81 | 19 | 0.49466591 |
| 5.1 | 81 | 22 | 0.49959923 |

The last column uses the computed bounds before rounding $D$
to an integer. Multiplying by 2.02 and 2.001 respectively gives
strictly less than one. The period approximation follows from
the cycle product.

~~~bash
python3 experiments/cycle_energy_average.py
~~~
