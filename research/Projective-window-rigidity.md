# Maximal projective interfaces, carry content, and repeated windows

14 December 2026. Elementary paper proofs; exact finite tests below. This is a refinement of [Variable-shift packing](Variable-shift-packing.md), not an unconditional cycle exclusion. All results concern positive normalized single-even-run segments with the stated maximality hypotheses.

## 1. Recover the arithmetic clocks exactly

Let A(x)=3x/4 and let M be a nonempty word of expanding complete runs C_j, j>=2. Write M(x)=(Nx+c)/D, N=3^S, D=2^K, p=c/(N-D)=m/q in lowest terms. As before 1/3<p<=1 and c,m,q are prime to six. At a valley y after A^u and before M, and at the subsequent peak z=M(y) before A^v, put

    r_y=y/p, r_z=-z/p-1.

Assume both contractions are maximal, with expansion on their other sides (and all indicated runs are genuine complete single-even runs). The peak starting A^u is nonzero modulo 3, because every C_j with j>=2 has output 2 mod 3. The valley ending A^v is odd, since the next odd run has length at least two. Consequently v3(y)=u and v2(z)=2v. From D(qz+m)=N(qy+m), qy+m is a 3-adic unit (y divisible by 3) and qz+m is a 2-adic unit (z even). Thus

    v2(qy+m)=K,   v3(qz+m)=S.

Write either projective coordinate as a/b with b>0, gcd(a,b)=1. Reduction cancels no factors 2 or 3. Hence the clocks at fully flanked maximal interfaces are exact:

    valley: v3(a)=u, v2(a+b)=K;
    peak:   v3(a)=S, v2(a+b)=2v.

For an individual valley only its preceding contraction must have an expansion before it and the following expanding word must end at a peak with A next; for the individual peak the expanding word must begin at a valley after A and the following contraction must end at a valley with expansion next. These are the four-block conditions in the experiment. In particular a collision of maximal valley coordinates fixes u and K; a collision of maximal peak coordinates fixes S and v. The earlier B/C3 collision was for open, not necessarily maximal, motifs and does not contradict this stronger conclusion.

## 2. Paired projective windows and scaling

Consider a window of consecutive fully flanked maximal expanding stretches, with their intermediate maximal contractions. Record both projective coordinates of each expanding stretch. If two windows have the same record, each corresponding expansion has the same S,K by section 1 (alternatively the pair gives -r_z/(r_y+1)=N/D). Each corresponding intermediate contraction has the same length by the exact peak clock. The number of possible words with these S,K is at most

    binom(E+ell-1,ell-1),  ell=K-S, E=3S-2K,

since writing the ell labels as 2+e_i gives a weak composition of E. In particular an all-B block or a one-token expansion cannot have a different word with the same S,K.

The paired coordinates give the actual endpoint ratio z/y=(-r_z-1)/r_y. The contraction between consecutive pairs has a fixed ratio 3^v/4^v. Therefore any two realizations of the record differ by a single rational scale lambda>0 on **all** their normalized endpoints. Their carries satisfy c'_i=lambda c_i, by D_i z_i-N_i y_i=c_i with N_i,D_i fixed. Their shifts likewise satisfy p'_i=lambda p_i.

Write lambda=h/k in lowest terms. The positive carries are prime to six, so h,k are prime to six, and

    k | gcd_i c_i,    h | gcd_i c'_i,    1/3 < lambda < 3.

If lambda!=1, both h and k are at least five: neither can be 1, because a nontrivial positive integer prime to six is at least five, and the ratio and its reciprocal are strictly less than three. In particular **a paired projective window whose carry content gcd_i c_i is one is injective** among integral realizations. The same holds if any corresponding expansion word is unique at its S,K (then its nonzero carry fixes lambda=1). More generally, for g=gcd_i c_i every scale is of the form j/g with j positive, prime to six, and g/3<j<3g; the shift bounds can further shrink this interval. This is a bound on possible scales, not a bound independent of the window.

## 3. Repeated paired patterns have an exponential carry-content cost

