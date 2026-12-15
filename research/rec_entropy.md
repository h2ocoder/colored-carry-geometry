# Entropy required near polynomial heights

Use the shortened positive integer map $2x_{i+1}=3^{b_i}x_i+b_i$ with $b_i=x_i\bmod 2$. Consider $N$ distinct consecutive inputs $x_0,\ldots,x_{N-1}$. The seed may depend on $N$. These hypotheses include a prefix of any hypothetical nonrepeating orbit and one turn of any primitive positive cycle. We write
$$
 p=\log_3 2,\qquad \tau=\log_2 3,\qquad
 V_A=\#\{i<N:x_i\le N^A\},\qquad \theta_i=\{\log_3 x_i\}.
$$
Entropy is in bits. The binary entropy function is $H_2$. Constants in asymptotic statements may depend on fixed parameters.

The main result is local. At nearly every polynomially low start, a logarithmic window must remain hard to predict even after fitting an arbitrary fixed-size machine and phase partition **to that window**. This also gives a restriction on heights one window later. The number of visits is not assumed positive in density. These are paper arguments with [finite checks](../experiments/rec_entropy.py).

## 1. A finite count

At a start $i$ read $J$ bits, using only $i+J\le N$. Partition the phase circle into $R$ arcs with distinct labels. A machine has $t$ states, a chosen initial state, and an arbitrary deterministic transition function of its current state, phase label and current bit. The context immediately before a bit is its state and phase label. For context $c$, let $n_{c,0},n_{c,1}$ be the observed counts and $n_c$ their sum. The fitted entropy in this window is
$$
 \widehat h=\frac1J\sum_{c:n_c>0}n_c H_2(n_{c,1}/n_c).
$$
One may choose the arc boundaries, state transitions and initial state separately at every start. For example, an odd residue modulo $M$ updates by $(3^b r+b)2^{-1}\bmod M$. This uses only the inverse of two. It works even for $3\mid M$. A finite string of past parity bits can be kept in the same machine.

Fix an interval of possible starting values of diameter strictly below $2^J$, and a floor $B\ge1$. Choose $1\le d\le J$ with either $d=1$ or $2^d J<3B$. Put
$$
 E=\min(J,R\lceil J/d\rceil),\qquad
 U=(R(J+1))^R \sum_{e=0}^E\binom Je(R-1)^e
$$
with the zero-th term equal to one. The number of starts in the interval admitting $\widehat h\le v$ is at most
$$
 JB+ U\,t^{2Rt+1}(J+1)^{2Rt}\,2^{Jv}. \tag{1}
$$

**Proof.** Equal $J$-bit words imply starting values congruent modulo $2^J$ by subtracting their affine maps. Thus the words under consideration are distinct. At most $JB$ windows encounter an input below $B$, by distinctness.

In every remaining window compare the phase to the rotation $\theta_i-jp$ modulo one. The true phase is obtained by adding a nonnegative correction at most $J/(3B\ln3)$, since the log increment at a step is
$$
 b_i-p+b_i\log_3(1+1/(3x_i)).
$$
Among any $d$ consecutive ideal phases the separation is at least $2^{-d}/\ln3$ when $d>1$. In fact, for $1\le k<d$ and the nearest integer $m$ to $kp$, the unequal integers $2^k,3^m$ have log difference at least $\ln(1+2^{-k})\ge 2^{-k-1}$. Thus within each $d$-block at most one ideal point can cross any given endpoint. The assertion is automatic for $d=1$. At most $E$ phase labels change. In circular order, the ideal points are a common rotation of a fixed set. Choosing slots for all cuts and a labeling gives at most $(R(J+1))^R$ ideal strings, including cuts on points with a consistent half-open convention. Hence at most $U$ actual strings are needed.

