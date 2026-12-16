# A height test for the unverified middle of a word

15 December 2026. This strengthens the [fixed-endpoint suffix test](Endpoint-suffix-extension.md). We use the first possible exceptional counts $n=10439860591$, $s=6586818670$, the shortened map, $P=530218064609$ and $M=P^3$. The proofs below concern one fixed pair $x,y=x+e$, never a new choice for each modulus. There is no exclusion of all such pairs.

## 1. Counting precision at the two ends

For an n-bit word with s ones put $D=2^n-3^s$, $C$ its forward carry and
$$
 F=3^sx+C-2^ny=C-(Dx+2^ne).
$$
Suppose the first k bits are realized from x and the last d bits are realized into y, with b ones in the latter. The two pieces may overlap. Then $2^k3^b\mid F$. Indeed the cleared numerator after the initial k steps is divisible by $2^k$, and all later terms added to it are too. At the other end, subtract the true suffix equation multiplied by $2^{n-d}$ and the remainder has a factor $3^b$.

In fact, when a next bit exists and fails, the corresponding valuation is exact. At the first wrong forward bit the cleared numerator divided by $2^k$ becomes odd and stays odd since all later additions are even and multipliers odd. The inverse mismatch must be at an odd inverse. Just before that trial let z be the current inverse state. In the suffix-subtracted numerator the term $2^{n-d-1}(1-2z)$ remains modulo three after dividing by $3^b$; all earlier contributions vanish. The failed inverse gives $3\nmid 1-2z$. Here failure means nonintegrality, not an extra unit or height filter.

## 2. A sufficient test using the actual height at the cut

Assume the word is an atom, meaning that every nonempty proper prefix expands homogeneously and the full word contracts. Take $x\ge X=28\cdot10^{18}$, $e\ge0$. Require
$$
 (Dx+2^ne)/2^n < K,\qquad K=(n+s+1)/9=5675559754/3 .
$$
This is a necessary preliminary test at these counts. For a genuine failure, [Open-prefix §3](Open-prefix.md) gives $xH/n<0.13441$ for the logarithmic correction in the quarter-shift coordinate. With $\lambda=n\ln2-s\ln3$,
$$
 e+x(1-\exp(-\lambda))
 =(x+1/4)\exp(-\lambda)(\exp H-1)-(1-\exp(-\lambda))/4
 \le (x+1/4)\frac{H}{1-H}.
$$
This is below K by the numerical check, including the quarter in the numerator.

There is a matching bound for the candidate word alone. At the marked positions $i$ write $Q_i=3^{S_i}/2^i$ with $S_i$ the preceding odd count. Each term in $C/3^s=\sum_{i:w_i=1}1/(3Q_i)$ is at most $1/3$. Whenever the preceding bit is also one the term is at most $2/9$. There are at most $n-s+1$ runs of ones, so
$$
 C/2^n < C/3^s \le s/3-(2s-n-1)/9=K.
$$

If the [prime test](Endpoint-defect.md) holds, $M\mid F$. Coprimality and $2^{86}K<M$ show that
$$
 2^k3^b\ge 2^{n-86}\quad\Longrightarrow\quad F=0.
$$
This improves the previous sufficient threshold by two bits under the necessary target filter. The integer equality forces all parities and the exact endpoint by stripping the first branch repeatedly modulo two.

**Height form.** Let $z$ be the earliest state in the genuine suffix, with all suffix states at least X. Set $g=n-k-d$, the number of unchecked steps (negative for overlap). By the actual suffix product,
$$
 \frac{2^d}{3^b}=\frac zy\prod_{\text{odd suffix inputs }u}(1+1/(3u))
 \le \frac{z/y}{1-n/(3X)}.
$$
Consequently every false match passing the filters must have
$$
 \boxed{2^g z/y > 2^{86}(1-n/(3X)).}
$$
Thus $z\le5y$ and $g\le83$ suffice for exact realization. With touching pieces a mismatch requires $z>2^{150}$. This uses agreement of bits on each side, without assuming the states at the join already agree. If they do agree and the pieces touch, no test is needed. There is no argument forcing a low join at small g.

## 3. A genuine suffix of 7,316,841,831 steps is still insufficient

The following is a symbolic counterexample to strengthening the test solely by a large suffix length. It passes the preliminary target filter and has
$$
 x=2^{66}-1,\quad y=2^{66},\quad k=245,\quad
 b=3471000000,\quad d=b+3845841831.
$$
The word passes the carry congruence modulo $M2^{245}3^b$ (at least 5,501,405,202 bits). Its first wrong bit is exactly step 246. The construction uses a finite cover and counting, not an iteration of that many steps or an explicit listing of a billion-bit word.

