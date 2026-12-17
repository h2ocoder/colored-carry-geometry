# Nine independent Collatz research questions

**16 December 2026** · [Inventory](Research-inventory-2026-12-16.md) · [Verification and note index](Verification-2026-12-16.md)

If the priority is **why 23 and 83**, start with Q1 and Q2. Q3 has the clearest generalization of the factor swap. Q4 addresses the three-term polynomial directly. For a five-person pass use Q1–Q4 and Q9. With nine, give each question its own investigator.

| ID | Question | Most useful first result |
|---|---|---|
| Q1 | Does prime indexing predict a shared stride debut? | A comparison designed before examining fresh data |
| Q2 | Is the five-step square at 23 unique? | A finite, justified upper bound for the search |
| Q3 | Which prime swaps commute with a first drop? | A constructive theorem for a new family or a genuine obstruction |
| Q4 | Are there more copies of $Y+Y^2-XY$? | Settle a remaining infinite family |
| Q5 | What survives at prime ranks of first appearances? | A discrepancy estimate or obstruction modulo 5 |
| Q6 | Which triples can preserve a common cofactor? | A classification of a first nontrivial set of triples |
| Q7 | Why do the 66 base cycles acquire exactly 17 more? | A second derivation organized by period and denominator |
| Q8 | Can sparse mismatches and very high excursions coexist with integer closure? | A bound in the opposite direction, even in a restricted class |
| Q9 | What does a third true shift cost? | An improvement over the paired history count or a precise obstruction |

## Session instructions

Give each investigator this paragraph and one question. Use the starting snapshot in the inventory or its successor after integration. Record the actual commit read. Reproduce the named example before extending it. Search the project for earlier attempts. Work in a separate file named for your question. Return a precise statement with quantifiers, a proof or counterexample where possible, a deterministic checker and the smallest unresolved case. Separate infinite claims from bounded searches, analytic inputs from elementary steps, and integer returns from open paths and rational examples. Identify one result that would change your conclusion. Avoid overlapping edits to the shared inventory.

## Q1. Does the prime lookup itself predict an equal debut?

**Start with** [stride chains §§4–5](Drop-stride-chains.md), [return controls §5](Drop-index-returns.md), [original checker](../experiments/drop_stride_chains.py).

For $r>3$ prime, let $d(r)$ be the least $s\ge1$ with $r\mid D_s=2^{\lceil s\log_2 3\rceil}-3^s$. Predeclare $d(p)=d(P(p))$ as the primary event. In the original 5,131-parent sample there is one hit. General joint divisibility is guaranteed, so it is a poor test. Keep the exact equality $D_s=pP(p)$, primitive compatibility and record returns as separate secondary events.

Before looking at new counts, freeze an unused parent interval, stopping point, grouping and comparison statistic in a dated file. One possible split uses $50,000<p\le100,000$ for a first comparison and $100,000<p\le200,000$ for replication if these ranges are untouched. Verify that first. Use nearby bijections of the right endpoints that preserve approximate size. Repeat with a second grouping matched on mod-four classes and a coarse multiplicative-order statistic. Report the number of possible matches left in each group. Exact matching on the outcome would erase the question. Give an exact assignment count where tractable, including the possibility that no assignment can match.

**Deliver** a reproducible comparison with one row per parent, the complete list of hits and failures, and a verdict about power. If the event is too rare, say so. Do not turn a permutation fraction into a probability that 23 was a coincidence. A theoretical alternative is a necessary restriction for the semiprime equality beyond the existing equal-debut or half-debut dichotomy.

## Q2. Classify $T^5(P(n))=P(T^5(n))$

**Start with** [the square](Drop-index-square.md), [index meetings](Prime-index-meetings.md), [the small certificate](../experiments/drop_index_square.py).

Seek **all** $n\ge2$ satisfying the five-step identity, allowing every parity word. The signature $(59,36)$ gives an independent classification at $20,23$. Imposing it here would discard possible solutions. The asymptotic lower bound on the duration already implies finiteness for a fixed number of steps.

For each of the two length-five words compute the odd counts and offsets. With $m=T^5(n)$ reduce to
$$
 32m=3^a n+C,\qquad 32P(m)=3^bP(n)+C'.
