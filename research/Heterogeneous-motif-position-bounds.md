# Repeated heterogeneous motifs and position-sensitive cycle bounds

14 December 2026. Paper proof plus executed exact arithmetic certificates. Extends [Repeated-expansion-blocks.md](Repeated-expansion-blocks.md) and [Sparse-expansion-defects.md](Sparse-expansion-defects.md), preserving the single-even-run restriction and their external inputs. No novelty or kernel-verification claim.

## 1. Whole-motif arithmetic clock

Normalize minima as n=6x+1, x>0. Let M be any nonempty word of complete expanding runs C_a=1^a0, a>=2. It may have arbitrarily many distinct labels, arbitrary length, and contain B=C_2. If its odd count is S and its total shortened length is k, its normalized affine map is

    F_M(x)=(Nx+c)/D, N=3^S, D=2^k, L=N-D>0, 0<c<=L.

The inequality on c follows from the convex-combination formula for effective shifts of expanding maps: F_a(x)=r_a x+(r_a-1)p_a, 0<p_a<=1. Write p=c/L. Suppose M is repeated t times (t>=2), with integral positive start x and end z. Then

    D^t(Lz+c)=N^t(Lx+c),     D^t | Lx+c,
    2^(tk)<=Lx+c<=3^S(x+1).

The last divisibility uses gcd(D,N)=1. Thus, with H(x)=log(6(x+1)), eta=log_2(3)<8/5 and Q=tS,

    (t-eta)S log2 <= H(x),
    H(z) <= H(x)+t log(N/D) <= H(x)+(eta-1)Q log2.

The first bound uses k>=S. The same proof allows the stronger motif-specific charge q=t/(t*k/S-eta), but we use uniform constants here. In particular

| Repetition count | q for Q log2 <= q H(x) | h for H(z)<=h H(x) |
|---|---:|---:|
| t>=2 | 5 | 4 |
| t>=3 | 15/7 | 16/7 |
| t>=8 | 5/4 | 7/4 |

No assumption on the motif complexity is needed; the number of labels, their magnitudes, and the number of alternations internal to the motif can all grow. The t>=3 and t>=8 constants match the earlier identical-label result. For t=2 the earlier single-label proof used a first-token clock which does not bound the total odd count S of a heterogeneous motif. The stronger constants 15/7 and 16/7 for arbitrary t=2 were not proved here; the finite sample did not find a counterexample to them. For t=1 the repeated-word inequality does not give any such uniform motif-independent charge (t-eta<0); we do not assert a bound on an arbitrary unrepeated expanding word.

For reproduction, solve Lx+c=0 mod D^t (L is odd), taking the least positive residue. The resulting endpoint is integral: the full affine numerator has denominator D^t, and multiplying it by L leaves an integer divisible by D^t via the shifted identity. Every complete-run prefix is integral as well, since in the full affine numerator the prefix numerator is multiplied by an odd suffix multiplier, plus a term divisible by the prefix denominator. Thus reduction modulo that power of two forces prefix integrality. For each normalized run with endpoints n=6x+1 and n'=6y+1, the affine equation implies 3^a(n+1)=2^a(2n'+1), so v2(n+1)=a and the actual shortened odd run ends at 2n', followed by exactly one even step. The experiment checks the actual parity steps, not just the affine formulas.

## 2. Retain defect positions in the bidirectional bound

For a hypothetical nontrivial positive integer cycle with every cyclic even run single, use the existing decomposition into b expanding stretches W_i alternating with maximal A=C_1 contraction stretches. Index a minimum valley first, H_*=H(y_min). Suppose each W_i can be partitioned into B chains and exceptional blocks of the form M^t as above. There are at most d exceptional blocks in total. These need not be maximal and may contain B internally. Insert empty B chains where necessary so that a stretch with d_i exceptional blocks has precisely d_i+1 B slots in alternating order. Empty slots incur harmless upper-bound charges. Use any common valid (q,h) for the exceptional blocks. The same proof applies with the earlier constants for single higher tokens and repeated identical-label blocks.

Let mu=log_8(9), nu=log_3(4). The earlier B chain clock gives v log8<=H(start) and H(end)<=mu H(start). Backwards across each A stretch, integrality gives H(peak)<=nu H(valley); expansions decrease height backwards. Forward contractions never increase height.

For a B slot in W_i with p preceding exceptional blocks in cyclic order from the minimum valley, the number of preceding B slots is exactly i-1+p. Thus its start height is at most H_* times

    f(i,p)=min(mu^(i-1+p)*h^p, nu^(b+1-i)).

For an exceptional block immediately after this B slot, its start height is at most H_* times

    g(i,p)=min(mu^(i+p)*h^p, nu^(b+1-i)).

These envelopes retain the position of the defect and do not multiply the backwards bound by a forward penalty. They are valid even for empty B slots. Let V count B tokens outside the exceptional blocks and Q count all odd steps inside them. The exact cluster multiplier product and y_min>=15 imply, as before,

    0<Lambda<min(b/y_min,P/15), U log(4/3)=P+Lambda,
    P<=V log(9/8)+Q log(3/2),
    U<V/2+2Q, s=U+2V+Q<5V/2+3Q,

