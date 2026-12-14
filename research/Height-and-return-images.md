# How height changes the possible targets

14 December 2026. Paper arguments for the shortened positive integer map. Selected counting and affine lemmas are in [VisitPacking.lean](../lean/ColoredCarry/VisitPacking.lean). The asymptotic theorems are not formalized. Neither scalar problem is settled.

**Later refinement.** The [paired-window argument](Paired-windows.md) improves the common late image to $O(H^{\alpha-10^{-8}})$ after $O(\log H)$ visits. It uses a separate external Diophantine theorem. The results below are the earlier estimates.

## 1. Two clocks give two different exclusions

Put $S_H=\{1,\ldots,H\}$, and let $P_H(x)$ for $x\in S_H$ be the **next** visit to $S_H$ under $T$. Leave it undefined if there is no next visit. A path may spend arbitrarily many steps above $H$. Write
$$
 R_H(k)=T^k(S_H),\qquad D_H(k)=P_H^k(S_H).
$$
Images of partial maps use only points where the iterate exists. Both image sizes decrease weakly with $k$. Only $D_H(k)$ is manifestly nested, since $P_H(S_H)\subseteq S_H$. Equivalently, $y$ belongs to $D_H(k)$ iff some positive orbit reaches $y$ with **at least $k$ earlier visits** to $S_H$. Use the last $k$ earlier visits in the reverse implication. Time zero counts and visits can repeat.

Thus $D_H(k)$ is a **single common set** containing every visit after the first $k$ visits, across all starting numbers, including starts above $H$. For $R_H(k)$ the time must be specified, the start must be in $S_H$, and the endpoint may be outside. Confusing the two clocks or removing edges which travel above $H$ gives invalid exclusions.

Write $\rho=\log_3 2$, $\alpha=H_2(\rho)=0.949955527\ldots$ for binary entropy, and $J=\lceil\log_2 H\rceil$. For $J\ge2$ put
$$
 L=\lceil\log_{5/4}(J+1)\rceil,\qquad B_J=2^{\alpha J}J^{-3/2}.
$$

**Theorem 1.** Uniformly in $H$,
$$
 |R_H(k)|\ll B_J\quad(k\ge JL),\qquad
 |D_H(k)|\ll B_J\quad(k\ge 2JL).
$$
The second estimate is stronger than bounding the number of visits of one orbit. In particular any single orbit makes at most $2JL+O(B_J)$ distinct visits to $S_H$. The union of all positive periodic points in the box also lies in $D_H(k)$ for every $k$.

**Refining the modulus.** Intersect the starts with any progression inside the box. Taking images and reducing the targets modulo any modulus cannot increase these bounds. For example choose $3^m\asymp H^\alpha$. At most an $O(J^{-3/2})$ fraction of the ternary unit classes can occur after the visit cutoff, simultaneously for all seeds. Each such class still contains on the order of $H^{1-\alpha}$ integers in the box. The earlier [fixed congruence argument](Residue-operators-and-visits.md) allows the lift to grow without bound and the target to lie outside the box. Here all excluded targets are bounded in the visit version. For the ordinary clock, the possible classes can change with time.

## 2. Proof by counting synchronized histories

First take $H=2^J$. For a smaller box one may enlarge it, since earlier visits remain earlier visits. Write $K$ for a time at least the relevant cutoff. Pick one trajectory for each distinct endpoint at index $K$. Label the trajectories by their endpoints. In the ordinary case record steps $0,\ldots,K$. In the return case record $K+1$ consecutive visits starting in the box. In each case different labels have distinct states at any **fixed** index, since future steps or future visits are deterministic.

For $0\le i\le J$ and $0\le r\le K$, use these counts $U_i(r)$.

* Ordinary clock. Count the states $\le2^i$ in row $r$ only. Set $W=1$.
* Return clock. Count tagged occurrences $\le2^i$ in rows 0 through $r$, keeping each trajectory label and row. Set $W=K+1$.

In both cases $U_i(r)\le W2^i$. Set $U_i=0$ for negative $i$.

