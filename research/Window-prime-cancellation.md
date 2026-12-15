# How much does an endpoint prime cut exclude?

15 December 2026. [Manuscript, Theorem 18.8 and §19](../paper/colored_carry_geometry.tex). The complete proofs are there. This note records the scope, attempts to break the arguments and reproducible checks. Both scalar problems remain open. No priority claim.

## 1. A cut one can charge on a single path

Write the parity bits in time order. Let $w_i$ be the next $n$ bits at $i$, $s_i$ their sum, and $H_i$ their carry, so $2^nx_{i+n}=3^{s_i}x_i+H_i$. The signed closing denominator is $D_i=2^n-3^{s_i}$. The part that cancels is

$$G_i=\gcd(H_i,|D_i|)=\gcd(x_{i+n}-x_i,|D_i|).$$

Thus for a prime power dividing $D_i$ one can read its cancellation from the two endpoints. This uses different data from [the complete trace](Prime-cuts.md). The reduced denominator $|D_i|/G_i$ belongs to the rational periodic point of the **word**. It need not be the denominator of any observed orbit state.

* When $a_i=a_{i+n}$, advancing the window rotates the word. The full cancellation is repeated. For example 10101010 has width-four cancellations 7,7,7,7,7. Merge all such consecutive observations.
* Between two resulting representatives at distance $r\le n$, the discarded and arriving strings $u,v$ of length $r$ differ. If the counts differ by $\delta>0$, every common factor divides $3^\delta-1$. At equal counts every common factor divides the nonzero $H(u)-H(v)$. This follows by rotating the shared block to the front. In either case the common part is less than $3^r$. A prime power $P$ therefore needs at least $\lceil\log_3(P+1)\rceil$ shifts before reuse across a mismatch. For the smallest primes the arithmetic gives the stronger minimum of three shifts.
* The same prime can return. The word 011000110 has width-six cancellations 5,1,1,5. The common count at its ends is two and the short carries 10 and 5 differ by exactly five. The word 00001111 shows reuse at unequal counts, with 15 and 65 at its ends.
* For any set of representatives of diameter at most $n$, pay for each prime's largest exponent with the lcm of the closing denominators. Pay for every additional exponent with the gcd against an index having that largest exponent. The product of all pair gcds is an upper bound on this expense. It may overpay, so it gives no lower bound on available information.

In particular if $B$ different odd counts occur at $N$ consecutive starts, at most $O_\theta(B(1+N/n))$ representatives cancel a factor $\ge3^{\theta n}$. For one infinite sequence with limiting odd frequency $p\in(0,1)$, consider all mismatched pairs from the first and last quarters of a long prefix. Except on a vanishing fraction, the intervening words have reduced denominator of logarithm $(\max(\log 2,p\log3)+o(1))$ times their length. This applies even at the critical frequency. It requires no random parity assumption. It allows exceptional lags, and at an exact period there are no mismatches to charge.

## 2. Fixed multipliers and the effect of simultaneous prime cuts

Now use a **uniform word of prescribed length and count**, with $s/n$ in a fixed compact subinterval of $(0,1)$. Conditioning on the count precludes getting a saving merely from changing the multiplier.

1. For $M$ coprime to 6 and any prescribed residue, the relative error from probability $1/M$ is stretched exponentially small through $M=\exp(\sqrt n)$. It is smaller than any specified inverse power through $\exp(c n/\log n)$ for a sufficiently small corresponding $c$. This includes a joint list of compatible prime-power targets at one endpoint, charged at its lcm. It permits frozen outer words around the free interval.
2. For any $D_0\le e^{Kn}$ coprime to 6, the entire vector of truncated valuations of a unit affine translate of $H$ at the primes of $D_0$ has the gcd law of a uniform residue up to $O(e^{-c\sqrt n})$ in total variation. The proof even weights errors by a small positive power of the gcd. With $D_0=|2^n-3^s|$, the comparison law for the reduced denominator at $d\mid D_0$ is $\varphi(d)/D_0$. The expected logarithm of the cancelled part is $O(\log n)$. The unweighted and logarithmic conclusions persist for primitive necklaces.
3. All prefix sums may be restricted between prescribed lower and upper bounds simultaneously, provided at least an $\exp(-n^{1/10})$ fraction of the count class survives. The resulting relative endpoint estimate through $\exp(n^{1/10})$ and the total variation estimate for the full gcd have error $O(\exp(-c n^{1/10}))$. The exponents were chosen to separate the error terms.

