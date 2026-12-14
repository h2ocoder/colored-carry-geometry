# Effective pooled joint-anchor packing

14 December 2026. Elementary paper proof and exact finite certificate; not Lean-verified. This complements Joint-shift-anchors.md by bounding the total exceptional charge, without pretending to compute the ineffective pointwise Subspace Theorem threshold.

## 1. An interval packing lemma

Fix two affine forms q_3*y+m_3 and q_2*y+m_2, with q_3 prime to 3 and q_2 prime to 2. Let distinct integers y in a half-open interval of positive integer length L carry assigned powers U_y of 3 and V_y of 2 dividing the respective forms. Powers 1 are allowed. No orbit assumption is necessary. Put U_* = max U_y, V_* = max V_y, and P_y=U_y V_y.

For every nonempty finite collection, with r elements,

    product_y max(1,P_y/L) <= max(1,U_* V_*/L),
    product_y P_y <= L^(r-1) U_* V_*.

Proof. For distinct y,z the integer |y-z| is divisible by min(U_y,U_z)*min(V_y,V_z), by subtracting the fixed forms and using coprimality. Hence that product is < L. Restrict first to the points with P_y>L. They form a strict antichain in the two exponents, since comparability would imply a shared modulus > L. In order of increasing U_i, their V_i strictly decrease. If there are h>=1 such points, then

    product_(i=1)^h U_i V_i
      = U_h V_1 * product_(i=1)^(h-1) U_i V_(i+1)
      <= U_* V_* L^(h-1).

In fact each intervening factor divides |y_i-y_(i+1)|, a potentially sharper bound. Divide by L^h for the first assertion; if h=0 both sides of that assertion are >=1 and the left is 1. Multiply by the remaining P_y<=L for the second assertion when h>=1. If h=0, bound one P_y by U_*V_* and all other factors by L. This proves both assertions with no transcendence input.

## 2. Application to fixed dictionaries and dimer cycles

For a fixed ordered pair of motifs in Joint-shift-anchors.md, use their incoming ternary and outgoing dyadic anchor forms. On a dyadic shell H<=y<2H, H=2^j, set L=H. Then

    sum_y log^+(U_y V_y/y) <= log^+(U_*V_*/H).

For expanding single-even motifs and A, q_i*y+m_i<=2H(q_i+m_i); thus the right side is at most log H+log(4(q_I+m_I)(q_J+m_J)). This is an explicit pooled excess budget, uniform in repetition lengths; with multiple ordered pairs apply the lemma separately to each pair. The number of points with P_y>y^(1+epsilon) is bounded by this budget divided by epsilon log H for H>1. This does not bound the highest shell containing an exception and does not replace the ineffective pointwise result.

In the normalized dimer map A(x)=3x/4, B(x)=(9x+1)/8, a valley y after A^u and before B^v has anchors U=3^u | y, V=8^v | y+1; a peak z after B^v and before A^w has U=9^v | z+1, V=4^w | z. For actual maximal stretches in a positive primitive dimer cycle the contracting cofactor a satisfies a=5 mod 6 (see Coherent-valley-propagation.md): the output of B is 2 mod 3 and the valley before B is odd. Therefore in either orientation one anchor is <= (2H-1)/5 and the other <=2H. In a single shell and orientation,

    U_* V_* < 4 H^2/5,
    sum log^+(P_y/y) <= log^+(4H/5).

In particular at most three distinct valleys and at most three distinct peaks can have P_y>y^(5/4) in any shell H>1. This follows by applying the interval lemma to four such points, whose product would exceed H^5, but would be strictly less than (4/5)H^5.

For a primitive cycle with b contraction clusters, all its valley states are distinct and all its peak states distinct (indeed all ordinary states in one primitive period are distinct). Write L_y=1+max(y_i)-min(y_i), M_y=max(y_i), and similarly L_z,M_z. If s and k are the total odd count and shortened period, then the exact total of the anchor charges is s log3+k log2: each A contributes log3+log4 and each B contributes log9+log8. Applying the second packing inequality separately gives

    s log3+k log2
      <= (b-1) log(L_y L_z)
         + log[M_y(M_y+1) M_z(M_z+1)/25].

Also k log2>s log3 on a positive cycle. This is an effective range-period necessary condition. It is not a new numerical lower bound for b: the range can grow with the itinerary and the previous multiplier and propagation machinery does not uniformly control this term. A narrow-range estimate may also be dominated by elementary expansion/contraction bounds.

