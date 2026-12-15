# A deadline for falling below the start or climbing above it

Use the shortened positive integer map $T(x)=x/2$ for even $x$, $(3x+1)/2$ for odd $x$. Let $m\ge2^{16384}$ be any integer. Every trajectory starting anywhere in $[m,4.499999m]$ leaves that interval in fewer than

$$
                      2^{50}m^{.18737}
$$

steps. For $m\ge 2^{2000000}$ this is below $m^{.1874}$. In particular, from $m$ itself there must be a strict drop or a rise past $4.499999m$ by that deadline. The argument allows repeats and assumes neither eventual closure nor the verification of small Collatz inputs. It uses the two-sided logarithmic estimate in [Period thinning, §5](Period-thinning.md#5-both-signs-of-the-logarithmic-gap).

This gives a test on a single open path. It leaves the upper exit possible. There is no conclusion here about the subsequent return time. [Exact comparisons](../experiments/escape_time.py) · [Output](../experiments/escape_time_results.txt). This is a paper proof.

## 1. A finite test interval

Put $L=\log_2 m$, $N=\lfloor2^{50}m^{.18737}\rfloor$, $p=\log_3 2$ and $\beta=1-p$. The numerical choices ensure
$$
 49+.18737L\le\log_2 N\le50+.18737L,\qquad N^{5.13}/m<2^{-350}.
$$

For every $1\le k\le N$ and integer $a$,
$$
                    |kp-a|>\tfrac12 N^{-4.13}.                      \tag{1}
$$
For $k\ge2^{1000000}$ this follows by dividing the two-sided bound by $\ln 3<2$. For $2^{4096}\le k<2^{1000000}$ use [the rational certificate](Entropy-bridge.md) with $k$ in place of the denominator. Its reduced approximation $x/y$ has $4k\le y<k^{3/2}$ and error below $2/y^2$. Thus $|kp-a|\ge1/y-2k/y^2\ge 1/(2y)$ regardless of the sign. For $k<2^{4096}$ use the first row with $y$ of bit length 6025 and again $y>4k$. Here $N^{4.13}>2^{6025}$.

Suppose all inputs $x_j$, $0\le j<N$, stay in the interval. They are automatically distinct. A repeat would give a closed segment of length $k\le N$ with odd count $a$ and $0<kp-a<k/(3m\ln 3)$ by the product identity, contradicting (1).

Use the notation from [Dilated sums, §§1–2](Dilated-sums.md). In particular
$$
 v_j=\log_3\frac{2x_j+1}{2m+1}=\xi_j+\rho_j,\qquad
 \xi_j=v_0+S_j-jp,\qquad 0\le\rho_j\le N/(2m\ln3),
$$
where $S_j$ counts odd inputs before $j$. Equation (1) separates every two different $\xi_j$ by more than $\frac12N^{-4.13}$.

## 2. Use four separate intervals of starting heights

Take $b=.5$ and $w=2^{-35}$. For each $i=0,1,2,3$ form a pool of indices $0\le j\le\lfloor N/128\rfloor$ with
$$
                         b+2iw\le v_j<b+(2i+1)w.
$$
Each pool has at least $N/2^{45}$ members. Indeed use the [checked rational grid](Block-dilations.md) for $p$ with denominator $B=5504938256213345873657899$ and error below $1/B^2$. On a complete block of $B$ indices restart the grid at the true phase $\{\xi_j\}$ of the first index. The phases $\{v_j\}$ are within $1/B+N/(2m\ln3)$ of this translated grid. Near $.5$ no upper level is possible because $v_j<1+\beta$. Shrinking each interval at both ends by the error and allowing for grid endpoints gives at least $Bw/2$ indices per complete block. Complete blocks cover more than half the indices under consideration.

All four pools together fit in the frame $[b,b+2^{-30})$ from [Dilated sums](Dilated-sums.md), using $b$ for the lower endpoint and $N$ for the length. The initial levels are zero. Define $w_j=3^{\xi_j-b}$. The derivative of $3^x$ here is above $1/2$. Thus $w_j$ from different pools have separation at least $2^{-37}$, and any two distinct $w_j$ have separation above $N^{-4.13}/4$.

## 3. The four sums identify all four inputs

Choose one member from each pool. Suppose two choices have equal sums of initial $Z_j=3(2x_j+1)$. Apply the four-term argument of [Dilated sums, §§3–5](Dilated-sums.md) with $\ell=\lceil L\rceil+9$. The transfer through (4) and the polynomial estimate use only the frame width, the length of the stretch, $N/m<2^{-100}$, and $\ell+10<N/8$. The reduced cycle denominator plays no role in these steps. Thus for every $w_i$ in the first tuple the four values $w'_j$ in the second obey
$$
                      \prod_{j=1}^4 |w_i-w'_j|\le800N/m .
$$

Three factors are at least $2^{-37}$ because their pools differ. The factor from the same pool is therefore at most $800\cdot 2^{111}N/m<N^{-4.13}/4$. By (1) it comes from the identical index. This proves injectivity for the entire Cartesian product of the pools. Separating the four pools avoids taking a fourth root of the error.

## 4. The digit counts are too short

Select independently and uniformly in the four pools. By injectivity the initial sum has Shannon entropy at least $4(\log_2 N-45)$ bits. The vector of the four-row digit counts at offsets 1 through $\ell$ determines this sum by the odd-multiplier congruence in [Dilated sums, §2](Dilated-sums.md). At most $.36908\ell+1$ offsets are variable.

At a variable offset the count is the sum of four independent bits, possibly of different biases. Its entropy is at most that of $\operatorname{Bin}(4,1/2)$, below $2.03064$ bits. For completeness, average two biases with fixed sum, increasing their product. If $g$ is the law of the other two bits' sum and $f$ the total count law, the derivative of entropy in nats with respect to this product is
$$
      \sum_{j=0}^2 g_j\ln\frac{f_{j+1}^2}{f_j f_{j+2}}\ge0 .
$$
This follows by differentiating the pair probabilities, with derivatives $1,-2,1$, and using [log-concavity of the count law](Renyi-bound.md). Work first in the interior and use continuity at endpoints. A maximizer with least variance among the four biases must therefore have them equal. For equal biases the elementary derivative argument in [Ordered sums, §5](Ordered-sums.md) gives the maximum at $1/2$.

By subadditivity this would imply
$$
 4(.18737L+4)\le4(\log_2 N-45)
             \le 2.03064\big(.36908(L+10)+1\big).
$$
The left side already exceeds the right at $L=16384$ and has larger slope. Hence some input with index below $N$ lies outside the interval, proving the deadline.

The same proof gives an asymptotic bound $m^{H(\operatorname{Bin}(4,1/2))\log_3(R/3)/4+o(1)}$ for any fixed $3<R<4.5$. Indeed take any slightly larger positive exponent below $1/5.13$ for the test length, shrink the fixed padding and the four intervals as necessary, and limit the counted variable offsets to phases in $[0,W]$ with $\log_3(R/3)<W<\beta$ sufficiently close to the lower endpoint. The weighted-pair transfer may still group the full interval $[0,\beta)$, since unused digits are zero. Uniform rotation counting as in [Open stretches, §1](Open-stretches.md) gives at most $(W+o(1))\ell$ contributing offsets. The polynomial conditioning estimates remain valid when the starting intervals shrink. This extension uses no uniformity as $R$ approaches either endpoint.