**The shift that saves a factor.** For any fixed $t$ with $r+t\le K$, occurrences whose state after $t$ ordinary steps is $\le 2^b$ with $0\le b\le J$ number at most $U_b(r+t)$. In the ordinary case shift the row by $t$. In the return case a visit at ordinary time $\tau$ is paired with the same trajectory's visit at time $\tau+t$. This increases its visit index by at most $t$. Within one label two different source times cannot produce the same destination time. Across labels the tags differ. This avoids summing over every possible return delay. There is no assumption that different rows are disjoint.

At level $i>J/2$ write $d=J-i$, $e=\lceil d/4\rceil$. Inspect $i$ ordinary steps from each counted state. Define drops in bits by
$$
 b_i=1+e,\qquad
 b_t=6+e+\left\lceil4\log_2(1+\min(t,i-t))\right\rceil\quad(1\le t<i).
$$
An endpoint at or below $2^{i-b_i}$ is charged separately from intermediate drops at or below $2^{i-b_t}$. The fixed-shift argument applies at each offset. All other starts satisfy
$$
 Z_t=s_t-\rho t>-\rho(b_t+1),\qquad 1\le t\le i,
$$
where $s_t$ counts odd inputs during the first $t$ steps. Indeed the affine estimate $2^t x_t+1\le3^{s_t}(x_0+2^t)$ implies $x_t\le2^{i+1-t}3^{s_t}$. Each length-$i$ parity word occurs at most once per row in $[1,2^i]$, by parity coding. If $A(i,d)$ counts words satisfying the displayed barriers, then for $r+i\le K$,
$$
 U_i(r)\le W A(i,d)+\sum_{t=1}^{i} U_{i-b_t}(r+t). \tag{1}
$$
This recurrence does not assume that all words counted by $A$ have valid histories.

### The moving barrier count

Use independent Bernoulli bits of parameter $\rho$ only as a counting measure on words. The centered walk $Y=Z$ or $-Z$ has increments bounded by one, variance $v=\rho(1-\rho)>0$. For fixed $c\ge0$, $b\ge0$ and $n\ge1$,
$$
 \Pr(Y_t\ge-b-c\log(1+t),\ 1\le t\le n)\ll_c (1+b)/\sqrt n. \tag{2}
$$

Here are details to avoid hiding a logarithmic loss. We may assume $b\le\sqrt n$. Stop at the first strict lower exit, the first crossing of $\sqrt n$ from below, or $n$, whichever comes first. For this bounded stopping time $\tau$, independence gives $\mathbb E Y_\tau=0$ and $\mathbb E Y_\tau^2=v\mathbb E\tau$. If $c=0$, the negative part has expectation at most $b+1$, so $\mathbb E|Y_\tau|\le2(b+1)$. Also $|Y_\tau|\le 1+\sqrt n$. Thus the chance of reaching the upper boundary is at most $(1+b)/\sqrt n$ and $\Pr(\tau=n)\le\mathbb E\tau/n\ll(1+b)/\sqrt n$. These cover survival.

For general $c$, apply the constant case up to $s-1$ with lower allowance $b+c\log(1+s)$ to get
$\Pr(\tau\ge s)\ll(1+b+c\log(1+s))/\sqrt s$, including $s=1$ by enlargement. Hence $\mathbb E\log(1+\tau)\le\sum_{s\ge1}\Pr(\tau\ge s)/s\ll_c1+b$. The negative part of the stopped walk is at most $1+b+c\log(1+\tau)$, and the maximum absolute size is $O_c(\sqrt n)$. Repeat the first and second moment argument to obtain (2).

Fix a possible terminal discrepancy $z=Z_i>-\rho(2+e)$. The first third of the increments satisfies (2) with $b=O(1+d)$. The reversed last third with signs changed satisfies it with $b=O(1+d+\max(z,0))$, since its sums are $Z_{i-t}-z$. For a given choice of the two disjoint outer thirds the middle block must have one prescribed count, with probability $O(i^{-1/2})$ by the binomial mode bound. Adjust constants for small lengths. The joint probability is therefore
$$
 O\big((1+d)(1+d+\max(z,0))i^{-3/2}\big).
