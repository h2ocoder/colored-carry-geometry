# Repeated higher-label expansion blocks

14 December 2026. Paper proof and executed exact finite certificates. This follows [Sparse expansion defects](Sparse-expansion-defects.md), replacing a penalty for every higher token by a penalty for a maximal block of identical higher labels. It retains the external inputs and restriction to single cyclic even runs. No claim of literature priority or kernel verification.

## Local arithmetic clock for a whole block

For the shortened Collatz map, normalized minima n=6x+1, x>0, are connected by C_a=1^a0. Write A=C_1, B=C_2. For a>=3 set

    N=3^a, D=2^(a+1), L=N-D>0,
    c=3^(a-1)-2^(a-1), p=c/L in (0,1],
    F_a(x)=(Nx+c)/D.

Suppose t consecutive copies of C_a take a positive integral normalized start x to a positive integral endpoint z. The exact shifted recurrence is

    D^t (Lz+c) = N^t (Lx+c).

As gcd(N,D)=1, D^t divides Lx+c. Thus

    2^((a+1)t) <= Lx+c <= 3^a (x+1).

This is the repeated-affine-block clock, not a product of independent one-token constraints. The first token also has 2^a | 6x+2: the odd run stops after precisely a shortened odd steps, since T^j(n)+1=(3/2)^j(n+1). Define H(x)=log(6(x+1)), eta=log_2 3<8/5 and let Q=at. The first-token clock implies a log 2<=H(x); the block clock implies

    (t-eta)*a log 2 <= H(x).

For t=1 the first clock gives Q log 2<=H(x). For t=2 it gives Q log 2<=2H(x). For t>=3 the second clock yields Q log 2<=(t/(t-eta))*H(x); this ratio decreases with t and is less than 15/7. For t>=8 it is at most 5/4. Because p<=1,

    z+1 <= (N/D)^t (x+1),
    H(z) <= H(x)+(eta-1) Q log 2.

Hence the following uniform rational bounds hold:

| Block multiplicity | q with Q log 2 <= q H(x) | h with H(z)<=h H(x) |
|---|---:|---:|
| exactly 1 | 1 | 8/5 |
| arbitrary t>=1 | 15/7 | 16/7 |
| t>=8 | 5/4 | 7/4 |

The two clocks are genuinely complementary. The first-token bound does NOT extend unchanged to a block: x=245, a=6, t=2, z=7958 is a legal block with 2^12>6(x+1). Even the more generous height multiplier 8/5 fails for a whole arbitrary block: x=849237, a=14, t=2, z=18093573146 has (6(z+1))^5>(6(x+1))^8. These are finite positive integer segments, not cycles.

For an exact supply of test segments, the congruence Lx+c=0 mod D^t has one residue class since L is odd. In fact it is sufficient for every intermediate normalized value to be integral: let X_j=N^j(Lx+c)/D^j. This is integral for j<=t, and modulo L we have X_j=c because N=D modulo L and D is invertible modulo L. Then x_j=(X_j-c)/L are integral and satisfy the recurrence. They are positive when x>0 because the map is expanding. The associated odd starting values n_j=6x_j+1 satisfy 3^a(n_j+1)=2^a(2n_(j+1)+1). The odd last factor forces v2(n_j+1)=a, so exactly a shortened odd steps followed by one even step connect the two. This verifies legality, not merely integrality of an affine formula.

## Cycle inequality using block count rather than token count

Assume a nontrivial positive integer cycle has every cyclic maximal even run of length one. As in the sparse-defect note, b is the number of maximal A stretches, V the number of B tokens, and Q now the sum of the labels across all occurrences of C_a with a>=3. Let d count maximal blocks C_a^t with the same a>=3. This is a cyclic count: adjacent distinct higher labels are distinct blocks even without intervening B, and multiplicities are arbitrary unless specified.

Suppose all d blocks satisfy the same rational pair (q,h) in the table. Write W_i for the expanding stretches between A stretches; index the minimum valley first. Set mu=log_8 9, nu=log_3 4, H_*=log(6(y_min+1)), and

    w_i=min(mu^(i-1),nu^(b+1-i)),
    W_b=sum_i w_i, M_b=max_i w_i,
    G=mu*(mu*h)^d.

A B chain has height multiplier mu and its token count v obeys v log8<=H(start); contraction backwards has height multiplier nu. At most d+b B chains occur because W_i with d_i higher blocks contains at most d_i+1 B chains. Each start of a B chain or a higher block within W_i is reached forward from the minimum with at most i+d B chains and d higher blocks. Backwards across the cyclic boundary it is reached across at most b+1-i A stretches, with backward expansions nonincreasing. Its height is thus at most min(mu^(i+d) h^d,nu^(b+1-i))*H_* <= G*w_i*H_*.

