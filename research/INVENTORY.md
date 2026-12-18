# Mathematical inventory: manuscript claims versus Lean

**Started 18 December 2026.** Verified source state for everything marked Verified below:
the last commit listed in the table of §1, on branch `claude/practical-lamport-lrskkm` (local
build and axiom audit, commands in §1). Commits not listed there add documentation only.

This file is the entry point for a new reader or a new agent. It answers, for the manuscript
`paper/colored_carry_geometry.tex` (4,935 lines, 89 theorem/lemma/corollary environments):
what is a kernel-checked Lean theorem, what is only argued on paper, what depends on an
external theorem or an unchecked computation, and what differs between the manuscript
wording and the Lean statement. The per-claim detail (statement, hypotheses, dependencies,
proof check, Lean names, 271 entries) is in the four files of [`audit/`](audit/):

| File | Manuscript lines | Entries |
|---|---|---|
| [`audit/manuscript-L0034-0763.md`](audit/manuscript-L0034-0763.md) | 34–763 | 45 |
| [`audit/manuscript-L0764-1632.md`](audit/manuscript-L0764-1632.md) | 764–1632 | 72 |
| [`audit/manuscript-L1633-2862.md`](audit/manuscript-L1633-2862.md) | 1633–2862 | 68 |
| [`audit/manuscript-L2863-4935.md`](audit/manuscript-L2863-4935.md) | 2863–4935 | 86 |

