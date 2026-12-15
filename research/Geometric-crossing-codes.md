# Geometric crossing codes and a canonical limiting phase

15 December 2026. Paper proofs, not new Lean theorems. Both scalar questions remain open. Work here is for ordinary positive integer Collatz (\(Q=1\)). See [edit-factor packing](Edit-factor-packing.md) and [mixed height frequencies](Mixed-height-frequencies.md).

## 1. Exact shell coding

Let \(x_{i+1}=T(x_i)=(3^{a_i}x_i+a_i)/2\), \(a_i=x_i\bmod2\), \(S_i=\sum_{j<i}a_j\), \(p=\log_3 2\). Put \(c_i=a_i\ln(1+1/(3x_i))\), \(\phi_i=\log_3 x_0+\sum_{j<i}c_j/\ln3\), \(\ell_i=\lfloor\log_3 x_i\rfloor\). Then \(\log_3 x_i=S_i-pi+\phi_i\). Define \(X=\sum_{i<n}1_{\ell_{i+1}\ne\ell_i}\), the actual count of base-three shell crossings.

**Exact pointwise rule:** \(\ell_{i+1}-\ell_i\in\{-1,0,1\}\) and
\[
1_{\ell_{i+1}\ne\ell_i}=|a_i-1_{x_i<2\cdot3^{\ell_i}}|.
\]
For even input, dividing by two crosses down exactly below the threshold. For odd input, \((3x+1)/2\ge3^{\ell+1}\) iff \(x\ge2\cdot3^\ell\), using integrality. Thus the mantissa determines the bit that would keep the state in its shell.

On any block of steps \([t,t+m)\), use the *terminal phase* \(\phi=\phi_{t+m}\), \(u_i=\phi-pi\), \(e_i=\lfloor u_i\rfloor-\lfloor u_i-(\phi-\phi_i)\rfloor\). These are nonnegative integers. The reference bits \(b_i=\lfloor u_i\rfloor-\lfloor u_{i+1}\rfloor\) form a mechanical word of fixed slope \(p\). Exactly,
\[
\ell_i=S_i+\lfloor u_i\rfloor-e_i,\qquad
a_i=b_i+(\ell_{i+1}-\ell_i)+(e_{i+1}-e_i).
\]
Whenever \(e_i=e_{i+1}\) the mismatch indicator equals the crossing indicator. The absolute difference between block Hamming and crossing counts is at most twice the number of nonzero \(e_i\) over the block including its terminal index. This formula also holds for any phase at least all the block's phases.

## 2. Uniform geometric coding with sublinear error

For \(n\) distinct positive inputs, \(C=\sum_{i<n}c_i/\ln3\le (1+\ln n)/(3\ln3)\) by sorting distinct integers. Split into blocks of length at most \(B\); terminal phases may vary but the slope never does. For one block put \(D=\phi_{t+m}-\phi_t\). If \(D\ge1\), charge all its steps at cost at most \(BD\). Otherwise \(e_i\in\{0,1\}\), and nonzero error requires \(\{u_i\}<D\). For any continued-fraction denominator \(q\) of \(p\), each \(q\) consecutive rotation samples is within \(1/q\) on the circle of a shifted equally spaced grid: use the convergent \(a/q\) and \(|p-a/q|<1/q^2\). The number in an interval of length \(D\) is at most \(qD+4\). Thus over \(m+1\) samples the count is at most \((m+1)D+4(m+1)/q+q\). Tally blocks and add at most \(\lceil n/B\rceil-1\) cuts. There exists a concatenation of fixed-slope mechanical pieces with substitution-and-cut cost \(E\) such that
\[
|E-X|=O((B+1)C+n/q+(n/B+1)q+n/B+1).
\]
In particular \(E\le X+o(n)\), uniformly in the seed, by taking \(B\) of order \(\sqrt n\) and \(q\to\infty\) with \(q=o(B)\). No visit exponent is needed.

An effective power saving follows from Lagarias, *Ternary expansions of powers of 2*, J. London Math. Soc. 79 (2009), 562–588, Lemma 2.2(i)–(ii), https://deepblue.lib.umich.edu/bitstream/handle/2027.42/135390/jlms0562.pdf?sequence=1 : \(|p-a/q|\ge1/(1200q^{14.3})\) and consecutive convergent denominators satisfy \(q'\le1200q^{13.3}\). Choose the largest convergent denominator \(q\le B^{13.3/14.3}\). Then \(q\gg B^{1/14.3}\) and \(q/B\le B^{-1/14.3}\). With \(B\asymp(n/\log(n+1))^{14.3/15.3}\), the error is \(O(n^{14.3/15.3}(\log(n+1))^{1/15.3})\). These are asymptotic absolute estimates, not a practical finite cutoff.

## 3. Fixed-slope capacity and polynomial low visits

Unlike the earlier arbitrary-slope edit model, only substitutions and cuts are needed. At length \(l\), cost at most \(e\) permits at most
\[
P_l(e)=\sum_{t=0}^e {l-1\choose t}
  \left\lceil1+\frac l{t+1}\right\rceil^{t+1}
  \sum_{j=0}^{e-t}{l\choose j}
\]
distinct words, for \(0\le e<l\). Choose the cuts; each mechanical piece of length \(k\) has at most \(k+1\) possible factors (partition the intercept circle at \(k+1\) breakpoints). AM–GM bounds their product by the middle factor. Choose substitution positions; overcounting is harmless.

