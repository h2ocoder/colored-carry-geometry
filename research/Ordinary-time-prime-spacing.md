# Ordinary-time prime-power spacing and sparse long odd runs

16 December 2026. Paper proof, exact checker. Follow-up to
[Peak clock amortization](Peak-clock-amortization.md) and
[Peak rough separation](Peak-rough-separation.md). The main
spacing and suffix results below are elementary, independent of
the Subspace Theorem. They apply to actual coherent integer paths,
not independent lifts or symbolic closed words.

## 1. Separation in shortened Collatz steps

Set X_i=x_i+1 on a genuine positive trajectory. Write w_i=1
at odd x_i and 0 otherwise. Then

    2 X_(i+1)=3^w_i X_i+(1-w_i).

For i<j, N=j-i and s=sum of w on this arc,

    2^N X_j=3^s X_i+C,
    0<C<3^N

provided at least one even input occurs in the arc. The
upper bound follows by replacing every carry summand by
2^k 3^(N-1-k), whose sum is 3^N-2^N. Every step
also satisfies X_(i+1)>=X_i/2 and X_(i+1)<=(3/2)X_i.

Use base-two heights H_i=log_2 X_i, ell=log_2 3.
Fix ANY prime p (including 2,3) and delta>0. Call i marked if

    p^v_p(X_i) >= X_i^delta.

If i,j are marked for the SAME p, with an even input between
them (including i but not j), then gcd(X_i,X_j)|C. Therefore

    3^N > C >= p^min(v_p(X_i),v_p(X_j))
                 >= min(X_i,X_j)^delta >= (X_i/2^N)^delta,

so

    N > delta H_i/(ell+delta).                           (1)

This is asymmetric in the sense that the earlier height
is charged even if the later height is much smaller. No
fixed-dimensional estimates or unknown constants occur.

## 2. Maximal roughness at even inputs in ordinary time

Fix S containing 2 and 3, k=|S| and 0<=theta<1.
Write R_S(X)=X/product_(p in S) p^v_p(X). A poor
state R_S(X)<=X^theta has a mark for some p in S with

    delta=(1-theta)/k,

by the pigeonhole principle applied to logarithmic prime mass.

Take any finite path of N steps with H_i>=H_min>0,
counting states i=0,...,N-1. For each p separately, consecutive
marked EVEN inputs satisfy (1) because the first is even.
Their intervening step intervals are disjoint. There may
be one uncharged terminal mark for each p. Consequently

    #poor even inputs <= k + k(ell+delta)N/(delta H_min). (2)

For a primitive positive cycle with N shortened steps, the
cyclic gap after the last mark is also available, including
a full period if only one is marked. Thus omit k in (2).
Moreover its even count exceeds (1-log_3 2)N because the
positive scalar carry forces 3^s<2^N (a positive cycle has
some odd inputs). The proportion of poor among EVEN inputs
is therefore at most

    k(ell+delta) / [delta (1-log_3 2) H_min].            (3)

This tends to zero for any family of cycles with minima
tending to infinity. Equivalently the logarithmic rough-part
ratio tends to one in even-input density, and also in mean
over even inputs since this ratio is bounded by one.

On any fixed divergent orbit, heights eventually exceed
any prescribed bound; discard the finite initial prefix, apply
(2), then let H_min increase. The ordinary-time fraction of
poor EVEN inputs goes to zero. This does not divide by the
even count of an arbitrary divergent path. Neither a
probabilistic parity assumption nor peak-index density
was used.

## 3. Odd groups: precise localization of the time-density gap

Partition states into maximal groups connected by odd-input
steps, including the terminal even state in each group.
Consecutive even states give singleton groups. On each
group the heights are nondecreasing, and for consecutive
groups the interval from any state of the first to any
state of the second contains an even input. For a finite
path the final group may be truncated; use its last
observed state as the endpoint. On a cycle use cyclic
groups starting immediately after an even input.

Fix eta>=0. Call a state short-tail if its remaining steps
to the terminal state of its group are <= eta H_i.
For a fixed p, retain only marks which are short-tail.
If a group contains any retained mark, let j be its last
retained mark. Every retained index i in the group is at
most eta H_j steps before the end, because its own height
is <=H_j. Hence their number is <=1+eta H_j. Between
successive selected group representatives there is an
even input, so (1) charges the ENTIRE preceding group count
to that step gap:

    #retained marks in group <=
      (eta+1/H_min)(ell+delta)/delta * gap length.

The gaps are disjoint for each p. Summing over p gives
the cyclic bound

    #poor short-tail states / N
       <= k(eta+1/H_min)(ell+delta)/delta.               (4)