Those files were written by independent reviewers who compared manuscript statements with Lean
theorem statements (not with `STATUS.md` or `FORMALIZATION.md`). They did not run Lean; their
statuses are relative to the modules that existed when they read the source (the "audit
baseline", essentially the 48 modules of `main` at `db7fecd`). This file records the status
after the formalization work of 18 December and is the authority where the two differ.

Nothing here proves or claims to prove the Collatz conjecture, and nothing here establishes that
the manuscript's interpretation of its results is correct: a green build shows that the stated
Lean theorems follow from Lean's axioms, no more.

## 1. Verification record

Toolchain: Lean `leanprover/lean4:v4.35.0-rc3`, Mathlib `v4.35.0-rc3`, project `lean/`.
Commands, run from `lean/` on a clean checkout of the stated commit:

~~~bash
lake exe cache get
~~~

~~~bash
lake build
~~~

~~~bash
lake env lean Audit.lean
~~~

`Audit.lean` prints, for every declaration of every `ColoredCarry` module, an error if it depends
on an axiom outside `[propext, Classical.choice, Quot.sound]`, and the number of declarations
checked. Source escape scan (expected to print three comment-only hits):

~~~bash
grep -rn -E 'sorry|admit|axiom|native_decide|unsafe|implemented_by|@\[extern' ColoredCarry/ Audit.lean ColoredCarry.lean
~~~

| Commit | Change | `lake build` | `Audit.lean` |
|---|---|---|---|
| `1616d4d` | baseline: `main` (`db7fecd`) merged into the branch | 1,222 jobs, success | 2,088 declarations, all within the three axioms |
| `6eea3d8` | `EdgeCount.lean` | 1,223 jobs | 2,235 |
| `1ac6b59` | `CriticalDimension.lean` | 2,108 jobs | 2,341 |
| `9cf9b06` | `RationalTransport.lean`, `CriticalRational.lean` | 2,243 jobs | 2,496 |
| `52f9b6f` | `Weyl.lean` | 2,244 jobs | 2,569 |
| `a60aacb`, `f61a4c4` | `InteriorCount.lean`, `TriangleFaces.lean` (verified together at `f61a4c4`) | 3,254 jobs | 2,876 |
| `7d9e052` | `FaceCount.lean` | 3,255 jobs | 2,921 |
| `8cdcf89` | `EisensteinComplex.lean` | 3,256 jobs | 2,956 |
| `6d87537` | `HeightBound.lean`, `Examples.lean` | 3,258 jobs | 3,103 |

The job count jumps when a module first imports a part of Mathlib that was not needed before
(real analysis at `1ac6b59`, p-adic numbers at `9cf9b06`, convexity at `f61a4c4`); it is not a
measure of mathematical content. Declaration counts include definitions, auxiliary lemmas,
instances and compiler-generated declarations; they are **not** counts of manuscript theorems.
Declarations added on 18 December: `EdgeCount` 147, `CriticalDimension` 106,
`RationalTransport` 152, `CriticalRational` 3, `Weyl` 73, `InteriorCount` 96, `TriangleFaces` 211,
`FaceCount` 45, `EisensteinComplex` 35, `HeightBound` 93, `Examples` 54
(total 1,015 = 3,103 − 2,088).

The baseline build also settles the four declarations that the older logs still list as
candidates awaiting CI (`mem_integralRelabeledEdgePoints_iff`, `integralRelabeledEdgePoints_card`,
`integralRelabeledEdgePoints_card_zeroResidue`, `integralRelabeledEdgePoints_disjoint`): they are
in the 2,088 audited declarations.

Not established: an independent kernel replay (e.g. with an external checker), tests, or a
re-run of the repository's GitHub workflow. The workflow file triggers only on pushes to
`research/su3-weight-lattice`, so pushes to this branch do not start CI.

## 2. Status classes

| Class | Meaning here |
|---|---|
| **Verified** | A Lean theorem whose statement matches the manuscript claim, in the build of §1. Any difference of encoding is named. |
| **Partial** | Lean proves a strictly weaker statement, a special case, or named steps of the proof. What is missing is stated. |
| **Paper-only** | Proof exists only in the manuscript or a research note. An auditor has read it unless noted. Not machine-checked. |
| **Conditional** | The claim depends on a named external theorem or on a computation that is not kernel-checked. |
| **Candidate** | Lean source exists but has not passed the full build and axiom audit. |
| **Gap** | A step of the written proof is missing or unjustified. |
| **False** | A counterexample to the statement as written is known. |

No entry is currently classed Gap or False. That is a statement about what four careful readings
found, not a certificate: the Paper-only and Conditional proofs have not been machine-checked.

Encoding conventions that every "Verified" below relies on:

- Eisenstein integers are `Point := ℤ × ℤ` with `(a, b) ↔ a + bω`. The ring `ℤ[ω]`, the field
  `𝔽₄ = E/2E` and the completion `E₂ = ℤ₂[ω]` are **not constructed**. The link to the complex
  plane is `toEis (a, b) = a + b·eisOmega : ℂ` with `eisOmega = exp(2πi/3)` (`eisOmega_eq_exp`,
  `toEis_injective`).
- "Rational point of `E₂`" is encoded as a pair in `ℚ × ℚ` with odd reduced denominators
  (`OddDen₂`); `oddDen_iff_padic_norm_le_one` proves that odd denominator is the same as 2-adic
  integrality. Fixed-denominator forms use integer numerators (`numeratorStep q`, `scalarStep q`).
- "Periodic point with itinerary `w`" always means a marked return `F^k x = x` along the word `w`
  of length `k` (`coloredFollows w x x`), never a primitive cycle.
- A colored word is `List CarryColor`; its binary itinerary is `colorBinaryMask`; `s` is
  `colorOddCount w` / `colorMaskCount b`; `D` is `colorDenom w` / `maskDenom b`; `H` is
  `colorWeightSum w` / `maskTotal b`; the weights `h_i` are `maskWeight b i`.

## 3. Results verified on 18 December (exact declarations)

### 3.1 `cor:count` — exact vertex, edge and interior counts (manuscript 92–105)

Status: **Verified**, with the hypothesis `s > 0` explicit and with "integral candidates"
counted as distinct integer points returning along the fixed binary word.

Lean (`EdgeCount.lean`, `InteriorCount.lean`, `FaceCount.lean`), for `b : List Bool`:

~~~lean
theorem integralVertexPoints_card (b : List Bool) (hs : 0 < colorMaskCount b) :
    (returnPointsWithSupport b 1).card =
      if ((maskDenom b).natAbs : ℤ) ∣ maskTotal b then 3 else 0
theorem integralEdgePoints_card (b : List Bool) (hs : 0 < colorMaskCount b) :
    (returnPointsWithSupport b 2).card =
      if ((maskDenom b).natAbs : ℤ) ∣ maskTotal b then 3 * (maskZeroCount b - 2) else 0
theorem integralInteriorPoints_card_partitions (b : List Bool) :
    (integralInteriorPoints b).card = (interiorPartitions b).card
theorem integralInteriorClass_six_dvd (b : List Bool) :
    6 ∣ (returnPointsWithSupport b 3).card
theorem integralReturnPoints_card (b : List Bool) (hs : 0 < colorMaskCount b) :
    (integralReturnPoints b).card =
      (if ((maskDenom b).natAbs : ℤ) ∣ maskTotal b then 3 + 3 * (maskZeroCount b - 2) else 0)
        + (integralInteriorPoints b).card
~~~

Supporting statements that fix the meaning of the objects:

- `maskZeroCount b` is the manuscript's `Z_w`: the number of `S ⊆ range s` with
  `|D| ∣ Σ_{i∈S} maskWeight b i` (`maskZeroSubsets`, `mem_maskZeroSubsets_iff`), and
  `maskWeight b i = 2^(j_i) · 3^(s−1−i)` with `j_i` the position of the `i`-th one
  (`maskPositions`, `edgeMaskWeights_getD`). The older Boolean-list count is identified with it by
  `edgeZeroResidueChoices_card`.
- `mem_integralReturnPoints_iff_orbit`: for `b ≠ []`, `x ∈ integralReturnPoints b ↔
  orbit x b.length = x ∧ (List.range b.length).map (code x) = b`. So the counted set is exactly
  the set of integer points that return after `k` steps of the actual map with binary itinerary `b`.
- `returnPointsWithSupport b n` is the subset whose colored word uses exactly `n` nonzero colors;
  the three classes are pairwise disjoint and exhaust the returns
  (`returnPointsWithSupport_disjoint`, `integralReturnPoints_eq_union`,
  `integralReturnPoints_card_classes`).
- The three edges: `returnWordsWithSupport_two`, `integralEdgePoints_pairwise_disjoint`
  (explicit relabelings `edgePermA`, `edgePermB`, `edgePermC`).
- The vertices are `(m, 0)`, `(0, m)`, `(−m, −m)` with `H = D·m`
  (`mem_returnPointsWithSupport_one_iff`).
- `interiorPartitions b` is the set of ordered triples of pairwise disjoint nonempty index sets
  covering `range s` whose three weight sums are congruent modulo `|D|`
  (`mem_interiorPartitions_iff`, `mem_interiorPartitions_iff_modEq`), and
  `interiorPartitions_card_eq_six_mul` exhibits the factor six.
- Geometric form (`FaceCount.lean`): `ncard_vertexReturns`, `ncard_openEdgeReturns`,
  `ncard_interiorReturns`, `integralReturnPoints_eq_faces` state the same counts for the sets of
  returning points lying at the vertices, in the open edges and in the interior of the real
  triangle; the bridge is `mem_returnPointsWithSupport_one_iff_vertex`, `_two_iff_openEdge`,
  `_three_iff_interior`.

Limits. `s > 0` is necessary: for `s = 0` the triangle is the single point `0` and the vertex
count is 1, not 3 (`openSegment_criterion_fails_of_colorOddCount_eq_zero` and the other `s = 0`
lemmas in `TriangleFaces.lean`). The counts are of starting points for a fixed binary word, as
the manuscript says, not of primitive cycles. The generating-function reformulation (manuscript
106–110) is Paper-only. Table `tab:counts` and the worked examples (137–175) are not
kernel-checked (they were reproduced by independent scripts; evidence only).

### 3.2 `thm:triangle` — carry triangle and face classification (manuscript 71–90)

Status: **Verified**, clause by clause, in the encodings `ℚ(ω) ↔ ℚ × ℚ` (candidate), `ℝ × ℝ`
and `ℂ` (convex geometry). Hypothesis `0 < colorOddCount w` is explicit wherever the manuscript
needs `s > 0`.

| Clause | Lean |
|---|---|
| unique candidate `z = ((A−G) + (B−G)ω)/D` (the unique solution of the closing equation obtained from `eq:cert` with `x = y`) | `coloredRationalCandidate`, `coloredRationalCandidate_closes`, `coloredRationalCandidate_iff` (`Rational.lean`) |
| candidates of different colorings are distinct | `coloredRationalCandidate_inj`, `colorCarry_inj` |
| candidates lie in `Δ_w = conv{H/D, (H/D)ω, (H/D)ω²}` | `carryTriangle`, `coloredRealCandidate_mem_carryTriangle`; complex form `complexCarryTriangle`, `eisPlane_image_carryTriangle` |
| candidate is an integer periodic point with the itinerary iff `A ≡ B ≡ G (mod |D|)` | `colored_return_iff`, `colored_integral_return_iff`, `colored_partition_return_iff`, `colored_partition_return_pairwise_iff` (`Entropy.lean`) |
| vertex ↔ one color, relative interior of an edge ↔ two, interior ↔ three | `coloredRealCandidate_eq_vertex_iff'`, `coloredRealCandidate_mem_openSegment_iff`, `coloredRealCandidate_mem_interior_iff`, `coloredRealCandidate_mem_frontier_iff`; for integer returns `return_eq_vertex_iff`, `return_mem_openSegment_iff`, `return_mem_interior_iff`; in `ℂ`: `toEis_eq_vertex_iff`, `toEis_mem_openSegment_iff`, `toEis_mem_interior_iff` |
| a vertex or edge containing an actual periodic point forces `D ∣ H` | `return_frontier_dvd` |
| an actual periodic point on a line `ℝω^j` is a vertex of its own triangle | `return_axis_eq_vertex` |

Also verified: the triangle is nondegenerate exactly when `s > 0`
(`affineIndependent_triangleVertex_iff`); interior, frontier and faces of a general triangle of
this shape (`mem_interior_eisTriangle_iff`, `mem_frontier_eisTriangle_iff`, `eisTriangle_eq_faces`,
`eisTriangle_faces_pairwise_disjoint`); barycentric coordinates `(A/H, B/H, G/H)`
(`triangleBary`, `colorBarycentric_*`).

Limits. "Candidate" is the solution of the affine closing equation. Lean does **not** show that a
non-integral candidate is a periodic point of the extended map on rational or 2-adic points with
the prescribed colored itinerary (that is `lem:cert` over `E₂`, Paper-only). Manuscript wording
nit: the distinctness proof says "an odd power of 3" where "a power of 3, which is odd" is meant.

### 3.3 The lattice map, its symmetries and `lem:cert` (manuscript 35–64)

- `eq:pair` is the definition of `step`. `eq:map` in the complex plane:
  `two_mul_toEis_step`, `toEis_step_of_zero`, `toEis_step_of_ne_zero`. **Verified** (coordinate
  model; the residue map `u(z)` is `colorOf`/`colorUnit`, not a quotient ring).
- Commutation with multiplication by `ω` and with conjugation: `step_mulOmega`,
  `step_conjPoint`, `orbit_mulOmega`, `orbit_conjPoint`, `coloredFollows_mulOmega`,
  `coloredFollows_conjPoint`, and `toEis_mulOmega`, `toEis_conjPoint` identify the coordinate
  maps with `z ↦ ωz` and `z ↦ z̄`. **Verified.**
- Action on the three axes: `step_axis_one`, `step_axis_omega`, `step_axis_omegaSq`,
  `orbit_axis_*` (the shortened map `T` on the magnitude), `step_axis_one_neg` (the `3n − 1` map
  on the negative ray). **Verified.**
- `lem:cert`: `colored_affine_iff : coloredAffine w x y ↔ coloredFollows w x y`,
  `colored_follows_endpoint`; complex form `coloredFollows_iff_toEis`:
  `coloredFollows w x y ↔ 3^s · toEis x + toEis (colorCarry w) = 2^k · toEis y`; `eq:colored` is
  `toEis_colorCarry`. Main equivalence **Verified**. The last sentence of the lemma (the starting
  residue class modulo `2^k E` is uniquely determined) is **not yet a Lean theorem**: status of the
  environment is Partial.

### 3.4 Critical dimension: `thm:fiberdim`, `thm:subcritical`, the Lean predicate (manuscript 274–305)

- Definition `lowerExponent w := liminf_n (oddCount w n / n) · log₂ 3` is the manuscript's formula
  for `d_w`.
- Manuscript 300–305 (the integer predicate used in Lean is equivalent to `d_w < 1`):
  `subcritical_iff_lowerExponent_lt_one (w) : Subcritical w ↔ lowerExponent w < 1`. **Verified.**
- `thm:subcritical`, with `d_w` read as that formula: **Verified.**
  `rational_point_lowerExponent_repeat` (a point of `ℚ × ℚ` with odd denominators whose binary
  itinerary has `d_w < 1` has a repeating orbit), `no_rational_state_of_lowerExponent_lt_one_aperiodic`
  (an itinerary with `d_w < 1` that is not eventually periodic is the itinerary of no such rational
  point), `one_le_lowerExponent_of_not_eventuallyPeriodic` and
  `one_le_lowerExponent_of_rational_no_repeat` (non-eventually-periodic integer or rational orbits
  have `d_w ≥ 1`), `eventuallyPeriodic_of_lowerExponent_lt_one` (integer points).
- `thm:fiberdim`: only the last sentence is **Verified** (`liminf_log_multiplier`: the lower
  logarithmic growth rate of `3^{s_k}/2^k` is `(d_w − 1) log 2`). The assertion that the fiber
  `X_w ⊂ E₂` has Hausdorff dimension `d_w` is **Paper-only**: neither `E₂` with its metric, nor
  `X_w`, nor any Hausdorff-dimension statement exists in Lean. Status of the environment: Partial.
  Consequently `d_w` is a "dimension" in Lean only by name.
- Sharpness, **Verified**: `criticalWord` has `d_w = 1` exactly and is not `Subcritical`
  (`lowerExponent_criticalWord`, `not_subcritical_criticalWord`); the predicate with a fixed `K`
  can hold or fail at the boundary (`fixed_K_boundary_can_fail`, `fixed_K_boundary_can_hold`).
  The manuscript's remark that neither direction of the equivalence handles equality is consistent
  with this.
- Haar-typical frequencies (manuscript 298) are Paper-only.

### 3.5 `thm:product` — complementary rational product descent (manuscript 768–777)

Status: **Verified.**

~~~lean
theorem complementary_rational_both_periodic {x y : ℚ} (hx : OddDen x) (hy : OddDen y)
    (hpar : ∀ n : ℕ, ratParity (ratT^[n] x) ≠ ratParity (ratT^[n] y)) :
    (∃ i j : ℕ, i < j ∧ ratT^[i] x = ratT^[j] x) ∧
      (∃ i j : ℕ, i < j ∧ ratT^[i] y = ratT^[j] y)
~~~

with `ratT` the shortened map on rationals with odd denominator, `complementary_rational_common_repeat`
(a common pair of repeat times), `complementary_rational_hypotheses_satisfiable` (the hypotheses
are not vacuous), and the comparison with `ℤ₂` (`oddDen_iff_padic_norm_le_one`,
`padicT_iterate_ratToPadicInt`). The finite-certification variant after the theorem (manuscript
778) remains Partial; "rational complement ⇔ no divergence" is Paper-only.

### 3.6 Summary of what changed for manuscript environments

At the audit baseline 3 of the 89 environments were fully matched by Lean theorems
(`cor:projection`, `thm:pol`, `thm:pairinteger`). At `6d87537` there are 8: those three and
`thm:triangle`, `cor:count`, `thm:subcritical`, `thm:product`, `thm:precision` (§3.8).
`lem:cert` and `thm:fiberdim` moved closer but remain Partial for the reasons given above.

### 3.7 Dependency chains of the core results

Mathematical dependencies (an arrow reads "is used by"):

~~~mermaid
flowchart TD
    pair["eq:pair (step)"] --> cert["lem:cert (colored_affine_iff)"]
    cert --> tri["thm:triangle"]
    val["distinct subset sums (2-adic valuation)"] --> tri
    tri --> count["cor:count"]
    tri --> proj["cor:projection"]
    pair --> pol["thm:pol"]
    pair --> weyl["S3 symmetry, axes (Weyl)"]
    pair --> height["affine height bound (numerator_height)"]
    height --> sub["thm:subcritical"]
    crit["Subcritical iff d_w < 1"] --> sub
    coding["scalar parity coding"] --> prod["thm:product"]
    prod --> s4["thm:s4 (Partial)"]
    weyl --> s4
    line["expanding line a+b=-1"] --> s4
    line --> prec["thm:precision (Partial)"]
    cert --> lifts["thm:lifts (Paper-only)"]
    cert --> lock["thm:periodlock, thm:order (Partial)"]
    e2["E2, coding Q (not constructed)"] -.-> fib["thm:fiberdim, Hausdorff part (Paper-only)"]
    e2 -.-> s4
~~~

Lean import chains of the modules added on 18 December (all rooted in `Entropy`):
`EdgeCount ← Entropy`; `InteriorCount ← EdgeCount`; `TriangleFaces ← Rational ← Entropy`;
`FaceCount ← InteriorCount, TriangleFaces`; `Weyl ← Symbolic ← Entropy`;
`EisensteinComplex ← FaceCount, Weyl`; `CriticalDimension ← Rational`;
`RationalTransport ← ParityCoding, Rational`; `CriticalRational ← CriticalDimension,
RationalTransport`. The root file `lean/ColoredCarry.lean` imports every module, and
`Audit.lean` walks all of them.

The analytic results of the later sections do not depend on any of the above beyond `eq:pair`
and the parity coding; their dependency chains end in the external inputs of §6. The chain for
the abstract's bound is: `cor:mixedlate` ← `thm:mixedseeds` ← `lem:mixedmass` ←
{supermartingale `eq:mixedmart`, digit-energy bound, `lem:mixedseparation` ← Evertse Theorem 2,
Fejér kernel, parity coding}, plus the halving iteration from the proof of `thm:threetargets`.

### 3.8 `thm:precision` — simultaneous height bound (manuscript 788–842)

Status: **Verified**, with exactly the manuscript's hypotheses (`HeightBound.lean`).

~~~lean
theorem precision_height_bound {a q r x y : ℤ} {m L : ℕ} (ha : 0 < a)
    (hq0 : 0 < q) (hq : q % 2 = 1) (hr0 : 0 < r) (hr : r % 2 = 1)
    (hx : ∀ i, i < L → scalarOrbit q x i % 2 = UOrbit a i % 2)
    (hy : ∀ i, i < L → scalarOrbit r y i % 2 ≠ UOrbit a i % 2)
    (hm1 : 1 ≤ m) (hmL : m ≤ L) (hgap : UOrbit a m - a < 2 ^ (L - m)) :
    (4 / 3 : ℚ) ^ (m - 1) / (heightB q (m - 1) * heightB r (m - 1)) ≤
        |((x * y : ℤ) : ℚ)| ∧
      ((m - 1 : ℕ) : ℤ) < 60 * max (max |x| |y|) (max q r)
~~~

`heightB q n` is the manuscript's `B_q(n)`, written with the literal ceiling
(`heightB_eq`, `heightB_three` confirm the pattern 1, 1, 3, 3, …). The rational starts `x/q`,
`y/r` are integer numerators with fixed odd denominators, which is the manuscript's own set-up.
Ingredients, each a theorem: no repetition through time `m` for both lists
(`precision_no_repeat`, from `line_prefix_no_repeat`); the signed ranking lemma `rank_prod_le`
(a set of at most `n` odd integers has `∏(1 + q/(3|o|)) ≤ B_q(n)`); the one-step inequality
`complementary_step_product` and its telescoped form; `heightB_le_choose`,
`choose_add_le_seventeen_pow` (`B_q(n) ≤ C(n+q, q) ≤ (17/16)^n 17^q`). The Lean proof of the
binomial bound uses Pascal's rule instead of the manuscript's "degree-q term" argument, and the
numeric step uses `(1024/867)^5 ≥ 2` directly; the statement is unchanged. Remarks after the
theorem: `UOrbit_succ_le`, `gap_of_three_pow_le`, `precision_height_bound_of_three_pow`
(`3^m (a+1) ≤ 2^L` suffices), `precision_example_one` (the `a = 1` example),
`precision_swap_pair`, and `precision_instance` (the hypotheses are satisfiable). Not
formalized: the asymptotic sentence that the required product grows exponentially in `L`
(only its explicit form `precision_height_product_choose`).

### 3.9 Polarity formula and worked examples (manuscript 121–175)

`Examples.lean`. Finite evaluations use `decide` and `decide +kernel`; both are checked by the
kernel and add no axiom (the audit confirms the three standard axioms only).

- `eq:pol`: `cubicPolarity_eq_two_re_cube : (cubicPolarity z : ℝ) = 2 * ((toEis z)^3).re`.
  **Verified.**
- Word `110`: `word110_weights` (3, 2), `word110_total` (H = 5), `word110_denom` (D = −1),
  `word110_vertices` (3), `word110_edges` (6), `word110_interior` (0), `word110_returns` (9).
  **Verified.** The sentence that each two-color point projects to the scalar cycle through −5 is
  not formalized as such (the general statement is `cor:projection`).
- Word `11101010`: `word11101010_weights` (81, 54, 36, 48, 64), `_total` (283), `_denom` (13),
  `_masses` ((A, B, G) = (129, 90, 64)), `_point_returns` (5 + 2ω returns along the stated
  coloring), `_point_polarity` (56), `_point_period` (exact period eight), `_no_boundary`,
  `_partitions`, `_interior`, `_returns` (exactly six returning points) and `_returns_eq` (they
  are the six Weyl images of 5 + 2ω listed in `fig:triangle`). **Verified**; this replaces the
  unchecked enumeration of the `3^5` colorings.
- `tab:counts`: the cells `(1,1)`, `(2,1)`, `(3,2)`, `(5,3)` are checked word by word
  (`tab_counts_1_1`, `tab_counts_2_1`, `tab_counts_3_2`, `tab_counts_5_3`); the table's totals
  are the per-word counts times the number of words. The cells `(8,5)` (96 three-color points)
  and `(11,7)` (33 one-color points) are **not** kernel-checked: status of the table is Partial.

## 4. Roll-up of all 271 audited claims

Counts at the audit baseline (before the 18 December modules), as recorded in the audit files:

| Lines | Verified | Partial | Paper-only | Conditional | Gap | False | Entries |
|---|---|---|---|---|---|---|---|
| 34–763 | 3 | 13 | 20 | 9 | 0 | 0 | 45 |
| 764–1632 | 3 | 16 | 31 | 22 | 0 | 0 | 72 |
| 1633–2862 | 4 | 8 | 27 | 29 | 0 | 0 | 68 |
| 2863–4935 | 4 | 12 | 45 | 25 | 0 | 0 | 86 |
| Total | 14 | 49 | 123 | 85 | 0 | 0 | 271 |

Entries include running-text claims, examples and computations as well as theorem environments,
and four of the fourteen "Verified" entries are sentences of the manuscript describing what Lean
proves (found accurate). Changes since the audit baseline (all in lines 34–842):

| Entry | Baseline | Now |
|---|---|---|
| running text 35–47 (well-definedness, `eq:pair`, symmetries, rays) | Partial | Verified (§3.3) |
| `thm:triangle` | Partial | Verified (§3.2) |
| `cor:count` | Partial | Verified (§3.1) |
| `thm:subcritical` | Partial | Verified (§3.4) |
| running text 300–305 (Lean predicate ⇔ `d_w < 1`) | Paper-only | Verified (§3.4) |
| `thm:fiberdim` | Paper-only | Partial (§3.4) |
| `thm:product` | Partial | Verified (§3.5) |
| `thm:precision` | Partial | Verified (§3.8) |
| remarks 834–842 after `thm:precision` | Paper-only | Verified except the asymptotic sentence (§3.8) |
| running text 121–125 (`eq:pol`) | Paper-only | Verified (§3.9) |
| example, word `110` (137) | Paper-only | Verified (§3.9) |
| example, word `11101010` and `fig:triangle` (139–156) | Conditional | Verified (§3.9) |
| `tab:counts` (158–175) | Conditional | Partial: cells with `k ≤ 5` kernel-checked (§3.9) |

## 5. All theorem, lemma and corollary environments

89 environments; three are split into two rows by the auditors (rows marked "first/second",
"finite/asymptotic", "upper/lower"), giving 92 rows. "Conditional" names the external input in
the note; details are in the audit files.

| # | Environment (manuscript lines) | Status at audit baseline | Current status | Note |
|---|---|---|---|---|
| 1 | lem:cert — Affine realization (lines 55–64) | Partial | Partial | equivalence Verified (`colored_affine_iff`; complex form `coloredFollows_iff_toEis`); residue-class sentence not stated |
| 2 | thm:triangle — Carry triangle and exact face classification (lines 71–90) | Partial | **Verified** | `TriangleFaces`, `Rational`, `Entropy`; see §3.2 |
| 3 | cor:count — Exact edge count (lines 92–105) | Partial | **Verified** | `EdgeCount`, `InteriorCount`, `FaceCount`; see §3.1 |
| 4 | cor:projection — Projection of a two-color cycle (lines 112–118) | Verified | Verified | baseline |
| 5 | thm:pol — Cubic polarity and invariant axes (lines 126–134) | Verified | Verified | baseline |
| 6 | thm:lifts — Finite split lifts (lines 179–188) | Paper-only | Paper-only |  |
| 7 | thm:periodlock — Period locking (lines 197–202) | Partial | Partial |  |
| 8 | thm:order — Rational block returns (lines 211–235) | Partial | Partial |  |
| 9 | thm:fiberdim — Binary fiber dimension (lines 274–283) | Paper-only | Partial | growth-rate sentence Verified (`liminf_log_multiplier`); Hausdorff-dimension equality Paper-only |
| 10 | thm:subcritical — Subcritical fibers have only eventually periodic rational states (lines 285–297) | Partial | **Verified** | with d_w the liminf formula; `CriticalDimension`, `CriticalRational`; see §3.4 |
| 11 | thm:growthdistortion — Actual growth on distinct rational lattice trajectories (lines 307–324) | Paper-only | Paper-only |  |
| 12 | cor:criticalscarcity — Scarcity of low-surplus scalar prefixes (lines 326–340) | Paper-only | Paper-only |  |
| 13 | thm:sparse — Counting by shifted endpoints (lines 351–384) | Partial | Partial |  |
| 14 | cor:uniform — Uniform scalar distortion (lines 386–412) | Partial | Partial |  |
| 15 | unlabeled corollary near line 667 — Summability at the entropy exponent (lines 667–687) | Paper-only | Paper-only |  |
| 16 | thm:product — Complementary rational product descent (lines 768–777) | Partial | **Verified** | `complementary_rational_both_periodic`; see §3.5 |
| 17 | thm:s4 — Global rationality-preserving label permutations (lines 780–786) | Partial | Partial |  |
| 18 | thm:precision — Simultaneous height bound (lines 788–832) | Partial | **Verified** | `precision_height_bound` (`HeightBound`); see §3.8 |
| 19 | thm:pairinteger — Integral complementary pairs and finite-prefix obstruction (lines 844–857) | Verified | Verified | baseline |
| 20 | thm:ranked — N ≥ 165 nodes; dimer b ≥ 706 (lines 1061–1115) | Conditional | Conditional | Barina 2^71; Simons–de Weger Lemma 12/Rhin |
| 21 | lem:window — Window lemma (Evertse) (lines 1117–1147) | Conditional | Conditional | Evertse 1984 Thm 2; ineffective |
| 22 | unlabeled theorem near line 1149 — N/log s → ∞ (lines 1149–1158) | Conditional | Conditional | Evertse; Rhin/SdW |
| 23 | unlabeled corollary near line 1160 — Node count on nonrepeating trajectories (lines 1160–1168) | Conditional | Conditional | Evertse |
| 24 | unlabeled theorem near line 1344 — Exact averaged identity (lines 1337–1359) | Partial | Partial |  |
| 25 | thm:common — Common target sets (lines 1383–1429) | Partial | Partial |  |
| 26 | cor:peak — Peak of a segment of distinct states (lines 1431–1441) | Paper-only | Paper-only |  |
| 27 | lem:heightcontract — Contraction of the height operator (lines 1448–1467) | Partial | Partial |  |
| 28 | thm:alltargets — Union over all times (lines 1475–1495) | Paper-only | Paper-only |  |
| 29 | thm:paired — Power saving for common images (statement lines 1505–1512; proof lines 1575–1612) | Conditional | Conditional | Evertse 1984 Thm 2, via lem:pairedsep; ineffective |
| 30 | lem:onerank — One window cannot give a power saving (lines 1521–1526) | Paper-only | Paper-only |  |
| 31 | lem:pairedmass — Paired mass identity (lines 1528–1543) | Partial | Partial |  |
| 32 | lem:pairedsep — Separation at the join (lines 1545–1571) | Conditional | Conditional | Evertse 1984 Thm 2; ineffective |
| 33 | unlabeled corollary near line 1614 — Orbit visits and periodic points (lines 1614–1619) | Conditional | Conditional | via thm:paired |
| 34 | thm:threeprefix — two counts and three prefixes determine the last state (lines 1638–1674) | Conditional | Conditional | Subspace Theorem; Lean has the finite forms and the exceptional-plane exclusion only |
| 35 | lem:threeincoming — one prefix suffices with a shared incoming word (lines 1676–1683) | Conditional | Conditional | Subspace Theorem |
| 36 | thm:threetargets — improved exponents for late images (lines 1686–1744) | Conditional | Conditional | Subspace Theorem via thm:threeprefix/lem:threeincoming; also depends on paper-only counting results of `sec:paired` |
| 37 | thm:lag — long parity agreements in a fixed height range (lines 1750–1775) | Conditional | Conditional | Subspace Theorem |
| 38 | thm:mismatch — bounded-mismatch height inequality (lines 1812–1849) | Conditional | Conditional | on the p-adic Subspace Theorem; Lean proves only finite `Q=1` ingredients |
| 39 | cor:nofloor — mismatch density under a height cap (lines 1858–1863) | Conditional | Conditional | via thm:mismatch |
| 40 | cor:adaptivelag — mismatches against the reciprocal height sum (lines 1865–1879) | Conditional | Conditional | via thm:mismatch |
| 41 | cor:rotations — rotation distance of primitive cycles (lines 1889–1898) | Conditional | Conditional | Subspace Theorem and Baker–Wüstholz |
| 42 | thm:drift — mean agreement under slowly changing heights (lines 1906–1943) | Conditional | Conditional | Subspace Theorem; Lean has two elementary ingredients only |
| 43 | unlabeled thm near line 1971 — Paired-window carry content (lines 1971–2005) | Paper-only | Paper-only |  |
| 44 | unlabeled thm near line 2161 — Finiteness for repeated compressed windows (lines 2161–2204) | Conditional | Conditional | Evertse's S-unit theorem; ineffective |
| 45 | unlabeled thm near line 2249 — No three consecutive distinct paired copies (lines 2249–2264) | Paper-only | Paper-only |  |
| 46 | unlabeled thm near line 2342 — Effective expanded-complexity bound (lines 2342–2394) | Conditional | Conditional | Matveev's theorem |
| 47 | unlabeled thm near line 2459 — Effective compressed recurrence bound (lines 2459–2497) | Conditional | Conditional | Matveev's theorem |
| 48 | thm:overlapcode — finite code for distinct visits (lines 2521–2534) | Partial | Partial | integer-weight exponentiated form verified; the entropy inequalities as stated are not |
| 49 | thm:localperiod — local approximate periods (lines 2539–2590) | Conditional | Conditional | Subspace Theorem; ineffective |
| 50 | cor:absolutelag — linearly many mismatches and agreements at logarithmic lags (lines 2592–2602) | Conditional | Conditional | via thm:localperiod |
| 51 | thm:flipobstruction — words defeating the optimized gain (lines 2640–2650) | Paper-only | Paper-only |  |
| 52 | unlabeled thm near line 2686 — Arithmetic grammar-height bound (lines 2677–2720) | Paper-only | Paper-only |  |
| 53 | unlabeled thm near line 2805 — Upper fiber exponent and grammar complexity (lines 2805–2834) | Partial | Partial | only the per-copy congruence and the distortion ingredient are Lean theorems; the grammar argument and the limit statement are paper-only |
| 54 | thm:blindtrace — compatible words for a residue trace (2870–2875) | Partial | Partial |  |
| 55 | thm:primepoisson — Poisson law for blind visits, with eq:resolvent (2885–2913) | Paper-only | Paper-only |  |
| 56 | thm:primesupport — few positions are supported on a small prime set (2946–2959) | Partial | Partial |  |
| 57 | thm:exclusive — an exclusive prime at every position of most windows (2965–2990) | Partial | Partial |  |
| 58 | cor:primerank — multiplicative rank grows (2998–3004) | Paper-only | Paper-only |  |
| 59 | thm:dominantprime — dominant primes give full rank (3006–3018) | Partial | Partial |  |
| 60 | thm:primelifts — every word has a lift with exclusive primes (3022–3036) | Paper-only | Paper-only |  |
| 61 | thm:denseprimelifts — sharper precision for dense words (3042–3076) | Paper-only | Paper-only |  |
| 62 | thm:cancelpack — packing of large cancellations (3094–3112) | Partial | Partial |  |
| 63 | cor:typicalmismatch — typical reduced denominators of subwords (3114–3124) | Paper-only | Paper-only |  |
| 64 | thm:carrymix — equidistribution of the carry at a fixed count, eq:pointmix (3130–3179) | Partial | Partial |  |
| 65 | thm:gcdlaw — joint cancellation law (3183–3211) | Paper-only | Paper-only |  |
| 66 | thm:barriercuts — conditioning on a prefix profile (3227–3266) | Paper-only | Paper-only |  |
| 67 | cor:minbarrier — the minimum-cycle prefix test does not bias residues (3268–3279) | Conditional | Conditional | Baker–Wüstholz 1993, for the `D < 0` no-descent clause; the rest is an unconditional paper proof |
| 68 | unlabeled thm near line 3307 — residence in a factor-three shell, first bound (3307–3331) | Paper-only | Paper-only |  |
| 69 | unlabeled thm near line 3307 — residence, second bound (3314–3345) | Conditional | Conditional | Matveev 2000; uncited |
| 70 | unlabeled thm near line 3395 — packing shell windows with few high endpoints (3388–3435) | Paper-only | Paper-only |  |
| 71 | unlabeled thm near line 3501 — two-sided shell packing (3477–3516) | Paper-only | Paper-only |  |
| 72 | unlabeled thm near line 3525 — disjoint adaptive height dispersion (3518–3556) | Paper-only | Paper-only |  |
| 73 | unlabeled cor near line 3558 — logarithmic-lag displacement (3558–3593) | Paper-only | Paper-only |  |
| 74 | unlabeled thm near line 3732 — near-mechanical denominator bound (3713–3768) | Paper-only | Paper-only |  |
| 75 | unlabeled thm near line 3824 — anchored denominator and displacement bound, finite part (3804–3862) | Paper-only | Paper-only |  |
| 76 | unlabeled thm near line 3824 — anchored bound, asymptotic part (3837–3875) | Conditional | Conditional | Baker–Wüstholz 1993 |
| 77 | thm:mixedvisits — return images below the entropy exponent (4036–4043; proof 4181–4189) | Conditional | Conditional | Evertse 1984, Theorem 2; ineffective |
| 78 | thm:mixedseeds — restricted seeds with prescribed residues (4050–4058; proof 4157–4179) | Conditional | Conditional | Evertse 1984, Theorem 2 |
| 79 | lem:mixedseparation — digits determine the frequency pair (4087–4107) | Conditional | Conditional | Evertse 1984, Theorem 2 |
| 80 | lem:mixedmass — total character mass at a fixed count (4127–4153) | Conditional | Conditional | Evertse 1984, Theorem 2, through `lem:mixedseparation` |
| 81 | cor:mixedlate — the abstract's bound `O(H^{α−0.000055})` (4193–4213) | Conditional | Conditional | Evertse 1984, Theorem 2 |
| 82 | cor:mixedpair — residue-pair restrictions at one lag (4215–4238) | Conditional | Conditional | Evertse 1984, Theorem 2 |
| 83 | thm:mixedlimit — joint limit for start and endpoint (4244–4270) | Conditional | Conditional | Evertse 1984, Theorem 2; Baker–Wüstholz for the no-descent clause |
| 84 | unlabeled thm near line 4285 — edit and cut capacity (4285–4300) | Paper-only | Paper-only |  |
| 85 | unlabeled cor near line 4312 — relative extremal minimum under edits (4312–4326) | Conditional | Conditional | Lagarias 2009, Lemma 2.2 |
| 86 | thm:shelljoint — quantitative joint law of phase and residue (4347–4462) | Conditional | Conditional | Lagarias 2009, Lemma 2.2 |
| 87 | cor:mixedatoms — atoms modulo `2^a3^b` (4464–4495) | Conditional | Conditional | through `thm:shelljoint` |
| 88 | thm:sharp_trace — upper bounds (4569–4650) | Conditional | Conditional | Subspace Theorem, Evertse 1984, Theorem 4 |
| 89 | thm:sharp_trace — lower-bound construction (4652–4665) | Paper-only | Paper-only |  |
| 90 | thm:neighbors — two adjacent windows with equal marginals (4708–4747) | Paper-only | Paper-only |  |
| 91 | thm:two_branch — few branching residues on short closed walks (4755–4825) | Paper-only | Paper-only |  |
| 92 | thm:interlace — labelled counts determine the word up to rotation (4837–4890) | Paper-only | Paper-only |  |

Environment-level totals: at the audit baseline Verified 3, Partial 23, Paper-only 31,
Conditional 35 (92 rows); at `6d87537` Verified 8, Partial 19, Paper-only 30, Conditional 35.

## 6. External inputs behind the Conditional claims

None of the following is formalized or assumed as an axiom in Lean. Lean contains only finite
algebraic ingredients of the proofs that use them. The auditors did not compare the quoted forms
with the original sources (the sites were unreachable from the audit environment), so the exact
wording of each external statement is itself unverified.

| External input | Where the manuscript uses it |
|---|---|
| Evertse 1984, Theorem 2 (two-term S-unit inequality; ineffective constant) | `lem:window`, the `N/log s → ∞` theorem (line 1149) and its corollary, `lem:pairedsep`, `thm:paired` and consequences, the compressed finiteness theorem (line 2161), `lem:mixedseparation`, `lem:mixedmass`, `thm:mixedseeds`, `thm:mixedvisits`, `cor:mixedlate`, `cor:mixedpair`, `thm:mixedlimit` |
| p-adic Subspace Theorem (Schlickewei; Evertse 1984, Theorem 4; ineffective) | `thm:threeprefix`, `lem:threeincoming`, `thm:threetargets`, `thm:lag`, `thm:mismatch`, `cor:nofloor`, `cor:adaptivelag`, `thm:drift`, `thm:localperiod`, `cor:absolutelag`, upper bounds of `thm:sharp_trace`, the fixed-dictionary clock (line 1277) |
| Baker–Wüstholz 1993 (linear forms in logarithms) | `cor:rotations`, `cor:minbarrier` (the `D < 0` clause), asymptotic denominator consequences (3770–3875), `thm:mixedlimit` (no-descent clause) |
| Matveev 2000 (no bibliography entry in the manuscript) | effective expanded-complexity bound (2342), effective compressed recurrence bound (2459), residence second bound (3314) |
| Rhin 1987 / Simons–de Weger 2005, Lemma 12 | single-even-run cycle exclusions (1006–1057), `thm:ranked`, Section 9 tables, cycle statements at 3347 and 3453 |
| Lagarias 2009, Lemma 2.2 (rests on Rhin's irrationality measure) | `thm:shelljoint`, `cor:mixedatoms`, cycle-deficit claims (3934–4025), logarithmic separation (2069–2119), edit corollary (4312) |
| Hercher 2023 (Cor. 29) and Bařina 2025 (verification below `2^71`) | every numerical companion-denominator threshold (`r > 245·10⁹` and refinements), `thm:ranked`, shared-progression bound (467–491) |
| External preprint `[arithtensor]` (unrefereed) | tensor claims 4512–4565 |
| Bondareva–Luchin–Salikhov 2018 | remark at 4538 |
| Prime number theorem in arithmetic progressions (textbook) | starting-primes paragraph 2915 |

The abstract's headline bound `O(H^{α−0.000055})` on distinct visits is `cor:mixedlate`. It is
Conditional on Evertse's Theorem 2 with an ineffective constant depending on `Q`. Lean covers only
`MixedDigits.telescope/recover/step/local_energy/energy` and the parity coding. The abstract
does not mention the ineffective constant; line 4060 does.

Computations cited as proofs or evidence and not kernel-checked (many were re-run or re-derived by
the auditors with independent scripts, which is evidence only): `tab:counts` and the worked
examples (137–175); `n = 27` lifts (189); `experiments/merged_budget.py`, `shared_lifts.py`,
`open_prefix.py`, `endpoint_excursions.cpp`, `critical_word.py`; the companion-denominator sieve
and the block-product certificates of four supplements (869–931; the certificates for
`ρ/k > 243/200`, `1223/1000`, `5/4` were **not** checked by the audit); the lattice searches and
trie counts of Sections 13–15; `grammar_height.js`, `grammar_copy_budget.js`,
`projective_orbit_collisions.js`, `effective_compressed_prefix.js` (not re-run); the `n = 154`
seed counts at 4272 (not reproduced).

## 7. Issues found in the manuscript text

No mathematical error was found in the 271 audited claims. The following are wording,
hypothesis or citation issues. "Checked" means the coordinator re-read the lines; the others are
as reported by the auditors.

| Lines | Issue | Checked |
|---|---|---|
| 931, 940 | Line 940 says the 266.52-billion bound "remains the strongest one in this manuscript" although line 931 states `r > 272405660377` under the same external premise. Stale sentence. | yes |
| 873 | The sieve "rejected all 1,512,049 candidates" only if the "necessary cycle frequency inequalities" include positivity `2^k > 3^{k−t}`: two candidates, `(r, a) = (5, 1)` and `(1967, 185)`, have integral complements (the known negative cycles through −10 and −136). | no |
| 972 | For the 837799 example the displayed comparison `2^{2N} > x_0² 3^{2S}(S+1)` does not hold; the stated conclusion follows from the direct budget instead. | no |
| 490 | "requires `m < 2343·2^60`" is not derived from the displayed constant 0.1243 (which gives about `2234·2^60`); it is a different row of `research/Shared-lifts.md`. | no |
| 84–90 | Proof of `thm:triangle`: "an odd power of 3" should read "a power of 3 (an odd integer)". | yes |
| 211–235 | `thm:order` does not state that `q` is odd, and it and `eq:local` use `lem:cert` for points of `E₂`, while `lem:cert` is stated for `x, y ∈ E` only (the proof transfers). | yes |
| 863 | The `m ≥ 32` argument for `r ≥ 5` is redundant (`gcd(r, 6) = 1` already). | no |
| 1038 | A factor `log 3` is dropped silently (harmless). | no |
| 1149 | The unlabeled theorem depends on Rhin's bound through `eq:nodegap` without saying so. | no |
| 2457 | The proviso `S ≥ 6` is unnecessary (`S_i ≥ 2` suffices). | no |
| various | `α` denotes two different constants (entropy constant; growth exponent in the upper-fiber theorem). | no |
| 3336–3353 | Matveev's theorem and "Rhin's estimate" have no bibliography entry. | no |
| 3454 | `N ≥ 2^36` is used without derivation from the cited Hercher/Bařina inputs. | no |
| abstract | The abstract's `O(H^{α−0.000055})` sentence omits that the constant is ineffective. | no |

The manuscript's own sentences about what Lean proves (lines 907, 927, 940, 974, 1373, 1446,
1499, 1631, 1792, 1900, 2117, 2212, 2293, 2407, 2512, 2655, 2749, 2860, 3038, 3221, 4272, 4327,
4899–4904) were checked against the source by the auditors and found accurate.

## 8. Differences between manuscript generality and Lean generality

These are places where a Lean theorem exists but is weaker than the surrounding manuscript claim.
They are the main risk of reading a module name as "the theorem is formalized".

- `Q = 1` only: `ThreeWindows`, `WindowCertificate`, `AgreementBudget`, `PairedWindows`, `Shear`,
  `PrefixGap` (the manuscript theorems are for any fixed odd `Q > 0`). General odd `q` is handled
  only in `Overlap`, `Sparsity`, `Contraction`, `Rational`, `Period`, `Symbolic`.
- Hypotheses carrying the hard part: `CompanionBound`, `TotientBound` take the cycle product
  estimate `hprod` and the external period bound as hypotheses; `CarryFrequency`, `MixedDigits`
  take the digit recurrences as hypotheses; `Valley.bracket` is abstract and never instantiated.
- Weaker forms: `TraceRecovery.fiber_card` is an upper bound for `Q = 1` (`thm:blindtrace` claims
  equality for every odd `Q`); `PrimeCuts.affine` lacks the multiplier and the lower bound of
  `eq:gapcarry`; `Overlap.overlap_bound`, `Shear.affinity` are integer-weight forms of entropy
  statements; `HeightOperator` is a finite analogue at `p = 3/2`; `ResidueOperator.exact_contrast`
  is the scalar identity only; `Contraction.line_uniform` is not `thm:precision`.
- Modules with no theorem environment in the manuscript (research-note material): `RuleQueries`,
  `OrbitFingerprint`, `MergedEndpoint`, `EvenCharge`, `DropSum`, `DualSum`, `QuarterShift`,
  `OrderedSums`, `InverseLift`, `TraceRatio`, `PrefixGap`.
- Not constructed anywhere: `ℤ[ω]` as a ring, `𝔽₄`, `E₂ = ℤ₂[ω]`, the four-symbol coding `Q` and its
  bijectivity, the fibers `X_w`, Hausdorff dimension, Haar measure statements, any Fourier or
  probabilistic argument, any Diophantine approximation input.

## 9. Open formalization queue, by leverage

Elementary statements (no analytic or external input) that would promote manuscript claims.
Items 1–5 were assigned on 18 December; see §11 for their state.

1. `thm:periodlock` in least-period form, "no new integral points under repetition",
   `thm:order` (block returns `q ∣ B^e − A^e`, order formula), the example `−(3+2ω)/5`.
2. Strict sign invariance of `a`, `b`, `a − b` and the six disjoint Weyl-conjugate orbits of an
   off-axis point (manuscript 203).
3. Residue form of `lem:cert`, distinct subset sums modulo `2^k`, `thm:lifts`, the `n = 27`
   computation.
4. `thm:s4` in a form that does not need `E₂` (rational realizability of relabeled codes).
5. `thm:precision` (signed ranking product, `B_q(n)`, the constant 60). **Done** at `6d87537` (§3.8).
6. Cycle multiplier identity for a periodic `scalarOrbit q` word, with the residue-class ranking
   lemma and the binomial product bound: discharges `hprod` in every companion-denominator bound
   (`eq:complementdenom`, `eq:companionrank`, the divisor and coset refinements).
7. Two-sided parity coding for general odd `q` (currently one direction; the converse only for
   `q = 1`): unlocks the finite-certification variant of `thm:product`, general-`Q`
   `PairedWindows`, uniqueness statements.
8. Word-level carry calculus for `ResonantClosure.C` (concatenation, parity, bounds, rotation
   identity, gcd invariance): unlocks `thm:cancelpack`, `thm:two_branch`, `thm:interlace`,
   the denominator theorems.
9. Exact gap carry `2^d z_j = 3^s z_i + Q·C_ij` with `2^d − 1 ≤ C_ij ≤ 3^d − 2^d`, and the exact
   blind-trace count (`thm:blindtrace` with equality for every odd `Q`).
10. Sparse carry identity and its 3-adic valuation (Section 15): unlocks the ternary carry tree
    and the unconditional no-three-copies theorem.
11. `ShiftBound` for finite sets of periodic points (`thm:sparse` for cycles); the two-sided step
    bound and packing bound of `thm:growthdistortion`; `cor:criticalscarcity`.
12. `P(z) = 2 Re(z³)` in coordinates via `toEis` (manuscript 121–125); kernel-checked versions of
    `tab:counts` and the worked examples. **Done** at `6d87537` except the cells `(8,5)` and
    `(11,7)` of `tab:counts` (§3.9); those need a faster certificate than evaluating all triples
    of index sets (about 45 s per word with five odd steps, 56 words in the `(8,5)` cell).
13. Statements that need new foundations: `E₂` with its metric, the coding `Q`, `X_w` and
    `thm:fiberdim` (Hausdorff dimension by the mass distribution principle). Mathlib has
    `dimH` and `ℤ_[2]`; nothing in the project uses them yet beyond `RationalTransport`.

Statements that depend on the external theorems of §6 can at best be formalized conditionally,
with the external inequality as an explicit, named hypothesis. That has not been started, and
such a theorem must be reported as Conditional, never as Verified.

## 10. What has not been audited

- The 390-odd research notes in `research/` other than this file, the audit files and the status
  logs. `FORMALIZATION.md` already marks many of them "U — not independently audited". Where the
  manuscript cites a note for a proof, the audit entry says whether the note was read.
- The JavaScript experiments and the C++ enumerator listed in §6.
- The external references.
- The earlier speculative research commits that were already on this branch before `main` was
  merged into it (nine commits, head `ccbcec9`); they are preserved in history and were not
  reviewed in this cycle.

## 11. Checkpoint for the next session

State at the time of writing: isolated formalization tasks are in progress as new files that
are **not yet part of the build**, hence Candidate at best: `PeriodOrder.lean` (queue item 1),
`WeylOrbits.lean` (2), `Lifts.lean` (3), `LabelPermutations.lean` (4), `CompanionRank.lean`
(6), `ParityTwoSided.lean` (7). `HeightBound.lean` (5) and `Examples.lean` (12) are integrated.
A file counts only after it is imported by `lean/ColoredCarry.lean`, the full build passes and
`Audit.lean` reports no unexpected axiom; §1 is updated when that happens.

Next actions, in order: integrate those files if they compile and their statements match the
manuscript (compare statements, do not trust the file headers); update §§1, 3, 5, 9 here; then
queue items 6–12. Speculative Collatz exploration is out of scope until the owner authorizes it.
