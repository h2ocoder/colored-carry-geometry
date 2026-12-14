# A contracting height operator and the union of all future targets

14 December 2026. Paper proof for the shortened Collatz map, using the common return image in [Height and return images](Height-and-return-images.md). The finite contraction inequality has a [Lean proof](../lean/ColoredCarry/HeightOperator.lean). The asymptotic application and numerical enclosures are outside Lean.

**Later refinement.** The [paired-window argument](Paired-windows.md) improves the common late image to $O(H^{\alpha-10^{-8}})$ after $O(\log H)$ visits. It uses a separate external Diophantine theorem. The results below are the earlier estimates.

## 1. What information to retain

For $1\le X\le H$, $q=3^h$, $h\ge0$, let $U_{q,c}(X,H)$ count the **distinct** positive integers at most $H$ ever visited by **any** start $1\le n\le X$ with $n\equiv c\bmod q$. Include time zero. Do not restrict the intermediate values. The case $q=1$ pools every seed through $X$.

The [earlier averaging operator](Residue-operators-and-visits.md) forgets input residues on uniform lifts. The operator here takes a maximum over histories reaching one ternary address. A number with many incoming histories contributes only once. The real variable retained is the possible height relative to $X$. At first we omit the additive carry from this real height, keeping its full effect on congruences. Section 3 bounds the resulting integer error.

Use normalized Haar measure $\mu$ on $\mathbb Z_3$, so that a class modulo $3^m$ has mass $3^{-m}$. Put $g(y)=1_{y\equiv c\bmod q}$ and define
$$
 (\mathcal B_g f)(y)=\max\left\{g(y),\ \frac{f(2y)}2,\
 \frac32 f\left(\frac{2y-1}{3}\right)\ \text{if }y\equiv2\bmod3\right\}.
$$
Omit the third entry outside its domain. Set $f_0=g$, $f_{t+1}=\mathcal B_g f_t$. They increase pointwise and depend only on $y\bmod q3^t$ at stage $t$. Write $f_\infty$ for the limit.

## 2. A sharp contraction with a specific choice of distance

For $1\le p\le2$ and nonnegative $L^p$ functions, use
$$
 d_p(u,v)=\int |u^p-v^p|\,d\mu.
$$
It is the ordinary $L^1$ distance in power coordinates, a complete metric modulo almost everywhere equality. With a **common** baseline $g$ we have
$$
 d_p(\mathcal B_g u,\mathcal B_g v)\le
 \gamma_p d_p(u,v),\qquad \gamma_p=2^{-p}(1+3^{p-1}).
$$
Indeed powers commute with the maximum. Its difference is bounded by the sum of the two branch differences. Doubling preserves Haar measure. The map $z\mapsto(3z+1)/2$ sends the whole space onto the permitted third, scaling measure by $1/3$. This proves the inequality. It is sharp for the indicated baselines. Take $u$ and $v$ equal to 6 and 4 respectively on $0\bmod3$, both 1 elsewhere. The perturbation enters the even branch on $0\bmod3$ and the odd branch on $5\bmod9$. On each it strictly dominates the other entries, with no overlap. Thus equality holds. In particular the input and output distances can agree at $p=1$ or $2$.

Strict convexity gives $\gamma_p<1$ for $1<p<2$. We use
$$
 p=3/2,\qquad \gamma=\frac{1+\sqrt3}{2\sqrt2},\qquad
 \delta=\gamma^{2/3}<2^{-1/32}.
$$
Indeed $\gamma^2=(2+\sqrt3)/4<14/15$ and $(14/15)^{32}<1/8$. At finite precision, order the three lifts by $2y=3i+j+1\bmod 3^{m+1}$, $j=0,1,2$. Only $j=0$ uses the odd lookup $i$. The even lookup is each old address three times, in a permuted order. The Lean module proves the sum bound for every such permutation, and a rational upper factor $29/30$ after normalization when $8a^2=1$, $8b^2=27$ for the two nonnegative branch weights $a,b$. The residue indexing, power transformation, sharp constant and limit argument are on paper.

The limit is the unique fixed point in this metric. To see the size of its tail let $v_t=\mathcal B_0^t g$ use only words of length exactly $t$. Then $f_l=\max_{0\le t\le l} v_t$, and
$$
 \int v_t\,d\mu\le \left(\int v_t^{3/2}\,d\mu\right)^{2/3}
 \le q^{-2/3}\delta^t .
$$
In particular $f_\infty^{3/2}\le\sum_t v_t^{3/2}$ is integrable, and the contribution after $l$ to the first moment is $O(q^{-2/3}\delta^l)$. No distributional assumption on integer parity has been used. The contraction compares successive computations with the same seed constraint. Changing the baseline can change the limit.

## 3. The all-time theorem

