# Repeat-compressed projective windows: qualitative finiteness

14 December 2026. Paper proofs using the fixed-dimensional S-unit estimate (Evertse 1984), and executed exact algebra/prefix tests. Follows [Consecutive-pair-determinant.md](Consecutive-pair-determinant.md) and complements the concurrent effective [Logarithmic-projective-gap.md](Logarithmic-projective-gap.md). Constants in the new qualitative exclusions are ineffective. Neither general scalar question is resolved.

## 1. Sparse carry and one-cut gcd compression

Use the normalized single-even-run maps C_a=(3^a x+c_a)/2^(a+1), c_a=3^(a-1)-2^(a-1), a>=2, and contraction A(x)=3x/4. For a nonempty expanding word of ell labels, define N=3^S, D=2^K, K=S+ell. At each internal cut let E_i be the product of the preceding dyadic denominators and following ternary numerators, and set E_0=N, E_ell=D. Direct telescoping gives

    c=N/3-D/4+(1/12) sum_(i=1)^(ell-1) E_i.

Every term is an integer signed {2,3}-unit. The initial term N/3 is odd; the internal dyadic orders v2(E_i)-2 are strictly increasing and positive, with the terminal order K-2 larger still. For two same-clock words, F=BD*c'-AN*c (A=3^v,B=4^v) is a sum of at most 2ell+2 such terms. The two carry expansions are separated in dyadic order by K+2v. Thus all these terms have distinct dyadic orders and no nonempty subset sums to zero. This is stronger than merely F!=0.

