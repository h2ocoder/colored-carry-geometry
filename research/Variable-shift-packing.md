# Projective packing with variable expanding shifts

14 December 2026. Elementary paper proof with finite exact checks. This extends Pooled-anchor-packing.md to varying motif shifts at A/expansion interfaces. Neither scalar problem is resolved. All applications below assume single even runs. No priority claim.

## 1. Transport all shifts to two common projective anchors

Write an expanding motif M of labels a>=2 as F(x)=(Nx+c)/D, N=3^S, D=2^K, and its reduced shift m/q=c/(N-D). Then 1/3<m/q<=1 and gcd(mq,6)=1. The latter follows directly: N-D is prime to six, c is odd (the first term of the composed carry is odd and the subsequent terms even), and c is nonzero modulo three (the last term is a power of two times c_a=3^(a-1)-2^(a-1), nonzero modulo three). Thus reduction preserves these properties. Allow the homogeneous contraction A(x)=3x/4.

For an integral valley y after A^u and before M^t we have U=3^u | y and V=D^t | qy+m. Use the rational coordinate r=qy/m. For a peak y after M^t and before A^u we have U=N^t | qy+m and V=4^u | y. Use r=-qy/m-1. In either case write r=a/b in lowest terms, b>0. Since m is prime to six, the reduction factor is prime to six, and

    U | a, V | a+b, gcd(b,6)=1, b<=m<=q.

Thus both orientations and *different* shifts share two fixed homogeneous forms (a,a+b) on rational coordinates, with no loss of the primary valuations. This includes unrepeated motifs t=1 and does not require a fixed dictionary.

For two distinct rational coordinates a_i/b_i,a_j/b_j, the integer determinant

    Delta_ij = a_i b_j-a_j b_i

is nonzero and divisible by min(U_i,U_j) min(V_i,V_j). For the dyadic part write Delta_ij=(a_i+b_i)b_j-(a_j+b_j)b_i. The two prime powers are coprime. If all rational coordinates belong to an interval of length strictly less than R, then

    0<|Delta_ij|<R b_i b_j.

This is the rational analogue of the shared-difference estimate in the previous packing theorem.

## 2. A denominator-weighted packing bound

Assume b_i<=B and select distinct rational coordinates with P_i=U_i V_i>R B^2. They form a strict antichain in the raw prime-power exponents: comparable pairs would have a shared modulus exceeding R B^2, impossible by the determinant bound. Order them by increasing U, so V strictly decreases. For h>=1 selected coordinates,

    product_i (P_i/b_i^2)
      <= R^(h-1) (U_h/b_h)(V_1/b_1).

Indeed for each consecutive pair, U_i V_(i+1) divides Delta_(i,i+1) and is less than R b_i b_(i+1). Multiply these h-1 inequalities and cancel all internal denominator factors. For h=1 the assertion is equality. This is stronger than simply using B^2 in every cross-modulus estimate. Do not assume the same antichain if only P_i>R b_i^2 individually; unequal denominators invalidate that shortcut. For an explicit abstract anchor counterexample take R=2, r_1=3/1, U_1=3,V_1=4, r_2=81/47, U_2=81,V_2=128. Their distance is 60/47<2, both satisfy P_i>2 b_i^2, yet their exponents are comparable. These are rational anchors, not asserted Collatz interfaces.

## 3. Effective scarcity with slowly growing denominators

Fix a dyadic shell H<=y<2H, H>=1, and allow arbitrary expanding motifs whose reduced shift denominators satisfy q<=Q. The two orientations together have -6H-1<r<6H, hence take R=14H, B=Q. Also U/b<=|r|<=7H and V/b<=|r+1|<=7H.

Fix epsilon>0. Suppose H^epsilon>14 Q^2. Choose one representative per rational coordinate among the exceptional typed interfaces P_i>y_i^(1+epsilon). Applying §2 to these representatives gives

    H^[h(1+epsilon)] / Q^(2h)
      < (14H)^(h-1) * 49H^2.

In particular the number h of *distinct rational coordinates* with an exception satisfies the explicit inequality

    h log(H^epsilon/(14 Q^2)) < log(7H/2).