$$
Each such word has probability $2^{-\alpha i}\beta^z$, $\beta=\rho/(1-\rho)\in(1,2)$. Sum the geometric tail after dividing, using $\beta^{\rho(2+e)}\ll2^{d/4}$. This gives
$$
 A(i,d)\ll 2^{\alpha i}i^{-3/2}(1+d)^2 2^{d/4}
 \ll B_J\,2^{-d/2}. \tag{3}
$$
The last comparison uses $i>J/2$ and $\alpha>3/4$, which follows from $1/2<\rho<2/3$ and $H_2(2/3)>3/4$.

### Closing the recurrence

Along a branch of (1) each new deficit satisfies $d'+1\ge(5/4)(d+1)$. After at most $L$ expansions the level is at most $J/2$. Rows increase by at most $J$ per expansion. For $i\le J/2$, $2^i\ll B_J2^{-(J-i)/2}$ by $\alpha>3/4$. The coefficients after normalizing by $W B_J2^{-d/2}$ have sum bounded uniformly by
$$
 \sum_{t=1}^i 2^{-b_t/2}\le 2^{-1/2}+\tfrac14\sum_{u\ge1}(1+u)^{-2}
 \le 2^{-1/2}+\tfrac14<1.
$$
Thus unfolding (1) from any $i\le J$ and $r\le K-JL$, or induction from its leaves, yields
$$
 U_i(r)\ll W B_J 2^{-(J-i)/2}. \tag{4}
$$
For ordinary steps take $i=J,r=0$, giving the number of labels. For returns take $i=J,r=K-JL$. Every label contributes $r+1\ge(K+1)/2$ occurrences. This proves Theorem 1.

The row averaging and moving logarithmic boundary are both important. With a fixed allowance on every intermediate drop the coefficients in (1) sum to an unbounded quantity. Using a single large logarithmic allowance throughout retains the two logarithmic factors of the earlier estimate. The improvement here is a bound on common image sets, including the union over different initial paths.

## 3. If the whole segment has a height cap

**Theorem 2.** With $k\ge (L+1)J$, put
$$
 C_H(k)=\{T^k(x): 1\le x,\ T^t(x)\le H\ (0\le t\le k)\}.
$$
For an absolute $c>0$,
$$
 |C_H(k)|\ll 2^{\alpha J}\exp(-c J^{1/3}).
$$
This is a bound for capped histories. Unlike the return theorem it cannot be used to exclude targets reached through an unrestricted excursion.

Pick witnesses as in the ordinary-clock case. Put $D=\lfloor J^{1/3}/16\rfloor$ and take $J$ large. The labels with any of the first $J+1$ states at most $2^{J-D}$ cost at most $(J+1)O(B_J 2^{-D/2})$ by (4), applied to these rows. For the remaining labels the first $J$ increments satisfy
$$
 -D-1<Z_t<D,\qquad 1\le t\le J.
$$
The lower inequality follows from the earlier affine upper bound. For the upper one use $2^t x_t\ge3^{s_t}x_0$, $x_0>2^{J-D}$ and $x_t\le2^J$.

Starting anywhere in this interval, the chance for a centered walk to remain in it for $\ell=\lceil40(D+2)^2\rceil$ steps is at most $1/2$. Stop at first exit or time $\ell$. The displacement from the block start is at most $2D+3$, so the mean stopped duration is at most $(2D+3)^2/v\le\ell/2$ since $v\ge2/9$. Iterating on disjoint blocks bounds the survival probability by $2^{-\lfloor J/\ell\rfloor}$. The word count is at most
$2^{\alpha J+D+1-\lfloor J/\ell\rfloor}$ by the endpoint weight. Because $J/\ell\sim(256/40)J^{1/3}$, both contributions have the claimed saving.