Charge one primary B chain in each W_i to w_i (when present), at most d additional B chains to M_b and exactly d higher blocks to M_b. The exact clocks imply

    V log8 <= G*(W_b+d*M_b)*H_*,
    Q log2 <= q*G*d*M_b*H_*.

The multiplier argument of Sparse-expansion-defects.md is unchanged: it gives s<5V/2+3Q using the exact cluster product and y_min>=15, even though the number of individual higher tokens can now be unbounded. For clarity, with U=sum of contraction lengths, total expanding log slope P and Lambda=k log2-s log3,

    0<Lambda<min(b/y_min,P/15),
    U log(4/3)=P+Lambda,
    P<=V log(9/8)+Q log(3/2),
    U<V/2+2Q, s=U+2V+Q<5V/2+3Q.

The last strict inequalities follow by the same integer power comparisons as in the previous certificate. Using log8>2 and log2>2/3 gives the new bound

    s < K(b,d;q,h) H_*,
    K = G*( (5/4)*W_b + (5/4+(9/2)*q)*d*M_b ).

This is independent of the multiplicities of the same-label higher blocks. It is not a bound on arbitrary label alternations or on arbitrary even runs.

## Effective exclusion

The prior determinant-gap certificate in Sparse-expansion-defects.md proves the implication: if b<=705 and s<K H_* with K<=4*10^15, then no such cycle exists (using verification below 2^71 and the quoted Rhin bound). Indeed the first determinant bracket forces s>=397560349370386783, whence H_*>80 log3; the multiplier cap forces s>=7941964418702608664581 via the second bracket. Thereafter the exponential cap 12b exp(-s/(4*10^15)) contradicts Rhin. The new script independently repeats those integer-enclosed logarithm and determinant comparisons and the tail bound. With upper bases mu<317/300 and nu<631/500, evaluate the rational upper K and binary search in b, using its monotonicity. Both K and the upper bound are monotone in d, so the table applies to AT MOST d blocks (with the indicated restriction applying to each block). The raw certificate gives the following minimum b:

| d | Arbitrary multiplicities | Every multiplicity >=8 | Every multiplicity =1 (prior) |
|---:|---:|---:|---:|
|0|706|706|706|
|1|704|706|706|
|2|678|694|699|
|3|654|677|684|
|5|608|644|656|
|10|498|566|588|
|15|391|489|522|
|20|286|415|459|
|30|81|270|333|
|40|1|125|210|

The earlier general single-even-run bound b>=165 in Ranked-valleys.md can be combined by taking the maximum, so the last two rows where smaller than 165 do not weaken known results. The zero/singleton columns reproduce existing special cases. In particular a single higher-label block of arbitrary length and arbitrary label has b>=704, or b>=706 if its multiplicity is at least eight. The previous sparse-token theorem alone could lose all its improvement when this block contained sufficiently many tokens. The present result still does not exclude unbounded block count.

## Executed tests and prior art

Run node experiments/repeated_expansion_blocks.js. The saved function was executed twice using exact BigInt. For a=3..48, t=1..24 the least positive residue x solving the block congruence was used, then the actual shortened map was iterated to verify each complete run and normalized endpoint. All 1104 blocks (13800 complete runs) passed the affine identity, both clocks and the rational general inequalities; 782 long blocks passed the t>=8 inequalities. Five counterexamples to the first-token Q clock and one counterexample to the 8/5 height bound were found. The two displayed witnesses are the first such examples in this ordering. The threshold computations and all bracket/constant assertions passed. Finite tests do not establish the universal proof, and the external verification and transcendence bounds were not rerun.

Repeated affine-word divisibility, including exactly the shifted identity above, is prior art: see the recent unrefereed rStation paper 161, section 4, https://rstation.ai/problems/collatz/papers/161. Bidirectional dimer height propagation is also prior art (rStation paper 71, https://rstation.ai/problems/collatz/papers/71). The contribution here is their specific combination with the one-token clock, uniform multiplicity-dependent charge, and sparse-block cycle certificate; novelty not established.

Latest built checkpoint dcca4674cf86fbfdc2223114672b9ffb84e22b5f, actual GitHub run 49359833543 job 151903550073, reread logs: 1053 build jobs, 722 declarations with allowed axioms only; lint skipped after check-lint failed. Initial branch head 1ec0c7b has no separate push run and comparison from dcca467 has no Lean/workflow changes. The concurrent all-time height/return operator research is preserved. No new Lean verification or manuscript compilation for this extension. General divergence was not advanced. Next target: use repeated affine words containing several distinct higher labels, with a quantitative cost for motif complexity, or retain event positions rather than multiplying every forward bound by the same worst-case G. Avoid assuming that a bounded alphabet implies a bounded number of events. Both scalar problems remain open.