where P is total expanding log slope and U total A length. Using log8>2 and log2>2/3, each B slot contributes at most (5/4)f(i,p)H_* to the upper bound on s, and each exceptional block contributes at most (9/2)q g(i,p)H_*.

A decomposition corresponds to a monotone grid path from (1,0) to (b,d'): the horizontal step (i,p)->(i,p+1) represents an exceptional block, and the vertical step (i,p)->(i+1,p) finishes a stretch. Each visited grid node represents one B slot. The total weight consists of node weights (5/4)f(i,p) and horizontal edge weights (9/2)q g(i,p). Define K_pos(b,d;q,h) as the maximum weight of such a path ending at (b,d). We have proved

    s < K_pos(b,d;q,h) H_*.

This holds for d'<=d, since a path with fewer exceptional blocks can be extended horizontally in the last row, keeping all earlier weights and adding nonnegative weights. Also K_pos is nondecreasing in b: appending a row increases each backward cap of the original path, leaves its forward factors unchanged, and adds a node. Thus binary search in b is justified. The maximum is computed exactly by an O(b*d) dynamic program, maximizing over the two possible predecessor paths at each node. Unlike the prior global-G bound, an exceptional block placed late cannot inflate forward heights in earlier stretches; the backward cap is retained throughout.

## 3. Effective exclusion

Reuse the determinant-gap/transcendence implication proved in Sparse-expansion-defects.md: b<=705 and s<K H_* with K<=4*10^15 is impossible for a nontrivial positive integer cycle. It uses the published Bařina verification through 2^71, the two explicit determinant brackets there, and Rhin's bound quoted by Simons–de Weger. Those external results were not reproduced. The new script repeats all bracket and tail arithmetic, with rational upper bases mu<317/300 and nu<631/500. It evaluates the grid weights using a common denominator 1500^b*(300*h_den)^d and an extra weight scale 4*q_den. This is an exact upper bound for K_pos, not a floating-point estimate.

Minimum b for cycles admitting a decomposition with at most d exceptional blocks (raw certificate, before combining with general b>=165):

| d | arbitrary motifs t>=2 | arbitrary motifs t>=3 or constant-label blocks t>=1 | arbitrary motifs t>=8 | singleton higher tokens |
|---:|---:|---:|---:|---:|
|0|706|706|706|706|
|1|706|706|706|706|
|2|680|700|706|706|
|5|601|652|676|684|
|10|470|572|620|637|
|15|340|492|565|589|
|20|209|412|509|541|
|30|132|252|397|446|
|40|128|138|286|351|

Take the maximum of these bounds and 165 for the single-even-run class. For comparison, the previous constant-label arbitrary-multiplicity bound gave b>=286 at d=20; the position-sensitive bound now gives b>=412 and applies also to arbitrary triply repeated heterogeneous motifs. The previous t>=8 bound at d=20 was b>=415, now b>=509 for arbitrary motifs. One exceptional repeated heterogeneous motif, even with only two copies, permits no b<=705. This does not bound the number of motifs needed to describe arbitrary words.

## 4. Executed checks and research status

Run node experiments/motif_position_bound.js. The identical saved JavaScript function executed with BigInt: 331 heterogeneous motifs, 2979 repeated blocks, 66474 actual complete runs, and 993 t>=8 blocks. Tested all heterogeneous words of lengths 2..4 over labels 2..5, plus seven longer-label examples, with t=2..10. All required assertions passed. No failures of the stronger (15/7,16/7) pair were found in this sample; this is not a universal result for t=2. The dynamic program matched independent exhaustive enumeration on 120 small grids (1844 allocations), and 532 exact grid evaluations supported the threshold and next-boundary tests. All bracket and tail assertions passed. An initial floating-point exploratory DP gave the same table, but only the exact certificate is used as evidence.

Repeated-word affine divisibility is prior art (rStation Collatz paper 161, section 4, https://rstation.ai/problems/collatz/papers/161); bidirectional dimer height bounds and the determinant inputs are also prior art, as documented in the earlier notes. The contribution here is the uniform heterogeneous-motif charge with explicit repetition-dependent constants and exact position-sensitive maximization of the resulting upper envelope. No priority claim is established.

Initial branch head 4de97936; actual CI run 49373033286, job 151950733894, at 587d279 reread: 1054 build jobs and 792 audited declarations with standard allowed axioms; lint skipped. No push workflow runs on initial head and no Lean/workflow differences from 587d279 to it. The concurrent paired-window power-saving theorem and critical-dimension/complementary-product results are preserved; no new Lean proof or manuscript compilation in this pass. Neither general scalar problem is solved, and no new scalar divergence result is claimed.

Next: improve the t=2 motif clock using the joint prefix/carry congruences, or charge non-repeated words via a small number of distinct arithmetic anchors; arbitrary even-run lengths and unbounded motif complexity still require independent ideas. Do not assume a small alphabet implies a small motif decomposition. Position-sensitive DP can also accept individual (q,h) pairs and optimize across their ordering; the uniform table above does not prove the strongest possible allocation bound.