**Building the inverse suffix.** We reproduced the 28/59 row of [Applegate and Lagarias, Table 3](https://arxiv.org/pdf/math/0103054). From any positive unit modulo three one can take a block with $1\le j\le28$ inverse odd steps, at most $\lfloor31j/28\rfloor$ doublings, all states units. This is the specific cover property we checked, not an assumed uniform rate for forward trajectories.

For exactly j odd inversions use the target residue modulo $3^{j+1}$. After r doublings test $2^{r+1}z\equiv1\bmod3$. The next residue is $(2^{r+1}z-1)/3\bmod3^j$ and must be a unit. Subtract r from the remaining doubling budget and recurse. Trailing doublings can be omitted. The checker tabulates minimum cost up to j=12, then tries the admissible r within the budget. At each depth only unresolved target classes split into three lifts. It accepts 26,948,336 disjoint classes covering all $2\cdot3^{28}$ units modulo $3^{29}$. The table sentinel 255 exceeds the trivial cost $3j$ from [the four-step construction](Inverse-layers.md). Modular doubling stays below $2\cdot3^{29}$.

Start at y and double 64 times. While more than 28 odd steps remain, take a certified block and pad it at the end to exactly $\lfloor31j/28\rfloor$ doublings. This is at least j. Each intermediate value is at least $2^{-28}$ times the block entry since an odd inverse costs at worst a factor $1/2$ at these heights. In particular each odd inverse actually retains at least $3/5$ and the block multiplies height by at least $(6/5)^j$. For the last 28 or fewer odd steps, take one odd inverse at a time with at most three preliminary doublings, padding to three. This uses at most $64+31b/28+84$ doublings in total, below the prescribed number. Append all leftover doublings. This produces a genuine suffix, every nonempty reverse prefix above y. Its homogeneous reverse multiplier exceeds 6 from reverse time 3 onward by the same estimates.

**Filling the remaining positions.** Keep the [245 genuine steps](Endpoint-defect.md) from x with 155 odd inputs. They reach an even state which drops below x on the next step. Instead put six million runs of ones each followed by one zero. The initial eight lengths are 32, 48, 64, 96, 128, 192, 256 and 384. Among the others use 621,467 of length 520 and the rest of length 519. Then insert 1,200,000 pairs, each 01 or 10, and finally the reverse-constructed suffix in forward order. These counts sum to precisely n and s.

Every run followed by a zero gains homogeneous height. The resulting height before the pairs more than pays for their $(3/4)^{1200000}$ loss, including any intermediate halving. At a proper boundary inside the suffix the forward prefix multiplier equals $\exp(-\lambda)$ times the remaining reverse multiplier. Even the first two reverse steps give factors 2 and 4, so every such prefix expands. The initial peak at step 5 and the one at step 250 are 245 apart. Thereafter the multiplier stays above five until the last two positions before the endpoint. Hence the imposed [fivefold excursion frequency](Endpoint-defect.md) is met symbolically.

Each independent exchange 01 to 10 contributes a unit modulo M to the forward carry, with consecutive increments in ratio $4/3$. For any nonzero frequency take centered residues of its products with these increments. If all absolute values in 60 consecutive sites were below $M/17$, the consecutive relations $3z'=4z$ would hold over the integers. The last residue would be divisible by $2^{118}>M$, impossible. As in the [shorter construction](Endpoint-defect.md), every group of 60 gives a cosine loss to at most $287/289$, and $2M(287/289)^{20000}<1$. Finite Fourier inversion therefore realizes every residue, including $Dx+2^n$ modulo M. The suffix, x and y remain fixed throughout. This exploits the large growth permitted in the unchecked portion. It supplies no integer orbit spanning the join.


## 4. Reproduction and scope

From the repository root run

~~~sh
g++ -std=c++17 -O3 -Wall -Wextra experiments/inverse_cover.cpp -o /tmp/inverse-cover
/tmp/inverse-cover > /tmp/cover.out
diff -u experiments/inverse_cover_results.txt /tmp/cover.out
python3 experiments/precision_budget.py > /tmp/precision.out
diff -u experiments/precision_budget_results.txt /tmp/precision.out
~~~

The Python check uses the existing rational log bounds and shortened map in odd_density.py and defect_gate.py. It checks the cover counts, construction parameters and inequalities. It also tests both valuations for 36,846 word and endpoint combinations through length 11, including 867 overlapping cases. Run the C++ enumeration to regenerate the cover independently of those totals.

[InverseLift.lean](../lean/ColoredCarry/InverseLift.lean) proves uniqueness of the ternary digit, the odd inverse family and exact realization under supplied bounds and divisibility. The [build and audit](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49635195007/job/152866812356) passed at 38822aa. The numerical estimates, residue cover and Fourier construction above remain paper and computational arguments. Neither a coherent nontrivial cycle nor a divergent trajectory has been constructed or ruled out.
