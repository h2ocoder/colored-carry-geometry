# Open windows and the parity-independent shifted growth factor

15 December 2026. Paper proof and exact arithmetic regression checks; no new Lean claim.

## Exact growth on one actual trajectory

For the shortened map and bit a=x mod 2, both branches satisfy
$$2(4T(x)+1)=3^a(4x+2).$$
Consequently for N successive steps of a positive integer orbit, with s odd inputs and lambda=N ln 2-s ln 3,
$$\log\frac{4x_N+1}{4x_0+1}=-\lambda+\sum_{i<N}\log\left(1+\frac1{4x_i+1}\right)<-\lambda+\frac14\sum_{i<N}\frac1{x_i}.$$
The quarter shift removes the need for a cyclic reciprocal cancellation or a separate reciprocal endpoint error. It is exact before the last inequality. In particular, non-descent implies lambda < R/4 where R is the reciprocal sum over those SAME inputs. No density or independence premise.

## Pay for open window boundaries

Take N distinct inputs x_0,...,x_(N-1), all >=m, none divisible by three, and suppose 2^71<=m<2376*2^60. The terminal state is positive but need not be distinct. In proving the non-descent restriction, assume x_N>=x_0 (otherwise descent is already proved); in particular the terminal state also obeys the floor m. This is needed for the last complete window's terminal shell. Define h, c, E, W, J, gamma, G, r and V as in [Shared-lifts](Shared-lifts.md), with K=70 and beta=1.07. Only starts i=0,...,N-K have a complete window. The earlier local transfer argument gives retained mass <2^17.48: it needs only the starting interval, distinctness, the common forbidden ternary lift, and the floor through the window, not closure. We reuse the recorded exact mass, and recheck its exponent (not a fresh transfer run).

Put d_j equal to the number of complete windows containing j. Then
$$\sum_{i=0}^{N-K}V_i=\frac{\beta}{r}\sum_{j<N}d_j w_j+
\sum_{i=0}^{N-K}G(h_i)-\frac1K\sum_{j<N}d_jG(h_j).$$
Since d_j<=K, the first term is <=K beta W/r. For N>=2K, the only positive coefficients of G in the remaining terms occur at the leading K-1 positions, with coefficients 1-(j+1)/K. The trailing coefficients are nonpositive. Since 0<=G<=10 the net error is <=5(K-1)=345. This explicitly pays the leading boundary; the missing terminal starts are accounted for by F>=N-J-B_0-(K-1), where B_0=1,074,088 and F is the retained count.

For N>=N_0=114208327604>2^36.73, let b=(36.73-17.48)/(K beta)=385/1498 and c=b+3/(2K beta)=415/1498. Jensen and the retained mass bound give, for F>0,
$$K\beta W/r+345\ge F\log_2(F/2^{17.48})\ge K\beta [Nb-c(N-F)].$$
The lower bound on W after subtraction of 345 is trivial when F=0. Since E>=W+(80/81-0.62)J and c<80/81-0.62, it follows that
$$E/N\ge (1-10^{-12})\left[b-c(B_0+K-1)/N-345/(K\beta N)\right].$$
Here the bracket is positive for N>=N_0, and r>1-10^-12. This uses every input at most K times, explicitly compensating overlap by dividing by K; it does not concatenate independent transfer discounts.

## Mean phase and conditional descent

The [grid argument](Cycle-spread.md#4-average-over-the-cycle) applies on disjoint complete q=16785921 blocks of this open segment. Each has arc discrepancy <10^-6. The remaining fewer than q inputs cost at most q/N in discrepancy. Thus sum c_i/N <1.8205+2q/N. Since 3m R=sum c_i-E, non-descent forces
$$\frac{m\lambda}{N}<\frac{1.8205+2q/N-E/N}{12}<0.130316.$$
The final comparison uses N_0 for the boundary terms. In particular an actual distinct segment obeying the stated floor and length hypotheses must descend if its homogeneous gap meets m lambda/N >=0.130316. This is a deterministic conditional statement about one trajectory, not an assertion that a suitable segment occurs on every orbit. The much sharper cycle-specific 0.1243 uses the count-coordinate contradiction; it does not transfer to open paths.

## Reproduction and limits

Run node experiments/open_window_charge.js. It checks the stored transfer mass exponent, the period exponent, the rational threshold, 40,960 branch identities, 512 telescoped product identities and 9,728 boundary inequalities. The small seeds are regression tests of identities, not instances of the large-floor theorem. The first attempted in-memory runner failed because console was unavailable; the corrected runner passed using an injected logger. No Lean or manuscript changes in this checkpoint. The external floor is consistent with [Bařina's dashboard](https://pcbarina.fit.vut.cz/) (2075*2^60 reported on 15 December 2026); the open result itself assumes a floor, not convergence below it.

Remaining obstacle: prove that a hypothetical escaping orbit supplies sufficiently long distinct segments with a strong enough positive homogeneous gap, or use another independent arithmetic constraint to force that gap. Arbitrarily long excursions and very large floors are not covered by this fixed-band estimate. It neither improves the prior period census nor excludes escape.