Suppose the same nonempty paired record occurs L>=2 times consecutively on a single trajectory, with all connecting contractions maximal as above. A full record determines every ratio z_i/y_i and the connecting contractions, including the last contraction to the first valley of the next copy (its length is the exact last peak clock). Thus the ratio of initial valley heights in successive copies is a single fixed rational lambda=h/k. By section 2 the corresponding carries and all normalized endpoints in copy j are lambda^j times those in copy zero (0<=j<L).

If the underlying orbit is nonperiodic, or if the copies begin at distinct states in a primitive cycle, lambda cannot equal 1. Then h,k>=5, prime to six. Let g_0 and g_(L-1) be the carry contents of the first and last copies. Integrality of the carries implies

    k^(L-1) | g_0,    h^(L-1) | g_(L-1),

and therefore

    min(g_0,g_(L-1)) >= 5^(L-1).

Also 1/3 < lambda^(L-1) < 3 from the shift bounds. In particular any primitive cycle containing two consecutive copies must pay at least one nontrivial prime-to-six carry divisor in each copy. A copy with carry content one (or a uniquely determined motif such as B^v) cannot repeat at distinct states.

For a primitive cycle of b expansion/contraction circuits, its cyclic paired projective word has minimal period b: a smaller period d|b would give a constant positive scale between copies and lambda^(b/d)=1 on return. Thus lambda=1, contradicting primitivity. This does not establish injectivity of individual coordinates on a cycle. For an eventually single-even divergent positive orbit an eventually periodic paired record is also impossible: bounded projective valley coordinates give bounded integral valleys since p<=1, forcing a repeated scalar state. Neither result shows that an arbitrary orbit has a repeated record.

## 4. Maximal paired collisions really occur

The two words C_3 C_2 and C_2 C_3 have N=243, D=128 and respective carries 61,67, shifts 61/115 and 67/115. Direct shortened iteration from the actual scalar seeds 65492203 and 47956039 gives complete run labels respectively

    2,1,3,2,1,2
    3,1,2,3,1,3

with every intervening even run exactly one. The central expanding words are fully flanked by maximal A contractions. Their normalized valleys are 9209841 and 10115727; their peaks are 17484308 and 19204076. Both have projective pair (17362815,-32962221). The distinct scale is 67/61, precisely reflected in the carries. This explicitly refutes universal injectivity even for both endpoints together. They are two open segments; no claim is made that these two visits lie on a single orbit.

## 5. Executed finite checks

Run node experiments/projective_orbit_collisions.js 1000000. Output in [projective_orbit_collisions_results.json](../experiments/projective_orbit_collisions_results.json). All arithmetic is BigInt; the run cap throws on exhaustion. For scalar seeds 1..1000000, scanned 21,789,169 complete odd/even runs (including runs not satisfying single-even hypotheses), with 116,775 qualifying typed interface visits and 233,550 exact valuation assertions. Shared tails were intentionally counted as visits, not independent samples. Among 3,152 distinct rational coordinate classes there was one cross-seed distinct-value collision pair at a peak (-98901, normalized peaks 52460 and 57620). No seed in the sample visited two distinct values with the same typed projective coordinate, even allowing different single-even segments in its trajectory. This is only a finite observation.

There were 14,475 fully flanked paired edge visits (530 distinct paired classes) with exact affine and projective identities and comparison of S,K and scale against previous visits. No distinct-value paired collision occurred in that seed range. The explicit larger two-seed witness was separately executed and verified. No assertion failures in the final run. This does not test the exponential content inequality on actual repeated distinct-state paired windows, because none were found. The first exploratory script had a silent return at its odd-run cap; changed it to throw and reran the full million-seed check successfully.

Classical context: Lagarias, The set of rational cycles for the 3x+1 problem, Acta Arith. 56 (1990), doi:10.4064/AA-56-1-33-53; the affine-word and fixed-cycle identities are classical. The exact content and repetition constraints here are specialized consequences of the normalized projective representation. No independent novelty or optimality claim.

Next: use the exact clocks and carry-content obstruction to bound the number of repeated paired *subwindows* in a primitive cycle; in particular seek a deterministic upper bound on carry content across adjacent heterogeneous stretches. The explicit collision shows that a purely local paired-coordinate injection is insufficient. The small-denominator condition from variable-shift packing is not removed. Neither scalar problem is resolved.
