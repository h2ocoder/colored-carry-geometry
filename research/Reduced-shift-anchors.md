# Two-sided reduced-shift anchors and mean-label motif bounds

14 December 2026. Paper proofs and executed finite certificates. This follows [Heterogeneous-motif-position-bounds.md](Heterogeneous-motif-position-bounds.md). All the positive-cycle exclusions below retain the restriction that every cyclic even run has length one. No novelty or kernel-verification claim.

## 1. Both endpoint clocks, including a single unrepeated motif

For normalized minima n=6x+1, write any nonempty expanding motif M of labels a>=2 as F(x)=(Nx+c)/D, N=3^S, D=2^k, k=S+r where r is the number of labels. Let L=N-D. The effective shift p=c/L lies in (1/3,1]: for a single label c_a=3^(a-1)-2^(a-1), c_a-L_a/3=2^(a-1)/3>0 and c_a<=L_a; composition takes convex combinations. Write p=m/q in lowest terms. Since L is prime to six, so is q, and q<=L<N.

For any positive integer endpoints x,z of t>=1 copies of M,

    D^t(qz+m)=N^t(qx+m).

Since gcd(D,N)=1, there is a positive integer w with

    qx+m=D^t w,  qz+m=N^t w.

This gives exact two-sided anchor clocks, with H(x)=log(6(x+1)), Q=tS, K=tk, eta=log_2(3):

    H(x)>=K log 2-log q+log 6,
    H(z)>=Q log 3-log q+log 6.

For t>=2 the terminal clock gives Q log 2 < [t/((t-1)*eta)] H(z). Thus valid upper terminal charge coefficients q_b are 24/19, 18/19, and 96/133 for t>=2,3,8 respectively, using 3^12>2^19. A single higher label has the previous start charge 1, which also bounds its charge relative to the larger end height. Hence arbitrary identical-label multiplicities t>=1 have terminal charge at most 24/19.

For a single arbitrary motif the start clock is useful when q<D and the terminal clock is always positive but may be arbitrarily weak. More quantitatively, if delta=(log_2 q)/Q and K/Q>delta, the start coefficient is Q/(K-log_2 q), the terminal coefficient is 1/(eta-delta), and a height multiplier is 1+(eta-K/Q)*Q/(K-log_2 q). This supplies a conditional clock for unrepeated heterogeneous motifs with substantial fixed-point carry cancellation. It is not a proof that arbitrary words have that cancellation.

## 2. An infinite obstruction to relying on the reduced denominator alone

Take the primitive motif B^v C_3, v>=1, B=C_2. Its parameters are

    N=27*9^v, D=16*8^v,
    c=27*(9^v-8^v)+5*8^v,
    L-c=6*8^v.

Since L is prime to six, gcd(c,L)=1. Thus q=L, and q>D for v>=2. As v tends to infinity log(q)/log(D) tends to log(9)/log(8)>1. No positive start charge from the denominator-only clock follows uniformly, even for an arbitrarily long primitive word with just one higher label. This is a counterfamily to this certificate, not to the existence of a uniform bound for actual positive trajectories. The existing B-chain method handles this family.

## 3. A finite exact anchor dictionary via negative rational cycles