Fix a phase string, initial state, transition table and array of counts. Use fitted probability $n_{c,1}/n_c$ in each observed context, and $1/2$ at unused contexts. With this now fixed causal distribution, each word with these counts has probability $2^{-J\widehat h}$. Their total probability cannot exceed one by successive binary branching. The counts have at most $(J+1)^{2Rt}$ possibilities, and the table and initial state at most $t^{2Rt+1}$. This gives (1). The phase string is charged as separate information, so this argument makes no independence assumption.

## 2. Consequences on logarithmic windows

Fix $A>0$ and $0<\epsilon<1$. Set $J=\lceil A\log_2 N\rceil$, $B=N^{1-\epsilon}$. For large $N$ one can take $d=\min(J,\lfloor(1-\epsilon)\log_2 N/2\rfloor)$, giving $E=O_{A,\epsilon,R}(1)$. In $[1,N^A]$ the interval condition holds. It follows that
$$
 \#\{i<N:x_i\le N^A,\ \text{some fit has }\widehat h\le (1-\epsilon)/A\}
 \le O_{A,\epsilon,R,t}\big(N^{1-\epsilon}(\log N)^{O_{A,\epsilon,R,t}(1)}\big). \tag{2}
$$
One may count the last $J-1$ incomplete starts as exceptions. The floor charge is included. The bound can be vacuous when there are few low visits. For positive-density low visits it applies to a relative proportion tending to one of them.

**Height envelope.** With $R=t=1$, let $v_i$ be the fraction of odd steps in the window. At all but the exceptional starts in (2), including the floor exceptions,
$$
 H_2(v_i)>(1-\epsilon)/A,\qquad
 \log_N x_{i+J}=\log_N x_i + A(\tau v_i-1)+o(1). \tag{3}
$$
The second formula follows by summing log increments, since the total correction is at most $J/(3B)$ in natural logs. For $A\ge1$, writing $q=H_2^{-1}((1-\epsilon)/A)$ on $[0,1/2]$, the exponent change lies between $A(\tau q-1)$ and $A(\tau(1-q)-1)$ up to $o(1)$. More generally every fitted binary predictor using the allowed contexts must make at least $qJ$ mistakes on each such window, since the entropy is at most the binary entropy of the fraction of mistakes. This holds even for a predictor fitted after reading that window.

**Global error count.** If a single machine runs along the whole segment, each error is charged by at most $J$ windows. Sending $\epsilon$ to zero therefore gives
$$
 \#\text{ errors}\ \ge H_2^{-1}(1/A)V_A-o(N)\qquad(A\ge1).
$$
The machine and phase arcs may be chosen after seeing the segment, with fixed $R,t$. It is the count over the whole segment on the left, not just at low inputs.

## 3. A sharper crossing bound

Put $m_i=1_{\theta_i<p}$. Define $X$ as the number of changes of $\lfloor\log_3 x_i\rfloor$ in the $N$ steps. By integrality, the change is exactly $b_i-m_i$. An odd step crosses up precisely when $x_i\ge2\cdot3^{\lfloor\log_3 x_i\rfloor}$, and an even step crosses down below this threshold. Thus $X$ counts prediction errors for $m_i$. See also [Geometric crossing codes](Geometric-crossing-codes.md).

Let $0<c<1-p$ satisfy
$$
 F_p(c)=pH_2(c/(2p))+(1-p)H_2(c/(2(1-p)))<1/A .
$$
Then
$$
                         X\ge c V_A-o(N). \tag{4}
$$

**Proof.** Apply (2) with two arcs, one machine state and $\epsilon$ small enough that $(1-\epsilon)/A>F_p(c)$. In a good window the fraction $p'$ of low phases $\theta<p$ is $p+o(1)$ uniformly. Indeed ideal rotation points are uniformly distributed as $J$ grows, independently of their initial phase, since every nonconstant normalized Fourier sum is bounded by $2/(J|1-e^{2\pi\mathrm{i}kp}|)$ at fixed frequency $k\ne0$. Approximation of interval indicators from above and below by continuous functions gives the claim, and $O(1)$ labels change.

