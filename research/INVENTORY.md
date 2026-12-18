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
| `1be9e6a` | `LabelPermutations.lean` | 3,259 jobs | 3,241 |
| `c29b392` | `PeriodOrder.lean` | 3,260 jobs | 3,359 |
| `91b9f87` | `PeriodicTail.lean` | 3,261 jobs | 3,374 |
| `3d6b0ad` | `WeylOrbits.lean`, `Lifts.lean` | 3,263 jobs | 3,781 |
| `46c0114` | `CompanionRank.lean`, `ParityTwoSided.lean` | 3,265 jobs | 3,945 |
| `7ed173e` | `E2Coding.lean`, `LabelPermutationsE2.lean` | 3,267 jobs | 4,074 |
| `7afc4c7` | `GrowthDistortion.lean`, `CriticalScarcity.lean`, `UniformLimit.lean` | 3,272 jobs | 4,287 |
| `1303433`, `0b98c66` | `GapCarry.lean` (verified at both commits; numbers for `0b98c66`) | 3,273 jobs | 4,398 |
| `eca3cec` | `DominantPrime.lean` | 3,274 jobs | 4,434 |
| `d04abfc` | `FastCounts.lean` | 3,275 jobs | 4,743 |
| `1b428c5` | `FiberDimension.lean` | 3,446 jobs | 4,831 |
| `713edca` | `ExclusivePrimes.lean` | 3,447 jobs | 4,902 |
| `20ca0b7` | `SparseCarry.lean` | 3,448 jobs | 5,122 |
| `2294da4` | `CarryCalculus.lean` | 3,449 jobs | 5,456 |
| `e53936b` | `PairedMass.lean` | 3,474 jobs | 5,578 |
| `8d103f6` | `NarrowShell.lean`, `FactorCharge.lean` | 3,476 jobs | 5,723 |
| `034d32c` | `CancelBudget.lean`, `EntropyCount.lean` | 3,478 jobs | 5,860 |
| `163e5b6` | `CompanionDivisor.lean`, `SuccessorFlow.lean`, `OverlapEntropy.lean` | 3,481 jobs | 6,259 |
| `0871a65`, `935b94f` | `GrammarHeight.lean` (verified at both commits: 3,482 jobs and 6,514 declarations at `0871a65`; numbers for `935b94f`) | 3,482 jobs | 6,517 |
| `93103df` | `CopyBudget.lean`, `UpperFiber.lean` | 3,484 jobs | 6,753 |
| `9c8eeea` | `FactorCount.lean` | 3,485 jobs | 6,854 |
| `a2ea350` | `EntropyTail.lean` | 3,607 jobs | 6,975 |
| `0ab4375`, `f75c75d` | `PairedContent.lean` (verified at both commits: 3,608 jobs and 7,013 declarations at `0ab4375`; numbers for `f75c75d`) | 3,608 jobs | 7,027 |
| `2ea21ca` | `TwoCopies.lean` (exploratory, §3.40; not a manuscript claim) | 3,610 jobs | 7,143 |
| `c0ecbf7`, `cbc2891` | `TwoCopies.lean` extended (exploratory, §3.41; not a manuscript claim; verified at both commits: 3,610 jobs and 7,170 declarations at `c0ecbf7`; numbers for `cbc2891`, which removes a duplicate lemma) | 3,610 jobs | 7,166 |

The job count jumps when a module first imports a part of Mathlib that was not needed before
(real analysis at `1ac6b59`, p-adic numbers at `9cf9b06`, convexity at `f61a4c4`, Hausdorff
dimension and digit expansions at `1b428c5`, Stirling's formula at `a2ea350`, Diophantine approximation at `2ea21ca`); it is not a measure of mathematical content. Declaration counts include definitions, auxiliary lemmas,
instances and compiler-generated declarations; they are **not** counts of manuscript theorems.
Declarations added on 18 December: `EdgeCount` 147, `CriticalDimension` 106,
`RationalTransport` 152, `CriticalRational` 3, `Weyl` 73, `InteriorCount` 96, `TriangleFaces` 211,
`FaceCount` 45, `EisensteinComplex` 35, `HeightBound` 93, `Examples` 54,
`LabelPermutations` 138, `PeriodOrder` 118, `PeriodicTail` 15, `WeylOrbits` 296 (most of them
generated by the six-element inductive type `WeylElt`), `Lifts` 111, `CompanionRank` 118,
`ParityTwoSided` 46, `E2Coding` 98, `LabelPermutationsE2` 31, `GrowthDistortion` 78,
`CriticalScarcity` 76, `UniformLimit` 59, `GapCarry` 111, `DominantPrime` 36, `FastCounts` 309
(of which 107 are the generated certificate lemmas of the `(11,7)` cell), `FiberDimension` 88,
`ExclusivePrimes` 71, `SparseCarry` 220, `CarryCalculus` 334, `PairedMass` 122, `NarrowShell` 125, `FactorCharge` 20, `CancelBudget` 73, `EntropyCount` 64,
`CompanionDivisor` 185, `SuccessorFlow` 127, `OverlapEntropy` 87, `GrammarHeight` 258,
`CopyBudget` 217, `UpperFiber` 19, `FactorCount` 101, `EntropyTail` 121,
`PairedContent` 52, `TwoCopies` 139 (116 at `2ea21ca`, 23 more at `cbc2891`; total 5,078 = 7,166 − 2,088).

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
  `toEis_colorCarry`. The last sentence of the lemma (the starting residue class modulo `2^k E`)
  is `exists_coloredFollows_iff_residue` in `Lifts.lean`: for any inverse `v` of `3^s` modulo
  `2^k` (one exists: `exists_three_pow_inverse`), `x` follows `w` iff `2^k` divides both
  coordinates of `x + v·C`; uniqueness and sufficiency of the class are
  `coloredFollows_residue_unique`, `coloredFollows_of_residue`. Every word is followed by some
  integer point (`exists_coloredFollows`), and the `4^k` residue classes modulo `2^k E` are in
  bijection with the `4^k` words (`colorItinerary_eq_iff`, `image_colorItinerary_residueBox`).
  The environment is **Verified** as stated (for `x, y ∈ E`).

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
- `thm:fiberdim`: **Verified** at `1b428c5` (§3.21). The last sentence is
  `liminf_log_multiplier` (the lower logarithmic growth rate of `3^{s_k}/2^k` is
  `(d_w − 1) log 2`); the Hausdorff-dimension equality is `dimH_binaryFiber`. Until `1b428c5`
  the number `d_w` was a "dimension" in Lean only by name.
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
(`cor:projection`, `thm:pol`, `thm:pairinteger`). At `f75c75d` there are 28: those three and
`lem:cert`, `thm:triangle`, `cor:count`, `thm:lifts` (§3.12), `thm:periodlock`, `thm:order`
(§3.10), `thm:fiberdim` (§3.21), `thm:subcritical`, `thm:growthdistortion` (§3.16),
`cor:criticalscarcity` (§3.17), `thm:sparse` (§3.13), `cor:uniform` (§3.18), `thm:product`,
`thm:s4` (§3.11, on the model `ℤ₂ × ℤ₂` of `E₂` built in §3.15), `thm:precision` (§3.8),
`thm:blindtrace` (§3.19), `thm:dominantprime` (§3.20), the unlabeled theorem "No three
consecutive distinct paired copies" (§3.24, for an explicit model of its informal hypotheses),
`lem:pairedmass` (§3.26), and the first bound of the unlabeled theorem "Residence in a
factor-three shell" (§3.27; its second, Matveev-conditional bound is a separate row and stays
Conditional), `thm:cancelpack` (§3.29), `thm:overlapcode` (§3.33) and the unlabeled theorems
"Arithmetic grammar-height bound" (§3.34) and "Upper fiber exponent and grammar complexity"
(§3.36), both for grammars modeled as terms, and the unlabeled theorem "Paired-window carry
content" (§3.39, for the explicit model of §3.24).
The table `tab:counts`, which is not a theorem environment, is also fully kernel-checked (§3.22),
and so is the displayed estimate `eq:entropycount` (§3.38), which stands in a paragraph outside
any theorem environment.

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
    prod --> s4["thm:s4"]
    weyl --> s4
    line["expanding line a+b=-1"] --> s4
    line --> prec["thm:precision"]
    cert --> lifts["thm:lifts"]
    val --> lifts
    pair --> lock["thm:periodlock"]
    lock --> order["thm:order"]
    cert --> order
    pol --> six["six Weyl-conjugate cycles"]
    weyl --> six
    sparse1["thm:sparse counting bound"] --> tail["eq:tail (segments, periodic points)"]
    e2["E2 = Z_2 x Z_2, coding Q (bijection, isometry)"] --> s4
    e2 --> fib["thm:fiberdim (dimH_binaryFiber)"]
    crit --> fib
    gap["eq:gapcarry"] --> dom["thm:dominantprime"]
    cert --> tab["tab:counts (fast counter)"]
    pair --> gd["thm:growthdistortion"]
    crit --> gd
    tail --> unif["cor:uniform (limit)"]
    scar["cor:criticalscarcity"]
~~~

Lean import chains of the modules added on 18 December (all rooted in `Entropy`):
`EdgeCount ← Entropy`; `InteriorCount ← EdgeCount`; `TriangleFaces ← Rational ← Entropy`;
`FaceCount ← InteriorCount, TriangleFaces`; `Weyl ← Symbolic ← Entropy`;
`EisensteinComplex ← FaceCount, Weyl`; `CriticalDimension ← Rational`;
`RationalTransport ← ParityCoding, Rational`; `CriticalRational ← CriticalDimension,
RationalTransport`; `HeightBound ← Contraction`; `Examples ← EisensteinComplex`;
`LabelPermutations ← RationalTransport, Weyl`; `PeriodOrder ← RationalTransport, EdgeCount`;
`PeriodicTail ← Precision`; `WeylOrbits ← Weyl`; `Lifts ← EdgeCount, FaceCount, Weyl`;
`CompanionRank ← CompanionBound`; `ParityTwoSided ← ParityCoding, GlobalClock`;
`E2Coding ← LabelPermutations`; `LabelPermutationsE2 ← E2Coding`;
`GrowthDistortion ← CriticalDimension, PeriodOrder`; `CriticalScarcity ← Sparsity`;
`UniformLimit ← Contraction`; `GapCarry ← PrimeCuts, Precision, ParityTwoSided`;
`DominantPrime ← GapCarry`; `FastCounts ← EdgeCount`;
`FiberDimension ← E2Coding, CriticalDimension`; `ExclusivePrimes ← DominantPrime`; `SparseCarry ← ValleyTrace`; `CarryCalculus ← EndpointDefect`; `PairedMass ← {PairedWindows, ParityTwoSided, GapCarry}`;
`NarrowShell ← ParityTwoSided`; `FactorCharge ← {ParityTwoSided, Precision}`;
`CancelBudget ← CarryCalculus`; `EntropyCount ← {Sparsity, Precision}`;
`CompanionDivisor ← {CompanionRank, TotientBound}`;
`SuccessorFlow ← {CompanionRank, SuccessorCapacity, Precision}`; `OverlapEntropy ← Overlap`;
`GrammarHeight ← {PairedMass, Precision}`; `CopyBudget ← GrammarHeight`;
`UpperFiber ← {CopyBudget, CriticalScarcity}`; `FactorCount ← CopyBudget`;
`EntropyTail ← {EntropyCount, PairedMass, PeriodicTail}`; `PairedContent ← SparseCarry`; `TwoCopies ← PairedContent`. The root file `lean/ColoredCarry.lean` imports every module, and
`Audit.lean` walks all of them.

The dependencies of all 89 environments, as recorded by the auditors, with the external theorems
each one reaches directly or through its dependencies, are tabulated in
[`audit/dependency-graph.md`](audit/dependency-graph.md) (35 of the 92 rows reach an external
theorem; the most-used internal results are `eq:gapcarry`, `cor:uniform`, `eq:pair`, `lem:cert`,
`thm:ranked`).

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
- `tab:counts`: the cells `(1,1)`, `(2,1)`, `(3,2)`, `(5,3)` are checked word by word in
  `Examples.lean` (`tab_counts_1_1`, `tab_counts_2_1`, `tab_counts_3_2`, `tab_counts_5_3`). All
  six rows, including `(8,5)` (96 three-color points) and `(11,7)` (33 one-color points), are
  kernel-checked as cell totals in `FastCounts.lean` at `d04abfc`: **Verified** (§3.22).

### 3.10 `thm:periodlock`, `thm:order` and the example `−(3+2ω)/5` (manuscript 197–235)

`PeriodOrder.lean`. Status: both environments **Verified**.

- `thm:periodlock`. For an integer point with `orbit z p = z`, `0 < p`:
  `orbit_return_iff_code_periodic : orbit z r = z ↔ ∀ i, code z (i + r) = code z i`, hence
  `period_lock_isLeast` (the least positive return time is the least positive period of the
  binary itinerary) and, in Mathlib's vocabulary,
  `period_lock_minimalPeriod : Function.minimalPeriod step z = Function.minimalPeriod seqShift (code z)`
  for `z ∈ Function.periodicPts step` (`seqShift` is the one-sided shift on sequences).
- Line 203, first sentence. `return_replicate_iff`, `integralReturnPoints_replicate :
  integralReturnPoints (List.replicate d b).flatten = integralReturnPoints b` for `d ≥ 1`, and the
  word-level and counting forms `mem_integralReturnWords_replicate_iff`,
  `integralReturnWords_replicate_card`. **Verified**; primitivity of `b` is not needed. These are
  marked returns, as everywhere in this inventory.
- `thm:order` for points of `ℚ × ℚ` with odd denominators under `ratStep`, with the manuscript's
  hypothesis "`q` least positive with `qz ∈ E`" written literally as
  `IsLeast {m | ClearsDen z m} q`:

~~~lean
theorem rat_block_return {z : ℚ × ℚ} (hz : OddDen₂ z) {q : ℕ}
    (hq : IsLeast {m : ℕ | ClearsDen z m} q)
    (hper : ∃ N : ℕ, 0 < N ∧ ratStep^[N] z = z)
    (k : ℕ) (hw : ∀ i, ratCode z (i + k) = ratCode z i) (e : ℕ) :
    ratStep^[e * k] z = z ↔
      (q : ℤ) ∣ ((2 : ℤ) ^ k) ^ e - (3 ^ oddCount (ratCode z) k) ^ e
theorem rat_least_period_orderOf ... (hk : 0 < k) (hw ...)
    (hmin : ∀ r : ℕ, 0 < r → (∀ i, ratCode z (i + r) = ratCode z i) → k ≤ r)
    (u : (ZMod q)ˣ) (hu : (u : ZMod q) * 2 ^ k = 3 ^ oddCount (ratCode z) k) :
    IsLeast {n : ℕ | 0 < n ∧ ratStep^[n] z = z} (k * orderOf u)
~~~

  The unit `u = A·B⁻¹` is given by its defining equation; it exists and is unique under the
  hypotheses (`rat_ratio_unit_existsUnique`), so `hu` is a definition and not an assumption.
  `rat_minimalPeriod_orderOf` gives `Function.minimalPeriod ratStep z = k * orderOf u`;
  `orderOf_unit_zmod_one` is "order one for `q = 1`". Numerator forms with a fixed odd
  denominator: `rational_block_return`, `rational_least_period_orderOf`. Oddness of `q` is
  implicit in the manuscript (the state must lie in `E₂`) and explicit in Lean.
  `rational_block_return_needs_reduced` shows the lowest-terms hypothesis cannot be dropped
  (`1 = 3/3`: the point returns after 2 steps but `3 ∤ 2² − 3`).
- Example, lines 206–209: `rationalExample_period_lock_fails` (least return time 2, least binary
  period 1), `rationalExample_colors` (colors `1, ω`), `rationalExample_minimalPeriod`,
  `rationalExample_order` (`ord₅(3·2⁻¹) = 2`). **Verified.**

"Periodic" is pure periodicity throughout. The 2-adic coding sentence of lines 193–195 (`Q` is an
isometric bijection conjugating `F` to the shift) is not part of these theorems; it is verified
separately in §3.15.

### 3.11 `thm:s4` — label permutations (manuscript 780–786)

`LabelPermutations.lean`, `LabelPermutationsE2.lean`. Status: **Verified** at `7ed173e`. The
arithmetic content is proved for rational points (`LabelPermutations`, described first below);
`LabelPermutationsE2` transports it to the model `ℤ₂ × ℤ₂` of `E₂` through the coding bijection
of §3.15 and states the theorem as in the manuscript (end of this subsection).

Set-up. `ratColorCode z n` is the color of `ratStep^[n] z` for an odd-denominator point
`z : ℚ × ℚ` (the color is read from numerator parities, `ratColorOf`; `ratColorCode_div`,
`ratColorCode_intCast` identify it with the numerator and integer codes).
`RationalRealizes c := ∃ z, OddDen₂ z ∧ ∀ n, ratColorCode z n = c n`. In the manuscript a label
permutation `σ` acts on `E₂` as `Q⁻¹ ∘ σ ∘ Q`; the image of a rational point `z` has rational
coordinates exactly when the relabeled code `σ ∘ code(z)` is the code of a rational point, which
is `RationalRealizes (σ ∘ ratColorCode z)`. That translation uses two facts about `E₂`: `Q` is a
bijection from `E₂` onto all color sequences (`padicCode_bijective`, §3.15), and the points of
`E₂` with rational coordinates are the odd-denominator pairs (`isRationalPoint_iff`). Both are
Lean theorems since `7ed173e`. Injectivity of the code on rational points is
`ratColorCode_injective`.

~~~lean
theorem label_perm_preserves_rational_iff (σ : Equiv.Perm CarryColor) :
    (∀ z : ℚ × ℚ, OddDen₂ z → RationalRealizes (fun n => σ (ratColorCode z n))) ↔
      σ .zero = .zero