## 3. Combining the two orientations by reflection

There is a sharper uniform shell bound for the dimer dictionary, even without maximality of the surrounding stretches or the cofactor restriction. Map a valley y to w=y and a peak z to w=-z-1. In both cases the corresponding anchors now obey U|w and V|w+1. The signed coordinates are distinct for distinct typed endpoints (one value and one orientation), and all for a fixed positive shell lie in [-2H,2H), a half-open interval of length 4H. Also U<=2H, V<=2H, because each divides one of the original positive endpoint or endpoint+1. If five typed endpoints in that shell have P>endpoint^(5/4), then the interval product bound gives

    H^(25/4) < product P <= (4H)^4 (2H)^2 = 4^5 H^6.

This is impossible for H>=2^40. For the remaining shells j=0,...,39, enumerate all power pairs U=3^u,V=8^v or U=9^v,V=4^u (u,v>=1), bounded above by 2H, with (UV)^4>H^5. The unique CRT class is computed exactly. Since UV>H, at most one representative is in [H,2H). Recompute maximal powers for each representative and retain it precisely when (UV)^4>endpoint^5, deduplicating by signed coordinate. This is exhaustive for these finite shells, not a sample. The executed certificate found at most one such typed endpoint per shell in j<40.

**Theorem.** In every dyadic shell, there are at most four distinct typed positive dimer endpoints with simultaneous charge P>endpoint^(5/4), regardless of exponent size. This includes open trajectory segments and all primitive dimer-cycle interfaces. It is an effective count, not an effective final exceptional height. The same reflected argument bounds the pooled excess relative to 4H instead of H; separate orientations can have sharper constants for individual small shells.

## 4. Executed experiments

Run:
    
    node experiments/pooled_anchor_packing.js
    node experiments/reflected_anchor_packing.js

Both functions were executed in JavaScript BigInt before writing the identical source and JSON outputs. The first enumerated 59,351 CRT exponent pairs across 192 orientation-shell combinations (j=1..96), found 1,539 distinct endpoints with joint modulus >H, and replayed 45,299 actual complete runs by direct shortened Collatz steps. An independent exhaustive scan of 65,532 small positive values agreed exactly with the CRT enumeration. 887 endpoints passed the necessary contracting-cofactor filter a=5 mod6; this is not a claim that all extend to a maximal dimer circuit. Seven typed endpoints violated the zero-constant quarter-power inequality; three passed the cofactor filter. The pooled inequalities and all replay assertions passed.

The second function enumerated 34,322 exponent pairs in 97 combined shells, found seven quarter-power exceptions and a maximum of one per shell, both below j=40 and in the tested extension to j=96. It checks the reflected common residue property on any same-shell pairs. The finite range j<40 is the only part required by the theorem; j=40..96 is exploratory. The seven exceptions are recorded in the JSON. In particular y=1215 at a valley with U=243,V=64 satisfies the cofactor filter and violates P^4<=y^5. The actual adjacent open runs exist, but the full maximal cycle condition is not verified for that endpoint. A bound of one per shell is not proved in general; do not extrapolate the observed count.

## 5. Prior work and limits

The fixed-form gap argument is elementary CRT; literature priority is not established. Compare the substantially stronger nonlocal, but differently formulated, marked-run and quantitative subspace-theorem bounds of cassian_mahler, Joint Dual-Anchor Marked-Run Rigidity, rStation 190 (21 Nov 2026), https://rstation.ai/problems/collatz/papers/190. Those count bins of dimer lengths across trajectories, not the local typed endpoint shells counted here. We make no claim of improvement of their global cycle results. Direct literature searches did not locate an identical interval-product lemma, which is not evidence of novelty.

Initial branch head 84bdb72: comparison with built 3337ceb showed no Lean/workflow source differences. Actual run 49392665881 job 152020778799 logs: 1056 build jobs, 822 audited declarations, standard axioms, lint skipped. No new Lean verification. Critical-dimension and complementary rational product theorems already in manuscript. No new scalar divergence proof or numerical cycle-count exclusion. Next: formalize the elementary antichain product lemma, investigate pooling variable shifts via common residue classes, and test range-period constraints against actual multi-valley propagation. Main untouched.