Assign a cut to its next bit and a substitution to its bit. Every cost occurs in at most \(l\) nonwrapping factor windows. For \(V\) of the inputs \(\le H\), \(l=\lceil\log_2 H\rceil\), their completed length-\(l\) factors are distinct by the dyadic parity bijection modulo \(2^l\); at most \(l-1\) starts are lost at the end. Hence
\[
(e+1)(V-l+1-P_l(e))\le lE.
\]
With \(r=e/l\) bounded by fixed \(0<r_0<1/2\), entropy and AM–GM give
\[
\limsup_{l\to\infty} l^{-1}\log_2 P_l(\lfloor r_0 l\rfloor)
\le g(r_0)=2H_2(r_0/2)+r_0\log_2(2+1/r_0).
\]
Indeed a summand with \(t\) cuts has binomial exponent at most \(H_2(t/l)+H_2((e-t)/l)\le2H_2(r_0/2)\). The ceiling adds at most one, so the piece exponent is at most \(((t+1)/l)\log_2(2+l/(t+1))\), increasing in \((t+1)/l\). Polynomial factors vanish in the limit. Thus \(g(r_0)\to0\).

If \(H=n^A\) for fixed \(A>0\), choose \(r_0>0\) with \(Ag(r_0)<1\). Then \(P_l=o(n)\), and the preceding inequalities imply
\[
V/n\le (X/n)/r_0+o(1).
\]
Consequently sublinear shell crossings force almost every state above every fixed polynomial height; positive-density polynomial low visits force linearly many crossings. This is a geometric reformulation with a forced reference, NOT a guarantee of low visits or low crossings. At critical odd frequency \(S_n/n\to p\) and fixed seed, the phase bound implies \((\ell_n-\ell_0)/n\to0\), so if total crossings have positive lower density, both up and down crossings do. Critical frequency alone places no bound on total crossings.

For a hypothetical family of primitive integer cycles, let \(L\) be the minimum, and \(F/D\) the mechanical extremal minimum as defined in the prior note. That note proves \(L/(F/D)\le3(V(KL)/n+1/K)\) for fixed integer \(K\ge1\) and Lagarias gives \(L=O(n^{14.3})\). Thus \(l\le15\log_2 n\) for large \(n\). Choose \(r_0=1/288\). Since \(H_2(r)\le r(\log_2(1/r)+1/\ln2)\), \(\log_2(576)<9.25\), \(\log_2(290)<8.25\), and \(1/\ln2<1.5\), we have \(g(1/288)<19/288\), so \(15g<1\). Taking limsup and then \(K\to\infty\) gives
\[
\limsup L/(F/D)\le864\limsup X/n.
\]
This is a new conditional bound on a specific geometric statistic, not an improvement for arbitrary edits. A family of cycles with sublinear shell crossings must be asymptotically far below its mechanical extremal minimum.

## 4. One canonical reference on a nonrepeating infinite orbit

This section depends on the earlier mixed-height visit theorem: \(O(H^\beta)\) distinct visits at most \(H\), \(\beta=H_2(p)-0.000055<1\). It is a paper theorem requiring separate audit; even the older exponent \(\alpha<1\) suffices for convergence. Let \(L_t=\min_{i\ge t}x_i\), which tends to infinity by distinctness. Dyadic shells give \(\sum_{i\ge t}x_i^{-1}=O(L_t^{\beta-1})\). Therefore \(\phi_\infty\) exists and \(\epsilon_t=\phi_\infty-\phi_t=O(L_t^{-(1-\beta)})\). Use this one fixed phase in §1, on a tail with \(\epsilon_t<1\).

At error indices \(i<j\), the two rotation phases are in \([0,\epsilon_i)\) since \(\epsilon_j\le\epsilon_i\). Hence \(\|(j-i)p\|<\epsilon_i\). Lagarias's bound implies
\[
j-i>(1200\epsilon_i)^{-1/13.3}.
\]
For any \(N\)-step block in such a tail, starting at \(t\), the number of error indices in its \(N+1\) samples is at most \(1+O(NL_t^{-(1-\beta)/13.3})\). Its Hamming distance from the canonical mechanical reference differs from its shell crossings by at most \(2+O(NL_t^{-(1-\beta)/13.3})\). This does NOT assert that the actual bit word is close to a mechanical word unless crossings themselves are sparse.

## 5. Fine mantissa recurrence is slow

Independent of the visit bound, suppose all inputs between indices \(i\) and \(i+d-1\) are at least \(L\). If the endpoints' fractional base-three logarithms have circular distance \(\eta\), the exact phase identity and \(c_i\le1/(3x_i)\) give
\[
\eta+\frac d{3L\ln3}\ge\|(d)p\|\ge\frac1{1200d^{13.3}}.
\]
If both endpoints are at least \(L\) and in an interval of additive width \(W\), then \(\eta\le W/(L\ln3)\). Consequently \(d\ge(L\ln3/[1200(W+1/3)])^{1/14.3}\), using \(d\ge1\). This supplies a refractory time for near returns with a common intermediate floor, but it does not guarantee such returns. The exponent is weak.

## 6. Exact tests and next obstruction

Run [geometric_crossing_codes.py](../experiments/geometric_crossing_codes.py). Executed: 103,000 pointwise checks (including large powers of three and threshold neighbors), 3,300 distinct-input segments, 190,101 steps, 23,606 blocks, 2,063,749 factor windows; 52,800 nonzero whole-segment phase-error positions. All assertions passed. Terminal phase floors are computed by integer powers and comparisons; a floating log merely initializes the verified integer floor. Finite tests check identities, the discrepancy bound, factor distinctness, and finite capacity/charging, not asymptotic estimates or the nonrepeating infinite hypothesis.

The remaining obstacle is forcing a bound on crossings or enough low visits, or coupling the actual shell walk to congruence constraints in a way that prevents infinite escape and nontrivial cycles. The exact finite shell-bit identity and terminal-phase floor formula are good next Lean targets; do not assume the limiting phase or external irrationality theorem is already formalized. Novelty not established.