If Q<=H^delta and 0<=delta<epsilon/2, this gives an eventually bounded number of rational classes, with limit superior at most 1/(epsilon-2delta). For example epsilon=1/4 and delta=1/16 give at most eight rational classes per sufficiently large shell. The displayed logarithmic inequality supplies an explicit threshold; no Subspace Theorem or uncomputed exceptional set is used.

To count distinct typed integer endpoints rather than classes, fix r=a/b. At a valley y=a m/(bq); at a peak y=-(a+b)m/(bq). Since b|m and gcd(m,q)=1, q divides |a| or |a+b| respectively. For each q there are at most floor(Q/b) choices of the multiple m of b, and each (m,q) determines one y of the appropriate type. Hence each class contains at most

    floor(Q/b) * tau(|a|)    (valley),
    floor(Q/b) * tau(|a+b|)  (peak)

distinct typed integer endpoints. Here tau counts positive divisors, and the relevant argument is positive and at most 7HQ. By the elementary divisor bound tau(n)=O_eta(n^eta) for every eta>0, for Q<=H^delta the number of distinct exceptional typed endpoints in a shell is O_(epsilon,delta,eta)(H^(delta+eta)) for every eta>0 (rescale the exponent in the divisor bound). For completeness that bound follows by factoring n: for sufficiently large primes p, e+1<=2^e<=p^(eta e); for each of the finitely many smaller primes, sup_e (e+1)/p^(eta e) is finite. For fixed Q the bound is even O_Q(1) by the finite number of shifts. The new point is pooling a changing dictionary, not a stronger numerical dimer bound.

For a primitive single-even cycle this controls its distinct typed valley/peak visits per shell, provided its expanding stretches admit shifts with the stated denominator restriction. It also applies to distinct typed visits on open trajectories. It is not a proof that arbitrary expanding motifs have small denominators, that a positive fraction of cycle endpoints must be exceptional, or that divergent trajectories hit any exceptional endpoints.

## 4. Rational collisions are real, not an artificial degeneracy

The two motifs B=C2 (shift 1) and C3 (shift 5/11) have actual valley interfaces at y=495 and y=225 respectively with the same transported coordinate r=495. Indeed r is a multiple of 33 and r+1 is divisible by 16, so both admit a preceding A and respectively a following B or C3. Their preceding normalized states are 660 and 300, and their next normalized states are 557 and 380. These are open integral segments, not cycles. Thus one cannot replace the number of rational classes by the number of integer endpoints in the packing proof. The multiplicity factor above is necessary in some form.

## 5. Verification and relation to existing work

Run node experiments/variable_shift_packing.js. Executed the exact JS function underlying this script: 84 motifs (all label words of lengths 1..3 over 2..5, including nonprimitive words), 10,752 CRT-reconstructed actual interfaces, 687,755 direct shortened steps including the collision examples, 195 height shells, 21,121 determinant tests, 19,101 nonempty packing tests (10,443 with at least two points), and zero assertion failures. The packing tests include a separate exhaustive short-interval integer-anchor model (20,480 intervals); the multi-point packing count is not a claim of that many exceptional real Collatz interfaces. Across the actual interface sample, 22 rational classes had more than one distinct integer value, with maximum observed multiplicity four. No asymptotic conclusion is inferred from the sample.

Prior context: the classical rational-cycle formula (Lagarias, Acta Arith. 56, 1990, doi:10.4064/AA-56-1-33-53), and the nonlocal dual-anchor dimer bounds in https://rstation.ai/problems/collatz/papers/190 (21 November 2026). The determinant argument is a standard rational separation / gap-principle mechanism; the specific projective transport here has not been independently checked for priority. The earlier dimer pooled certificate remains sharper for its fixed shifts. No Lean formalization of this theorem was attempted in this iteration.

Next: find an arithmetic restriction on the multiplicity of a projective coordinate along one trajectory, or a decomposition guaranteeing a small reduced denominator at many relevant interfaces. Without either, this is a conditional scarcity result rather than a scalar cycle exclusion.
