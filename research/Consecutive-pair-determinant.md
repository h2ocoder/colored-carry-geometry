# Carry-content counterfamilies and the consecutive-pair determinant

14 December 2026. Elementary paper proofs and executed integer checks, following [Projective-window-rigidity.md](Projective-window-rigidity.md). No general Collatz cycle or divergence exclusion. The single-even-run hypothesis and the distinction between a repeated motif's projective record and a merely consecutive motif are essential.

## 1. Unbounded common carry content, even on actual adjacent heterogeneous stretches

Use normalized coordinates x=(n-1)/6 for positive raw odd states n=1 mod 6. A complete odd run of length j followed by precisely one even step has normalized affine map

    C_j(x)=(3^j x+c_j)/2^(j+1), c_j=3^(j-1)-2^(j-1).

In particular C_1=A=3x/4. Write a word of expanding labels j>=2 as (Nx+c)/D, where N=3^S, D=2^K, K=S+ell, and 1/3<c/(N-D)<=1, gcd(c,6)=1.

For j<k compare the two words C_j then C_k and C_k then C_j, with carries c and c'. Direct expansion gives

    c-c'= 3^(j-1) 2^(j-1) (3^(k-j)-2^(k-j)).

Take j=m+1, k=2m+1 for m>=1. Both individual carries are divisible by G_m=3^m-2^m, since the second is the difference of the squares of 3^m and 2^m. Both composed carries are therefore divisible by G_m. Conversely their gcd divides the displayed difference, and neither is divisible by 2 or 3. Thus

    gcd(c,c')=G_m -> infinity.

These are two distinct heterogeneous words of *two* labels each, with the same S=3m+2 and K=3m+4. They can occur consecutively in an actual positive integer trajectory, fully flanked by maximal contractions, with both val/peak pairs belonging to valid single-even-run stretches.

Indeed prescribe the full run labels (2,1,j,k,1,k,j,1,2). Any finite such normalized word has total affine expression (N_tot*x+c_tot)/D_tot with its multiplier odd and denominator a power of 2. Choose x>0 in the residue -c_tot/N_tot modulo D_tot. Integrality of the total endpoint implies integrality at each earlier boundary: reduce the numerator modulo the first branch denominator, whose coefficient on the first branch numerator is odd, cancel that denominator, and induct. Every integral positive C_a transition is an actual complete raw odd run of length a followed by exactly one even step: the integer relation is 3^(a-1)(3x+1)=2^(a-1)(4z+1), giving v2(6x+2)=a and a final raw even state 12z+2. All intermediate normalized values remain positive. The surrounding C_2 words and length-one A blocks ensure maximality of both central expansions and contractions.

More strongly, the central valley (after C_2,A) is (27x+3)/32. Since G_m is prime to six, prescribe x=-3/27 mod G_m as a second independent residue. CRT combines this with the complete word constraint modulo D_tot. This makes the central valley divisible by G_m, and all the subsequent central peaks and valleys remain divisible by it (all relevant carries are divisible by G_m and the denominators coprime to it). Thus even the common divisor of the *actual consecutive normalized endpoints* need not be uniformly bounded. This defeats a height-independent content bound without an additional constraint. It does NOT produce a repeated projective record, a scalar cycle, or an orbit of unbounded size from a fixed starting state.

A useful complementary special case: swapping neighboring labels differing by one in any expanding motif yields carries with gcd one. The internal swap difference above is then a 2,3-primary integer; embedding it in a larger word multiplies that difference only by further powers of 2 and 3. In particular these two words cannot be used as identical consecutive projective records, by the stronger test below.

## 2. Consecutive copies of one paired projective record: an exact determinant

Suppose two consecutive fully flanked expansions in one trajectory have the same paired record (their valley coordinate and peak coordinate), and their states are distinct. By the previous note their clocks S,K agree, both subsequent contractions have length v>=1, and their carry and endpoint ratios agree. Set

    N=3^S, D=2^K, A=3^v, B=4^v,
    c=k*g, c'=h*g, g=gcd(c,c'), gcd(h,k)=1, h!=k.
    Delta=B*D*h-A*N*k.

