# A stronger explicit weighted-pair entropy gap

15 December 2026. Strengthens [Weighted-pair-entropy](Weighted-pair-entropy.md).
This paper proof uses Hillion and Johnson, A proof of the Shepp–Olkin
entropy concavity conjecture (Bernoulli 23(4B), 2017, DOI
[10.3150/16-BEJ860](https://doi.org/10.3150/16-BEJ860);
[arXiv:1503.01570](https://arxiv.org/abs/1503.01570)).
Their theorem is concavity of the entropy of a sum of independent
Bernoulli variables in the vector of probabilities. No temporal
independence is assumed in the application.

For four independent rows with arbitrary dependence within each
binary pair, let A,B be the respective totals, and S=3A+4B.
Put H4=H(Bin(4,1/2)), p=3/7 and delta=1/320. Then

    H(S) <= 2 H4 - delta.

This replaces the earlier delta=2^(-21), a factor of 6553.6.
For a marginal whose bias vector leaves [p,1-p]^4, complement
all four bits if necessary to find a coordinate below p.
Move towards the all-half vector until that coordinate is p.
Concavity and maximality of the all-half vector imply the
entropy does not decrease. Average the other three coordinates
over their permutations, again by concavity, so it suffices
to bound H(Ber(p)+Bin(3,t)), 0<=t<=1.

Let f(t) denote this five-cell distribution. Use the tangent
inequality from concavity at t0=253/500:
H(f(t)) <= H(f(t0)) + (t-t0) dH/dt(t0).
The derivative is -sum f'_j log_2 f_j because sum f'_j=0.
The exact checker encloses each logarithm by the positive
atanh series and rational tail. It proves even the larger of
the two endpoint tangent values is below H4-1/320.
Therefore one marginal outside the box suffices by subadditivity.

If both marginal bias vectors are in the box, every count
probability is at least p^4 (there is at least one binary
configuration for every count). Let P be the joint law on the
25 count pairs and Q the product of its marginals. The loss
H(A)+H(B)-H(S) is D_2(P||Q)+H(A,B|S).
Writing w_s=max_{3a+4b=s} Q(a,b), this loss equals
-H(S)-sum P(a,b) log_2 Q(a,b), hence is at least
-H(S)-sum P(S=s) log_2 w_s >= -log_2 sum w_s,
by nonnegativity of relative entropy to normalized w.
The two distinct collision fibers are
12: (0,3),(4,0); 16: (0,4),(4,1).
Each removes at least p^8 from the sum of maxima. Hence the
loss is at least -log_2(1-2p^8) > 2p^8/ln(2) > 1/320.
The exact comparison is checked. This completes the proof.

## Effect on the previous four-pool argument

Use the exact same injection, rotation count and grouping in
Weighted-pair-entropy, with its existing hypotheses and
two-sided logarithm premise. Only substitute delta=1/320
in the entropy estimate. For 3<R<9/2, W=log_3(R/3),
beta=1-log_3(2), and a=1-2beta, the residence exponent is

    theta(R) = (H4 W - max(0,W-a)/320)/4.

At R approaching 9/2 the previous coefficient was approximately
0.187362102 (including the earlier small saving). The new limit
is below 0.18728; the rational checker bounds it by approximately
0.18727835638605578. No improvement to the effective finite
deadline is asserted. There is no proof forcing a lower rather
than an upper exit, and no deterministic inference from averages.

Run [pair_entropy_gap.py](../experiments/pair_entropy_gap.py).
Observed output:
    Marginal tangent deficit > 1/320; two collision loss > 1/320
    Tangent deficit lower bound: 0.0034146729328330136
    Collision deficit lower bound: 0.003283902484499461
    New limiting exponent upper bound: 0.18727835638605578
    All exact rational checks passed

Only the finite rational comparisons were executed; the displayed
decimals are illustrative. The analytical argument and prior
four-pool transfer are outside Lean. No new claim of priority.