For the fractions $d,u$ of down and up crossings within that window,
$$
 \widehat h=p'H_2(d/p')+(1-p')H_2(u/(1-p')).
$$
The concave tangent bound at $(d,u)=(c/2,c/2)$ and $p'=p$ gives
$$
 w_-d+w_+u\ \ge\ (w_-+w_+)c/2-o(1),\quad
 w_-=\log_2((2p-c)/c)>w_+=\log_2((2(1-p)-c)/c)>0 .
$$
One may take the tangent at $p'$ first and use uniform convergence of its coefficients. Each weighted error contributes at most $J$ times across windows.

If $V_A=0$ there is nothing to prove. Otherwise discard all steps before the first low visit. Every charged window lies in the remaining suffix. On that suffix total down crossings exceed total up crossings by at most $A\log_3 N$, since the initial shell is at most that and the final one is nonnegative. The weighted error count on the suffix is consequently at most $(w_-+w_+)X/2+O_A(\log N)$, which proves (4). This suffix choice permits even an arbitrarily large initial seed.

| $A$ | Error coefficient for a fixed-size machine | Shell coefficient $c$ |
|---|---:|---:|
| 1.5 | 0.1730 | 0.1790 |
| 2 | 0.1100 | 0.1120 |
| 3 | 0.0614 | 0.0623 |
| 5 | 0.0311 | 0.0314 |
| 5.116201 | 0.0302 | 0.0305 |
| 14.3 | 0.0083 | 0.0084 |

The entries are conservative strict inequalities verified by [the script](../experiments/rec_entropy.py). It uses $0.6309<p<0.6310$, checks the bounds by integer powers, and bounds logarithms by rational series. For fixed displayed $c$, $F_p(c)$ decreases for $p>1/2$ on this range. Differentiating $vH_2(c/(2v))$ yields $-\log_2(1-c/(2v))$, decreasing in $v$.

## 4. Empirical limits and what conditioning permits

Take any subsequential empirical limit obtained by choosing a time uniformly in a distinct segment. Record the height exponent $a_i=\log_N x_i$ in $[0,\infty]$, the ternary phase, the state modulo every odd integer and the two-sided parity sequence viewed from that time. Arbitrary padding outside the segment does not affect limits of fixed windows. Use the circle for phase and the product topology for the countably many finite residue coordinates. Write $\rho$ for the limiting law of $a$.

The limiting process is stationary, with $a$ invariant, phase rotating by $-p$, and every odd residue updated as in §1. To see this, shift the sample by one. The two boundary contributions have mass $O(1/N)$, $|a_{i+1}-a_i|\le1/\log_2 N$, and the sum of the phase corrections is $O(\log N)$ by distinctness of the positive inputs. These estimates suffice on continuous tests of finitely many coordinates. Phase is uniform conditional on $a$ by irrational rotation. For $\rho$-almost every **finite** $a$, the conditional mean bit equals $p$. Indeed take any continuous compactly supported $f$ on $[0,\infty)$, let $G$ be its bounded primitive, and telescope $G(a_{i+1})-G(a_i)$. Multiplying the average by $\log_3 N$ gives
$$
 \lim_{N\to\infty}\frac1N\sum_{i<N} f(a_i)(b_i-p)=0
$$
along the subsequence, by uniform continuity of $f$ and the same correction estimate. No such claim is needed at infinity.

Let $h$ be the entropy rate of the stationary parity process, in bits per step. Then
$$
 \boxed{\displaystyle h\ge\sup_{0<A<\infty}\frac{\rho([0,A])}{A}.} \tag{5}
$$
Furthermore, $h$ equals the conditional entropy of the present bit given the entire parity past, the exact present phase, and all current and past odd residue coordinates. The invariant exponent may also be conditioned on.

