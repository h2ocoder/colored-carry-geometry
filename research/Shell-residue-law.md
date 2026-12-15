# What sparse shell crossings force modulo every fixed integer

Paper proof for the positive shortened Collatz map. The proof uses no visit exponent, irrationality measure, assumed orbit randomness, or fixed-seed hypothesis. [Exact finite checks](../experiments/shell_origami.py) are separate from the limiting argument. Novelty has not been established.

## Statement

Consider a sequence of segments with $n\to\infty$ pairwise distinct positive inputs $x_0,\ldots,x_{n-1}$. The seed may depend on $n$. The terminal state $x_n$ need not be distinct. Write
\[
 T(x)=(3^a x+a)/2,\quad a=x\bmod2,\quad p=\log_3 2,\quad
 \theta_i=\{\log_3 x_i\},\quad \ell_i=\lfloor\log_3 x_i\rfloor.
\]
Let $X=\#\{0\le i<n:\ell_{i+1}\ne\ell_i\}$. Assume $X=o(n)$.

* For **every fixed** $m$ coprime to $6$, the joint empirical law of $(\theta_i,x_i\bmod m)$ converges to Lebesgue measure times the uniform distribution. This includes composite $m$. The same assertion holds simultaneously for any finite collection of such moduli by using their least common multiple and respecting compatibility.
* For any fixed $a\ge0$, $b\ge1$, put $h=\lceil b/p\rceil$. Exactly $a+h$ classes modulo $2^a3^b$ carry positive limiting frequency. Each is assigned to one interval of the phase circle, and its frequency is the length of that interval. Each such class splits equally among the $m$ coprime residues. An explicit reconstruction is given below.
* In particular, a persistent bias modulo a fixed $m$ coprime to 6 forces positive crossing density along any subsequence with bias bounded away from zero. Section 4 gives a finite, computable bound.

The conclusion applies to hypothetical nonrepeating paths or families of primitive cycles satisfying the hypothesis. There is no claim that every path has sparse crossings, or that uniformity in one residue implies independence at multiple times.

## 1. The limiting map

Use $R\theta=\theta-p\bmod1$ and $B(\theta)=1_{[0,p)}(\theta)$. The shell rule of [Geometric-crossing-codes.md](Geometric-crossing-codes.md) gives $x_i\bmod2=B(\theta_i)$ except at precisely the $X$ crossings. Indeed $x_i<2\cdot3^{\ell_i}$ is exactly the test for the odd branch to preserve the shell, and the even branch preserves the complementary part. Also
\[
 \theta_{i+1}=R\theta_i+\delta_i\bmod1,\qquad
 0\le\delta_i\le 1/(3x_i\ln3),\qquad
 \sum_{i<n}\delta_i\le (1+\ln n)/(3\ln3).
\]
The last bound follows by sorting distinct positive integers.

Take a weak limit of a subsequence of the empirical distributions on the circle times $\mathbb Z/m$. Such subsequences exist by compactness. Its circle marginal is invariant under $R$, by telescoping any continuous test function and using the vanishing mean phase error. Since $p$ is irrational by unique factorization, this marginal is Lebesgue measure. Indeed each nonzero Fourier coefficient vanishes by invariance, and trigonometric polynomials approximate all continuous functions.

Modulo $m$, define the permutations $A_0(r)=r/2$ and $A_1(r)=(3r+1)/2$. The weak limit is invariant under
\[
 F(\theta,r)=(R\theta,A_{B(\theta)}(r)).
\]
For continuous tests, the substitution of this rule costs $o(1)$ on average by the phase bound and $X=o(n)$. The discontinuities at $0,p$ have zero limiting mass, so the compositions of the tests with $F$ pass to the weak limit. Equivalently, first remove arbitrarily short arcs at the discontinuities.

## 2. An adjacent swap forces uniformity

This argument proves uniqueness directly for this finite extension of rotation. It applies to any irrational $0<p<1$ here. Write the conditional probabilities of the residue over the phase as a vector $f(\theta)$. Formally each residue measure is dominated by the Lebesgue marginal, so its density is one component of $f$. Invariance gives
\[
 f(R\theta)=(A_{B(\theta)})_* f(\theta)\quad\text{a.e.}
\]
The subscript denotes the permutation action on a probability vector. If $u_m$ is uniform, $d(\theta)=\|f(\theta)-u_m\|_1$ is invariant under $R$. It is constant almost everywhere by the same Fourier argument.

