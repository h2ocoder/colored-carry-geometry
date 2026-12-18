# Colored Carry Geometry

**Colored Carries and the Geometry of Periodic Points in an Eisenstein Extension of the Collatz Map**

An AI-assisted working research manuscript exploring periodic points of a three-color extension of the shortened Collatz map. It grew out of the [Collatz research project](https://github.com/h2ocoder/collatz). The results are mathematical proofs on paper and reproducible finite computations, not a proof of the Collatz conjecture. Independent review, a fuller novelty check, and confirmation of author attribution are still needed.

[LaTeX source](paper/colored_carry_geometry.tex) · [Experiment](experiments/colored_carry_experiments.py) · [Results](experiments/colored_carry_results.json)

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

To rebuild the PDF, run the following with a standard LaTeX installation (including TikZ):

```bash
cd paper
latexmk -pdf colored_carry_geometry.tex
```

The share figure is generated from exact word data; regenerate it with `python3 media/make_share_graphic.py` (requires matplotlib and numpy).

## Status and scope

- Draft 0.3 (December 14, 2026); mathematical review welcome.
- Lean kernel replay covers the discrete subcritical return theorem for fixed odd denominators, the expanding line, complementary scalar periodicity, rational block returns, finite visit counts, uniform distortion and the divergence of the multiplier under nonrepetition. See the [research log and backlog](research/Backlog.md) for commands, remaining paper proofs and counterexamples.
- [Residue operators and visits](research/Residue-operators-and-visits.md) distinguish exact averaging from deterministic exclusions. Save the [standalone HTML explorer](experiments/visit_explorer.html) locally or run `python3 experiments/visit_exclusions.py 27 16 32 41 54`.
- [Paired parity windows](research/Paired-windows.md) give a paper proof of a power saving below the single-window entropy exponent for late targets. The finite identities have [Lean proofs](lean/ColoredCarry/PairedWindows.lean). The asymptotic proof uses Evertse's theorem and remains open to independent review.
- [Return images](research/Height-and-return-images.md) and the [ternary height operator](research/Ternary-height-operator.md) bound the union of all targets ever visited from a bounded class of starts. The explorer includes an exact graph of first returns to the first million and a slider for narrowing the starting class.
- [Ranked valley estimates](research/Ranked-valleys.md) and [fixed-window propagation](research/Valley-windows.md) give necessary conditions on hypothetical cycles and low-growth prefixes. The [current status](research/STATUS.md) distinguishes the paper arguments from the discrete Lean lemmas.
- [Collapse and prime modes](research/Collapse-and-prime-modes.md) asks whether the iteration has a counterpart of gravity-induced collapse. One step is the operator that forms $n$ and $3n+1$ together and keeps the branch divisible by 2. With the parity word kept as a record, a superposition of $a$ and $b$ stays coherent for exactly $v_2(a-b)$ steps. The comparison with Penrose's proposal is an analogy of form, and no statement in it concerns a single orbit. Run `python3 experiments/collapse_prime_modes.py`.
- No claim of priority for the generalized map, affine certificates, or the classical cycle formula. The face classification and edge-count formula are the focus of this note.
- Neither exclusion of nontrivial positive scalar cycles nor exclusion of divergent scalar orbits has been established.
- The manuscript acknowledges AI assistance. Author attribution and licensing should be confirmed by the project owner before formal publication; this package does not select a license on their behalf.

## Related literature

- R. Terras, *A stopping time problem on the positive integers* (1976), [DOI](https://doi.org/10.4064/aa-30-3-241-252).
- J. C. Lagarias, *The set of rational cycles for the 3x+1 problem* (1990), [DOI](https://doi.org/10.4064/aa-56-1-33-53).
- S. Kionke, *A geometric approach to divergent points of higher dimensional Collatz mappings*, Monatsh. Math. 182 (2017), [arXiv](https://arxiv.org/abs/1511.05893).
- M. Siegel and R. O'Dwyer, *Almost-Boundedness of Collatz-Type Maps on Number Rings via Archimedean Methods* (2026), [arXiv](https://arxiv.org/abs/2609.33018).

The manuscript contains additional references.