The minimum-cycle test $3^{S_j}/2^j\ge \min(1,3^s/2^n)$ at **every** prefix is covered. For positive $D$ it is necessary because all positive affine correction factors in a prefix multiply to at most the correction of the whole cycle. At least one rotation per word passes by centering the counts. For negative $D$ the test guarantees no descent across the segment. For the least positive representative of each dyadic cylinder, replacing that test by actual no descent changes an exponentially small proportion in this ensemble. This last step uses the two-fixed-logarithm consequence of Baker and Wüstholz. At 1 the word 101 survives three actual steps while failing the multiplier test at two steps, so literal equality would be false.

### Proof checks and failed shortcuts

* Tao's [Syracuse Fourier analysis](https://doi.org/10.1017/fmp.2022.8) also conditions adjacent variables on pair sums. Its geometric valuations and modulus $3^n$ require different estimates. Here 01 and 10 have the same slope and differ by one unit of carry. The ordered pair counts can affect all earlier frequencies. Only the next pair count is independent of the current phase in reverse order, before conditioning on the total count. The squared cosine estimate uses precisely this fact. Splitting at the midpoint and summing over the two half-counts before division by the binomial mass avoids a factor $M$ in pointwise inversion.
* For a fixed ordered path of counts, successive centered frequencies have digits $(4h_{j+1}-3^{b_j}h_j)/M$ in $[-6,6]$. The first $\lceil\log_4 M\rceil$ digits recover the initial frequency. A large phase can pay for two neighboring digits. Hölder over disjoint blocks sums the frequency errors. A direct union over all frequencies would give a substantially shorter range.
* To compare full gcd laws, Möbius inversion over divisors costs at most $2^{\omega(m)}$ copies of the error at $m$. Large divisors require a separate argument. A suffix of length $\min(n,\lfloor\log_3 m\rfloor)$ has carry below $m$. At fixed suffix count, one residue then specifies at most one suffix. This only bounds the mass of an atom. It does not establish disappearance of a specific atom.
* For the prefix restriction, temporarily free a nonempty subset of $k=\lfloor n^{1/10}\rfloor$ spaced intervals of length $\lfloor n^{1/4}\rfloor$. In each relaxed event one interval is free at its own fixed count. The alternating sum over subsets has an error when every interval contains a failure and all exterior tests pass. Each left endpoint must then land in a union of two strips of width at most the interval length. The long fresh gaps make the probability of hitting all strips at most $\exp(-c k\log n)$ before the final normalization. The three-interval experiment below finds nonzero errors. Omitting this term would be wrong.
* A relative law for the integer atom fails even on counting grounds whenever $\binom ns/|D|\to0$. The uniform expected number is then less than one and tends to zero. A true count of zero gives relative error one, while any positive count has unbounded relative error. At $(5,3)$ all ten words have denominator 5. The comparison puts probability $1/5$ on integrality. A small total variation estimate alone cannot exclude an integer cycle.

## 3. How large must a realizing seed be?

For fixed positive odd $Q$, $2x_{i+1}=3^{a_i}x_i+Qa_i$ and $z_i=2x_i+Q$. An exclusive prime divides just one $z_i$ in the segment. For $s\ge\epsilon n$ every word has a positive lift giving every position such a prime above $(n+1)^2$, with at most

$$n+3\log_2 n+3\log_2\log n+O_{Q,\epsilon}(1)$$

bits. The earlier all-word estimate was $n+O_Q((\log n)^2)$ bits. After removing fixed powers of three in the lift family, all but possibly one of the primitive linear forms have logarithm $\gg n$. Two exceptional positions near the end would violate the positive gap carry bound. A second moment over forbidden primes suffices at the ordinary positions. The possible exception uses the first moment. Each joint divisibility costs one residue modulo the lcm plus a rounding term. Summing that term explicitly determines the coefficient 3 in this proof.

The family $0^{n-s-1}1^s0$ with $Q=1$ has last gap $3^s(2u+1)$ for lift index $u$. It needs at least $n+2\log_2 n-O(1)$ bits. This includes both the critical count and the strongly growing example $1^{n-1}0$. The exponent gap 2 versus 3 is open. The all-zero word and arbitrarily sparse words are outside the upper bound just proved.