For unbounded reduced denominators $q$, choose $c/q$ with $|p-c/q|<1/q^2$. These exist by applying the pigeonhole principle to $0,p,\ldots,Qp$ modulo one in $Q$ equal bins and reducing the resulting rational as $Q\to\infty$. Set $k=\lfloor q/2\rfloor$, $\eta=1/(4q)$. The $k+1$ points $\{jp\}$, $0\le j\le k$, are pairwise separated on the circle by at least $1/(2q)$, by comparison with the rational grid. These are precisely the potential boundaries of the length-$k$ coding
\[
 B(\theta),B(R\theta),\ldots,B(R^{k-1}\theta).
\]
Let $E$ be the union of the open arcs of length $\eta$ immediately left of the interior-index points $\{jp\}$, $1\le j<k$. Its measure tends to $1/8$. For every $\theta\in E$, going from $\theta$ to $\theta+\eta$ crosses exactly one boundary. The bits at positions $j-1,j$ switch from 01 to 10, or the reverse. All other bits agree.

Let $P_\theta$ denote the residue permutation after the $k$ steps. Since
\[
 A_0A_1(r)=(3r+1)/4,\qquad A_1A_0(r)=(3r+2)/4,
\]
the swap changes the output by a unit translation. The common suffix is affine with unit slope. The two products have equal unit slope, so $P_\theta^{-1}P_{\theta+\eta}$ is translation by a unit $v=v(\theta,q)$ modulo $m$. By iterating invariance and applying the triangle inequality,
\[
 \|f(\theta)-(\tau_v)_*f(\theta)\|_1\le
 \|f(\theta)-f(\theta+\eta)\|_1+
 \|f(R^k\theta)-f(R^k\theta+\eta)\|_1
\]
almost everywhere on $E$. The integral of the right side over $E$ is at most twice the full-circle translation difference in $L^1$, which tends to zero. This follows, for instance, by approximating each component in $L^1$ by continuous functions.

A unit $v$ generates the additive group, so averaging $f(\theta)$ over all powers of this translation gives $u_m$. Telescoping those powers yields $d(\theta)\le m\|f(\theta)-(\tau_v)_*f(\theta)\|_1$. Since $d$ is constant almost everywhere and $|E|\to1/8$, the constant is zero. The case $m=1$ is immediate. Every subsequential limit is therefore the same product distribution.