Define $F_{q,c}(r)=\int\min(r,f_\infty)\,d\mu$ for $r\ge1$, including $r=\infty$ by monotone convergence. It is increasing in the weak sense, bounded and concave. Use
$$
 \alpha=H_2(\log_3 2),\quad J=\lceil\log_2 H\rceil\ge2,\quad
 B_J=2^{\alpha J}J^{-3/2},\quad A=Xq^{-2/3}.
$$

**Theorem.** Uniformly in $q,c,X,H$,
$$
 U_{q,c}(X,H)=X F_{q,c}(H/X)+
 O\left(B_J+(1+A)^{32/33}\log^2(2X)\right). \tag{1}
$$
In particular
$$
 U_{q,c}(X,H)\ll X(1+\log q)/q + B_J. \tag{2}
$$
For $q=1$, the union for **every** start up to $X=o(H)$ has zero relative density in the box as $H\to\infty$. For $B_J=o(X)$ and $X=o(H)$ its size divided by $X$ tends to $F_{1,0}(\infty)$. For $X/H\to\theta\in(0,1]$ its relative density tends to $\theta F_{1,0}(1/\theta)$.

**Step 1. Exact integer membership at a given word.** For a word $w$ of length $t$ with $s$ odd steps at positions $j_1<\cdots<j_s$ counted from zero, let
$$
 C_w=\sum_{i=1}^s 3^{s-i}2^{j_i},\qquad M_w=3^s/2^t.
$$
The possible endpoints form precisely the progression in the interval
$$
 2^t y\equiv C_w+3^s c\pmod{q3^s},\qquad
 C_w/2^t<y\le M_w X+C_w/2^t. \tag{3}
$$
Indeed $x=(2^t y-C_w)/3^s$ must be an integer of the specified class in $[1,X]$. Conversely the inverse satisfies the required parity word. Successively reducing $3^s x+C_w=2^t y$ modulo 2 forces the first bit, and substituting the first iterate and dividing by 2 restores the identity for the suffix. The empty word is allowed.

The recursion in §1 is exactly the maximum of the $M_w$ for compatible progressions of length at most $l$, with zero on empty fibers. Strip the final bit, testing the even predecessor $2y$ or the odd predecessor $(2y-1)/3$ in the corresponding 3-adic cylinder. This keeps the additive offsets in (3) exactly.

**Step 2. Rounding the union.** Replace the interval of (3) by $(0,M_w X]$, optionally clipping both at $H$. Since $0\le C_w<2^t3^s$, shifting changes at most two members of that progression. For the new intervals group words on the same cylinder, keeping the greatest height. Two ternary cylinders are disjoint or nested. A cylinder of height $b$ contributes only above the greatest height $a$ of its proper ancestors, taking zero if absent. After clipping heights at $H/X$, count its progression in $(Xa,Xb]$ if $b>a$. The discrepancy from $X(b-a)$ times the cylinder measure is at most one. These layers are disjoint and cover the union. Thus the union through time $l$ has size
$$
 X\int\min(H/X,f_l)\,d\mu+O(2^l).
$$
This error is independent of $q$ and avoids summing one rounding error for every fine residue. Likewise at time exactly $l$, **without clipping**, there are at most $O(A\delta^l+2^l)$ distinct states by the bound for $v_l$.

**Step 3. No omitted late return.** Take $l=\lfloor(32/33)\log_2\max(1,A)\rfloor$. Then $A\delta^l+2^l\ll(1+A)^{32/33}$. For each of the states at time $l$, count at most its first $K=2J\lceil\log_{5/4}(J+1)\rceil$ subsequent visits in $[1,H]$. All further targets, even after long excursions, are in the **same** $D_H(K)$, of size $O(B_J)$ by [Theorem 1](Height-and-return-images.md). Consequently extending to all times costs $O(K(1+A)^{32/33}+B_J)$. For $X\le\sqrt H$ the first term is absorbed by $B_J$. Otherwise $K\ll\log^2(2X)$. The integral tail from §2 gives (1).

**Step 4. Dependence on the starting class.** At each time $t$, $\int v_t\le1/q$ by the $p=1$ inequality. Sum this for $O(1+\log q)$ steps and use the geometric tail from §2 thereafter, choosing the cutoff so $\delta^t\le q^{-1/3}$. Thus $F_{q,c}(\infty)\ll(1+\log q)/q$. If $q\le X^{1/16}$ the second error term in (1) is $O(X/q)$ since $X^{-1/33}q^{35/99}\log^2(2X)$ is bounded. Otherwise it is $O(B_J)$ since $(1-1/24)32/33=92/99<\alpha$. For the last strict comparison use $\rho=\log_3 2<7/11$ and $H_2(7/11)>92/99$, checked by $11^{99}>2^{92}7^{63}4^{36}$. This proves (2).

