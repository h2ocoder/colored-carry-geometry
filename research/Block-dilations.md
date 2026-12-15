# Dilating sum relations inside an ordinary height interval

Here is a restriction on a long single visit to a low interval. It permits unbounded heights outside the visit. See [Escape time](Escape-time.md) for a shorter deadline at larger heights and [Open stretches](Open-stretches.md) for a bound on all triple collisions. We use neither a cyclic closure hypothesis nor a bound on a later excursion.

Consider $T$ distinct consecutive inputs $x_0,\ldots,x_{T-1}$ of the shortened positive integer map with
$$
                 m\le x_i\le4.26m,\qquad T\ge 2^{1024}.
$$
Here $m$ is any positive integer. Then
$$
             \boxed{\log_2 T\le .193884\log_2 m + 350.}
$$
The constants are deliberately conservative. A more intrinsic statement proved below is that there exist three disjoint pools of starts, each of size at least $T/2^{42}$, whose mixed sums $x_i+x_j+x_k$ with one member from each pool are all distinct. The mechanism is the arithmetic of a common annihilating polynomial forced by a collision, including its possible repeated roots.

The displayed bound is immediate if $T\le100(\log_2 m+100)$. We handle the mixed-sum assertion separately in this case.

## 1. Agreement of three sums becomes a recurrence

Write $b_t=x_t\bmod 2$, $S_t=\sum_{i<t}b_i$, $Y_t=2x_t+1$, $Q_t=3^{S_t}/2^t$, $v_t=\log_3(Y_t/(2m+1))$, $p=\log_3 2$, $\beta=1-p$. The identities
$$
 2Y_{t+1}=3^{b_t}Y_t+1,\qquad
 v_t=v_0+S_t-tp+\eta_t,\qquad
 0\le\eta_t\le T/(2m\ln3)
$$
hold, and $0\le v_t<1.31919$.

If $T\le 100(\log_2 m+100)$, take any three disjoint pools of the indicated size among the first $d=\lfloor T/500\rfloor$ starts. Expanding the affine recurrence gives
$$
 Y_j=Q_jY_0+\frac12\sum_{i=1}^j Q_j/Q_i,
 \qquad 0<Q_j/Q_i\le Y_j/Y_i\le4.26.
$$
After cancelling common slots, a nontrivial mixed-sum equality would give $\sum c_jY_j=0$ with at most six nonzero coefficients, each $\pm1$. But $|\sum c_jQ_j|\ge2^{-d}$ by clearing denominators at the largest occupied index and reducing modulo two. Since $Y_0 2^{-d}>13d$ from $m\ge2^{T/100-100}$, this is impossible. In the sequel suppose $T>100(\log_2 m+100)$.

First $m>T^{1.2}$. Indeed $m>T/5$ by distinctness. On length $J=\lceil\log_2 T\rceil$ windows the correction is below .001. Group starting heights into at most 2000 intervals of width .001. At each positive offset there are at most two possible partial odd counts, and for two to fit the phase from the lower endpoint of the starting interval must land in an arc of length .322. No three consecutive phases can all do so since their shortest covering arc has length $p>.63$. If $m\le T^{1.2}$ then each of the at most $2000\cdot2^{2J/3+2}$ words occurs at most $1+4.26m/2^J<6T^{.2}$ times because equal words constrain the initial difference to a multiple of $2^J$. Their product is smaller than $T-J$, a contradiction. Thus all $\eta_t<10^{-12}$.

Let $d=\lfloor T/500\rfloor$ and let $I$ contain all $0\le j<d$ with $v_j\in[.5,.500001]$. For $a=.5-v_0-10^{-12}$ we have
$$
                 0\le \log_3 Q_j-a\le .000002\qquad (j\in I).
$$
We will use $|I|\ge T/2^{31}$.

Here are also the residue class facts needed later. The reduced fraction $A/B=3473229337418774934657366/5504938256213345873657899$ satisfies $|p-A/B|<1/B^2$. For $q\le10^9$ and a residue class modulo $q$ the indices $0\le j<d$ in that class sample the phases $\{v_j\}$ on the grid progression with increment $-q A/B$, to accuracy $1/B+10^{-12}$. Restart each grid at the exact angle $v_0-jp$ of its first index $j$ before the drift. Each complete grid has $B/\gcd(q,B)$ points. Enlarging or shrinking the interval by that accuracy, allowing two grid endpoint errors and discarding the final incomplete grid costs less than $10^{-9}$ in relative frequency. Indeed this is bounded by $2/B+2\cdot10^{-12}+2q/B+B/\lfloor d/q\rfloor$. Around phase .5 the fractional part equals $v_j$ itself. In particular the size claim follows at $q=1$. If $q>1000$ each class contains less than $.01|I|$ indices of $I$. Beyond $10^9$ use $1+d/q$ directly.

