# One endpoint for competing parity prefixes

15 December 2026. Follow-up to [the floor count](Floor-conditioned-budget.md).
The [manuscript](../paper/colored_carry_geometry.tex) gives the shell proof under “An effective bound for high positive inputs”.

## A deterministic incompatibility

Use the shortened map T, with F the next odd return. For every integer t ≥ 0 the two starts
305 + 128t and 307 + 128t have respective seven-bit words 1010001 and 1100100.
Direct iteration gives the same endpoint 65 + 27t. Indeed at t=0 the rows are

* 305, 458, 229, 344, 172, 86, 43, 65
* 307, 461, 692, 346, 173, 260, 130, 65.

Adding 128t preserves the parities and multiplies the shift by 27/128. Taking odd parts therefore identifies both third odd returns. No forward-invariant odd set on which F is injective contains both starts. The same holds within a distinct finite odd segment if both have three returns left. At t divisible by three both inputs are units modulo three. Thus the unit restriction alone misses arbitrarily large conflicts. This is a prohibition on simultaneous presence, with no reason to require either start.

## Counting all such collisions at one cut

Use L, K, k, X, j and the prefix tests of the floor note, so X = 3 times 2^(k+1).
For an odd unit start, write b for the number of odd inputs up to but excluding time h,
m = 3^b and 2^h y = mx + C with y = T^h(x).
In zero-based position i update C to 3C + 2^i for an odd input and leave it alone otherwise, initially C = 0.
Thus C/m < 2^h. Take 1 ≤ h ≤ k+1 and 2^h ≤ L.

**Key.** Retain the pair
$$
 (b,\ y\bmod (3^{b+1}2^{k+1-h})).
$$
At fixed b, equality of keys gives equality of scaled endpoints modulo mX. For L < x ≤ X the translated value mx + C − mL lies strictly between 0 and mX. Equal keys therefore give equal endpoints, and taking odd parts gives equal b-th returns. This forces equal starts on the sets of the floor note after the same terminal discard. No second discard is needed. The no-wrap and finite image cardinality steps under explicit hypotheses are [formalized](../lean/ColoredCarry/MergedEndpoint.lean). The application to F and the following enumeration are paper arguments.

Compute the key image on the larger grid of all odd units up to X passing the word tests, including representatives below L. We need injectivity only on actual retained starts. For each fixed b and common remaining word, the suffix fixes y modulo 2^(k+1-h). The prefix fixes 2^h y modulo m to C and forbids exactly the lift C modulo 3m. This last statement is exact on the relaxed grid. A complete word determines one class modulo 2^(k+1) by the odd slope numerator, so its three representatives vary 2^h y by m times 2^(k+1), traversing all three lifts. Delete the unique multiple of three among the starts. The other two yield distinct keys. Across all prefixes with common b and C modulo m the union thus has size two for one forbidden lift, three for multiple forbidden lifts. Different suffixes are disjoint by parity coding. This counts each endpoint key once, with no independence assumption.

The experiment activates each prefix at its least positive offset d = k−K+1 passing the prefix tests. At each length t with b odd inputs one needs d ≥ t−r, where r is the largest nonnegative integer with c^b > 2^r, c = 3+1/L. Only r up to h matters. For each residue group store the first offset per forbidden lift. Add two at the earliest and one at the second earliest, including ties. Propagate these weights through the suffix exactly as in the floor note.

**Monotonicity and limit.** On this same relaxed grid the key at h determines the next key for h < k+1. Its binary part gives parity, the update divides the modulus by two and multiplies it by three on odd steps, and b increments exactly then. Thus later cuts cannot increase capacity. This observation does not justify using cuts past the no-wrap range on actual paths. For fixed h each key has at most 2^(h−1) preimages on the grid, since there are that many odd-first prefixes and at most one representative per prefix for that key. Hence this fixed cut alone cannot gain an exponential factor in k. Reusing the loss independently on later blocks would ignore the ternary data already fixed by earlier blocks.

## Checks and scope

Run `python3 experiments/merged_budget.py` from the repository root. [Exact output](../experiments/merged_budget_results.txt) gives 145,412 grid inputs across scales and 654 equalities between direct image sizes and the recurrence, including cuts beyond the no-wrap range as tests of the relaxed count only. At the final cuts 1,213 duplicate labels were removed in aggregate. For K=123 through k=512 the total upper bounds including the infinite tail and finite boundary at h=1,8,16,20 were respectively 0.016391106685, 0.016218810625, 0.014794553704 and 0.014166939431. The script uses exact rational comparisons and rounds upward.

Thus the collective logarithmic correction is below **0.014167**, a reduction of about 13.6% from the previous certificate. For the [specified clock](Reverse-anchor.md) with gap above 8653 times 10^(-42), this allows fewer than 1.64 times 10^36 cycles above the floor, still vastly more than one. On an individual distinct segment with all odd inputs above L and coprime to three, a homogeneous factor at most 1/1.0144 suffices for a strict drop. Neither that condition nor a conflicting pair is forced. No claim for arbitrary fixed small seeds, new verification range or improved asymptotic exponent.

For context compare [Barina, §3.3](https://doi.org/10.1007/s11227-025-07337-0) on sieving by common images. Here the charge is for a union of endpoint residues on one injective set, with a separate floor and terminal allowance. No priority claim.

[Actions job 152791367004](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49614167102/job/152791367004) at dd18ea1 built 1,079 jobs and audited 1,261 declarations. Both merged endpoint lemmas use only propext, Classical.choice and Quot.sound. The numerical theorem has no kernel certificate.

Rechecked after concurrent Lean edits at [a5670df](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49614465246/job/152792437734), 1,080 jobs and 1,313 declarations passed the same audit. The default local pdfLaTeX format was unavailable. Tectonic built the 112-page manuscript. The Python rerun matched the stored output byte for byte.