No requirement that an entire group be poor or marked;
p may be 2 or 3, whose valuations change along odd steps.
The endpoint convention eta=0 recovers the even theorem.

For a finite prefix, the uncharged last selected group
for each p has at most 1+eta (H_0+(ell-1)N) retained
states. Thus add k[1+eta (H_0+(ell-1)N)]/N to (4).
For a divergent fixed orbit, first discard a finite prefix,
then take limsup in N, then increase H_min. The resulting
limsup is at most

    k eta [(ell+delta)/delta + ell-1].                   (5)

For eta=0, a truncated final group contributes at most one
state per p, so the theorem still concerns actual even
inputs. More generally in either setting a short-tail
threshold eta tending to zero (in the divergence case,
eta_i->0 uniformly on sufficiently late indices) makes
the poor short-tail density vanish. Poor states with
remaining odd-run length bounded, or o(log X_i), thus
have zero ordinary-time density. Formula (5) is explicit
for any fixed eta, albeit often larger than 1.

Combine with the prior amortized peak-clock result: if an
odd-group state inside a complete peak arc has remaining
odd length >eta H_i, then N_arc>eta H_i>=eta(H_start-N_arc),
hence N_arc/H_start>eta/(1+eta). The terminal even peak
has tail zero, so it is not at issue. Such arcs have
vanishing PEAK-INDEX density in the asymptotic high-cycle
or fixed-divergence setting of that result. Therefore any
positive ordinary-time fraction of poor states must be
concentrated inside rare (in peak index), macroscopically
long odd runs. Converting rarity to a bound on their total
ordinary duration is still unresolved.

## 4. A weighted peak-start consequence using the earlier Evertse input

For fixed S the r=1 inequality (4) in Peak-rough-separation
implies, for every epsilon>0 and sufficiently large peak
start X,

    N_arc <= log_2 R_S(X)+epsilon log_2 X+C_epsilon,

since the terminal support factor is >=1. This is the
previous paper's application of Evertse 1984, not a new
application here. For poor starts it bounds N_arc by
(theta+2epsilon) H_start at a sufficiently high threshold.
Assign each such (even) start to one witnessing p with
delta=(1-theta)/k. Charge H_start to the gap to the next
assigned start of the same p by (1).

For cycles, the fraction of ordinary input steps belonging
to peak arcs starting at poor peaks is thus at most

    min(1, k(theta+2epsilon)(ell+delta)/delta).

For fixed divergent paths add the terminal per-p charge
at most (theta+2epsilon)(H_0+(ell-1)N) per p, and discard
the finite initial incomplete arcs before taking limits.
One may count partially observed outgoing arcs by their
full length, so no end-of-prefix convention is hidden.
In the limsup let epsilon decrease to zero. In particular
arcs starting at S-smooth peaks occupy zero ordinary-time
density (and the same holds for starts with subpower rough
part, by taking theta down to zero after the limit).
This does NOT cover an incoming long odd run ending at a
smooth peak, nor imply full ordinary-time roughness.

## 5. Exact validation and limitations

[Checker](../experiments/ordinary_time_prime_spacing.py).
Checked finite genuine integer prefixes: starts 1..3000,
100 seeded 192-bit starts, nine explicit long odd runs
and a repeated trivial-cycle prefix. All integer operations
are exact, including rational-power comparisons, carry
positivity, gcd divisibility, mark gaps, and suffix counts.
No numerical logarithms or S-unit constants used.

- 3,110 paths, 228,210 states, 115,471 odd groups.
- 202,312 marked groups, 157,215 separation checks.
- 511,034 suffix checks and 274,844 poor-state pigeonhole checks.
- 9 long odd-run witnesses through d=1024. All assertions passed.

Sharp qualitative barrier to applying (4) to every state:
start at x=2^d-1. The first d inputs are odd and

    X_i=2^(d-i)3^i,  i=0,...,d.

The entire group is supported on {2,3}, with arbitrarily
large length and heights; its early states are not short-tail.
The seeds vary. This does not construct a divergent fixed
orbit or a nontrivial integer cycle, but shows why the
even-input-in-gap condition cannot be removed.

No new Lean verification, no manuscript changes, no claim of
priority. Exact spacing and suffix-density restrictions
are new within this branch's current proof sequence; the
weighted peak-start corollary uses the earlier S-unit
inequality. Both scalar problems remain open. The next
target is to charge the DURATION of exceptional long odd
groups to a global coherent cycle constraint, not merely
the number of groups or fixed-prime novelty.
