# Recovering bounded Collatz paths from modular traces

15 December 2026. The finite first-conflict and fiber lemmas are in [TraceRecovery.lean](../lean/ColoredCarry/TraceRecovery.lean). The many-conflict estimates are paper arguments using a fixed-dimensional theorem on sums of integers. [Exact checks](../experiments/multi_conflict.py) are separate from that asymptotic input. No novelty claim.

## Results

Work with the shortened positive integer map $2x_{j+1}=3^{a_j}x_j+a_j$, $a_j=x_j\bmod2$. Put $p=\log_3 2$, $c=1-p$. A trace through step $l$ is the list of $l+1$ residues including both endpoints. A time is blind for modulus $m$ if $m\mid 2x_j+1$. Take $m$ positive and odd, allowing composites and multiples of three.

* **One path.** For any fixed integer $g\ge1$, constant $C>0$ and $\epsilon>0$, if $g+1$ blind times span $T\le C\log_2 H$ steps and the first and last corresponding states are at most $H$,
$$
m^{g+1}\ll_{g,C,\epsilon} H^{1+\epsilon}\,2^{cT}.
\tag{1}
$$
There is no height constraint between the two endpoints. In particular, for fixed $\alpha>0$ and $m\ge H^\alpha$, at most $\lfloor(1+cC)/\alpha\rfloor$ blind times **at states at most $H$** occur in any such window for sufficiently large $H$. This one-path conclusion needs neither distinctness nor a second comparison path.
* **Two paths.** Let $d=\lceil\log_2(H/m)\rceil$ for $m<H$. Suppose two paths with distinct outputs at step $(g+1)d$ have all earlier inputs in $[1,H]$. For any fixed
$$
\alpha>\alpha_g=\frac{1+gc}{1+g(1+c)},\qquad m\ge H^\alpha,
$$
their traces through that step differ for all sufficiently large $H$. For $m\ge H$ the initial residue already distinguishes distinct starts in $[1,H]$. The thresholds decrease to $c/(1+c)=0.26957728969\ldots$. Thus for any fixed exponent above this limit, a suitable $O_\alpha(\log H)$ length gives trace injectivity under the stated caps and nonmerging condition.
* **Primitive cycles.** Start at any two different phases of a primitive cycle whose maximum is $H$. The two paths never merge and satisfy all caps, even across a wrap. For each fixed $\alpha>0.26957728970$ and all sufficiently large $H$, the modular trace of the stated length distinguishes every phase simultaneously. Taking the selected points of the [three-observation tensor](Arithmetic-tensor-observations.md) on a capped nonrepeating path or primitive cycle, one may use these longer trace labels and retain every selected index in the shared diagonal. The past and future injectivity assumptions on the other two factors remain necessary for this construction.

