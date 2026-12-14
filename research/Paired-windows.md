# A strict power saving from two adjacent Collatz windows

14 December 2026. **Paper proof for review.** The arithmetic input is Evertse's two-term inequality. The [Lean module](../lean/ColoredCarry/PairedWindows.lean) proves finite identities for the shortened integer map. It does not formalize Evertse, the counting estimates or the asymptotic result. [Exact checks](../experiments/paired_windows_results.json) test the finite reductions. Neither scalar problem is settled.

## 1. What changes

Use $T_Q(x)=x/2$ for even $x$ and $(3x+Q)/2$ for odd $x$, on integer numerators with **fixed** positive odd denominator $Q$. The usual shortened map has $Q=1$. Write
$$
 p=\log_3 2,\quad \alpha=H_2(p)=0.949955527\ldots,\quad
 \beta=\alpha-10^{-8}.
$$
Here $H_2$ is binary entropy. Let $S_H=[-H,H]\cap\mathbb Z$, $R_H(k)=T_Q^k(S_H)$, $P_H$ the partial first return to $S_H$, and $D_H(k)=P_H^k(S_H)$. Only defined images count. The same estimates apply to the positive box, since an orbit starting positive stays positive. All instances of $\ll_Q$ permit ineffective constants.

**Theorem.** For $J=\lceil\log_2 H\rceil\ge2$ and $k\ge8\,000\,000J$,
$$
 |R_H(k)|\ll_Q H^{\alpha-11\cdot10^{-9}},\qquad
 |D_H(k)|\ll_Q H^\beta. \tag{1}
$$
The large cutoff is convenient and is not proposed for computation. For a single path the number of distinct values of magnitude at most $H$ over **all future times**, including arbitrary excursions and arbitrary initial height, is $O_Q(H^\beta)$. The same bound holds for the union of all periodic points in the box.

This saves a fixed power over the [one-window entropy estimate](Height-and-return-images.md), even for uncapped returns. The improvement concerns the exponent as $H$ tends to infinity. There is no claim of a usable numerical crossover. The fixed power remains positive, so it still allows an infinite exceptional orbit.

## 2. Why merging at only one window is insufficient

Take $Q=1$, $H=2^J$, $n=J-1$, and $s=\lceil pn\rceil$. Of all length-$n$ words with $s$ odd bits, at least $\binom ns/n$ satisfy $s_i-pi\ge0$ throughout, where $s_i$ counts odd bits before index $i$. Rotate each word immediately after a minimum of the partial sums, using nonnegative total discrepancy. Each image has at most $n$ preimages.

Each such word occurs once among $H/2<x\le H$ by parity coding. For any word $v$ of length $t$ write
$$
 2^t T_Q^t(x)=3^{s_t}x+Q C(v),\qquad
 C(v)=\sum_{j:v_j=1} 2^j3^{s_t-s_j-1}.
$$
In particular $0\le C(v)\le3^t-2^t$, by appending one bit at a time. For the chosen words,
$$
 C(v)/3^s=\sum_{j:v_j=1} 2^j/3^{s_j+1}\le n/3.
$$
For fixed endpoint at $n$, all starts therefore lie in an interval of length $n/3$. The final step has at most two preimages. Since $1\le3^s/2^n<3$, the endpoints at $J$ lie in $[H/4,5H]$ for large $J$. Stirling's bounds now give
$$
 \#\big(R_H(J)\cap[H/4,5H]\big)\gg 2^{\alpha J}J^{-5/2}. \tag{2}
$$
This rules out a fixed power saving at exactly $J$ steps even after coalescence. It gives no lower bound at $J$ visits or after a second long window.

## 3. Counting pairs of translated parity trees

Put $\lambda=\log_2(p/(1-p))$. A word of length $t$ and weight $s$ has Bernoulli mass
$$
 \pi(v)=p^s(1-p)^{t-s}=2^{-\alpha t+\lambda(s-pt)}.
$$
This is a counting device. In particular the number of words with $s\ge pt-L$ is at most $2^{\alpha t+\lambda L}$, also for negative $L$.

