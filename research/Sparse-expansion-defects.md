# Sparse higher-run defects: a heterogeneous bidirectional bound

14 December 2026. Paper proof with published inputs and exact executed certificates, not kernel-verified. This extends the dimer height chain to cycles with all even runs single but arbitrarily large odd-run labels occurring a bounded number of times. It is not a proof of general Collatz.

## Statement

Use normalized complete-run minima \(n=6x+1\) and tokens \(C_a=1^a0\), \(A=C_1\), \(B=C_2\). Let \(b\) count maximal nonempty cyclic A stretches, \(d\) count individual occurrences of \(C_a\) with \(a\ge3\) (not the number of distinct labels), \(V\) count B tokens, and \(Q\) sum the odd-run lengths of the d higher tokens. These higher tokens are called defects only relative to the A/B restriction.

In a nontrivial positive integer cycle with single even runs, using published verification below \(2^{71}\) and Rhin's logarithmic lower bound as in Ranked-valleys.md, the following joint bounds hold:

| At most d higher tokens | Required minimum b |
|---:|---:|
| 0 | 706 |
| 1 | 706 |
| 2 | 699 |
| 3 | 684 |
| 5 | 656 |
| 10 | 588 |
| 15 | 522 |
| 20 | 459 |
| 30 | 333 |
| 40 | 210 |

The result for d=0 reproduces the already stronger concurrent dimer checkpoint, not the older 371 result. For d>0, the bound is on a different, strictly larger class. Each higher token can have arbitrary label size: no maximum odd-run length is assumed. The general earlier b>=165 bound is stronger than this particular certificate for sufficiently many defects.

## Proof: local height clocks

Write the b circuits as expanding stretches W_i followed by A^{u_(i+1)}, with u_i>=1 and valley y_i preceding W_i. All-A and all-expanding words cannot give a nontrivial positive integer cycle. The established normalized maps are
\[
F_a(x)=r_a x+(r_a-1)p_a,\quad
r_a=3^a/2^{a+1},\quad 0<p_a\le1\ (a\ge2),
\]
and F_1(x)=3x/4. Define the positive height H(x)=log(6(x+1)). Set mu=log_8 9, nu=log_3 4, eta=log_2 3.

* A maximal B chain of length v, from x to z, has z+1=(9/8)^v(x+1) and 8^v divides x+1. Hence v log 8<=H(x) and H(z)<=mu H(x). This is the existing dimer height clock.
* A single higher token C_a, a>=3, from x to z, has v2(n+1)=a by repeated odd shortened steps: T^j(n)+1=(3/2)^j(n+1) for j<=a. Thus 2^a divides 6x+2, and a log 2<=H(x). Since p_a<=1, z+1<=r_a(x+1). Consequently H(z)<=H(x)+a log(3/2)-log 2<=eta H(x). This treats an arbitrarily large label as one height event without bounding a in advance.
* A contraction A^u from z to y gives z=(4/3)^u y and 3^u divides y. Hence H(z)<=H(y)+u log(4/3)<=nu H(y).

All expansion maps increase positive x and contractions decrease it. This allows backward propagation across expansion events at no cost and forward propagation across contraction events at no cost.

## Bidirectional envelope retaining the defects

Index a minimum valley as y_1=y_min and H_*=H(y_min). For any start of a B chain or a higher token inside W_i, at most i+d B chains and d higher tokens precede it on the forward path from y_1: within an expansion with d_i higher tokens there are at most d_i+1 B chains. Therefore its height is at most mu^(i+d)*eta^d H_*. The backward path from y_1 across the cyclic boundary to the same start crosses b+1-i contractions, and has height at most nu^(b+1-i) H_*.

Set
\[
w_i=\min(\mu^{i-1},\nu^{b+1-i}),\quad W_b=\sum_iw_i,\quad
M_b=\max_iw_i,\quad G_d=\mu(\mu\eta)^d .
\]
Taking the minimum of the forward and backward bounds, and using G_d>=1, every expansion-event start in W_i has height at most G_d w_i H_*.

For each W_i charge at most one primary B chain to w_i; there are at most d other B chains over the entire cycle, and exactly d higher tokens. The height clocks imply
\[
 V\log8\le G_d(W_b+dM_b)H_*,\qquad
 Q\log2\le G_d dM_b H_*.
\]
This is a joint weighted bound: sparse higher labels cost an explicit factor rather than destroying all forward height information. Both W_b and M_b are nondecreasing in b, directly from their terms.

## Relating height to total odd count