For a longer window, the [sharp trace note, Section 5](Sharp-trace-exponent.md#5-a-simultaneous-prime-bound-and-longer-traces) gives two-path recovery at every fixed positive exponent without later height caps. The single-path bounds here apply even when no comparison path is available.

These results concern a full trace, which can carry many bits. They do not force repeated traces, bound the maximum by a polynomial in period, exclude a cycle, or exclude escape. The exponent limit is a sufficient condition. No optimality claim is intended.

## 1. First disagreement and the shorter effective cutoff

If two starts $x,y$ share an initial residue modulo $m$, are distinct and lie in $[1,m2^d]$, write $x-y=m2^k u$ for odd signed $u$. Then $k<d$. Equal parities preserve an odd multiplier in the difference and divide it by two. The first disagreement of parity is exactly at position $k$. If the two traces agree through $d$, the residues at $k$ and $k+1$ agree, forcing $m$ to divide both $2x_k+1$ and $2y_k+1$ by subtracting the two doubled updates.

Thus for any trace through $d$ at height cap $H\le m2^d$ the compatible starts inject into the subsets of its blind positions before time $d$, by recording where the unseen parity is one. There are at most $2^{b_d}$ starts for $b_d$ such positions. Extra observations after $d$ cannot increase this number. This bound needs a cap only on the starts. These are the finite statements verified in Lean at [14aaa5d](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49569423143/job/152630570755).

Now assume the paths stay capped on their inputs and have different terminal states. At any common time they are distinct by determinism. Consequently every $d$-step subwindow must contain a disagreement at a blind position. Taking the first disagreement and restarting just after each one gives $g+1$ disagreements in $(g+1)d$ steps with each successive gap at most $d$. This use of the cutoff requires the cap at shifted starts as well.

For consecutive parity disagreements at $i<j$, put $t=j-i$ and $s=\sum_{i<k<j}a_k$. If $t>1$, the $t-1$ interior steps have matching parities. By the same exact valuation computation,
$$
x_{i+1}-y_{i+1}=m2^{t-1}u,\qquad x_j-y_j=m3^s u
\tag{2}
$$
for some odd signed $u$. The formulas hold also for $t=1$. Each of $2^{t-1},3^s$ is strictly less than $B=H/m$ when these states are capped.

## 2. Positive carry between blind times

Write $z_i=2x_i+1$ so that $2z_{i+1}=3^{a_i}z_i+1$. For any two blind times $i<j$, define $t,s$ as in Section 1, $A=s+a_i$, and $y=z_i/m$, $y'=z_j/m$ (in the rest of this note $y$ denotes a quotient, not a second path). These are positive odd integers and
$$
2^t y'=3^A y+r,\qquad
mr=C_{ij}=\sum_{h=0}^{t-1}2^h 3^{\sum_{i+h<k<j} a_k}.
\tag{3}
$$
The carry quotient $r$ is a positive integer. The initial bit is absent from the additive term. Each suffix count is at most $\min(s,t-1-h)$. Summing the resulting two geometric series gives
$$
C_{ij}\le 2^{t-s+1}3^s-3^s-2^t
<2^{t+1}3^{cs}.
\tag{4}
$$
The upper bound before the strict inequality is attained by placing the $s$ interior ones last.

In the two-path setting, (2) and (4) already give $m<4B^{1+c}$ from one pair of consecutive disagreements. Equivalently
$$
m^{2+c}<4H^{1+c}.
$$
Thus $m^{2+c}\ge4H^{1+c}$ gives an **effective** sufficient test for injectivity in $2d$ steps. Its exponent $(1+c)/(2+c)=0.57789347888\ldots$ agrees with $\alpha_1$. No Diophantine approximation is needed for this case.

## 3. Many blind times on one path

The external input is J.-H. Evertse, [On sums of S-units and linear recurrences](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf), *Compositio Math.* **53** (1984), 225–244, Theorem 2, p. 228, inequality (14), with the vector norm of p. 226. Take $K=\mathbb Q$, $S=\{\infty,2,3\}$ and the subset of places $\{2\}$. For fixed $g$ and $\eta>0$, positive integers $v_0,\ldots,v_g$ with $v_0$ odd satisfy
$$
\left(\prod_{i=0}^g v_i |v_i|_2 |v_i|_3\right)
\left|\sum_{i=0}^g v_i\right|_2
\gg_{g,\eta}(\max_i v_i)^{-\eta}.
\tag{5}
$$
Here $|p|_p=p^{-1}$. The maximum of the individual $2$-adic norms is one, and positivity guarantees every nonempty subsum is nonzero. There is no requirement that the $v_i$ be units, nor any need to vary the fixed set of places with $m$.

Select $g+1$ blind times, not necessarily consecutive. For gaps indexed $j=0,\ldots,g-1$ write $t_j,s_j,A_j,r_j$ as in (3), let $y_j$ be the quotient at the $j$th selected time, and define $D_j=\sum_{i<j}t_i$, $P_j=\sum_{i<j} A_i$. Thus $D_g=T$. Iterating the positive identities gives
$$
\begin{aligned}
v_0&=3^{P_g} y_0,\\
v_{j+1}&=2^{D_j}3^{P_g-P_{j+1}} r_j,\\
\sum_{i=0}^g v_i&=2^T y_g.
\end{aligned}
$$
The $S$-content $v|v|_2|v|_3$ removes all powers of two and three. Consequently the left side of (5) is at most
$$
 y_0\prod_{j<g}\frac{r_j}{2^{t_j}}
 \le y_0 (2/m)^g 3^{c\sum_j s_j}.
$$
Since all summands are positive, $3^{\sum_j s_j}y_0\le 3^{P_g}y_0\le 2^T y_g$. Telescope the endpoint heights:
$$
 y_0 3^{c\sum_j s_j}\le 2^{cT} y_0^{1-c} y_g^c
 \le 2^{cT}(2H+1)/m.
$$
Also $\max_i v_i \le 2^T y_g\le3H^{C+1}$ for $H\ge2$. Choose $\eta=\epsilon/(C+1)$ in (5) and combine these bounds to obtain (1). All constants are uniform in $m$, the seed and the positions, with $g,C,\epsilon$ fixed. The proof supplies no practical onset. The fixed count of blind positions follows by applying (1) to one more position than the claimed upper bound and taking a smaller positive $\epsilon$ than the strict exponent gap.

For two paths use the disagreements from Section 1, with $T\le gd$, $2^d<2H/m$. In particular $T\le 2g\log_2 H$ for $H\ge2$. Substituting into (1) gives
$$
 m^{1+g(1+c)}\ll_{g,\epsilon} H^{1+gc+\epsilon}.
$$
If $\alpha>\alpha_g$, first fix $g$ and choose $\epsilon<\alpha(1+g(1+c))-(1+gc)$. The inequality is impossible for large $H$. This proves the stated uniform trace recovery. Taking $g=2,3,5,10$ gives exponents $0.464975,0.412596,0.362680,0.319298$, rounded upward.

## 4. Smaller excursions give a stronger conclusion

Suppose $T\le C\log_2 H$ as in (1), and throughout the selected span the ratio of largest to smallest $z$ is at most $R$. The [floor-sensitive carry inequality](../lean/ColoredCarry/ShellCrossing.lean) gives $r_j/2^{t_j}\le t_jR/(2m)$. Substitute this directly in (5). For fixed $g,C,\epsilon$,
$$
 m^{g+1}\ll_{g,C,\epsilon} H^{1+\epsilon}R^g.
\tag{6}
$$
The powers of $\log H$ are absorbed by taking a smaller $\eta$ in (5). If $R\le H^\delta$ and $m\ge H^\alpha$ for fixed $\alpha>\delta\ge0$, then any fixed $g$ with $(g+1)\alpha>1+g\delta$ rules out $g+1$ blind positions for large $H$. In particular, on a single shell, **any positive fixed polynomial modulus exponent** suffices for trace recovery on nonmerging capped paths once the constant multiplying $\log H$ is large enough. For example on a shell of ratio at most three, $m\ge H^{1/10}$ and $11d$ trace steps suffice eventually, using $g=10$.

The bound needs no paired path to control the number of blind positions. On a single shell it gives at most $\lfloor1/\alpha\rfloor$ blind positions in any fixed $C\log_2 H$ length for sufficiently large $H$, with the onset allowed to depend on $C$. One may always use the shorter trace fiber bound of Section 1 even if a comparison path merges.

## 5. Checks and limitations

Run `python3 experiments/multi_conflict.py` with assertions enabled. The exact checks cover 258,785 positive telescoping sums up to 24 gaps, 42,008 shifted windows, 122,226 paired gaps, and 26,280 interior congruences. There were 234,216 nonmerged comparisons with at least one conflict. The script separately discards 6,658 merged comparisons from the two-path step. These counts overlap. Some single-path cases include repetitions, which are admissible in (1). The constants from Evertse and the asymptotic conclusions are outside the finite checks.

For completeness, the interior congruence in the script follows by orienting the pair at a middle conflict with the first path odd. If the preceding gap params are $s_0,u_0$ in (2), then the current quotients $\mu,\nu$ satisfy $\mu-\nu=2\cdot3^{s_0}u_0$ and $3\mu-\nu=2^{t+1}u$ for the next gap. Thus $\mu=2^tu-3^{s_0}u_0$ and $r\equiv 3^{s+s_0+1}u_0\bmod 2^t$. The many-gap proof bypasses orientation choices entirely.

A concrete reason to keep the nonmerging hypothesis is that $1$ and $4$ already merge in one step and have the same initial residue modulo $3$. More generally $x$ odd and $3x+1$ even merge after one step and their difference is $2x+1$. Taking $m=2x+1$ makes even an infinite trace unable to distinguish the starts, while $m$ is comparable with the starting cap.

