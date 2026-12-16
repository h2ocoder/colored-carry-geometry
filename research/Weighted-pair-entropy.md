# Grouping the four-row carry count saves entropy

15 December 2026. Follow-up to [Escape time](Escape-time.md) and [Dilated sums](Dilated-sums.md). This is a paper argument, not a Lean theorem. It uses the same two-sided logarithmic estimate and the four-pool injectivity proof as Escape time; no new external hypothesis is introduced.

Let \(3<R<9/2\) be fixed, \(p=\log_3 2\), \(\beta=1-p\), \(a=1-2\beta\), \(W_0=\log_3(R/3)\), and \(H_4=H(\operatorname{Bin}(4,1/2))=3-\tfrac38\log_2 6\) in bits. Put \(\delta=2^{-21}\). Any stretch of the shortened positive-integer map that stays in \([m,Rm]\) has length at most

\[
 m^{\theta(R)+o(1)},\qquad
 \theta(R)=\frac{H_4 W_0-\delta\max(0,W_0-a)}4 .
\]

The improvement over Escape time's asymptotic coefficient is strictly positive for \(R>4\), since \(3^{1+a}=4\). It is intentionally conservative. As \(R\uparrow 9/2\), the old coefficient tends to approximately .187362114776, the new one to .187362101996. The exact arithmetic checker proves that the old limit is above .18736211 and the new limit below .18736211. The existing explicit finite deadline is unchanged; this refinement has not been made effective at its stated cutoff.

## 1. Information lemma without independence of the two counts

Choose four independent rows, not necessarily identically distributed. In each row observe an arbitrary pair of binary random variables, which may be dependent. Let \(A,B\) be the respective totals and let \(S=3A+4B\). Then

\[
 H(S)\le 2H_4-\delta .
\]