**Pair lemma.** Let $u_i,v_i$ be the length-$b$ parity words of $x+ri$ and $y+si$ as $0\le i<2^b$, with integers $x,y$ and odd strides $r,s$. Let $m_i$ be their Hamming distance. Then
$$
 \sum_i\sqrt{\pi(u_i)\pi(v_i)}\,\gamma^{-m_i}=1,\qquad
 \gamma=2\sqrt{p(1-p)}. \tag{3}
$$
The two children of one class of $i\bmod2^j$ have identical first $j$ bits in each coordinate and opposite next bits in each coordinate. Indeed their difference in that coordinate starts as $2^j$ times an odd integer. While parities agree the difference is multiplied by $1/2$ or $3/2$. Thus each split offers either $00,11$ or $01,10$. The child weights in (3) are $1-p,p$ in the first case and $1/2,1/2$ in the second. Induction gives (3). The argument does not require independence of the two coordinates.

Consequently the number of indices with **both** suffix weights at least $pb-L$ and with at least $h$ mismatches is at most
$$
 2^{\alpha b+\lambda L}\gamma^h. \tag{4}
$$
Large mismatch is useful but cannot be forced for each pair. Taking equal strides and a translation of $2^{b-1}$ gives exactly one mismatch for every index.

## 4. Separation of identical outgoing suffixes

We use the following constants throughout. All logs in counts are in bits.
$$
 a=\lfloor J/4\rfloor,\quad b=J-a,\quad
 \tau=1/4000,\quad d=25\cdot10^{-9},\quad \eta=11\cdot10^{-9}.
$$

Consider
$$
 x\xrightarrow[J]{u\,w} y\xrightarrow[J]{v\,r} z,\quad
 |u|=|v|=a,\quad |w|=|r|=b.
$$
An incoming word $w$ with $\ell$ odd bits determines $y\bmod3^\ell$, since $2^b y\equiv Q C(w)\pmod{3^\ell}$. Fix $w$ and the number $s$ of ones in $v$.

**Deletion lemma.** For all sufficiently large $J$ at fixed $Q$, among starts $|x|\le2^J$, **distinct endpoints $z$ in this group have distinct suffixes $r$**. Thus $w,s,r$ determine $z$ on realized paths. Neither counts near the critical slope nor a bound on $y$ are needed for this assertion.

Suppose two different endpoints share $r$. Put $t=T_Q^a x$, $t'=T_Q^a x'$. Because $w$ is shared, $2^b$ divides $t'-t$ and subtracting the common word gives
$$
 y'-y=3^\ell D,\qquad D=(t'-t)/2^b,\qquad
 0<|D|\le 2(1+Q2^{-J})3^a. \tag{5}
