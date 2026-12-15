# How often do transfers occur from high powers?

[Transfer theorem and notation](Pure-power-transfers.md) · [The binary calculation](Prime-power-bits.md)

Fix any **odd integer base** $p>1$, in particular any odd prime.
Use the shortened map $T$ with odd $a\ge3$, $b=\pm1$.
Write $K=\lfloor\log_2 m\rfloor$ and observe the first $K$
inputs starting at $p^m$. A limit in density here means that for
each fixed tolerance the fraction of exponents $1\le m\le X$
outside that tolerance tends to zero as $X\to\infty$.

**Theorem.** For any fixed odd $M$ coprime to $a$, any residue
$r\bmod M$ and any fixed binary word $w$ of length $l$, the fraction
of positions in this window with input congruent to $r$ and the
next $l$ decisions equal to $w$ tends in density to

$$
\boxed{\frac{1}{M\,2^l}.}
$$

The word starts at the position being counted. Omitting positions
where the word exceeds the window changes the fraction by $O(l/K)$.
The result even holds if $p$ divides $M$. It also holds for starts
$A p^m$ for any fixed positive odd $A$, so one may vary a common
exponent on a product of many prime powers.

### Consequences at odd states

About half the inputs are odd. Count only those inputs and let
$U$ denote the odd map. Fix positive halving counts
$e_0,\ldots,e_{s-1}$ with sum $E$. Among odd inputs the frequency
of this list tends in density to $2^{-E}$, since its binary word
includes a final 1 at the next odd state.

Conditional on these counts, the initial residue is asymptotically
uniform modulo $M$. Every later slot is an invertible affine
function of that residue. Thus, for distinct odd primes $q_i$
coprime to $a$ and nonnegative fixed $k_i$, the limiting frequency
of $v_{q_i}(x_i)=k_i$ in designated slots is

$$
\prod_i \frac{q_i-1}{q_i^{k_i+1}}.
$$

Use modulus $\prod_i q_i^{k_i+1}$ and the Chinese remainder theorem.
The same frequency holds without conditioning on the counts.
Truncate to finitely many lists whose probabilities sum to at
least $1-\epsilon$, then let $\epsilon$ tend to zero.
For divisibility by $q_i^{k_i}$ replace each factor by $q_i^{-k_i}$.
Repeated observations of the same prime require compatibility
and need not be independent.

In particular, among occurrences of $r\mid x$ for a fixed odd
prime $r\nmid a$, the limiting rate of $P(r)\mid U(x)$ is
$1/P(r)$ if $P(r)\nmid a$. This conclusion concerns positions
in a growing window of a family of pure powers. It says nothing
about sampling one infinite trajectory for infinite time.
The first position can behave quite differently, as in the exact
congruence $m\equiv388\pmod{630}$ for the first two links from 11.

## Proof

