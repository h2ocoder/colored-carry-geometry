# How many of the eight-state windows can fail?

21 December 2026 · [Overlapping rows](Walsh-windows.md) · [Cost conventions](Recorded-windows.md#1-cost-and-hypotheses) · [Lean](../lean/ColoredCarry/WindowDefects.lean) · [Checks](../experiments/check_window_defects.py) · [Results](../experiments/window_defect_results.json)

**A tensor target for reaching the known cycle.** Observe just the parities of one positive integer orbit. Use a $2\times2\times2$ array to measure each eight-state row's deviation from the binary code of $E_8$. Put the arrays in separate blocks. At two neighboring strides, a sufficiently low cost of representing these tensors would force entry into $1\leftrightarrow2$, even allowing some errors. The criterion handles a possible other positive cycle as well as a nonrepeating orbit.

Here are two versions. All logarithms are binary.

* **Finite.** Let $U_d$ be the number of failed rows among the first $2d$ at stride $d$. Choose $H$ with $x_0+1\le2^H$. It suffices to find $d$ with

$$
      2^{5(U_d+U_{d+1})+1}(H+4)\le5d+H.                        \tag{1}
$$

* **With arithmetic tensor geometry.** At arbitrarily large pairs of neighboring strides require the two-error models in §3, of aggregate wire cost at most $1.49\log\log d$ per tensor. The models allow real Frobenius error $o(\sqrt{\log d})$ and arbitrarily large multiples of a power of two. The [earlier mismatch theorem](Agreement-budget.md) lets us increase the real error to $O(\sqrt{\log d})$ on paper.

The first implication is in Lean. The second uses an external tensor theorem. **No upper construction achieving either condition on every positive start is known here.** The representation keeps a separate label for each row. Its cost can be large even for a parity sequence with a simple formula.

## 1. Each missed check has a limited effect

Write $a_t=x_t\bmod2$. At stride $d$ take $z_u=a_{t+ud}$ for $0\le u<8$, in binary corner order. The index $t$ runs from zero through $2d-1$, always beginning at the original start. In the [perfect-run test](Walsh-windows.md) one could move the start. Here all failed rows count, even those before entry into the cycle.

Interpolate $z$ by the unique binary affine function that agrees at $0,1,2,4$. The residual $B_{d,t}$ is a binary array on the three axes. It has four possible nonzero entries,

$$
\begin{aligned}
 B_{011}&=z_0+z_1+z_2+z_3,&
 B_{101}&=z_0+z_1+z_4+z_5,\\
 B_{110}&=z_0+z_2+z_4+z_6,&
 B_{111}&=z_1+z_2+z_4+z_7 .
\end{aligned}
$$

Compute these sums in $\mathbb F_2$ and take integer representatives zero and one. Exactly the 16 binary affine patterns have $B_{d,t}=0$. These are the rows for which the eight original states divided by $\sqrt2$ lie in the [Construction A lattice](E8-parity-cubes.md).

Let $m_p(N)$ count indices $0\le i<N$ with $a_i\ne a_{i+p}$. For an arbitrary binary stream and $k>0$,

$$
\begin{aligned}
 m_{4d}(5d)&\le5U_d,\\
 m_{4k}(N)&\le5(U_d+U_{d+k})\qquad (N+4k\le5d).                 \tag{2}
\end{aligned}
$$

For each $0\le t<d$ compare the two rows at $t,t+d$. If both pass, the [overlap argument](Walsh-windows.md#1-what-the-overlap-costs) gives $a_i=a_{i+4d}$ at all five indices $i=t+jd$ for $0\le j\le4$. A failed pair costs at most five mismatches. These pairs use each tested row exactly once. For the second bound compare $a_i$ and $a_{i+4k}$ via their common comparison bit $a_{i+4(d+k)}$. Neither comparison is reused as $i$ varies. See `five` and `compare`.

**Sharp factor.** On the positive rational orbit starting at $208/35$, the primitive word is `00001111`. At any odd stride the second set of four bits complements the first. The first face changes parity when its start is advanced by $d$. Exactly one row of each pair fails, so $U_d=d$. At every even stride all rows pass, since the two halves are identical and the first has even weight. Every bit differs from the one four steps later. At odd $d$ and $k=1$ this gives a ratio $(5d-4)/d\to5$ in (2). Arbitrarily long finite pieces of this example occur on integer orbits with varying starts by parity coding.

## 2. Turning failures into an actual return

The finite argument works with any positive odd $q$ in the numerator map $2x_{i+1}=3^{a_i}x_i+qa_i$. Use $x_0+q\le2^H$. Since $x_t+q\le2^{t+H}$, both $x_t$ and $x_{t+p}$ are positive and below $2^{t+H+p}$. Unless they coincide, some parity mismatch at lag $p$ must occur in

$$
                   [t,2t+H+p).
$$

Indeed equality of $L$ branch bits makes the initial difference a multiple of $2^L$. Starting at zero and taking the end of each interval as the next start gives the successive cuts $(2^j-1)(H+p)$. If $x_t\ne x_{t+p}$ for every $t\le N$, then

$$
                 N+H+p<2^{m_p(N)+1}(H+p).
$$

Apply (2) with $p=4k$ and $N=5d-4k$. It follows that

$$
  2^{5(U_d+U_{d+k})+1}(H+4k)\le5d+H
    \quad\Longrightarrow\quad
  x_t=x_{t+4k}\ \text{for some }0\le t\le5d-4k .                \tag{3}
$$

The premise already implies $4k\le5d$. For $q=k=1$, a four-step return means $x_t=1$ or $2$. This proves (1). The Lean statements are `sparse_forces_return` and `sparse_known`. The estimates favor simple constants. For example, the start $4$ has just one failed row at each stride. The inequality first succeeds at $d=2867$, well after one could have detected entry by direct iteration.

Conversely if the known cycle is reached at time $\tau$, then for $d\ge\max(1,\tau)$ the failure count is constant. Continue the alternating parity sequence backwards from time $\tau$. Its own sampled rows are affine. For an earlier time $t$, all but the first sample already agree with that extension. A single changed bit breaks affineness. Thus $U_d$ counts exactly the differences between the initial segment and this alternating extension. For $27$ the entry time is 69 and the count stabilizes at 32.

## 3. Three sites and two errors

Form the integer tensor

$$
              Y_d=\bigoplus_{0\le t<2d} B_{d,t}.
$$

Site $j$ carries the pair consisting of the time label and the $j$-th binary coordinate. The side length is $4d$ and entries with unequal labels are zero. We charge all entries of an approximating tensor, including errors on those zeros. Use the [unit equilateral triangle](Recorded-windows.md#1-cost-and-hypotheses) with $w=3/2$. A product of three pairwise wires of dimensions $a,b,c$ has cost $\log(abc)$, and a sum of products costs $\mathcal C=w\log\sum_i2^{C_i/w}$. Each site may apply a separate algebraic linear map. A zero model costs zero.

**Extraction.** At each of the $U=U_d>0$ active labels choose one corner equal to one. Independently at each site, keep the coordinate of that corner for that label. The restriction is exactly the shared diagonal $D_U=\sum_{i=1}^U e_i^{\otimes3}$. This is the content of `active` and `diagonal`. The maps are coordinate selections. In particular they preserve entrywise congruences and cannot increase Frobenius error.

For exact representation, or integral representation modulo any $M>1$, the minimum cost lies between

$$
                   w\log U\quad\text{and}\quad w\log(4U).
$$

For the upper bound use at most four simple terms for each active block. For the lower bound the selected diagonal forces $U$ slices even for integral lifts over characteristic zero, by the [diagonal contraction argument](Carry-window-tensors.md#3-the-same-array-at-every-prime). Each product of wires supplies at most $(abc)^{2/3}$ slices. This part needs no external tensor theorem.

**Approximate representation.** Allow
$$
 Y_d=Z+G+E,\qquad Z\in 2^{-b}\mathbb Z,\qquad G\in2^Q\mathbb Z
                                                                    \tag{4}
$$
entrywise, with $b\ge0,Q\ge1$ integers, and charge $\mathcal C(Z)$. Take

$$
       \gamma=\log(1+3\|E\|_F/\sqrt U)+b/(b+Q).
$$

For $\gamma<1$, the [December 11 planar comparison, Theorem 1.1](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L234-L277) applied **after** extraction gives

$$
      \mathcal C(Z)\ \ge\
      w\log U-\frac{3\gamma\log U+w\log3}{1-\gamma}.               \tag{5}
$$

The comparison has diameter one, $U^3$ total entries and $\|D_U\|_F=\sqrt U$. The selected error has norm at most $\|E\|_F$. The geometric functional on the selected model is bounded by the original charge by [restriction and direct sums](Recorded-windows.md#1-cost-and-hypotheses). The selected model cannot be zero here, since multiples of $2^Q$ alone miss the diagonal by at least $\sqrt U$ in norm.

**Sufficient target.** Take an unbounded sequence of neighboring pairs $d,d+1$. At each stride $s$ of these pairs require (4), with $b=o(Q)$ and

$$
       \|E\|_F=o(\sqrt{\log s}),\qquad
       \mathcal C(Z)\le1.49\log\log s .                            \tag{6}
$$

Then $U_s=o(\log s)$. Otherwise on a subsequence $U_s\ge c\log s$ for fixed $c>0$. In (5) we have $\gamma=o(1)$, forcing cost at least $(1.5-o(1))\log\log s$. This contradicts (6). Now (1) holds eventually, forcing the known cycle. Any fixed coefficient below $1.5$ works. The converse holds because $U_s$ is bounded after entry, and $Y_s$ itself then costs $O_{x_0}(1)$. These statements are conditional on the external theorem for (5).

## 4. Allowing more error and comparing many strides

Here we distinguish two levels of input. Work on a set of strides tending to infinity, with (4), $b=o(Q)$ and the cost in (6).

* For the smaller error in (6), we have just shown $U_s=o(\log s)$.
* At $\|E\|_F=O(\sqrt{\log s})$ the same proof gives $U_s=O(\log s)$, by taking a subsequence with $U_s/\log s\to\infty$ if necessary. For the conclusions below at this larger error we use the manuscript's [uniform mismatch estimate in §14](Agreement-budget.md#3-individual-trajectories-and-primitive-cycles). This is a paper argument using the Subspace Theorem.

**Nonrepetition.** On a fixed nonrepeating orbit there can be at most $D^{o(1)}$ such strides in $[D,2D)$. More precisely for every fixed $\delta>0$ and all large $D$, two such strides must be more than $D^{1-\delta}$ apart. For the first level this follows directly from (3). For the second, if $s,s+k$ have $1\le k\le D^{1-\delta}$, then (2) gives $m_{4k}(D)=O(\log D)$, whereas §14 gives $m_{4k}(D)/\log(D/(4k))\to\infty$. This is impossible. Counting separated points proves the claim.

**Eventual periodicity.** On a fixed periodic tail of least period $P$, the strides admitting these models are, for all large $s$, exactly the multiples of the number $m$ in the [stride table](Walsh-windows.md#2-from-a-match-to-a-period). For such strides only a bounded transient can contribute failures. For any other stride residue modulo $P$, some row in each full period of the tail fails, so $U_s\gg_P s$ and (5) rules out these models. Equivalently one can fix $Q=\lceil\log s\rceil$, $b\le\sqrt Q$ and $\|E\|_F\le\sqrt{\log s}$ to define membership at each stride.

For $q=1$ this gives a three-way test. In dyadic intervals the fraction of strides admitting the last fixed thresholds tends to one on the known cycle, $1/m\le1/2$ on any other cycle, and zero in the nonrepeating case. On a different cycle $m=1$ would imply $P\mid4$, impossible. The [$208/35$ example](#1-each-missed-check-has-a-limited-effect) attains $1/2$ for rational starting data. If one also accepts the [conditional lower bound on rational shift rank](Cycle-rank-certificate.md) for nontrivial integer cycles, then $P\ge4\,816\,416$ there and $1/m\le4/P$. No period bound is needed for the consecutive-pair criterion.

**Limits.** At the larger error scale with an unspecified constant, if $U_s=O(\log s)$ one can already put $Z=G=0$ and take $E=Y_s$, since $\|Y_s\|_F^2\le4U_s$. Thus this version explicitly measures the difficulty of establishing sparse failures. It gives no automatic saving from the formula for each cube. A useful independent estimate would have to exploit correlations on the specific integer orbit. See the [program](../experiments/check_window_defects.py) for exhaustive local checks, finite stride pairs, sharpness and the exact samples used above.

## 5. How much of the orbit the tensors retain

One can quantify the obstacle to a cheap model. In this section rank means **rank of the binary observation map** sending a parity word to all entries of the two residual tensors. This differs from the tensor rank of a particular output.

**Recovery theorem.** For $1\le d<e$ put $g=\gcd(d,e)$. On parity words of length $9e$, the nullity of the linear map $a\mapsto(Y_d,Y_e)$ over $\mathbb F_2$ is

$$
                     3\max\{g,e-2d\}.                           \tag{7}
$$

If $e\le2d+g$, the kernel consists exactly of the restrictions of $4g$-periodic words with even weight on each quadruple $i,i+g,i+2g,i+3g$ for $0\le i<g$. In particular, at neighboring strides the two tensors together lose **exactly three bits**. Their full entries and the first three parities determine the entire length-$9(d+1)$ word. This concerns the tensors from the original start. The failure counts by themselves do not suffice.

**Proof.** Identify coefficient rows of binary linear forms with polynomials in $z$, coefficient $j$ pairing with $a_j$. The checks for one stride $s$ all vanish exactly when

$$
             a_i+a_{i+s}+a_{i+2s}+a_{i+3s}=0
             \qquad (0\le i<6s).                                \tag{8}
$$

Indeed the overlap calculation gives the first $s$ faces and equality at lag $4s$ for the first $5s$ comparisons. Subtracting successive faces spaced by $s$ recovers those comparisons, in both directions. The checks and (8) have the same kernel and thus the same row space. This space is exactly the multiples of $f_s=(1+z^s)^3$ of degree $<9s$, of dimension $6s$.

Since $\gcd(f_d,f_e)=f_g$, including multiplicities in characteristic two, their least common multiple has degree $3(d+e-g)$. The intersection of the two row spaces consists of its multiples of degree $<9d$. Its dimension is $\max(0,9d-3(d+e-g))$. Subtracting the dimension of the sum from $9e$ gives (7). When the nullity is $3g$, solutions of the recurrence $f_g$ throughout the word lie in both kernels by polynomial divisibility. They already have dimension $3g$. By (8) they have the asserted form. The gcd identity follows from the Euclidean algorithm on $z^s-1$, before cubing.

**A counting check.** At a single stride $d$, split the $9d$ bits into $d$ tracks of nine bits each, according to time modulo $d$. On one track eight words pass both rows, each individual row passes on 32 words and all 512 possibilities are equally frequent over a complete dyadic residue system. Thus at a uniform starting residue modulo $2^{9d}$,

$$
                \mathbb E[z^{U_d}]=\left(\frac{1+6z+57z^2}{64}\right)^d.
$$

At adjacent strides, (7) gives at most eight preimages per pair of tensors. Each failed row has at most 15 possible nonzero residuals. At a uniform starting residue modulo $2^{9(d+1)}$ this gives

$$
 \Pr[U_d+U_{d+1}\le u]\ \le\
   \frac8{2^{9(d+1)}}\sum_{j=0}^{u}\binom{4d+2}{j}15^j.
$$

There are exactly eight preimages of the zero pair. Thus for $0\le u=o(d)$ the probability is $2^{-9d+o(d)}$. For each *fixed* seed reaching the known cycle the two counts are eventually bounded. A proof using this strategy has to distinguish the fixed small start from a random lift to the increasingly long parity cylinder.

Formula (7) and the counting estimates are paper results. The [binary elimination check](../experiments/check_window_defects.py) constructs the actual measurement rows from unit inputs, checks all 2,016 pairs $1\le d<e\le64$ and checks the nine-bit distribution exhaustively.
