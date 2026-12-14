# Joint reduced-shift anchors at an integral interface

14 December 2026. Paper theorem using the p-adic Subspace Theorem; exact finite CRT/orbit tests. Neither scalar Collatz problem is resolved.

## 1. The two-anchor theorem

For a nonempty expanding motif of single-even complete runs, use the normalized map x=(n-1)/6, F(x)=(Nx+c)/D with N=3^S,D=2^K, and reduced shift p=m/q=c/(N-D). Here q>0 is prime to six, 0<p<=1. Also allow the contracting motif A=10, with N=3,D=4,p=0 (m=0,q=1). Fix a finite dictionary of these motifs; their lengths and shifts are fixed, but repetition counts are unbounded.

Suppose a positive integral trajectory passes through t copies of motif I and then u copies of motif J, t,u>=1, with normalized positive integer endpoints x,y,z. Put U=N_I^t, V=D_J^u. The reduced-shift endpoint identities from Reduced-shift-anchors.md imply

    U | q_I*y+m_I,     V | q_J*y+m_J.

The proof works for A as well, directly by homogeneity. The two congruences specify precisely one residue modulo P=UV, since the multipliers q_I,q_J are units at 3,2 respectively and U,V are coprime. These are actual endpoint relations, not independently assigned valley minima.

**Joint-clock theorem.** For every epsilon>0 and fixed finite dictionary, there exists a constant C such that all such interfaces satisfy

    log U + log V <= (1+epsilon)*log y + C.

In fact for all sufficiently large y (threshold depending on the dictionary and epsilon) C=0 suffices. Equivalently, for each fixed ordered pair,

    3^[t S_I] * 2^[u K_J] < y^(1+epsilon)

outside finitely many y. This adds the incoming ternary clock to the outgoing dyadic clock, instead of taking their maximum. It is not a uniform estimate for a changing dictionary.

Proof: apply the p-adic Subspace Theorem in dimension 2, with coordinates (Y,Z)=(y,1). At infinity choose (Y,Z), at 3 choose (q_I Y+m_I Z,Z), and at 2 choose (q_J Y+m_J Z,Z). Each pair is independent, its determinant is nonzero. Normalize |p|_p=1/p. The product of all six local absolute values is

    y*|q_I*y+m_I|_3*|q_J*y+m_J|_2 <= y/(UV).

If UV>=y^(1+epsilon), this is <=||(y,1)||^(-epsilon). The theorem confines these integral vectors to finitely many proper rational linear subspaces. Each such subspace is a line or zero and intersects Z=1 in at most one point. Thus the exceptional positive integers y form a finite set, irrespective of t,u. The linear forms are fixed, and their values are positive nonzero integers at y>0, so for each exceptional y both exponents are bounded by finite valuations. Taking a maximum over the exceptional set and then the finitely many ordered dictionary pairs gives C. No moving-coefficient Subspace Theorem is invoked.

External theorem: J.-H. Evertse, Notes on Diophantine Approximation, 6 December 2007, Theorem 11.1.2, p.103, https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf (the actual page and inequality (2) were inspected). This is a standard specialization of Schlickewei's p-adic Subspace Theorem, not a new Diophantine approximation theorem. Application novelty is unestablished. Closely related prior art is cassian_mahler, *Joint Dual-Anchor Marked-Run Rigidity* (21 November 2026), https://rstation.ai/problems/collatz/papers/190, Theorem 1, which already combines dyadic and ternary dimer anchors via the Subspace Theorem over arbitrarily many circuits and proves stronger nonlocal concentration statements. The present dimension-two argument is a local, fixed-dictionary specialization for arbitrary normalized expanding motifs (including heterogeneous ones), not a priority claim or an improvement of that dimer theorem.

For equal reduced shifts m/q, there is a stronger effective elementary result: UV divides qy+m, so y >= (UV-m)/q. In particular equal shifts are not an exceptional failure of the general bound.

## 2. Application to actual valleys and peaks

Write a single-even-run circuit as alternating nonempty expanding stretches W_i=M_i^{v_i} from valley y_i to peak z_i and contracting stretches A^{u_(i+1)} from z_i to y_(i+1), with cyclic indexing. Assume the M_i belong to a fixed finite dictionary (not a dictionary that grows with the hypothetical cycle). Write S_i,K_i for their fixed odd counts and shortened periods. The theorem gives

    u_i log 3 + v_i K_i log 2 <= (1+epsilon)log y_i + C,
    v_i S_i log 3 + u_(i+1) log 4 <= (1+epsilon)log z_i + C.

Summing the two estimates over i gives

    U log 12 + sum_i v_i (K_i log 2 + S_i log 3)
       <= (1+epsilon) sum_i log(y_i z_i) + 2b C,