$$
For the last bound use $2^a |t|\le3^a2^J+Q(3^a-2^a)$, and likewise for $t'$. The states after $v,v'$ are different and congruent modulo $2^b$, since they have the same next $b$ parity bits. Write their difference as $2^b K$, $K\ne0$. Subtracting the affine identities gives
$$
 A+B=Q(C(v)-C(v')),\qquad A=3^{\ell+s}D,\quad B=-2^J K. \tag{6}
$$
Both terms are nonzero and $A+B\ne0$, because otherwise $2^J\mid D$ although $0<|D|<2^J$. The height $M=\max(|A|,|B|)$ is at most $2^{3J}$ for large $J$ at fixed $Q$, by $\ell+s\le J$, the bound on $D$, and $|A+B|<Q3^a$.

**External theorem audit.** Apply [Evertse (1984), Theorem 2, p. 228, (13)–(14)](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf) with field $\mathbb Q$, $n=1$, $S=\{\infty,2,3\}$ and distinguished subset $\{\infty\}$. The three nonzero subsums above check (13). The height in (2) on p. 226 is $M$, with no primitivity condition. For $R(m)=|m|/(2^{v_2(m)}3^{v_3(m)})$, where the valuations act on absolute values, (14) with $\epsilon=1/20$ gives
$$
 c M^{-1/20}\le R(A)R(B)|A+B|/M
 \le |D|\,Q3^a/2^J.
$$
The last inequality uses $R(A)\le|D|$, $R(B)\le|K|$, $M\ge2^J|K|$. Since $3^a\le 2^{8a/5}$, the right side is $O_Q(3^{2a}/2^J)=O_Q(2^{-0.20J})$ while the left side is at least $c2^{-0.15J}$. This proves the separation. Only two coordinates are used, regardless of the window length. The same argument works for any fixed $a/J\le\theta<p/2$, choosing the Evertse exponent smaller than $(1-2\theta\log_2 3)/3$.

The size qualification is real. At $Q=7$, $J=12$, starts 1678 and 2761 have middle states 34 and 493. They have the same $w$ and $r$ (encoded as 37 and 333 with the earliest bit least significant), and their middle words have two ones each. Their endpoints are 32 and 275. This refutes unrestricted finite separation across odd denominators. The additional count restriction in §5 is used for the number of possible translations.

## 5. The two-window estimate

Choose one $x$ per distinct $z$ from paths with
$$
 |x|\le 2^J,\qquad |y|,|z|\ge 2^{(1-d)J}. \tag{7}
$$
Both the $x$ and the $y$ are distinct. We prove there are $O_Q(2^{(\alpha-\eta)J})$ chosen endpoints. Here are the numerical margins, verified by integer powers in the experiment:
$$
 .630<p<.631,\quad .94<\alpha,\quad .75<\lambda<.8,\quad
 -\log_2\gamma>.05,\quad \tfrac34 H_2(4/75)<.23.
$$

**Discarding atypical words.** The affine bound $2^J|y|\le3^{s_J}(|x|+Q2^J)$ follows from the carry formula (use $C\le3^{s_J}(2^J-1)$). For $|y|>2^{(1+d)J}$, the first word has at least $pJ+pdJ-O_Q(1)$ odd bits. Each word occurs at most three times in the signed starting box. The cost is $O_Q(2^{(\alpha-\lambda pd)J})$, with $\lambda pd>.45d>\eta$.

For the remaining paths, (7) implies at least $pJ-2dJ-O_Q(1)$ odd bits in each of the two words, by the same bound applied at both starts. The second word occurs at most $O(2^{dJ})$ times among the distinct $y$. Discard if $|\ell-pb|>\tau J$ or $|s-pa|>\tau J$. For Bernoulli counting, the probability of each departure is at most $2\exp(-2\tau^2 J)$ by Hoeffding applied to that subword, since its length is at most $J$. Dividing by the minimum full word mass and including multiplicity costs
$$
 O_Q\big(2^{(\alpha+3d-2\tau^2)J}\big),\qquad
 2\tau^2-3d=50\cdot10^{-9}>\eta .
$$

**Count the remaining pairs.** Let $N$ be the remaining number of endpoints. Group by $(w,s)$ as in §4. At most $G=(a+1)2^{\alpha b+\tau J}$ groups occur. If $P$ counts ordered within-group pairs including the diagonal, then $N^2\le G P$.

* For distance less than $J/25$ between the two suffixes $r,r'$, fix the first member. Separation bounds the number of partners by the Hamming ball of radius $\lfloor J/25\rfloor$ in $b$ bits. Since $b\ge3J/4$ and $b=3J/4+O(1)$ this costs $P_{\rm near}\ll N2^{.23J}$. The diagonal is included.
* For distance at least $J/25$, fix only $\ell,v,v'$. There are at most $(b+1)2^{2\alpha a+2\tau J}$ such triples. **Pool all incoming words $w$ with the same odd count $\ell$.** Every pair in the group count satisfies $y'-y=3^\ell D$. We now drop the requirement of a particular incoming word and count every qualifying pair of middle states for this translation. A given ordered pair $(y,y')$ can represent at most one ordered pair of labels, since the selected endpoints $z$ are distinct and $z=T_Q^J y$. Thus no factor for the number of incoming words is needed. Since $v,v'$ determine $y,y'$ modulo $2^a$ and $3^\ell$ is odd, $D$ is fixed modulo $2^a$. Here we need a tighter estimate than (5). Use $|y|,|y^\prime|\le2^{(1+d)J}$ and $\ell\ge pb-\tau J$ to obtain $|D|\le 2^{1+a+(d+2\tau)J}$, leaving $O(2^{(d+2\tau)J})$ possibilities. For a fixed one, vary $y$ in its dyadic class, setting $y'=y+3^\ell D$. Both middle prefixes are then fixed. Each time $y$ increases by $2^a$, the inputs to $r,r'$ increase by $3^s$, an odd stride. Dropping the other restrictions can only enlarge the count. There are $O(2^{dJ})$ copies of a period of $2^b$ indices, since $|y|\le2^{(1+d)J}$. Both suffixes have at least $pb-(2d+\tau)J-O_Q(1)$ odd bits. Apply (4) with $h=J/25$. Thus
$$
 P_{\rm far}\ll_Q
 (b+1)2^{\alpha(2a+b)+(5\tau+4d-.002)J}.
$$
In particular, using $2a+2b=2J$,
$$
 G P_{\rm far}\ll_Q (a+1)(b+1)2^{2\alpha J+(6\tau+4d-.002)J}.
$$

An earlier draft counted $w$ both in $G$ and in the far-pair bound. That estimate would lose $\alpha b$ bits and would not prove a power saving. Pooling before applying (4) is essential.

The two cases now close independently. From $N^2\le G(P_{\rm near}+P_{\rm far})$, either $N\ll G2^{.23J}$ or $N^2\le2G P_{\rm far}$. In the first case the saving exceeds $.94/4-.23-\tau$ up to $O(\log J/J)$. In the second case twice the saving is at least $.002-6\tau-4d$ up to $O_Q(\log J/J)$. Both leave ample margin for $\eta$. This proves the estimate under (7). No small odd-count deviation is assumed for an arbitrary integer. The discarded cases have been counted.

## 6. Removing the height restrictions and changing clocks

Let $j'=\lceil(1-d)J\rceil$ to cover the lower box with dyadic endpoints. For $k\ge2J$,
$$
 |R_{2^J}(k)|\le C_Q2^{(\alpha-\eta)J}
 +|R_{2^{j'}}(k-J)|+|R_{2^{j'}}(k-2J)|. \tag{8}
$$
Indeed paths satisfying (7) have at most the counted number of later states by determinism. All other paths are in the smaller box at one of those two rows. Iterate for $4\,000\,000$ levels. Each path through the recurrence costs at most $8\,000\,000J$ steps once $J$ is sufficiently large, since the levels never exceed $J$. The terminal exponent of the box is at most
$(1-d)^{4\,000\,000}J+1/d\le e^{-0.1}J+1/d$.
This is below $(\alpha-\eta)J$ for large $J$. The total number of terms is an absolute constant. Enlarging the implied constant handles the remaining finite range of $J$ since image sizes cannot increase. This proves the ordinary part of (1) after rounding $H$ up.

Take $t=8\,000\,000J$. At ordinary time $t$ there are at most $|R_H(t)|$ possible states. A target at visit index $k\ge t$, with initial index zero, cannot occur before time $t$. It is among the first $k+1$ visits from the state at time $t$, counting that state if in range. For $k=t$ this gives $|D_H(t)|\le(t+1)|R_H(t)|$. The partial return images are nested, so the same upper bound applies for every $k\ge t$. The factor $O(J)$ is absorbed by the spare $10^{-9}$ in the exponent. This step permits arbitrarily long excursions. Starting above the box makes no difference once the first visit occurs. Periodic points in the box have arbitrarily many previous visits along their cycles.

## 7. Consequences and limitations

* A segment of $n$ distinct integer numerator states has peak $\gg_Q n^{1/\beta}$. By uniform distortion the running maximum of $M_t=3^{s_t}/2^t$ on a nonrepeating orbit satisfies this lower bound with a seed-dependent constant. For any $\beta<\sigma<1$, the dyadic shell sum gives $\sum_t M_t^{-\sigma}<\infty$. Also $\sum_C (k_C\log 2-s_C\log 3)^\sigma<\infty$ over distinct positive primitive cycles at this $Q$, by the odd-state log product and subadditivity. These strengthen the earlier bounds at $\alpha$. There is no assertion at the endpoint $\sigma=\beta$.
* For a nonrepeating orbit, $\#\{t<N:M_t\le N^{1/\alpha}\}=O_{x,Q}(N^{\beta/\alpha})$. This excludes the critical model with $M_t$ comparable to $t^{1/\alpha}\exp((\log t)^{1/2})$ for large $t$. Its inverse $\alpha$ series converges and its peak exceeds the earlier stretched exponential lower bound. Symbolically one can take increments of the floor of $pt+\alpha^{-1}\log_3 t+\sqrt{\log t}/\log 3$ after a sufficiently large shift. The derivative eventually lies in $(0,1)$, and limiting odd frequency $p$ is irrational. The new result still allows stronger critical growth and exponential growth.
* For the [all-time union theorem](Ternary-height-operator.md) replace the residual $B_J$ by $H^\beta$ and use cutoff $O(\log H)$ in its proof. The early-image term then needs only one power of $\log(2X)$. The bound for the starting class modulo $q=3^h$ becomes $O(X(1+\log q)/q+H^\beta)$, since $92/99<\beta$. The modulus $q$ here is independent of the numerator denominator, which in this application is 1. In particular with all seeds $X=\lfloor H^{\alpha-5\cdot10^{-9}}\rfloor$ one has $U_{1,0}(X,H)/X\to F_{1,0}(\infty)$. The previous error could dominate $X$ in this case. For fixed $X$ the new error still grows without bound.

## 8. A finer error for the pooled interval

For the shortened positive map and **all** starts $1\le n\le X\le H$, the [height operator](Ternary-height-operator.md) admits the stronger estimate
$$
 U_{1,0}(X,H)=X F_{1,0}(H/X)+
 O\left(H^\beta+X^\alpha/\sqrt{\log(2X)}\right). \tag{9}
$$
Here are the details, since retaining the exact carries matters for the reduction.

Call a word strict if $3^{s_j}>2^j$ for every nonempty prefix of length $j$. Let $L=\lfloor\log_2 X\rfloor$. The number $N_t$ of strict words at length $t$ satisfies $N_t\ll2^{\alpha t}(1+t)^{-3/2}$. This is the constant lower boundary argument of [the moving barrier count](Height-and-return-images.md#the-moving-barrier-count). For fixed terminal $z=s_t-pt>0$, the first third must stay positive and the reversed sign-changed last third must stay above $-z$. The middle count is prescribed. Their joint Bernoulli mass is $O((1+z)(1+t)^{-3/2})$. Divide by $2^{-\alpha t+\lambda z}$ and sum the geometric first moment.

For the height profile through $L$, a non-strict prefix can be deleted. Its removal increases the slope, and the suffix cylinder contains the original since there is no starting congruence. Repeat as needed. The sum of strict word counts through $L$ is $O(2^{\alpha L}(1+L)^{-3/2})$. Counting the actual union of these strict words including the empty one costs at most three errors per word relative to its integrated profile, using the disjoint layers and carry shifts in the operator note. The omitted integral costs at most $X\sum_{t>L}N_t 2^{-t}$ in the count, of the same order, since each new word has height times cylinder measure $2^{-t}$.

For actual trajectories, take a shortest witness for any target missed by this early union. A return to $[1,X]$ at a positive time before or at the hit shortens the witness, including the possibility of a time-zero hit. If a first failure of strict expansion occurs by the earlier of time $L$ and the hit, the corresponding state lies in
$$
 (X,X+(3/2)^L],
$$
by $C(v)<3^{|v|}$. Otherwise the hit comes after time $L$ and the state at time $L$ is one of at most $2N_L$ possibilities by parity coding. Hence all missing targets come from at most $2N_L+(3/2)^L$ states. Each contributes its first $O(\log H)$ visits, and all later targets share the same set of size $O(H^\beta)$ by (1). For $H\le X^2$ this gives (9), since $\log_2(3/2)<\alpha$. For $H>X^2$ the extra $\log H$ cost is absorbed by $H^\beta$. Small $X$ is harmless. Deleting prefixes at a nontrivial prescribed starting class can destroy the class constraint, so this refinement is restricted to $q=1$.

## 9. Reproduction and audit trail

Run from the repository root with Python assertions enabled. The independent continued fraction check needs a C++17 compiler and GMP development headers.

~~~sh
python3 experiments/paired_windows.py > /tmp/pairs.json
diff -u experiments/paired_windows_results.json /tmp/pairs.json
g++ -std=c++17 -O2 -Wall -Wextra -pedantic experiments/check_window_gap.cpp -o /tmp/check-gap -lgmpxx -lgmp
/tmp/check-gap > /tmp/gap.txt
diff -u experiments/check_window_gap_results.txt /tmp/gap.txt
python3 experiments/paired_translation_audit.py > /tmp/translation.json
diff -u experiments/paired_translation_audit_results.json /tmp/translation.json
python3 experiments/strict_target_cover.py > /tmp/cover.json
diff -u experiments/strict_target_cover_results.json /tmp/cover.json
cd lean
lake build
lake env lean Audit.lean
lake env leanchecker -v ColoredCarry
~~~

* The [pair experiment](../experiments/paired_windows.py) checks the numerical inequalities by integer powers, and (3) using weights 37 and 63 for 4092 stride and translation combinations on 1398100 lifts. It checks 1398080 positive starts over even $J$ from 6 to 20 and 229383 signed starts at $J=14$ across seven odd denominators, including multiples of 3. It samples a **wider** band $H/4\le|y|\le4H$, $|z|\ge H/4$, keeping one representative per $z$. Across 4045 positive and 1087 signed unordered within-group pairs there were no identical suffixes. For $J=20$ a pair of suffixes differed in only one position.
* Dropping information gives actual counterexamples. With $J=20$, $x=445543,987105$ give the same $w$ and $r$ but different $s$ (1 and 5). With $J=8$, $x=41,71$ give identical $s,r$ but different $w$. Both examples have distinct final states. At $J=20$ the single-window construction in §2 gave 2652 different endpoints.
* A separate integer floor-sum calculation tests (6). It counts positive $D\le\lfloor(2^{J+1}-1)/3^\ell\rfloor$ for which the distance from $3^{\ell+s}D$ to a multiple of $2^J$ is less than $3^a$. For $4\le J\le1024$ it uses outward-rounded intervals for $\ell,s$ enlarged by enclosing $p$ between .630 and .631, with $Q=1$. Direct enumeration agrees through $J=60$. Only 7 of 6493 parameter triples had any such near multiple, all at $J=4,5$. A near multiple is a necessary test only. The computation gives no threshold valid beyond the checked sizes.
* **Full finite deletion check.** For the ordinary map ($Q=1$), the conclusion of §4 holds for every $2\le J\le1024$ and every signed $|x|\le2^J$, with no intermediate restrictions. From (5), $1\le|D|\le 2\cdot3^a$ by integrality. Put $M=2^J$, $C=3^a-2^a$ and $A=3^e$, $0\le e\le J$. Exchange the paths if needed to take $D>0$. Necessarily $|AD-MK|\le C$ with $K>0$. The Python pass tests all 525822 exponent cases. The count of integers $K$ for each $D$ is $\lfloor(AD+C)/M\rfloor-\lfloor(AD-C-1)/M\rfloor$ before subtracting the zero multiple. It sums by Euclidean reciprocity, with a direct orbit check on every signed start at surviving scales $4,5,6,8,9,10,16$. None gave a collision. The [independent C++ pass](../experiments/check_window_gap.cpp) covers $17\le J\le1024$. Since $2C(2\cdot3^a)<M$, a solution would have $|A/M-K/D|<1/(2D^2)$, so the reduced fraction is a convergent by Legendre's theorem. Reducing can only decrease the residual. Among 525672 possibilities, 325566 needed continued fractions after the size test. [None survived](../experiments/check_window_gap_results.txt). This finite certificate and the asymptotic lemma still allow an unchecked intermediate range. The scans concern the deletion lemma alone.
* The [pooled translation audit](../experiments/paired_translation_audit_results.json) uses the last available witness per endpoint, includes both signs and drops the height and frequency filters. Among 153730 ordered pairs across six runs, 83928 met the mismatch cutoff. Their codes consisting of $\ell,v,v',D$, the dyadic period and the first suffix were all distinct. The total normalized paired weight never exceeded one in any of 26542 occupied periods. At $J=18$, $Q=1$, one translation with fixed $\ell,v,v'$ pooled 175 different incoming words. This tests the bookkeeping correction in §5.
* The [strict cover experiment](../experiments/strict_target_cover.py) checks full set equality with raw iteration on ten finite boxes. For example with $X=100000$, $H=10^6$, 3580 of 153762 targets require the additional cover. The possible spill interval was empty of witnessed first failures above $X$ in these tests. It is retained in the proof.
* [PairedWindows.lean](../lean/ColoredCarry/PairedWindows.lean) proves the two-child parity split, unnormalized paired mass with arbitrary odd strides over a commutative ring, the odd stride of each dyadic cylinder, a single mass upper bound for selected pairs sharing a translation with distinct first states, incoming divisibility, the carry bound and the integer suffix gap reduction for $Q=1$. Taking branch parameters $1-p,p$ and dividing by $2^b$ gives (3) on paper. The remaining arguments, the extension to other denominators and the Evertse specialization are outside Lean. The [GitHub log](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49373033286/job/151950733894) at 587d279 reports a successful build and audit of 792 declarations. No priority claim or external peer review.

### Comparison and next obstruction

The [related prime-boundary note, §5](https://github.com/h2ocoder/collatz/blob/dec60ad393f9a7de343993cf7399822baae5f1f3/research/orbits-on-spec-z/Prime%20Orbit%20Generic%20Boundary.md) studies the entropy of the infinite symbolic survivor set. Its dimension $\alpha$ is compatible with (1). Here the same finite integer must realize two linked windows at bounded starting height. Compare [Tao, §6, Remark 6.1 and Lemma 6.2](https://arxiv.org/pdf/1909.03562) for collision probabilities and injectivity of exact Syracuse offsets. Here two equal **retained** strings with intervening digits missing give a small nonzero difference, and (3) concerns deterministic pairs of parity cylinders, without an inference from an averaged law to one orbit.

Repeating (1) at the same height does not multiply its savings. A set of $H^\beta$ states can be carried injectively to another set of that size. A next step is to condition the paired sum on a retained class from a third window. One must then prove a bound for the selected subset of lifts, since the balanced splitting in (3) can fail after conditioning. Taking only one child per parent at agreement splits is a simple test against any proposed uniform contraction on subsets.

## 10. What a third constraint would need to force

Here is a quantitative form of that last test. Take any nonempty selected set $I$ in one period of (3), for example those indices which admit an earlier history with some specified additional property. Keep the nodes leading to selected leaves. Let $F_i$ count the one-child splits on path $i$ and let $L_i$ be the product **only at those splits** of the factors from §3. Each factor is $p,1-p$ or $1/2$. By renormalizing every one-child split to have weight one, the same tree induction gives
$$
 \sum_{i\in I}\sqrt{\pi(u_i)\pi(v_i)}\,\gamma^{-m_i}/L_i=1.
$$
Consequently (4) gains a factor $p^f$ if every qualifying path has $F_i\ge f$. The pointwise factor $p$ cannot be replaced by $1/2$, as retaining the $11$ child of an agreement split shows. Counting the number of surviving indices alone does not imply such a lower bound on $F_i$. A path can have both children represented at every level with just $b+1$ leaves, by including a sibling witness at each split.

The translation audit verifies the renormalized identity with rational parameter $63/100$ in all 26542 occupied periods. At $J=18,Q=1$, out of 13338 occupied periods the minimum $F_i$ was four in eight periods, and fourteen in 6837 singleton periods. This is a finite diagnostic using one choice of representatives. It is not evidence for a uniform linear lower bound. The open question is to force one on most of the weighted pairs from the arithmetic of a third window, with a separate estimate for the rest.