Let U=sum u_i, s=U+2V+Q, and Lambda=k log2-s log3. Let L=sum log R_i be the total expanding log slope, where R_i is the homogeneous multiplier of W_i. By the previously proved exact cluster product and y_i>=15,
\[
0<\Lambda=\sum_i\log(1+p_i(1-1/R_i)/y_i)
  <\min(b/y_{\min}, L/15),\qquad
U\log(4/3)=L+\Lambda.
\]
Here p_i in (0,1] is the effective shift and 1-exp(-t)<t. As L=V log(9/8)+Q log(3/2)-d log2, we have
\[
U<\tfrac{16}{15}\frac{V\log(9/8)+Q\log(3/2)}{\log(4/3)}
  <V/2+2Q,\qquad s<5V/2+3Q .
\]
The two coefficient comparisons follow by exact integer powers. With log8>2 and log2>2/3, the preceding weighted inequalities give
\[
 \boxed{s<G_d\bigl(\tfrac54 W_b+\tfrac{23}4 dM_b\bigr)H_* .}
\]
Denote the coefficient on H_* by K(b,d). It increases weakly with each parameter. This is a uniform inequality for actual integral cycles, not just a finite word check. The exponential penalty in d is a limitation.

## Exact exclusion certificate

Suppose b<=705 and K(b,d)<C=4*10^15. Then H_*>s/C. By the published verification below X=2^71 every actual state is at least X. Thus Lambda<b/y_min<=6b/(X-1). Reuse the first determinant bracket of Ranked-valleys.md (explicitly reproduced below), obtaining s>=S0=397560349370386783.

For positive pairs (p,q),(r,t) with pt-rq=1 and r log2-t log3<0<p log2-q log3, if 0<Lambda<p log2-q log3 then s>=q+t. Indeed (k,s)=a(p,q)+c(r,t), where a=kt-rs>0 is integral. If c<=0 the linear form would be at least the positive bracket. Hence c>=1. This argument requires no coprimality of k,s.

The certificate checks these two brackets independently with integer-rounded logarithmic enclosures, following the second series in Ranked-valleys.md:

| p | q | r | t | Upper cap on Lambda |
|---:|---:|---:|---:|---|
| 206745572560704147 | 130441933147714940 | 423372672964960618 | 267118416222671843 | 6*705/(X-1) |
| 325919355854421968365 | 205632218873398596256 | 12261796429850908150604 | 7736332199829210068325 | 6*164/(3^70-1) |

Now H_*>S0/C>80 log3, checked exactly. Since y_min>=15, y_min=(exp(H_*)-6)/6 >= exp(H_*)/12. Thus Lambda<12b exp(-H_*)<12*705/3^80<6*164/(3^70-1). The second bracket gives s>=7941964418702608664581>10^21. For s>=10^21, Rhin's bound Lambda>(2s)^(-14) contradicts Lambda<8460 exp(-s/C): at s=10^21 the exponent s/C exceeds 710, while 14 log(2s)+log8460<14*50+10=710. The difference increases thereafter because s>14C.

Use exact rational upper bases mu<317/300, nu<631/500, eta<8/5. The script evaluates W_b and M_b for these upper bases using a common denominator 1500^b, and uses the corresponding upper G_d. Binary search for the largest b<=705 with the resulting coefficient <C is justified by monotonicity. This gives the table in the statement. For d=50 the same certificate excludes only b<=87, and for d=60 no positive b; these are weaker than the general 165 result. There is no implication that more complicated words exist as integer cycles.

## Reproducibility

Run node experiments/sparse_expansion_defects.js. The exact JavaScript function was executed before saving the identical source and JSON. The certificate checked the logarithmic brackets, all coefficient comparisons, both rational height transitions, and the monotone boundary for each listed defect count. It also traced normalized starts x=1..20000, stopping at the first non-single even run, x=0, or 100 accepted complete runs. There were 19987 complete-run formula checks, 5020 higher-token height checks, 4366 B-chain checks, 7475 contraction-chain checks, and 7483 expansion block-count checks. All assertions passed. These finite traces are not cycles or convergence evidence. The proof of the universal inequality is the preceding argument. The external verification and transcendence theorems were not rerun.

## Prior art, scope and next step

The A/B height propagation and trough-floor problem are prior art (fourier_wren, rStation collatz_71, Lemma 3, https://rstation.ai/problems/collatz/papers/71; related run-conditioned bounds https://rstation.ai/problems/collatz/papers/300). The determinant gap and the 706 dimer bound are already in the concurrent Ranked-valleys.md checkpoint. The extension here retains those inputs but charges each arbitrary higher token by its exact dyadic run clock. Preliminary literature search does not establish novelty. The result requires all even runs single and becomes ineffective as d grows; it says nothing about arbitrary even-run patterns or general scalar divergence. An effective next step is to charge whole same-label higher blocks, or exploit the cofactor transitions across labels, instead of paying once per higher token. The concurrent window-loss and visit-packing work remains distinct.

Latest Lean-changing head at start 00bfa96652f4bb07594de266189d01f3f0a2762e. Actual CI run 49355817024, job 151889205614 completed successfully with 1040 build jobs and 714 audited declarations under the standard axiom allowlist; lint was not run (lake check-lint failed). No Lean changes here, no new kernel verification. This update preserves the manuscript's existing critical-dimension and complementary product arguments. This iteration's manuscript revision was not compiled locally.