**Consequences.** A sequence of $n$ distinct consecutive states with peak $H$ has $n\le k+|C_H(k)|$ at $k=(L+1)J$, by dropping its first $k$ states. Every cycle in the box is contained in the same image. Thus the peak of every sufficiently long distinct segment satisfies, for some $c'>0$,
$$
 H\gg n^{1/\alpha}\exp\big(c'(\log n)^{1/3}\big).
$$
For a nonrepeating positive integer trajectory, uniform affine distortion in the manuscript transfers this necessary bound to the running maximum of $M_t=3^{s_t}/2^t$ up to a seed-dependent constant. In particular an upper envelope $M_t=O(t^{1/\alpha}(\log t)^A)$ for any fixed real $A$ forces eventual repetition. This is a peak statement, not a pointwise lower bound at every time.

The inverse-power series alone would allow the model $M_t\asymp t^{1/\alpha}(\log t)^2$ because $2\alpha>1$. It can be realized symbolically by taking $s_t=\lfloor f(t+C)\rfloor-\lfloor f(C)\rfloor$ with
$f(x)=\rho x+\alpha^{-1}\log_3 x+2\log_3\log x$
and $C$ large enough for $0<f'(x)<1$. Its irrational limiting frequency precludes a repeating integer trajectory. The peak bound excludes a nonrepeating positive realization as well. This does not force every critical path to have such an envelope.

## 4. Testing the limitations of a single window

Many distinct starts can meet strong confinement and an odd congruence simultaneously. This checks a limitation of trying to prove a better **exponent** merely by counting legal starts in one $J$-step window.

Let $B=\lceil J^{1/3}\rceil\ge32$ with $4B\le J$. Fix any odd modulus $q$ with $a=\lceil\log_2 q\rceil\le B/8$, any residue, and put $l=J-B-a$. At least
$$
 2^{\alpha J-O(J^{1/3})}
$$
different starts in this class stay in $(2^{J-3B},2^J]$ for the entire $J$-step window.

Under the tilted counting measure, the chance that $|Z_t|\le r=B/8$ throughout $l$ steps is at least $\exp(-O(1+l/r^2))$. To see this, use blocks of length $\lfloor r^2/100\rfloor$ for large $r$. Starting in the central half of the interval, require the net increment to land between zero and $r/2$ toward the center. By the central limit theorem its probability is at least $1/4$ for large $r$. The chance that the displacement ever exceeds $r/2$ in absolute value is at most $4v/100$ by the stopped second moment. Hence with uniformly positive probability the block stays inside and ends in the central half. Use just the maximal displacement condition on the last partial block. Dividing by the maximum word weight $2^{-\alpha l}\beta^r$ proves the word count.

These words have $2^{-B/4}\le3^{s_t}/2^t\le2^{B/4}$. For each, the interval $[2^{J-B},2^{J-B+1})$ contains a representative with the specified odd congruence and required dyadic class, because its length is at least $q2^l$. Different words force different starts. Up to time $l$ the two affine bounds place the state between $2^{J-B-B/4}$ and $3\cdot2^{J-B+B/4}$. In the remaining $B+a$ steps a state can fall by at most a factor $2^{B+a}$, and its value plus one grows by at most $(3/2)^{B+a}<2^{3(B+a)/5}$. The stated strip follows from $a\le B/8$ and $B\ge32$. The construction gives no lower bound on the number of **different endpoints**, nor on survival across many windows. This is why coalescence is the next issue.

## 5. Exact finite certificates

For $H=10^6$ the program computes every first return. Of these, 166,667 step outside first. The largest waiting time is 163 raw steps and the highest state seen is 28,495,741,760. Removing vertices of indegree zero, starting with depth zero and taking one plus the maximum predecessor depth at each subsequent removal, gives
$$
 d_H(y)=\sup\{k:y\in D_H(k)\}.
$$
The remaining cycles have infinite depth. On this box only 1 and 2 remain. This computation stops with an error on an unresolved excursion. Truncation would silently remove genuine predecessors.

| Earlier visits $k$ | Possible targets $D_H(k)$ | If excursions are deleted | Residues mod 729 | Residues mod 6561 |
|---:|---:|---:|---:|---:|
|20|84527|48508|486|4370|
|60|8699|3965|481|3077|
|100|1414|679|376|1043|
|150|195|121|134|186|
|200|24|19|24|24|
|222|2|2|2|2|

A counterexample to deleting excursions is the orbit of 869889. At raw time 103 it visits 32735 with 100 earlier visits inside the box. The clipped depth is only 95. Another failed shortcut was to remove all multiples of three after one visit. Initial halvings can still reach them, for example $6\to3$. For such a target $y$ at depth $k$ one must have $2^k y\le H$.

To exclude a target family, count visits to the box including time zero when applicable. If the family was missed and the count **exceeds** its greatest depth, the exclusion is permanent. For 565 modulo 729 there are 1371 targets in the box and the greatest depth is 48. The first 49 values of the orbit of 27 all lie in the box and miss this family. This is an exact exclusion for that seed. It uses a shared table for the whole box, not just information available from 49 local steps. There is a stronger shortcut. For every edge $x\to P_H(x)$,
$$
 d_H(P_H(x))\ge d_H(x)+1
$$
in the extended naturals. Append the edge to any history reaching $x$. In particular every subsequent visit has depth at least $d_H(x)+1$, even when the trace we actually observed is short. If $d_H(x)$ is infinite the orbit is already on a cycle of the finite partial map.

For $27\to41$, the depths jump from 15 to 127. A witness is $T^{157}(854034)=41$ with 127 earlier visits to the box. From this common state the two paths agree forever. Thus after just this first observed step of 27, the shared table confines the future in the box to **433** members of $D_H(128)$. The 37037 targets equal to 25 modulo 27 in the box have depth at most 123. Neither 27 nor 41 is one of them. This excludes all 37037 targets permanently. The same argument alone leaves 16 open because its depth is 152. A positive depth test gives no guarantee of a hit.

The [offline explorer](../experiments/visit_explorer.html) reconstructs the table and shows the refinement. For an asymptotic bound on all targets pooled across a starting interval or a ternary class, see the [height operator](Ternary-height-operator.md).

Run from the repository root with assertions enabled.

~~~sh
python3 experiments/return_depth.py > /tmp/depth.json
diff -u experiments/return_depth_results.json /tmp/depth.json
g++ -std=c++17 -O2 -Wall -Wextra -pedantic experiments/check_return_depth.cpp -o /tmp/check-depth
/tmp/check-depth > /tmp/depth.bin
sha256sum /tmp/depth.bin
python3 experiments/visit_packing.py > /tmp/pack.json
diff -u experiments/visit_packing_results.json /tmp/pack.json
~~~

The direct C++ pass follows each start to 1 and records all occurrences. Its million depths and the independent graph calculation agree in the [digest](../experiments/return_depth_results.json) using little-endian uint32 with $H$ as cycle sentinel. The [finite packing checks](../experiments/visit_packing_results.json) include 65,528 exhaustive word tests, 43,005 surviving occurrences and 91,629 shifted charges (including a tighter trial barrier). In 9832 cases a visit shift was shorter than the raw shift. The length-2048 moving barrier still retains over 96% of terminally eligible words. The asymptotic estimates come from the proof, not a fitted slope. A separate check realizes 300 constrained prefixes with prescribed odd congruences and verifies every step. These test the constructive implication with chosen widths, not the asymptotic lower bound.

The argument builds on the manuscript's parity coding and earlier [distinct shift count](Shift-counts-and-periods.md), and compares to the [residue operators](Residue-operators-and-visits.md). The use of a tilted Bernoulli measure counts words exactly. It makes no claim about an integer seed having a typical itinerary. No priority claim or external peer review. The Lean module covers the visit synchronization, fixed-offset packing injection, parity uniqueness and integer forms of the two barrier estimates. The full recurrence, real estimates and graph audit remain outside Lean.