$$
Use the two parity classes and the odd output restriction where it applies. Separate $a=b$ from $a\ne b$. Bound the latter using explicit estimates for the $j$th prime. For equal counts the leading terms cancel, so keep the next term involving the constant ratio $m/n$. Verify the domains and numerical constants of any external inequality. Search every remaining integer exactly.

**Deliver** a complete list with an effective bound, or a table of word pairs already eliminated and the precise missing inequality. Include 23, 20 and 27 as regression inputs. Distinguish prime lookup from commutation with the first-drop map.

## Q3. Is congruence modulo four sufficient for proportional landings?

**Start with** [prefix theorem](Drop-factor-prefix.md), [offset pairs](Drop-factor-pairs.md), [21 base cases](Drop-factor-ladder.md), [triangle §4](Drop-factor-triangle.md).

For distinct primes $p,q>3$ with $p\equiv q\bmod4$, does some odd $a$ give $F(pa)=pb$ and $F(qa)=qb$ for a common integer $b$? Test the general prime-pair version alongside $q=P(p)$. The prefix theorem gives long simultaneous survival. It does not set the final offset.

At equal-count checkpoints after $j$ bits use $E=(qC_1-pC_2)/2^j$. With a block of $u$ bits, $v$ ones and offsets $B_1,B_2$, the update is
$$
                  E'=(3^v E+qB_1-pB_2)/2^u .
$$
Track the two prefix slopes and feasibility of the common multiplier. Seek a repeatable finite set of states with a certified route to zero at the first crossing below slope one. Start with 23 and 83, then 29 and 109. Compare with pairs unrelated by indexing.

**Deliver** a proof for a new infinite family, or a certified obstruction covering every depth for one pair. Exhausting a bounded equal-count search cannot disprove the unrestricted claim. If an obstruction handles unequal clocks, state how.

## Q4. Finish the three-term successor classification

**Start with** [successor steps §§2–4](Successor-steps.md), [polynomial checks](../experiments/successor_steps.py), [full sieve](../experiments/successor_unrestricted.cpp).

Are $22,166,15766$ the only $n$ with $M(n+1)-M(n)=Y+Y^2-XY$? The two restricted classifications and the two-billion census leave $u,v>1$ and composite $r$. With $U=M(u)$ and $V=M(v)$ the remaining simultaneous conditions are
$$
       M(r)=XUV+Y(U+V),\qquad
       P(P(2u)P(2v))=2P(r)+1 .
$$
Begin with $v=ud$. One candidate solving the polynomial half is $r=uP(P(2u)d)$. Seek a strict size comparison uniform in $d$ for all sufficiently large $u$, then isolate the small $u$ cases. Test the nondivisible example $(6,39,11079)$ separately. Its polynomial equation holds but the outer endpoints are reversed.

**Deliver** a proof or a new exact solution on a specified family. Every positive hit needs coefficient-by-coefficient equality and consecutive numerical endpoints. Include both successes and the failure of doubled landing at $x=83$ when discussing dynamics.

## Q5. Residues at prime positions among the first members

**Start with** [first appearances §§1, 5–7](Drop-first-appearances.md), [earliest gap winners](Drop-first-gap.md), [class ranks](Drop-rank-sieve.md).

At a fixed odd count $s$, order the infinite word families by least start $a_i$, with landing $b_i$, and let $R$ be their number. For $i=P(j)\le R$, do the 25 pairs $(a_i,b_i)\bmod5$ approach equal frequencies as $s\to\infty$? The all-rank residue theorem and prime-rank size theorem control different distributions.

Reconstruct the exact first representatives, including the possible correction to the least binary residue. Compare all ranks, prime ranks and a matched set of nonprime ranks in the same size intervals. State how short an interval the existing switching argument actually controls. Try to bound a single nontrivial Fourier coefficient first. Keep the first prime start of a duration separate from the prime rank of a start.

**Deliver** a discrepancy estimate, a persistent obstruction with proof, or an explicit bound on what the existing method can resolve. A distinct follow-up studies the joint 19-operation winners at prime distances $j,P(j)$, beginning at $8209,84211$.

## Q6. From pairwise matches to a three-factor obstruction