**Proof of (5).** Fix a continuity value $A$ of $\rho$ and $J=\lceil A\log_2 N\rceil$. For a uniformly sampled complete start the entropy of the $J$-word is at least $v_N\log_2((N-J+1)v_N)$, where $v_N$ is the proportion of such starts with $x_i\le N^A$. This follows by conditioning on the visit event and using distinct words there, with zero contribution for $v_N=0$. Thus the entropy divided by $J$ has lower limit at least $\rho([0,A])/A$. For any fixed $k$, split these words into consecutive $k$-blocks and a remainder. Each block has limiting distribution equal to the limiting $k$-bit marginal, uniformly over offsets below $J$, since the sampled index set shifts by at most $J$ and has size $N-J+1$. Subadditivity gives an upper limit of at most $H(b_0,\ldots,b_{k-1})/k$. Take the infimum in $k$, then approximate arbitrary $A$ by continuity points from above.

**Extra conditioning.** Fix any finite partition of the invariant exponent, an $R$-arc phase partition and an odd modulus $M$. Over $n$ limiting steps the phase labels have at most $O_R(n)$ possible strings, by rotation. Given the initial residue and the parity word, the entire residue path follows. Supply the exponent label, phase labels and initial residue as side information, at entropy cost $O(\log(n+1))$ for the fixed choices. By the chain rule the entropy of the $n$-word conditioned on this information is at most
$$
 k+(n-k)H(b_0\mid b_{-k},\ldots,b_{-1},
 \text{exponent label, current phase label, residues from }-k\text{ to }0)
$$
for $n>k$. Each context at time $i\ge k$ is already available given the supplied information and the preceding bits. Divide by $n$ and pass to the limit. Increase $k$, refine the partitions through generating finite partitions and take odd moduli exhausting all odd factors by divisibility. Conditional entropies decrease to that given the generated information, by bounded martingale convergence applied to conditional bit probabilities. This gives the lower bound $h$ on the asserted conditional entropy. Conditioning on the entire parity past alone gives $h$, proving equality. There is no need to invert multiplication by three.

In particular a zero-entropy parity limit, or almost sure determination of the bit by this past and side information, forces $\rho$ to give zero mass to every finite exponent. This is a necessary condition on the subsequence, with no claim that every orbit has zero entropy.

### A stronger conditional statement with an additional hypothesis

A one-step invariant height exponent need not be almost unchanged across $\log N$ steps. Assume additionally, for every fixed $C>0$, that
$$
 \max_{0\le j\le C\log_2 N}|a_{i+j}-a_i|\longrightarrow 0
 \quad\text{in probability for a uniform complete start }i .
$$
Then the stationary conditional process at $\rho$-almost every finite $a$ has entropy rate at least $1/a$. Indeed, condition the starting index in the proof of (5) on any positive-mass interval of exponents with continuity endpoints and upper endpoint $A$. The conditional $J$-word entropy divided by $J$ has lower limit $1/A$. The extra assumption ensures that shifting the interval-selected index set by any offset up to $J$ changes it by $o(N)$ indices. To see this, discard the exceptional starts and those within a small neighborhood of either boundary, then shrink that neighborhood. Hence the same subadditivity proof gives $H(b_0,\ldots,b_{k-1}\mid a\text{ in the interval})/k\ge1/A$ for each fixed $k$. Refine countable nested partitions with continuity endpoints down to points and apply conditional probability convergence for each $k$. The limit is stationary at almost every exponent, since the exponent is invariant. Taking the infimum in $k$ gives the claim. Distinct inputs already force $\rho([0,1))=0$. Without the displayed assumption, the argument for (5) is global, and no pointwise conditional entropy lower bound is asserted.

## Reproduction and limits

The Python script checks 37,355 windows on finite distinct segments, including 4,201 actual phase edits relative to the ideal sequence and 12,787 low-start injection checks. It checks 65,536 machine and word records in 28,128 fitted count groups with exact probabilities. The logarithm checks use integer or rational arithmetic throughout. The examples check the algebra, not the asymptotic frequency of low visits. No argument here forces polynomially low visits, low entropy, or a useful predictor on all orbits. Recurrence and exclusion of nontrivial integer cycles remain unresolved by these results.