Each marginal is a sum of four independent Bernoulli variables. Its entropy is at most \(H_4\), as in Escape time, section 4. To recall the argument: average any two Bernoulli parameters at fixed sum; increasing their product increases entropy since the count probabilities are log-concave and the derivative is the weighted sum of \(\log(f_{j+1}^2/(f_j f_{j+2}))\). Log-concavity follows by induction under convolution with a Bernoulli law (or by Newton's inequalities). Interior parameters suffice by continuity. Among maximizers choose one minimizing the sum of the squared parameters, so all parameters are equal. For a common parameter \(t\le1/2\), set \(u=t(1-t)\). The binomial entropy is \(4h_2(t)-8u+(16-6\log_2 6)u^2\). Since \(dh_2(t)/du=\log_2((1-t)/t)/(1-2t)\ge2/\ln2\), it is strictly increasing in \(u\); symmetry handles \(t>1/2\).

Suppose instead \(H(S)>2H_4-\delta\). The exact identity
\[
 H(S)=H(A)+H(B)-I(A;B)-H(A,B\mid S)
\]
forces both marginal entropies above \(H_4-\delta\), and both nonnegative losses below \(\delta\). Each probability of each marginal exceeds \(\epsilon=1/256\). Indeed if a probability is \(r\le\epsilon\), the entropy is at most \(h_2(r)+2(1-r)\le h_2(\epsilon)+2(1-\epsilon)<H_4-\delta\). The last strict comparison has the rational upper bound \(8\epsilon+\epsilon/\ln2+2(1-\epsilon)\), checked by the script.

Write \(P\) for the joint law and \(Q\) for the product of its marginals. Each cell of \(Q\) has probability above \(2^{-16}\). If some joint cell satisfies \(P_i\le Q_i/2\), then the relative entropy in nats obeys
\[
 D(P\|Q)\ge \sum_i(\sqrt{P_i}-\sqrt{Q_i})^2
 \ge Q_i(1-1/\sqrt2)^2 > Q_i/16 > 2^{-20}.
\]
The first inequality follows from \(-\ln x\ge2(1-\sqrt x)\), with zero masses treated by continuity. Converting to bits only increases this bound, contradicting \(I(A;B)<\delta\). Thus each joint cell has probability above \(2^{-17}\).

But \((A,B)=(4,0)\) and \((0,3)\) yield the same \(S=12\). They are the only two solutions in \(\{0,1,2,3,4\}^2\) at that value. Their contribution to \(H(A,B\mid S)\) is at least twice the smaller of their masses, because \(h_2(v)\ge2\min(v,1-v)\) by concavity. It exceeds \(2^{-16}\), another contradiction. This proves the information lemma. It does not assert that the two counts are independent or that the extremum occurs at independent fair rows.

## 2. Application to the four-pool proof

Use the setup of Escape time, sections 1--3. For contradiction take a low stretch of length \(N=\lfloor m^\gamma\rfloor\), where \(\theta(R)<\gamma<1/5.13\). Fix a sufficiently small padding and four separated phase pools near .5, as in its asymptotic extension. Each pool contains \(\gg N\) inputs by uniform rotation counting. The power-sum comparison recovers all four inputs from their initial normalized sum, since three cross-pool root distances are bounded below by fixed constants while the one within-pool distance would have to be \(O(N/m)\), smaller than the logarithmic spacing \(\gg N^{-4.13}\). This is the same four-pool injection; it is not an ensemble-to-orbit inference.

Choose \(W\) strictly between \(W_0\) and \(\beta\), close enough to \(W_0\) that \(4\gamma> H_4 W-\delta\max(0,W-a)\). Shrink the padding so that only phases \(z_t\in[0,W]\) can have a nonzero level digit. In the full variable interval \([0,\beta)\) use the singleton/pair grouping of Dilated sums. A pair starts at phase \(z\in[a,\beta)\), its second variable position is two steps later at phase \(z-a\), and its propagation multiplier is \(3/4\). Such pairs do not overlap. Both positions can be active only for \(z\in[a,W]\). The actual number of potentially active pairs is \(P=(\max(0,W-a)+o(1))\ell\), and potentially active positions total \(V=(W+o(1))\ell\), for a window of \(\ell=\lceil\log_2 m\rceil+O(1)\) steps. Endpoint changes of \(O(1)\) do not affect these estimates. The rotation starts at .5 plus small padding, so the starting digit is forced and no pair straddles the initial cut. Extend the final cut at most two steps to include any whole pair. All estimates are for this one common frame.

Instead of recording both digit counts at a pair, record their weighted count \(3A+4B\). At a singleton record its ordinary count. Iterating
\[
 2 Z_{i,t+1}=3^{c_t}Z_{i,t}+3-2e_{i,t+1}
\]
shows that identical grouped records give identical initial sums modulo \(2^\ell\): differences at each pair cancel because their propagation ratio is \(3/4\); singleton differences are zero. The common homogeneous multiplier numerator is odd. Choose the additive constant in \(\ell\) large enough that the sum of four positive \(Z\)'s is below \(2^\ell\), so equality is exact. Hence the grouped record determines the four selected inputs.

Draw independently and uniformly from the four pools, with replacement between independent choices (the pools themselves are disjoint). The record has entropy \(4\log_2 N-O(1)\) by injectivity. Each fully active pair costs at most \(2H_4-\delta\) by section 1, a pair with one active digit costs at most \(H_4\), and inactive positions cost zero. No independence is needed between different pairs or time positions. Subadditivity of entropy gives
\[
 4\log_2 N-O(1)\le H_4 V-\delta P
 = [H_4 W-\delta\max(0,W-a)+o(1)]\ell .
\]
This contradicts the choice of \(\gamma,W\). Letting \(\gamma\) decrease to the claimed exponent proves the bound. The saving pays for each pair once, without counting the overlapping two-step windows as independent observations.

## 3. Exact checks and scope

Run [weighted_pair_entropy.py](../experiments/weighted_pair_entropy.py) with assertions enabled. Observed output:

    Exact marginal entropy cutoff, information gap, and limiting exponent passed
    Count-pair combinations: 625; collision values: 12, 16
    Old limiting exponent > 0.18736211; new limiting exponent < 0.18736211
    Uniform row law: 256 outcomes; both ambiguous outputs have mass 5/256

Logarithms are enclosed using a positive series and rational tail, not floating-point tests. The 625 checks compare all possible pairs of four-row counts; the 256-outcome uniform example is an illustration, not a maximization proof. No large Collatz stretch was enumerated. The information argument and its dynamical transfer remain outside Lean. The result leaves upward exit and subsequent return possible, and it is not a proof of boundedness or cycle exclusion.

A stronger explicit gap could use the Poisson-binomial structure rather than only the marginal support and entropy. The next structural target is to extend the grouped count to blocks with consecutive variable times (where the old pair reset fails) and to test whether a common-orbit constraint imposes additional entropy loss beyond the independent-row upper bound.