Consider a relation of equal sums among at most three distinct rows on each side, canceling all shared rows. Thus $c_j\in\{0,1,-1\}$, $\sum c_j=0$, $0<\sum |c_j|\le6$, $\sum c_jY_j=0$ with support in $I$. Write $E$ for the forward shift. We claim
$$
                   P(E)b_t=0,\qquad P(X)=\sum_j c_j X^j
                   \quad (0\le t\le T-d-4).                     \tag{1}
$$

For $r=1,7,13,19,25,31$ and times $0\le t\le T-31d-1$ use the frame
$$
 z_t=\{v_0+ra+.0001-tp\},\quad R_t=z_t-.0001,\quad
 v_{t+rj}=R_t+u_{j,t}+e_{j,t},\quad
 u_{j,t}=r(\log_3 Q_j-a)+\eta_{t+rj}.
$$
For $r=1$ the frame is also valid through $T-d-1$. Here $e_{j,t}$ is integral, since it equals $S_{t+rj}-rS_j$ plus an integer independent of $j$. We have $0\le u_{j,t}<.0001$, whence $e_{j,t}=0$ or 1, and it can equal 1 only at a variable time $z_t\le .320$. Such times cannot be consecutive. The normalized odd inputs $Z_{j,t}=3^{1-e_{j,t}}Y_{t+rj}$ satisfy
$$
 2Z_{j,t+1}=3^{k_t}Z_{j,t}+3-2e_{j,t+1},\qquad
 k_t=R_{t+1}-R_t+p\in\{0,1\},\qquad
 b_{t+rj}=k_t+e_{j,t+1}-e_{j,t}.
$$

For $r=1$ the initial digits vanish by the starting interval. Put $D_t=\sum c_j Z_{j,t}$, always even. Starting at zero, its first nonzero value would have magnitude at most three, hence equal two in magnitude. The next step has all digits zero and would give an odd difference. Therefore $D_t=\sum c_j e_{j,t}=0$ throughout the frame apart from the possible final time. This implies (1).

## 2. Six dilations and a common polynomial

For each displayed $r$, $P(E^r)b_t=0$ all the way through $t=T-rd-4$. Indeed, apply the dilation one prime factor $\ell\ge5$ at a time. If $P(E^s)b$ vanishes through $T-sd-4$, then $(P(E^s))^\ell b$ vanishes through $T-\ell sd-4$. Modulo $\ell$ this is $P(E^{s\ell})b$, and the latter is an integer in $[-3,3]$. This proves the claimed equality.

In each frame $\sum c_j e_{j,t}$ is consequently constant through $T-31d-4$, and zero because at least one of the first two times is forced. Now $D_t=\sum c_jZ_{j,t}$ evolves by multiplication by $3^{k_t}/2$. An integer surviving this evolution even for $\lceil\log_2 m\rceil+10$ steps must be zero, by divisibility and $|D_0|\le 18(8.52m+1)$. In particular every one of the six polynomials
$$
       F_{c,r}(X)=\sum c_j Q_j^r X^{rj}
$$
annihilates the same positive sequence $A_t=2^t3^{-S_t}Y_t$ through $t=T-31d-4$. Indeed $Q_j^r A_{t+rj}=2^t3^{rS_j-S_{t+rj}}Y_{t+rj}$ is a common positive factor times $Z_{j,t}$.

If no nontrivial relation exists we are done by splitting $I$. Otherwise take the monic gcd $G$ over all the relations and all six dilations. It annihilates $A_t$ at least through $t=T-62d-4$. To see the degree control independent of the number of relations, divide all the polynomials by $G$, calling the quotients $B_i$. Since their gcd is one, write 1 as a polynomial linear combination over the rationals. If $B_1$ is nonconstant, reduce every coefficient except the first modulo $B_1$, absorbing the quotients into the first. All coefficients now have degree at most $31d$, including the first by the identity. The constant case is immediate. Thus $G$ cannot be a monomial since $A_t>0$.

## 3. Common roots force pairings

For any nonzero complex root $\lambda$ of $G$ and every relation, put $w_j=Q_j\lambda^j$. Then
$$
              \sum_j c_j w_j(w_j^6)^k=0,\qquad 0\le k<6 .
$$
A Vandermonde matrix on the distinct values $w_j^6$ has full column rank. Consequently the sum of $c_jw_j$ in each group with common sixth power vanishes. Every occupied group has at least two members. For every pair in a group,
$$
      \frac{S_i-S_j}{i-j}=\log_3(2/|\lambda|)=s/q
$$
in lowest terms with $q>0$, so the members coincide modulo $q$. In particular $|s-qp|\le.000002$. The direct bounds $\|kp\|>.0009$ for $1\le k\le1000$ give $q>1000$. Also if $\lambda$ is repeated, differentiating each $F_{c,r}$ and multiplying by $\lambda/r$ yields the same Vandermonde equations with an extra factor $j$. A two-member group is then impossible by its two independent moment equations.