## 4. Executed checks

| Reproduction files | Observed checks |
|---|---|
| [Window divisors](../experiments/window_divisors.py) · [output](../experiments/window_divisors_results.json) | Every $2n$-bit input through $n=8$, plus four trajectories. 899,632 representative pairs, 4,581 sharing a factor and 936 sharing one at distance three. 221 integer endpoint identities. |
| [Fixed count](../experiments/fixed_count_cuts.py) · [output](../experiments/fixed_count_cuts_results.json) | 188,244 centered starts over 2,250 count paths. Digit magnitude six attained. All 1,048,554 nonzero words at lengths 2 through 19 checked for rotation and denominator counts. Dynamic counts at five moduli through length 192, with direct enumeration through length 11. |
| [Prefix barriers](../experiments/prefix_barrier_cuts.py) · [output](../experiments/prefix_barrier_cuts_results.json) | At length 16 the three-interval residuals were 3 and 9 for counts 10 and 11. Checked actual representatives through length 18 at the first supercritical count. At width 108 and count 68, modulo 385, maximum relative error was below $3.45\cdot10^{-9}$ without the test and $4.31\cdot10^{-9}$ with it. |
| [Dense lifts](../experiments/dense_prime_lifts.py) · [output](../experiments/dense_prime_lifts_results.json) | 9,728 cases at lengths 8, 10, 12 for $Q=1,3$ and $3s\ge n$. 8,863 succeeded on the first lift and all by offset three. Verified the lower-bound obstruction through the first 5,941 lifts at length 108 and 18,625 at length 192. |
| [Small seeds](../experiments/small_seed_cuts.py) · [output](../experiments/small_seed_cuts_results.json) | Of the positive starts below $2^{20}$, exactly 41 have 69 odd steps in 108 steps and no value below the start. All 41 pass the prefix multiplier test, including 192751. The carries occupy 39 residues modulo 385 with two colliding pairs. |

Run at the repository root with Python assertions enabled. The five outputs were rerun and compared byte for byte.

~~~sh
for t in window_divisors fixed_count_cuts prefix_barrier_cuts dense_prime_lifts small_seed_cuts
do
  python3 -B "experiments/$t.py" > "/tmp/$t.json" || exit 1
  diff -u "experiments/$t"_results.json "/tmp/$t.json" || exit 1
done
cd lean
lake build
lake env lean Audit.lean
lake env leanchecker -v ColoredCarry
~~~

[CarryFrequency](../lean/ColoredCarry/CarryFrequency.lean) checks digit recovery, uniqueness, size and support. [WindowDivisors](../lean/ColoredCarry/WindowDivisors.lean) checks the common-divisor inequalities under the stated unit, carry and count hypotheses. Rotation, the application to words, the product estimate here, analytic arguments and asymptotics remain paper proofs. Local build and audit at 4943c31 passed, followed by kernel replay on 31 modules. Actual GitHub logs at [b6607ea](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49474400070/job/152302346442) and [4943c31](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49475010441/job/152304345954) report 976 and 986 audited declarations respectively. The latter build completed 1,062 jobs.

## 5. What would change the conclusion?

An endpoint modulus in the proven range removes a predictable fraction of candidate words even after a full set of reasonably frequent prefix tests. To exclude a cycle, one needs control of the extreme event where all factors cancel together. To exclude divergence, one needs an arithmetic restriction on the very sparse words selected by starts of bit length much shorter than the observation time. The theorem requires mass at least $\exp(-n^{1/10})$ and does not justify either inference. A specific next test is to reverse the endpoint equation with a small-height bound and compare the surviving suffixes against the fixed-count model, paying for every chosen residue.


**Initial small-seed test.** At $(n,s)=(108,69)$ the full multiplier class hits all 385 residues. Restricting to starts below $2^{20}$ leaves 41 words, so at least 344 missing residues are automatic. For comparison, 41 independent uniform draws would have $820/385$ expected colliding pairs. The observed two collisions provide no evidence of a further arithmetic saving. This comparison assumes independence only in the benchmark. Zero carry modulo 385 is absent, but it is not required by no descent. Next test families with many more starts per residue and a target forced in advance by the endpoint equation.