Every rotation of M has an expanding affine map and a negative normalized fixed point -p_i in [-1,-1/3). It represents an ordinary rational Collatz point n_i=1-6p_i with odd denominator. The intermediate normalized states are 2-integral: solving backwards from the fixed point through a suffix with odd multiplier preserves the odd-denominator ring. The relation 3^a(n+1)=2^a(2n'+1) shows that v2(n+1)=a and the actual odd run has length a followed by exactly one even step. Thus the rotation points form a negative rational cycle. All p_i=m_i/q share reduced denominator q: the normalized update has powers of two in its denominator, its numerator multiplier is a power of three, and q is prime to six. The reverse implication holds as well for the finite graph below.

At each cyclic vertex the next expanding label requires m_i odd (v2(q-3m_i)>=1); the preceding expanding update gives m_i=q mod 3 by reducing its affine equation modulo 3. Consequently

    m_i=q-6j_i,  0<=j_i<q/9, gcd(j_i,q)=1,
    a_i=2+v2(q-9j_i).

Use the finite partial graph on these numerators: a vertex m has successor

    m'=(3^a m-q*(3^(a-1)-2^(a-1)))/2^(a+1)

only if m' is an integer in the same vertex set. Its directed cycles are exactly the primitive expanding motifs of reduced shift denominator q, up to cyclic rotation. Indeed every rotation of a motif gives such a cycle. If a shorter vertex cycle occurred, deterministic parity would repeat the labels. Conversely every graph cycle realizes a fixed point of its affine word and has that reduced denominator. A graph cycle cannot have a nonprimitive label word: for an expanding affine map, every fixed point of a power is already fixed by the map. This proves completeness without enumerating word lengths.

Writing J=ceil(q/9), a primitive motif has r<=J distinct vertices and

    S<=2J+sum_(h=1)^(floor(log_2 q)) ceil(J/2^h).

For each h, the valuation condition 2^h|q-9j picks a single residue class, proving the estimate. This is a finite primitive-word-length bound at each q, not an upper bound on q as a function of S.

Executed two independent enumerations through q<=10000. The committed JS uses exact integer arithmetic and examined 3333 eligible denominators, 1688232 vertices and 281220 edges. It found 18 primitive graph cycles, 36 marked vertices, 11 heterogeneous cycles and at most four labels per primitive word. It verified all 160 negative rational parity steps after clearing denominators, all 160 positive steps from the least positive integral anchor residue, and exact affine fixed-point/quotient identities. Only three of the eleven heterogeneous cycles have q<D (a positive denominator-only start margin before log 6); for example labels (2,3,3,7) have q=8497,m=4129,S=15,k=19,D=524288. The preliminary independent Python census agrees. This small dictionary does not exhaust unbounded denominators or show a favorable asymptotic cancellation rate.

The rational periodic-point formula and fixed-denominator interpretation are classical: Lagarias, The set of rational cycles for the 3x+1 problem, Acta Arith. 56 (1990), 33–53, https://doi.org/10.4064/AA-56-1-33-53, and the earlier Böhm–Sontacchi result. The present restricted graph is just a finite normalized version of that classical correspondence, not a novelty claim. The specific use of both endpoints as a charge in the positive expanding-stretch envelope is the research direction.

## 4. Position-sensitive terminal charge and a mean-label clock

Use the previous notation f(i,p),g(i,p) for the forward/backward start envelopes at B slots and exceptional blocks, and write R_i=nu^(b+1-i). The end of every exceptional block in W_i also has height <=R_i H_*: going backwards from the minimum valley, each A stretch costs at most nu and all expanding maps decrease height backwards. Consequently the horizontal grid edge weight 9 q_f g(i,p)/2 may be replaced by

    (9/2)*min(q_f*g(i,p), q_b*R_i).

Node weights and height multiplier h are unchanged. The same exact monotone-grid DP proof applies. This improves the envelope pointwise but the maximizer often follows the forward cap. In the tested table the terminal modification alone changes only a few raw thresholds at d=30,40, and none improve the effective bound after taking the maximum with the existing general b>=165. Do not present this alone as a new exclusion.

A more useful gain retains the run count in k=S+r. Suppose every exceptional repeated motif (t>=2) has mean label at most M, i.e. S/r<=M, M>=2. The two-sided clock above implies

    Q log 2 <= q_f H(x), q_f=2/(2/5+2/M),
    H(z)<=h H(x), h=1+(3/5-1/M)*q_f.

Indeed k/S>=1+1/M and eta<8/5 give Q log 2/H(x)<t/(t*(1+1/M)-eta)<=q_f. Also H(z)-H(x)<=t log(N/D)<= (3/5-1/M) Q log 2. No bound on individual labels, motif length, or label changes is required. Thus valid (q_f,h,q_b) are (15/8,3/2,24/19) at M=3; (20/9,16/9,24/19) at M=4; (30/11,24/11,24/19) at M=6.

Reuse the determinant-gap/transcendence criterion from [Sparse-expansion-defects.md](Sparse-expansion-defects.md) and the previous grid theorem: b<=705 and s<K_pos H_* with K_pos<=4*10^15 contradict the published external inputs. The terminal script rechecks the exact determinant brackets and tail arithmetic; the mean-label script uses that same criterion. The bases are the previous rigorous upper rationals mu<317/300,nu<631/500. The exact raw minimum b is:

| at most d exceptional blocks | unrestricted t>=2 | mean<=3, t>=2 | mean<=4, t>=2 | mean<=6, t>=2 |
|---:|---:|---:|---:|---:|
| 1 | 706 | 706 | 706 | 706 |
| 2 | 680 | 706 | 706 | 702 |
| 5 | 601 | 690 | 675 | 656 |
| 10 | 470 | 648 | 617 | 580 |
| 15 | 340 | 606 | 560 | 505 |
| 20 | 209 | 565 | 503 | 429 |
| 30 | 137 | 481 | 389 | 277 |
| 40 | 134 | 398 | 274 | 142 |

Take the maximum with 165 for effective bounds. For example, twenty repeated heterogeneous motifs of mean label at most three require b>=565 instead of the unrestricted twice-repeated bound b>=209. Individual labels may be arbitrarily large if compensated by other labels. These are restricted results, not a statement about arbitrary expanding words or arbitrary even runs.

## 5. Reproduction, audit, and limits

    node experiments/terminal_motif_clock.js
    node experiments/mean_label_motif_bound.js
    node experiments/shift_anchor_dictionary.js

The first script executed 347 motifs, 3470 integral blocks (including 347 single copies), 69905 complete runs, all exact terminal-clock inequalities, and 100 primitive counterfamily gcd checks (99 with q>D); it compared 120 small grids with 1844 exhaustive allocations and executed 536 exact grid evaluations. All determinant and tail assertions passed. The mean-label certificate executed 90 small-grid comparisons with 1383 allocations and 397 exact evaluations. No assertion failed. The dictionary independently checks the rational and positive scalar arithmetic, as described above. The JS functions were executed before committing their identical source/output. No floating-point threshold certificate is used. The mean-label proof is analytic and the numerical table uses the previous published cycle-size and transcendence inputs, which were not re-executed.

Initial branch head 3337ceb09bfc28790c92648712fea531c1e3d199. Latest run 49392665881, job 152020778799, initially in progress; initial log fetch returned 404 because logs were not ready. Subsequent job and actual logs confirmed success, 1056 build jobs and 822 audited declarations with allowed axioms only. Lint was skipped. The concurrent 64-step address certificate belongs to other branch work and was not independently locally replayed here. No Lean changes in this iteration, no new kernel verification; the manuscript is not compiled. Critical-dimension and complementary-product results remain intact. Neither general scalar problem is resolved, and no new divergence theorem is claimed.

Next: seek an independent cancellation or short-anchor decomposition theorem for genuinely unrepeated expanding words. The family B^v C_3 shows why a uniform denominator-only clock cannot suffice. A bounded mean alone does not solve the t=1 problem. Consider exact residue constraints at adjoining anchors (different shifts) instead of another uniform constant optimization; investigate whether they combine with the three-window finite certificates. Preserve the simultaneous independent window research.