There are two easy situations.

* If any nonzero root is repeated, use its denominator $q$.
* If any two nonzero roots have different slopes, use their two denominators, even if those are equal.

For the chosen one or two moduli construct three pools in $I$ such that different pools have disjoint residue sets for each modulus. Indeed three independent uniform indices in $I$ have pairwise distinct residues for both with probability at least $.94$ by the union bound. For each chosen modulus independently color each residue uniformly in three colors. Put an index into pool $i$ if it has color $i$ for all chosen moduli. The expected product of pool sizes is at least $.94\,|I|^3/3^6$. Some coloring therefore has each size at least $|I|/2^{10}$.

Mixed triples with one member in each pool have distinct sums. If two distinct triples collide, cancel common positions. For any chosen root each remaining slot must pair internally, since the other slots have disjoint residues. This contradicts the repeated-root requirement in the first case, and would require the same pair to have two different slopes in the second case.

## 4. The remaining simple roots cannot occur

Suppose all nonzero roots of $G$ are simple with the same slope $s/q$. Set $\rho=3^s/2^q$. Fix any one relation. For each pair $i>j$ in its support with slope $s/q$ form the integer $k_{ij}=6(i-j)/q$. For any nonzero root $\lambda$ at least one of these pairs lies in a common group with $w_i^6=w_j^6$, so
$$
                     (\rho\lambda^q)^{k_{ij}}=1 .
$$
Write
$$
                     R(X)=\prod_{i,j}(1+X+\cdots+X^{k_{ij}-1}).
$$
This polynomial has nonnegative coefficients and $q\deg R\le90d$. If $u$ is the order of vanishing of $G$ at zero, simplicity gives
$$
                     G(X)\mid X^u(\rho X^q-1)R(\rho X^q) .
$$
Consequently a nonempty positive linear combination of the quantities $\rho A_{t+q}-A_t$ with $u\le t\le u+90d$ vanishes. All shifts fit in the range of the gcd identity since $u\le31d$.

These quantities, however, have a single strict sign. To see this, align just the two rows at offsets 0 and $q$. In the above frame replace $r\log_3Q_j$ by $0$ and $s-qp$, replace $rS_j$ by $0$ and $s$, and use the lower endpoint $\min(0,s-qp)$ in place of $ra$. The spread is at most $.000002$, so the same normalization applies. The sign in question is the sign of the difference of the normalized rows since their ratio is $3^{s+S_t-S_{t+q}}Y_{t+q}/Y_t$. Two odd normalized inputs differing by at least two can only tie, never cross, by the recurrence. A tie forces equal next level digits by reducing the normalized recurrence in §1 modulo four. Then the next normalized rows and the actual next inputs coincide, impossible by distinctness since $q>0$. The step used to exclude a last tie is available because $u+91d+1<T$. This contradiction proves the mixed-triple assertion.

## 5. The length bound

Choose one index uniformly and independently in each pool. The entropy of the triple in bits is at least $3(\log_2 T-42)$. The $r=1$ frame starts with $Z_{j,0}=3Y_j$. The sums of the three level digits at the next $J'=\lceil\log_2 m\rceil+10$ times determine the initial sum modulo $2^{J'}$ by the recurrence and oddness of the accumulated multiplier. The initial sum is positive and below $2^{J'}$. Thus the counts determine the sum and the triple.

At each variable time the count is the sum of three independent Bernoulli bits of arbitrary biases. Its entropy is at most that of $\operatorname{Bin}(3,1/2)$, below 1.812. Indeed, averaging two biases with fixed sum increases entropy, as follows by log-concavity of the count probabilities and the derivative with respect to the product of the two biases. More explicitly if the untouched bit has probabilities $g_0,g_1$, the entropy derivative in nats is $\sum_{j=0}^1 g_j\ln(f_{j+1}^2/(f_jf_{j+2}))\ge0$ for the current count probabilities $f$. Log-concavity follows by convolution with a Bernoulli law inductively, and endpoints follow by continuity. A maximizer with minimal sum of squared deviations from the mean has equal biases. For equal bias $p'$ the entropy equals $3H_2(p')-3p'(1-p')\log_2 3$, strictly concave and symmetric.

The identity $1_{[0,\{494\beta\})}(z)=\{494\beta\}+\{z-494\beta\}-z$ and $.320<\{494\beta\}<.321$ give at most $.321 J'+494$ variable times by telescoping. Therefore
$$
          3(\log_2 T-42)\le1.812(.321 J'+494),
$$
which proves the stated inequality.


A [standalone checker](../experiments/block_dilations.py) verifies the numerical comparisons by exact arithmetic. [Results](../experiments/block_dilations_results.txt).
