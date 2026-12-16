# A forced excursion every 246 states and the limits of carry residues

15 December 2026. We examine the **first possible length** from [Open-prefix](Open-prefix.md), not every possible first contraction. Write
$$
 n=10439860591,\quad s=6586818670,\quad X=28\cdot10^{18},\quad
 D=2^n-3^s,\quad E=1120000000.
$$
Let $x=x_0\ge X$ and suppose the first homogeneous contraction at n of the shortened positive map fails to drop. The prior proof gives the odd count s, $x<120.23\cdot2^{60}$, and $x_n=x+e$ with $0\le e<E$. Equality would close a cycle below the [externally verified range](https://pcbarina.fit.vut.cz/). We keep the external premise separate and only use it to pass from nonnegative to positive e. Every proper prefix expands and all inputs after the odd start are units modulo three.

**Main restriction.** Among $x_1,\ldots,x_n$, every 246 consecutive states contain one strictly above $5x$. At least **42,438,457** different indices must therefore exceed that level. This conclusion uses an exhaustive finite calculation. It does not use a random orbit model or assume return. The independent [cycle spread estimate](Finite-band.md) uses periodicity and a different height threshold.

## 1. A finite obstruction to a long stay in a band

In fact, if 246 successive states are units modulo three and their minimum a lies in $[X,605\cdot2^{60})$, their maximum exceeds $5a$. Suppose otherwise. Pick a minimum. It has either 121 following steps or 125 preceding steps within this block, since $120+1+124=245$. The following bounds rule out both alternatives. Applied to a hypothetical block entirely at or below $5x$, its minimum is in the stated range. Take disjoint blocks for the count.

[Enumeration](../experiments/endpoint_excursions.cpp) · [Output](../experiments/endpoint_excursions_results.txt). For t steps from a minimum, with b odd updates, the forward ratio $3^b/2^t$ is strictly above one by the ordering theorem of Open-prefix §1 and at most five by positivity of the carry. In the backward direction the homogeneous ratio $2^t/3^b$ exceeds one because the earlier state is at least a and the forward subpath contracts (again by ordering). For $t\le69$ it is at most
$$
 5(1+1/(3X))^t\le 5/(1-69/(3X))<5.00001
$$
by multiplying the forward correction factors. Thus the initial word filters are necessary. Later the code uses the relaxed real interval $[a,5.00001a]$ in both directions.

The search maintains the complete progression of anchors and current states, with a shared nonnegative parameter q.

* Forward, the pair is $(r+2^t q,z+3^b q)$. Split q by parity, since $3^b$ is odd. Update each representative by its true branch and discard a child if the ratio test fails. At depth 67 enumerate every lift in the anchor range and iterate directly.
* Backward, the pair is $(r+3^b q,z+2^t q)$. The even predecessor doubles the state. The odd predecessor requires $z+2^t q\equiv2\bmod3$. Select this unique class of q, then apply $(2y-1)/3$ to the lifted y. Substitution gives the new stride $2^{t+1}$ and triples the anchor modulus. At depth 69 enumerate all lifts. Check the anchor and current state are units and continue with both allowed unit predecessors. Relaxing any intervening unit checks only enlarges the search.

Both start at $(q,q)$. Integer arithmetic suffices. The table uses $3^{60}<2^{96}$ and multiplies by at most 500001. Along retained branches the ratio tests imply $b<60$ through depth 69. Representative anchors are below their modulus. Forward states before lifting are at most $2\cdot3^b$ by the affine formula or induction, and reverse representatives are below $2^t$ by the inverse recurrence. At each cut all leaves have 43 odd steps. The lift index is below 6 and the direct extension tests stay below $2^{100}$ even after the comparison multiplications. Unsigned 128-bit arithmetic and 64-bit counters suffice. The recursion ceiling of 256 was never reached. The reported longest depths are upper bounds for the original band since the relaxation also admits extra paths.

| Direction | Filtered words | Lifts entering direct check | Longest retained depth |
|---|---:|---:|---:|
| Forward | 191,102,976 | 867,001,163 | 120 |
| Backward | 573,308,928 | 779,552,323 | 124 |

An initial run with anchor cap $121\cdot2^{60}$ gave depths 117 and 119. Widening the cap fivefold permits the moving minimum argument above. The checker recomputes both leaf counts by a separate count recurrence and replays each longest witness by forward iteration. These cross-checks alone do not certify exhaustiveness.

## 2. Recovering the endpoint pair

Let C be the forward carry of the whole word. The cleared affine equation is exactly
$$
 C=Dx+2^n e.
$$
[Lean](../lean/ColoredCarry/EndpointDefect.lean) proves this identity and uniqueness of displacement given the carry modulo any odd divisor of D wider than the displacement interval. [CI](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49632739808/job/152857984544) built 1,086 jobs, audited 1,441 declarations and reported only propext, Classical.choice and Quot.sound for the new lemmas.

[Trial division](../experiments/defect_primes.cpp) · [Output](../experiments/defect_primes_results.txt). Among 56,622,753 primes below E the only divisors of D are 79, 1153 and 5821007. Each occurs to exponent one by direct reduction modulo its square. The sieve skips even numbers and modular products are below $E^2<2^{64}$. Write
$$
 P=79\cdot1153\cdot5821007=530218064609.
$$
For positive e the rational closing point $C/D$ therefore has denominator $D/g$ with
$$
 g=\gcd(D,e)\in\{1,79,1153,91087,5821007,459859553\}.
$$
This follows by checking the squarefree products below E. For the next decoding step only the three individual valuations are needed.

One residue modulo $P^3$ (117 bits) suffices to **recover** a proposed pair. Reduce $C2^{-n}$ modulo P to get e, rejecting values outside the interval. Then reduce
$$
 ((C-2^n e)/P)(D/P)^{-1}\pmod {P^2}
$$
to get x, since $P^2>605\cdot2^{60}$. This is uniqueness conditional on the exact equation. It cannot establish that the encoded word is followed by x.

## 3. Explicit limitation of the combined test

There are symbolic first-contraction words at these exact counts with all the following properties at once:

* They decode to $x=2^{66}-1$ and $y=x+1$ modulo $P^3$.
* The first 245 bits agree with the actual path of x. The last 105 bits describe a genuine path into y with 43 odd updates. Thus the cleared equation also holds modulo $2^{245}$ and $3^{43}$, by expanding the carry at those cuts.
* Every 246 consecutive positions among 1 through n contain a prefix multiplier greater than five.
* The actual orbit of x drops at step 246. So none of these words realizes the proposed displacement at the stated start.

The combined modulus $P^3 2^{245}3^{43}$ has 430 bits. The following counting argument avoids enumerating billion-step paths. Define $a_j=\lceil j s/n\rceil$. For $0<j<n$ it equals $\lceil j\log_3 2\rceil$ by coprimality and $0<n(n\ln2-s\ln3)<\ln3$. Follow the actual first 245 bits, reaching odd count $155=a_{245}$. The next true bit is zero. Our first burst instead begins with one.

From position 245 use 57,999,223 chunks of length 180, ending 206 positions before n. In each chunk starting at i use five ones, then zeros until the base count catches up, then the base increments. Formally at offset j the count is $\max(a_{i+j},a_i+\min(j,5))$. From offset 12 on this is the base. Independently replace selected 01 pairs in the final 168 bits of a chunk by 10. This only raises an intermediate count. Each chunk reaches multiplier above five at offset 5.

Use 86 ones followed by 15 zeros to bridge to the last 105 bits. The count at the bridge endpoint is $s-43$ and the multiplier there exceeds one. To construct the final bits, proceed backwards from y. Use an odd predecessor if legal, above y and a unit modulo three, otherwise double. Stop at 43 odd steps. The [checker](../experiments/defect_gate.py) verifies the length, the endpoint and $2^t>3^b$ for every nonempty reverse prefix. Hence every corresponding proper forward prefix expands by the base-count identity (its count is strictly above $(n-t)s/n$, since $b<t\log_3 2$ and the ceilings agree). The high values at offset five of the initial piece, each chunk and the bridge have gaps at most 245, with 201 final positions after the bridge peak. This establishes the asserted excursions.

It remains to set the forward residue. Use only 60 consecutive eligible sites in each of the first 20,000 chunks. There are at least 61 zeros in each final 168-bit base piece and only the last bit may lack a following one. Sites are disjoint, with spacings 2 or 3 since $1/2<s/n<2/3$. Each swap at zero-based position i changes C by $-2^i3^{s-S_i-1}$, where $S_i$ counts preceding ones. These increments add independently. Consecutive increments have ratios $4/3$ or $8/9$.

Put $m=P^3$. For a nonzero character modulo m, take centered residues z of its frequency times those increments. If every $|z|<m/17$ in a chunk, the relations $3z'=4z$ or $9z'=8z$ hold over the integers because the differences are multiples of m smaller than m. Chaining forces the last residue divisible by $2^{118}>m$, impossible since every increment is a unit. Thus at least one of the 60 binary choices in each chunk has normalized Fourier magnitude
$$
 |\cos(\pi z/m)|\le 1-2/17^2=287/289
$$
using $1-\cos(\pi t)=2\sin^2(\pi t/2)\ge2t^2$ on $[0,1/2]$. For uniform independent **symbolic choices**, the sum of all nonprincipal magnitudes is below $m(287/289)^{20000}<1/2$. By finite Fourier inversion each residue occurs with probability between $1/(2m)$ and $3/(2m)$. In particular the desired target $Dx+2^n$ occurs. This adapts the [two-carry argument](Dual-sum-bounds.md) to a specific displacement and two fixed boundary pieces. There is no probabilistic assumption on the arithmetic orbit.

## Reproduction and limits

Run from the repository root with assertions enabled.

~~~sh
g++ -O3 -std=c++17 -Wall -Wextra experiments/endpoint_excursions.cpp -o /tmp/excursions
/tmp/excursions
g++ -O3 -std=c++17 -Wall -Wextra experiments/defect_primes.cpp -o /tmp/defect-primes
/tmp/defect-primes
python3 experiments/defect_gate.py
~~~

[Checker output](../experiments/defect_gate_results.txt). The Python checker reads the saved scan results. Its initial output parser used the wrong field and a first construction draft miscounted the bridge as 99 steps. The corrected version uses 101 and verifies the final counts. The finite searches, prime valuations, Fourier proof and all numerical conclusions are outside the Lean verification. The synthetic example fails immediately after its prescribed prefix. Next couple residue tests to the actual successive parity lifts of the decoded x, retaining the same y. The argument has not excluded every positive displacement or addressed arbitrary escaping trajectories.
