# Floor-conditioned shared odd-clock budgets

15 December 2026. This strengthens the numerical [shared-targets bound](Shared-targets.md) and extends that particular effective bound to a finite distinct trajectory segment with no assumption on its future. It does not prove nonexistence of cycles or escape. All new arguments are paper proofs, not Lean theorems.

## 1. One injection at each scale, one common path restriction

Use the shortened map T and odd-return map F from Shared-targets.md. Let S be either (i) a set of odd three-units above L invariant forward under F with F injective on S, or (ii) the odd states of a finite distinct consecutive odd-return segment above L, all three-units. Case (i) includes a union of disjoint cycles or a nonrepeating odd-return tail. Case (ii) includes a finite shortened segment after its first odd update, when all its odd inputs exceed L; the last odd input's subsequent odd return need not stay above L.

Take L=3*2^K, K>=123, and X_k=3*2^(k+1) for k>=K. Put A_k=#(S intersect [1,X_k]); A_(K-1)=0. Let c=3+1/L. For k>=K choose j with c^j<2^k. If E_j(x), the shortened time for j odd returns, is >=k+1, then F^j(x)<x/2, since the j odd inputs exceed L. If E_j(x)<=k, there are at least j odd inputs among T(x),...,T^k(x). On an infinite forward-invariant injective set or a union of cycles the former inputs at or below X_k inject into S at or below X_(k-1). In a finite segment discard its last k+1 odd states before making this comparison (or all of them if shorter). The remaining labels have at least k+1 future shortened steps inside the segment and j odd returns inside it for the choices j<=k. This costs at most k+1 labels at the scale, regardless of which endpoints are outside S.

The new ingredient is that every candidate high-odd-count word must obey *all* prefix height inequalities at once. For a start x<=X_k with floor L, if a_t counts odd inputs in the first t shortened steps, then
$$
 L<T^t(x)\le x c^{a_t}/2^t\le X_k c^{a_t}/2^t.
$$
Hence c^{a_t}>2^{t-k+K-1} for all 1<=t<=k+1. This is necessary for actual words, not a probability estimate. The initial bit is 1. The following k parities determine a unique start class modulo 2^(k+1) by parity coding. Every such class has exactly three positive representatives up to X_k, of which exactly two are three-units. Thus any upper count B_k of the qualifying k-bit suffixes gives
$$
 A_k-A_{k-1}\le 2 B_k+\eta_k,\quad
 \eta_k=0\ \text{in (i)},\qquad \eta_k=k+1\ \text{in (ii)}.
$$
This counts the upper shell after cancellation of the lower shell count. It does not assert that high-frequency words must occur on every input in the upper shell. In particular we do not multiply the prefix constraints as if independent, and do not combine maps from different scales as one injective map. The shells are disjoint; the per-scale inequalities separately charge the lower-half count once.

## 2. Exact joint count and numerical result

For d>0 put need(d)=min{a>=0:(3L+1)^a>2^d L^a}, and set need(d)=0 for d<=0. Choose j=need(k)-1; equality of powers is impossible for L=3*2^K, since 3L+1 is odd. At t=1 the initial bit is 1 and the height constraint holds. Start DP(1,1)=1, all others zero. For t>=2 set
$$
 DP(t,a)=1_{a\ge need(t-k+K-1)}[DP(t-1,a)+DP(t-1,a-1)].
$$
Then B_k=sum_{a>=j+1} DP(k+1,a), since the initial odd input is not counted among the next j. For t-k+K-1<=0 the initial odd guarantees the strict inequality automatically. The recurrence counts precisely the relaxed words meeting every prefix restriction. It may overcount actual starts; no converse to the height bound is used.

Weight the disjoint shells by 1/(3x)<1/(9*2^k) and use log(1+u)<u. The resulting correction budget is
$$
 \sum_{x\in S}\log(1+1/(3x)) \le \sum_{k\ge K}\frac{2 B_k+\eta_k}{9\,2^k}.
