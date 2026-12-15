# Fingerprinting positive Collatz orbits by unsigned changes

Use the shortened map. For a fixed odd positive $q$, write the current state as $x/q$ with integer $x>0$. Let $b=x\bmod 2$. Write $x'$ for the next numerator and $d$ for the unsigned numerator change. Then
$$
 2x'=3^b x+qb,\quad d=|x'-x|=(x+qb)/2,\quad
 x=2d-qb,\quad x'=(1+2b)d-qb.
$$
Thus actual changes in the rational orbit are $d/q$. On a positive cycle, the reduced denominator divides $2^n-3^s$ for the word length $n$ and odd count $s>0$. After reduction this denominator is coprime to six and stays unchanged because both two and three are units modulo it. For general open trajectories one may always retain a fixed common odd denominator without requiring reduction at each step.

## One fingerprint for a whole cycle

For a positive periodic orbit let $m$ be the minimum numerator. The minimum is reached on a halving step and leaves by the odd branch. The smallest drop is $m$, since a drop equals its landing value. The smallest rise is $(m+q)/2$. If $\delta$ is the smallest absolute change in **rational units**, then
$$
 \delta=\min\left(\frac{m}{q},\frac{m/q+1}{2}\right),\qquad
 \frac{m}{q}=\begin{cases}\delta&\delta\le1,\\2\delta-1&\delta>1.\end{cases}
$$
The minimum recovers the entire orbit by forward iteration to the first return. Hence $\delta$ identifies cycles up to cyclic rotation and repeated laps. Its reduced denominator is the reduced denominator of $m/q$, since $m$ and $q$ are odd. The fingerprint is exact. Its bit size need not be small. The formula does not certify that an arbitrary proposed rational fingerprint is realized.

For example the two words 11000 and 10100 give identical length, weight and denominator, but their fingerprints are $5/23$ and $7/23$. For the [65-step example](Rotation-gap.md), the minimum occurs at zero-based position 50. Its value is $332041202393751125/763142958708379$ and the fingerprint is $166402172676229752/763142958708379$.

## Two consecutive changes on any positive trajectory

A first change $d$ gives possible starting numerators $2d$ and $2d-q$. Keep only positive candidates and compare the next unsigned change $e$. If $d$ is even, the two predictions for $e$ are $d/2$ and $3d/2$. If $d$ is odd, they are $(d+q)/2$ and $(3d-q)/2$. They coincide only when $d=q$, yielding the two phases of the trivial cycle. This works even when the given rational states use different denominators, by passing to a common odd denominator.

For instance, 27 and 28 both move by 14. Their next changes are 21 and 7. A single unsigned change can even occur on distinct rational cycles. Both of the five-step examples above have a change of $14/23$.

The [Lean module](../lean/ColoredCarry/OrbitFingerprint.lean) proves the least-gap inversion on a forward-invariant set with an attained minimum and a predecessor of that minimum. It also proves uniqueness from two gaps on positive inputs up to the trivial pair. The [build and axiom audit](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49593876528/job/152718426014) passed. The [modular observation results](Gap-decoder.md) are separate paper and Python checks.

## Reproduction

Run [orbit_fingerprint.py](../experiments/orbit_fingerprint.py) with Python 3.10 or newer. From the experiments directory run

~~~sh
python3 orbit_fingerprint.py word 1100011000
python3 orbit_fingerprint.py recover 5/23 --limit 100
python3 orbit_fingerprint.py pair 14 21
python3 orbit_fingerprint.py selftest
~~~

The word command rotates to the least state and removes repeated laps. Recovery uses exact arithmetic and distinguishes rejection from a step limit reached without a conclusion. The tests cover all 54,242 positive-clock rooted words with $s>0$ through length 15, including 224 proper powers and 3,899 distinct cycles. Of those rooted words, 10,447 have $\delta>1$. The tests also check invalid inputs, the ambiguous pair, an inconclusive timeout and the 65-step reconstruction. No implication of universal recurrence is assumed.
