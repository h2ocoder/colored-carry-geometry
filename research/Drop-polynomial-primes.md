# Five-prime and pairwise spacing tests with polynomial counts

16 December 2026 · [Five-prime switches](Drop-prime-switches.md)
· [Original completion](Drop-prime-completions.md)
· [Polynomial single-line argument](Drop-polynomial-line.md)
· [Finite actual-count checker](../experiments/drop_polynomial_primes.py)

The earlier five-prime construction used total counts which
could be exponentially large in a power of the minimum. We can
retain all its spacing and residue properties with polynomial
counts, at a weaker proximity scale.

**Theorem.** With the notation of the
[five-prime switch theorem](Drop-prime-switches.md), for all
sufficiently large available exterior depths there are examples
satisfying its canonical zero-lift, relaxed real interval,
five-prime avoidance and all-pair spacing conclusions, with
the denominator estimate of that theorem, and with
$$
                    m<q<m^{201},\qquad
                    0<|m'-m|<m^{-1}.
$$
There are exponentially many distinct rational returns of these
same counts. The real approximation here is weaker than the
earlier $2^{-\lfloor m^{1/41}\rfloor}$. More generally, for any
fixed $A>0$ one can attain $0<|m'-m|<m^{-A}$ with $q<m^{C(A)}$
for a finite constant $C(A)$. This theorem uses the previous
switch and probabilistic spacing constructions. It does not
assume any independence after the CRT representative is chosen.

## 1. Change only the scales of the earlier construction

Let $M$ be the padded two-ended modulus, fixed before the
reserved switches are selected. Keep the checkpoint paths,
group alternatives, reserved switches and near/far pair
decoding of [the original completion](Drop-prime-completions.md).
Replace its parameters by
$$
       T=\lceil2\log_2 M\rceil,\qquad
       R=\lceil T^{1.01}\rceil .
$$
The selected minimum still satisfies $m=M^{1-o(1)}$ by the
switch theorem. There is ample space in the first $R$ groups to
extend the exterior to $T$ levels ($M\ge2^{2D}$). Use the
following pool of possible total counts in advance:
$$
 n\equiv1,\ q\equiv3\bmod60,\quad
 0<n-qg<M^{-1/2},\quad T^{1.02}<n<\exp(T\ln T).
$$
Every member of the pool has the same forced outer counts
through $300R$ levels because their drift is exponentially
small in $T$, below the uniform lower bound $\gg R^{-40}$
for the distance of the nearby count thresholds. The remaining
length is more than sufficient for this common prefix when
$T$ is large. The root checkpoint and its residue controls
are unchanged, in particular $\gcd(2^N-3^s,77)=1$ and
$5\parallel 2^N-3^s$.

The pool size is still $\exp(O(T\ln T))$. The probability proof
in §§2–3 of the original completion uses the uniform window
bounds, the common initial groups, and the relations
$$
 u_{\rm far}=\lceil T(\ln T)^2\rceil=o(R),\quad
 T(\ln T)^2\gg T\ln T,\quad \log R=o(R).
$$
All these hold at the new scales. Therefore the same choice
of unreserved outer bits works for every assignment of the
reserved bits and leaves more than half of the tail choices
passing the spacing tests for every member of this pool. The
proof is unchanged: project the necessary bad events off the
reserved bits first, sum the near-anchor bounds over depths,
and sum the far-anchor bounds over the finite pool and positions.
The common word windows used in the near-anchor proof remain
inside the first $R$ groups. Only after fixing such outer bits
apply the switch theorem to obtain the canonical minimum.

## 2. Fix admissible counts at polynomial cost

As in §4 of the original completion, read to $T$ levels with
the prescribed group alternatives, using formal real boundary
values beyond the integral exterior. Choose the interval
$1<B_T^*<2$ for the missing normalized offset. Its width in
$\delta=n-qg$ is
$$
             w=\log_2((u_T+2)/(u_T+1))\asymp1/(m a_T),
$$
and all points in it have $\delta\asymp 1/m$. The forward
slope of a level lies between $9/4$ and
$(9/4)(9/8)^4<4$, so $a_T<4^T$. Therefore
$w\gg1/(m4^T)$.

Transform this target interval by
$$
        q=3+60k,\quad n=1+60v,\quad
        \delta=1-3g+60(v-kg).
$$
Its width is $w/60$. The continued-fraction grid proof from
[§3 of the single-line construction](Drop-polynomial-line.md#3-choose-actual-integer-counts-at-polynomial-cost)
gives $k\in[Q,2Q)$ for a convergent denominator
$Q>480/w$, with $Q=O(w^{-40})$ by the two-sided log bound.
In particular $q\gg w^{-1}\gg m$ and
$$
 q=O((m4^T)^{40})=m^{200+o(1)}<m^{201}
$$
eventually, since $T=(2+o(1))\log_2 m$. The resulting counts
belong to the pool: the drift is $\asymp 1/m<M^{-1/2}$,
the lower bound for $q$ ensures $n>T^{1.02}$, and the polynomial
upper bound ensures $n<\exp(T\ln T)$.

## 3. Keep all the spacing properties

For this selected member use the same acceptable continuations
as in the earlier proof. The total normalized offset error
propagates outward to give
$$
 |m'-m|\le K(4/9)^T/(2^\delta-1)
          = O(m(4/9)^T) < m^{-1},
$$
because $\log_2(9/4)>1$. To get $m^{-A}$ instead choose
$T=\lceil (A+2)\log_2 M\rceil$, maintaining the same pool with
the changed $T,R$. Its count exponent can be bounded by
$40(1+2(A+2))+1$. In both cases the original geometry proof
applies because $\delta\ll R^{-40}$ and
$(4/9)^R=o(n^{-40})$.

In §5 of the original completion, the near pairs use only
$\delta=o(R^{-40})$ and the fixed near-window bounds. The far
pairs use the valuation product $\exp(o(R))$, the height growth
from depth $R/2$, and $\log s=O(T)=o(R)$. These inequalities
are all preserved. In particular the uniform spacing lower
bound $c\,m'2^{v_2(x-y)}3^{v_3(x-y)}$ holds for every pair,
including the even states. The central gcd proof does not
depend on the earlier scale of the counts and still leaves
a positive fraction of exponentially many tails with nearly
full denominator. Those denominators exceed one and ensure
the distance from the integer is nonzero. All five primes
and the two-ended residue of the integer are retained.
There is no claim of matching the earlier exponential
proximity bound while retaining these stronger tests under
the polynomial count restriction.

## 4. Finite certificates and scope

The companion checker reconstructs the 1001-level five-prime
exterior and uses the grid with the required count congruences.
It verifies the actual floors, strict intervals, the residues
of the raw denominator modulo 25, 7 and 11, and all exposed
five-prime landing tests. It does not expand the full tail
or test every pair in that hypothetical long return. Its
count interval uses $7/5<B_D^*<8/5$ at depth $D$, rather
than the longer $T$ needed for the proximity theorem.

The verified finite counts have bit lengths $17158$ for $m$,
$18651$ for $q$ and $18649$ for $n$, with $m<q<m^{11/10}$.
At cuts 999–1001 the floors of the plain modulus divided by
$m$ are $65,1362052,200842839758$. Among the 1001 exposed
shared landings, the individual counts of matching incoming
distances at $2,3,5,7,11$ are $0,1001,990,417,444$ respectively,
and the maximum per landing is at most one at every prime.
