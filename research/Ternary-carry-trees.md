# Ternary carry trees and cube-free projective recurrence

14 December 2026. Elementary paper proof, exact finite arithmetic checks. Continues [Projective-window-rigidity.md](Projective-window-rigidity.md), [Consecutive-pair-determinant.md](Consecutive-pair-determinant.md) and [Repeat-compressed-projective-windows.md](Repeat-compressed-projective-windows.md). No external Diophantine estimate is needed for the new theorem. It does not settle either general scalar question.

## 1. Exact ternary distance in a fixed clock class

For a nonempty expanding complete-run word w=(a_1,...,a_r), all a_i>=2, let S=sum a_i, K=S+r, N=3^S, D=2^K. The normalized map is (Nx+c_w)/D in the coordinate n=6x+1. Write P_i=sum_(j<=i) a_j. The previous sparse carry formula is

    c_w = 3^(S-1) - 2^(K-2)
          + sum_(i=1)^(r-1) 2^(P_i+i-2) 3^(S-P_i-1).

The summand at a cut depends only on its index and the total odd count of the suffix. It is an integer with ternary valuation S-P_i-1. These valuations strictly decrease from left to right. In particular c_w is odd, c_w=-D mod 3 and 0<c_w<N.

**Suffix-distance lemma.** For distinct words w,w' with the same S,r, let T be the sum of the labels in their longest common suffix; let a,a' be their unequal labels immediately preceding this suffix. Then

    v_3(c_w-c_w') = T+min(a,a')-1.

Proof. The first differing label when reading backwards cannot be the first label: the common total S would force that label to agree too. Thus the cut immediately preceding it is an internal cut in both words. The cuts strictly after this cut agree, because their indices and suffix counts agree. The two remaining terms at the cut have respective valuations T+a-1 and T+a'-1. They differ; the smaller valuation is unique, as every earlier cut on either word has strictly larger valuation than its own term at this cut. The two constant terms cancel. A sum with a unique least valuation has that valuation. This also gives injectivity of the carry at fixed clocks.

## 2. The ternary tree has no three-way split

Take any three distinct words with fixed S,r. Remove their longest common suffix, of odd count T, and inspect their next labels. At least two labels differ. Let a be the least of the three. The pair consisting of a least-label word and a larger-label word has carry-difference valuation t=T+a-1. If the least occurs once, the other two words have difference valuation greater than t, by the lemma (if their next labels agree, use their longer common suffix). If the least occurs twice, those two words share at least one further label and their difference valuation is again greater than t. Thus no three distinct carries have all three pairwise ternary difference valuations equal.

Equivalently, for every occupied residue modulo 3^j, its occupied lifts modulo 3^(j+1) number at most two. Three lifts would provide a triple whose pairwise differences all have valuation j. The carry set is therefore binary-branching inside the ternary residue tree, at every depth, for arbitrary S and r.

**Progression exclusion.** No three distinct same-clock carries are in arithmetic progression: the differences d,d,2d have equal ternary valuations. Nor are they in geometric progression. If c_1=lambda*c_0, c_2=lambda*c_1, their common nonzero residue modulo three gives lambda=1 mod 3 in the localization at three. Then

    c_2-c_1 = lambda*(c_1-c_0)
    c_2-c_0 = (1+lambda)*(c_1-c_0).

Both lambda and 1+lambda are ternary units, so the three valuations are equal, a contradiction. No assumption on the number of labels or their size, their common prefix, reduced shift denominators, or repeat-compressed complexity is used.

The sparse formula and ternary distance argument rely on the single-even-run form. The raw shortened-map carry set with arbitrary even runs can contain three-term arithmetic progressions even at fixed binary length and odd count: the length-five words 01100, 10001, 00101 have respectively carries 10,19,28 with two odd steps. These are affine words, not a claimed counterexample to the projective theorem.

## 3. No third consecutive distinct copy of a paired projective window

**Theorem.** Under the fully flanked single-even-run assumptions of the paired-window rigidity theorem, no positive scalar trajectory contains three consecutive copies of an identical nonempty paired projective record with three distinct starting states. This applies to a window of any number of expansion/contraction circuits and arbitrary expanded or compressed complexity.