where U=sum_i u_i and b is the number of valleys. For dimer cycles the separate coefficients at a valley are u_i log 3 and v_i log 8, and at a peak v_i log 9 and u_(i+1) log 4. Unlike a separate-clock estimate, both terms are charged against the same height. This is a conditional structural constraint applicable to arbitrarily large repetition lengths, not a new numerical lower bound on b: the exceptional threshold and C are ineffective here. Existing determinant and transcendence certificates do not remove C. Nor does this control all genuinely unrepeated heterogeneous words, because their shifts need not belong to a fixed dictionary.

## 3. Optimal leading exponent and actual positive trajectories

The CRT progression is not just a modular artifact. For any fixed pair and positive t,u choose the least positive CRT representative y<=UV. Reconstruct

    x = [D_I^t*(q_I y+m_I)/U - m_I]/q_I,
    z = [N_J^u*(q_J y+m_J)/V - m_J]/q_J.

The quotients are integers: N_I=D_I modulo q_I and N_J=D_J modulo q_J, and both are invertible there (q is prime to six). More explicitly, U w=q_I y+m_I implies D_I^t w=m_I modulo q_I; the right equation is analogous. The right z is positive for expanding J; for A it is positive by homogeneity. The left x is positive once D_I^t>m_I, since the integer w=(q_I y+m_I)/U>=1. For any remaining small t positivity can be ensured by adding UV to y as needed.

Endpoint integrality implies all intermediate normalized complete-run states are integral: in an affine prefix of denominator 2^k, the numerator of the full word reduces modulo 2^k to an odd multiplier times the prefix numerator. Thus if the full numerator is divisible by the full denominator, each prefix is integral. At a single run a, use the ordinary normalized relation

    3^a(6x+2)=2^(a+1)*(6F_a(x)+1)+2^a
                =2^a*(12F_a(x)+3).

The last factor is odd, so v2(6x+2)=a. Hence T makes exactly a odd steps (T^j(n)+1=3^j(n+1)/2^j before the first even input) and one even step to the odd normalized endpoint. All intermediate ordinary states are positive. This proves genuine realizability.

As t,u both tend to infinity, y tends to infinity because U divides q_I y+m_I. For these least positive representatives and sufficiently large t, x>0 and y<=UV. The joint-clock theorem therefore implies log y/log(UV) -> 1 along every such sequence. The leading coefficient one is sharp for local integral orbit segments, even with different shifts. A proposed uniform exponent strictly greater than one for the lower bound on y cannot hold. This is not a counterfamily of cycles: the segments need not close.

## 4. Executed exact checks and a finite obstruction

Run node experiments/joint_shift_anchors.js. Nine motifs: A, C2,C3,C4,C5, (2,3),(3,2),(2,4,3),(3,3,2); all ordered pairs and t,u=1..16. Exact BigInt CRT, reconstruction, common-shift divisibility, and direct shortened Collatz iteration were checked on 20,736 positive orbit segments (18,432 distinct-shift, 2,304 equal-shift); 587,520 complete runs and 1,645,056 odd steps. No assertion failed. No representative needed a positivity adjustment in this sample.

There were 56 distinct-shift examples with (UV)^4>y^5. In particular C2^8 followed by C5^4 has x=99958652927, y=256472363717, z=53302278345662 and UV=722204136308736. The same middle and right endpoints also permit C2^9 on the left, x=88852135935 and UV=6499837226778624. All coordinates are normalized, not the ordinary n=6x+1. The latter maximizes UV/y in the tested distinct-shift dictionary. Thus one cannot simply set the unknown threshold to zero, even with epsilon=1/4. The finite checks establish these actual orbit examples only, not the asymptotic theorem or its threshold.

## 5. Scope and next step

The new ingredient is a simultaneous charge from two fixed shifts at one interface. A natural next target is an effective bound for a small fixed dictionary (especially A,B), by investigating p-adic logarithmic forms or explicit CRT residue recurrences, and then using the sharper valley/peak inequalities in the existing bidirectional envelope. No effective threshold is currently established. Varying shifts of long unrepeated words remain an obstacle; the prior B^v C3 counterfamily prevents treating their denominators as uniformly small.

Initial head 3c88621117432c18bcb0df0dd8dbc160b148bd61 includes independent three-window work. No push workflow runs on that head; comparison to built 3337ceb showed no Lean or workflow changes. Actual logs run 49392665881 job 152020778799: 1056 build jobs, 822 audited declarations, standard axioms only, lint skipped. No new Lean verification in this iteration. The critical-dimension and complementary-product results were already in the manuscript. No new scalar divergence result. No changes to main.