theorem card_perm_moving_zero :
    Fintype.card {σ : Equiv.Perm CarryColor // σ .zero ≠ .zero} = 18
theorem label_perm_moves_integer_point (σ : Equiv.Perm CarryColor) (hσ : σ .zero ≠ .zero) :
    ∃ P : Point, ¬ RationalRealizes (fun n => σ (colorOf (orbit P n)))
~~~

`label_permutation_classification` bundles the three. The proof follows the manuscript:
`obstructionPoint σ a` and `obstructionPoint' σ a` are the two Weyl images of the point
`(a, −1−a)` of the expanding line; after relabeling, their codes are complementary two-letter
codes on one axis (`obstruction_codes`); a rational realization of a two-letter code lies on that
axis (`two_letter_code_on_axis`), and `thm:product` then forbids both
(`label_perm_not_both_rational`, for every `a > 0`). Conversely the six permutations fixing zero
are induced by the linear Weyl maps and preserve odd denominators and integrality
(`zero_fixing_perm_geometric`). Also proved: the integer-point form
`label_perm_preserves_integer_points_rational_iff` (already the integer points detect whether
`σ` fixes zero).

The statement on `E₂` (`LabelPermutationsE2.lean`):

~~~lean
def IsRationalPoint (z : ℤ_[2] × ℤ_[2]) : Prop :=
  ∃ x y : ℚ, ((x : ℚ_[2]) = (z.1 : ℚ_[2])) ∧ ((y : ℚ_[2]) = (z.2 : ℚ_[2]))
noncomputable def labelPermAct (σ : Equiv.Perm CarryColor) (z : ℤ_[2] × ℤ_[2]) : ℤ_[2] × ℤ_[2] :=
  padicCodeEquiv.symm (fun n => σ (padicCode z n))
theorem labelPermAct_preserves_rational_iff (σ : Equiv.Perm CarryColor) :
    (∀ z : ℤ_[2] × ℤ_[2], IsRationalPoint z → IsRationalPoint (labelPermAct σ z)) ↔
      σ .zero = .zero
theorem labelPermAct_moves_integer_point (σ : Equiv.Perm CarryColor) (hσ : σ .zero ≠ .zero) :
    ∃ P : Point, ¬ IsRationalPoint (labelPermAct σ (intToE2 P))
~~~

`label_permutation_classification_E2` bundles these with the count 18;
`card_labelPermAct_preserving_rational` gives 6 for the permutations that preserve rational
points. `labelPermAct σ` is the manuscript's action `Q⁻¹ ∘ σ ∘ Q`; it is a bijection of `E₂`
that commutes with the lattice map and preserves the metric (`labelPermAct_bijective`,
`padicStep_labelPermAct`, `e2Dist_labelPermAct`). "A point with a nonrational coordinate" is
`¬ IsRationalPoint`; `labelPermAct_integer_point_nonrational_coordinate` spells out the
disjunction over the two coordinates. The witness `P` is existential, as in the manuscript proof,
which shows that one of two explicit integer points fails
(`labelPermAct_obstruction_not_both_rational`) without saying which. For `σ` fixing zero the
action is the `ℤ₂`-linear Weyl map (`labelPermAct_eq_padicWeyl`).

### 3.12 Six Weyl-conjugate cycles, `thm:lifts`, and `n = 27` (manuscript 179–189, 203)

`WeylOrbits.lean`, `Lifts.lean`.

- Line 203, second part. Strict signs of `a`, `b`, `a − b` are invariant (`step_sign_iff`,
  `orbit_sign_iff`, `weylChamber_orbit`); the relative order of `2a − b`, `2b − a`, `−a − b` is
  invariant (`weylTriple_order_orbit`); a permutation of a triple preserving all strict
  comparisons fixes it (`triple_perm_order_fixed`). For an off-axis point
  (`OffAxis z := z.1 ≠ 0 ∧ z.2 ≠ 0 ∧ z.1 ≠ z.2`) and distinct Weyl elements `g ≠ h`,
  `weylAct_orbit_ne : orbit (weylAct g z) n ≠ orbit (weylAct h z) m` for all `n, m` (no time
  shift, no periodicity needed), and for a periodic off-axis point `weyl_six_cycles`: the six
  images are periodic with the same minimal period and their six orbits are pairwise disjoint
  finite sets. `not_offAxis_iff_exists_fixed` shows off-axis is exactly the condition under which
  no non-identity Weyl element fixes the point. **Verified.** The Weyl group is the explicit
  six-element type `WeylElt` acting through `mulOmega` and `conjPoint`.
- `thm:lifts`. With `scalarParityWord k n` the parity word of the first `k` scalar steps of `n`
  and `s` its number of ones:

~~~lean
theorem split_lifts_iff_residue (n : ℤ) (k : ℕ) (a v : ℤ)
    (hv : (2 : ℤ) ^ k ∣ v * (3 : ℤ) ^ colorMaskCount (scalarParityWord k n) - 1) :
    (∀ i < k, colorOf (orbit (a, n - a) i) ≠ CarryColor.omegaSq) ↔
      ∃ S, S ⊆ range (colorMaskCount (scalarParityWord k n)) ∧
        (2 : ℤ) ^ k ∣ a + v * ∑ i ∈ S, maskWeight (scalarParityWord k n) i
~~~

  Distinct residues: `maskWeight_subsetSum_ne` (two different subsets of the odd positions have
  subset sums that differ modulo `2^k`), `split_lifts_unique`, and the count
  `split_lifts_card` (exactly `2^s` residues in `[0, 2^k)` lift). Positive lifts:
  `split_positive_lift_iff` (a lift keeps both coordinates positive for all `i ≤ k` iff
  `1 ≤ a ≤ n − 1`), `split_lift_positive` (and the coordinate sum is the scalar orbit).
  **Verified**, for every integer `n` (positivity of `n` is used only in the last sentence).
  The Lean proof of distinctness goes through uniqueness of the colored coding rather than the
  manuscript's valuation argument; the statement is the same.
- Line 189. `split27_survivors_24` (of the 26 positive splits of 27 exactly `a = 13, 14` survive
  24 steps), `split27_survivors_25` (none survives 25), `scalarOrbit27_ge`, `scalarOrbit27_drop`
  (the scalar orbit stays `≥ 27` for 59 steps and is 23 at step 59),
  `split27_no_lift_to_first_drop`, `split27_residue_count` (`2^18` of `2^24` residues).
  **Verified** by kernel `decide`. As in the manuscript this refutes a proof strategy; it is not a
  positive result.

### 3.13 `thm:sparse` — counting by shifted endpoints (manuscript 351–384)

Status: **Verified**. The counting bound is `scalar_sparse` (`Sparsity.lean`, already in the
baseline). Equation (tail) holds for every finite set satisfying `ShiftBound`
(`reciprocal_bound`); `segment_shift` covers segments without repeated inputs, and
`PeriodicTail.lean` adds the missing case: `scalarOrbit_injOn_periodic` (every iterate of `T_q`
is injective on its periodic points), `periodic_shift`, and

~~~lean
theorem periodic_reciprocal_bound_abs {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q)
    (s : Finset ℤ) (hs : ∀ x ∈ s, ScalarPeriodic q x) :
    ∑ x ∈ s.filter (fun x => (Q : ℤ) ≤ |x|), (1 : ℚ) / |(x : ℚ)| ≤ 1824
~~~

with `ScalarPeriodic q x := ∃ n, 0 < n ∧ scalarOrbit q x n = x`
(`scalarPeriodic_iff_mem_periodicPts` identifies it with Mathlib's `Function.periodicPts`).
`segment_reciprocal_bound` is the segment case in the same form. Lean allows negative odd `q`
(with `|q| ≤ Q`); the manuscript takes `q` positive.

### 3.14 Companion rank bound and the finite certification variant (manuscript 778, 859–888)

`CompanionRank.lean`, `ParityTwoSided.lean`. None of these claims is a theorem environment; they
are displayed bounds and running-text claims.

- `eq:companionrank`, `eq:companionperiod` (875–886). For a positive cycle of the numerator map
  `T_r` (`scalarOrbit r`), `r` odd and not divisible by 3, with pairwise distinct states over one
  period `k` (primitivity) and `t = cycleOddCount r a k` odd states:

~~~lean
theorem companion_rank_choose_bound (r : ℕ) (a : ℤ) (k : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a) (hk : 0 < k)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k, scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j) :
    2 ^ k ≤ (r + 3) * 3 ^ (cycleOddCount r a k - 1) *
      (cycleOddCount r a k - 1 + (r + 8) / 9).choose (cycleOddCount r a k - 1)
theorem companion_cycle_period_power_bound ... (hfreq : 8 * cycleOddCount r a k < 3 * k) :
    (2 : ℕ) ^ k < (r + 3) ^ 4 * 2 ^ (8 * ((r + 8) / 9 - 1))
~~~

  Ingredients, each a theorem: the cycle identity `2^k ∏_{odd} x_i = ∏_{odd} (3x_i + r)`
  (`cycle_odd_multiplier_identity`; all-states form `cycle_multiplier_identity`); odd states of
  a cycle are not divisible by 3 (`cycle_odd_state_not_three_dvd`); a reduced cycle has
  `r ∣ 2^k − 3^t` and `3 ∤ r` (`cycle_den_dvd`, `cycle_den_not_three_dvd`); the `i`-th smallest
  of distinct positive integers coprime to 6 is at least `3i − 2` (`coprime_six_rank`) and the
  product form (`coprime_six_rank_prod`); `3^n C(N, n) ≤ 4^N`. `(r + 8) / 9` is `⌈r/9⌉`
  (`ceil_ninth_spec`). `companion_rank_two_pow_bound` is exactly the inequality that the older
  `CompanionBound.lean` took as the hypothesis `hprod`; it is now a theorem. The logarithmic
  form `k < 8u + 4 log₂(r+3) − 8` is given as `r + 3 < 2^L → k < 8(u − 1) + 4L`
  (`companion_cycle_period_bit_bound`). **Verified** for the displayed inequalities.
  Primitivity cannot be dropped: `companion_rank_fails_nonprimitive` (`r = 5`, cycle
  `1 → 4 → 2 → 1` traversed twice) — consistent with the manuscript, which says "primitive".
  Not formalized: the remark that `r/k` has lower limit at least `9/8`.
- Where `8t < 3k` comes from. It is not a property of an arbitrary `T_r`-cycle, so it stays a
  hypothesis (`hfreq`) above. `integer_cycle_frequency` proves `5k < 8s` for an integer cycle of
  `T` whose states are all `≥ 32`, and `complementary_cycleOddCount` gives `s + t = k` for
  complementary parities over one period; together they give `hfreq`.
- Line 888, `r > 245·10⁹`. `companion_denominator_gt_245b_of_integer_cycle` derives it from: an
  integer cycle with states `≥ 32`; a positive primitive `T_r`-cycle with `r` odd, `3 ∤ r`,
  complementary over one period; and `hHercher : 137500000000 < cycleOddCount 1 n k`.
  Status stays **Conditional**: the odd-count bound is Hercher's Corollary 29 with Bařina's
  verification, an external input that is now a single named hypothesis. Also assumed and not
  derived in Lean: that the companion cycle exists, is positive and primitive (lines 859–861),
  and that every nontrivial positive cycle has minimum `≥ 32`.
- `eq:complementdenom` (859–867): the frequency bound `s > 5k/8`
  (`integer_cycle_frequency`), `3^s ≤ 2^k` and the product bounds
  (`integer_cycle_multiplier_bounds`) are Lean theorems; the construction of the companion cycle
  from the complementary word, its positivity, and the conclusions `r ≥ 3`, `r ≥ 5` are not.
  **Partial** (was Paper-only).
- Line 778, finite certification variant. Two-sided parity coding for every odd denominator:
  `scalar_parity_prefix_iff : (∀ i < n, scalarOrbit q x i % 2 = scalarOrbit q y i % 2) ↔
  2^n ∣ x − y`; two denominators: `scalar_parity_prefix_iff_two_den` (`2^n ∣ r·x − q·y`);
  first disagreement exactly at `v₂(rx − qy)`: `scalar_parity_first_disagreement_padic`;
  the residue classes modulo `2^n` are in bijection with the `2^n` parity words
  (`parityWord_residue_bijective`). Certification: if the proposed complement repeats at
  `a < b` and `d = X_b − X_a ≠ 0`, complementarity fails within the first `b + v₂(d) + 1`
  digits (`complement_certificate_fail_padic`); if `d = 0` the first `b` comparisons suffice
  (`complement_certificate_forever`); both as one equivalence (`complement_certificate_iff`).
  **Verified.** The sentence "rational complement of every positive integer ⇔ no divergent
  trajectory" remains Paper-only (no complement map on `ℤ₂` in Lean).

### 3.15 The four-symbol coding of `E₂` (manuscript 191–195)

`E2Coding.lean`. Status: **Verified** at `7ed173e`, on the model `ℤ_[2] × ℤ_[2]` of `E₂` (the pair
`(a, b)` stands for `a + bω`). The ring structure of `ℤ₂[ω]` is not constructed and is not used:
the statements involve only the additive group, multiplication by 2 and 3, residues modulo 2 and
the two coordinate valuations.

- Lattice map: `padicStep` (from `RationalTransport`), with color `padicColor` and itinerary
  `padicCode z n = padicColor (padicStep^[n] z)`. It extends the integer map and the rational map
  (`padicStep_intToE2`, `padicCode_intToE2`, `padicCode_ratToPadicInt`).
- Metric: `e2Dist z z' = max ‖z.1 − z'.1‖ ‖z.2 − z'.2‖`, equal to Mathlib's product distance
  (`e2Dist_eq_dist`) and to `2^{−min(v₂(a−a'), v₂(b−b'))}` when both differences are nonzero
  (`e2Dist_eq_zpow_neg_min_valuation`; the cases with one zero difference are separate lemmas
  because Mathlib's valuation of 0 is 0, not ∞).
- Inverse branches: `padicBranch u y`, characterized by `m_u · g_u(y) = 2y − u`
  (`colorMul_mul_padicBranch`, and `coe_padicBranch` for the quotient in `ℚ₂`).

~~~lean
theorem padicBranch_bijOn (u : CarryColor) :
    Set.BijOn (padicBranch u) Set.univ {z | padicColor z = u}
theorem e2Dist_padicBranch (u : CarryColor) (y y' : ℤ_[2] × ℤ_[2]) :
    e2Dist (padicBranch u y) (padicBranch u y') = e2Dist y y' / 2
theorem padicCode_prefix_eq_iff (k : ℕ) (z z' : ℤ_[2] × ℤ_[2]) :
    (∀ i < k, padicCode z i = padicCode z' i) ↔
      ((2 : ℤ_[2]) ^ k ∣ z.1 - z'.1 ∧ (2 : ℤ_[2]) ^ k ∣ z.2 - z'.2)
theorem padicCode_isometric_conjugacy :
    Function.Bijective padicCode ∧
    (∀ z z' : ℤ_[2] × ℤ_[2], e2Dist z z' = prefixDist (padicCode z) (padicCode z')) ∧
    Function.Semiconj padicCode padicStep codeShift
~~~

`padicCodeEquiv : ℤ_[2] × ℤ_[2] ≃ (ℕ → CarryColor)` packages the bijection;
`padicCodeEquiv_conj_padicStep` is the conjugacy to the shift. Surjectivity is proved by
composing inverse branches and using completeness.

Reading notes. (1) The common-prefix metric is normalized as `prefixDist c c' = 2^{−n}` with `n`
the first index of disagreement (0 for equal sequences); the manuscript fixes no normalization,
and with this one the coding is an exact isometry. `prefixDist` is shown to be the transported
distance (`prefixDist_eq_dist`), not separately proved to be a metric. (2) "The residue class
`u` modulo `2E₂`" is `{z | padicColor z = u}`; `padicColor_eq_iff_sub_colorCorrection`
identifies it with the class of the correction vector of `u`.

### 3.16 `thm:growthdistortion` — actual growth on distinct trajectories (manuscript 307–324)

`GrowthDistortion.lean`. Status: **Verified** at `7afc4c7`, with the manuscript's hypotheses and
constants. States are followed through numerators over a fixed positive odd denominator `q`:
`R_i = height (numeratorOrbit q z i)` (max-norm of the numerator pair),
`s_N = oddCount (numeratorCode q z) N`, `B = lowRadiusCount q z N` (inputs `i < N` with `R_i < q`).

~~~lean
theorem growth_distortion {q : ℤ} (hq : q % 2 = 1) (hq0 : 0 < q) (z : Point) (N : ℕ)
    (hinj : Set.InjOn (numeratorOrbit q z) ↑(Finset.range N))
    (hne : ∀ i ≤ N, numeratorOrbit q z i ≠ (0, 0)) :
    |Real.log ((height (numeratorOrbit q z N) : ℝ) / (height z : ℝ))
        - Real.log ((3 : ℝ) ^ oddCount (numeratorCode q z) N / 2 ^ N)|
      ≤ 2 * Real.sqrt 2 * (q : ℝ) * Real.sqrt N
        + (lowRadiusCount q z N : ℝ) * Real.log (3 * (q : ℝ))
theorem lowRadiusCount_le {q : ℤ} (z : Point) (N : ℕ)
    (hinj : Set.InjOn (numeratorOrbit q z) ↑(Finset.range N))
    (hne : ∀ i < N, numeratorOrbit q z i ≠ (0, 0)) :
    (lowRadiusCount q z N : ℤ) ≤ (2 * q - 1) ^ 2 - 1
theorem rational_point_liminf_log_norm {z : ℚ × ℚ} (hz : OddDen₂ z)
    (hn : ∀ i j : ℕ, i < j → ratStep^[i] z ≠ ratStep^[j] z) :
    liminf (fun N : ℕ =>
        Real.log (max |((ratStep^[N] z).1 : ℝ)| |((ratStep^[N] z).2 : ℝ)|) / (N : ℝ)) atTop
      = (lowerExponent (ratCode z) - 1) * Real.log 2
~~~

Also proved: the step bounds `2R' = R` and `3R − q ≤ 2R' ≤ 3R + q`
(`numerator_height_even`, `numerator_height_odd_two_sided`), the local discrepancies `q/(2R)`
and `log(3q)` (`numerator_log_discrepancy_large`, `numerator_log_discrepancy_small`), the
packing bound `∑ 1/R ≤ 4√(2N)` (`sum_inv_height_le`), the upper-limit clause
(`rational_point_limsup_log_norm`, with the upper exponent written as a `limsup`), the integer
case (`liminf_log_height_of_not_eventuallyPeriodic`), and the remarks after the theorem:
positive rate iff `d_w > 1` (`liminf_log_height_pos_iff_of_no_repeat`), escape
(`tendsto_height_atTop_of_no_repeat`), failure at the fixed point `−1`
(`growth_rate_fails_at_fixed_point`), and the rate `log 3 − log 2` on the expanding line
(`expanding_line_growth_rate`, which shows the limit theorem is not vacuous).

Reading notes. (1) "Non-eventually-periodic" is "no state repeats". (2) The manuscript proof
ends with "apply `thm:fiberdim`"; only the growth-rate sentence of that theorem is used
(`liminf_log_multiplier`), not the Hausdorff-dimension equality. (3) The finite inequality is
stated for numerators; only the limit statements are transported to points of `ℚ × ℚ`.
(4) `numerator_log_discrepancy_small` needs the image nonzero: `numeratorStep 3 (−1, 0) = (0, 0)`
(`numeratorStep_can_hit_zero`).

### 3.17 `cor:criticalscarcity` — scarcity of low-surplus prefixes (manuscript 326–340)

`CriticalScarcity.lean`. Status: **Verified** at `7afc4c7`. Here `q = 1`,
`x_i = scalarOrbit 1 x i`, `s_i = visits 1 x i`, `M_i = 3^{s_i}/2^i`.

~~~lean
theorem collatz_two_sided_bound {x : ℤ} (hx : 0 < x) {N : ℕ}
    (hinj : Set.InjOn (scalarOrbit 1 x) ↑(range (N+1))) (i : ℕ) (hi : i ≤ N) :
    (x:ℝ) * ((3:ℝ)^visits 1 x i / 2^i) ≤ (scalarOrbit 1 x i : ℝ) ∧
    (scalarOrbit 1 x i : ℝ) ≤
      (64/27) * (x:ℝ) * ((3:ℝ)^visits 1 x i / 2^i) * ((i:ℝ) + 1)^((1:ℝ)/9)
theorem collatz_max_multiplier {x : ℤ} (hx : 0 < x) {N : ℕ}
    (hinj : Set.InjOn (scalarOrbit 1 x) ↑(range (N+1))) :
    ∃ i ≤ N, ((N:ℝ) + 1)^((8:ℝ)/9) / ((64/27) * (x:ℝ)) ≤ (3:ℝ)^visits 1 x i / 2^i
theorem collatz_low_multiplier_count {x : ℤ} (hx : 0 < x) {N : ℕ}
    (hinj : Set.InjOn (scalarOrbit 1 x) ↑(range (N+1))) {A : ℝ} (hA : 0 ≤ A)
    [DecidablePred fun i : ℕ => (3:ℝ)^visits 1 x i / 2^i ≤ A] :
    (#((range (N+1)).filter (fun i => (3:ℝ)^visits 1 x i / 2^i ≤ A)) : ℝ) ≤
      (64/27) * (x:ℝ) * A * ((N:ℝ) + 1)^((1:ℝ)/9)
theorem collatz_low_surplus_density_zero {x : ℤ} (hx : 0 < x)
    (hnp : ¬ ScalarEventuallyPeriodic 1 x) {β : ℝ} (hβ : β < 8/9)
    [DecidablePred fun i : ℕ =>
      (visits 1 x i : ℝ) * Real.logb 2 3 - i ≤ β * Real.logb 2 ((i:ℝ) + 1)] :
    Filter.Tendsto (fun N : ℕ =>
        (#((range (N+1)).filter (fun i =>
          (visits 1 x i : ℝ) * Real.logb 2 3 - i ≤ β * Real.logb 2 ((i:ℝ) + 1))) : ℝ) /
          ((N:ℝ) + 1)) Filter.atTop (nhds 0)
~~~

Root-free forms: `collatz_product_formula` (integers), `collatz_lower_bound`,
`collatz_upper_bound_ninth_int` (`27⁹ (2ⁿ xₙ)⁹ ≤ 64⁹ (3^{sₙ} x)⁹ (n+1)`),
`collatz_max_multiplier_ninth`.

Reading notes. (1) The upper bound at index `n` needs only `x_0, …, x_{n−1}` distinct. Some
distinctness is necessary: on the cycle `1 → 2 → 1` the ninth-power bound first fails at `i = 7`
(recomputed by the coordinator in exact arithmetic; not a Lean theorem). (2) In the last sentence "nonperiodic" must be read as "no
state repeats" (`¬ ScalarEventuallyPeriodic`): for `x = 4`, which is not a periodic point but
enters the cycle `1 → 2`, the low-surplus indices have density one (§7). (3) The density theorem
may be vacuous: a positive integer whose orbit never repeats would be a counterexample to the
Collatz conjecture. This is the manuscript's own hypothesis. (4) The `DecidablePred` arguments
only make the filters well-formed; any instance works.

### 3.18 `cor:uniform` — the limit of `|x_n|/M_n` (manuscript 386–412)

Status: **Verified** at `7afc4c7`. The displayed inequality was already
`scalar_distortion` (`Contraction.lean`), and `M_n → ∞` was `scalar_escape_multiplier`. New in
`UniformLimit.lean`:

~~~lean
theorem scalar_normalized_limit_div {q x : ℤ} (hq : q % 2 = 1)
    (h : ¬ ScalarEventuallyPeriodic q x) :
    ∃ L : ℝ, 0 < L ∧ Filter.Tendsto
      (fun n => |(scalarOrbit q x n : ℝ)| / ((3:ℝ)^(visits q x n) / 2^n))
      Filter.atTop (nhds L)
~~~

The limit is explicit in `scalar_normalized_tendsto`
(`|x| · exp(∑' log(oddStepFactor q x_i))`). Summability of the logarithmic errors is derived, not
assumed (`scalar_log_error_summable`, from `reciprocal_bound` and `segment_shift` on the tail
where `|x_i| ≥ |q|`). Supporting statements: `scalar_product_formula`,
`scalar_abs_tendsto_atTop`, `scalar_ne_zero_of_nonperiodic`. `q` is any odd integer; positivity
is not used.

### 3.19 `eq:gapcarry`, `m ≤ 2D + b_M`, and `thm:blindtrace` (manuscript 2866–2877, 2924–2936)

`GapCarry.lean` (written by the coordinator). Status: **Verified** at `0b98c66`, for every odd
`Q` and integer states of either sign. `gap q x = 2x + q`; position `i` is blind for `M` when
`M ∣ gap q (scalarOrbit q x i)`; `blindSet M q x n` is the set of blind positions `i < n`.

Gap carry. `gapCarry q x d` is defined by the manuscript's recursion `C_{0,0} = 0`,
`C_{0,d+1} = 3^{a_d} C_{0,d} + 2^d`.

~~~lean
theorem gap_carry_between (q x : ℤ) (hq : q % 2 = 1) {i j : ℕ} (hij : i ≤ j) :
    2^(j-i) * gap q (scalarOrbit q x j) =
      3^(scalarOddCount q x j - scalarOddCount q x i) * gap q (scalarOrbit q x i)
        + q * gapCarry q (scalarOrbit q x i) (j-i)
theorem gapCarry_lower (q x : ℤ) (d : ℕ) : 2^d - 1 ≤ gapCarry q x d
theorem gapCarry_upper (q x : ℤ) (d : ℕ) : gapCarry q x d ≤ 3^d - 2^d
theorem blind_twice (q x M : ℤ) (hq : q % 2 = 1) (hpos : 0 < q) {i j : ℕ} (hij : i < j)
    (hi : M ∣ gap q (scalarOrbit q x i)) (hj : M ∣ gap q (scalarOrbit q x j)) :
    M ≤ q * (3^(j-i) - 2^(j-i))
theorem blind_count_log (q x M : ℤ) (hq : q % 2 = 1) (hpos : 0 < q) (hMq : q < M) (n : ℕ) :
    ((blindSet M q x n).card : ℝ) ≤ 1 + (n : ℝ) * Real.log 3 / Real.log ((M : ℝ) / (q : ℝ))
theorem parity_mismatch_bound (q M x y : ℤ) (hq : q % 2 = 1) (n : ℕ) :
    ((range n).filter fun i => scalarOrbit q x i % 2 ≠ scalarOrbit q y i % 2).card ≤
      2 * ((range (n+1)).filter fun i => ¬ M ∣ scalarOrbit q x i - scalarOrbit q y i).card
        + (blindSet M q x n).card
~~~

Also: `gap_carry_exact` (the case `i = 0`), `gcd_gaps_dvd` (`gcd(z_i, z_j) ∣ Q C_ij`),
`carry_ne_zero`, `blind_twice_coprime` (`M ∣ C_ij` and `M ≤ 3^d − 2^d` when `M` is coprime to
`Q`; this is the step "`u_j = 0` for `1 ≤ j ≤ d`" in the proof of `thm:primepoisson`),
`blind_count_pow` (`M^{b−1} ≤ Q^{b−1} 3^{n−1}`), sharpness (`gapCarry_eq_lower`,
`gapCarry_eq_upper`, `gapCarry_sharp`). The consequence drawn from `m ≤ 2D + b_M` for
`cor:absolutelag` (linearly many unequal residues) is not formalized; that corollary is
Conditional.

Blind trace. `SameTrace q M x z n` says that `x` and `z` have the same residues modulo `M` at
times `0, …, n`. `Compatible q M z n w` says that some integer has the trace of `z` and parity
word `w`.

~~~lean
theorem sameTrace_iff (q M x z : ℤ) (hq : q % 2 = 1) (hM : M % 2 = 1) (n : ℕ) :
    SameTrace q M x z n ↔ M ∣ x - z ∧ ∀ i < n,
      (scalarOrbit q x i % 2 = scalarOrbit q z i % 2 ∨ M ∣ gap q (scalarOrbit q z i))
theorem compatible_card (q M z : ℤ) (hq : q % 2 = 1) (hM : M % 2 = 1) (n : ℕ) :
    Nat.card {w : Fin n → Bool // Compatible q M z n w} = 2 ^ (blindSet M q z n).card
theorem compatible_class_unique (q M z : ℤ) (hq : q % 2 = 1) (hM : M % 2 = 1) (n : ℕ)
    {x y : ℤ} (hx : SameTrace q M x z n) (hy : SameTrace q M y z n)
    (hw : parityWord q n x = parityWord q n y) : M * 2^n ∣ x - y
theorem sameTrace_of_class (q M z : ℤ) (hq : q % 2 = 1) (hM : M % 2 = 1) (n : ℕ)
    {x y : ℤ} (hx : SameTrace q M x z n) (hd : M * 2^n ∣ y - x) :
    SameTrace q M y z n ∧ parityWord q n y = parityWord q n x
theorem compatible_card_resolve (q M M' z : ℤ) (hq : q % 2 = 1) (hM : M % 2 = 1)
    (hM' : M' % 2 = 1) (h : IsCoprime M M') (n : ℕ) :
    Nat.card {w : Fin n → Bool // Compatible q M z n w} =
      2 ^ ((blindSet M q z n).card - (blindSet (M * M') q z n).card) *
        Nat.card {w : Fin n → Bool // Compatible q (M * M') z n w}
~~~

Also: `compatible_iff` (a word is compatible iff it agrees with the word of `z` off the blind
positions), `compatible_pos_witness` (every compatible word has a positive witness, as the
manuscript works with positive integers), `fiber_card_eq` (exactly `2^{b_M}` integers of
`[0, M·2^n)` have the trace; the equality version of `TraceRecovery.fiber_card`, which was an
upper bound for `Q = 1`), `blindSet_mul` ("joint blindness is intersection"),
`exists_lift_with_word` (the initial residue alone leaves all words possible). Example of line
2877, kernel-checked: `blind_192751_five`, `blind_192751_thirtyFive`,
`blind_192751_threeEightyFive` (20, 4, 0 blind positions in 108 steps), `compatible_192751`.

Reading notes. (1) The last sentence of the theorem is stated for any odd modulus `M'` coprime
to `M`, which includes the manuscript's prime `q ∤ M`; "resolves `b_M − b_{Mq}` bits" is the
statement that the number of compatible words is divided by `2^{b_M − b_{Mq}}`. (2) `M` odd is
needed for `sameTrace_iff` and the count; `parity_mismatch_bound` needs no hypothesis on `M`.
(3) The counting-model sentences of line 2879 (entropy of the trace, `Σ 2^{b_M} = 2^n` over
traces) are not formalized.

### 3.20 `thm:dominantprime` — dominant primes give full multiplicative rank (manuscript 2996, 3006–3019)

`DominantPrime.lean`, namespace `ColoredCarry.DominantPrime`, verified at `eca3cec`. Status of
the environment: **Verified**. The index set is any finite type `ι`; `z : ι → ℕ` with every
`z i > 0`; valuations are `Nat.factorization`.

~~~lean
theorem exists_dominant_prime (z : ι → ℕ) (hz : ∀ i, 0 < z i) (i : ι)
    (h : ∏ j ∈ univ.erase i, Nat.gcd (z i) (z j) < z i) :
    ∃ p : ℕ, p.Prime ∧
      ∑ j ∈ univ.erase i, (z j).factorization p < (z i).factorization p

theorem dominant_prime_theorem (z : ι → ℕ) (hz : ∀ i, 0 < z i)
    (h : ∀ i, ∏ j ∈ univ.erase i, Nat.gcd (z i) (z j) < z i) :
    (∃ q : ι → ℕ, Function.Injective q ∧ ∀ i, (q i).Prime ∧
        ∑ j ∈ univ.erase i, (z j).factorization (q i) < (z i).factorization (q i)) ∧
      LinearIndependent ℚ (fun i : ι => fun p : ℕ => ((z i).factorization p : ℚ)) ∧
      ∀ e : ι → ℤ, ∏ i, (z i : ℚ) ^ (e i) = 1 → e = 0

theorem window_dominant_of_large (q x : ℤ) (hq : q % 2 = 1) (hpos : 0 < q) (a L : ℕ)
    (hbig : ∀ i : Fin L, q.toNat ^ (L - 1) * 3 ^ (L * (L - 1) / 2) < PrimeCuts.mark q x (a + i))
    (i : Fin L) :
    ∏ j ∈ univ.erase i,
        Nat.gcd (PrimeCuts.mark q x (a + i)) (PrimeCuts.mark q x (a + j)) <
      PrimeCuts.mark q x (a + i)

theorem small_windows_card_le (q x : ℤ) (hq : q % 2 = 1) (hpos : 0 < q) (n L : ℕ)
    (hx : ∀ m < n, 0 < scalarOrbit q x m)
    (hinj : ∀ m < n, ∀ k < n, scalarOrbit q x m = scalarOrbit q x k → m = k) :
    ((range n).filter fun a => a + L ≤ n ∧
        ∃ i < L, PrimeCuts.mark q x (a + i) ≤ threshold q L).card ≤ L * threshold q L
~~~

- "Each position has a different prime `q_i`": `exists_dominant_prime`,
  `dominant_prime_injective`. Proof as in the manuscript (truncating every summand at the
  exponent of `z_i`; if no prime dominates, `z_i` divides the product of the gcds).
- "Full multiplicative rank", in both forms of the definition at manuscript line 2996: the
  columns `(v_p(z_i))_p` are linearly independent over `ℚ`
  (`valuation_columns_linearIndependent`), and the only integral relation `∏ z_i^{e_i} = 1` is
  the trivial one (`full_multiplicative_rank`). Both come from `diag_dominant_trivial` (a
  nonnegative matrix that is strictly diagonally dominant along its rows has trivial kernel, over
  any linearly ordered commutative ring). The manuscript's sentence that the two forms are
  equivalent in general is not proved; each is proved under the theorem's hypothesis.
- "A sufficient condition is `min z_i > Q^{L−1} 3^{L(L−1)/2}`": `window_dominant_of_large`,
  `window_full_rank_of_large`, for windows of gaps `mark q x (a+i) = |2 x_{a+i} + Q|` of
  `scalarOrbit q x`, any odd `Q > 0`, any integer start (`gcd_mark_le`: two gaps at distance
  `d` have gcd at most `Q 3^d`, from `PrimeCuts.common_bound`; `sum_dist_le`:
  `∑_{j≠i} |i − j| ≤ L(L−1)/2`).
- Remark after the theorem (3019), "at most `L Q^{L−1} 3^{L(L−1)/2}` windows can fail among
  `n` distinct states": `small_windows_card_le` (hypotheses: the `n` states are positive and
  distinct), with `window_full_rank_outside_small`. **Verified.** The sentence "this is `o(n)`
  for `L = ⌊c√(log n)⌋` with `c < √(2/log 3)`" is Paper-only.
- Example `(125, 63, 95)`: `example_125_63_95` (these are the first three gaps of the orbit of
  62 for `Q = 1`; 5 is shared, 25 divides only the first). **Verified.** The two rank
  computations (rank 108 on the 108 inputs from 192751; rank 47 on the first 70 inputs from 27)
  are not kernel-checked; the auditors recomputed them with exact integer elimination, which is
  evidence only.

### 3.21 `thm:fiberdim` — Hausdorff dimension of the binary fiber (manuscript 274–283)

`FiberDimension.lean`, verified at `1b428c5`; written by a subagent, recompiled and compared
with the manuscript by the coordinator. Status of the environment: **Verified**.

~~~lean
def binaryFiber (w : ℕ → Bool) : Set (ℤ_[2] × ℤ_[2]) :=
  {z | ∀ n, (padicCode z n ≠ CarryColor.zero ↔ w n = true)}

theorem dimH_binaryFiber (w : ℕ → Bool) :
    dimH (binaryFiber w) = ENNReal.ofReal (lowerExponent w)

theorem binaryFiber_dimension_and_growth (w : ℕ → Bool) :
    dimH (binaryFiber w) = ENNReal.ofReal (lowerExponent w) ∧
    liminf (fun n : ℕ =>
        Real.log ((3 : ℝ) ^ (oddCount w n) / (2 : ℝ) ^ n) / (n : ℝ)) atTop =
      ((dimH (binaryFiber w)).toReal - 1) * Real.log 2
~~~

- Model: `E₂` is `ℤ_[2] × ℤ_[2]` with the sup metric, which is the manuscript metric
  (`e2Dist_eq_dist`, `edist_eq_ofReal_e2Dist`); `dimH` is Mathlib's Hausdorff dimension
  (values in `ℝ≥0∞`; `toReal_dimH_binaryFiber` is the real-valued form). The binary itinerary
  is "colour at time `n` is nonzero"; on integer points it is `code`
  (`intToE2_mem_binaryFiber_iff`), on rational points with odd denominators it is the
  `ratStep` itinerary (`ratToPadicInt_mem_binaryFiber_iff`).
- No hypothesis on `w`. Edge cases are proved separately and agree with the formula: all zeros
  (`binaryFiber_const_false`: the fiber is `{0}`), eventually zero
  (`ncard_binaryFiber_of_eventually_false`: exactly `3^{s}` points, dimension 0), all ones
  (`dimH_binaryFiber_const_true`: `log₂ 3`), the critical word (`dimH_binaryFiber_criticalWord`:
  dimension 1).
- Sentences of the manuscript's proof that are theorems: "the fiber meets `3^{s_k}` ambient
  cylinders of diameter `2^{-k}`" (`ncard_cylinders_meeting_binaryFiber`,
  `ediam_closedBall_two_zpow`); the upper bound by covering (`dimH_binaryFiber_le`).
- **Deviation in the proof, not in the statement.** The manuscript's lower bound uses the
  measure giving each depth-`k` cylinder mass `3^{-s_k}` and the mass distribution principle.
  Neither is formalized. The Lean lower bound (`ofReal_lowerExponent_le_dimH_binaryFiber`) reads
  the colours at the ones of `w` as ternary digits (`fiberTernary`), which maps the fiber onto
  `[0, 1]` when `w` has infinitely many ones and is `d`-Hölder for every `0 < d < d_w`
  (`holderOnWith_fiberTernary`), and uses Mathlib's `HolderOnWith.dimH_image_le`. No statement
  about Hausdorff measure at the critical exponent is proved.
- Consequences: `subcritical_iff_dimH_binaryFiber_lt_one` (`Subcritical w ↔ dim_H X_w < 1`),
  `dimH_binaryFiber_le_logb`, `exists_dimH_binaryFiber_eq` (every value in `[0, log₂ 3]` is the
  dimension of some fiber). With this, the hypothesis "`d_w < 1`" of `thm:subcritical` is a
  statement about a Hausdorff dimension in Lean as well.

### 3.22 `tab:counts` — all six cells, by a verified fast counter (manuscript 158–175)

`FastCounts.lean`, verified at `d04abfc`; written by a subagent, recompiled and compared with
the manuscript by the coordinator. Status of the table: **Verified**.

~~~lean
noncomputable def cellCount (k s n : ℕ) : ℕ :=
  ∑ b ∈ cellMasks k s, (returnPointsWithSupport b n).card

theorem cellCount_eq_fastCount (k s n : ℕ) :
    cellCount k s n =
      fastCount (carryTest ((2 : ℤ) ^ k - 3 ^ s).natAbs) n k s 1 0 0 0 false false false

theorem cellCount_8_5 : cellCount 8 5 1 = 0 ∧ cellCount 8 5 2 = 0 ∧ cellCount 8 5 3 = 96
theorem cellCount_11_7 : cellCount 11 7 1 = 33 ∧ cellCount 11 7 2 = 0 ∧ cellCount 11 7 3 = 0
theorem cellPolarityCount_8_5 :
    cellPolarityCount (fun t => 0 < t) 8 5 3 = 48 ∧
      cellPolarityCount (fun t => t < 0) 8 5 3 = 48
~~~

- `cellMasks k s` is the set of binary words of length `k` with `s` ones
  (`mem_cellMasks_iff`, `cellMasks_card`). `cellCount k s n` sums, over those words, the number
  of integral points that return after `k` steps along the word and use exactly `n` nonzero
  colors (`returnPointsWithSupport` of §3.1, whose membership lemma says the point really follows
  the dynamics).
- `fastCount` is a counter by primitive recursion on natural-number accumulators;
  `fastCount_eq_card` proves, for every `k, s, n` and every leaf test, that it counts the
  colored words of the cell whose carry passes the test. Each number is then a closed evaluation
  by the kernel (`decide +kernel`); no compiled code is trusted. The `(11,7)` cell (721,710
  words) is split by `fastCount_node` into 81 separately stated sub-counts joined by 26 node
  lemmas; these 107 statements were generated by a script, and each is checked by the kernel.
- Rows: `cellCount_1_1` (3, 0, 0), `cellCount_2_1` (6, 0, 0), `cellCount_3_2` (9, 18, 0),
  `cellCount_5_3` (0, 0, 0), `cellCount_8_5` (0, 0, 96), `cellCount_11_7` (33, 0, 0). Column
  "Words tested": `card_colorWords_oddCount` (`binom k s · 3^s` in general) and
  `card_colorWords_oddCount_cells`. Column `D`: `cell_denominators`. Caption (48 positive and 48
  negative three-color points in the `(8,5)` cell): `cellPolarityCount_8_5`. Totals:
  `cellTotal_8_5` (96), `cellTotal_11_7` (33).
- As in the table, the counts are of marked starting points of `k`-step returns, "including
  periodic words whose period may divide `k`". No least-period or primitive-cycle statement is
  made.

### 3.23 Finite parts of `thm:primesupport` and `thm:exclusive` (manuscript 2946–2992)

`ExclusivePrimes.lean`, namespace `ColoredCarry.ExclusivePrimes`, verified at `713edca`. Both
environments remain **Partial**: their conclusions are asymptotic (`o(n)` exceptional positions or
windows), and the spacing count, the prime-counting estimate and the limit are not formalized.
What is proved are the finite statements their proofs use, for every odd `Q > 0` and every
integer start.

~~~lean
def windowCarry (q x : ℤ) (a L : ℕ) (i : Fin L) : ℤ :=
  ∏ j ∈ univ.erase i, q * pairCarry q x (a + i) (a + j)

def Exclusive (q x : ℤ) (a L : ℕ) (i : Fin L) (p : ℕ) : Prop :=
  p.Prime ∧ p ∣ mark q x (a + i) ∧ ∀ j : Fin L, j ≠ i → ¬ p ∣ mark q x (a + j)

theorem no_exclusive_above (q x : ℤ) (hq : q % 2 = 1) (a L : ℕ) (i : Fin L) (T : ℕ)
    (hno : ∀ p, T < p → ¬ Exclusive q x a L i p) (p : ℕ) (hp : p.Prime)
    (hpi : p ∣ mark q x (a + i)) : p ≤ T ∨ (p : ℤ) ∣ windowCarry q x a L i

theorem three_window_no_exclusive_iff (x : ℤ) (hx : 0 < x) :
    (∀ p : ℕ, p.Prime → p ∣ mark 1 x 0 → p ∣ mark 1 x 1 ∨ p ∣ mark 1 x 2) ↔
      (∃ a : ℕ, 0 < a ∧ mark 1 x 0 = 3 ^ a) ∨ (∃ a : ℕ, a % 2 = 1 ∧ mark 1 x 0 = 5 ^ a)
~~~

- Proof of `thm:exclusive`, first paragraph. `pairCarry` is `C_{ij}` in either order and
  `windowCarry` is `D_i = ∏_{j≠i} Q C_{ij}`. "Any prime shared with some other position divides
  `D_i`": `shared_dvd_windowCarry`. "`D_i ≤ Q^{L−1} 3^{L(L−1)/2}`": `windowCarry_le`. "This
  positive integer depends only on the word and position": `windowCarry_pos`,
  `windowCarry_congr` (two windows whose first `L − 1` states have the same parities have the
  same `D_i`). "If the claimed prime is absent, every prime of `z_i` belongs to the list":
  `no_exclusive_above`, with the converse `exclusive_of_not_dvd_windowCarry`. "Every listed
  prime is at most `B`": `prime_dvd_windowCarry_le` (a prime dividing `D_i` is at most
  `max Q 3^{L−1}`).
- Proof of `thm:primesupport`, first paragraph. "The product of `r` distinct primes is at least
  `(r+1)!`": `factorial_le_prod_primes`. "Each pair has `O_Q(L/log 2L)` distinct common prime
  factors": only the exact form `common_primes_factorial` (two gaps at distance `d` have `r`
  distinct common primes from a given set only if `(r+1)! ≤ Q(3^d − 2^d)`). "Counting repeated
  factors as in `eq:reuse`, now without weights": `incidences_le`.
- Remark after `thm:exclusive` (2992), **Verified**: `three_window_no_exclusive_iff`,
  `three_window_first_not_exclusive_iff` (in terms of `Exclusive`), `example_62_no_exclusive`
  (`x_0 = 62`, gaps 125, 63, 95). The Lean statement makes the manuscript's "a power of 3"
  precise as a positive power (`z_0 = 1` cannot occur for `x_0 > 0`).
- Not formalized: the choice `L = ⌈(s log 2s)^{1/3}⌉` and the incidence total, the spacing bound
  with `M = q^E`, the count `(1+sE)^k`, `π(B) ≪ B/log 2B`, the count of failing windows
  `L 2^{L−1} exp(O_Q(L³/log L))`, the second (low-visit) assertion of `thm:exclusive`, and the
  variant for `x_i` on odd positions.

### 3.24 Sparse carry identity, ternary carry tree, no three paired copies (manuscript 1007–1011, 1949–1969, 2214–2264)

`SparseCarry.lean`, namespace `ColoredCarry.SparseCarry`, verified at `20ca0b7`; written by a
subagent, recompiled and compared with the manuscript by the coordinator. A *word* is a list of
labels `[a_1, …, a_r]`, each standing for a complete run `1^{a} 0` of the shortened map with a
single even step; `S = w.sum`, `K = S + w.length`, `N = 3^S`, `D = 2^K`. The normalized
coordinate of a raw state `n` is `x` with `n = 6x + 1`.

~~~lean
def carry : List ℕ → ℤ
  | [] => 0
  | a :: w => 3 ^ w.sum * runCarry a + 2 ^ (a + 1) * carry w

theorem carry_of_scalar_runs {w : List ℕ} (hw : ∀ a ∈ w, 1 ≤ a) {x y : ℤ}
    (h : RunsFollow w (6 * x + 1) (6 * y + 1)) :
    2 ^ (w.sum + w.length) * y = 3 ^ w.sum * x + carry w

theorem sparse_carry {w : List ℕ} (hne : w ≠ []) (hw : ∀ a ∈ w, 1 ≤ a) :
    carry w = 3 ^ (w.sum - 1) - 2 ^ (w.sum + w.length - 2) +
      ∑ i ∈ Finset.Ico 1 w.length,
        (2 : ℤ) ^ ((w.take i).sum + i - 2) * 3 ^ (w.sum - (w.take i).sum - 1)

theorem carry_sub_padicVal {u u' t : List ℕ} {a a' : ℕ} (ha : 1 ≤ a) (ha' : 1 ≤ a')
    (hne : a ≠ a') (hlen : (u ++ a :: t).length = (u' ++ a' :: t).length)
    (hsum : (u ++ a :: t).sum = (u' ++ a' :: t).sum) :
    padicValInt 3 (carry (u ++ a :: t) - carry (u' ++ a' :: t)) = t.sum + min a a' - 1

theorem no_three_consecutive_copies_scalar (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ) (b : ℕ)
    (hb : 1 ≤ b) (hw : ∀ i < 3 * b, w i ≠ [] ∧ ∀ a ∈ w i, 2 ≤ a) (hv : ∀ i < 3 * b, 1 ≤ v i)
    (hpos : ∀ i < 3 * b, 0 < y i)
    (hexp : ∀ i < 3 * b, RunsFollow (w i) (6 * y i + 1) (6 * z i + 1))
    (hcon : ∀ i < 3 * b, RunsFollow (List.replicate (v i) 1) (6 * z i + 1) (6 * y (i + 1) + 1))
    (hflank : ∃ (a : ℕ) (t : List ℕ) (m : ℤ), 2 ≤ a ∧ RunsFollow (a :: t) (6 * y (3 * b) + 1) m)
    (hrec : ∀ i < 2 * b, valleyCoord (w i) (y i) = valleyCoord (w (i + b)) (y (i + b)) ∧
      peakCoord (w i) (z i) = peakCoord (w (i + b)) (z (i + b))) :
    y 0 = y b ∧ y b = y (2 * b)
~~~

- Definitions and composition law (1007–1011, 1217, 1949–1951): `carry` is defined by the
  run-by-run recursion; `carry_append` (`c_{UV} = N_V c_U + D_U c_V`) and `wordMap_eq` (`carry w`
  is the constant of the composed affine map `(N x + c_w)/D`) are theorems.
  `carry_of_scalar_runs` connects it with `scalarOrbit 1`; `RunsFollow w n m` says that the
  shortened map really performs the runs of `w` from `n` and arrives at `m`. **Verified.**
- Sparse carry identity (2215–2221): `sparse_carry`, with the subtraction-free form
  `twelve_carry` and the two-label case `carry_pair`. Holds for labels `≥ 1` (the manuscript
  works with labels `≥ 2`); fails with a label 0 (kernel-checked example in the file).
  **Verified.**
- Valuation formula (2222–2231): `carry_sub_padicVal`, `carry_sub_dvd`,
  `carry_sub_padicVal_of_ne`, `carry_injective`. **Verified.** The file contains kernel-checked
  examples showing that equal sums, equal lengths and labels `≥ 1` are each needed.
- Ternary carry tree (2233–2247): `no_three_equal_valuations`, `two_child`, `two_child_card`
  (each occupied residue modulo `3^e` has at most two occupied lifts), `no_three_term_ap`,
  `no_three_term_gp`, `carry_gcd_six`. **Verified.** The geometric-progression statement needs
  labels `≥ 2`, as in the manuscript: with a label 1 the carries 9, 12, 16 of `[2,1,1]`,
  `[1,2,1]`, `[1,1,2]` form one (kernel-checked).
- "No three consecutive distinct paired copies" (2249–2264): **Verified for an explicit model**
  of the manuscript's informal hypotheses, `no_three_consecutive_copies_scalar` (and the
  coordinate-level `no_three_consecutive_copies`). The model: `3b` consecutive circuits of an
  actual positive trajectory of `scalarOrbit 1`, each an expanding word with labels `≥ 2`
  followed by a contraction `A^v`, `v ≥ 1` (runs with label 1), followed by an expanding run;
  the window is the sequence of rational pairs `(r_y, r_z)` (`valleyCoord`, `peakCoord`); three
  consecutive copies means that this sequence has period `b` over the `3b` circuits. Conclusion:
  the three starting valleys coincide. The Lean hypotheses are a subset of the manuscript's
  (the first valley need not follow a contraction), and the proof recovers the slope from the
  pair of coordinates instead of using the exact-clocks table. A reader who interprets "fully
  flanked" or "paired projective window" differently should compare with the docstrings of
  `Circuit` and of the two theorems.
- "Paired-window carry content" (1971–2005): in this module only the one-stretch core
  (`Circuit.scale`: two circuits with the same pair of coordinates have the same clocks and
  proportional endpoints and carries). The whole theorem, including `h, k ≥ 5`, the
  divisibility of the carry contents and `min(g_0, g_{L−1}) ≥ 5^{L−1}`, and the packing bound
  (2269–2278) are **Verified** in `PairedContent` at `f75c75d` (§3.39). The exact-clocks table
  (1955–1969) is Paper-only.

### 3.25 Word-level calculus of the carry `H(w)` and its consumers (manuscript 49–52, 3080–3112, 3200, 3672–3698, 3713–3748, 4764–4786, 4851)

`CarryCalculus.lean`, namespace `ColoredCarry.CarryCalculus`, verified at `2294da4`; written by a
subagent, recompiled and compared with the manuscript by the coordinator. The carry is **not
redefined**: every statement is about the existing `ResonantClosure.C w n` (the manuscript's
`H(w)` for the first `n` letters of `w : ℕ → Bool`), `ResonantClosure.D w n = 2^n − 3^s` and
`oddCount w n = s`. A subword is `shift w m = fun i => w (i + m)`; cyclic rotation is
`rot n k w = fun i => w ((i + k) % n)`; `G w n = Int.gcd (C w n) (D w n)` is the manuscript's
`G(w) = gcd(H(w), |D|)`. A list interface (`carry`, `ones`, `denom`, `cancel`) is defined through
these and proved to agree with them.

~~~lean
theorem C_eq_sum (w : ℕ → Bool) (n : ℕ) :
    C w n = ∑ j ∈ Finset.range n,
      digit (w j) * 2 ^ j * 3 ^ (oddCount w n - oddCount w (j + 1))

theorem C_add (w : ℕ → Bool) (m k : ℕ) :
    C w (m + k) = 3 ^ oddCount (shift w m) k * C w m + 2 ^ m * C (shift w m) k

theorem word_eq_of_carry_eq (n : ℕ) : ∀ (w w' : ℕ → Bool),
    oddCount w n = oddCount w' n → C w n = C w' n → ∀ i < n, w i = w' i

theorem G_rot (n k : ℕ) (w : ℕ → Bool) : G (rot n k w) n = G w n

theorem cancelpack (a : ℕ → Bool) (n i j : ℕ) (hr : j - i ≤ n)
    (hrep : ∃ t, i ≤ t ∧ t < j ∧ a t ≠ a (t + n)) :
    Nat.gcd (G (shift a i) n) (G (shift a j) n) < 3 ^ (j - i)

theorem mech_no_cycle (n s h : ℕ) (hn : 3 ≤ n) (hs0 : 0 < s) (hsn : s < n)
    (hcop : Nat.Coprime s n) :
    ¬ ∃ x : ℤ, 0 < x ∧ Realizes (mech n s h) x n

theorem shared_suffix_bound_loops (m x : ℤ) (a b : Bool) (A B S : List Bool)
    (hab : a ≠ b) (hm3 : IsCoprime m 3)
    (hA : Arc m ((a :: A) ++ S) x x) (hB : Arc m ((b :: B) ++ S) x x) :
    |m| < weightPow (a :: A) * weightPow S * weightPow (b :: B)

theorem joining_path_test (m x y : ℤ) (a p : Bool) (A P B : List Bool) (hap : a ≠ p)
    (hBne : B ≠ []) (hA : Arc m (a :: A) x x) (hB : Arc m B y y)
    (hP : Arc m (p :: P) x y) :
    |m| < 2 * (weightPow (a :: A) * weightPow (p :: P) * weightPow B)
~~~

- `eq:weights` (49–52): `C_eq_sum` proves that the recursively defined `ResonantClosure.C` is
  the manuscript's sum `∑ 3^{s−1−i} 2^{j_i}` (the exponent of 3 is the number of later ones).
  **Verified.**
- Carry calculus (3109, 3200, 4764–4768): concatenation `C_add`, `D_add`, `C_add_three`,
  `carry_append`; parity = first letter, `C_emod_two` (needs `0 < n`); bounds `C_nonneg`,
  `C_le` (`C ≤ 2^{n−s}(3^s − 2^s)`), `C_lt_weight`, `C_add_pow_le_three_pow`
  (`C + 2^n ≤ 3^n`), with the attaining words, and the extra lower bound `C_lower`
  (`3^s − 2^s ≤ C`). **Verified.**
- "Length, count and carry determine the word" (3109): `word_eq_of_carry_eq`,
  `list_eq_of_carry_eq`. **Verified.** The equal-count hypothesis, which the manuscript states,
  is needed: `11100` and `10001` both have length 5 and carry 19 (`carry_collision`,
  kernel-checked).
- Rotation (3084, 3092, 3688, 3717): `C_slide` (no hypothesis), `C_slide_of_eq` and `C_rot`
  (`2H(rot w) = 3^{a}H(w) + aD`), `G_slide`, `G_stretch`, `G_rot`, `cancel_rotate`
  (`G` is invariant under every rotation, for every `n` and with no coprimality hypothesis),
  `D_isCoprime_six` (`gcd(D, 6) = 1` for `s > 0`). The baseline entry "rotation leaves `G_i`
  unchanged" (near 3092) was Partial; it is now **Verified**.
- `thm:cancelpack` (3094–3112), row 62: **Partial.** Proved: the first display
  `gcd(G_i, G_j) < 3^r` (`cancelpack`; "representatives `i < j`" is rendered as "a mismatch
  `a_t ≠ a_{t+n}` occurs for some `i ≤ t < j`", which is what the proof uses, and the bound
  fails without it: `a = 000`, `n = 2`, `r = 1` gives gcd 3), coprimality at distance one
  (`cancelpack_adjacent`) and two (`cancelpack_distance_two`, for `n ≥ 2`), and the example
  `011000110` with width-six cancellations 5, 1, 1, 5 (`cancelpack_distance_three_example`).
  The product budget `eq:cancelbudget` and the counting assertion were added at `034d32c`
  (`CancelBudget.lean`, §3.29); the row is now **Verified**.
- `thm:gcdlaw` (3183–3211), row 65: stays **Paper-only**; only the deterministic
  suffix-uniqueness step of line 3200 is in Lean (`suffix_unique`, under weaker hypotheses than
  the manuscript's: `m` odd, coprime to `a`, `3^l ≤ m`).
- Balanced-word obstruction (3672–3698, running text): **Partial.** Proved for the mechanical
  words `mech n s h` of coprime clocks `0 < s < n`: one adjacent swap between intercepts 0 and 1
  (`mech_swap`), the swap identity (`carry_swap`, `C_swap`), `G = 1` (`G_mech`, `mech_gcd`),
  `D ≠ 1` for `n ≥ 3` (`D_ne_one`), and no positive integer cycle (`mech_no_cycle`, in terms of
  `ResonantClosure.Realizes`). `mech_floor` shows that `mech` is the manuscript's floor
  difference. Not formalized: the reduction of an arbitrary primitive balanced cyclic word to a
  mechanical word (3676–3683) and the sentence about primitive state cycles.
- Near-mechanical and anchored denominator theorems (3713–3768, 3804–3862), rows 74–75:
  the agreement-run step is proved, `rot_agreement_two_le`
  (`G·2^ℓ ≤ |H_i − H_j|` for two rotations that agree on `ℓ` letters and differ as words),
  with distinctness of rotated carries `rot_eq_of_carry_eq` and the ternary divisibility
  `rot_agreement_three` (the inequality form `G·3^k ≤ …` is not stated separately). Row 74 is
  **Partial**; row 75 stays **Paper-only** because anchors are not formalized. Not formalized
  in either: the size bounds `H_i ≤ s·2^n·3^{b−1}` and `H_i ≤ s·2^n`, the mismatch counts, the
  final inequalities.
- `thm:two_branch` (4755–4825), row 91: **Partial.** Both tests of the proof are theorems.
  Shared-suffix test (4769–4772): `shared_suffix_test_loops`, `shared_suffix_bound_loops`;
  as worded in the manuscript (two loops `AS`, `BS` at one vertex) they need `m` coprime to 3
  to cancel `3^{s_S}`; this is the standing assumption of the section (`m ≥ 5` coprime to six,
  line 4676), so the Lean hypothesis `IsCoprime m 3` adds nothing. The variants
  `shared_suffix_test`, `shared_suffix_bound`, where both loops pass through a common
  intermediate vertex, need no coprimality. Joining-path test (4774–4786): `joining_path_identity`, `joining_path_dvd`,
  `joining_path_odd`, `joining_path_test`. Conclusions are in multiplicative form
  (`|m| < 2^{w_A}·2^{w_S}·2^{w_B}` with `weightPow P = 2^{|P|−s_P}·3^{s_P}`). `Arc` is the
  cleared congruence `m ∣ 3^{s_P} x + C_P − 2^{|P|} y`; as for `ResonantClosure.Walk`, labels
  are not tied to parities of representatives (`arc_of_walk_segment` shows that every segment
  of a `Walk` is an `Arc`). Not formalized: the graph case analysis that turns the tests into
  `b ≤ 2` and `b ≤ 1`, and the tensor-rank assertion.
- `thm:interlace` (4837–4890), row 92: stays **Paper-only**; only the three-word carry formula
  of line 4851 is in Lean (`carry_append_three`, `C_add_three`).

### 3.26 `lem:pairedmass` and the carry formula of line 1514, for every odd `Q` (manuscript 1514–1519, 1528–1543)

`PairedMass.lean`, namespace `ColoredCarry.PairedMass`, verified at `e53936b`; written by a
subagent, recompiled and compared with the manuscript by the coordinator. `parityWord q b x` is
the word of the first `b` parities of `scalarOrbit q x` (`ParityTwoSided.lean`); the Hamming
distance is Mathlib's `hammingDist`.

~~~lean
theorem carry_formula_word (q x : ℤ) (hq : q % 2 = 1) (t : ℕ) :
    2 ^ t * scalarOrbit q x t =
      3 ^ wordOnes (parityWord q t x) * x + q * wordCarry (parityWord q t x)

theorem wordCarry_bounds {t : ℕ} (v : Fin t → Bool) :
    0 ≤ wordCarry v ∧ wordCarry v ≤ 3 ^ t - 2 ^ t ∧
      wordCarry v ≤ 3 ^ wordOnes v * (2 ^ t - 1)

theorem paired_mass (q : ℤ) (hq : q % 2 = 1) (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1)
    (x y r s : ℤ) (hr : r % 2 = 1) (hs : s % 2 = 1) (b : ℕ) :
    (∑ i ∈ range (2 ^ b),
      Real.sqrt (wordWeight p (parityWord q b (x + r * i)) *
          wordWeight p (parityWord q b (y + s * i))) *
        pairGamma p ^ (-(hammingDist (parityWord q b (x + r * i))
          (parityWord q b (y + s * i)) : ℤ))) = 1

theorem paired_count (q : ℤ) (hq : q % 2 = 1) (p : ℝ) (hp : 1 / 2 ≤ p) (hp1 : p < 1)
    (x y r s : ℤ) (hr : r % 2 = 1) (hs : s % 2 = 1) (b : ℕ) (L : ℝ) (h : ℕ)
    (C : Finset ℕ)
    (hC : ∀ i ∈ C, i < 2 ^ b ∧
      p * b - L ≤ (wordOnes (parityWord q b (x + r * i)) : ℝ) ∧
      p * b - L ≤ (wordOnes (parityWord q b (y + s * i)) : ℝ) ∧
      h ≤ hammingDist (parityWord q b (x + r * i)) (parityWord q b (y + s * i))) :
    (C.card : ℝ) ≤
      (2 : ℝ) ^ (pairAlpha p * b + pairLambda p * L) * pairGamma p ^ h
~~~

- Carry formula and class uniqueness (1514–1519): `carry_formula`, `carry_formula_word`
  (`2^t T_Q^t(x) = 3^{s_t} x + Q·C(v)` with `C(v) = ∑_{v_j = 1} 2^j 3^{s_t − s_j − 1}`,
  `wordCarry`), both bounds (`wordCarry_bounds`), dependence on the word only
  (`carry_eq_of_parityWord_eq`), one class modulo `2^t` (`parityWord_class`). **Verified** for
  every odd `q` (the baseline had `Q = 1` and lacked the second bound). `gapCarry_eq` relates
  this carry to the gap carry of §3.19.
- `lem:pairedmass` (1528–1543), row 31: **Verified.** The identity is `paired_mass`, for every
  odd `q` (positivity of `Q` is not used), odd strides, and every real `0 < p < 1`;
  `wordWeight p v = p^s (1−p)^{b−s}` is the manuscript's `π(v)`, `pairGamma p = 2√(p(1−p))`.
  The count is `paired_count` (and `paired_count_filter` for the set of all qualifying indices),
  with `pairAlpha` the binary entropy in bits and `pairLambda p = log₂(p/(1−p))`
  (`wordWeight_eq_rpow` proves `π(v) = 2^{−αb + λ(s − pb)}`). The count needs `1/2 ≤ p`, that is
  `λ ≥ 0`: `paired_count_fails_below_half` proves that it fails for every `0 < p < 1/2`. The
  manuscript fixes `p = log₃ 2` for the section (line 1503), so its statement is correct;
  `paired_mass_log32` is the lemma at that `p` (`logb_three_two_bounds`: `1/2 ≤ log₃ 2 < 1`).
- Remark after the lemma (1543): `half_displacement`, `equal_strides_half_displacement` (equal
  strides and displacement `2^{b−1}` give Hamming distance exactly one, at the last bit).
  **Verified.**
- Not formalized: `lem:onerank` (row 30), `lem:pairedsep` (row 32, Evertse) and `thm:paired`
  (row 29, Conditional).

### 3.27 Parity complexity of a narrow shell; residence in a factor-three shell, first bound (manuscript 3283–3331)

`NarrowShell.lean`, namespace `ColoredCarry`, verified at `8d103f6`; written by a subagent,
recompiled and compared with the manuscript by the coordinator. `scalarParity q x i` is the
parity of `scalarOrbit q x i`; `factorSet w N k` is the set of factors of length `k` of the word
`w 0 … w (N−1)`; `BalancedUpTo w N m` says that two factors of equal length `k ≤ m` have odd
counts differing by at most one.

~~~lean
theorem narrow_shell_balanced (q : ℤ) (hq : 0 < q) (x L U : ℤ) (hL : 0 < L) (n m : ℕ)
    (hrange : ∀ i : ℕ, i ≤ n → L ≤ scalarOrbit q x i ∧ scalarOrbit q x i ≤ U)
    (hbal : U ^ 2 * (3 * L + q) ^ m < 9 * L ^ 2 * (3 * L) ^ m) :
    BalancedUpTo (scalarParity q x) n m

theorem balanced_factorSet_card_le (w : ℕ → Bool) (N m : ℕ)
    (hbal : BalancedUpTo w N m) (k : ℕ) (hk : k ≤ m) :
    (factorSet w N k).card ≤ k + 1

theorem narrow_shell_length (q : ℤ) (hq : 0 < q) (hodd : q % 2 = 1) (x L U : ℤ)
    (hL : 0 < L) (n m : ℕ)
    (hrange : ∀ i : ℕ, i ≤ n → L ≤ scalarOrbit q x i ∧ scalarOrbit q x i ≤ U)
    (hinj : ∀ i j : ℕ, i ≤ n → j ≤ n → scalarOrbit q x i = scalarOrbit q x j → i = j)
    (hbal : U ^ 2 * (3 * L + q) ^ m < 9 * L ^ 2 * (3 * L) ^ m)
    (hwidth : U - L < 2 ^ m) :
    n ≤ 2 * m

theorem factor_three_shell_clog (x L U : ℤ) (hL : 0 < L) (n m : ℕ)
    (hrange : ∀ i : ℕ, i ≤ n → L ≤ scalarOrbit 1 x i ∧ scalarOrbit 1 x i ≤ U)
    (hinj : ∀ i j : ℕ, i ≤ n → j ≤ n → scalarOrbit 1 x i = scalarOrbit 1 x j → i = j)
    (hU : U ≤ 3 * L) (hm : m = max 1 (Nat.clog 2 (U - L + 1).toNat)) :
    n + 1 ≤ (m + 2) / 3 + ((m + 2) / 3 + 1) * (2 * m + 1) ∧
      (m + 2) / 3 + ((m + 2) / 3 + 1) * (2 * m + 1) < (m + 3) ^ 2
~~~

- Endpoint ratio (3289–3290): `scalarOrbit_ratio_lower`, `scalarOrbit_ratio_upper`, in cleared
  integer form and for every `q > 0` (`3L + q` in place of `3L + 1`). **Verified.**
- Balance (3291–3296): `narrow_shell_balanced`. **Verified.** Convention that the manuscript
  leaves implicit: a factor of length `k` at `i` is used only when `i + k ≤ n`, so that both of
  its endpoints are among the given states. If the parity of the last state is included the
  claim fails: the states 3, 5, 8, 4 lie in `[3, 8]`, satisfy the shell inequality with `m = 2`
  and have parities `1100` (`narrow_shell_last_parity_counterexample`, kernel-checked). The
  manuscript's count "at least `m + 2` length-`m` factors" for `n ≥ 2m + 1` agrees with this
  convention.
- Complexity `p(k) ≤ k + 1` (3296–3302): `balanced_factorSet_card_succ_le`,
  `balanced_factorSet_card_le`, by the right-special argument of the manuscript (Lothaire is
  not used as an external input). **Verified.**
- `n ≤ 2m` (3303–3305): `narrow_shell_length`, with pairwise distinct states, which the running
  text leaves implicit and the theorem below states (`narrow_shell_distinct_counterexample`:
  the cycle 1, 2, 1, 2 shows that distinctness is needed). **Verified.**
- Theorem "Residence in a factor-three shell", first bound (3307–3313, proof 3323–3331), row
  68: **Verified** for `Q = 1` (`factor_three_shell`, `factor_three_shell_clog` with the
  manuscript's `m = max(1, ⌈log₂(U − L + 1)⌉)` and `d = ⌈m/3⌉ = (m + 2)/3`), and for every odd
  `q > 0` with any `d` such that `m q ≤ 3 d` (`factor_three_shell_general`; the comparison with
  `(m + 3)²` is proved for `q = 1` only). The proof covers blocks of `2m + 2` consecutive
  indices instead of decomposing into maximal runs; the statement is the manuscript's.
- Not formalized: the second bound `n + 1 ≤ 4m + 3` (row 69, Conditional on Matveev's theorem).

### 3.28 Factor charging; "Edit and cut capacity" with the language as a parameter (manuscript 4276–4292)

`FactorCharge.lean`, namespace `ColoredCarry.FactorCharge`, verified at `8d103f6`; written by the
coordinator. This is the abstract counting pattern that the audit listed as a high-leverage
lemma: distinct low inputs have distinct parity factors, cheap factors lie in a small language,
every other start pays at least `e + 1`, and each position is charged by at most `l` factors.

~~~lean
theorem charge_count {ι α : Type*} [DecidableEq α] (F : Finset ι) (φ : ι → α)
    (c : ι → ℕ) (hφ : Set.InjOn φ (F : Set ι)) (B : Finset α) (e : ℕ)
    (hB : ∀ i ∈ F, c i ≤ e → φ i ∈ B) :
    (e + 1) * (F.card - B.card) ≤ ∑ i ∈ F, c i

theorem factor_injOn_low (q x : ℤ) (hq : q % 2 = 1) (n l : ℕ) (a : ℤ)
    (hinj : ∀ i < n, ∀ j < n, scalarOrbit q x i = scalarOrbit q x j → i = j) :
    Set.InjOn (factor q x l)
      {i | i < n ∧ a ≤ scalarOrbit q x i ∧ scalarOrbit q x i < a + 2 ^ l}

theorem edit_capacity (q x : ℤ) (hq : q % 2 = 1) (n l : ℕ) (hl : 1 ≤ l) (H : ℤ)
    (hH : H ≤ 2 ^ l)
    (hinj : ∀ i < n, ∀ j < n, scalarOrbit q x i = scalarOrbit q x j → i = j)
    (κ : ℕ → ℕ) (e : ℕ) (Lang : Finset (Fin l → Bool))
    (hLang : ∀ i, i + l ≤ n → 1 ≤ scalarOrbit q x i → scalarOrbit q x i ≤ H →
      ∑ j ∈ Ico i (i + l), κ j ≤ e → factor q x l i ∈ Lang) :
    ((e : ℤ) + 1) *
        ((((range n).filter fun i =>
            1 ≤ scalarOrbit q x i ∧ scalarOrbit q x i ≤ H).card : ℤ) -
          l + 1 - Lang.card) ≤
      l * ∑ j ∈ range n, (κ j : ℤ)
~~~

- "The sum of the costs of all nonwrapping length-`l` factors is at most `lE`" (4276):
  `window_cost_sum_le`. **Verified.**
- "Distinct eligible low inputs cannot share a factor" (4290): `factor_injOn_low`.
  **Verified.**
- Theorem "Edit and cut capacity" (4285–4300), row 84: **Partial.** `edit_capacity` is the
  displayed inequality `(e + 1)(V − l + 1 − P) ≤ lE` with `P` the size of **any** finite set of
  words containing the factor of every low start whose window costs at most `e`
  (`factor_capacity` is the same for an arbitrary window `[a, b]` with `b − a < 2^l`). It needs
  `l ≥ 1`, which the manuscript has (`H ≥ 2`). Not formalized: the manuscript's bound
  `P ≤ P_l(e)` for the language of words made from at most `e + 1` mechanical pieces with at
  most `e` edits (4277–4283, including the cubic count of mechanical factors), the way an
  alignment assigns the costs, and the asymptotic sentence `E = Ω(n)`.

### 3.29 `thm:cancelpack` — the product budget and the counting assertion (manuscript 3094–3112)

`CancelBudget.lean`, namespace `ColoredCarry.CancelBudget`, verified at `034d32c`; written by a
subagent, recompiled and compared with the manuscript by the coordinator. Notation of §3.25:
`G (shift a i) n` is the cancellation `G_i = gcd(H(w_i), D_i)` of the length-`n` window starting
at `i`; `IsRepSet a n I` says that between any two members `i < j` of `I` there is a mismatch
`a_t ≠ a_{t+n}` with `i ≤ t < j` (the reading of "representatives" fixed in §3.25);
`pairProd I f = ∏_{i<j in I} f i j`, `pairSum I f = ∑_{i<j in I} f i j`.

~~~lean
theorem cancelbudget (a : ℕ → Bool) (n : ℕ) (I : Finset ℕ) (hrep : IsRepSet a n I)
    (hdiam : ∀ i ∈ I, ∀ j ∈ I, j - i ≤ n) :
    ∏ i ∈ I, G (shift a i) n ≤
        I.lcm (fun i => (D (shift a i) n).natAbs) *
          pairProd I (fun i j => Nat.gcd (G (shift a i) n) (G (shift a j) n)) ∧
      I.lcm (fun i => (D (shift a i) n).natAbs) *
          pairProd I (fun i j => Nat.gcd (G (shift a i) n) (G (shift a j) n)) ≤
        I.lcm (fun i => (D (shift a i) n).natAbs) * 3 ^ pairSum I (fun i j => j - i)

theorem cancelpack_count_real (a : ℕ → Bool) (n i₀ N : ℕ) (θ : ℝ) (hθ : 0 < θ)
    (R : Finset ℕ) (hrep : IsRepSet a n R) (hwin : ∀ i ∈ R, i₀ ≤ i ∧ i < i₀ + N)
    (hlarge : ∀ i ∈ R, (3 : ℝ) ^ (θ * n) ≤ G (shift a i) n) :
    (R.card : ℝ) ≤ (((⌈2 / θ⌉₊ - 1) * (⌈2 / θ⌉₊).choose 2 : ℕ) : ℝ) *
      (((Finset.Ico i₀ (i₀ + N)).image (fun i => oddCount (shift a i) n)).card : ℝ) *
        (1 + (N : ℝ) / n)
~~~

- `eq:cancelbudget` (3099–3104): `cancelbudget`. **Verified.** The first inequality is proved as
  a divisibility (`cancelbudget_dvd`: the product divides the lcm times the pair product of
  gcds; the underlying statement `prod_dvd_lcm_mul_pairProd_gcd_of_dvd` holds for any natural
  numbers `g_i ∣ d_i` and is proved by induction on the largest index, not prime by prime), and
  needs no hypothesis on `I` (`cancelbudget_left`). The second uses the first display of the theorem
  for every pair.
- Counting assertion (3105, proof 3111): `large_same_count_block` (in a block of
  `1 + ⌊n/C(k,2)⌋` starts, fewer than `k` representatives with one odd count satisfy
  `3^{2n} ≤ G_i^k`), `large_representatives_card_le`, `cancelpack_count`,
  `cancelpack_count_real`. **Verified**, with the explicit constant
  `K_θ = (k − 1)·C(k, 2)`, `k = ⌈2/θ⌉`, in place of `O_θ`: the number of representatives with
  `G_i ≥ 3^{θn}` among the `N` starts `i₀, …, i₀ + N − 1` is at most `K_θ·B·(1 + N/n)`, where
  `B` is the number of different odd counts among those `N` windows. Every `θ > 0` is allowed
  (the manuscript reduces to `θ ≤ 1`). For `n = 0` the bound holds because no start is large.
- `cancelpack_full` states the three assertions of the theorem together. Row 62: **Verified.**
- Kernel-checked instances: `cancelbudget_sharp_example` (word `110`, `n = 2`, `I = {0, 1}`:
  `5 ≤ 5 ≤ 15`, so the first inequality can be an equality), `cancelbudget_example` (the
  manuscript's word `011000110`, `n = 6`, `I = {0, 3}`: `25 ≤ 55·5 ≤ 55·27`), `large_example`.

### 3.30 The recurrence behind `eq:entropycount` (manuscript 588–603)

`EntropyCount.lean`, namespace `ColoredCarry.EntropyCount`, verified at `034d32c`; written by the
coordinator. `lowCount q x Q n j` is the number of times `i < n` with `|x_i| < Q·2^j` on the
orbit `scalarOrbit q x`; `tail j σ = ∑_{σ < v ≤ j} C(j, v)`;
`threshold j = Nat.log 3 (2^(j−2))`, and `natFloor_logb_eq` proves
`⌊m·log₃ 2⌋ = Nat.log 3 (2^m)`, so `threshold j` is the manuscript's `⌊ρ(j − 2)⌋`.

~~~lean
theorem entropy_step {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q) {j σ : ℕ}
    (hj : 2 ≤ j) (hσ : 3 ^ σ ≤ 2 ^ (j - 2)) (s s' : Finset ℤ)
    (hmap : ∀ x ∈ s, scalarOrbit q x j ∈ s')
    (hinj : Set.InjOn (fun x => scalarOrbit q x j) ↑s) :
    #(s.filter fun x => x.natAbs < Q * 2 ^ j)
      ≤ #(s'.filter fun y => y.natAbs < Q * 2 ^ (j - 1)) + 2 * Q * tail j σ
~~~

with the three cases of the manuscript:

- a distinct segment of length `n`: `segment_step`
  (`N_j ≤ N_{j−1} + j + 2Q·tail j σ`, the `+ j` being the dropped terminal inputs) and
  `segment_count` (`N_j ≤ 4Q + ∑_{i=2}^{j} (i + 2Q·tail i (threshold i))`);
- a nonrepeating orbit: `orbit_step`, `orbit_count`
  (`N_j ≤ 4Q + 2Q ∑_{i=2}^{j} tail i (threshold i)` for every horizon `n`);
- a finite set mapped injectively into itself by `scalarStep q` (in particular the union of
  finitely many cycles): `invariant_step`, `invariant_count` (same bound).

Here `Q` is any natural number with `|q| ≤ Q` (the manuscript has `Q = q > 0`), and
`N_1 ≤ 4Q` is `lowCount_one_le`. `example : threshold 10 = 5 ∧ tail 10 5 = 386` is
kernel-checked.

- The displayed recurrence (598–601) and its summed form: **Verified.**
- `eq:entropycount`, `N_j = O(q·2^{αj}/√(j+1))` (593–595): not in this module. The estimate
  `tail j ⌊ρ(j−2)⌋ = O(2^{αj}/√j)` and the geometric summation are in `EntropyTail` (§3.38),
  where the estimate is **Verified** at `a2ea350`.
- Not formalized: `eq:bridge` and the corollary "Summability at the entropy exponent" (row 15),
  which use `eq:entropycount`.

### 3.31 Divisor-sensitive and multiplicative-coset refinements for actual cycles (manuscript 892–905)

`CompanionDivisor.lean`, namespace `ColoredCarry.CompanionDivisor`, verified at `163e5b6`;
started by a subagent, completed, recompiled and compared with the manuscript by the coordinator.
As in §3.14 a "companion cycle" is a positive periodic orbit of `scalarStep r` (`r` odd, not
divisible by 3) whose `k` states in one period are pairwise distinct (`hinj`); `t` is
`cycleOddCount r a k`. `twoThreeSubgroup d` is the subgroup of `(ℤ/dℤ)ˣ` generated by the units
equal to 2 or 3, and `twoThreeOrder d` its order `g`.

~~~lean
theorem companion_divisor_period_power_bound (r : ℕ) (a : ℤ) (k d u : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r) (hu : r * Nat.totient d ≤ 9 * d * u)
    (hfreq : 8 * cycleOddCount r a k < 3 * k) :
    2 ^ (k + 8 * (2 * Nat.totient d)) <
      (r + 3) ^ (4 * (2 * Nat.totient d)) * 2 ^ (8 * u)

theorem companion_coset_period_power_bound (r : ℕ) (a : ℤ) (k d u : ℕ)
    (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r) (ha : 0 < a)
    (hper : scalarOrbit (r : ℤ) a k = a)
    (hinj : ∀ i < k, ∀ j < k,
      scalarOrbit (r : ℤ) a i = scalarOrbit (r : ℤ) a j → i = j)
    (hd : d ∣ r) (hu : r * twoThreeOrder d ≤ 9 * d * u)
    (hfreq : 8 * cycleOddCount r a k < 3 * k) :
    2 ^ (k + 8 * (2 * twoThreeOrder d)) <
      (r + 3) ^ (4 * (2 * twoThreeOrder d)) * 2 ^ (8 * u)
~~~

- Rank in a union of `h` residue classes modulo `M` (892: `a_i ≥ 6d⌊(i−1)/h⌋ + 1`):
  `residue_class_rank`, `residue_class_rank_excess`, and the product bound
  `residue_class_rank_prod`, `cycle_residue_choose_bound`
  (`(r+3)^h 3^{t−h} C(t−h+u, t−h)`), `cycle_residue_period_power_bound`. **Verified.**
- "Every odd numerator is coprime to `6d`" (892): `cycle_odd_state_coprime_six_mul`, with the
  hypothesis `gcd(a, d) = 1` (the manuscript's reduced denominator). **Verified.** The
  hypothesis is needed for this sentence: `coprimality_fails_nonreduced` is the `T_5`-cycle
  `5 → 10 → 5`. The period inequalities below do **not** assume it: they are derived from the
  coset count (every state is `w·a` modulo `d` with `w ∈ G_d`, hence at most `2g ≤ 2φ(d)`
  residues modulo `6d`), which holds for every start.
- Divisor-sensitive display `2^{k+8h} < (r+3)^{4h} 2^{8u}`, `h = 2φ(d)` (892–895):
  `companion_divisor_choose_bound`, `companion_divisor_four_pow_bound`,
  `companion_divisor_period_power_bound`, for every `u` with `rφ(d) ≤ 9du` (the manuscript's
  `u = ⌈rφ(d)/(9d)⌉` is the least one), both cases `t ≥ h` and `t < h`. **Verified.** The
  baseline entry "claim near 892" was Partial.
- Coset statement (898–903): `scalarOrbit_mem_coset` (every state is `w·a` modulo `d` for
  some `w ∈ G_d`), `card_cosetResidues_le` (at most `2g` permitted residues per block of `6d`,
  for any class), `card_cosetResidues_unit` (exactly `2g` when the class is a unit),
  `companion_coset_choose_bound`, `companion_coset_four_pow_bound`,
  `companion_coset_period_power_bound`. **Verified** for the displayed inequality with
  `h = 2g`. `twoThreeOrder_dvd_totient` gives `g ∣ φ(d)`.
- The `liminf` sentences (`r/k ≥ 9d/(8φ(d))`, `9d/(8g)`): **not stated as limits.** Their finite
  content is `companion_divisor_period_linear_bound` and `companion_coset_period_linear_bound`:
  if `r + 3 < 2^L` then `9dk + 144dh' < 8rh' + 72d + 72dh'L` with `h' = φ(d)` or `g`. Dividing
  by `k` and letting `k → ∞` with `L = O(log r)` gives the manuscript's sentence; that last
  step is not formalized.
- Orders (903): `twoThreeOrder_23 = 11`, `twoThreeOrder_47 = 23`, `twoThreeOrder_1081 = 253`,
  `twoThreeOrder_index_examples`. **Verified** (kernel-checked).
- Numerical corollaries (895: 306, 286, 357 billion; 903: 512, 500, 1040 billion):
  `companion_cycle_denominator_gt_306b_of_five_dvd`, `…_286b_of_seven_dvd`,
  `…_357b_of_35_dvd`, `…_512b_of_23_dvd`, `…_500b_of_47_dvd`, `…_1040b_of_1081_dvd`. Each has
  the two hypotheses `8t < 3k` and `84·137500000000 < 53k`; `companion_premises_of_integer_cycle`
  derives both for the complement of a positive integer cycle with minimum at least 32 from
  the single hypothesis `137500000000 < (number of odd terms)`. That hypothesis is the published
  cycle-length bound (Hercher; Bařina's verification limit), which is **not** proved here and
  not checked against its source. The manuscript claims therefore stay **Conditional**; what
  is new is that the arithmetic from the external bound to each stated number is a Lean theorem.
- The manuscript sentence at line 905, "The coset counting and full ranked product argument are
  paper proofs, not kernel-verified theorems", is stale on this branch (§7).
- Kernel-checked instances and limits: `companion_divisor_instance` (a `T_25`-cycle of period
  16 through 7 with `d = 5`); `companion_divisor_choose_fails_nonprimitive` and
  `companion_divisor_period_fails_nonprimitive`: for the `T_5`-cycle `1 → 4 → 2 → 1` traversed
  9 and 14 times the binomial bound and the period inequality are false, so the hypothesis
  that the `k` states are distinct cannot be dropped.
- Not formalized: the construction of the companion cycle from the complementary word, the
  reduction to a reduced denominator, and the examples `(k, s, p) = (70, 44, 7)`,
  `(297, 187, 23)` of line 905.

### 3.32 Successor flow and disjoint successor collisions, case `d = 1` (manuscript 909–917)

`SuccessorFlow.lean`, namespace `ColoredCarry.SuccessorFlow`, verified at `163e5b6`; the first
300 lines (the accelerated successor and its action on a cycle) by a subagent, the counting part
by the coordinator. `oddSucc r a` is the odd part of `3a + r` (the manuscript's `U`);
`cycleOddStates r a k` is the set `S` of odd states of a periodic orbit; `candidates L` is the
set of odd `a ≤ L` not divisible by 3 (size `N`); `exits r L` the candidates with
`3a + r ≡ 2 (mod 4)` and `3a + r > 2L` (size `B`); `firsts r L` the candidates `a ≤ (L − r)/4`
with `a ≡ r (mod 3)` (size `J`).

~~~lean
theorem flow_inequality (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r)
    (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a) (L : ℕ) :
    2 * ((cycleOddStates (r : ℤ) a k).filter (· ≤ L)).card + (exits r L).card
      ≤ (cycleOddStates (r : ℤ) a k).card + (candidates L).card

theorem successor_flow_rank (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r)
    (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a) (b : ℕ)
    (hb : r ≤ 2 * b) (i : ℕ)
    (hi : ((cycleOddStates (r : ℤ) a k).filter (· ≤ b)).card = i) :
    36 * i + r ≤ 5 * b + 18 * cycleOddCount (r : ℤ) a k + 54

theorem collision_flow_rank (r : ℕ) (a : ℤ) (k : ℕ) (hr2 : r % 2 = 1) (hr3 : ¬ 3 ∣ r)
    (ha : 0 < a) (hk : 0 < k) (hper : scalarOrbit (r : ℤ) a k = a) (b : ℕ)
    (hb : r ≤ b) (i : ℕ)
    (hi : ((cycleOddStates (r : ℤ) a k).filter (· ≤ b)).card = i) :
    144 * i + r ≤ 17 * b + 72 * cycleOddCount (r : ℤ) a k + 360
~~~

- "Its accelerated odd successor is a permutation of `S`" (909):
  `oddSucc_bijOn_cycleOddStates` (with `oddSucc_spec`, `odd_then_even_run`,
  `exists_next_odd_state`, `exists_prev_odd_state`). **Verified.** No distinctness hypothesis is
  needed: `S` is a set.
- `m − (N − B) ≤ t − m` (909): `flow_inequality`, with `t = |S|`. **Verified.**
- `N ≤ L/3 + 1` and `B ≥ (L + r)/18 − 2` for `2L ≥ r`: `card_candidates_le`, `card_exits_ge`
  (`L + r < 18·B + 36`). **Verified.**
- The display `5a_i ≥ 36i − 18t + r − 54` for `2a_i ≥ r` (910–912): `successor_flow_threshold`
  and `successor_flow_rank`, stated at any threshold `b` with `i` the number of odd states up to
  `b`, and with `t` replaced by the larger `cycleOddCount` (they are equal for a primitive
  cycle, `card_cycleOddStates`). **Verified.**
- Collisions (915, with `d = 1`, hence `g = c = 1`, `ρ = r`, `b_i = a_i`):
  `oddSucc_collision` (`U(4a + r) = U(a)`), `card_firsts_ge` (`J ≥ (L − r)/24 − 1`),
  `flow_inequality_collision` (`2m ≤ t + N − B − J`), `collision_flow_threshold`,
  `collision_flow_rank` (`17b_i ≥ 144i − 72t + ρ − 360` for `a_i ≥ r`), `elementary_rank`
  (`3m ≤ L + 3`, i.e. `b_i ≥ 3i − 3`, stronger than the manuscript's `3i − 6g` at `g = 1`).
  **Verified for `d = 1`.**
- `flow_instance` (kernel-checked): the `T_5`-cycle `19 → 31 → 49 → 76 → 38 → 19`, `L = 31`:
  `N = 11`, exits `{23, 31}`, firsts `{5}`.
- Status of the manuscript claims: the claim near 909 was Paper-only and is now **Partial**
  (the counting lemma and the rank display are theorems; the block-product certificate, the
  frequency restriction `100t < 37k` and the bounds `r > 6k/5`, `r > 261500000000` are not);
  the claim near 915 was Paper-only and is now **Partial** (`d = 1` only; no coset versions, no
  certificate, none of the numerical bounds); the chain-capacity claim near 917–919 stays
  **Paper-only**.

### 3.33 `thm:overlapcode` — the entropy inequalities (manuscript 2521–2534)

`OverlapEntropy.lean`, namespace `ColoredCarry.OverlapEntropy`, verified at `163e5b6`; started by
a subagent, completed, recompiled and compared with the manuscript by the coordinator.
`mismatch q x d j` is `e_j = a_j xor a_{j+d}` for the parities of `scalarOrbit q x`;
`mismatchCount` is `m`; `cover S L j` is `c_j`; `chargedMismatch` is `E`;
`H₂ p = Real.binEntropy p / Real.log 2`.

~~~lean
theorem overlap_code_manuscript (Q x : ℤ) (hQ : 0 < Q) (hQodd : Q % 2 = 1)
    (hx : 0 < x) (d L N : ℕ) (hd : 1 ≤ d) (_hL : 1 ≤ L) (S : Finset ℕ)
    (_hV : 0 < #S) (hS : ∀ t ∈ S, t + L ≤ N)
    (hbox : ∀ t ∈ S, scalarOrbit Q x t ≤ 2 ^ (d + L))
    (hdist : Set.InjOn (scalarOrbit Q x) ↑S) :
    (#S : ℝ) * (Real.logb 2 #S - d) ≤
        #S * L * H₂ (chargedMismatch Q x d S L N / (#S * L)) ∧
      (#S : ℝ) * L * H₂ (chargedMismatch Q x d S L N / (#S * L)) ≤
        L * N * H₂ (mismatchCount Q x d N / N)
~~~

- Both inequalities of the theorem: `overlap_code` (any odd `q`, states in `[1, 2^{d+L}]`) and
  `overlap_code_manuscript` (the literal hypotheses). Row 48: **Verified** (baseline Partial:
  only the integer-weight form `Overlap.overlap_bound` existed).
- Proof route: the weight bound `V^V a^{VL−E} b^E ≤ (2^d)^V (a+b)^{VL}` for natural weights
  (`inner_weight_bound`, from `Overlap.lag_mass` and `Overlap.prod_cap`), used at the integer
  weights `a = VL − E`, `b = E` (the optimal probability `E/(VL)` is rational), then logarithms
  (`overlap_code_inner`). The second inequality (`overlap_code_outer`) is Gibbs' inequality
  `binEntropy_le_cross` at `q = m/N` with `E ≤ L·m` (`chargedMismatch_le_mul`) and
  `VL − E ≤ L(N − m)` (`card_mul_sub_chargedMismatch_le`); it uses only `t + L ≤ N`. This is
  the manuscript's argument with its "limits at the endpoints" made explicit.
- The hypotheses cannot be dropped (numerical counterexamples found before the statement was
  fixed, recorded in the docstring; not kernel-checked): `d = 0`; times `t` with `t + L > N`;
  nonpositive states.
- `overlap_instance` (kernel-checked): the orbit of 27 with `d = 2`, `L = 5`, `N = 20`,
  `S = {0, 3, 5}` has `m = 8`, `E = 4`.
- Not formalized: the asymptotic remark after the theorem (`H₂(m/N) ≥ 1/A − o(1)`, line 2536).

### 3.34 Arithmetic grammar-height bound (manuscript 2657–2720)

`GrammarHeight.lean`, namespace `ColoredCarry.GrammarHeight`, verified at `935b94f`; written by
the coordinator (a subagent's first draft was interrupted and not used). `orbitCarry` and
`scalarOddCount` are the carry and the odd count of §3.26; `parityList q x P m` is the list of
the parities of `x_P, …, x_{P+m−1}` on the orbit of `x` under `scalarStep q`.

~~~lean
theorem power_identity (q y : ℤ) (hq : q % 2 = 1) (ℓ t : ℕ)
    (hper : ∀ j < t, ∀ i < ℓ,
      (scalarOrbit q y (j * ℓ + i) % 2 = 1 ↔ scalarOrbit q y i % 2 = 1)) :
    (2 ^ ℓ) ^ t * (((3 : ℤ) ^ scalarOddCount q y ℓ - 2 ^ ℓ) * scalarOrbit q y (t * ℓ) +
        q * orbitCarry q y ℓ) =
      (3 ^ scalarOddCount q y ℓ) ^ t *
        (((3 : ℤ) ^ scalarOddCount q y ℓ - 2 ^ ℓ) * y + q * orbitCarry q y ℓ)

theorem repetition_bound (q y : ℤ) (hq : q % 2 = 1) (hq0 : 0 < q) (hy : 0 ≤ y) (ℓ t : ℕ)
    (hper : ∀ j < t, ∀ i < ℓ,
      (scalarOrbit q y (j * ℓ + i) % 2 = 1 ↔ scalarOrbit q y i % 2 = 1))
    (hne : scalarOrbit q y ℓ ≠ y) :
    (2 : ℤ) ^ (t * ℓ) ≤ 3 ^ ℓ * (y + q)

inductive Gram | bit (b : Bool) | cat (u v : Gram) | pow (u : Gram) (t : ℕ)

theorem grammar_height (q x : ℤ) (hq : q % 2 = 1) (hq0 : 0 < q) (hx : 0 < x) (n : ℕ)
    (hinj : ∀ i < n, ∀ j < n, scalarOrbit q x i = scalarOrbit q x j → i = j)
    (k : Gram) (hk : WF k) (hexp : expand k = parityList q x 0 n) :
    (2 : ℤ) ^ n ≤ (x + q) ^ (2 ^ (sub k).card - 1)

theorem grammar_height_log (x : ℤ) (hx : 0 < x) (n : ℕ)
    (hinj : ∀ i < n, ∀ j < n, scalarOrbit 1 x i = scalarOrbit 1 x j → i = j)
    (k : Gram) (hk : WF k) (hexp : expand k = parityList 1 x 0 n) :
    (n : ℝ) ≤ (2 ^ (sub k).card - 1) * Real.logb 2 (x + 1)
~~~

- **Running text 2660–2675** (the "periodic-shadow divisibility argument"): the step bound as
  `orbit_height` (`2^P (x_P + q) ≤ 3^P (x + q)`), the carry bound `c ≤ 3^ℓ − 2^ℓ`
  (`PairedMass.orbitCarry_le`, §3.26), the display `D^t((N−D)z + c) = N^t((N−D)x + c)`
  (`power_identity`, no sign condition), the divisibility `D^t ∣ (N−D)x + c` (`power_dvd`), the
  vanishing criterion (`shadow_eq_zero_iff`: the integer is zero exactly when the base returns
  to its start), and the conclusion in multiplicative form (`repetition_bound`, which is
  `tℓ ≤ log₂(x+1) + ℓ log₂ 3` for `q = 1`). **Verified** for every odd `q > 0` (baseline
  Partial: only the carry bound was a Lean theorem). "Legally follows `U^t`" is stated as
  periodicity of the orbit's own parities over `t` blocks of length `ℓ`.
- **The theorem** (row 52): `grammar_height` for every odd `q > 0` with `x₀ + q` in place of
  `x₀ + 1`; `grammar_height_log` is the manuscript's display `n ≤ (2^g − 1) log₂(x₀ + 1)`;
  `grammar_height_cycle` is the cycle sentence. **Verified** (baseline Paper-only).
- **The grammar model.** The manuscript's grammar is "an acyclic graph of rules, each a terminal
  bit, binary concatenation, or a power `U^t` with `t ≥ 2`", and `g` counts reachable rules.
  In Lean a grammar is a term (`Gram`), `WF` asks only that every exponent be at least 1, and
  `g = (sub k).card` is the number of **distinct subterms** of the root: a shared rule is a
  subterm that occurs more than once. Unfolding a graph with `g` reachable rules gives a term
  with at most `g` distinct subterms, and the bound is monotone in `g`
  (`grammar_height_of_rules`: any finite set of terms containing the subterms of the root may
  be counted instead). A second, literal model is also proved: `Rule` (bit, concatenation of
  two earlier rules, power of an earlier rule), a list of rules with back-references, `build`,
  and `grammar_height_rules` with `g` the length of the list (`build_spec`: the terms of a
  scoped list are well formed and closed under subterms). The list form counts every listed
  rule, so it gives the manuscript's `g` when only reachable rules are listed. The step from an
  arbitrary acyclic graph to a term or to a topologically ordered list is standard and is
  **prose, not a Lean statement**.
- **Hypotheses compared with the manuscript.** Lean needs only that `x_0, …, x_{n−1}` be
  pairwise distinct, which is the cycle hypothesis ("distinct states before its return") and is
  weaker than distinctness of all `n + 1` states of a segment; so the segment and the cycle
  sentences are one theorem. Exponents `t ≥ 1` are allowed (manuscript `t ≥ 2`). `n ≥ 1` is
  automatic (a well-formed term has positive length). The states must be positive.
- **Proof route** (the manuscript's, made explicit): the depth-first traversal is an induction
  on the term with the set of completed rules as a parameter (`visit_bound`). Visiting a rule at
  prefix length `P` replaces `W = (x₀ + q)·2^P` by at most `W^(2^(e+1))`, `e` the number of
  non-terminal rules completed during the visit: a completed rule is skipped (its length is at
  most `P`), a terminal doubles `W ≤ W²`, and a power closure squares `W` by `repetition_bound`
  at the state `x_P` (`power_closure`). At the root this is `(x₀+q)·2^n ≤ (x₀+q)^(2^(e+1))`
  with `e + 1 = g − a + 1 ≤ g`, the manuscript's event count (`ntCount_sub_lt`: there is at
  least one terminal).
- **The distinctness hypothesis is needed** (`grammar_distinct_needed`, kernel-checked): on the
  cycle `1 → 2 → 1` the word `(10)^8` of length 16 has four rules, and `2^16 ≤ 2^15` is false.
- Kernel-checked instances: `grammar_instance` (word `110` on `3 → 5 → 8`, four rules),
  `grammar_power_instance` (`0^3` on `8 → 4 → 2`, two rules), `rules_instance` (the list form).
- **Not formalized in `GrammarHeight.lean`.** The consequence `g ≥ log₂ n − O(1)` (2721), the
  family `W_k` and the factor bound `g(m − 1)` (2724–2734) are in `FactorCount.lean` (§3.37);
  the copy budgets and the strengthened bound (2752–2803) are in `CopyBudget.lean` (§3.35);
  the upper-fiber theorem (row 53) is in `UpperFiber.lean` (§3.36). Still not formalized: the
  lifting argument for `W_k` (2737–2745) and the experiment counts of `grammar_height.js`
  (2746).

### 3.35 Copy identity, the two copy budgets, the strengthened grammar bound (manuscript 2752–2803)

`CopyBudget.lean`, namespace `ColoredCarry.CopyBudget`, verified at `93103df`; written by the
coordinator. `Gram`, `WF`, `expand`, `sub`, `parityList` are those of §3.34. For a set `D` of
rules, `tCount D` is the number of terminal rules and `ntCount D` the number of non-terminal
rules; `events k := ntCount (sub k) + 1` is the manuscript's `E = g − a + 1`
(`events_add_tCount : events k + tCount (sub k) = (sub k).card + 1`).

~~~lean
def Copy (w : ℕ → Bool) (P L : ℕ) : Prop :=
  1 ≤ L ∧ ∃ j < P, ∀ i < L, w (j + i) = w (P + i)

inductive Chain (Adm : ℕ → ℕ → Prop) : ℕ → ℕ → ℕ → ℕ → Prop
  | nil (P : ℕ) : Chain Adm P P 0 0
  | lit {P Q a c : ℕ} : Chain Adm (P + 1) Q a c → Chain Adm P Q (a + 1) c
  | copy {P Q a c : ℕ} (L : ℕ) : Adm P L → Chain Adm (P + L) Q a c → Chain Adm P Q a (c + 1)

theorem grammar_chain (w : ℕ → Bool) (k : Gram) (hk : WF k) (h : Occurs w 0 k) :
    ∃ c, Chain (Copy w) 0 (len k) (tCount (sub k)) c ∧ tCount (sub k) + c ≤ events k

theorem copy_identity (q x : ℤ) (hq : q % 2 = 1) (i j L : ℕ)
    (h : ∀ r < L, par q x (i + r) = par q x (j + r)) :
    2 ^ L * (scalarOrbit q x (j + L) - scalarOrbit q x (i + L)) =
      3 ^ scalarOddCount q (scalarOrbit q x i) L * (scalarOrbit q x j - scalarOrbit q x i)

theorem forward_budget (q x : ℤ) (hq : q % 2 = 1) (n : ℕ)
    (hinj : ∀ i < n, ∀ j < n, scalarOrbit q x i = scalarOrbit q x j → i = j)
    (k : Gram) (hk : WF k) (hexp : expand k = parityList q x 0 n) :
    ∑ i ∈ range n, (1 : ℚ) / H q x i ≤ events k

theorem forward_length … :
    n ≤ tCount (sub k) + (events k - tCount (sub k)) * H q x (n - 1)

theorem reverse_budget (q x : ℤ) (hq : q % 2 = 1) (n : ℕ)
    (hinj : ∀ i, 1 ≤ i → i ≤ n → ∀ j, 1 ≤ j → j ≤ n →
      scalarOrbit q x i = scalarOrbit q x j → i = j)
    (k : Gram) (hk : WF k) (hexp : expand k = parityList q x 0 n) :
    ∑ i ∈ range n, oddInd q x i / K q x n i ≤ events k

theorem grammar_height_strong_display (q x : ℤ) (hq : q % 2 = 1) (hq0 : 0 < q) (hx : 0 < x)
    (n : ℕ) (hinj : ∀ i < n, ∀ j < n, scalarOrbit q x i = scalarOrbit q x j → i = j)
    (k : Gram) (hk : WF k) (hexp : expand k = parityList q x 0 n) :
    (n : ℝ) ≤ Real.logb 2 ((x : ℝ) + q) / Real.logb 2 (3 / 2) *
      ((1 + Real.logb 2 (3 / 2)) ^ events k - 1)

theorem potential_bound … (C β : ℝ) (hC : 1 ≤ C) (hβ : 0 ≤ β)
    (hheight : ∀ i < n, Real.logb 2 (scalarOrbit q x i) ≤ C + β * i) … :
    C + β * n ≤ C * (1 + β) ^ events k
~~~

- **Definitions as in the manuscript.** `par q x i` is the parity of `x_i` (`true` = odd).
  `stateRange q x i` is `R_i`, the range (maximum minus minimum) of `x_0, …, x_i`;
  `H q x i := max 1 (Nat.log 2 (stateRange q x i).toNat)` is `H_i = max(1, ⌊log₂ R_i⌋)`.
  `tailRange q x n i` is `B_i`, the range of `x_{i+1}, …, x_n`;
  `K q x n i := max 1 (Nat.log 3 (tailRange q x n i).toNat)` is `K_i`; `oddInd q x i` is `b_i`.
- **The event count is an upper bound in Lean.** The manuscript says the traversal "has exactly
  `E` events". `grammar_chain` gives a factorization of the word into exactly `a` literals and
  `c` copies with `a + c ≤ E`; a copy is a block that also occurs at an earlier position, the
  two occurrences possibly overlapping. Equality `a + c = E` (true for the manuscript's
  traversal when every exponent is at least two) is not a Lean statement; every consequence in
  the manuscript uses only `≤`.
- **Hypotheses compared with the manuscript.** Any odd `q`; the copy identity has no sign or
  distinctness hypothesis; the forward statements need `x_0, …, x_{n−1}` pairwise distinct and
  the reverse budget needs `x_1, …, x_n` pairwise distinct (both hold on a segment with distinct
  states and on a primitive cycle; neither sign is assumed). The strengthened bound and the
  potential bound also need `q > 0` and `x_0 > 0`, and use `h = log₂(x_0 + q)`, which is the
  manuscript's `log₂(x_0 + 1)` at `q = 1`. Exponents `t ≥ 1` are allowed.
- **Proof route.** `visit_chain` is the depth-first traversal of §3.34 with the set of
  completed rules as a parameter, now producing a `Chain`. `copy_start_dvd`, `copy_end_dvd`:
  `2^L` divides the difference of the starts and `3^s` the difference of the ends of two
  identical factors; with distinct states this bounds a copy at `P` by `H_P` (`copy_le_H`) and
  the odd count of a reverse copy by `K` (`rcopy_oddCount_le_K`). The reverse budget is obtained
  from the forward factorization of the mirror grammar `rev k` on the reversed word
  (`events_rev`, `occurs_rev`, `rcopy_of_copy_rev`), as the manuscript says ("reverse the
  traversal, reversing concatenation order"). `chain_potential` is the potential argument: a
  literal or a copy multiplies `C + βP` by at most `1 + β`.
- Kernel-checked instances: `cycle_one_two_costs` (manuscript 2790–2792: on the cycle `1, 2`
  with the grammar `1·0`, `E = 2`, the forward cost is 2 and the reverse cost is 1);
  `power_copy_instance` (the word `000` on `8 → 4 → 2`, grammar `0^3`, `E = 2`, one literal and
  one overlapping copy of length two, `H_1 = 2`).
- **Not formalized:** the remark that an all-even word has arbitrarily long reverse copies
  (2793–2795); the experiment counts of `grammar_copy_budget.js` (2854–2858).

### 3.36 "Upper fiber exponent and grammar complexity" (manuscript 2805–2829)

`UpperFiber.lean`, namespace `ColoredCarry.UpperFiber`, verified at `93103df`; written by the
coordinator.

~~~lean
noncomputable def upperExponent (q x : ℤ) : ℝ :=
  limsup (fun i : ℕ => Real.logb 2 (scalarOrbit q x i) / i) atTop

theorem upper_fiber_exponent (q x : ℤ) (hq : q % 2 = 1) (hq0 : 0 < q) (hx : 0 < x)
    (hinj : Function.Injective (scalarOrbit q x)) (c : ℝ)
    (hc : upperExponent q x = 0 ∨ c < 1 / Real.logb 2 (1 + upperExponent q x)) :
    ∀ᶠ n : ℕ in atTop, ∀ k, WF k → expand k = parityList q x 0 n →
      c * Real.logb 2 n ≤ events k

theorem grammar_growth_of_critical_frequency (x : ℤ) (hx : 0 < x)
    (hinj : Function.Injective (scalarOrbit 1 x))
    (hfreq : Tendsto (fun i : ℕ => (visits 1 x i : ℝ) / i) atTop (𝓝 (Real.logb 3 2)))
    (c : ℝ) :
    ∀ᶠ n : ℕ in atTop, ∀ k, WF k → expand k = parityList 1 x 0 n →
      c * Real.logb 2 n ≤ events k

theorem events_le_card (k : Gram) : events k ≤ (sub k).card
~~~

- **How the manuscript statement is encoded.** The manuscript states
  `liminf_n g(n)/log₂ n ≥ 1/log₂(1 + α)` with `g(n)` the minimum grammar size of the `n`-step
  parity prefix and `α = limsup log₂(x_i)/i`, "infinite when `α = 0`". In Lean the minimum is
  expressed by quantifying over every grammar of the prefix, and "`liminf ≥ Λ`" by: for every
  real `c < Λ` (every real `c` when `α = 0`), eventually `c·log₂ n ≤ E` for every grammar. Since
  `E ≤ g` (`events_le_card`) this gives the manuscript's inequality for `g`, and it is slightly
  stronger (it bounds `g − a + 1`). No `liminf` of an extended-real sequence appears in Lean.
- `upperExponent` is a real `limsup`; the sequence is bounded (`ratio_bounded`, from
  `0 ≤ log₂ x_i ≤ log₂(x_0 + q) + i·log₂(3/2)`), so it is the manuscript's `α` and `α ≥ 0`.
- The second sentence ("if the odd frequency converges to `log₃ 2` then `g(n)/log₂ n → ∞`") is
  `grammar_growth_of_critical_frequency`, for `q = 1`: `visits 1 x i` is the number of odd
  inputs among the first `i`, and the proof gets `α = 0` from `collatz_upper_bound` (§3.16),
  the kernel-checked form of the manuscript's "scalar growth distortion bound".
- **Hypotheses.** `upper_fiber_exponent` holds for every odd `q > 0`; the manuscript has
  `q = 1`. "Nonrepeating orbit" is `Function.Injective (scalarOrbit q x)`. Grammars are terms,
  as in §3.34: the passage from an acyclic graph of rules to a term is prose.
- Intermediate statements: `grammar_log_bound` (the finite inequality
  `log₂ n + log₂(β/C) ≤ E·log₂(1 + β)` under `log₂ x_i ≤ C + βi`), `eventually_grammar_ge`
  (the conclusion for any `β` with `log₂ x_i ≤ βi` eventually).
- **Not formalized:** the sentence after the proof that the upper fiber exponent
  `limsup s_i log₂3 / i` equals `1 + α` (2830) and the remark about Hausdorff dimension one
  (2831–2832). The remark about a uniform polynomial height bound (2833) is in §3.37 as a
  finite inequality.

### 3.37 Factor bound, the words `W_k`, the local bound (manuscript 2721–2747, 2833–2852)

`FactorCount.lean`, namespace `ColoredCarry.FactorCount`, verified at `9c8eeea`; written by the
coordinator.

~~~lean
theorem factor_count (k : Gram) (m : ℕ) (hm : 2 ≤ m) (S : Finset (List Bool))
    (hS : ∀ f ∈ S, f.length = m ∧ f <:+: expand k) :
    S.card ≤ ntCount (sub k) * (m - 1)

def W (k : ℕ) : List Bool := (allWords k).flatMap code
theorem W_length (k : ℕ) : (W k).length = 4 * k * 2 ^ k
theorem W_factor_card (k : ℕ) :
    ∃ S : Finset (List Bool), S.card = 2 ^ k ∧ ∀ f ∈ S, f.length = 4 * k ∧ f <:+: W k
theorem W_grammar_lower (k : ℕ) (hk : 1 ≤ k) (G : Gram) (hG : expand G = W k) :
    2 ^ k ≤ ntCount (sub G) * (4 * k - 1)

theorem local_bound (q x : ℤ) (hq : q % 2 = 1) (n m : ℕ) (hm : 2 ≤ m)
    (k : Gram) (hexp : expand k = parityList q x 0 n) (c : ℤ) (S : Finset ℕ)
    (havail : ∀ i ∈ S, i + m ≤ n)
    (hcell : ∀ i ∈ S, c ≤ scalarOrbit q x i ∧ scalarOrbit q x i < c + 2 ^ m)
    (hdist : ∀ i ∈ S, ∀ j ∈ S, scalarOrbit q x i = scalarOrbit q x j → i = j) :
    S.card ≤ ntCount (sub k) * (m - 1)

theorem low_visits_bound … (S : Finset ℕ) (hS : ∀ i ∈ S, i < n)
    (hlow : ∀ i ∈ S, 0 < scalarOrbit q x i ∧ scalarOrbit q x i ≤ 2 ^ m) (hdist : …) :
    S.card ≤ events k * (m - 1)

theorem forward_budget_cap (q x : ℤ) (hq : q % 2 = 1) (n m : ℕ) (hm : 1 ≤ m) (hinj : …)
    (k : Gram) (hk : WF k) (hexp : expand k = parityList q x 0 n)
    (hcap : ∀ i < n, 0 < scalarOrbit q x i ∧ scalarOrbit q x i ≤ 2 ^ m) :
    n ≤ m * events k

theorem grammar_size_log (x : ℤ) (hx : 0 < x) (n : ℕ) (hn : 0 < n) (hinj : …)
    (k : Gram) (hk : WF k) (hexp : expand k = parityList 1 x 0 n) :
    Real.logb 2 n - Real.logb 2 (Real.logb 2 (x + 1)) ≤ (sub k).card
~~~

- **Factor bound.** `f <:+: l` is Lean's "`f` is a contiguous factor of `l`". The bound is
  `(g − a)(m − 1)`, with `g − a` the number of non-terminal rules; `factor_count_rules` is the
  manuscript's `g(m − 1)`. No well-formedness hypothesis is needed. The proof is the
  manuscript's assignment of a factor to a lowest rule in which it is not inside one child,
  with one device for both kinds of rule (`cross`, `lfactor_mem`): such a factor starts
  `d ∈ {1, …, m − 1}` places before a child boundary, and in a power `u^t` it depends only on
  `d`. This also covers the manuscript's separate case "a power whose base is shorter than
  `m`".
- **`W_k`.** `code` is `0 ↦ 1110`, `1 ↦ 1101`; `allWords k` lists the `k`-bit words in
  lexicographic order (`W_two` checks `k = 2` explicitly). `W_factor_card` exhibits the `2^k`
  codes as distinct factors of length `4k`; `W_grammar_lower` is `g(W_k) ≥ 2^k/(4k − 1)` in the
  form `2^k ≤ (g − a)(4k − 1)` (`W_grammar_lower_rules` with `g`).
- **Local bound** (2836–2845): any odd `q`, no sign condition; "`V` starts with `m` bits
  available [with] distinct integer states in a half-open cell of width `2^m`" is the finite
  set `S` with `havail`, `hcell`, `hdist`. `low_visits_bound` and `forward_budget_cap` are the
  finite inequalities behind the two `g(n) = Ω(n / log n)` sentences (2833 and 2846–2848): with
  `m = ⌈A log₂ n⌉` they give `cn ≤ E(m − 1)` and `n ≤ mE`. `grammar_size_log` is "grammar size
  at least `log₂ n − O(1)`" for a fixed seed (2721), with the constant `log₂ log₂(x_0 + 1)`.
- Kernel-checked instance: `factor_instance` (the grammar `(1·0)^8`: two non-terminal rules,
  factors `101` and `010`).
- **Not formalized:** the realization of `W_k` on infinitely many positive integer lifts, the
  finiteness of lifts with a repeated state and "every realized segment stays above its seed"
  (2737–2745); the sentence about a primitive cycle and the doubled word (2847–2849); the `Ω`
  and `O(1)` statements as asymptotic statements (only the finite inequalities are theorems).

### 3.38 `eq:entropycount` — the visit count at the entropy exponent (manuscript 588–609)

`EntropyTail.lean`, namespace `ColoredCarry.EntropyTail`, verified at `a2ea350`; written by the
coordinator. It uses Mathlib's Stirling sequence (`Stirling.stirlingSeq'_antitone`,
`Stirling.le_factorial_stirling`) and binary entropy, and the recurrence of §3.30.

Manuscript: with `ρ = log₃ 2` and `α = −ρ log₂ ρ − (1−ρ) log₂ (1−ρ) ≃ 0.949956`, "for a distinct
segment, a nonrepeating orbit, or the union of all periodic points at fixed `q`, let `N_j` count
its distinct inputs of magnitude below `q 2^j`. Then `N_j = O(q 2^{αj}/√(j+1))` with an absolute
constant."

~~~lean
noncomputable def rho : ℝ := Real.logb 3 2
noncomputable def alpha : ℝ := PairedMass.pairAlpha rho  -- -ρ·logb 2 ρ - (1-ρ)·logb 2 (1-ρ)
noncomputable def kappa : ℝ := 2 * rho * (Real.log rho - Real.log (1 - rho))
noncomputable def tailConst : ℝ :=
  4 * (Real.exp 1 / (2 * π)) * √6 * Real.exp kappa + 2 ^ 12 * √12
noncomputable def ratio : ℝ := √2 * (2 : ℝ) ^ (-alpha)
noncomputable def entropyConst : ℝ := 4 + 3 * tailConst * √2 / (1 - ratio)

theorem tail_le (j : ℕ) (hj : 1 ≤ j) :
    (tail j (threshold j) : ℝ) ≤ tailConst * ((2 : ℝ) ^ (alpha * j) / √j)

theorem entropycount_segment {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q) (x : ℤ) (n : ℕ)
    (hinj : Set.InjOn (scalarOrbit q x) ↑(range n)) (j : ℕ) :
    (lowCount q x Q n j : ℝ) ≤ entropyConst * Q * (2 : ℝ) ^ (alpha * j) / √((j : ℝ) + 1)

theorem entropycount_orbit_set {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q) (x : ℤ)
    (hinj : Function.Injective (scalarOrbit q x)) (j : ℕ) :
    {i : ℕ | (scalarOrbit q x i).natAbs < Q * 2 ^ j}.Finite ∧
      (({i : ℕ | (scalarOrbit q x i).natAbs < Q * 2 ^ j}.ncard : ℕ) : ℝ) ≤
        entropyConst * Q * (2 : ℝ) ^ (alpha * j) / √((j : ℝ) + 1)

theorem entropycount_periodic {q : ℤ} (hq : q % 2 = 1) {Q : ℕ} (hQ : q.natAbs ≤ Q) (j : ℕ) :
    {x : ℤ | ScalarPeriodic q x ∧ x.natAbs < Q * 2 ^ j}.Finite ∧
      (({x : ℤ | ScalarPeriodic q x ∧ x.natAbs < Q * 2 ^ j}.ncard : ℕ) : ℝ) ≤
        entropyConst * Q * (2 : ℝ) ^ (alpha * j) / √((j : ℝ) + 1)
~~~

Also `entropycount_orbit` (the same bound for `lowCount q x Q n j` at every horizon `n` of a
nonrepeating orbit) and `entropycount_invariant` (for a finite set mapped injectively into
itself by `scalarStep q`). All hold for every `j ≥ 0`.

Proof route, following the manuscript's four sentences (603–609) with the steps it leaves out:

- **Stirling at the first term.** `factorial_le`: `n! ≤ e·√n·(n/e)^n` for `n ≥ 1`;
  `choose_mul_le`: `C(k+m, k)·k^k·m^m ≤ (e/(2π))·√((k+m)/(km))·(k+m)^{k+m}`; `gibbs_pow`:
  `p^k (1−p)^m (k+m)^{k+m} ≤ k^k m^m` (Gibbs' inequality, from `log x ≤ x − 1`);
  `choose_pmf_le`: `C(k+m, k)·p^k·(1−p)^m ≤ (e/(2π))·√((k+m)/(km))` for `0 < p < 1`, `k, m ≥ 1`.
- **Ratios of consecutive terms.** `sum_Icc_choose_le`: if `4(j − s) ≤ 3(s + 1)` then
  `∑_{v=s}^{j} C(j, v) ≤ 4·C(j, s)`. The hypothesis holds at `s = ⌊ρ(j−2)⌋ + 1` for `j ≥ 12`
  (`four_mul_le_threshold`: `4j ≤ 7(⌊ρ(j−2)⌋ + 1) + 3`, from `2^{j−2} < 3^{σ+1}`,
  `3^44 ≤ 2^70` and `3^4 ≤ 2^7`); `three_mul_threshold_le` is `3⌊ρ(j−2)⌋ ≤ 2(j−2)`, from
  `8^σ ≤ 9^σ = (3^σ)^2 ≤ 2^{2(j−2)}`.
- **The weight at the first term.** `one_le_weight`: if `k ≥ ρ(k+m) − 2ρ` then
  `1 ≤ ρ^k (1−ρ)^m e^κ 2^{α(k+m)}`; `alpha_mul_log_two : α·log 2 = binEntropy ρ`.
- `tail_le_large` (`j ≥ 12`) and the trivial bound `tail_le_two_pow` (`tail ≤ 2^j`, used for
  `j < 12`) give `tail_le` for every `j ≥ 1`.
- **Summation.** `f_step`: the majorant `f(i) = 2^{αi}/√i` satisfies `f(i) ≤ r·f(i+1)` with
  `r = √2·2^{−α} < 1` (`ratio_lt_one`, from `alpha_gt_half : 1/2 < α`); `sum_f_le`:
  `∑_{i=1}^{j} f(i) ≤ f(j)/(1 − r)`; `le_tail`: `i ≤ tail i ⌊ρ(i−2)⌋` for `i ≥ 2`, which absorbs
  the `+ i` of the segment recurrence; `count_bound` assembles the closed bound, and
  `bound_zero` covers `j = 0` through `N_0 ≤ N_1 ≤ 4Q`.
- `entropycount_orbit_set` and `entropycount_periodic` pass from "every horizon" and "every
  finite invariant set" to the whole orbit and to the set of all periodic points
  (`exists_common_period`: finitely many periodic points have a common return time, so the
  union of their orbits is a finite invariant set on which `scalarStep q` is injective).

Encoding and differences from the manuscript:

- `Q` is any natural number with `|q| ≤ Q`; the manuscript has `Q = q > 0`. `q` is any odd
  integer.
- `ScalarPeriodic q x` is `∃ n > 0, scalarOrbit q x n = x` (Mathlib's `periodicPts`, by
  `scalarPeriodic_iff_mem_periodicPts`); the set in `entropycount_periodic` contains all
  periodic integers, of either sign and including `0`.
- For a segment or an orbit the theorem counts times `i` with `|x_i| < Q 2^j`; the states are
  distinct by hypothesis, so this is the manuscript's count of distinct inputs.
- "With an absolute constant": `entropyConst` is an explicit closed expression that does not
  depend on `q`, `Q`, `x`, `n` or `j`. Its value is not evaluated in Lean; in floating point it
  is about `2.2·10^5` (`tailConst ≈ 1.42·10^4`, `ratio ≈ 0.732`), dominated by the term `2^12·√12`
  that covers `j < 12`. It is not optimized.
- "For large `j`" (603): Lean uses the ratio argument for `j ≥ 12` and `tail ≤ 2^j` below.
- The numerical value `α ≃ 0.949956` (589) is **not** a Lean theorem (floating point gives
  `0.9499555`); Lean proves only `1/2 < α` (`alpha_gt_half`), which is all the argument uses.

Status: `eq:entropycount` (593–595) with its proof paragraph (596–609): **Verified** in all
three settings of the manuscript. **Not formalized:** `eq:bridge` (610–664), whose proof needs a
ballot-type estimate for a biased walk with a stopping-time argument and a local limit bound at
the mode; the corollary "Summability at the entropy exponent" (row 15) and the display at
687–691, which rest on `eq:bridge`.

### 3.39 "Paired-window carry content" and the packing bound for one record (manuscript 1971–2005, 2269–2278)

`PairedContent.lean`, namespace `ColoredCarry.PairedContent`, verified at `0ab4375` (content
theorem) and `f75c75d` (packing bound); written by the coordinator. The model is that of §3.24:
a window of `b` consecutive fully flanked circuits is given by sequences `w i` (expanding words,
labels `≥ 2`), `v i` (contraction lengths), `y i`, `z i` (normalized valleys and peaks) with
`SparseCarry.Circuit (w i) (v i) (y i) (z i) (y (i+1))` for `i < b`; its paired record is the
sequence of pairs `(valleyCoord, peakCoord)`; its carry content is
`(range b).gcd (fun i => carry (w i))`.

~~~lean
theorem shift_bounds : ∀ w : List ℕ, (∀ a ∈ w, 2 ≤ a) →
    carry w ≤ 3 ^ w.sum - 2 ^ (w.sum + w.length) ∧
      (3 : ℤ) ^ w.sum - 2 ^ (w.sum + w.length) ≤ 3 * carry w ∧
      (w ≠ [] → (3 : ℤ) ^ w.sum - 2 ^ (w.sum + w.length) < 3 * carry w)

theorem paired_window_content (b : ℕ) (hb : 1 ≤ b) (w w' : ℕ → List ℕ) (v v' : ℕ → ℕ)
    (y z y' z' : ℕ → ℤ)
    (hC : ∀ i < b, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hC' : ∀ i < b, Circuit (w' i) (v' i) (y' i) (z' i) (y' (i + 1)))
    (hrec : ∀ i < b, valleyCoord (w i) (y i) = valleyCoord (w' i) (y' i) ∧
      peakCoord (w i) (z i) = peakCoord (w' i) (z' i)) :
    ∃ h k : ℕ, 0 < h ∧ 0 < k ∧ h.Coprime k ∧ h.Coprime 6 ∧ k.Coprime 6 ∧
      h < 3 * k ∧ k < 3 * h ∧
      (∀ i ≤ b, (k : ℤ) * y' i = h * y i) ∧
      (∀ i < b, (k : ℤ) * z' i = h * z i ∧ (k : ℤ) * carry (w' i) = h * carry (w i)) ∧
      (k : ℤ) ∣ (range b).gcd (fun i => carry (w i)) ∧
      (h : ℤ) ∣ (range b).gcd (fun i => carry (w' i)) ∧
      ((h = 1 ∧ k = 1) ∨ (5 ≤ h ∧ 5 ≤ k))

theorem content_one_unique … (hone : (range b).gcd (fun i => carry (w i)) = 1) :
    (∀ i ≤ b, y' i = y i) ∧ ∀ i < b, z' i = z i ∧ w' i = w i ∧ v' i = v i

theorem consecutive_copies_content (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ) (b L : ℕ)
    (hb : 1 ≤ b) (hL : 2 ≤ L)
    (hC : ∀ i < L * b, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hrec : ∀ i < (L - 1) * b,
      valleyCoord (w i) (y i) = valleyCoord (w (i + b)) (y (i + b)) ∧
        peakCoord (w i) (z i) = peakCoord (w (i + b)) (z (i + b))) :
    ∃ h k : ℕ, 0 < h ∧ 0 < k ∧ h.Coprime k ∧ h.Coprime 6 ∧ k.Coprime 6 ∧
      (∀ j < L, ∀ i < b, (k : ℤ) ^ j * carry (w (i + j * b)) = (h : ℤ) ^ j * carry (w i)) ∧
      (∀ j < L, (k : ℤ) ^ j * y (j * b) = (h : ℤ) ^ j * y 0) ∧
      (k : ℤ) ^ (L - 1) ∣ (range b).gcd (fun i => carry (w i)) ∧
      (h : ℤ) ^ (L - 1) ∣ (range b).gcd (fun i => carry (w (i + (L - 1) * b))) ∧
      (y b ≠ y 0 → 5 ≤ h ∧ 5 ≤ k ∧
        (5 : ℤ) ^ (L - 1) ≤ (range b).gcd (fun i => carry (w i)) ∧
        (5 : ℤ) ^ (L - 1) ≤ (range b).gcd (fun i => carry (w (i + (L - 1) * b))))

theorem valley_packing_clog (ρy ρz : ℚ) (Y : Finset ℤ)
    (hY : ∀ y ∈ Y, ∃ (w : List ℕ) (v : ℕ) (z y' : ℤ), Circuit w v y z y' ∧
      valleyCoord w y = ρy ∧ peakCoord w z = ρz)
    (u : ℕ) (hu : ∀ y ∈ Y, (3 : ℤ) ^ u ∣ y) (a : ℤ) (L : ℕ)
    (hI : ∀ y ∈ Y, a ≤ y ∧ y < a + L) : Y.card ≤ 2 ^ (Nat.clog 3 L - u)
~~~

How the statements match the manuscript:

- "differ on their normalized endpoints and carries by a common positive rational scale
  `λ = h/k` in lowest terms": the three families of equations with `h, k > 0` coprime
  (`scale_chain` carries `Circuit.scale` along the window).
- "`h, k` … both prime to six, and `k` divides the greatest common divisor of the carries in the
  first window, while `h` divides that in the second": unconditional in Lean. "If their endpoints
  differ, then `h, k ≥ 5`": the dichotomy `h = k = 1` or `h, k ≥ 5`, with `five_le_of_differ`
  (any pair `k X' = h X`, `X' ≠ X`, excludes the first case). The bound `1/3 < λ < 3` ("the
  shift bounds") is `h < 3k`, `k < 3h`, from `shift_bounds` (`p = c/(N − D) ∈ (1/3, 1]`,
  manuscript 1951).
- "a window with carry content one cannot have a distinct integral realization":
  `content_one_unique` (same valleys, peaks, words and contraction lengths; words by
  `SparseCarry.carry_injective`).
- "If a nonempty paired record occurs `L ≥ 2` consecutive times in a nonperiodic orbit or at
  distinct starting states of a primitive cycle …": `consecutive_copies_content`; `L·b`
  consecutive circuits whose record has period `b`. The divisibilities `k^{L−1} ∣ g_0`,
  `h^{L−1} ∣ g_{L−1}` need no distinctness; `min(g_0, g_{L−1}) ≥ 5^{L−1}` is under `y b ≠ y 0`
  (the first two copies start at different valleys), which both of the manuscript's
  alternatives imply when "nonperiodic" is read as "no repeated state" (§7, line 1981).
- Packing bound (2269–2278): `valleys_twoChild` (the valleys of circuits with one pair of
  projective coordinates have the two-child property: among three congruent modulo `3^e`, two
  are congruent modulo `3^{e+1}`), `two_child_card_le` (a two-child set whose elements are
  congruent modulo `3^e` and pairwise incongruent modulo `3^{e+m}` has at most `2^m` elements),
  `valley_packing` (`L ≤ 3^{u+m}` gives at most `2^m` valleys) and `valley_packing_clog`;
  `le_pow_iff_clog` shows that `Nat.clog 3 L − u` is the least such `m`, i.e. the manuscript's
  `max(0, ⌈log₃(L/3^u)⌉)`. The width is a natural number; for a real width `L` the integer
  `⌈L⌉` gives the same exponent because `3^{u+m}` is an integer. Only the first circuit of the
  record is used, which is the manuscript's "even for nonconsecutive realizations".

Limits and remarks:

- The hypotheses are the explicit model of §3.24 for "fully flanked maximal expanding
  stretches": the fields of `Circuit` (nonempty word with labels `≥ 2`, contraction length
  `≥ 1`, `y ≠ 0`, next valley odd, the two affine relations). The manuscript's condition `3 ∣ y`
  is not needed. A reader who interprets the informal hypotheses differently should compare
  with the docstring of `Circuit`.
- By `SparseCarry.no_three_consecutive_copies` the hypothesis `y b ≠ y 0` of the last clause of
  `consecutive_copies_content` is contradictory for `L ≥ 3`, so that clause has content only
  for `L = 2`; the manuscript says so at lines 2266–2268. No example of two consecutive copies
  at different valleys is known, so that clause has no kernel-checked instance. The case
  `L = 2` is the subject of the exploratory §3.40.
- Satisfiability of the hypotheses of `paired_window_content` with different valleys is
  kernel-checked on the manuscript's collision `C_3C_2 / C_2C_3` (carries 61 and 67,
  `λ = 67/61`).
- **Not formalized:** the exact-clocks table (1955–1969), which these proofs do not use; the
  sentence about the minimal cyclic period of the record of a primitive cycle (2007–2009); the
  BigInt search of line 2016–2021.

### 3.40 Exploratory: two consecutive copies of one paired record (no manuscript environment)

`TwoCopies.lean`, namespace `ColoredCarry.TwoCopies`, verified at `2ea21ca`; written by the
coordinator. Research note with all arguments, searches and status labels:
[`Two-consecutive-copies.md`](Two-consecutive-copies.md). This section is **exploratory work
authorized by the owner on 18 December for this one question**; it is not part of the audit of
the manuscript and changes no row of §4 or §5.

Question: three consecutive copies of a paired record at different valleys are impossible
(§3.24); can a record occur twice in a row at different valleys (the case `L = 2` of
`consecutive_copies_content`, §3.39)? **The question is not settled**: no example and no proof of
impossibility.

Model and notation as in §3.39. For a window of `b` circuits `P = winP w v b = ∏ 3^{S_i+v_i}`,
`Q = winQ w v b = ∏ 2^{K_i+2v_i}`, `C = winC w v b`, defined by recursion:

~~~lean
def winC (w : ℕ → List ℕ) (v : ℕ → ℕ) : ℕ → ℤ
  | 0 => 0
  | b + 1 => 3 ^ ((w b).sum + v b) * winC w v b + 3 ^ v b * carry (w b) * winQ w v b

theorem window_affine (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ) :
    ∀ b, (∀ i < b, Circuit (w i) (v i) (y i) (z i) (y (i + 1))) →
      winQ w v b * y b = winP w v b * y 0 + winC w v b

theorem two_copies_determinant (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ) (b : ℕ)
    (hb : 1 ≤ b)
    (hC : ∀ i < 2 * b, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hrec : ∀ i < b, valleyCoord (w i) (y i) = valleyCoord (w (i + b)) (y (i + b)) ∧
      peakCoord (w i) (z i) = peakCoord (w (i + b)) (z (i + b)))
    (hne : y b ≠ y 0) :
    ∃ (h k : ℕ) (t : ℤ), h.Coprime k ∧ h.Coprime 6 ∧ k.Coprime 6 ∧ 5 ≤ h ∧ 5 ≤ k ∧
      h < 3 * k ∧ k < 3 * h ∧
      (∀ i < b, (w (i + b)).sum = (w i).sum ∧ (w (i + b)).length = (w i).length ∧
        v (i + b) = v i ∧ (k : ℤ) * carry (w (i + b)) = h * carry (w i)) ∧
      (∀ i ≤ b, (k : ℤ) * y (i + b) = h * y i) ∧
      y 0 = (k : ℤ) ^ 2 * t ∧ y b = h * k * t ∧ y (2 * b) = (h : ℤ) ^ 2 * t ∧
      winC w v b = k * (h * winQ w v b - k * winP w v b) * t ∧
      winC (fun i => w (i + b)) (fun i => v (i + b)) b =
        h * (h * winQ w v b - k * winP w v b) * t ∧
      t % 2 = 1 ∧ ∃ t₀ : ℤ, t = 3 ^ v (b - 1) * t₀ ∧ t₀ % 3 = 2

theorem two_copies_size … (same hypotheses) :
    ∃ h k : ℕ, h.Coprime k ∧ 5 ≤ h ∧ 5 ≤ k ∧
      (∀ i ≤ b, (k : ℤ) * y (i + b) = h * y i) ∧
      ∀ i < b, (3 : ℤ) ^ v i * k ∣ y (i + 1) ∧ (3 : ℤ) ^ v i * h ∣ y (i + 1 + b) ∧
        (3 : ℤ) ^ v i * k ≤ |y (i + 1)|

theorem one_circuit_convergent (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ)
    (hC : ∀ i < 2, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hrec : valleyCoord (w 0) (y 0) = valleyCoord (w 1) (y 1) ∧
      peakCoord (w 0) (z 0) = peakCoord (w 1) (z 1))
    (hne : y 1 ≠ y 0) :
    ∃ n : ℕ, (carry (w 1) : ℚ) / (carry (w 0) : ℚ) =
      ((3 : ℝ) ^ ((w 0).sum + v 0) / 2 ^ ((w 0).sum + (w 0).length + 2 * v 0)).convergent n

theorem one_circuit_two_copies_exist {w w' : List ℕ} {v : ℕ} {h k t₀ : ℤ}
    (hne : w ≠ []) (hw : ∀ a ∈ w, 2 ≤ a) (hne' : w' ≠ []) (hw' : ∀ a ∈ w', 2 ≤ a)
    (hS : w'.sum = w.sum) (hL : w'.length = w.length) (hv : 1 ≤ v) (hhk : h ≠ k)
    (hc : carry w = k * (h * 2 ^ (w.sum + w.length + 2 * v) - k * 3 ^ (w.sum + v)) * t₀)
    (hc' : carry w' = h * (h * 2 ^ (w.sum + w.length + 2 * v) - k * 3 ^ (w.sum + v)) * t₀) :
    Circuit w v (3 ^ v * k ^ 2 * t₀) (4 ^ v * (h * k) * t₀) (3 ^ v * (h * k) * t₀) ∧
      Circuit w' v (3 ^ v * (h * k) * t₀) (4 ^ v * h ^ 2 * t₀) (3 ^ v * h ^ 2 * t₀) ∧
      valleyCoord w (3 ^ v * k ^ 2 * t₀) = valleyCoord w' (3 ^ v * (h * k) * t₀) ∧
      peakCoord w (4 ^ v * (h * k) * t₀) = peakCoord w' (4 ^ v * h ^ 2 * t₀) ∧
      3 ^ v * (h * k) * t₀ ≠ 3 ^ v * k ^ 2 * t₀
~~~

Also in the module: `one_circuit_two_copies` (the five endpoints for `b = 1`),
`one_circuit_approx` (`2k|Δ| < 2^{S+r+2v}`), `two_copies_valley_dvd`, the merge identity
`runMap_merge`, `carry_merge` and the closure statements `ratio_append`, `ratio_merge`
(FORMALIZATION, ninth entry).

Status of every claim of the note, in the classes of §2 ("Computed" in the note is the class
Conditional here, on a computation that is not kernel-checked):

| Claim | Status |
|---|---|
| Determinant criterion for a window of `b` circuits; size conditions on the valleys | **Verified** (`two_copies_determinant`, `two_copies_size`) |
| One circuit per copy: `c'/c` is a convergent of `3^{S+v}/2^{S+r+2v}`, both signs | **Verified** (`one_circuit_convergent`) |
| Converse of the criterion | **Verified** for `b = 1` (`one_circuit_two_copies_exist`); **Paper-only** for `b ≥ 2` (note §2) |
| Merge identity; closure of pairs of one carry ratio under concatenation and merging | **Verified** |
| At most one contraction length for each sign (`b = 1`); bounds on the contraction length; reduced form; admissible total contraction of a window; the criterion `|t| > 2Ω(0)` | **Paper-only** (note §1.2, §3.2, §3.3, §5.1); read and re-derived by an independent reviewer (§10.7) |
| One circuit per copy: no configuration with `S ≤ 8300`, positive or negative integers | **Conditional** on the computation `experiments/two_copies_one_circuit.py` (exact integers; scan of `a = S + v ≤ 20000`), combined with the two Verified theorems above and a Paper-only bound `v < 1.4095·S + 1.63` |
| Windows of two, three and four circuits in the ranges of the note's §5.3: no configuration | **Conditional** on the computation `experiments/two_copies_windows.py` |
| Census of shared carry ratios for `S ≤ 16` (39 ratios; all explained by concatenation, merging and one class identity) | **Conditional** on the same computation; the class identity is Paper-only |
| Windows of 38, 73 and 89 circuits whose rational fixed points pass every size condition and fail `Δ ∣ G` | **Conditional** on the same computation (three explicit examples, verified exactly by the script) |
| One circuit per copy: finitely many configurations. Any `b`: all but finitely many configurations contain a valley `≤ 4bhk(2hQ)^ε` | **Conditional** on Ridout's theorem (§6); the statement used was written from memory and not checked against a source; ineffective |
| "No configuration exists" | **Not claimed.** The counting heuristic of the note's §5.4 concerns three example families only and is not a proof |

Limits and remarks:

- No instance of the hypotheses of `two_copies_determinant` is known, so it and its consequences
  are necessary conditions without a kernel-checked instance. Likewise no instance of the
  hypotheses `hc`, `hc'` of `one_circuit_two_copies_exist` is known.
- `one_circuit_convergent` uses Mathlib's `Real.convergent`; for a rational number these are the
  convergents produced by Euclid's algorithm, which is what the scan enumerates. The agreement
  of the scan with a direct enumeration of all denominators was checked by computation only for
  `a ≤ 18`.
- The searches are exact but are not kernel-checked. Their scripts were read by an independent
  reviewer, who also reproduced the tables with an own implementation (§10.7); the three large
  scans beyond `a = 3000` were not re-run by the reviewer.
- The model is `Circuit`; a configuration in the model is a finite piece of an orbit of the
  normalized map, not a statement about a cycle or about divergence.

### 3.41 Exploratory: two consecutive copies with one circuit per copy (no manuscript environment)

`TwoCopies.lean`, the three sections after `one_circuit_two_copies_exist`, verified at `cbc2891`
(23 declarations); written by the coordinator. Research note with all arguments, searches and
status labels: [`One-circuit-case.md`](One-circuit-case.md). This continues §3.40 in the case
that the owner chose on 18 December (one circuit per copy). It is exploratory, is not part of
the audit of the manuscript, and changes no row of §4 or §5.

**The question is not settled**: no pair of consecutive circuits with one paired record at
different valleys is known, and no proof that none exists.

Notation as in §3.40 with `b = 1`: words `w, w'` with sum `S` and length `r`, carries `c, c'`,
contraction length `v`, `a = S + v`, `β = S + r + 2v`, `F = 2^β c' − 3^a c`.

~~~lean
theorem one_circuit_dvd (w : ℕ → List ℕ) (v : ℕ → ℕ) (y z : ℕ → ℤ)
    (hC : ∀ i < 2, Circuit (w i) (v i) (y i) (z i) (y (i + 1)))
    (hrec : valleyCoord (w 0) (y 0) = valleyCoord (w 1) (y 1) ∧
      peakCoord (w 0) (z 0) = peakCoord (w 1) (z 1))
    (hne : y 1 ≠ y 0) :
    (2 ^ ((w 0).sum + (w 0).length + 2 * v 0) * carry (w 1) -
        3 ^ ((w 0).sum + v 0) * carry (w 0)) ∣ carry (w 0) ^ 2 ∧
      y 0 * (2 ^ ((w 0).sum + (w 0).length + 2 * v 0) * carry (w 1) -
        3 ^ ((w 0).sum + v 0) * carry (w 0)) = 3 ^ v 0 * carry (w 0) ^ 2 ∧
      y 1 * (2 ^ ((w 0).sum + (w 0).length + 2 * v 0) * carry (w 1) -
        3 ^ ((w 0).sum + v 0) * carry (w 0)) = 3 ^ v 0 * (carry (w 0) * carry (w 1))

theorem one_circuit_iff_dvd {w w' : List ℕ} {v : ℕ}
    (hne : w ≠ []) (hw : ∀ a ∈ w, 2 ≤ a) (hne' : w' ≠ []) (hw' : ∀ a ∈ w', 2 ≤ a)
    (hS : w'.sum = w.sum) (hL : w'.length = w.length) (hv : 1 ≤ v) (hww : w ≠ w') :
    (∃ y₀ z₀ y₁ z₁ y₂ : ℤ, Circuit w v y₀ z₀ y₁ ∧ Circuit w' v y₁ z₁ y₂ ∧
      valleyCoord w y₀ = valleyCoord w' y₁ ∧ peakCoord w z₀ = peakCoord w' z₁ ∧ y₁ ≠ y₀) ↔
    (2 ^ (w.sum + w.length + 2 * v) * carry w' - 3 ^ (w.sum + v) * carry w) ∣ carry w ^ 2

theorem one_circuit_quality {w w' : List ℕ} {v : ℕ} {h k t₀ : ℤ}
    (hne' : w' ≠ []) (hw' : ∀ a ∈ w', 2 ≤ a)
    (hS : w'.sum = w.sum) (hL : w'.length = w.length) (hh : 0 < h) (hk : 0 < k)
    (hc' : carry w' = h * (h * 2 ^ (w.sum + w.length + 2 * v) - k * 3 ^ (w.sum + v)) * t₀) :
    (3 ^ v * k * |t₀| - 1) * |h * 2 ^ (w.sum + w.length + 2 * v) - k * 3 ^ (w.sum + v)| <
      2 ^ (w.sum + w.length + 2 * v)

theorem one_circuit_quality_of_two_copies … (hypotheses of one_circuit_dvd) :
    ∃ (h k : ℕ) (t₀ : ℤ), h.Coprime k ∧ 5 ≤ h ∧ 5 ≤ k ∧
      (k : ℤ) * carry (w 1) = h * carry (w 0) ∧
      y 0 = 3 ^ v 0 * (k : ℤ) ^ 2 * t₀ ∧ t₀ ≠ 0 ∧ (0 < y 0 → 5 ≤ t₀) ∧
      (3 ^ v 0 * (k : ℤ) * |t₀| - 1) *
          |(h : ℤ) * 2 ^ ((w 0).sum + (w 0).length + 2 * v 0) - k * 3 ^ ((w 0).sum + v 0)| <
        2 ^ ((w 0).sum + (w 0).length + 2 * v 0)

theorem carry_sandwich_sub (s t : List ℕ) {m m' : List ℕ} (hlen : m.length = m'.length)
    (hsum : m.sum = m'.sum) :
    carry (s ++ m ++ t) - carry (s ++ m' ++ t) =
      3 ^ t.sum * 2 ^ (s.sum + s.length) * (carry m - carry m')

theorem one_circuit_scale_dvd_middle {s t m m' : List ℕ} {h k Δ t₀ : ℤ}
    (hne : s ++ m ++ t ≠ []) (hw : ∀ a ∈ s ++ m ++ t, 2 ≤ a)
    (hlen : m.length = m'.length) (hsum : m.sum = m'.sum)
    (hc : carry (s ++ m ++ t) = k * Δ * t₀) (hc' : carry (s ++ m' ++ t) = h * Δ * t₀) :
    Δ * t₀ ∣ carry m - carry m'

theorem carry_pair_sub {p q : ℕ} (d : ℕ) (hp : 1 ≤ p) (hq : 1 ≤ q) :
    carry [p, q + d] - carry [p + d, q] = 2 ^ (p - 1) * 3 ^ (q - 1) * (3 ^ d - 2 ^ d)

theorem two_label_gcd_dvd {p q : ℕ} (d : ℕ) {g : ℤ} (hp : 1 ≤ p) (hq : 1 ≤ q)
    (h2 : IsCoprime g 2) (h3 : IsCoprime g 3)
    (h : g ∣ carry [p, q + d]) (h' : g ∣ carry [p + d, q]) : g ∣ 3 ^ d - 2 ^ d
~~~

Also in these sections: `one_circuit_two_copies_of_dvd` (the direction "divisibility implies a
configuration" of the equivalence), `dvd_middle_sub` (a common divisor prime to six of two
carries with common prefix and suffix divides the carry difference of the middle parts); the
carry of a two-label word is `SparseCarry.carry_pair` (§3.24). Table in FORMALIZATION, tenth
entry.

Status of every claim of the note, in the classes of §2 ("Computed" in the note is the class
Conditional here, on a computation that is not kernel-checked; "Heuristic" and "Assessment" are
not mathematical claims and have no class):

| Claim | Status |
|---|---|
| A configuration with words `w ≠ w'` of one class and `v ≥ 1` exists if and only if `F ∣ c²`; then `y₀F = 3^v c²`, `y₁F = 3^v cc'` | **Verified** (`one_circuit_iff_dvd`, `one_circuit_dvd`) |
| `(3^v k\|t₀\| − 1)\|Δ\| < 2^β`; `t₀ ≥ 5` for positive valleys | **Verified** (`one_circuit_quality`, `one_circuit_quality_of_two_copies`) |
| The scale `Δt₀` divides the carry difference of the differing middle parts; for two-label parts it divides `3^d − 2^d` | **Verified** (`one_circuit_scale_dvd_middle`, `dvd_middle_sub`, `two_label_gcd_dvd`) |
| The partial quotient after the convergent `h/k` is at least `3^v\|t₀\| − 2`; `v ≥ max(1, 2β − 3a) > 0.1699a − 3.19`; the reduction to the statement `Q(a₀)` | **Paper-only** (note §2); uses the Verified inequality, `one_circuit_convergent` and the standard identity for convergents |
| Words that differ by one unit moved between adjacent labels have coprime carries and give no configuration in positive integers | **Paper-only** (note §3, from the Verified divisibility) |
| In a configuration with given clocks `F` determines both words; for every pair of words of one class `v_2(F + 3^{a+S−1}) = a_1 − 1` and `v_3(F + 2^{β+S+r−2}) = a'_r − 1` | **Paper-only** (note §1, Proposition 2 and the remark after it) |
| Closed form `12c = 4·3^S − 3·2^{S+r} + Σ 3^{S−A_i}2^{A_i+i}` | **Verified** earlier: `SparseCarry.twelve_carry` with `cutSum_eq_sum` (§3.24); not used in any proof of the note |
| No pair with `S ≤ 18` and `v ≤ 3S + 5` has `\|F\| ≤ gcd(c, c')²`; partial quotients of `3^a/2^β` for `a ≤ 6000`; two-label words with `S ≤ 250`; the relaxed model with `S ≤ 11` | **Conditional** on the computation `experiments/one_circuit_case.py` (exact integers; outputs and commands saved next to it) |
| Expected number of configurations in a random model | **Heuristic**, not a claim |
| What an exclusion by sizes would need; comparison with Ridout's and Mahler's theorems, the effective results on `(3/2)^n` and the abc conjecture | **Assessment**, not a claim; the literature statements are from memory and were **not** checked against sources (§6) |
| "No configuration with one circuit per copy exists" | **Open**: proposed in the note, not proved and not claimed (the class Candidate of §2 means something else and does not apply) |

Limits and remarks:

- Neither side of `one_circuit_iff_dvd` has a known instance. The theorem says that the two
  conditions are equivalent, not that either can hold.
- `one_circuit_quality` needs the hypotheses on `w'` only (it uses `carry w' ≤ 3^S − 2^{S+r}`);
  `w` enters through its clocks.
- The computations are exact but not kernel-checked. The search `criterion 18` does not use
  continued fractions or the restriction to two contraction lengths, so in its range it is
  independent of the two searches of §3.40.
- The Paper-only corollary on partial quotients concerns the Euclidean continued fraction of the
  rational number `3^a/2^β`; its formalization needs an identity for Mathlib's `Real.convergent`
  that was not looked for.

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
proves (found accurate). Changes since the audit baseline:

| Entry | Baseline | Now |
|---|---|---|
| running text 35–47 (well-definedness, `eq:pair`, symmetries, rays) | Partial | Verified (§3.3) |
| `thm:triangle` | Partial | Verified (§3.2) |
| `cor:count` | Partial | Verified (§3.1) |
| `thm:subcritical` | Partial | Verified (§3.4) |
| running text 300–305 (Lean predicate ⇔ `d_w < 1`) | Paper-only | Verified (§3.4) |
| `thm:fiberdim` | Paper-only | Verified (§3.21) |
| `thm:product` | Partial | Verified (§3.5) |
| `thm:precision` | Partial | Verified (§3.8) |
| remarks 834–842 after `thm:precision` | Paper-only | Verified except the asymptotic sentence (§3.8) |
| running text 121–125 (`eq:pol`) | Paper-only | Verified (§3.9) |
| example, word `110` (137) | Paper-only | Verified (§3.9) |
| example, word `11101010` and `fig:triangle` (139–156) | Conditional | Verified (§3.9) |
| `tab:counts` (158–175) | Conditional | Verified: all six cells kernel-checked (§3.22) |
| `lem:cert` | Partial | Verified (§3.3) |
| `thm:lifts` | Paper-only | Verified (§3.12) |
| claim near 189 (`n = 27`) | Conditional | Verified (§3.12) |
| `thm:periodlock` | Partial | Verified (§3.10) |
| claim near 203, first sentence (repetition adds no integral points) | Partial | Verified (§3.10) |
| claim near 203, second part (six Weyl-conjugate cycles) | Paper-only | Verified (§3.12) |
| example near 207 (`−(3+2ω)/5`) | Paper-only | Verified (§3.10) |
| `thm:order` | Partial | Verified (§3.10) |
| `thm:sparse` | Partial | Verified (§3.13) |
| `thm:s4` | Partial | Verified (§3.11) |
| running text 191–195 (`E₂`, inverse branches, coding `Q`) | Paper-only | Verified on the model `ℤ₂ × ℤ₂` (§3.15) |
| `thm:growthdistortion` | Paper-only | Verified (§3.16) |
| `cor:criticalscarcity` | Paper-only | Verified (§3.17) |
| `cor:uniform` | Partial | Verified (§3.18) |
| `thm:blindtrace` (2870–2875) | Partial | Verified (§3.19) |
| example near 2877 (blind counts for 192751) | Paper-only | Verified (§3.19) |
| `eq:gapcarry` (2924–2930) | Partial | Verified (§3.19) |
| inequality near 2932 (`m ≤ 2D + b_M`) | Partial | Verified for the inequality; its use in `cor:absolutelag` stays Conditional (§3.19) |
| claim near 778 (finite certification variant) | Partial | Verified (§3.14) |
| `eq:companionrank` / `eq:companionperiod` (875–886) | Partial | Verified for the displayed inequalities (§3.14) |
| `eq:complementdenom` (859–867) | Paper-only | Partial (§3.14) |
| claim near 888 (`r > 245·10⁹`) | Conditional | Conditional; the external bound is now the only undischarged arithmetic input (§3.14) |
| `thm:dominantprime` (3006–3018) and the window count after it (3019) | Partial | Verified; the `o(n)` sentence stays Paper-only (§3.20) |
| numerics near 3018 (rank examples) | Conditional | Partial: the example `(125, 63, 95)` Verified; the two rank computations are not kernel-checked (§3.20) |
| remark near 2992 (three-position window, `Q = 1`) | Paper-only | Verified (§3.23) |
| claims near 2214–2231 (sparse carry identity, ternary valuation) | Paper-only | Verified (§3.24) |
| claims near 2233–2247 (two-child tree, no 3-term AP or GP) | Paper-only | Verified (§3.24) |
| theorem near 2249 (no three consecutive distinct paired copies) | Paper-only | Verified for an explicit model of its hypotheses (§3.24) |
| theorem near 1971 (paired-window carry content) | Paper-only | Verified, for the explicit model of §3.24 (§3.39) |
| claim near 2269 (packing bound for the realizations of one paired record) | Paper-only | Verified (§3.39) |
| claim near 1514 (carry formula, bounds, class uniqueness) | Partial | Verified for every odd `Q` (§3.26) |
| `lem:pairedmass` and the remark after it | Partial | Verified (§3.26) |
| claim near 3092 (rotation leaves `G_i` unchanged) | Partial | Verified (§3.25) |
| claims near 3289–3305 (endpoint ratio, balance, `p(k) ≤ k + 1`, `n ≤ 2m`) | Paper-only | Verified (§3.27) |
| theorem near 3307, first bound (residence in a factor-three shell) | Paper-only | Verified (§3.27) |
| theorem near 4285 (edit and cut capacity) | Paper-only | Partial: the inequality with the language as a parameter (§3.28) |
| claim near 3672 (balanced cyclic words have `gcd(H, D) = 1`) | Paper-only | Partial: mechanical words of coprime clocks (§3.25) |
| theorem near 3732 (near-mechanical denominator bound) | Paper-only | Partial: agreement-run step only (§3.25) |
| `thm:two_branch` | Paper-only | Partial: both tests of the proof (§3.25) |
| `thm:cancelpack` (3094–3112) | Partial | Verified, with an explicit constant in the counting assertion (§3.29) |
| `thm:overlapcode` (2521–2534) | Partial | Verified (§3.33) |
| `eq:entropycount` (588–609) | Paper-only | Verified, with an explicit absolute constant, for a segment, a nonrepeating orbit and the set of all periodic points (§3.30, §3.38) |
| claim near 892 (divisor-sensitive refinement) | Partial | Verified for the displayed inequality; the `liminf` only as a finite linear inequality (§3.31) |
| claim near 898 (multiplicative-coset refinement) | Partial | Verified for the displayed inequality and the three orders; the `liminf` only as a finite linear inequality (§3.31) |
| numerical corollaries near 895 and 903 (306, 286, 357, 512, 500, 1040 billion) | Conditional | Conditional; each is now a Lean theorem whose only undischarged hypothesis is the published cycle-length bound (§3.31) |
| claim near 909 (successor-flow refinement) | Paper-only | Partial: permutation, flow inequality, counts and the rank display (§3.32) |
| claim near 915 (coset flow and successor collisions) | Paper-only | Partial: the case `d = 1` of the three rank inequalities (§3.32) |
| claim near 2660–2675 (periodic-shadow divisibility) | Partial | Verified for every odd `Q > 0` (§3.34) |
| theorem near 2686 (arithmetic grammar-height bound) | Paper-only | Verified, with the grammar modeled as a term or as a list of rules (§3.34) |
| example near 2722–2747 (`W_k`: short programs without small grammars) | Paper-only | Partial: `log₂ n − O(1)`, the length and factor count of `W_k`, the factor bound and `g(W_k) ≥ 2^k/(4k − 1)` Verified; the realization on integer lifts is not formalized (§3.37) |
| claims near 2752–2795 (copy identity and the two copy budgets) | Partial | Verified for every odd `Q`, with the event count as an upper bound `≤ E` (§3.35) |
| claim near 2796–2803 (strengthened universal grammar bound) | Paper-only | Verified for every odd `Q > 0` (§3.35) |
| theorem near 2805 (upper fiber exponent and grammar complexity, 2805–2834) | Partial | Verified for the theorem environment, grammars as terms (§3.36); of the remarks after the proof, the height-cap sentence is a finite inequality (§3.37) and the identity `limsup s_i log₂3/i = 1 + α` is not formalized |
| claim near 2836–2852 (local bound without a height cap) | Partial | Partial: the bound `V ≤ (g − a)(m − 1)` and the finite inequality behind the `Ω(n/log n)` sentence Verified; the primitive-cycle sentence is not formalized (§3.37) |

## 5. All theorem, lemma and corollary environments

89 environments; three are split into two rows by the auditors (rows marked "first/second",
"finite/asymptotic", "upper/lower"), giving 92 rows. "Conditional" names the external input in
the note; details are in the audit files.

| # | Environment (manuscript lines) | Status at audit baseline | Current status | Note |
|---|---|---|---|---|
| 1 | lem:cert — Affine realization (lines 55–64) | Partial | **Verified** | `colored_affine_iff`, `exists_coloredFollows_iff_residue` (`Lifts`); see §3.3 |
| 2 | thm:triangle — Carry triangle and exact face classification (lines 71–90) | Partial | **Verified** | `TriangleFaces`, `Rational`, `Entropy`; see §3.2 |
| 3 | cor:count — Exact edge count (lines 92–105) | Partial | **Verified** | `EdgeCount`, `InteriorCount`, `FaceCount`; see §3.1 |
| 4 | cor:projection — Projection of a two-color cycle (lines 112–118) | Verified | Verified | baseline |
| 5 | thm:pol — Cubic polarity and invariant axes (lines 126–134) | Verified | Verified | baseline |
| 6 | thm:lifts — Finite split lifts (lines 179–188) | Paper-only | **Verified** | `Lifts`; see §3.12 |
| 7 | thm:periodlock — Period locking (lines 197–202) | Partial | **Verified** | `PeriodOrder`; see §3.10 |
| 8 | thm:order — Rational block returns (lines 211–235) | Partial | **Verified** | `PeriodOrder`; see §3.10 |
| 9 | thm:fiberdim — Binary fiber dimension (lines 274–283) | Paper-only | **Verified** | `dimH_binaryFiber`, `binaryFiber_dimension_and_growth` (§3.21); lower bound proved by a Hölder map, not by the manuscript's measure |
| 10 | thm:subcritical — Subcritical fibers have only eventually periodic rational states (lines 285–297) | Partial | **Verified** | with d_w the liminf formula; `CriticalDimension`, `CriticalRational`; see §3.4 |
| 11 | thm:growthdistortion — Actual growth on distinct rational lattice trajectories (lines 307–324) | Paper-only | **Verified** | `growth_distortion`, `lowRadiusCount_le`, `rational_point_liminf_log_norm` (`GrowthDistortion`); see §3.16 |
| 12 | cor:criticalscarcity — Scarcity of low-surplus scalar prefixes (lines 326–340) | Paper-only | **Verified** | `CriticalScarcity`; see §3.17 |
| 13 | thm:sparse — Counting by shifted endpoints (lines 351–384) | Partial | **Verified** | `Sparsity`, `Precision`, `PeriodicTail`; see §3.13 |
| 14 | cor:uniform — Uniform scalar distortion (lines 386–412) | Partial | **Verified** | `scalar_distortion`, `scalar_escape_multiplier` (`Contraction`), `scalar_normalized_limit_div` (`UniformLimit`); see §3.18 |
| 15 | unlabeled corollary near line 667 — Summability at the entropy exponent (lines 667–687) | Paper-only | Paper-only | `eq:entropycount` is in Lean (§3.38); `eq:bridge`, on which the corollary rests, is not |
| 16 | thm:product — Complementary rational product descent (lines 768–777) | Partial | **Verified** | `complementary_rational_both_periodic`; see §3.5 |
| 17 | thm:s4 — Global rationality-preserving label permutations (lines 780–786) | Partial | **Verified** | `LabelPermutations`, `LabelPermutationsE2` (on the model `ℤ₂ × ℤ₂` of `E₂`); see §3.11 |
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
| 31 | lem:pairedmass — Paired mass identity (lines 1528–1543) | Partial | **Verified** | `PairedMass.paired_mass`, `paired_count`, `paired_mass_log32`, for every odd `Q` (§3.26) |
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
| 43 | unlabeled thm near line 1971 — Paired-window carry content (lines 1971–2005) | Paper-only | **Verified** | `PairedContent.paired_window_content`, `content_one_unique`, `consecutive_copies_content`, for an explicit model of the informal hypotheses (§3.39) |
| 44 | unlabeled thm near line 2161 — Finiteness for repeated compressed windows (lines 2161–2204) | Conditional | Conditional | Evertse's S-unit theorem; ineffective |
| 45 | unlabeled thm near line 2249 — No three consecutive distinct paired copies (lines 2249–2264) | Paper-only | **Verified** | `SparseCarry.no_three_consecutive_copies_scalar`, for an explicit model of the informal hypotheses (§3.24) |
| 46 | unlabeled thm near line 2342 — Effective expanded-complexity bound (lines 2342–2394) | Conditional | Conditional | Matveev's theorem |
| 47 | unlabeled thm near line 2459 — Effective compressed recurrence bound (lines 2459–2497) | Conditional | Conditional | Matveev's theorem |
| 48 | thm:overlapcode — finite code for distinct visits (lines 2521–2534) | Partial | **Verified** | `OverlapEntropy.overlap_code`, `overlap_code_manuscript`; see §3.33 |
| 49 | thm:localperiod — local approximate periods (lines 2539–2590) | Conditional | Conditional | Subspace Theorem; ineffective |
| 50 | cor:absolutelag — linearly many mismatches and agreements at logarithmic lags (lines 2592–2602) | Conditional | Conditional | via thm:localperiod |
| 51 | thm:flipobstruction — words defeating the optimized gain (lines 2640–2650) | Paper-only | Paper-only |  |
| 52 | unlabeled thm near line 2686 — Arithmetic grammar-height bound (lines 2677–2720) | Paper-only | **Verified** | `grammar_height`, `grammar_height_log`, `grammar_height_cycle`, `grammar_height_rules` (`GrammarHeight`); the passage from a graph of rules to a term or list is prose; see §3.34 |
| 53 | unlabeled thm near line 2805 — Upper fiber exponent and grammar complexity (lines 2805–2834) | Partial | **Verified** | `upper_fiber_exponent`, `grammar_growth_of_critical_frequency`, `events_le_card` (`UpperFiber`), from `forward_budget`, `potential_bound` (`CopyBudget`); the `liminf` is stated as an eventual inequality for every `c` below the bound and the minimum by quantifying over all grammars (terms); see §3.36 |
| 54 | thm:blindtrace — compatible words for a residue trace (2870–2875) | Partial | **Verified** | `compatible_card`, `compatible_class_unique`, `sameTrace_of_class`, `compatible_card_resolve` (`GapCarry`); see §3.19 |
| 55 | thm:primepoisson — Poisson law for blind visits, with eq:resolvent (2885–2913) | Paper-only | Paper-only |  |
| 56 | thm:primesupport — few positions are supported on a small prime set (2946–2959) | Partial | Partial | finite engines Verified (`factorial_le_prod_primes`, `common_primes_factorial`, `incidences_le`, §3.23); the `o(n)` conclusion is Paper-only |
| 57 | thm:exclusive — an exclusive prime at every position of most windows (2965–2990) | Partial | Partial | finite engines Verified (`shared_dvd_windowCarry`, `windowCarry_le`, `windowCarry_congr`, `no_exclusive_above`, §3.23); both `o(n)` conclusions are Paper-only |
| 58 | cor:primerank — multiplicative rank grows (2998–3004) | Paper-only | Paper-only |  |
| 59 | thm:dominantprime — dominant primes give full rank (3006–3018) | Partial | **Verified** | `dominant_prime_theorem`, `window_dominant_of_large`, `small_windows_card_le` (§3.20) |
| 60 | thm:primelifts — every word has a lift with exclusive primes (3022–3036) | Paper-only | Paper-only |  |
| 61 | thm:denseprimelifts — sharper precision for dense words (3042–3076) | Paper-only | Paper-only |  |
| 62 | thm:cancelpack — packing of large cancellations (3094–3112) | Partial | **Verified** | `CarryCalculus.cancelpack`, `CancelBudget.cancelbudget`, `cancelpack_count_real`, `cancelpack_full`; the counting assertion with the explicit constant `(k−1)·C(k,2)`, `k = ⌈2/θ⌉`; see §3.25, §3.29 |
| 63 | cor:typicalmismatch — typical reduced denominators of subwords (3114–3124) | Paper-only | Paper-only |  |
| 64 | thm:carrymix — equidistribution of the carry at a fixed count, eq:pointmix (3130–3179) | Partial | Partial |  |
| 65 | thm:gcdlaw — joint cancellation law (3183–3211) | Paper-only | Paper-only | only the suffix-uniqueness step is in Lean (`CarryCalculus.suffix_unique`, §3.25) |
| 66 | thm:barriercuts — conditioning on a prefix profile (3227–3266) | Paper-only | Paper-only |  |
| 67 | cor:minbarrier — the minimum-cycle prefix test does not bias residues (3268–3279) | Conditional | Conditional | Baker–Wüstholz 1993, for the `D < 0` no-descent clause; the rest is an unconditional paper proof |
| 68 | unlabeled thm near line 3307 — residence in a factor-three shell, first bound (3307–3331) | Paper-only | **Verified** | `factor_three_shell_clog`, `factor_three_shell`, `narrow_shell_length` (`NarrowShell`, §3.27) |
| 69 | unlabeled thm near line 3307 — residence, second bound (3314–3345) | Conditional | Conditional | Matveev 2000; uncited |
| 70 | unlabeled thm near line 3395 — packing shell windows with few high endpoints (3388–3435) | Paper-only | Paper-only |  |
| 71 | unlabeled thm near line 3501 — two-sided shell packing (3477–3516) | Paper-only | Paper-only |  |
| 72 | unlabeled thm near line 3525 — disjoint adaptive height dispersion (3518–3556) | Paper-only | Paper-only |  |
| 73 | unlabeled cor near line 3558 — logarithmic-lag displacement (3558–3593) | Paper-only | Paper-only |  |
| 74 | unlabeled thm near line 3732 — near-mechanical denominator bound (3713–3768) | Paper-only | Partial | agreement-run step `CarryCalculus.rot_agreement_two_le`, `rot_eq_of_carry_eq`, `G_rot` (§3.25); size bound, mismatch count and final inequality are Paper-only |
| 75 | unlabeled thm near line 3824 — anchored denominator and displacement bound, finite part (3804–3862) | Paper-only | Paper-only | uses the agreement-run step `CarryCalculus.rot_agreement_two_le` (§3.25); anchors are not formalized |
| 76 | unlabeled thm near line 3824 — anchored bound, asymptotic part (3837–3875) | Conditional | Conditional | Baker–Wüstholz 1993 |
| 77 | thm:mixedvisits — return images below the entropy exponent (4036–4043; proof 4181–4189) | Conditional | Conditional | Evertse 1984, Theorem 2; ineffective |
| 78 | thm:mixedseeds — restricted seeds with prescribed residues (4050–4058; proof 4157–4179) | Conditional | Conditional | Evertse 1984, Theorem 2 |
| 79 | lem:mixedseparation — digits determine the frequency pair (4087–4107) | Conditional | Conditional | Evertse 1984, Theorem 2 |
| 80 | lem:mixedmass — total character mass at a fixed count (4127–4153) | Conditional | Conditional | Evertse 1984, Theorem 2, through `lem:mixedseparation` |
| 81 | cor:mixedlate — the abstract's bound `O(H^{α−0.000055})` (4193–4213) | Conditional | Conditional | Evertse 1984, Theorem 2 |
| 82 | cor:mixedpair — residue-pair restrictions at one lag (4215–4238) | Conditional | Conditional | Evertse 1984, Theorem 2 |
| 83 | thm:mixedlimit — joint limit for start and endpoint (4244–4270) | Conditional | Conditional | Evertse 1984, Theorem 2; Baker–Wüstholz for the no-descent clause |
| 84 | unlabeled thm near line 4285 — edit and cut capacity (4285–4300) | Paper-only | Partial | `FactorCharge.edit_capacity`: the displayed inequality with the language as a parameter (§3.28); the count `P_l(e)` and the asymptotic sentence are Paper-only |
| 85 | unlabeled cor near line 4312 — relative extremal minimum under edits (4312–4326) | Conditional | Conditional | Lagarias 2009, Lemma 2.2 |
| 86 | thm:shelljoint — quantitative joint law of phase and residue (4347–4462) | Conditional | Conditional | Lagarias 2009, Lemma 2.2 |
| 87 | cor:mixedatoms — atoms modulo `2^a3^b` (4464–4495) | Conditional | Conditional | through `thm:shelljoint` |
| 88 | thm:sharp_trace — upper bounds (4569–4650) | Conditional | Conditional | Subspace Theorem, Evertse 1984, Theorem 4 |
| 89 | thm:sharp_trace — lower-bound construction (4652–4665) | Paper-only | Paper-only |  |
| 90 | thm:neighbors — two adjacent windows with equal marginals (4708–4747) | Paper-only | Paper-only |  |
| 91 | thm:two_branch — few branching residues on short closed walks (4755–4825) | Paper-only | Partial | both tests of the proof (`CarryCalculus.shared_suffix_bound_loops`, `joining_path_test`, §3.25); the graph case analysis and the tensor-rank assertion are Paper-only |
| 92 | thm:interlace — labelled counts determine the word up to rotation (4837–4890) | Paper-only | Paper-only | only the three-word carry formula is in Lean (`CarryCalculus.carry_append_three`, §3.25) |

Environment-level totals: at the audit baseline Verified 3, Partial 23, Paper-only 31,
Conditional 35 (92 rows); at `9c8eeea` Verified 27, Partial 10, Paper-only 20, Conditional 35;
at `f75c75d` Verified 28, Partial 9, Paper-only 20, Conditional 35.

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

Used only by the exploratory note [`Two-consecutive-copies.md`](Two-consecutive-copies.md) (§3.40), not by
the manuscript: Ridout's theorem (D. Ridout, 1958, the p-adic generalization of the
Thue–Siegel–Roth theorem; ineffective), in the form with `max(|p|, |q|)^{−2−ε}` and the factors
`|p|_ℓ |q|_ℓ` over a finite set of primes. The form was written from memory and has **not** been
compared with a source.
[`One-circuit-case.md`](One-circuit-case.md) §5 (§3.41) recalls, as an assessment only, Mahler's
theorem on the fractional parts of `(3/2)^n` (1957), effective lower bounds for the distance
from `(3/2)^n` to the nearest integer obtained by Padé approximation, and the abc conjecture;
no result of the note depends on them. An attempt on 18 December to compare these statements
and Ridout's theorem with sources failed: the sites tried are outside the network
available to this work. A search summary agreed with the bibliographic reference of Ridout's
paper (Mathematika 5 (1958), 40–48) and gave no statement that could be quoted.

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
| 873 | The sieve "rejected all 1,512,049 candidates" only if the "necessary cycle frequency inequalities" include positivity `2^k > 3^{k−t}`: two candidates, `(r, a) = (5, 1)` and `(1967, 185)`, have integral complements (the known negative cycles through −10 and −136). Recomputed: both satisfy `8t < 3k` (`(k, t) = (3, 1)` and `(11, 4)`) and fail only `2^k > 3^{k−t}`. | yes |
| 972 | For the 837799 example the displayed comparison `2^{2N} > x_0² 3^{2S}(S+1)` does not hold (`N = 320`, `S = 192`: false); the stated conclusion follows from the direct budget instead (`2s − N = 66 > 65`). Recomputed: 320 distinct states, 193 odd, width below `2^31`. | yes |
| 339 | In `cor:criticalscarcity`, "any nonperiodic positive integer orbit" must mean an orbit with no repeated state. For a start that is not a periodic point but enters a cycle (for example `x = 4`, entering `1 → 2`), the surplus `s_i log₂3 − i` tends to `−∞` and the low-surplus indices have density one. Recomputed for `x = 4` and `β = 0, 0.5, 0.88`: every index up to 2000 is low-surplus. The Lean theorem uses the correct reading. | yes |
| 1981 | "If the underlying orbit is nonperiodic or the states are distinct in a primitive cycle, `λ ≠ 1`": as at line 339, "nonperiodic" must mean "no repeated state". An orbit that is eventually periodic but not purely periodic can contain two consecutive copies starting at the same state, with `λ = 1`. Reported by the audit of `Projective-window-rigidity.md` (§10.6); the coordinator re-read lines 1980–1981. | yes |
| 490 | "requires `m < 2343·2^60`" is not derived from the displayed constant 0.1243 (which gives about `2234·2^60`); it is a different row of `research/Shared-lifts.md`. Reported independently by the manuscript audit and by the note audit (`audit/notes-cited-1.md`). Recomputed for the pair `(n, s) = (114208327604, 72057431991)`: `2^71 λ/n = 0.11393…` and `0.1243·n/λ = 2234.33·2^60`; the value 2343 is the line "first fraction requires m < 2343 * 2^60" of `experiments/shared_lifts_results.txt`, the note's actual-minimum row. Not an error; the sentence joins two different rows. | yes |
| 927, 940 | Line 927 says the inequality `(n+1)m ≤ nt + |P_n|` "is now kernel-verified in `SuccessorCapacity.lean`"; line 940 says "a candidate Lean module formalizes this abstract inequality". The module is in the build (`successor_region_capacity`), so "candidate" is stale. | yes |
| 1018 | Rhin's bound is quoted for the one-cluster exclusion without the caveat, given only at the end of the next paragraph, that Simons–de Weger's Lemma 12 uses a verified minimum (the caveat is the last sentence of the paragraph ending at line 1036). | yes |
| 84–90 | Proof of `thm:triangle`: "an odd power of 3" should read "a power of 3 (an odd integer)". | yes |
| 211–235 | `thm:order` does not state that `q` is odd, and it and `eq:local` use `lem:cert` for points of `E₂`, while `lem:cert` is stated for `x, y ∈ E` only (the proof transfers). | yes |
| 863 | The `m ≥ 32` argument for `r ≥ 5` is redundant: `r` divides `2^k − 3^{k−s}` with `1 ≤ k − s`, so `gcd(r, 6) = 1`, and `r ≠ 1` already gives `r ≥ 5`. | yes |
| 1038 | A factor `log 3` is dropped silently between the displayed inequality and `s/(6C) < 14 log(2s) + log(71/5)`. Harmless: `log 3 > 1`, so the left side only decreases. Recomputed: `s₀/(6C) = 388.4 > 385.2 ≥ 14·39·0.7 + 3`. | yes |
| 1149 | The unlabeled theorem depends on Rhin's bound through `eq:nodegap` (the lower bound `(2s)^{−14} < Λ` at line 1084) without saying so; the subsection introduction at 1119 names only Evertse's inequality. | yes |
| 2457 | The proviso `S ≥ 6` is unnecessary (`S_i ≥ 2` suffices). Auditor's remark; not re-derived by the coordinator. | no |
| various | `α` denotes three different constants: the entropy `H₂(log₃ 2)` (589, 1384, 1503, 4031), `log₃ 4` (1025), and the growth exponent `limsup log₂(x_i)/i` in the upper-fiber theorem (2809). | yes |
| 3336–3353 and elsewhere | Matveev's theorem, "Rhin's estimate" and Bondareva–Luchin–Salikhov (2018) are named inline (for example 1016, 2300, 2321) and have no bibliography entry; the bibliography has 20 entries and none of the three. | yes |
| 3454 | `N ≥ 2^36` is used "from the preceding subsection", which states only a period greater than `2^20` (line 3358). It does follow from the same external inputs as quoted at line 1038: `N > s ≥ 137500000000 > 2^37`. Presentation only. | yes |
| abstract | The abstract's `O(H^{α−0.000055})` sentence (line 25) omits that the constant is ineffective; the body says so at line 4060. | yes |
| 905 | "The coset counting and full ranked product argument are paper proofs, not kernel-verified theorems": stale on this branch since `163e5b6`. The coset counting, the ranked product bound and both displayed period inequalities are in `CompanionDivisor.lean` (§3.31). The construction of the companion from the complementary word and the `liminf` statements are still paper arguments. | yes |
| 913, 921 | "This is a paper proof plus a fixed finite arithmetic check", "not a kernel-verified theorem": still accurate for the block-product certificates and every numerical bound; the counting lemma and the rank inequalities (for `d = 1`) are now in `SuccessorFlow.lean` (§3.32). | yes |
| 2749 | "The theorem is not kernel-verified": stale on this branch since `0871a65`. The grammar-height theorem and the divisibility argument before it are in `GrammarHeight.lean` (§3.34), and the factor bound with the lower bound for `W_k` in `FactorCount.lean` since `9c8eeea` (§3.37). The lifting argument and the experiment counts of the same paragraph are still a paper argument and an unreplayed computation. | yes |
| 2212, 2293–2294, 2859–2860 | "paper proofs, not newly kernel-verified": accurate when written, stale on this branch. The sparse carry identity, the ternary tree and the no-three-copies theorem are in `SparseCarry.lean` since `20ca0b7` (§3.24), and copy identity (1) of the last passage was already `ResonantClosure.prefix_gap` in `PrefixGap.lean`. Since `93103df` and `9c8eeea` the copy budgets, the strengthened bound, the upper-fiber theorem and the local bound of 2752–2852 are Lean theorems (§3.35–§3.37). The packing bound of 2269–2278 is a Lean theorem since `f75c75d` (§3.39). | yes |

The manuscript's own sentences about what Lean proves (lines 907, 927, 940, 974, 1373, 1446,
1499, 1631, 1792, 1900, 2117, 2212, 2293, 2407, 2512, 2655, 2749, 2860, 3038, 3221, 4272, 4327,
4899–4904) were checked against the source by the auditors and found accurate **for the
baseline `db7fecd`**. The modules added on this branch make several of the "not kernel-verified"
sentences stale (2212, 2293, 2749, 2860 above; 3038, 3221 and 4899–4904 for the parts listed in
§3.20, §3.23 and §3.25). The manuscript has not been edited.

## 8. Differences between manuscript generality and Lean generality

These are places where a Lean theorem exists but is weaker than the surrounding manuscript claim.
They are the main risk of reading a module name as "the theorem is formalized".

- `Q = 1` only (but the paired mass identity and the carry formula of `PairedWindows` now have
  general-`Q` versions in `PairedMass`, §3.26): `ThreeWindows`, `WindowCertificate`, `AgreementBudget`, `PairedWindows`, `Shear`,
  `PrefixGap` (the manuscript theorems are for any fixed odd `Q > 0`). General odd `q` is handled
  only in `Overlap`, `Sparsity`, `Contraction`, `Rational`, `Period`, `Symbolic`.
- Hypotheses carrying the hard part: `CompanionBound`, `TotientBound` take the cycle product
  estimate `hprod` and the external period bound as hypotheses (the product estimate is discharged for
  actual cycles in `CompanionRank`, §3.14, and `CompanionDivisor`, §3.31; the external period bound is a
  hypothesis everywhere); `CarryFrequency`, `MixedDigits`
  take the digit recurrences as hypotheses; `Valley.bracket` is abstract and never instantiated.
- Weaker forms: `TraceRecovery.fiber_card` is an upper bound for `Q = 1`, and `PrimeCuts.affine`
  lacks the multiplier and the lower bound of `eq:gapcarry` (the full statements are now in
  `GapCarry`, §3.19); `Overlap.overlap_bound`, `Shear.affinity` are integer-weight forms of entropy
  statements (for the first, the entropy statement itself is now `OverlapEntropy.overlap_code`, §3.33); `HeightOperator` is a finite analogue at `p = 3/2`; `ResidueOperator.exact_contrast`
  is the scalar identity only; `Contraction.line_uniform` is not `thm:precision`.
- Modules with no theorem environment in the manuscript (research-note material): `RuleQueries`,
  `OrbitFingerprint`, `MergedEndpoint`, `EvenCharge`, `DropSum`, `DualSum`, `QuarterShift`,
  `OrderedSums`, `InverseLift`, `TraceRatio`, `PrefixGap`.
- `E₂` is modeled as `ℤ_[2] × ℤ_[2]` with the max-norm distance (§3.15); the four-symbol coding
  `Q` is a bijection and an isometry there. The ring `ℤ₂[ω]` itself is not constructed.
- The fibers `X_w` and their Hausdorff dimension exist since `1b428c5` (§3.21), but the
  equidistributed measure on a fiber and the mass distribution principle do not.
- `GrammarHeight` (§3.34) proves the grammar-height bound for grammars given as terms (rules =
  distinct subterms) or as lists of rules with back-references; that every acyclic graph of
  rules has such a presentation with the same number of reachable rules is not a Lean statement.
- `CopyBudget` (§3.35) proves that a grammar word factors into `a` literals and at most
  `E − a` copies; the manuscript's "exactly `E` events" is not a Lean statement.
  `UpperFiber` (§3.36) states the `liminf` inequality as an eventual inequality for every
  constant below the bound, and the minimum grammar size by quantifying over all grammars.
  `FactorCount` (§3.37) has the `Ω(n / log n)` and `log₂ n − O(1)` sentences only as finite
  inequalities.
- `SuccessorFlow` (§3.32) treats only `d = 1`; `EntropyTail` (§3.38) proves `eq:entropycount` with an explicit,
  unoptimized constant and for every `Q ≥ |q|`; `CompanionDivisor` (§3.31) states the `liminf` sentences only as finite inequalities.
- Not constructed anywhere: `ℤ[ω]` as a ring, `𝔽₄`, Haar measure statements, any Fourier or
  probabilistic argument, any Diophantine approximation input.

## 9. Open formalization queue, by leverage

Elementary statements (no analytic or external input) that would promote manuscript claims.
Items 1–15 are done to the extent stated under each item; item 16 is not started; the "still open" and "not started" parts are the queue.

1. `thm:periodlock` in least-period form, "no new integral points under repetition",
   `thm:order` (block returns `q ∣ B^e − A^e`, order formula), the example `−(3+2ω)/5`.
   **Done** at `c29b392` (§3.10).
2. Strict sign invariance of `a`, `b`, `a − b` and the six disjoint Weyl-conjugate orbits of an
   off-axis point (manuscript 203). **Done** at `3d6b0ad` (§3.12).
3. Residue form of `lem:cert`, distinct subset sums modulo `2^k`, `thm:lifts`, the `n = 27`
   computation. **Done** at `3d6b0ad` (§3.3, §3.12).
4. `thm:s4` in a form that does not need `E₂` (rational realizability of relabeled codes).
   **Done** at `1be9e6a` (§3.11); the `E₂` statement itself needs item 13.
5. `thm:precision` (signed ranking product, `B_q(n)`, the constant 60). **Done** at `6d87537` (§3.8).
6. Cycle multiplier identity for a periodic `scalarOrbit q` word, with the residue-class ranking
   lemma and the binomial product bound. **Done** at `46c0114` for `eq:companionrank` and
   `eq:companionperiod` (§3.14); **done** at `163e5b6` for the divisor and coset refinements
   (§3.31) and for the successor-flow and collision rank inequalities with `d = 1` (§3.32).
   Still open: the coset versions (`d > 1`) of the flow inequalities, the exact successor-chain
   capacity (917–919), the block-product certificates and their numerical consequences
   (909–940), the `liminf` statements as limits, and the construction of the companion cycle
   from the complementary word.
7. Two-sided parity coding for general odd `q`. **Done** at `46c0114`, with the
   finite-certification variant of `thm:product` (§3.14). Still open: general-`Q` versions of the
   `PairedWindows` lemmas, which can now use `scalar_parity_prefix_iff`.
8. Word-level carry calculus for `ResonantClosure.C` (concatenation, parity, bounds, rotation
   identity, gcd invariance): **done** at `2294da4` (§3.25), with the first display of
   `thm:cancelpack`, both tests of `thm:two_branch` and the mechanical-word obstruction;
   `eq:cancelbudget` and the counting assertion of `thm:cancelpack`: **done** at `034d32c`
   (§3.29). Still open: the graph case analysis of `thm:two_branch`; `thm:interlace`; the
   reduction of balanced words to mechanical words; the size bounds and mismatch counts of the
   near-mechanical and anchored denominator theorems.
9. Exact gap carry `2^d z_j = 3^s z_i + Q·C_ij` with `2^d − 1 ≤ C_ij ≤ 3^d − 2^d`, and the exact
   blind-trace count (`thm:blindtrace` with equality for every odd `Q`). **Done** at `0b98c66`
   (§3.19). `thm:dominantprime` (row 59): **done** at `eca3cec` (§3.20). The finite parts of
   `thm:primesupport` and `thm:exclusive`: **done** at `713edca` (§3.23). Still open: their
   asymptotic conclusions, which need an explicit spacing count, a Chebyshev-type bound for the
   number of primes up to `B`, and the comparison `L 2^{L−1} exp(O(L³/log L)) = o(n)`.
10. Sparse carry identity and its 3-adic valuation (Section 15), the ternary carry tree and the
    unconditional no-three-copies theorem: **done** at `20ca0b7` (§3.24). The full
    paired-window carry-content theorem and the packing bound for realizations of one record:
    **done** at `f75c75d` (§3.39). Still open: the exact-clocks table (1955–1969) and the
    minimal cyclic period of the record of a primitive cycle (2007–2009).
11. `ShiftBound` for finite sets of periodic points (`thm:sparse` for cycles): **done** at
    `91b9f87` (§3.13). `thm:growthdistortion`, `cor:criticalscarcity` and the limit statement
    of `cor:uniform`: **done** at `7afc4c7` (§3.16–§3.18).
12. `P(z) = 2 Re(z³)` in coordinates via `toEis` (manuscript 121–125); kernel-checked versions of
    `tab:counts` and the worked examples. **Done** at `6d87537`, and the cells `(8,5)` and
    `(11,7)` of `tab:counts` at `d04abfc` with a verified fast counter (§3.22).
13. Statements that need new foundations. `E₂` with its metric and the coding `Q`: **done** at
    `7ed173e` (§3.15), with `thm:s4` on `E₂` (§3.11). The fibers `X_w` and `thm:fiberdim`
    (Hausdorff dimension `d_w`): **done** at `1b428c5` (§3.21). Still open, and needed by no
    theorem statement: the equidistributed measure on a fiber and Hausdorff-measure statements
    at the critical exponent.
14. Entropy forms. `thm:overlapcode` with base-two entropy: **done** at `163e5b6` (§3.33). The
    recurrence behind `eq:entropycount`: **done** at `034d32c` (§3.30). The binomial tail
    estimate `∑_{s>⌊ρ(j−2)⌋} C(j,s) ≤ A·2^{αj}/√j` and `eq:entropycount` itself: **done** at
    `a2ea350` (§3.38). Still open: `eq:bridge` (it needs the bound `O((b+1)/√l)` for a biased
    walk staying above `−b`, by optional stopping, and a mode bound for the middle block) and
    the summability corollary (row 15), which rests on `eq:bridge`.
15. The section "Arithmetic height and reusable parity grammars" (2657–2862). The
    periodic-shadow divisibility argument and the grammar-height bound (row 52): **done** at
    `935b94f` (§3.34). The copy identity, both copy budgets, the strengthened bound
    `n ≤ (h/r)[(1+r)^{g−a+1} − 1]` and the upper-fiber theorem (row 53): **done** at `93103df`
    (§3.35, §3.36). The factor bound `(g − a)(m − 1)`, the lower bound for `W_k` and the local
    bound: **done** at `9c8eeea` (§3.37). Still open in that section: the realization of `W_k`
    on integer lifts (2737–2745), the identity `limsup s_i log₂3/i = 1 + α` (2830), the
    doubled-word sentence for a primitive cycle (2847–2849), the exact event count `= E`, and
    the passage from an acyclic graph of rules to a term as a Lean statement.
16. Not started: the shell packing theorem (row 70, 3388–3435); the language count `P_l(e)` of
    row 84; the size bounds of the near-mechanical theorem (row 74).

Statements that depend on the external theorems of §6 can at best be formalized conditionally,
with the external inequality as an explicit, named hypothesis. That has not been started, and
such a theorem must be reported as Conditional, never as Verified.

## 10. What has not been audited

- The research notes in `research/` other than this file, the audit files and the status logs:
  385 notes, about 80,000 lines. [`audit/notes-registry.md`](audit/notes-registry.md) lists all
  of them with size, date, the manuscript lines that cite them and the Lean modules that mention
  them; it is a map, not an audit. 53 notes (5,429 lines) are cited by the manuscript; the four
  manuscript audits name only 12 of them. Independent audits of those 53 were started on
  18 December (`audit/notes-cited-*.md`). All three batches are recorded below (§10.1–§10.3). The other 332 notes (about 74,700 lines; the largest families are `Drop-*`,
  `Cycle-*`, `Index-*`, `Prime-*`) are exploratory material of 15–16 December. They have had a
  **triage** (one first reading each, §10.4), which is not an audit: treat every one of them as
  unaudited. `FORMALIZATION.md` already marks many notes "U — not independently audited".
- The JavaScript experiments and the C++ enumerator listed in §6.
- The external references.
- The earlier speculative research commits that were already on this branch before `main` was
  merged into it (nine commits, head `ccbcec9`); they are preserved in history and were not
  reviewed in this cycle.

### 10.1 Audit of the notes cited by manuscript lines 471–1214 (batch 1)

[`audit/notes-cited-1.md`](audit/notes-cited-1.md), by an independent subagent: 19 notes read in
full with the manuscript passages that cite them; 121 numbered claims. Status counts as reported:
Verified 9, Partial 13, Paper-only 42, Conditional 37, Heuristic 20, **Gap 0, False 0**. In that
file "Verified" means a matching Lean statement was read in the source; the build and audit of
those modules are the ones of §1.

- No incorrect step or false statement was found in the 19 notes. The differences between the
  notes and the manuscript are editorial; they are in §7 (lines 490, 927/940, 931/940, 1018).
- Lean covers only abstract or elementary pieces of these notes (`SuccessorCapacity`,
  `FiniteHeight`, `EvenCharge`, `PrefixGap`, `QuarterShift`, `EndpointDefect`, `InverseLift`,
  `Valley`, `ValleyTrace`). No numerical certificate, table, Collatz-specific counting bound or
  companion-denominator bound above 245 billion is formalized.
- The 37 Conditional claims rest on external results that nobody here has checked against their
  sources (Bařina's verification below `2^71`; Hercher, Corollary 29; Rhin's bound through
  Simons–de Weger, Lemma 12; Rozier–Terracol, Corollary 5.4; Applegate–Lagarias, Table 3), on
  exact computations that are not kernel-checked, or on notes outside the batch.
- Computations: 20 repository scripts were re-run by the auditor with byte-identical output;
  the block-product certificates, the cluster enumerations and the tables of
  `Sparse-expansion-defects.md` and `Repeated-expansion-blocks.md` were reproduced with
  independent exact scripts. Three C++ programs (`endpoint_excursions.cpp`, `defect_primes.cpp`,
  `inverse_cover.cpp`) were **not** re-run, and two Python computations (`shared_lifts.py`,
  `companion_multistep.py`) were re-run but not re-implemented. All of this is evidence, not
  proof. The coordinator checked the editorial findings at lines 927, 931 and 940 against the
  manuscript and did not re-check the rest of this batch.
- Every result in the batch is a necessary condition, a restricted-class exclusion or a
  limitation statement. None claims or supports a proof of the Collatz conjecture.

### 10.2 Audit of the notes cited by manuscript lines 3383–4834 (batch 3)

[`audit/notes-cited-3.md`](audit/notes-cited-3.md), by an independent subagent: 17 notes read in
full with the manuscript passages that cite them; 118 numbered claims. Status counts as reported:
Paper-only 62, Verified 26, Conditional 23, Partial 7, **Gap 0, False 0**. Of the 26 "Verified",
only 5 are matched by a Lean statement (`TraceRecovery.fiber_card`, `ShellCrossing.common_gap`,
`TraceRecovery.first_conflict`, and the alternating and two-bit swap congruences of
`Transition.lean`); 20 are finite computations that the auditor reproduced, which establish
nothing beyond the tested range, and 1 is an identity checked by hand. In the classes of §2
those 21 are Paper-only or evidence, not Verified.

- No incorrect statement or missing proof step was found. No mathematical disagreement between
  the notes and the manuscript.
- `Mechanical-factor-budgets.md` (line 47) calls its linear lower bound (4) "unconditional"; it
  uses the published irrationality measure of `log_3 2` (Lagarias 2009, Lemma 2.2, from Rhin),
  so in the classes of §2 it is Conditional. Manuscript line 3946 states the dependence.
  Checked by the coordinator.
- The constant `0.9645` of `Weighted-shell-excursions.md` rests on Theorem 1 of
  Bondareva–Luchin–Salikhov (2018), which the auditor could not open; the exact inequality used
  was not compared with the source. The note's fallback through Lagarias 2009 gives `0.9908`.
- The tensor-functional statements of `Arithmetic-tensor-observations.md`,
  `Tensor-normal-form.md` and `Coarse-CRT.md` quote an external preprint of 11 December 2026
  that was not read; the notes say themselves that it is not independently established.
- The Subspace Theorem (Evertse 1984, ineffective) carries 5 of the 7 claims of
  `Sharp-trace-exponent.md` and both theorems of `Sparse-sampled-traces.md`.
- The largest unconditional results of the batch (two-sided shell packing, phase–reciprocal
  budget, open mechanical packing, edit budgets, the branching theorem of `Resonant-flow.md`)
  have no Lean counterpart. The auditor's test of the branching theorem on 721,001 closed walks
  never exercised its `b = 2` case.
- Dependencies on notes outside the batch were not audited (`Trace-injectivity.md`,
  `Agreement-budget.md`, `Multi-conflict.md`, `Geometric-crossing-codes.md`, `Prime-cuts.md`,
  `Shell-residue-law.md`).

### 10.3 Audit of the notes cited by manuscript lines 1275–2859 (batch 2)

[`audit/notes-cited-2.md`](audit/notes-cited-2.md), by an independent subagent: 17 notes read in
full with the manuscript passages that cite them; 167 numbered claims. Status counts as reported:
Paper-only 71, Conditional 69, Partial 14, Verified 9, Heuristic 4 (questions the notes state as
open), **Gap 0, False 0**. Every proof written out in the notes was re-derived by the auditor,
including constants and exponents. This is a careful reading, not a machine check.

- The 9 "Verified" are matched by Lean statements: `Residue.incompatible`;
  `ThreeWindows.unique_orbit_64`, `witness_64`, `carry_floor`; `AgreementBudget.same_carry`,
  `scaled_carry`; `ResonantClosure.prefix_gap`, `prefix_interval`; and four claims of
  `Ternary-carry-trees.md` that rest on `SparseCarry.lean`. The auditor read that file before it
  was in the build; it passed the build and audit at `20ca0b7` (§3.24), which discharges the
  auditor's caveat. The coordinator checked `prefix_gap` and `prefix_interval` against the note.
- Of the 69 Conditional claims, 38 rest on a named external theorem: Schlickewei's p-adic
  Subspace Theorem 13 (ineffective), Evertse 1984 Theorem 2 10 (ineffective), Matveev 2000 as
  quoted in INTEGERS 18 A84 9 (effective), Lagarias 2009 Lemma 2.2(i) 5, Barina's verification
  with Rhin and Simons–de Weger 1. The other 31 rest on computations that are not
  kernel-checked; the auditor re-ran every script that runs in under two minutes and found the
  outputs byte-identical to the committed result files.
- No mathematical disagreement between the notes and the manuscript. Observations: the
  manuscript table shows 165 at `(d, M) = (40, 6)` where the raw value in
  `Reduced-shift-anchors.md` is 142 (the note takes the maximum with 165); the manuscript says a
  cofactor is "at least five" where `Pooled-anchor-packing.md` proves `≡ 5 mod 6`.
- Not done by the auditor: the wording of the external theorems was not compared with the
  sources (hosts not reachable from this environment); four C++ programs were not compiled (two
  of their results were reproduced independently in Python, those of `check_visit_box.cpp` and
  `check_return_depth.cpp` were not); dependencies on five notes outside the batch were taken
  from the manuscript text (`Projective-window-rigidity.md`, `Grammar-height.md`,
  `Critical-growth-distortion.md`, `Sparse-expansion-defects.md`,
  `Heterogeneous-motif-position-bounds.md`); some `o(J)` estimates of Theorem 14.5 of
  `Agreement-budget.md` were not re-derived.

Totals for the 53 cited notes (three batches): 406 claims; Gap 0, False 0.

### 10.4 Triage of the 332 notes that the manuscript does not cite

Files [`audit/notes-uncited-1.md`](audit/notes-uncited-1.md) … `-9.md`, one independent reader
per file. A triage is one careful first reading per note: what the note claims, what it depends
on, whether Lean or the manuscript has the same material, a class, and a priority for a real
audit, with cheap numerical tests of anything that looked wrong. **It is not a proof audit**, and
no note is promoted by it.

Coverage: **all 332 notes** have exactly one entry (checked by script against the batch lists
and the registry). Batch 3 is complete with its reader's summary. The readers of batches 1, 2,
4, 5 and 6 were interrupted by a usage limit; their files are partial (56/61, 40/52, 43/46,
44/60, 58/69) and begin with a coordinator's note that lists the notes without an entry. Those
47 notes were read by three further readers, each file complete with its reader's summary:
`notes-uncited-7.md` (17 notes of batches 1 and 2), `-8.md` (3 notes of batch 4), `-9.md` (27
notes of batches 5 and 6). The Audit column of `audit/notes-registry.md` links every note to
the file that holds its entry ("audit" for the 53 cited notes, "triage" for the 332 others).

Classes of the 332 entries, as assigned by the readers (files 1–6 counted mechanically, files
7–9 from the readers' summaries):

| Class | Notes |
|---|---|
| Paper proof, not audited | 188 |
| Conditional on a named external theorem or on an unchecked computation | 86 |
| Lean-backed, wholly or for a named part | 17 |
| Superseded by a later note | 13 |
| Computation log | 12 |
| Heuristic or exploratory | 8 |
| Index or plan | 8 |

- **No mathematical error was found** in the 332 notes on this reading, and no note claims a
  proof of the Collatz conjecture or the exclusion of all cycles; most say explicitly that they
  do not. This is weak evidence: most proofs were read, not re-derived.
- Slips confirmed by the readers and recomputed by the coordinator (wording or typing; no
  consequence for a stated result): `Drop-prime-ambiguity.md` line 24 says every pair of six
  distances has gcd exactly 12, but `gcd(1655556, 912156) = 84` (true for the pair in each table
  row); `Cycle-target-position.md` lines 211–213 omit the residue 11 modulo 32, which also first
  drops at step five, so the conclusion stands; `Drop-common-landing.md` line 263 prints the
  endpoint `6,918,679,610,956,421`, the value consistent with all three rows of its table and
  with direct iteration is `6,918,679,610,956,096,421`.
- Wording reported by the readers, not re-read by the coordinator:
  `Mechanical-extremum-stability.md` line 67 calls a bound "unconditional" although it uses an
  external two-logarithm estimate; `Cycle-rational-control.md` line 32; pasted CI and tooling
  logs inside `Short-clock-order.md`, `Sparse-gap-CRT.md`, `Sparse-pair-clock.md`,
  `Totient-order-budget.md`; a link in `Drop-first-gap.md` that cites the prime number theorem
  in progressions but points to a Brun–Titchmarsh page; `Prime-tree-edges.md` uses `F` for a
  scalar map; one row of the results table of `Verification-2026-12-16.md` ("12 sign
  ambiguities") was not found verbatim in its stored log (the reader re-ran only the quick mode
  of that replay, which passed).
- **External sources that could not be checked** (hosts not reachable from this environment, no
  bibliography entry in the manuscript; existence and wording unverified): the preprint cited as
  arXiv:2610.28079, Theorem 11.1 (`Cycle-fourth-moment.md` line 29, `Cycle-generalization.md`
  line 85); arXiv:2612.15815v1, Theorem 3 (`Matula-prime-starts.md` line 29); a preprint at a
  non-arXiv address cited for an explicit logarithmic bound (`Ordered-sums.md` line 31, which
  itself says the proof "has not been independently verified"; `Pade-height-cap.md`);
  Inselmann, arXiv:2402.03276 (Theorem 3.1 as used by `Drop-factor-mergers.md`, Theorem 2.18 as
  used by `Prime-index-meetings.md`); Dusart's explicit bounds for `π(x)`, quoted at second hand by
  `Index-derivative-census.md`; the inequality `π(xy) ≥ π(x)π(y)` beyond `7.4·10⁶`, which
  `Index-derivative-family.md` says it knows only from a search summary. Every claim that uses
  one of them is Conditional on an unverified source. None of these notes is cited by the
  manuscript.
- **In-house Diophantine estimates.** Four notes prove, inside the repository and without a
  published two-logarithm theorem, effective lower bounds for `|N log 2 − s log 3|`:
  - `Signed-pade.md` and `Period-thinning.md` §5 (`λ > n^{−4.13}` for `n ≥ 2^{10^6}`, both signs;
    the reader of `Period-thinning.md` calls its §5 a sketch, and the note itself says the
    kernel and lcm estimates "should be checked"; the auditor of §10.5 followed every step
    and calls §5 compressed, not a sketch);
  - `Drop-reset-height.md` (exponent 10.95; it takes `lcm(1..d) < 3.025^d` from
    `Drop-elementary-period.md`); its reader re-derived the main steps and constants and found
    no error;
  - `Drop-elementary-period.md`: `m < s^20` for the minimum `m` of every positive integer cycle
    with `s ≥ 2` odd states, with no period cutoff and no computer-verification input, through
    `Λ > 1/(2·10^{949k/50})` (a Rhin–Beukers-type integral with
    `P = (x−2)^{7k}(x−3)^{11k}(x−4)^{4k}`), `lcm(1..d) < 3.025^d` for all `d`, and a certified
    continued fraction of `log₂ 3` for `s ≤ 2^8192`. Its reader followed every step, recomputed
    every constant and ran the repository checker: no error found, with margins of 0.06 %,
    0.003 % and 0.02 %; §5 depends on `Drop-rational-cycles.md`, which that reader did not
    read. The coordinator recomputed one input independently: the continued fraction of
    `log₂ 3` up to denominators `2^8192` has maximum partial quotient 8228, as the note uses
    (the reader counts 4,748 terms, the coordinator 4,747; a convention about the initial term).
  - `Cycle-product-band.md` §§3–4 (`m < 4115 s²` for `s ≤ 2^16384`, and `s < 2^36 ⇒ m < 2^71`)
    is of the same kind (certified continued fraction, 9,598 terms) and is an input to about
    18 other notes; its automaton-counting code was not read.

  Many other notes use these (`Escape-time.md`, `Dilated-sums.md`, `Decode-excursions.md`,
  `Rank-cyclotomic-converse.md`, `Successor-cancellation.md`, most of the `Drop-*` family).
  The reader of `Escape-time.md` remarks that the irrationality
  exponent 5.13 implied by `n^{−4.13}` is close to the best published values for `log₃ 2`, so
  these are strong claims (the coordinator has not compared with the literature). These five
  notes have since had line-by-line audits, recorded in §10.5: no gap and no false statement
  was found, and what each result depends on is listed there. The notes that use them have
  not been audited. The manuscript does not use them (it quotes Rhin's published bound
  instead).
- **Subspace-theorem arguments with varying data** (`Gaps-many.md`, `Rank-loss-spacing.md`,
  `Successor-width.md`, `Intermediate-prime-budget.md`): the readers could not confirm that
  every degenerate subspace is handled. Unconfirmed concerns, not errors.
- Other unconfirmed concerns: `Prime-index-meetings.md` appears to need a short-interval prime
  count with error `o(h/log² u)`, and its reader could not confirm that the cited result gives
  it; `Index-derivative-family.md` Proposition 2 is labelled proved but written as a sketch
  (the Bombieri–Vinogradov step is compressed); `Cycle-prime-growth.md` §2 is a sketch.
- Thin numerical margins, recomputed by the readers and true: for example
  `log C / log(1/E) = 10.9472 < 10.95` (`Drop-reset-height.md`), `(221/200)^10000 < 2^1441`
  (`Cycle-expanded-difference.md`), `log₈ 9 < 317/300` (`Heterogeneous-motif-position-bounds.md`),
  `0.086678 > 0.08651` and `0.667997 < 0.668` (`Period-thinning.md`).
- Lean-backed notes (17): `Collatz-questions.md` (`RuleQueries`), `Companion-period-bound.md`
  (`CompanionRank`), `Critical-growth-distortion.md` (`GrowthDistortion`, `CriticalScarcity`),
  `Drop-sum-decoder.md` (`DropSum`), `Dual-sum.md` (`DualSum`),
  `Entropy-height-and-arithmetic-clocks.md` (`FiberDimension`, `CriticalRational`),
  `Merged-endpoint-budget.md` (`MergedEndpoint`), `Mixed-height-frequencies.md` (`MixedDigits`),
  `Multi-conflict.md` and `Trace-injectivity.md` (`TraceRecovery`), `Orbit-fingerprint.md`
  (`OrbitFingerprint`), `Parity-mismatch-certificates.md` (`ParityCoding`),
  `Period-locking-and-Weyl-twists.md` (`PeriodOrder`, `WeylOrbits`), `Prime-cuts.md`
  (`PrimeCuts`), `Rotation-gap.md` (`RotationGap`), `Totient-companion-bound.md`
  (`TotientBound`), `Trace-period-height.md` (`TraceRatio`). In most cases Lean has an
  ingredient or one section, not the note's headline; the entries say which. The coordinator
  checked that the 40 declarations named in these entries exist in the build; the comparison of
  statements is the readers'. The entry for `Totient-companion-bound.md` predates `163e5b6`:
  the theorem of that note is now in `CompanionDivisor.lean` (§3.31). The entry for
  `Grammar-height.md` predates `0871a65`: its theorem is now in `GrammarHeight.lean` (§3.34).
- High priority for a full audit, as named by the readers (38 notes): `Block-dilations`,
  `Cycle-arc-extension`, `Cycle-expanded-difference`, `Cycle-four-band`, `Cycle-fourth-moment`,
  `Cycle-product-band`, `Cycle-spread`, `Cycle-visit-count`, `Cyclic-weights`,
  `Decode-excursions`, `Dilated-sums`, `Drop-elementary-period`, `Drop-incompatibility`,
  `Drop-landing-tree`, `Drop-overlap-avoidance`, `Drop-reset-height`, `Entropy-bridge`,
  `Escape-time`, `Exact-phase-transfer`, `Finite-band`, `First-drop-counts`, `Gaps-many`,
  `Geometric-crossing-codes`, `Grammar-height`, `Heterogeneous-motif-position-bounds`,
  `Index-derivative-family`, `Merged-endpoint-budget`, `Multi-conflict`, `Multiplicative-rank`,
  `Nine-signs`, `Ordered-sums`, `Prime-witness-count`, `Projective-window-rigidity`,
  `Ranked-valleys`, `Shared-targets`, `Signed-pade`, `Totient-companion-bound`,
  `Trace-injectivity`. Four of them carry manuscript material without being cited by file name:
  `Grammar-height` (manuscript 2657–2751), `Heterogeneous-motif-position-bounds` (1216–1246),
  `Projective-window-rigidity` (1947–2022) and `Trace-injectivity` (the sharpness construction
  in the proof of `thm:sharp_trace`); compare §10.3. Eight of the 38 now have line-by-line
  audits: `Cycle-product-band` (§§3–4), `Drop-elementary-period`, `Drop-reset-height`,
  `Signed-pade` (§10.5), `Heterogeneous-motif-position-bounds`, `Multi-conflict`,
  `Projective-window-rigidity`, `Trace-injectivity` (§10.6); so do `Period-thinning` §5 (§10.5),
  `Drop-phase-lock` and `Pade-height-cap` (§10.6), which are not on this list. The other 30
  have only their triage entry.

### 10.5 Line-by-line audits of the in-house Diophantine notes

Files [`audit/notes-diophantine-1.md`](audit/notes-diophantine-1.md), `-2.md`, `-3.md`, one
independent auditor per file. Unlike the triage of §10.4 these are proof audits: every line of
the assigned text was read, every step re-derived, every constant recomputed with the auditor's
own exact or interval arithmetic, and each claim given a status (Checked, Checked with repair,
Conditional, Gap, False, Not checked). The auditors did not see the triage entries until their
own audit was written. They could not open external papers. Their check scripts are kept in
`audit/scripts/diophantine-1/` … `-3/` (Python; some need `mpmath`); the coordinator re-ran
`diophantine-3/sb_twelve.py` (205 Stern–Brocot intervals, 163 of them meeting
`[2^36, 2^130]`, 489 type checks, as reported). Their files are reports by
independent readers, not kernel-checked statements; nothing in this section is a Lean theorem,
and none of these notes proves the Collatz conjecture or excludes all cycles.

| Note | Headline result | Verdict of the audit | Depends on |
|---|---|---|---|
| `Signed-pade.md` (all sections) | `n ln 2 − s ln 3 > n^{−4.18}` for `n > 2^4096`, `> n^{−4.13}` for `n ≥ 2^{10^6}` (`0 ≤ s < n log₃ 2`); `m < n^{5.18}/3`, resp. `n^{5.13}/3`, for a positive cycle in those ranges | proof stands; 24 entries: 18 Checked, 6 Conditional | a quoted explicit Chebyshev bound, see below |
| `Period-thinning.md` §5 | `|n ln 2 − s ln 3| > n^{−4.13}` for `n ≥ 2^{10^6}`, both signs | proof stands; 9 entries: 7 Checked, 1 Checked with repair, 1 Conditional | the same Chebyshev bound |
| `Drop-elementary-period.md` | `m < s^20` for the minimum `m` of every positive integer cycle with `s ≥ 2` odd states | proof stands with no external input; 43 entries: 41 Checked, 2 Conditional (comparisons with other notes in the introduction, not used by the proof) | nothing outside the note; §5 uses `Drop-rational-cycles.md` lines 1–210, which the auditor read |
| `Drop-reset-height.md` §1 | `|l ln 2 − j ln 3| ≥ c·j^{−σ'}` with `σ' = 10.947169 < 10.95` | proof stands; the constant is effective (`c ≈ 5.0·10^{−186}`; the note writes only `≫`) | `lcm(1..d) < 3.025^d` from `Drop-elementary-period.md` §3 (Checked there) |
| `Drop-reset-height.md` §§2–6 | consequences for reset heights | Conditional (10 Checked, 10 Conditional, 2 Not checked over the whole note) | `Drop-phase-lock.md` (not audited here); one table row on Bondareva–Luchin–Salikhov (external) |
| `Cycle-product-band.md` §3 | `|n − sρ| > 1/(8230 s)` and `m < 4115 s²` for every positive cycle with `s ≤ 2^16384` | Checked: the continued fraction of `log₂(3/2)` was recomputed (9,598 terms counting `a₀ = 0`, largest partial quotient 8228 at index 4312) | nothing outside the note |
| `Cycle-product-band.md` §4 | `s < 2^36 ⇒ m < 2^71` for every positive cycle | Checked with repair (below); twelve-phase constant 0.753180 `< 0.76`, Stern–Brocot covering of 205 intervals complete | nothing outside the note; the automaton word counts of the note were out of scope |

Totals over the three files: **no Gap and no False**. Two repairs, both true statements with an
omitted step:

- `Cycle-product-band.md` lines 178–184: the step `11(1/576 + 1/(2m)) < 1/48` needs `m ≥ 3169`,
  which the note does not state. Repair: for `m ≤ 3168` the conclusion `m < 2^71` is trivial.
  The coordinator read the lines and recomputed: `1/48 − 11/576 = 1/576`, and
  `11/(2m) < 1/576` holds for `m = 3169` and fails for `m = 3168`.
- `Period-thinning.md` lines 93–96: the constants 11 and 20 in `I < n·exp(11 − 2.832k)` and
  `T·A₁ < exp(20 + 11.6958k)` are stated without derivation; the auditor derives them (true
  values 10.626 and 19.391).

**The one external input.** `Signed-pade.md` §4 (and with it `Period-thinning.md` §5) quotes an
explicit bound for the Chebyshev function, `ψ(d) < 1.0101 d` for `d ≥ 10^4` and
`ψ(d) < 1.00135 d` for `d ≥ 488000`, from Broadbent, Kadiri, Lumley, Ng and Wilk
(arXiv:2002.11068, cited as "Corollary 15.1, (A.30)") and computes `lcm(1..d)` exactly for
`2000 ≤ d < 10^4`. The paper could not be opened from this environment (the host is not
reachable), so the corollary number and its constants are **unverified**, and both results are
Conditional on it. Finite evidence, which is not a proof for all `d`: the auditor's sieve to
`10^8` and the coordinator's independent sieve to `2·10^6` find `ψ(d)/d ≤ 1.000716` for
`488000 ≤ d` in range (maximum at `d = 617819`) and `≤ 1.0098986` for `2000 ≤ d` (at
`d = 2861`). By contrast `lcm(1..d) < 3.025^d` for all `d`, used by `Drop-elementary-period.md`
and `Drop-reset-height.md`, is proved inside `Drop-elementary-period.md` §3 by Chebyshev's
argument with a sieve to `10^6`, and that proof was Checked (the coordinator's sieve gives the
maximum `ψ(d)/d = 1.0388206` at `d = 113`, against `ln 3.025 = 1.106911`).

Thin margins reported by the auditors, each decided in exact or interval arithmetic:
`0.00397447568 < 0.00397448` (kernel maximum, relative margin `1.1·10^{−6}`);
`4.12999155 < 4.13`; `0.94/√488000 = 0.0013456 < 0.00135`; `146^219·6^20 < 10^490` (the
exponent 10.95; recomputed by the coordinator in integers); margins of 0.0026 %, 0.06 % and
0.017 % in `Drop-elementary-period.md`.

Differences from the triage of §10.4: `Period-thinning.md` §5 is a complete proof, not a
sketch; `Cycle-product-band.md` §§3–4 hold for every positive cycle, not only in the setting of
the note's later sections; the condition `m ≥ 3169` was not noticed by the triage.

Not checked by these audits: the Chebyshev corollary against its source; the comparison with
the published irrationality measures of `log₃ 2` (the auditors' recollection of the literature
only); `Pade-height-cap.md` and `Drop-phase-lock.md` (audited later, §10.6); the appendix of `Drop-rational-cycles.md`;
the integrality step of `Drop-elementary-period.md` by machine for general `k` (hand proof
followed; machine check for `k = 1, 3, 5, 7`); the automaton counting of `Cycle-product-band.md`;
and every note that uses these results (at least `Dilated-sums.md`, `Dilated-triples.md`,
`Nine-signs.md`, `Escape-time.md`, `Open-stretches.md`, and eleven notes that use
`Drop-elementary-period.md`). A consumer inherits the condition of the result it uses and is
itself unaudited.

### 10.6 Line-by-line audits of six further notes

Files [`audit/notes-audit-4.md`](audit/notes-audit-4.md), `-5.md`, `-6.md`, one independent
auditor per file, two notes each, by the method of §10.5 (every line read, every step
re-derived, every constant recomputed with the auditor's own exact or interval arithmetic). The
notes were chosen from the high-priority list of §10.4: the two that carry manuscript material
without being cited by file name and have no earlier audit, the two behind `TraceRecovery.lean`,
and the two that §10.5 left open. The auditors' scripts are in `audit/scripts/notes-audit-4/` …
`-6/`. These are reports by independent readers, not kernel-checked statements; nothing in
this section is a Lean theorem, and none of these notes proves the Collatz conjecture or
excludes all cycles.

| Note | Headline result | Verdict of the audit | Depends on |
|---|---|---|---|
| `Heterogeneous-motif-position-bounds.md` §1 (manuscript 1216–1246) | whole-motif clock: `Q log 2 ≤ q·H(x)`, `H(z) ≤ h·H(x)` with `(q, h) = (5, 4)` for `t ≥ 2` repetitions, `(15/7, 16/7)` for `t ≥ 3`, `(5/4, 7/4)` for `t ≥ 8` | proof stands (Checked) | nothing outside the note |
| the same note, §§2–3 | `s < K_pos·H_*` for a hypothetical positive cycle with single even runs; table of minimum `b` (36 entries) | proof stands; all 36 entries reproduced by an independent exact dynamic program; **Conditional**. Whole note: 20 Checked, 4 Conditional, 2 Not checked | `y_min ≥ 15` and the determinant bracket, i.e. the published verification below `2^71` and Rhin's bound as quoted by Simons–de Weger (§6); `Ranked-valleys.md` for one remark |
| `Projective-window-rigidity.md` (manuscript 1947–2022) | arithmetic clocks at fully flanked interfaces; common scale `λ = h/k` with `h, k` prime to six, `k ∣` content of the first window, `h ∣` content of the second, `h, k ≥ 5` if `λ ≠ 1`; `k^{L−1} ∣ g_0`, `h^{L−1} ∣ g_{L−1}` for `L` consecutive copies; the collision `C_3C_2 / C_2C_3` | proof stands; 18 Checked, 1 Checked with repair, 1 Conditional | nothing outside the note |
| `Trace-injectivity.md` | at most `(J+3)H/m` starts in nonsingleton trace fibers; one mismatch forces `m = O(H^{1/(1+p)})`, two or more `m = O(H^{1/(1+p²)})`, `p = log₃ 2`; bounded-window inequalities; sharpness of `1/(1+p)` on a subsequence of heights | proof stands; 32 Checked, 1 Conditional | the Conditional entry is the remark at line 114, which points to `Sharp-trace-exponent.md` (audited claim by claim in §10.2, not line by line) |
| `Multi-conflict.md` §§1–2 | first-conflict lemma, fiber injection, forced disagreements, the effective two-path test `m^{2+c} < 4H^{1+c}` | proof stands (Checked) | nothing outside the note |
| the same note, §§3–4 | `m^{g+1} ≪ H^{1+ε}2^{cT}`; two-path thresholds `α_g → c/(1+c) ≈ 0.2696`; the shell version | **Conditional**; every step other than the external one is checked. Whole note: 15 Checked, 9 Conditional, 3 Not checked | Evertse, Compositio Math. 53 (1984), Theorem 2, in the form the note calls (5); the paper could not be opened, so the form is unverified (§6) |
| `Drop-phase-lock.md` | the phase law `y = 2⌊λu/2⌋ + 3` at every cut of a whole line (`⌊λu⌋ + 3` on wholly standard lines); closure tests (5), (6) necessary and sufficient; the reversal clock; the `2,2,1` crossing with thresholds 1.1202 and 1.1213 and return gaps 26, 148, 122 and 26, 174, 148 | proof stands for words with the stated slope conditions; 33 Checked, 3 Checked with repair, 6 Conditional, 1 Not checked. The application to a hypothetical cycle is **Conditional** | the note's own tree hypothesis (`Drop-overlap-avoidance.md`, not read); `m > 4096`, `δ < 11/m` from `Drop-spine-crt.md` §2 and `zB < K` from `Drop-middle-interval.md` (3), both read but not audited |
| `Pade-height-cap.md` §§1–2 | `n ln 2 − s ln 3 > n^{−8.35}` for `n > 2^4096`, `0 ≤ s < n log₃ 2`; both range ratios of a primitive positive cycle with `n > 2^4096` exceed 3.372 | proof stands; **Conditional** only for `ln n > 9053.8`; below that complete. Whole note: 16 Checked, 6 Conditional, 1 Not checked | the quoted Chebyshev bound `ψ(d) ≤ 1.007 d` for `d ≥ 20000` (the same source as in §10.5, unverified) |
| the same note, §3 | rows 2–3 of the table (ratios 3.697 and 3.724); the all-length statement | Conditional, as the note itself says | two preprints that could not be opened; `Finite-band.md` and the verification below `2^71` |

Totals over the three files: **no Gap and no False**. Repairs and implicit hypotheses, all true
statements with an omitted step or an imprecise word:

- `Projective-window-rigidity.md` line 42, and manuscript line 1981: "nonperiodic orbit" must
  mean "no repeated state" (§7). Line 50 implicitly needs the two copies to start at distinct
  states.
- `Multi-conflict.md` lines 14, 92, 109: the step "apply (1) to one more position than the
  claimed bound" needs `g ≥ 1`. When the claimed bound is `0` the exponent exceeds one, so
  `m > 2H + 1` for large `H` and no state `≤ H` is blind; the claim holds but this case is not
  written.
- `Trace-injectivity.md` line 15: the bounded-window inequalities need distinct synchronized
  outputs; the hypothesis is in force from line 45 and is not repeated at line 15.
- `Heterogeneous-motif-position-bounds.md` line 31: positivity of the least residue uses that
  the carry is odd, which the note does not say.
- `Drop-phase-lock.md` lines 150–152: the endpoint residue `7 mod 9` is justified only when `H`
  follows a child; in two rows `H` follows `A`, whose output is `4 mod 9`, and the conclusion
  (`1 mod 3`) still holds. Line 162: "`w` is odd" needs the step that integrality of
  `R_j(w) = F_j` puts `w` in the one class modulo `2^k` that follows the bits of `R_j`.
  Lines 240–246: the clock argument must exclude phases exactly at `ρ` or `2ρ`; they would mean
  a block of 2 or 4 nodes while at least six are required below the cut.

Comparison with Lean (read by the auditors, checked by the coordinator against the build):

- `Trace-injectivity.md` and `Multi-conflict.md` cite a "floor-sensitive bound" in
  `ShellCrossing.lean`. The theorem that applies is `ShellCrossing.common_gap` (with
  `gap_carry`), instantiated with lower bound `2L + 1`; it is not `ambiguous_spacing`, whose
  hypotheses are the shell-crossing predicates. `TraceRecovery.lean` has only the first-conflict
  lemma and the fiber bound; the exponents `1/(1+p)`, `1/(1+p²)` and everything that uses
  Evertse's theorem are not in Lean.
- The manuscript's `thm:sharp_trace` (4569–4664) claims `O(H^{1/(1+p)})` for all nonmerging
  pairs by the Subspace Theorem; that is stronger than what `Trace-injectivity.md` proves and is
  Conditional in §5. `thm:blindtrace` is the exact count of §3.19.
- For `Projective-window-rigidity.md` the triage entry said there is no Lean statement. Since
  `20ca0b7`, `SparseCarry.Circuit.scale` proves the one-stretch common scale and
  `no_three_consecutive_copies` the three-copies theorem (§3.24), so the case `L ≥ 3` of the
  note's content bound cannot occur. Since `0ab4375`, `PairedContent` (§3.39) proves `h, k ≥ 5`,
  the content divisibilities and the bound `5^{L−1}`; the clock table and the minimal-period
  corollary are not in Lean.
- No Lean module concerns the motif clock, `K_pos`, the phase law or the Padé bound.

Checks by the coordinator: `8^317 > 9^300` and `3^631 > 4^500` (the two rational upper bases);
the exponents `1/(1+p) = 0.613147` and `1/(1+p²) = 0.715271`; the hypotheses of `common_gap`
and `ambiguous_spacing` in `ShellCrossing.lean`; manuscript lines 1980–1981; the maximum of
`ψ(d)/d` on `[6200, 20000)`, `1.0064876` at `d = 6379`, by an independent sieve; re-runs of
`notes-audit-6/returns_only.py` (the return gaps) and `notes-audit-6/pade_packing.py` (the three
rows of the table, largest passing ratios 3.37227, 3.69710, 3.72481).

Thin margins reported by the auditors, each decided in exact or interval arithmetic:
`317/300 − log₈ 9 = 2.5·10^{−5}`; a determinant bracket that exceeds its cap by a factor 1.0010;
`K_pos` thresholds within 0.1 % at four table boundaries; the cycle threshold `0.26957728970`
against `c/(1+c)` with margin `9.2·10^{−12}`; `e > 2.008` with true minimum `2.00801376`; the
`2,2,1` thresholds `2.00003981 > 2` and `1.99993225 < 2`; `sup |P|/x^34 < 3.39990·10^{−24}`
against `3.4·10^{−24}`; the final exponent `8.344817 < 8.35`; the ratio 3.372 against the
largest passing value 3.37227.

Not checked by these audits: every external theorem (the verification below `2^71`, Rhin's
bound and the form quoted by Simons–de Weger, Evertse's Theorem 2, the Chebyshev corollary, the
two preprints of `Pade-height-cap.md` §3); the tree theorem of `Drop-overlap-avoidance.md`;
`Drop-spine-crt.md`, `Drop-middle-interval.md`, `Finite-band.md`, `Ranked-valleys.md`,
`Drop-phase-lookahead.md`, `Arithmetic-tensor-observations.md` beyond the lines used; the
statements about CI runs in the notes; and the notes that use these results (at least
`Ordered-sums.md`, which takes `m < 3n^{9.35}` from `Pade-height-cap.md`, and
`Drop-reset-height.md` §§2–6, which uses the tests and the phase table of `Drop-phase-lock.md`).
One caution recorded by an auditor from memory and not checkable here: row 3 of
`Pade-height-cap.md` §3 would correspond to an irrationality exponent of about 5.054 for
`log₂ 3`, which is smaller than the best published value the auditor recalls; the note already
marks that row as depending on an unverified preprint.

### 10.7 Independent review of the exploratory note on two consecutive copies

File [`audit/notes-audit-7.md`](audit/notes-audit-7.md), one independent reviewer, by the method
of §10.5 applied to [`Two-consecutive-copies.md`](Two-consecutive-copies.md), its two scripts and
the statements of `TwoCopies.lean` (§3.40). The reviewer's scripts are in
`audit/scripts/notes-audit-7/`. Verdict: **no error in any theorem, proposition, table entry or
correspondence with Lean; no False; one trivial Gap** (four omitted one-line facts in the proof
of the converse for `b ≥ 2`, now written). One descriptive sentence was false (which window is
the first with `|Δ| ≤ G`) and one summary sentence was overstated ("the obstruction is
archimedean" holds for `S + v ≥ 29`; below that, six approximations of the right size are
excluded only by the decoding of the carries); both were corrected, with eleven wording and
traceability points. The reviewer did not re-run the three large scans, did not build Lean, and
did not compare Ridout's theorem with a source; the corrections made after the review were not
read by the reviewer. The note's question remains open.

### 10.8 Independent review of the exploratory note on one circuit per copy

File [`audit/notes-audit-8.md`](audit/notes-audit-8.md), one independent reviewer, by the method
of §10.5 applied to [`One-circuit-case.md`](One-circuit-case.md), its script and the new
statements of `TwoCopies.lean` (§3.41). The reviewer's scripts are in
`audit/scripts/notes-audit-8/` (own implementations; every number of the note was recomputed
over the full ranges and agrees). Verdict: **no error in a Verified statement as worded, in a
Paper-only proof or in a number; no False; one Gap, inside a Conditional paragraph** (the
passage from Ridout's theorem to a bound for all partial quotients needed two further steps,
now written). Twelve findings, all resolved: two errors in descriptive sentences, which the
coordinator had corrected while the review was running (the size of `F` relative to the moduli
`2^β`, `3^a`; a constant in the remark on the abc conjecture); one comparison stated the wrong
way round (which of two tests on remainders is coarser); one table whose per-level minimum is
attained at a contraction length where it says nothing about configurations (a second row,
restricted to the two relevant contraction lengths, was added to the note and to the script);
an inaccurate attribution in the literature paragraph; a status label too weak (the closed form
for `12c` is `SparseCarry.twelve_carry`); a duplicate Lean lemma (removed; §1); the label
Candidate used in a sense different from §2 (replaced by Open); and wording and
cross-references. The reviewer did not build Lean, did not consult the literature beyond one
search summary, did not re-run the scan of the previous note, and has not read the resolutions.
The note's question remains open.

## 11. Checkpoint for the next session

State at `cbc2891`: every Lean file in `lean/ColoredCarry/` that is tracked by git is imported by
`lean/ColoredCarry.lean`, the full build passes (3,610 jobs) and `Audit.lean` reports 7,166
declarations, all within the three standard axioms (§1). There is no Lean file outside the build
and no partially proved file in the working tree.

Done in this cycle: priorities A and B of the handoff (exact edge enumeration; geometric
foundations); for priority C, 28 of the 92 environment rows are Verified (§5) and the
finite parts of the companion refinements, the visit-count estimate `eq:entropycount` with
an explicit constant, the overlap code, the packing bound for one paired record and the whole
elementary content of the grammar section except the items listed in §9 item 15 are theorems
(§3.29–§3.39); for priority D, the
manuscript is audited claim by claim (§4, §5), the 53 cited notes are audited (§10.1–§10.3),
all 332 uncited notes have a triage entry (§10.4), which is a first reading and not an audit,
and eleven of them have line-by-line audits (§10.5, §10.6), with no Gap and no False.

Open, in the order in which they would be taken up:

1. Formalization queue of §9: `eq:bridge` and the summability corollary (row 15), which need a
   ballot-type estimate for a biased walk; the shell packing theorem (row 70); the
   coset versions (`d > 1`) of the successor flow and the chain capacity; the language count of
   row 84; the size bounds of row 74; the graph case analysis of `thm:two_branch` (row 91); the
   asymptotic conclusions of `thm:primesupport` and `thm:exclusive` (rows 56–57); the leftovers
   of the grammar section (§9 item 15).
2. Full audits of further notes named in §10.4 (30 of the 38 high-priority notes have only a
   triage entry); the notes that the audited ones import without audit are listed at the end
   of §10.5 and §10.6. An audit file counts only when it says `STATUS: complete` and is recorded
   in §10. The explicit Chebyshev bounds quoted by `Signed-pade.md` and `Pade-height-cap.md`,
   Evertse's Theorem 2 in the form used by `Multi-conflict.md`, and the two preprints of
   `Pade-height-cap.md` §3 have to be checked against their sources by someone who can open
   them (§10.5, §10.6).
3. §7 row 2457 has not been re-derived by the coordinator.

How to resume: read §1 for the commands, run them on a clean checkout of the last commit of the
§1 table, and compare the two numbers. A new Lean file counts only after it is imported by
`lean/ColoredCarry.lean`, the full build passes and `Audit.lean` reports no unexpected axiom; §1,
§3, §5 and §9 are updated when that happens. Statements are compared with the manuscript text,
not with file headers or status logs. The manuscript has not been edited on this branch; stale
sentences are listed in §7. Nothing is merged into `main`.

**Verification paused on 18 December at the owner's request**, after `14e3001` (Lean state
`f75c75d`). The owner asked to stop the verification work and move toward exploratory work; the
exploratory direction had not been chosen when this was written (it was chosen afterwards: the
last paragraph of this section). Nothing was in progress in the
working tree. The item that was about to be started, with what was worked out on paper only
(none of it is a Lean theorem):

- *Exact-clocks table (1955–1969).* Planned statements, for `Circuit w v y z y'` with
  `G = 3^S − 2^{S+r}`: the peak satisfies `z ≡ 2 (mod 3)` and `z = 4^v m`, `y' = 3^v m` with `m`
  odd and prime to three, so `v_3(y') = v` and `v_2(z) = 2v`; for `r_y = a/b` in lowest terms,
  `v_3(a) = v_3(y)` and `v_2(a + b) = S + r` (from `Circuit.slope`); for `r_z = a/b`,
  `v_2(a + b) = 2v`, and `v_3(a) = S` **provided `y ≢ 2 (mod 3)`**. That proviso holds when the
  valley follows a contraction (`3 ∣ y`), which the manuscript assumes; it is needed in the
  `Circuit` model, which does not record the preceding contraction: by hand,
  `Circuit [2] 1 167 188 141` holds (`8·188 = 9·167 + 1`, `4·141 = 3·188`) and
  `r_z = −189 = −3³·7` while `S = 2`. This is a remark about the model, not an error in the
  manuscript.
- *Minimal cyclic period (2007–2009).* Planned statement: if `(j+1)·d` consecutive circuits have
  a record of period `d` and `y_{jd} = y_0`, then valleys, peaks, words and contraction lengths
  all have period `d`; hence for a cycle of `b` circuits with pairwise distinct valleys every
  period of the record is a multiple of `b`. Route: `paired_window_content` gives
  `k y_{i+d} = h y_i`, so `k^j = h^j`, so `h = k = 1`. No cycle in this class is known, so the
  statement would have no kernel-checked instance.

**Exploratory work on 18 December, authorized by the owner for one question** (after the pause
above): can one paired record occur twice in a row at different valleys? Everything is in
[`Two-consecutive-copies.md`](Two-consecutive-copies.md), §3.40, `lean/ColoredCarry/TwoCopies.lean`
(Lean state `2ea21ca`) and the scripts `experiments/two_copies_one_circuit.py`,
`experiments/two_copies_windows.py` with their saved outputs
(`two_copies_one_circuit_results.json`, `two_copies_windows_results.json`,
`two_copies_scan_results.txt`). The question is **not settled**. To resume: read the note's §0
(table of results with status labels) and §7 (open items); the default runs of the two scripts
reproduce the two JSON files in under a minute each, and the commands of the larger runs are in
the text file. The three long windows of the note's §5.4 were found by a local search that is not
in the repository; the script stores them and verifies them exactly. The authorization covers
this question only; the verification queue above stays paused until the owner says otherwise,
and no other speculative direction has been authorized.

**Continuation on 18 December: one circuit per copy** (chosen by the owner after the paragraph
above). Everything is in [`One-circuit-case.md`](One-circuit-case.md), §3.41,
`lean/ColoredCarry/TwoCopies.lean` (Lean state `cbc2891`) and the script
`experiments/one_circuit_case.py` with its saved outputs (`one_circuit_case_results.json`,
`one_circuit_case_runs.txt`). The question is **not settled**. What is new: the exact criterion
`2^β c' − 3^a c ∣ c²` and the inequality `(3^v k|t₀| − 1)|Δ| < 2^β` are Lean theorems; the
consequence for partial quotients of `3^a/2^β` is Paper-only; the searches are empty in their
ranges. To resume: read the note's §0 (table of results with status labels), §5 (why sizes alone
do not decide the question) and §7 (open items); the default run of the script reproduces the
JSON file in under a minute, and the commands of the larger runs are in the text file. The note
was read by an independent reviewer (§10.8). The literature statements of the note's §5 have not
been compared with sources, except one value and reference confirmed by search summaries. The
authorization still covers the two-copy question only.