Proof. The exact pair clocks recover the odd and total counts S,K of each corresponding expanding stretch and the intervening contraction lengths. The paired coordinates also recover each expansion's actual endpoint ratio, and the contraction ratios are homogeneous and fixed. Thus each copy of the entire window, including its last contraction, has the same positive ratio lambda of final to initial normalized valley. The first three starts, and each corresponding internal endpoint, are scaled by 1,lambda,lambda^2. Distinct starts imply lambda!=1. With fixed N,D for a corresponding expansion, its affine carry Dz-Ny scales in the same way. The three positive, distinct carries of that expansion would form a geometric progression in one fixed clock class, contradicting section 2.

This replaces the earlier exponential carry-content bound for three or more consecutive distinct copies by an absolute exclusion. The earlier bounded-compressed-complexity theorem remains relevant for **two** copies, which are not excluded here in general. Neither the theorem nor its symbolic consequence forces a recurrent record: there exist infinite cube-free symbolic sequences even over finite alphabets (and the set of paired records is not known to be finite along a hypothetical escaping orbit). A primitive cycle can have a cube-free cyclic record, so the result is a necessary restriction, not a proof of the cycle conjecture.

## 4. Nonconsecutive equal-record realizations and a uniform packing bound

Fix a paired record of one expanding stretch (or a longer window), with the same full flank conditions. For all its integral realizations, take the starting normalized valley y. At its first expansion, the projective valley gives y/p constant, with p=c/(N-D), and the clocks fix N,D. Hence c/y is a fixed positive rational. Distinct y give distinct c, and all pairwise ternary valuations of their differences are shifted by the same integer when passing to c. No three possible distinct starting valleys can have equal pairwise ternary valuations. In particular no three are in an arithmetic progression; no three are in a geometric progression either, because that would give a geometric progression of carries in the same clock class.

For any real interval [H,H+L), L>=1, choose t=ceil(log_3 L), so the integer starting valleys inside it are distinct modulo 3^t. The ternary tree has at most two occupied children at every vertex. There are at most 2^t possible distinct starting valleys in the interval, regardless of motif sizes or shift denominators. In addition the exact incoming clock u ensures 3^u divides each starting valley. Apply the same argument to y/3^u, with width L/3^u (if this is <=1 there is at most one integer). This yields the stronger bound

    count <= 2^max(0,ceil(log_3(L/3^u))).

This is a per-record bound on possible positive integer values, not on the number of different records, not on single-coordinate classes, and not on the number of times a periodic orbit revisits the same value. For a nonrepeating trajectory or one period of a primitive cycle, distinct visits to the fixed record obey it. No upper bound on the number of different occupied records has been found.

## 5. Executed exact checks and review status

Run from the repository root:

    python3 experiments/ternary_carry_trie.py 20 17 > reproduced.json
    diff -u experiments/ternary_carry_trie_results.json reproduced.json

Executed with Python standard-library integers: all 10,945 expanding words with S<=20 in 100 same-clock groups; sparse carry identities, residue and distinctness checks; 63,935 occupied ternary trie vertices, maximum two children; 192,495 direct pair valuation checks for S<=17; 3,162,888 increasing pairs tested for arithmetic and geometric third members in their own clock classes. No assertion failures or progression witnesses. The raw carry counterexample above was found separately by enumerating length-five parity words. No actual repeated projective trajectory witness was obtained; the all-scale conclusion follows from the proof, not from the finite enumeration.

Classical affine carry identities are prior art (Lagarias, Acta Arith. 56 (1990), 33--53). Related ternary Syracuse-offset collision and injectivity work includes rStation papers 9 and 30; a preliminary search did not establish priority of the specialized suffix-distance and progression-free results. The proof is not Lean-verified. The current concurrent Lean build was checked separately; it does not verify this theorem. Neither scalar problem is resolved. Next investigate a two-copy exclusion exploiting the exact suffix valuation alongside the previous determinant, or combine the unconditional per-record packing bound with a count of possible paired records. Do not assume an arbitrary infinite record must contain a cube.