An independent exact gcd law holds if the two words differ only by redistribution of d>=1 odd steps across a single internal cut: replace neighboring labels (a,b+d) by (a+d,b), with a,b>=2 and every other label unchanged. Let c_* be the carry of the *compressed* word with (a,b) in their place. The carries c,c' differ in only one E_i term, and their difference up to sign is a 2,3-primary factor times H_d=3^d-2^d. Each of c,c' is congruent to 2^d c_* modulo H_d: in every monomial of the carry, the added exponent d belongs either to its power of two or its power of three, which agree modulo H_d. Since c,c' are prime to six,

    gcd(c,c') = gcd(H_d,c_*),
    gcd(c,c')^2 < 3^d * 3^(S-d) = N.

For two-label words of given S, *every* pair falls under this formula. It also applies to long words with only one shifted cut. It is an elementary finite search improvement, not sufficient by itself to prove the determinant gap.

## 2. External Diophantine input

We use the following specialization of J.-H. Evertse, *On sums of S-units and linear recurrences*, Compositio Mathematica 53 (1984), 225--244, Theorem 2, (13)--(14), printed p. 228, https://www.numdam.org/item/CM_1984__53_2_225_0.pdf . For fixed J and epsilon>0, there is C>0 such that any nondegenerate sum of at most J nonzero integer {2,3}-units x_i satisfies

    |sum x_i| >= C (max |x_i|)^(1-epsilon).

Here nondegenerate means no nonempty subsum vanishes. This is the rational-field, archimedean-place specialization using the product formula for the units; see also Theorem 3.4 of *Deciding omega-Regular Properties on Linear Recurrence Sequences*, POPL 2021, https://shaull.github.io/pub/AKKOW21.pdf . Take the minimum constant over all term counts <=J. The dependence on fixed J is essential; the result is not an effective numerical threshold. No independent novelty claim for this standard theorem or the usual Collatz affine identities.

A useful elementary observation permits its application to lists with some cancelling subsets: if exactly one integer summand is odd, no vanishing subsum contains that summand. Delete nonempty zero-sum subsets until none remain. The sum is unchanged, the odd monomial survives, and the same bound applies with its absolute value as a lower bound for the largest surviving term. No assumption of generic cancellation is needed.

## 3. A single motif, with bounded repeat-compressed complexity

A block U^t consists of t>=1 copies of a nonempty expanding base word U (its labels may be arbitrarily large). The budget of a presentation M=U_1^t_1 ... U_r^t_r is the sum of the base word lengths, not the number of expanded labels. In particular a huge repetition of a fixed heterogeneous base word may have small budget. Use decompositions of both same-clock words M,M' and let J be their combined budget.

For each listed base (counted separately even if its label word also occurs elsewhere), write N_j,D_j,c_j for its affine coefficients and put

    P=product N_j,   Q=product (N_j-D_j),   0<Q<P<=N^2.

The final inequality holds because each base occurs at least once in its corresponding full word, and the two full words have the same N. Put p_j=c_j/(N_j-D_j). The repeated block has effective shift p_j and coefficients N_j^t_j,D_j^t_j. For the cuts of the blocks in M, let E_i be the associated prefix-dyadic times suffix-ternary product, with E_0=N, E_r=D. Then

    Q c = sum_i [ Q/(N_j-D_j) * c_j * (E_(i-1)-E_i) ].

Expand each Q/(N_j-D_j) as a product of binomials of {2,3}-units, and each base carry using its raw 2*ell_j terms (before telescoping). The number of summands after full expansion is bounded solely in terms of J, e.g. by 2^(J+1) J for the two carry expressions together. Every term is a signed integer {2,3}-unit. There is exactly one odd monomial in Q c: choose the first block, E_0=N, the odd term N_first/3 of its base carry, and the odd term of every other denominator factor. It equals PN/3. All subsequent cut products are even and every other choice within the first term is even. The same property holds for Q c'.

Consequently for any H_3=3^u,H_2=2^w with w>=1, the nonzero signed difference

    F=H_2*c'-H_3*c

has QF represented by boundedly many units and its unique odd term is -H_3*N*P/3. By section 2, for 0<epsilon<1,

    |F| >= C_(J,eps) (H_3*N)^(1-eps) P^(-eps)
          >= C_(J,eps) (H_3*N)^(1-eps) N^(-2eps).

Absorb fixed powers of three into the constant. This holds even if one or more full words are enormous and even if other monomials cancel. The finitely many terms are indexed by the *base* descriptions, not by the expanded word length.

Specialize to H_3=AN,H_2=BD and F>0. Since 1/3<c/c'<3,

    (4/3)^v > (N/D)/3
             >= (3/2^(3/2))^S / 3
             > (4/3)^(S/6) / 3.

The last comparison follows on raising bases to the sixth power: 729/512>4/3. As (4/3)^4>3, v>S/6-4, giving A>3^-4 N^(1/6). With epsilon=1/50 we obtain

    F >= C_J N^(25/12),   F/g^2 >= C_J N^(1/12),

where g=gcd(c,c')<N. Thus for each fixed compressed budget J the positive gap F/g^2=Delta/g tends uniformly to infinity as S tends to infinity. A consecutive repeated paired record requires Delta/g<=1/5 by the previous note. It follows that only finitely many same-clock motif pairs and contractions can satisfy that requirement at this fixed budget. For each pair the first positive contraction determinant is the only candidate, and it fixes a unique first valley. The exclusion is qualitative (ineffective), not a cutoff for all S, and does not contradict the earlier large-common-content counterfamily. It also covers all motif pairs with bounded expanded label counts, by using singleton powers.

## 4. Multi-motif windows: height and shared-scale gap

**Theorem.** For every fixed J, consider two consecutive identical paired projective windows at distinct normalized states, with fully flanked maximal expansions and single-even runs as in the earlier rigidity theorem. Suppose the sum of the repeat-compressed budgets of all expanding words in both copies is <=J. Then there are only finitely many possible integer initial states of such two-copy windows (uniformly over the lengths and labels of their blocks and contractions). No effective finite set is supplied.

Proof. Write b for the number of expansions per copy, H=min_i y_i for the smallest normalized valley in the first copy. The multipliers of its total affine map, including the final contraction to the first valley of the second copy, are X=3^T,Y=2^L, with T the total odd count including all A contractions. Let lambda=c_i'/c_i=h/k be the common scale of the two records. The positive correction in each expansion gives
     
    lambda/(X/Y) = product_i (1+c_i/(N_i*y_i)),
    0<lambda/(X/Y)-1 <= (2^b-1)/H,

since 0<c_i/N_i<1 and H>=1. This is an exact bound on the homogeneous distortion without assuming that any one expansion is repeated by itself.

Fix any corresponding expansion pair, of common multiplier N_i and carry pair c_i,c_i'. Define F_i=Y*c_i'-X*c_i. It is positive and

    F_i/(X*c_i)=lambda/(X/Y)-1.

Section 3 (with H_3=X,H_2=Y,N=N_i) gives, for every epsilon>0 small enough,

    F_i/(X*c_i) >= C_(J,eps) X^(-4eps),

using c_i<N_i<=X and P<=N_i^2. Together these imply H<=C'_(J,eps) X^(4eps).

For the opposite bound, start at a valley attaining H and follow one full rotated window (suffix of the first copy, prefix of the second). Both copies share all clocks, including contraction lengths. The rotated window has the same total T and uses base descriptions of total budget <=J, by selecting a subset of the two-copy presentation.

Here is an elementary height bound for any legal positive prefix built from such blocks. For raw odd n=6x+1 define L(x)=log_2(6x+2). A complete odd run a has a=v2(n+1)<=L(x). Its next raw odd state has n_next+1 <= (n+1)3^a, so L(next)<=3L(x). A base of ell labels therefore has S_base<=3^ell L(x), as seen by summing the geometric height bounds along its first copy. For a legal repeated base U^t with reduced shift m/q=c_U/(N_U-D_U), positive normalized endpoints x,z,

    D_U^t (q z+m)=N_U^t (q x+m),
    D_U^t divides q x+m <= N_U*(x+1).

Here the first identity follows from affine iteration with the fixed shift, and the divisibility uses coprimality of the two homogeneous coefficients. Thus t*S_base<=t*K_base<=S_base log_2 3+log_2(x+1)<=F_ell L(x), where F_ell=2*3^ell+1. Also L(z)<=L(x)+2t*S_base<=G_ell L(x), where G_ell=1+2F_ell. These constants do not depend on labels or on t. Each contraction A^v decreases the state and requires 4^v to divide its initial normalized peak, hence v<=L(peak)/2. With at most J compressed blocks and at most J contraction clusters, all along the rotated window have height L at most G_J^J L(H). Therefore

    T <= C_J^* L(H),  C_J^*=J(F_J+1)G_J^J,
    X<= (6H+2)^(2C_J^*),
    H>= X^delta/8,  delta=1/(2C_J^*)>0.

Take epsilon=delta/8 in the S-unit lower bound to get H<=C' X^(delta/2). The two height inequalities bound X, ineffectively, solely in terms of J. Hence T is bounded, all expanded words and contraction sequences have finitely many choices, and lambda is determined by their carries. Each such first-copy affine map (X*y+C)/Y with C>0 has at most one initial state solving (X*y+C)/Y=lambda*y. This proves finiteness. A nonrepeating positive orbit can only traverse each of these finitely many initial states once, so infinitely many consecutive equal paired records at distinct states would require unbounded repeat-compressed complexity, even allowing the number and lengths of expanding motifs to vary. This is not a theorem that every divergent orbit or primitive cycle must contain consecutive equal paired records.

## 5. Exact checks and limitations

Run from the repository root:

    python3 experiments/repeat_compressed_gap.py 100 > reproduced.json
    diff -u experiments/repeat_compressed_gap_results.json reproduced.json

Executed all 10,945 expanding words with total odd count <=20 for the sparse carry identity and distinct dyadic valuations; 65,210 legal single-cut redistributions of those words for the exact compressed gcd and g^2<N; 152,096 unordered (304,192 ordered) different two-label pairs with total odd count <=100, zero positive determinants F<=g^2 at the least positive contraction. This strengthens the earlier finite two-label cutoff but is not the ineffective theorem's cutoff. Largest observed gcd 1,853,015,893,884,545.

For 250 distinct paired compressed words built from randomly generated bases/repetition counts (deterministic seed), total odd counts up to 2,142, explicitly expanded the denominator-cleared terms and checked the unique odd pivot, sum identities, P<=N^2 and v>S/6-4. Maximum 12,288 expanded terms. No small determinants or divisibility candidates. This is finite algebra on same-clock words, not an actual repeated-record census. Independently realized 80 arbitrary legal open multi-stretch windows via the complete affine dyadic residue, replayed 3,017 complete raw runs, and checked the exact repeated-base shift divisibility and integer-power height bounds for 479 blocks. Checked 243 multi-stretch determinant pivots for matching-clock motif pairs from these words. The latter are not asserted to be recurrent windows. No actual distinct repeated-record witness was found, and no finite test verifies the ineffective S-unit constants.

No local Lean toolchain or new kernel verification; no manuscript compilation. The critical-dimension and complementary product arguments in the existing manuscript remain independent. The next step is to obtain quantitative control when J itself grows, or an arithmetic reason that an orbit must contain a low-complexity repeated paired window. Fixed-dimensional S-unit estimates cannot simply be invoked uniformly in growing J. The concurrent logarithmic gap gives an effective complementary approach where first labels or common prefixes are long; it is not subsumed by the ineffective threshold here. Neither general scalar cycle nor divergence problem is solved.