**Start with** [the six forcing classes](Drop-factor-triangle.md), [stride compatibility](Drop-stride-chains.md), [tree edge norms](Prime-tree-edges.md).

For a set $S$ of three distinct odd primes ask first whether each $p\mid F(pa)$ for one odd $a$, and then whether all quotients $F(pa)/p$ agree. The second is stronger. Compare both with the coprime-count stride test. Reproduce the failure for $23,83,431$ in 16 odd classes even though each pair matches.

Build a table of sorted triples of distinct primes in $5\le p\le43$ with the same residue modulo four. Mark a triple forbidden only if prefix congruences cover **every** odd cofactor, including small inputs where contraction alone does not imply a strict drop. Give surviving triples an explicit witness or an unresolved label. Identify a residue-class obstruction different from the known $23,19,15\bmod32$ pattern or a construction permitting three concurrent matches.

**Deliver** a list of minimal forbidden triples, including certificates that all proper subsets are feasible when claiming minimality. Switching which factor is followed across successive drops is a different question.

## Q7. Account for the extra 17 cycles at 1909

**Start with** [the exhaustive count](Denominator-83.md), [cyclotomic levels](Rank-cyclotomic-converse.md), [cancellation](Successor-cancellation.md).

At mean $12/7$, 66 cycles come from the base necklaces. The remaining 17 have least-period multipliers $2,3,4,6,12$ and counts $8,5,2,1,1$. For multiplier $k$ the offset must be divisible by
$$
                     W_k=(4096^k-2187^k)/1909 .
$$
Look for a derivation using the cyclic exponent words, carries or divisibility levels independent of tracing all candidate minima. Account for why only three of all 83 cycles cancel 23 and none cancels 83. First explain $k=2$ without enumerating every word. Test any proposed recurrence at $k=3$ before generalizing.

**Deliver** a second proof of a period count or a reusable obstruction for an infinite set of multipliers. The general divisor theorem already isolates equality at $Q=83$ without using prime ranks. A prime-index explanation needs a further prediction.

## Q8. Can the required excursions fit the return equation?

**Start with** [finite excursion inequality](Decode-excursions.md), [branch budget](Drop-branch-budget.md), [weighted middle](Drop-branch-weight.md), [canonical counterexamples](Drop-reset-canonical.md).

Set $p$ to the mismatch fraction of one fixed shift. If $p\le1/8192$ in an integer cycle, over one eighth of the odd states exceed $2^{1/(64p)}m$. Start with the capped, two-landing-avoidance case and state when each restriction is used. Try to derive an **upper** bound on the number of such states from the positions of returns to the lower levels and the integer residue of the same minimum.

The drift sum weights a state roughly by the reciprocal of its height. A small drift contribution does not bound the number of high states. Test proposed conversions on [large rational excursions](Drop-spine-spacing.md) and [five-prime completions](Drop-polynomial-primes.md). Identify the exact step requiring denominator one.

**Deliver** a conflicting bound on a stated class, or a family of counterexamples to the proposed conversion. Separate selecting counts after the exterior from prescribing convergent counts in advance.

## Q9. Count three genuine shifts without double-counting the middle row

**Start with** [triple obstruction](Decode-neighbors.md), [paired collisions](Decode-collisions.md), [global recovery](Decode-ternary.md), [dense controls](Gaps-obstruction.md).

Use $i,i+\ell,i+2\ell$ modulo $s$ with three distinct positions. Require both pair comparisons to use the same exponents and levels for the middle row. At a single time the two differences obey $\Delta_{02}=\Delta_{01}+\Delta_{12}$ in a common normalization. Across time require the actual cyclic shift identities too.

Start with the exponent cap two. Reproduce the local failure of labels $(0,0,1)$ and differences $(0,6,15)$ at depth three. Then enumerate short blocks with exact boundaries and compare the resulting collision multiplicities against the two-row calculation under **identical** height and drift assumptions. Include the cost of specifying outliers and the third row. Test any saving on the 41-step rational control in the inventory and genuine rational shifts.

**Deliver** a proved improvement on one height threshold, a strict entropy saving that transfers to cycles, or an explicit construction explaining why this extra row adds no usable constraint. A smaller fraction of all formal triples alone does not exclude a genuine orbit.