**Geometric context.** For a geometric model, glue $m$ unit squares labelled by $r$, with top-edge transition $A_0$ and left-edge transition $A_0^{-1}A_1$. The direction $(-p,1)$ gives exactly $F$ on the bottom edges away from vertices. The adjacent-swap computation implies transitivity because the permutation group contains a unit translation. This relates the statement to the classical Gutkin–Veech theorem on connected square-tiled translation surfaces, as stated in [Beck, Chen and Yang, Theorem E](https://doi.org/10.1007/s40879-023-00623-2). The proof above uses no surface theorem and handles empirical limits of imperfect paths directly.

## 3. Joint residue support at 2 and 3

For an ideal phase $\theta$ use bits $w_j=B(R^j\theta)$ at all integer times. For a block of length $s$ starting at $j$, their sum telescopes as
\[
 \lfloor\theta-jp\rfloor-\lfloor\theta-(j+s)p\rfloor,
\]
hence is either $\lfloor sp\rfloor$ or $\lceil sp\rceil$. In particular there are no two consecutive zeros since $2p>1$.

The next $a$ bits determine the current residue modulo $2^a$. Explicitly let a word $w$ of length $d$ have affine numerator $3^{s(w)}x+C(w)$ over $2^d$, where $s(w)$ counts ones. Starting with $C=0$, at position $i$ an odd bit replaces $C$ by $3C+2^i$ and an even bit leaves it unchanged. The input residue is $-3^{-s(w)}C(w)\bmod 2^a$ for $d=a$. Conversely that residue recovers these next $a$ bits by iterating and reducing the remaining power of two one step at a time.

The last $h$ bits have at least $b$ ones. The output residue modulo $3^b$ is therefore $2^{-h}C(w)\bmod 3^b$. Only the last $h-1$ bits are actually needed. They have $b-1$ or $b$ ones. In the first case the omitted bit is necessarily one, and in the second its contribution vanishes modulo $3^b$.

Conversely the resulting residue recovers all $h-1$ bits. For an ideal two-sided history the residue immediately after a one is 2 modulo 3. Immediately after a zero it is 1 modulo 3, since the preceding bit is a one. This statement also follows by taking any sufficiently long finite past, as the last $b$ odd steps erase dependence on the earlier input. Invert a zero by doubling the residue and a one by subtracting 1 from twice the residue and dividing by 3, dropping one power of 3 in the latter case. After $b$ odd bits have been decoded, all remaining positions among the $h-1$ bits must be zero because these $h-1$ positions contain at most $b$ ones.

The joint code is thus bijective with the words at positions $1-h,\ldots,a-1$. These consecutive $a+h-1$ bits have exactly $a+h$ phase intervals, with boundaries $\{jp\}$ for $1-h\le j\le a$. To see distinctness, rotate to the initial phase of this word. Its successive prefix sums are $-\lfloor\theta'-dp\rfloor$ for $d=1,\ldots,a+h-1$. Each jumps once at a distinct interior threshold and all jumps go in the same direction.

On the actual segments, any fixed block around an index agrees with its ideal code for a proportion $1-o(1)$ of indices. Indeed a window containing a crossing has zero limiting density, and the sum of the phase errors on any fixed-width moving window tends to zero in mean. One can discard arbitrarily short neighborhoods of the finitely many code boundaries using the Lebesgue phase law. End indices have vanishing proportion. Applying Section 2 to each phase interval gives the claimed joint frequencies. For $b=0$ the same argument gives the usual $a+1$ dyadic classes.

For example modulo 3 the limiting frequencies of 1 and 2 are $1-p$ and $p$. Every one of these classes has conditional frequency $1/5$ at each residue modulo 5. The single-time statement does not extend to independence of residues at consecutive times, since the map itself relates them.

## 4. An effective finite obstruction from residue bias

Let $D_m(k)$ be the maximum total variation distance from uniform for the $k$ **input** residues produced by following any ideal length-$k$ rotation word from any initial residue modulo $m$. Its value is a finite rational number. The proof of Sections 1–2 applied directly to these perfect rotation paths gives $D_m(k)\to0$ for fixed $m$. Otherwise maximizing paths along a subsequence would have an invariant limit with biased residues.

Define the following rational gap and integer threshold:
\[
 g_k=\min_{\substack{1\le d\le k\\ t\in\{\lfloor dp\rfloor,\lceil dp\rceil\}}}
 \frac{|2^d-3^t|}{\max(2^d,3^t)},\qquad
 H_k=1+\left\lfloor k/(3g_k)\right\rfloor.
\]
Then $|\ln(2^d/3^t)|\ge g_k$ for all integer $t$ and $1\le d\le k$, by the logarithm inequality and monotonicity away from $dp$. In a $k$-step block with no crossing and every input at least $H_k$, write $S_i$ for the local odd count before step $i$ and $r_i=ip-S_i$ for $0\le i\le k$. The common shell gives $|r_j-r_i|<1+k/(3H_k\ln3)$ from the phase identity before reduction modulo one. If this difference had magnitude at least 1 then $(j-i)p$ would be closer than $g_k/\ln3$ to an integer. This contradicts the gap. Thus $\max r_i-\min r_i<1$. Taking the intercept $\theta=\max r_i\in[0,1)$ gives $S_i=-\lfloor\theta-ip\rfloor$ at every index. The block has an exact ideal rotation code.

Divide any original segment into disjoint $k$-step blocks with a final remainder. At most $X$ blocks contain crossings. Every crossing-free block containing a low input $<H_k$ has all its inputs below $3H_k$, so distinctness bounds the total number of such inputs by $3H_k$. By convexity of total variation, writing $\nu_{n,m}$ for the observed residue frequencies,
\[
 \|\nu_{n,m}-u_m\|_{\rm TV}
 \le D_m(k)+\frac{kX+3H_k+k}{n}.
\]
No assumption on $X/n$ enters this finite inequality. The lower bound on $X$ becomes useful when the observed bias exceeds the explicit error.

To compute $D_m(k)$, take the $2k$-bit word starting at $\{kp\}$. Its $k+1$ consecutive windows start at all boundaries $\{jp\}$ for $0\le j\le k$. Right continuity gives every word exactly once. As the $m$ starting residues vary, the residues at each window start run over the full ring by bijectivity. Sliding counts thus suffice and use $O(mk)$ residue operations after the word is known. All floors $\lfloor dp\rfloor$ can be found by comparing integer powers of two and three.

| $k$ | $H_k$ | $D_5(k)$ | $D_7(k)$ | $D_{25}(k)$ | $D_{35}(k)$ |
|---:|---:|---:|---:|---:|---:|
| 64 | 1,585 | 57/320 | 43/112 | 699/1600 | 5/7 |
| 256 | 40,909 | 11/160 | 225/896 | 1921/6400 | 629/1792 |
| 1,024 | 334,079 | 61/2560 | 895/7168 | 2767/12800 | 1147/5120 |
| 4,096 | 31,276,852 | 207/20480 | 975/14336 | 8641/51200 | 3861/28672 |
| 16,384 | 125,107,407 | 117/20480 | 761/14336 | 15921/204800 | 14695/114688 |

For example a hypothetical sequence of distinct segments avoiding even one fixed residue modulo 5 has asymptotic lower crossing density at least $(1/5-11/160)/256=21/40960$. No argument here forces such avoidance.

## Checks and limitations

Run the linked Python script with assertions enabled. In addition to the table, the executed checks cover 5,984 phase atoms, 242,550 adjacent-swap and modulus pairs, and 188,336 actual lifted-state checks, with overlap. The lifting experiment varies initial representatives of one dyadic class. Its finite uniformity is a permutation fact and provides no evidence of randomness of individual paths. The limiting law uses the argument in Sections 1–3. Neither divergence nor nontrivial cycles are excluded. All moduli in the limit are fixed, and no Lean verification is claimed.