**Reduce to independent binary decisions with bounded loss.**
Fix a dyadic block $2^K\le m<2^{K+1}$. As in the
[transfer proof](Pure-power-transfers.md#2-any-finite-chain-from-any-odd-prime-power-after-a-prefix),
choose fixed even $L$ such that $p^{m+L}\equiv p^m\bmod M$
for all sufficiently large $m$ (absorb the prime powers sharing
a divisor with $p$ by taking $m$ large). Write $D=v_2(p^L-1)$.
On each class of $m$ modulo $L$, the first $D$ parities and the
residue modulo $M$ at time $D$ are fixed. For $K>D$ the next
$K-D$ parities run bijectively through binary words over one
period of $2^{K-D}$ consecutive exponents in that progression.
This follows by successive squaring and the parity correspondence.

Within the dyadic block each such word therefore occurs at most
$1+\lceil 2^D/L\rceil$ times in each progression. Any event of
probability $o(1)$ for uniform binary words of length $K-D$ thus
occurs for an $o(1)$ fraction of exponents in the block. All
constants may depend on the fixed base and modulus. This argument
does not require the words to be exactly uniform in the block.

**The residue process under independent fair bits.**
At a zero apply $x\mapsto x/2$ and at a one apply
$x\mapsto(ax+b)/2$, modulo $M$. Each is a permutation, so the
uniform distribution is stationary. Every pair of residues can
be linked in at most $2(M-1)$ bits by the steering proof.
There is a zero-bit loop at residue zero. By going via zero and
padding there, every pair can be linked in exactly $B=4M$ bits.
Every entry of the $B$-step transition matrix therefore exceeds
or equals $2^{-B}$.

Consequently each block of $B$ bits mixes in a uniform component
of weight $M2^{-B}$, independently of the initial residue.
Formally subtract that weight times the matrix with all rows
uniform and divide the remainder by $1-M2^{-B}$. The result
is again doubly stochastic. Hence the distance from uniform
after $t$ bits is at most $(1-M2^{-B})^{\lfloor t/B\rfloor}$
in total variation.

The conditional probability of the future word given the current
residue is exactly $2^{-l}$. The expected joint count in $n$ positions
is $n/(M2^l)+O(1)$. Indicators separated by $t\ge l$ have covariance
bounded in absolute value by twice the displayed mixing bound at
$t-l$, by conditioning after the first word. The sum of these bounds
over lags is finite and shorter lags contribute only $O(n)$ to the
variance. Chebyshev's inequality proves convergence in probability.
The preceding counting argument transfers this result to exponents.
Summing the dyadic blocks proves convergence in density, since a
partial last block has at most the exceptional count of its full block.

## A size consequence for $3x+1$

Writing $S$ for the odd input count, the affine formula gives

$$
T^K(p^m)=2^{-K}(3^S p^m+C),\qquad 0\le C<3^K.
$$

Indeed $C$ starts at zero, stays put on even inputs, and becomes
$3C+2^i$ at an odd input in position $i$. Induction gives
$C\le3^K-2^K$. Since $S/K$ tends in density to $1/2$, we have

$$
\frac{\log(T^K(p^m)/p^m)}{\log m}
\ \longrightarrow\ -\left(1-\tfrac12\log_2 3\right)
\approx -0.207519
$$

in density. In particular, almost every exponent gives a drop
below its initial value by this time.

## A bound uniform in all the other prime powers

Take an arbitrary odd $A$, any odd base $p>1$, and put $d=v_2(p^2-1)$.
Fix an integer $K\ge1$. In **any interval of $2^K$ consecutive exponents
$m\ge K$** the number for which $A p^m$ has not fallen below its
starting value by time $K$ is at most

$$
\boxed{\min\{2^K,\ 2^{d-1} 2^{K H(t)}\}},
\qquad t=1/\log_2 3,
\qquad H(t)=-t\log_2t-(1-t)\log_2(1-t).
$$

Indeed $C<3^K\le A p^m$, so failure to drop requires $3^S>2^K$.
Among all words of length $K$, at most $2^{K H(t)}$ have $S\ge tK$.
Under independent bits of bias $t>1/2$ each such word has probability
at least $2^{-K H(t)}$. For $K\ge d$, the order of $p$ modulo $2^K$
is $2^{K-d+1}$ by successive squaring. Here $p$ is not 1 modulo
$2^d$ because $v_2(p-1)<d$. Since $A$ is odd, each start residue
and hence each word has multiplicity at most $2^{d-1}$. For $K<d$
the trivial bound suffices.

This gives a dimension-independent version. For any finite collection
of distinct odd primes, allow their exponents independently to range over
intervals of $2^K$ consecutive integers, all at least $K$. Then the
fraction of products that fail to drop within $K$ steps is at most

$$
\min\left(1,\ 2^{\min_i v_2(p_i^2-1)-1-K(1-H(t))}\right).
$$

Fix every exponent except one attaining the minimum, apply the bound,
then sum over the fixed choices. The same argument allows arbitrary
additional fixed odd factors. This is uniform in the number of prime
factors. The dependence on the best available $v_2(p_i^2-1)$ matters
if the primes vary with $K$.

For fixed $p$ apply the one-dimensional bound on each dyadic block
and sum the geometric series. This gives

$$
\#\{m\le X:T^j(Ap^m)\ge Ap^m\text{ for all }1\le j\le
\lfloor\log_2m\rfloor\}
=O_p(X^{H(t)}),\qquad H(t)\approx0.949956.
$$

This allows an infinite exceptional set. It gives no convergence claim.
For the even prime 2 a positive power already drops on the first
division, and initial powers of 2 can be stripped from a mixed input.
