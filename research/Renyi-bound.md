# A bound for counts with four dependent inputs

All entropies and divergences are in bits. Let $X=(X_1,X_2,X_3,X_4)$ have any finite joint law with total correlation
$$
 K=\sum_{i=1}^4 H(X_i)-H(X).
$$
Consider $V$ counts $C_t=\sum_{i=1}^4 f_{ti}(X_i)$, for arbitrary functions with values in $\{0,1\}$. Fixed signs are allowed because subtracting a bit amounts to complementing it and subtracting one. We prove
$$
 H(C_1,\ldots,C_V)\le hV+(4-h)K/\delta,\qquad
 \delta=0.0011,\qquad h=2.047+\frac{93}{7}\delta=\frac{144313}{70000}.
$$
There is no independence assumption across times. For $K\le60$ the second term is below $105731$ bits. Thus for $L\ge4\cdot10^6$ and $V\le0.37521(5.13 L+13)+1000$ the upper bound is below $4L-19000$. See [the exact checker](../experiments/renyi_bound.py) and [output](../experiments/renyi_bound_results.txt).

## 1. Independent bits of unequal biases

Put $\alpha=93/100$ and $H_\alpha(q)=\log_2(\sum_j q_j^\alpha)/(1-\alpha)$. For the count law $q$ of four independent Bernoulli bits we show
$$
 H_\alpha(q)\le H_\alpha(\operatorname{Bin}(4,1/2))<2.047.
$$
First take all biases strictly between 0 and 1. The count probabilities form a log-concave sequence. Indeed, on adding a bit, $f_j=u g_j+v g_{j-1}$, where $u,v\ge0$ and $g$ is the earlier count law, extended by zeros. In $f_j^2-f_{j-1}f_{j+1}$ the coefficients of $u^2,v^2$ are nonnegative by induction, and the coefficient of $uv$ is $g_jg_{j-1}-g_{j-2}g_{j+1}\ge0$ by decreasing successive ratios on the positive support. The initial one-bit law has this property.

Average any two biases with fixed sum. As their product increases toward its maximum, the derivative of $\sum_j q_j^\alpha$ with respect to the product is
$$
 \alpha\sum_{j=0}^2 g_j
   (q_j^{\alpha-1}-2q_{j+1}^{\alpha-1}+q_{j+2}^{\alpha-1}),
$$
where $g$ is the law of the two untouched bits. Indeed the three probabilities for the pair have derivatives $1,-2,1$. The derivative is nonnegative since $q_j^{\alpha-1}$ is log-convex and hence convex. This averaging inequality extends to endpoint biases by continuity. Among maximizing biases with fixed mean, take a maximizer of least squared distance to the mean. It must have all four biases equal.

For equal bias $p$ assume $1/2\le p<1$ by symmetry and continuity. Put $t=(p/(1-p))^\alpha$, $a=4^\alpha$, $b=6^\alpha$ and $P=1+at+bt^2+at^3+t^4$. Then $\sum_j q_j^\alpha=P/(1+t^{1/\alpha})^{4\alpha}$. Its derivative in $t$ is nonpositive exactly when
$$
 \frac{P'}{D}\le t^{7/93},\qquad D=4P-tP'=4+3at+2bt^2+at^3.
$$
For $t\ge1$ we have
$$
 \frac{P'}D-1
 =(t-1)\frac{(4-a)(t^2+t+1)+(3a-2b)t}{D}
 \le\frac{14}{93}\frac{t-1}{t+1}
 \le\frac7{93}\ln t\le t^{7/93}-1.
$$
The first inequality follows coefficient by coefficient after multiplication by $t+1$ and $D$. The second follows by differentiation from $t=1$. The checker encloses $a,b$ by rational powers and verifies these coefficient comparisons and $(2+2a+b)^{100000}<2^{386329}$. The last inequality is precisely the stated entropy test at $p=1/2$.

## 2. Dependent inputs and conditioning

At a node with the current conditional law of $X$, write $B_t=(f_{ti}(X_i))_{i=1}^4$. If its total correlation is at most $\delta$, the law $P$ of $C_t$ and the law $Q$ of the count of four independent bits with the same marginals satisfy $D_{\rm KL}(P\|Q)\le\delta$. This follows by grouping the outcomes of $B_t$ by count in the log-sum inequality. By nonnegativity of divergence from the law proportional to $Q^\alpha$,
$$
 H(P)\le H_\alpha(Q)+\frac{\alpha}{1-\alpha}D_{\rm KL}(P\|Q)\le h.
$$
The product law gives positive probability to all outcomes of positive joint probability.

If any $B_t$ has total correlation greater than $\delta$, condition on all four of its bits, choosing the first such $t$ in a fixed order. The average drop in the total correlation of $X$ is
$$
 \sum_i I(X_i;B_t)-H(B_t)
 \ \ge\ \sum_i H(f_{ti}(X_i))-H(B_t)>\delta,
$$
since $f_{ti}(X_i)$ is determined by both $X_i$ and $B_t$, and $B_t$ is determined by $X$. No chosen coordinate can be selected twice. The finite tree of conditionings thus has expected depth at most $K/\delta$ by summing the drops weighted by the probabilities of reaching the nodes.

The entropy of the leaf label is at most four times the expected depth, by the entropy chain rule on the tree. At depth $r$, the $r$ selected counts are fixed, and each of the other $V-r$ counts has entropy at most $h$ under the leaf law. Summing $4r+h(V-r)$ over the leaves with their probabilities proves the claimed inequality. If signs or any other side information are fixed by an earlier conditioning, this proof applies to each resulting law separately and is linear in its initial total correlation.