Both h,k are prime to six and at least five. Write y,z for the first valley, peak; y',z' for the second, and y'' for its subsequent valley. From z=(Ny+c)/D, y'=Az/B=(h/k)y, the affine equation gives

    Delta*y=A*k^2*g.

Necessarily Delta>0, and gcd(Delta,6hk)=1 (reduce modulo 2,3,h,k). Hence Delta|g. With t=g/Delta, all five normalized endpoints MUST be

    y=A*k^2*t,  z=B*h*k*t,  y'=A*h*k*t,
    z'=B*h^2*t, y''=A*h^2*t.

The converse holds for the local prescribed words and contractions when Delta>0 and Delta|g: these positive integers satisfy the affine endpoint relations, and the branch-integrality argument in section 1 realizes the words. Full external flanks still need checking.

Since every expanding word ends with a label >=2, its normalized output is 2 modulo 3: its carry modulo 3 is -D and division by D gives -1. In particular z'=B*h^2*t implies t=2 mod 3. Also t is odd and prime to six. Thus t>=5, and

    0 < Delta <= g/5.

The common gcd of the five normalized endpoints is exactly t, since gcd(A*k^2,B*h^2)=1. This excludes a consecutive repeated record with collectively primitive normalized endpoints. The determinant is more discriminating than merely requiring a nontrivial common carry divisor.

For finite checking there is at most one v to test for each ordered carry pair: the least positive integer v for which Delta(v)>0. Indeed Delta(v+1)=3 Delta(v)+4^v D h; once Delta(v)>0 the last term exceeds 3^v N k>=N>g. Any later positive v therefore fails even Delta<=g. A positive v exists since (4/3)^v increases without bound. The test has no initial height cutoff and does not sample starting integers.

For L>=2 consecutive copies with distinct states, let d be the gcd of the L carries. Exact scaling forces c_i=d h^i k^(L-1-i), i=0,...,L-1 (integrality of the first/last gives the powers and their gcd is one). The same determinant satisfies Delta|d, and with t=d/Delta the endpoints are

    y_i=A*t*h^i*k^(L-i), i=0,...,L,
    z_i=B*t*h^(i+1)*k^(L-1-i), i=0,...,L-1.

For even L, the last peak forces t=2 mod 3 and t>=5. In that case both extreme carries are >=5^L, improving the earlier 5^(L-1) bound for repeated single-motif records. This does not extend as stated to arbitrary multi-motif windows.

## 3. Executed exact checks

Run from the repository root:

    python3 experiments/consecutive_pair_determinant.py 20 > reproduced.json
    diff -u experiments/consecutive_pair_determinant_results.json reproduced.json

The script exhausts all 10,945 expanding words with total odd count S<=20, groups by S and label count (hence K), and compares 6,325,776 ordered pairs with distinct carries. It tests the uniquely possible v per pair. Not one positive determinant lies within even g (the weaker necessary bound), so no two consecutive distinct realizations of one paired projective record exist with S<=20, at ANY normalized height, under the stated hypotheses. No real repeated example was obtained; the divisibility/replay branch of the sieve had no candidates. This is a bounded motif-complexity exclusion, not a cycle bound. The script separately verifies 14,948 adjacent unit-difference swaps and constructs/replays the unbounded cancellation family for m=1,...,100 with an extra CRT condition on the actual endpoints. All arithmetic is exact and no run cap is used in these finite prescribed-prefix tests.

The classical affine formulas and parity realization are related to Lagarias, *The set of rational cycles for the 3x+1 problem*, Acta Arith. 56 (1990), doi:10.4064/AA-56-1-33-53. The specialized determinant and counterfamily are elementary deductions; novelty has not been established.

## 4. Next target

Replace the false universal common-content bound with a bound conditioned on near cancellation of B D h and A N k, or on a narrow collection of shared-clock words. In particular prove a lower bound on the positive determinant in terms of carry gcd that exploits the actual word structure, not just arbitrary fractions. Extending the finite motif cutoff is useful for checking examples but not a substitute for that bound. General multi-motif paired windows, nonconsecutive recurrence, longer even runs, scalar cycles and aperiodic divergence remain unresolved. No new Lean verification or manuscript compilation was done.