## 5. A stronger weighted bound without a regularity assumption

Let $I_i=-\log_2 q_i(b_i)$ be the binary log loss of a single machine from §1 with a fixed probability table, probabilities bounded away from zero. Then for each fixed $A>0$,
$$
 \frac1N\sum_{i<N}\min(\log_N x_i,A)\,I_i\ \ge\ \frac{V_A}{N}-o(1). \tag{6}
$$
This charges each prediction in proportion to the logarithmic height there, up to the chosen cap.

**Proof.** Put $J=\lceil A\log_2 N\rceil$, $J_i=\lceil\log_2 x_i\rceil$, $G_i=i+J_i$ and $g_i=G_{i+1}-G_i$, including the terminal $x_N$ for the last difference. Since $1/2\le x_{i+1}/x_i\le2$, the change in $J_i$ is in $\{-1,0,1\}$. Thus $G_i$ is nondecreasing and $0\le g_i\le2$.

Except for $o(N)$ indices with $J_i\le J$ we have
$$
                  \sum_{i\le t<G_i} I_t \ \ge\ (1-\epsilon)\log_2 N.
$$
Indeed apply (1) separately at each $1\le j\le J$ in $[1,2^j]$ with $v=(1-\epsilon)\log_2 N/j$ and the same choice of floor as in §2, taking $d$ capped at $j$. The fit minimizes the loss in the window. The union costs at most an extra logarithmic factor. Discard also the at most one index with $J_i=0$ and the last $J$ indices.

Multiply by $g_i$. The total weight before discards satisfies
$$
 \sum_{i<N:J_i\le J}g_i
 \ge \#\{i<N:J_i\le J\}+\min(J_N,J)-\min(J_0,J)\ge V_A-J.
$$
Indeed at low indices the actual increment of $J_i$ dominates the capped increment, and at other indices the capped increment is zero. For a given $t$ the charging indices satisfy $i\le t<G_i$ and $J_i\le J$. Their half-open intervals $[G_i,G_{i+1})$ are disjoint up to empty intervals and lie in
$$
 [t+1,G_{t+1})\ \cap\ [t+1,t+J+2).
$$
The second inclusion uses $G_i\le t+J$ and $g_i\le2$. Hence the total charge is at most $\min(J_{t+1},J+1)$. Dividing by $\log_2 N$ gives $\min(\log_N x_t,A)+O(1/\log N)$ uniformly. Bounded loss permits this replacement. Let $\epsilon$ decrease to zero to obtain (6).

In the notation of §4, writing $h(a)$ for the entropy rate of the stationary conditional parity law at exponent $a$ (including infinity), this implies
$$
 \int \min(a,A)h(a)\,d\rho(a)\ \ge\ \rho([0,A]). \tag{7}
$$
Indeed, take a continuity value of $A$ and weight the stationary limiting law by $w(a)=\min(a,A)$, normalizing by $Z=\int w\,d\rho>0$. This gives another stationary law because $a$ is invariant. Apply (6) to any fixed table using just the previous $k$ bits. The weighted losses converge to $Z$ times their expectations under this new law because $w$ is bounded and continuous on $[0,\infty]$. The infimum over positive tables equals the conditional entropy of the present bit given the previous $k$ bits under that law. Zero probabilities can be approximated by positive ones. Letting $k$ grow gives $Z$ times its parity entropy rate. As in §4, additionally conditioning on the invariant exponent does not change this rate, since a fixed finite partition of that exponent costs only a bounded number of bits per block. The conditional laws given $a$ are unchanged by weighting. Hence the limit is the left side of (7). Take continuity values decreasing to arbitrary $A$ to finish. This implies (5) since $\min(a,A)\le A$ and $\int h(a)\,d\rho(a)=h$. Unlike the pointwise refinement in §4, (7) allows unrestricted motion over logarithmic windows.