$$
For K=123 use exact DP through k=512, then revert to the original binomial tail with j=floor(6309k/10000) for k>=513. The comparisons 30001^6309<2^10000*10000^6309 and (4/3)^100<(5/3)^63*(967/1000)^100 certify the original tail bound, since c<3.0001 and j>=0.63k-1. In case (ii) the entire extra boundary cost is at most (K+2)/(9*2^(K-1)). In particular both cases give the strict bound
$$
 \boxed{\sum_{x\in S}\log(1+1/(3x))<0.016392,\qquad L=3\cdot2^{123}.}
$$
The exact finite DP part is below 0.016390731796, whereas the old finite part is below 0.018745741983. The infinite tail bound is below 0.000000374890. The bound improves 0.018747 from Shared-targets.md by about 12.6%. These decimal comparisons are rational certificates, not floating-point assertions.

For cycles the sum is the sum of their logarithmic deficits. At the Reverse-anchor.md example clock with gap >8653*10^(-42) (earlier certified enclosure), the count of actual distinct cycles is therefore <1.90*10^36, rather than 2.17*10^36. This still permits one. No new computational verification range for Collatz.

## 3. Individual trajectory interpretation and limits

For a finite distinct positive shortened segment with odd inputs >L and units modulo three, this supplies a **single** effective distortion factor for the whole segment, rather than a separate factor at each step or window. In particular if all inputs are >L, then
$$
 1\le x_{\rm end}/(x_{\rm start} 3^s/2^n)<\exp(0.016392)<1.017.
$$
The terminal state need not be >L and may be a first repetition, provided the input states are distinct. The bound on the product is valid because the odd inputs are a consecutive odd-return segment and the last k+1 odd inputs were explicitly paid for. A homogeneous drop by a factor at least 1.017 thus gives a genuine drop on such a segment. This is a conditional deterministic test, not an argument forcing a homogeneous drop.

More generally for K>=123 the original infinite binomial estimate applies at all scales, yielding the explicit bound
$$
 (10/27)(0.967)^K/(1-0.967)+(K+2)/(9\,2^{K-1}).
$$
The second summand can be omitted in case (i). For a hypothetical escaping orbit the distinct tail minimum tends to infinity, and this controls the remaining distortion uniformly in terms of that minimum. The qualitative uniform distortion theorem and stronger asymptotic sparsity exponents already occur in the manuscript; the gain here is an explicit floor-dependent constant, not a new asymptotic exponent. In particular an open symbolic word can still have a large homogeneous multiplier. The work does not control arbitrary fixed-small-seed prefixes or force a forbidden window, and a near-resonant cycle can still fit within the budget.

## 4. Reproduction and audit

Run python3 experiments/floor_conditioned_budget.py. The actual run checked 15,874 suffix words against brute prefix inequalities, 29,724 ordinary integer grid inputs (12,360 eligible), and 7,105 shell inequalities on 530 distinct finite odd paths. The seed is fixed. Exact output is in floor_conditioned_budget_results.txt. An initial exploratory target <0.012 failed; the observed total upper bound is about 0.016391106685, and the corrected exact target <0.016392 passed. No simulation proves the infinite statement; it follows from the displayed counting and injection argument.

Related literature: Applegate and Lagarias, Density bounds for the 3x+1 problem I, Math. Comp. 64 (1995), 411–426 (https://websites.umich.edu/~lagarias/doc/applegateI.pdf), discusses pruned inverse trees and weighted leaf counts; Krasikov and Lagarias, Acta Arith. 109 (2003), 237–258, uses difference inequalities. This argument is about forward injectivity on a prescribed actual set and a floor-conditioned count, not a lower bound on the inverse basin. No mathematical priority claim. No external density theorem used.

Starting head 9979de6; actual CI job 152718426014 at checkout d80d7813 reread (1078 build jobs, 1257 audited declarations, standard allowlist; lint skipped). Comparison from that checked commit through the experiment commit f95a9a8 showed no Lean/workflow changes. Local lean/lake unavailable. No new kernel claim, manuscript unchanged, critical dimension and complementary product results retained.

Next seek a stronger jointly charged endpoint inequality on each scale by conditioning the high-count branch on actual incoming windows or using intermediate low-height visits with an explicit overlap charge. Need a forced obstruction for near-resonant periods or a fixed-seed return, not just further constant improvements.
