# Trace-period lattice and pooled prime-power obstruction

15 December 2026. Paper proof, not a Lean theorem. This is a single-orbit consequence of the trace-conflict identity, not an independence assumption or an application of the external arithmetic tensor theorem.

## Exact finite identities

Use the shortened numerator map
\[
2x_{i+1}=3^{a_i}x_i+qa_i,\quad a_i=x_i\bmod2,\quad z_i=2x_i+q.
\]
Here \(q=1\) is the ordinary integer problem; the rational-cycle tests use positive odd \(q\) coprime to six and reduced numerators. For a lag \(d>0\), set \(\Delta_i=x_{i+d}-x_i\). Direct subtraction gives
\[
2\Delta_{i+1}=3^{a_{i+d}}\Delta_i+(a_{i+d}-a_i)z_i.
\]
For a finite comparison of \(\ell\) steps, let \(G\) be the prime-to-six part of \(\gcd(\Delta_0,\ldots,\Delta_\ell)\). Then exactly
\[
G=\gcd(\Delta_0,\{z_i:0\le i<\ell,\ a_i\ne a_{i+d}\})_{(6')}.
\]
This follows in both directions modulo every integer coprime to six, by the displayed recurrence and the fact that at a conflict the coefficient of \(z_i\) is \(+1\) or \(-1\). No factor is charged separately for overlapping comparisons.

For a word \(w\) of length \(t\), write \(C(w)=\sum_{j<t}2^j3^{\sum_{j<k<t}a_k}\). Then \(2^tz_{i+t}=3^{s(w)}z_i+qC(w)\) and \(0<C(w)\le 3^t-2^t\). At any conflict both \(z_i\) and \(z_{i+d}\) vanish modulo \(G\). Thus for \(q=1\), or reduced rational numerators (where any common modulus at a conflict is coprime to \(q\)),
\[
G\mid C(a_i,\ldots,a_{i+d-1}),\qquad G\le 3^d-2^d.
\]
The same holds for the carry between two conflicts. In particular a comparison of distinct inputs of length \(\ell=\operatorname{bitlength}(|\Delta_0|)\) necessarily encounters a conflict: otherwise \(2^\ell\mid\Delta_0\), a contradiction. No future height bound is needed.

For a nonrepeating positive integer orbit, at every tail and every fixed lag there must eventually be a conflict by the same argument. The prime-to-six gcd over all differences on a tail increases by divisibility when the tail is shortened, but remains bounded by \(3^d-2^d\). It therefore stabilizes to \(G_\infty(d)\). The moduli coprime to six for which the trace eventually has period dividing \(d\) are exactly the divisors of \(G_\infty(d)\). The eventual periods are closed under taking gcd (shift sufficiently far forward before applying the Euclidean algorithm). Thus
\[
G_\infty(\gcd(d,e))=\gcd(G_\infty(d),G_\infty(e)).
\]
In particular \(G_\infty(1)=1\). This constrains simultaneous *eventual periodicity* of modular traces; it does not imply that any of the traces is eventually periodic.

## Primitive cycles: a lattice and a pooled obstruction

Suppose a primitive cycle has length \(n>1\), distinct states, and \(s\) odd steps. Define
\[
G(d)=\gcd_{i\bmod n}(x_{i+d}-x_i)_{(6')},\quad G(n)=0,
\qquad
B=\operatorname{lcm}_{r\mid n,\ r\ \mathrm{prime}}G(n/r).
\]
There is no zero factor in this lcm. For \(d\not\equiv0\bmod n\) the parity word must differ from its shift, since agreement forever would force equality of two states by dyadic injectivity. Each modulus \(m\) coprime to six sees precisely the shifts that are periods of the cyclic residue trace. These form a subgroup of the cyclic group, hence
\[
G(\gcd(d,e))=\gcd(G(d),G(e)),\qquad G(d)=G(\gcd(d,n)).
\]
A prime power \(p^a\) with \(p\ge5\) has proper trace period **if and only if** it divides \(B\). This is a simultaneous lcm, not a product of statistically independent events. A composite divisor of \(B\) itself need not have proper period: distinct prime-power periods can combine to give the full period.

Write \(r_d\) for the number of parity conflicts at lag \(d\), so \(r_d>0\) is even. The shortest gap between cyclic conflict positions has length at most \(\lfloor n/r_d\rfloor\). Applying the positive-carry bound to that gap yields
\[
G(d)\le 3^{\lfloor n/r_d\rfloor}-2^{\lfloor n/r_d\rfloor}.
\]
Another bound uses \(u=\min_i\sum_{j=0}^{d-1}a_{i+j}\le ds/n\). The window count decreases by one on entering its minimum from above; this is a conflict with \(a_i=1,a_{i+d}=0\). Its remaining \(d-1\) bits contain \(u\) ones. Moving those ones as late as possible maximizes the positive carry, giving
\[
G(d)\le 2^{d-u+1}3^u-3^u-2^d <2^{d+1}(3/2)^u.
\]
The window count is nonconstant for every proper shift, since its consecutive difference is \(a_{i+d}-a_i\).

## Asymptotic consequence for hypothetical integer cycles

The minimum-height input is the published linear-form estimate in Lagarias, *Ternary expansions of powers of 2*, J. London Math. Soc. 79 (2009), Lemma 2.2(i), [DOI](https://doi.org/10.1112/jlms/jdn080). For \(p=\log_3 2\), it gives \(|p-s/n|\ge 1/(1200 n^{14.3})\). (The PDF text was retrieved; the screenshot endpoint failed.) The rest of this argument is elementary.

Set \(\Gamma=n\ln2-s\ln3=\sum_{i:a_i=1}\ln(1+1/(3x_i))>0\). Then the minimum \(L\le n/(3\Gamma)\le400n^{14.3}\), using \(\ln3>1\). Also \(\Gamma\le(1+\ln n)/3\) because the states are distinct positive integers.

Fix a proper shift \(d\), with \(r=r_d\). Consider the shifted pair at an index \(i_0\) minimizing \(x_i\). The ratio \(x_{i+d}/x_i\) has product one over a period, so it is at most one at some phase. Propagating from that phase to \(i_0\), the number of positive parity-difference increments is at most \(r/2\); the accumulated positive logarithmic correction is at most \(\Gamma\). Consequently
\[
x_{i_0+d}\le L\,3^{r/2}e^\Gamma.
\]
Let \(h=\lceil\log_2(\max(x_{i_0},x_{i_0+d})+1)\rceil\). Thus \(h+1\le 12+15\lceil\log_2 n\rceil+r\).

A common parity run of length \(k\) at pair height \(h'\) has \(k\le h'\), since its nonzero input difference is divisible by \(2^k\). Each step increases the ceiling log-height by at most one. After a common run and one conflict the new height is at most \(2h'+1\). Summing the resulting geometric bound over the \(r\) conflicts and the terminal common run gives
\[
n\le(2^{r+1}-1)(h+1).
\]
If \(r>\lceil\log_2 n\rceil\), there is nothing to prove; otherwise this inequality gives uniformly in \(d\)
\[
r_d\ge\log_2 n-O(\log\log n).
\]
In particular \(r_*=\min_{0<d<n}r_d=\Omega(\log n)\). There are \(O(\log n/\log\log n)\) distinct prime divisors of \(n\), by bounding their product below by a factorial. Hence
\[
\boxed{\log_2 B\le\omega(n)\frac{n\log_2 3}{r_*}
=O(n/\log\log n)=o(n).}
\]
This uses no independence of residues. It is a necessary condition along any hypothetical family of integer cycles of unbounded primitive length.

Let \(D=2^n-3^s>0\) be the closing denominator. From \(D=2^n(1-e^{-\Gamma})\) and the same linear-form bound, \(\log_2D\ge n-O(\log n)\). Form \(F\) as the product of those *full prime-power components* \(p^{v_p(D)}\) whose residue trace has full period \(n\). Since every omitted component divides \(B\), \(F\ge D/B\), so
\[
\boxed{\log_2F\ge n-O(n/\log\log n).}
\]
The quotient \(D/\gcd(D,B)\) divides \(F\), but its smaller prime powers need not themselves have full period. This statement is about complete prime-power components, not the radical of \(D\); no square-free assumption is justified.

For every such full-period prime-power modulus the \(n\) cyclic residue traces of length \(n\) are distinct. Both full forward and full backward parity words at the \(n\) phases are distinct as well. Thus the three-view observation tensor from [Arithmetic-tensor-observations.md](Arithmetic-tensor-observations.md) is an \(n\)-element diagonal after relabeling. The previously cited tensor lower bound applies to that diagonal under its stated hypotheses. There is still no independently forced upper bound on the tensor cost. Large prime powers with full period are not a contradiction to integrality. A next question is whether the arithmetic of the closing carry supplies a cost or rank restriction on these components which cannot coexist with this near-full logarithmic mass.

## Exact computation and counterexample

[Python experiment](../experiments/trace_period_lattice.py), standard library only, assertions enabled. The run enumerated primitive binary necklaces through length 14 with positive closing denominator and two additional rational cycles (lengths 16 and 18), as well as ordinary positive paths from 1 through 1600 and 120 seeded 100-bit parity lifts. These are finite checks, not a test of the asymptotic integer-cycle theorem. Only one enumerated cycle was integral (the trivial shortened cycle).

Observed: 2,048 primitive rational cycles, 24,209 proper lags, 161,756 cyclic gap checks and equally many lag-carry checks, 341,891 lattice checks, 4,197 prime-power period checks; 140 lags had nontrivial content. On ordinary open paths, 376,316 windows, 4,545,056 lag-carry checks, 942 nontrivial contents. Largest observed content 19 at starts 639 and 2159, lag 3, comparison length 11, first conflict 4. All assertions passed.

A tempting stronger claim \(\gcd(D,B)=1\) is false for reduced rational cycles: word 1000100110001101 has \(D=63349,\ q=5759,\ G(8)=55,\ B=55\), so \(\gcd(D,B)=11\). There were two such counterexamples in the run. This does not disprove the integer-specific bound but forbids inferring coprimality from cyclic word algebra alone. No positive nontrivial integer cycle or divergent orbit has been found or excluded in this pass. No new Lean verification or manuscript compilation is claimed.
