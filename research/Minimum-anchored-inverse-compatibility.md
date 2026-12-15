# Minimum-anchored inverse/forward compatibility

December 15, 2026. Paper theorem and exact Python checks, not a proof of Collatz or a new Lean verification. This note joins the inverse fibers in [the original Collatz repository](https://github.com/h2ocoder/collatz/blob/research/prime-orbit-generic-boundary/research/orbits-on-spec-z/Intersecting%20Inverse%20Fibers.md) with the affine certificate, two-sided run-signature CRT and partial-gap work on this branch. Those ingredients are not claimed new. The particular minimum-anchored interval and carry-decoding combination has not received independent novelty review.

## 1. One shared minimum

Use the shortened numerator map with positive correction q coprime to six: even x maps to x/2, odd x maps to (3x+q)/2. The scalar problem is q=1. A word W has length l, odd count a, and carry C(W), so B_W y=A_W x+q C(W), with B_W=2^l and A_W=3^a. Carries concatenate by C(UV)=A_V C(U)+B_U C(V). Integer endpoints certify the entire word, by cancellation modulo two at each step.

Consider a primitive positive cycle of length n and s>0 odd steps. Let D=2^n-3^s>0 and rotate to its unique least state m. All states are three-units, since an odd update is a three-unit and even updates preserve this. For a reduced rational cycle the numerator is also coprime to q.

The telescoping multiplier gives
    log(2^n/3^s)=sum_odd log(1+q/(3x)) < qs/(3m).
Since log(2^n/3^s)>D/2^n, the exact integer bound is
    1 <= m <= floor((qs*2^n-1)/(3D)) = M.
No external cycle-length estimate is required.

Suppose the cycle word is P G S, where P (forward prefix) and S (past suffix) are fixed and the gap G is unknown but has known length g>=1 and u=s-|P|_1-|S|_1 odd steps.

Every nonempty prefix R of P lands strictly above m, so
    (A_R-B_R)m+q C(R)>0.
If A_R<B_R, this gives m<=floor((q C(R)-1)/(B_R-A_R)); otherwise it imposes no further bound. Every nonempty suffix R of S comes from strictly above m, so
    (B_R-A_R)m>q C(R).
If B_R<=A_R, reject the entire pattern; otherwise m>=ceil((q C(R)+1)/(B_R-A_R)). Intersect these integer inequalities with [1,M] to obtain I. This step uses the distinguished cyclic minimum, not an arbitrary rational state or the least element of its potentially larger inverse basin.

The forward certificate gives m = r modulo B_P, with
    r=-q C(P) A_P^(-1) mod B_P.
The inverse certificate gives m = t_j modulo 3 A_S for j=1,2, where
    t_j=(q C(S)+A_S*j) B_S^(-1) mod (3 A_S).
Indeed the starting state of S satisfies B_S m-q C(S)=A_S x, and x is a three-unit. This extra factor of three includes the special case of an empty suffix. Combine both clocks by CRT to obtain two residue classes modulo L=3 A_S B_P. The individual tests can both pass, with representatives in I, while the joint classes miss I entirely.

For each class r_i modulo L, its count in [lo,hi] is
    max(0, floor((hi-r_i)/L)-ceil((lo-r_i)/L)+1).
An empty joint intersection excludes all middle words, without inspecting any gap bits. If |I| (number of integers) <= A_S B_P, the weaker two-clock congruence modulo A_S B_P already permits at most one anchor; the three-unit refinement can only remove anchors. This is an exact uniqueness rule, not a guarantee that a compatible anchor exists.

## 2. The unknown carry can only occupy an interval

Let A_G=3^u, B_G=2^g. Eliminate the two known boundary states:
    x=(A_P m+q C(P))/B_P
    y=(B_S m-q C(S))/A_S.
The gap equation B_G y=A_G x+q C(G) becomes
    D m = E + K C(G),
    E=q*(B_G B_P C(S)+A_G A_S C(P)),
    K=q A_S B_P.
The order of a word's ones implies
    c_min=3^u-2^u <= C(G) <= 2^(g-u)(3^u-2^u)=c_max.
This follows by swapping adjacent 10 to 01, which strictly increases the carry. Intersect I with
    ceil((E+K c_min)/D) <= m <= floor((E+K c_max)/D).
Now count the same joint CRT classes. If no anchor survives, even the relaxed carry interval is incompatible with the minimum and both known orbit segments. The congruence and gap width are paid once, not independently at either boundary.

Finally, for every remaining integer anchor m (when the count is manageable), compute c=(Dm-E)/K. Require it to be integral and decode it with the assigned length and odd count: if c is even the first bit is 0 and c becomes c/2; if c is odd the first bit is 1 and c becomes (c-3^(u-1))/2, with u decremented. Require nonnegative carry, remaining counts in range and final carry/count zero. This is forced because the first bit equals carry parity. The decoded gap is unique. Check the assembled word by direct iteration for closure and strict minimality and absence of repeated states. For q>1 restrict to anchors coprime to q when seeking reduced numerator cycles.

**Exact completion theorem:** For reduced positive primitive cycles with the specified clocks and fixed words immediately after and before the actual minimum, this finite construction returns precisely all completions, if enumeration is not capped. Necessity follows above; for sufficiency, the reconstructed word has the correct counts, affine closure and integer starting value, hence actual itinerary. The direct check supplies primitivity and the unique minimum. In particular, each anchor has at most one completion. There is no claim that this is a more efficient way to decide a fully specified word; full carry divisibility already decides that. The useful input is partially specified cyclic words.

## 3. A family excluded with just 24 fixed bits

For n=2593, s=1636, choose P=111101101101, S=100011110000 at the actual least point. There are 2569 unspecified middle bits with 1622 ones. The exact bounds give I=[1,583560]. The separate clocks are:
    m=3183 mod 4096
    m=572 or 86 mod 729.
Each has a representative in I. Their intersection is
    m=1105007 or 2100335 mod 2985984.
Neither class meets I. Thus no positive primitive scalar cycle can have these specified minimum-anchored words and clocks: all binomial(2569,1622) rooted completions (a 733-digit count beginning 389601399680...) are excluded without enumerating the gap. This is conditional on those fixed windows, not exclusion of the entire (2593,1636) cell by this method. The selected clocks are arithmetic test cases, not assertions that unknown cycles could occur at these short periods under published lower bounds.

Small strict examples at (27,17):
- P=11110,S=10100: independent clocks pass, joint has no anchor in [1,149].
- P=1101,S=1100: one joint anchor (11), but the unknown carry requires m>=45, so no completion.
- P=111,S=100: four joint anchors, three after the carry envelope, and none yields a valid primitive completion.

## 4. Executed tests and limitations

Run python3 experiments/inverse_compatibility.py. Exact integer arithmetic throughout.

- 13,413 primitive marked positive rational words of lengths 2..13 were converted to reduced numerator maps and rotated to their actual minima. Every true anchor satisfied the interval, both clocks and gap envelope. Two marked integer words are the phases of the trivial cycle.
- Compared full enumeration of the small words with the exact completion procedure on 192 distinct minimum-anchored partial patterns; all solution sets agreed. The patterns were obtained from primitive rational words, not arbitrary binary pairs.
- Selected 80 shuffled rational words per cell in seven positive-deficit cells; each was rotated to its actual minimum, then several symmetric window lengths were tested in the q=1 problem. This is a deliberately selected sample, not a uniform sample of candidate minimum windows or a new cycle verification range.
- Of 3840 partial-pattern tests, 3416 passed the separate clocks, 2525 passed the joint clocks, and 2509 passed the extra gap envelope. Of the last group, 256 had exactly one anchor. 1141 had more than 100 anchors and were not decoded. All other patterns were completely excluded (2699 total, including empty stages). None of the completed enumerations yielded a nontrivial integer cycle. The result does NOT exclude the 1141 capped patterns.
- The first attempted sample run used windows that exceeded the shortest cell length and stopped on an assertion; corrected the window guard and reran the entire test successfully.

Two-sided congruences and affine carry decoding are already present in Run-signature-integrality.md and Gap-lattice.md/Rotation-gap.md. The anchor interval also uses the classical cycle multiplier. The specific application to minimum-anchored partial words is a synthesis, and neither mathematical priority nor an asymptotic speed improvement is claimed. No Lean edits or kernel replay in this pass.

## 5. Next mathematical target

The rules exclude a pattern only after specified windows have been forced. The missing step is a uniform structural result about *which* paired windows must occur on a hypothetical positive integral cycle, not simply a count of excluded completions. Investigate simultaneous anchored constraints at several local minima using coherent endpoint propagation and distinctness, with the same state variables carried through each unknown gap. Compare against the fixed-depth rational counterfamily and existing block-clock/valley arguments; local choices treated as independent are insufficient. For divergence the inverse-fiber lower-merge principle is a different theorem (smaller basin ancestors need not be cyclic states). Do not infer cycle impossibility solely from a smaller external ancestor. Both scalar problems remain open.

## Follow-up: full-prefix barrier capacity

[Inverse-ballot-compatibility.md](Inverse-ballot-compatibility.md) proves an additional logarithmic saving for near-critical incoming paths and for forward minimum candidates, and establishes sharpness of the relaxed prefix language. It does not remove the need for a shared-state incompatibility theorem.

## Prime starts, indices and the inverse tree

[Prime-index meetings](Prime-index-meetings.md) studies how long the orbits of an index and its prime remain disjoint, even with different clocks. [Prime-parent modes](Prime-parent-modes.md) gives a four-prime obstruction and its multiplicative character expansion. [Inverse residue depth](Inverse-residue-depth.md) gives an explicit logarithmic odd-depth construction and a Fourier formula for a bounded family of legal paths from each fixed odd target coprime to three. Each note links its checks. General primality of ancestors and the two scalar Collatz questions remain open here.
