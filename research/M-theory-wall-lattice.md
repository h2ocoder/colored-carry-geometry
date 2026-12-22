# Is the M-theory de Sitter paper related? The A2 lattice in its wall bundle

**Status:** comparison note, 21 December 2026. Elementary identities proved here and checked by exact finite computation; statements about the paper are our reading of its text and public supplement. Not peer reviewed, not Lean checked, no novelty claim. No claim about de Sitter vacua, and no new result on Collatz. The manuscript and the Lean sources are unchanged.

Paper: G. B. De Luca, E. Silverstein, G. Torroba, *A Frontier de Sitter model in M theory*, [arXiv:2612.30255](https://arxiv.org/abs/2612.30255) (18 December 2026), with supplement at https://github.com/gbdl/ds-frontier.

## 1. Verdict

**Mostly unrelated, with one real exception.**

The paper constructs a metastable de Sitter vacuum by effective field theory. Its 121 pages are almost entirely physics estimates, and none of them touch the subject of this repository: there is no iteration of a map, no 2-adic coding, no cycle denominator 2^k-3^s, no carry sum.

The exception is the gauge bundle on the Horava-Witten wall (Sec. 2.4, App. A, App. F). It is built from SU(3)^3/Z3 inside E6 inside E8 with omega = exp(2 pi i/3), and its Chern-Simons period -1/3 mod 1 fixes a flux coefficient. The lattice underneath that bundle is the A2 weight lattice, which is the Eisenstein lattice Z[omega] of the colored map read as in [A2 weight lattices](SU3-weight-lattice.md). Both projects use this lattice, its Z/3 and its quadratic form. The identification is ours: the paper works with the groups and never names the weight lattice.

This is a shared classical object, not a bridge. Nothing in the paper constrains Collatz-type dynamics, and nothing here bears on the paper's physics.

## 2. Section-by-section map

| Paper | Content | Related? |
| --- | --- | --- |
| Sec. 1, 4 | Volume, shear and axion stabilisation; numerical minimum | No |
| Sec. 2.2 | Nilmanifold with twist N=4 and its discrete quotient | No. The twisted torus is a Heisenberg quotient; this repo has no such structure. `lean/ColoredCarry/Shear.lean` is about bit transformations of parity laws, a name collision only |
| Sec. 2.3, 3 | G4 flux, OM5 sources, trial configuration | No |
| Sec. 2.4, App. A, App. F | Wall bundle SU(3)_m x E6 in E8, flat SU(3)^3/Z3 connection, Chern-Simons period, flux quantisation | **Yes**, sections 3 to 6 below |
| Sec. 2.5 | Casimir energy | No |
| Sec. 5, App. B to E | Residual forces, Hessian, warp constraint, higher operators | No |

There is also a similarity of method rather than mathematics. Both projects are AI-assisted and both replay part of their argument in the Lean kernel with the axiom allowlist propext, Classical.choice, Quot.sound (the paper reports Lean 4.35.0; this repo pins 4.35.0-rc3). Their `appendix-f/OM5/BundleCubicWeights.lean` represents a+b*zeta as integer pairs with the three phases `(1,0), (0,1), (-1,-1)`. Those are exactly the three correction colours 1, omega, omega^2 in the pair coordinates of `experiments/su3_weights.py`.

## 3. Dictionary

Write z = a+b*omega in E = Z[omega] and read it as the A2 weight lambda(z) = (2a-b, 2b-a, -a-b)/3. The Euclidean form on weights is

    B(z,w) = (2ac - ad - bc + 2bd)/3,    B(z,z) = 2N(z)/3,    N = a^2-ab+b^2.

| This repository | Paper |
| --- | --- |
| Corrections 1, omega, omega^2 as lattice vectors: the three weights of the defining representation | The same three elements of Z[omega] as phases: the eigenvalues of the clock D = diag(1, omega, omega^2) that glues the u faces |
| Rotation of colours by omega (Weyl 3-cycle) | Conjugation by the shift S, which glues the v faces: S D S^-1 has the colours cyclically permuted |
| Charge a+b mod 3 (weights modulo roots), section 4 of the A2 note | Centre Z3 of SU(3); the quotient SU(3)^3/Z3diag; pi_1(H) = Z3 classifying the uv bundle (A.27) |
| Unit 1+omega = -omega^2, weight (1,1,-2)/3 | Q = V_m = diag(1,1,-2)/3, generator of the Wilson line (2.32) and of the wall magnetic field (2.31) |
| B(z,z) = 2N/3 at a unit: 2/3 | Tr_3(Q^2) = 2/3, the number behind the period (A.29) |
| Root lattice = multiples of 1-omega (charge 0) | Weights of the adjoint of SU(3) |

The clock-shift commutator D S D^-1 S^-1 is the scalar omega = exp(2 pi i Q): the same central element measured two ways, which is the paper's (A.27).

The repository's symmetry is only the finite Weyl group S3, and its dynamics is 2-adic. The paper uses the continuous groups, connections and curvature. The overlap is the lattice and its finite quotient, not the dynamics and not the gauge theory.

## 4. One quadratic form, two uses

**Proposition 1 (discriminant form).** For z, w in E, B(z,w) = 2 c(z) c(w)/3 mod 1 and B(z,z) = 2 c(z)^2/3 mod 2, where c is the charge.

Proof: 2ac-ad-bc+2bd = -(a+b)(c+d) mod 3, and N = (a+b)^2 - 3ab. So B mod 1 depends only on charges, and 2N/3 mod 2 depends only on N mod 3 = c^2.

This is the standard discriminant form of A2: the group Z/3 with q = 2/3 mod 2 on both nonzero classes.

**Proposition 2 (triality under F).** The charge evolves by c -> 2c at an even step and c -> 2 at an odd step. Hence after its first odd step an orbit never meets the root lattice, and from then on

    N(F^n z) = 1 mod 3,    B(F^n z, F^n z) = 2/3 mod 2.

In particular every nonzero integral periodic point has weight norm 2/3 mod 2.

Proof: halving multiplies the charge by 2^-1 = 2 mod 3. At an odd step (3z+u)/2 has charge 2 c(u), and all three corrections have charge 1. A nonzero point takes an odd step after finitely many halvings.

Proposition 2 restates section 4 of the A2 note (every carry has nonzero triality) as a statement about the form, for every time rather than only at closure. It is the Eisenstein version of "after an odd step a Collatz iterate is not divisible by 3" and carries no more information than that.

**The paper's use.** With the uv faces glued by clock and shift, and Wilson line exp(2 pi i a Q) around the third circle, the paper finds CS = 2a/3 mod 1 (A.29), and takes a = 1 to get -1/3 (2.38). In the notation above this is a B(Q,Q) mod 1. Our reading is that the period is the discriminant pairing of the bundle's Z/3 class with the Wilson line's Z/3 class; the paper does not phrase it this way, and we have only matched the formula.

So the residue 2/3 = -1/3 mod 1 appears in both places because both evaluate the A2 discriminant form on a generator of Z/3. (Z/3 carries one other such form, q = 4/3, which belongs to E6.) The agreement is forced by A2, and is not a coincidence that needs explaining.

## 5. E6 and E8 from the charge

The paper's two quotients, SU(3)^3/Z3 in E6 and (SU(3)_m x E6)/Z3 in E8 (A.6), are the group form of a classical lattice construction that uses only the charge. Reduction modulo the ramified prime 1-omega sends a+b*omega to its charge in F_3.

**Proposition 3 (standard).** With form B summed over coordinates:

- E6 = { x in E^3 : charges of x in the code {000, 111, 222} }.
- E8 = { x in E^4 : charges of x in the tetracode generated by 0111 and 1120 }.

By Proposition 1 such a lattice is integral exactly when the code is self-orthogonal, and even when all word weights are divisible by 3. The determinants are 27/3^2 = 3 and 81/9^2 = 1; the script recovers both from the Gram determinant of a system of simple roots, which also shows that the roots generate each lattice. See Conway and Sloane, *Sphere Packings, Lattices and Groups*, ch. 7.

Coordinate 0 is the magnetic SU(3)_m and coordinates 1 to 3 are the flat SU(3)^3. The computation confirms, exactly:

- 72 vectors of norm 2 spanning rank 6 with connected root graph (so E6), and 240 of rank 8 (so E8).
- The shortest vectors of the dual coset with charges 120, 201, 012 number 27 and have norm 4/3. These are the three pieces of the 27 in the paper's (A.8).
- The 240 roots split as 6 + 72 + 81 + 81, the nonzero weights of 248 = (8,1) + (1,78) + (3,27) + (3bar,27bar). The roots with magnetic charge 1 project exactly onto the 27 weights.
- Tr_248(XY)/30 = Tr_27(XY)/3 = 2B(X,Y) for all 36 pairs from a basis of the E6 Cartan. This is the paper's (F.7), which its authors also report checking on 36 entries. Our table is in the basis 1, omega of each factor and may differ from theirs by a change of basis.

In these coordinates an E8 root with nonzero magnetic charge has two of its three E6 coordinates equal to Eisenstein units and the third equal to zero.

## 6. Flux quantisation arithmetic

Given the two wall periods, the conditions (2.39) and (2.40) are linear congruences, with c0 = -8:

    (c0 + p3)/4 = -1/3 mod 1,    (c0 + p3)/8 = -1/6 mod 1.

The small-cycle period h is the unique solution of 2h = -1/3 and 3h = 1/2 mod 1 (App. A.4). Scanning p3 in thirds over [-100, 100] gives 50 solutions of the first condition and 25 of both, all of the form 20/3 + 8m, in agreement with (F.9). This checks the arithmetic only. The periods themselves, the value c0, and the 1/2 from the magnetic linking number are inputs taken from the paper.

## 7. Reproduce

From the repository root:

    python experiments/mtheory_wall_lattice.py > reproduced.json
    diff experiments/mtheory_wall_lattice_results.json reproduced.json

Python 3.8+, standard library only, exact integers and fractions, about half a minute. The script asserts every finite statement in sections 3 to 6: the dictionary identities and the clock-shift relations over Z[omega]; Proposition 1 on 28,561 pairs; Proposition 2 along orbits from all 14,641 starts in [-60,60]^2, each followed for 400 steps or until its first repeat (12,688 starts have not repeated by step 400; 3,902,311 odd steps; 418 nonzero periodic points of period at most 400); the root counts, ranks, determinants, branching and trace table; and the flux scan.

## 8. Limits and what might be worth doing

- The overlap is the A2 lattice with its discriminant form, and its gluing into E6 and E8. All of it is classical. The repository contributes only the observation that its own colour, charge and norm are that structure, and Proposition 2.
- Nothing here checks the paper's Chern-Simons integral, its bundle construction, or any physical statement.
- Proposition 2 survives the mirror test of [Period locking](Period-locking-and-Weyl-twists.md) section 6: it holds equally for the reflected geometry, so it cannot exclude positive scalar cycles.
- A possible follow-up inside this project: a colored word of s odd steps is a vector in E^s, and a ternary code on the charges of several orbits would place them in a glued lattice. All corrections have charge 1, so the charge word of any single orbit is determined by its binary itinerary. That makes the single-orbit version trivial; whether a multi-orbit version says anything is untested, and there is no evidence that it does.
- The paper's Lean files on the cubic invariant of the 27 work in the same pair coordinates as this repo. If the A2 note is ever formalised, they are a reference for conventions, not a dependency.
