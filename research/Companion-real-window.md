# Real companion window and explicit unbounded height

Paper proofs, December 2026. Write Omega for the classical 2-adic parity-complement autoconjugacy. All inequalities in this note refer to ordinary real values of rational companions, not to a real embedding of general 2-adic integers.

## 1. Complete classification of the negative unit window in the trivial basin

Let B be the set of positive integers known mathematically to reach {1,2}, i.e. the actual trivial basin, without assuming B is all positive integers. Then

    {n in B : -1 < Omega(n) < 0}
      = {2^m : m>=3} union {3*2^m : m>=0} union {5*2^m : m>=0}.

All three displayed families really belong to B. By the preceding clock note, every n in B outside {1,2,4} passes through 8, and Omega(8)=-1/9. The predecessors of a positive x are the even predecessor 2x and, precisely when x=2 mod 3, the positive odd predecessor (2x-1)/3. Put z=-Omega(x). Under these two backwards moves z becomes respectively (2z+1)/3 or 2z. Both preserve positivity and the closed ray z>=1. Consequently, to reach a node with z<1, every ancestor along the backwards path from 8 must also have z<1. Within 0<z<1, both maps strictly increase z, and an odd predecessor can stay in the window only when z<1/2.

At 8, z=1/9. One even predecessor gives 16 with z=11/27, but 16 has no odd predecessor (1 mod 3). The next even predecessor 32 has z=49/81>1/2, and further even predecessors remain above 1/2. Thus the even branch consists solely of the powers of two in the window.

The odd predecessor of 8 is 5 with z=2/9. Its even predecessor 10 has z=13/27 and no odd predecessor (1 mod 3); the next 20 has z=53/81>1/2. Hence the even branch of 5 is solely 5 times powers of two. Its odd predecessor 3 has z=4/9; neither 3 nor any even multiple of 3 has an odd predecessor. This exhausts the backwards tree restricted to z<1. Conversely every listed node stays in the window under the even predecessor map and reaches 8 or the cycle. The families are disjoint, and their counting function for X>=8 is

    floor(log_2 X)-2 + 1+floor(log_2(X/3)) + 1+floor(log_2(X/5)).

In particular this part of the basin has zero natural density. The restriction to B is essential: this argument says nothing about real companion values in the basin of a hypothetical nontrivial cycle.

## 2. A constructive obstruction to uniform real height bounds

For j>=1 set m=3^(j-1). Then 3^j divides 2^m+1: induct from 2=-1 mod 3, and if A=-1 mod 3^j then A^3+1=(A+1)(A^2-A+1) is divisible by 3^(j+1), since the second factor is divisible by 3.

Define

    n_j = 2^j (2^m+1)/3^j - 1.

The j successive formal inverse odd steps from 2^m all produce positive odd integers (at depth i their value plus one is 2^i(2^m+1)/3^i). Thus T^j(n_j)=2^m and every n_j is in B, unconditionally. The companion inverse on each of those steps is multiplication by two, giving

    Omega(n_j)=2^j(2^m/3^(m-1)-1).

For j>=3, m>=9, so 2^m/3^(m-1)<1/2 and Omega(n_j)<-2^(j-1). In fact Omega(n_j)/2^j tends to -1. Thus real companion values are unbounded below even in the ordinary basin. The previous power-of-two examples already disproved uniform full-denominator bounds; this family independently disproves a uniform real-magnitude bound. Neither obstruction applies directly to the invariant prime-to-three denominator part r, which is 1 on this entire family.

## 3. Executed checks and limitations

Run python experiments/companion_real_window.py. Actual local exact Fraction/integer execution with default arguments verified all 50,000 positive seeds reached {1,2} (79,255 memoized inverse transitions), and exactly 42 fell in the negative unit window. No unresolved seeds or failed assertions. Separately checked j=1 through 9 in the explicit family, including a 6,556-bit starting value with companion floor -512 at j=9. See the committed JSON output. No real approximations are used in the experiment.

Prior art: Monks–Yazinski, The autoconjugacy of the 3x+1 function (2004), DOI 10.1016/S0012-365X(03)00125-0, and Edgington, The autoconjugacy of a generalized Collatz map (arXiv:1206.0553), establish the parity-complement framework and discuss real behavior. The identities here follow from its elementary inverse branches; novelty has not been established.

This is a limited structural classification and a counterexample family to naive height strategies, not evidence for absence of a nontrivial cycle or divergence. The new Lean GlobalClock module concerns the different, global three-primary numerator clock and conditional basin criterion; the real-window statements here are paper proofs. Check the actual CI result in STATUS.md before describing the new module as verified.
