# Colored Carry Geometry

**Colored Carries and the Geometry of Periodic Points in an Eisenstein Extension of the Collatz Map**

An AI-assisted working research manuscript exploring periodic points of a three-color extension of the shortened Collatz map. It grew out of the [Collatz research project](https://github.com/h2ocoder/collatz). The results are mathematical proofs on paper and reproducible finite computations, not a proof of the Collatz conjecture. Independent review, a fuller novelty check, and confirmation of author attribution are still needed.

[LaTeX source](paper/colored_carry_geometry.tex) · [Experiment](experiments/colored_carry_experiments.py) · [Results](experiments/colored_carry_results.json) · [Arithmetic tensor geometry and E8](#arithmetic-tensor-geometry-and-e8) · [Interactive lattice explorer](experiments/e8_explorer.html)

![Two exact carry triangles: boundary and interior periodic points](media/carry-triangles.svg)

A typeset PDF and PNG can be generated from the included source and figure script (see Reproduce below).

## Main result

Let $\omega=e^{2\pi i/3}$ and let $F$ be the map on the Eisenstein integers $\mathbb Z[\omega]$ which halves points congruent to zero modulo 2, and otherwise applies $(3z+u)/2$, with $u\in\{1,\omega,\omega^2\}$ the representative congruent to $z$ modulo 2.

Fix a binary itinerary of length $k$ with $s>0$ nonzero positions $j_0<\cdots<j_{s-1}$. Set

$$h_i=3^{s-1-i}2^{j_i},\qquad H=\sum_i h_i,\qquad D=2^k-3^s.$$

Partition the weights into the three labeled correction colors, with sums $A,B,G$ (so $A+B+G=H$). The unique rational periodic candidate is

$$z=\frac{(A-G)+(B-G)\omega}{D}.$$

Its barycentric coordinates in the triangle with vertices $H/D$, $\omega H/D$, and $\omega^2H/D$ are $(A/H,B/H,G/H)$. Each coloring gives a distinct candidate. It is an actual lattice periodic point with the prescribed itinerary precisely when

$$A\equiv B\equiv G\pmod{|D|}.$$

- **Vertices:** monochromatic words, corresponding to scalar periodic points.
- **Open edges:** two-color words, which project onto scalar periodic orbits. If $D>0$, such an integral edge point implies a nontrivial positive scalar Collatz cycle.
- **Interior:** three-color words, which may produce integral periodic points even when the same binary itinerary has no scalar periodic point.

The manuscript also derives an exact subset-sum formula for the number of integral edge candidates, proves a cubic sector-polarity theorem, and proves that off-axis lattice trajectories cannot merge into the scalar axes. The two-color projection is a necessary implication, **not** an existence theorem for positive two-color cycles.

## Exact examples

| Binary itinerary | $D$ | Integral vertices | Integral open-edge points | Integral interior points |
| --- | ---: | ---: | ---: | ---: |
| `110` | -1 | 3 | 6 | 0 |
| `11101010` | 13 | 0 | 0 | 6 |

These are marked periodic points for the specific word, not counts of primitive cycles. The second row illustrates how three-color cycles can occur without a corresponding scalar periodic point. Its vertex denominator is 13 and total carry is 283, so no boundary point is integral.

## Arithmetic tensor geometry and E8

[Section 24 of the manuscript](paper/colored_carry_geometry.tex#L4497) studies two distinct obstacles to a Collatz proof. The [original observation tensor](research/Arithmetic-tensor-observations.md) records three labels on selected states. Here the indices follow the ordered computation on a single orbit. The exact return test is elementary. The quantitative estimates with simultaneous real and divisibility errors use the cited preprints.

**Can an orbit avoid every return?** The [carry-window test](research/Carry-window-tensors.md) records the input bits and incoming carries of each shortened step. Put the records at times $i+j$ in column $j$ for $0\le j\le k$. After $B(k)=k(k+3)/2$ steps, dependence over any one field forces $x_k$ onto a cycle. The [Lean proof](lean/ColoredCarry/ReturnTime.lean) also works for lag-two differences at $B(k+2)$ steps.

[Recording each delay at two tensor sites](research/Recorded-windows.md) gives a quantitative target. With $R=k+1$ and lag two, the minimum aggregate wire cost of an integral model modulo any fixed integer greater than one is

| Eventual behavior of a fixed positive start | Cost on a unit equilateral triangle as $R$ grows |
| --- | --- |
| Enters $1\leftrightarrow2$ | bounded |
| Enters another cycle | $\log_2 R+O(1)$ |
| Never repeats | exactly $\tfrac32\log_2 R$ |

An independent saving below the last row along unbounded widths would force a return. The [approximate version](research/Carry-window-tensors.md#4-what-arithmetic-tensor-geometry-adds-with-errors) tolerates simultaneous real and dyadic errors. The [closing matrix](research/Closing-transport.md) already has a cheap residue model for failing words too. A useful bound must exploit further information about the input.

A second construction [adds the two delays](research/Sums-of-delays.md). Its exact modular cost depends on the shortest recurrences at the prime powers in the modulus, even when a prime divides the period. On [six rational cycles of period 120](research/Primitive-frequency.md) the required order falls from 88 to 30 modulo the reduced denominator. On [twelve others](research/Split-pairs.md) it falls to 32. All eighteen return to 88 modulo the square. The [general bound at period $8pr$](research/Squared-denominators.md) shows the cost gap grows as both prime lengths grow. Integer orbits have denominator one, so this saving does not transfer directly. The [approximation theorem](research/Approximate-sums.md) gives a target for integer orbits allowing total real error $\sqrt{m(2m-1)}/8$ on two $m$-way delays.

**Can a different positive cycle occur?** Under a missing three-way interaction, eight shifted states on a grid have the [extended Hamming parity code of E8](research/E8-parity-cubes.md). With missing coordinate $111$, one Collatz step forbids the complementary parity mask. [Adding opposite states](research/Opposite-points.md) gives a different missing coordinate, $011$, and a [Lean-verified frequency test](lean/ColoredCarry/OppositeFrequency.lean). The $111$ exclusion enters a [three-prime argument](research/Three-shifts.md) and a [rank certificate](research/Cycle-rank-certificate.md). The proposed bound is at least **4,816,416 independent rational shifts** of a positive cycle of minimum at least $2^{71}$. Applying it to every nontrivial positive integer cycle uses [Bařina's verification](https://doi.org/10.1007/s11227-025-07337-0). This estimate includes a contribution from [alternating quarters](research/Quarter-spectrum.md). The full three-prime proof and the numerical bound are outside the Lean audit. A separate calculation using just the two-shift lemma gives 53,833 under the same minimum hypothesis.

A [short-sum argument](research/Block-sums.md) gives an upper bound on the number of independent shifts of the **block boundaries** when the carries lie in a short arithmetic progression. It strengthens the original [block clock](research/Block-clock.md) estimate for hypothetical integer cycles. [Lean](lean/ColoredCarry/BlockSums.lean) verifies the underlying count.

**Can the lattice say anything before we know a cycle exists?** The [single-orbit test](research/Walsh-windows.md) takes eight samples spaced $d$ steps apart and moves the window by one. If $2d$ consecutive windows have affine parity, starting by step $4d$, the initial and final states of a $4d$-step segment agree modulo $2^{5d}$. When $3^{8d}(x_0+1)\le 2^{13d}$, they coincide. Two consecutive strides passing both tests certify entry into $1\leftrightarrow2$. [Lean](lean/ColoredCarry/LatticeRuns.lean) proves both directions of the unbounded-stride criterion. The unresolved step is forcing the runs for every positive start. [Try 27 at stride 18](experiments/e8_explorer.html#integer) or 1171 at stride one to see how a parity match can fall short.

**How much failure can we allow?** Subtract the binary affine interpolation from each of the first $2d$ rows, making one $2\times2\times2$ tensor per row. The [direct sum of these tensors](research/Window-defects.md) links E8 to the planar comparison. At two neighboring strides, a [finite inequality in Lean](lean/ColoredCarry/WindowDefects.lean) bounds how many failed rows still guarantee the known cycle. A sufficient approximate target on arbitrarily large neighboring strides is cost at most $1.49\log_2\log_2 d$ and real error $o(\sqrt{\log_2 d})$ with the precision in the note. The [recovery calculation](research/Window-defects.md#5-how-much-of-the-orbit-the-tensors-retain) shows that the two tensors retain all but three bits of the observed word. Deriving that saving for each seed remains open.

**What does the lattice predict?** At a [switch of parity masks](research/Walsh-switches.md), three Walsh coordinates vanish, leaving a $D_5$ section of E8. A fourth tells us exactly when the mask must leave the two directions and the constant mask. For $101\to110$ in the first example, that coordinate is $40\,595\,184=2^4\cdot2\,537\,199$. The next four masks starting at the switch are $110,110,101,101$, then $100$ appears. A [tensor of differences between paired corners](lean/ColoredCarry/SwitchTensor.lean) through this exit requires five slices modulo two even if all later sums are free. The same five differences vanish modulo nine. For the full cycle the [order at powers of two](research/Dyadic-cycles.md) jumps from 29 modulo four to 61 modulo eight.

![The same 240 E8 roots with the two Walsh zeros on the left and the synchronized correction triples on the right](media/e8-sections.svg)

[Explore both E8 sections](experiments/e8_explorer.html) by opening the HTML file locally. Step through any of the eighteen period-120 cycles, change the cube corners, jump to the predicted exit and vary the modulus. Switch to **Three colorings** to inspect the joint correction roots. Choose **Test your own orbit** under **Eight states** to check the single-orbit test at any positive start of up to 120 digits.

The eight steps of `11101010` have weight five, impossible for the binary code. A [second E8 construction](research/E8-carries.md) uses three colorings of *any* length. Their corrections are 27 roots in an E6 section. In the eight-step example all three close while the scalar carry fails. The rank goes from two to three when the scalar row is appended.

## Infinite itineraries

Sections 7 and 8 connect the Hausdorff dimension of a binary fiber with rational periodicity. Only the six Weyl permutations fixing zero preserve rationality globally among the 24 individual letter permutations. The simultaneous height estimate quantifies how closely two rational scalar starts can follow complementary codes from the expanding line. It leaves open which of the two infinite codes has irrational scalar realization.

The [shift-count note](research/Shift-counts-and-periods.md) gives the scalar counting argument and rational period criterion. A nonrepeating scalar trajectory must have $3^{s_n}/2^n$ tending to infinity, where $s_n$ counts odd steps. The manuscript strengthens this to inverse-power summability on paper and constructs a critical binary code satisfying that test whose scalar realization is irrational. These conditions do not settle Collatz.

## Reproduce

The core experiments use only the Python 3 standard library (Python 3.8+):

```bash
python3 experiments/colored_carry_experiments.py > reproduced.json
diff -u experiments/colored_carry_results.json reproduced.json
```

The script exhaustively enumerates the stated cells, verifies every accepted word by direct iteration, and tests the finite two-color lift criterion. The recorded output was reproduced exactly during packaging.

Use Python 3.9+ for the tensor and lattice calculations. The rank search also needs GCC or Clang with C++17 and unsigned 128-bit integers. Run `python3 experiments/verify_carry_tensors.py --cross-check` to compare all thirteen new outputs and the original census. Append `--numerical` for the optional NumPy checks. The following commands run individual examples.

```bash
python3 experiments/carry_window.py 3 --delay 6
python3 experiments/delay_sums.py --seed 3 --delay 6 --modulus 72
python3 experiments/primitive_frequency.py --first 100 --second 10000
python3 experiments/opposite_points.py --common 10100 --split 100
python3 experiments/e8_carries.py 11101010 --colors 01102 12210 20021
python3 experiments/cycle_rank_certificate.py --cross-check
```

[Research status](research/STATUS.md) links the checks and [formalization notes](research/FORMALIZATION.md) give the local Lean commands. The E8 projection is generated with `python3 media/make_e8_plane.py`.

To rebuild the PDF, run the following with a standard LaTeX installation (including TikZ):

```bash
cd paper
latexmk -pdf colored_carry_geometry.tex
```

The share figure is generated from exact word data; regenerate it with `python3 media/make_share_graphic.py` (requires matplotlib and numpy).

## Status and scope

- Draft 0.3, research branch of December 21, 2026. Mathematical review welcome.
- Lean kernel replay covers the discrete subcritical return theorem for fixed odd denominators, the expanding line, complementary scalar periodicity, rational block returns, finite visit counts, uniform distortion and the divergence of the multiplier under nonrepetition. See the [research log and backlog](research/Backlog.md) for commands, remaining paper proofs and counterexamples.
- [Residue operators and visits](research/Residue-operators-and-visits.md) distinguish exact averaging from deterministic exclusions. Save the [standalone HTML explorer](experiments/visit_explorer.html) locally or run `python3 experiments/visit_exclusions.py 27 16 32 41 54`.
- [Paired parity windows](research/Paired-windows.md) give a paper proof of a power saving below the single-window entropy exponent for late targets. The finite identities have [Lean proofs](lean/ColoredCarry/PairedWindows.lean). The asymptotic proof uses Evertse's theorem and remains open to independent review.
- [Return images](research/Height-and-return-images.md) and the [ternary height operator](research/Ternary-height-operator.md) bound the union of all targets ever visited from a bounded class of starts. The explorer includes an exact graph of first returns to the first million and a slider for narrowing the starting class.
- [Ranked valley estimates](research/Ranked-valleys.md) and [fixed-window propagation](research/Valley-windows.md) give necessary conditions on hypothetical cycles and low-growth prefixes. The [current status](research/STATUS.md) distinguishes the paper arguments from the discrete Lean lemmas.
- No claim of priority for the generalized map, affine certificates, or the classical cycle formula. The face classification and edge-count formula are the focus of this note.
- Neither exclusion of nontrivial positive scalar cycles nor exclusion of divergent scalar orbits has been established.
- The manuscript acknowledges AI assistance. Author attribution and licensing should be confirmed by the project owner before formal publication; this package does not select a license on their behalf.

## Related literature

- OpenAI, [*Arithmetic tensor geometry*](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L234-L277), December 11, 2026, Theorem 1.1.
- OpenAI, [*Simultaneous adelic comparison and arithmetic tensor geometry*](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L165-L250), December 14, 2026, Theorem 1.3.
- R. Terras, *A stopping time problem on the positive integers* (1976), [DOI](https://doi.org/10.4064/aa-30-3-241-252).
- J. C. Lagarias, *The set of rational cycles for the 3x+1 problem* (1990), [DOI](https://doi.org/10.4064/aa-56-1-33-53).
- S. Kionke, *A geometric approach to divergent points of higher dimensional Collatz mappings*, Monatsh. Math. 182 (2017), [arXiv](https://arxiv.org/abs/1511.05893).
- M. Siegel and R. O'Dwyer, *Almost-Boundedness of Collatz-Type Maps on Number Rings via Archimedean Methods* (2026), [arXiv](https://arxiv.org/abs/2609.33018).

The manuscript contains additional references.