## 4. Is the logarithm an artifact?

It is necessary for most classes. Put $m=\lfloor h/4\rfloor$. Except for at most $2\cdot24^m=o(3^h)$ starting residues $c\bmod q$, all words of lengths 0 through $m$ have distinct target residues modulo $q$.

To compare two words, clear denominators to $2^m$. For distinct slopes the coefficient of $c$ is a nonzero integer of absolute value at most $6^m$. A linear congruence therefore has at most $6^m$ solutions modulo $q$. For equal slopes the lengths and odd counts agree. The carries are distinct since the first odd position is the 2-adic valuation of the carry, and its term can be removed recursively with the odd count known. The scaled carries are less than $6^m\le q$, so no coincidence occurs. There are fewer than $2\cdot4^m$ unordered pairs. This proves the exceptional-set estimate.

For the other classes the cylinders are disjoint even before using the extra digits in (3). At each time at least half the words have $s\le t/2$, so $M_w\le1$, and each contributes $M_w/(q3^s)=1/(q2^t)$ to every capped profile with $r\ge1$. Thus $F_{q,c}(r)\ge(m+1)/(2q)$. The order in (2) is sharp for these classes when $B_J=o(X(1+\log q)/q)$ and $X\to\infty$. The second error in (1) is also little-oh on that scale by the strict exponent gaps above. A uniform $O(X/q+B_J)$ bound fails, for example along $X=H=q^{40}$ and nonexceptional classes.

The remaining error $B_J$ can hide an entire exceptional orbit when the number of admissible seeds is small. Taking $q\ge X$ can isolate a seed, but (1) then gives no bounded total as $H$ increases. A bound uniform in $H$ for each fixed seed would already preclude divergence. No primitive cycle exclusion follows.

## 5. Exact checks and enclosures

Run from the repository root with assertions enabled.

~~~sh
python3 experiments/pooled_targets.py > /tmp/pooled.json
diff -u experiments/pooled_targets_results.json /tmp/pooled.json
node experiments/check_visit_explorer.cjs
~~~

The [record](../experiments/pooled_targets_results.json) includes 121 exact-time image comparisons and 280 restricted operator checks. For $q=6561$ exactly 15 starting classes have a collision among the seven words through time two. For $H=10^6$ the all-time unions for $X=1000,10000,100000,500000$ have sizes $1625,15828,153762,650491$, respectively. The [offline explorer](../experiments/visit_explorer.html) uses the return graph to compute these pooled counts for a chosen starting class. Its Node check compares the script with raw traces for 28 restricted pools, five singleton pools and seven unrestricted pools, and tests 120000 individual classifications. The Python forward computation caches actual states including excursions. It stops with an error on a path exceeding its guard before meeting the explored graph.

For $q=1$ the following are **intervals**, in millionths, for the limiting profile. They do not estimate a rate of convergence for the observed finite boxes.

| $r$ | Lower | Upper |
|---|---:|---:|
| $3/2$ | 1206664 | 1228803 |
| $2$ | 1298438 | 1333249 |
| $10$ | 1519054 | 1582441 |
| $\infty$ | 1554528 | 1627803 |

The program integrates through length 24 using the disjoint layers of §3. It compares sparse and full calculations through length 8. It discards words with any nonempty prefix of multiplier at most one. Deleting that prefix makes the slope at least as large and the suffix cylinder contains the old one because the start is unrestricted in $\mathbb Z_3$. For equal cylinders keep only the first occurrence, whose slope is maximal because $s$ is fixed. Dominance is preserved by appending identical suffixes. These pruning rules are specific to this computation.

Two independent upper bounds control the omitted mass.

* Since $f_t\ge1$, the operator gives $\int(f_\infty-f_{24})\le(2/3)\gamma d_{3/2}(f_{24},f_{23})/(1-\gamma)$. The program brackets powers with integer square roots and rounds $\gamma$ up to 0.965926. This costs up to 0.283525, too much for a precise estimate.
* Continue the retained frontier to time 1024 by counting words with strictly expanding prefixes, now ignoring further cylinder collisions. For each word the suffix after its first odd input already contributes at least $2M_w/3$ on the cylinder at the preceding stage. The additional integral is at most $2^{-t}/3$ and, for finite $r$, at most $(r-1)3^{-s}$. Beyond time 1024 a contributing word has $s>3t/5$. Weighting by $(3/2)^s$ bounds their fraction by $((5/4)(2/3)^{3/5})^t<(63/64)^t$. A geometric tail finishes the enclosure.

This is a deterministic extremal calculation. A contraction in the averaged height distance does not imply contraction along a particular integer orbit. Compare the parity-word literature and the probabilistic Syracuse operator discussed in the [residue note](Residue-operators-and-visits.md). No claim of literature priority.
