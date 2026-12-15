# Building Collatz paths backward

Given a positive integer target $y$ and a distance $d$, which integers reach $y$ after exactly $d$ steps? What survives if $y$ must be the smallest value on a proposed cycle?

[Run the constructor](../experiments/inverse_layers.py) · [Recover a possible minimum](Reverse-anchor.md) · [Count its ternary residues](Reverse-addresses.md) · [Earlier orbit fingerprints](Orbit-fingerprint.md).

## Start with a target

A reverse symbol D doubles the current value, undoing an even step. O undoes an odd step. The conventions differ.

| Convention | Forward odd step | When O is allowed at $y$ | O gives |
| --- | --- | --- | --- |
| Ordinary | $3x+1$ | $y\equiv4\bmod6$ | $(y-1)/3$ |
| Shortened | $(3x+1)/2$ | $y\equiv2\bmod3$ | $(2y-1)/3$ |

Start with the singleton target and replace each value with all its allowed parents. After $d$ layers this gives exactly the required set by induction. A global visited set would incorrectly discard later returns for periodic targets. To count first hits instead, discard returns to the target. For 3 and 5 the two counts agree since both enter the trivial cycle without returning.

If $3\mid y$, only doubling is possible forever. The complete layer is $\{2^d y\}$ for either convention. Thus no positive integer cycle contains a multiple of three.

| Target | Steps | Ordinary ancestors | Shortened ancestors |
| ---: | ---: | --- | --- |
| 3 | 7 | 384 | 384 |
| 3 | 9 | 1536 | 1536 |
| 5 | 7 | 17, 96, 104, 106, 640 | 7, 22, 23, 68, 69, 70, 192, 208, 212, 213, 640 |
| 5 | 9 | 11, 68, 69, 70, 384, 416, 424, 426, 2560 | 9, 28, 29, 30, 88, 90, 92, 93, 272, 276, 277, 280, 282, 768, 832, 848, 852, 853, 2560 |

The rest of the note uses **shortened steps**. Removing multiples of 3 from the search for cycle paths leaves the O choice only at $y\equiv 2,8\bmod9$. The other allowed class 5 would produce a multiple of three. For any target coprime to three, at least one of $y,2y,4y,8y$ is 2 or 8 modulo 9. Check the cyclic list $1,2,4,8,7,5$. Thus each such target has at least two unit ancestors at distance four, using all D or one allowed O padded with D. Different paths of equal length have different ancestors by determinism. Iteration gives at least $2^{\lfloor d/4\rfloor}$ unit ancestors at depth $d$ before the minimum constraint.

The inverse tree and the rational fixed-point formula are classical. See Applegate and Lagarias, [Density Bounds for the 3x+1 Problem, §2](https://websites.umich.edu/lagarias/doc/applegateI.pdf), and Lagarias, [The set of rational cycles for the 3x+1 problem](https://doi.org/10.4064/aa-56-1-33-53). No priority claim is intended.

## Predict a path from its shape

Read a proposed reverse word from $y$. Let $1\le e_1<\dots<e_r\le d$ be the positions of O and put
$$
 P=2^d,\qquad Q=3^r,\qquad B=\sum_{j=1}^r3^{j-1}2^{d-e_j}.
$$
The proposed ancestor is
$$
 x=(Py-B)/Q,\qquad
 y\equiv BP^{-1}\pmod Q. \tag{1}
$$
The congruence is necessary and sufficient. To see this, expand the reverse operations. If an O fails divisibility by three, all subsequent doublings and odd inversions retain a factor of three in the reduced denominator. Whenever O is legal at a positive integer it gives a positive odd integer. For $r=0$ the congruence is vacuous. The initial ancestor is a unit modulo three precisely when $Py-B$ is not divisible by $3Q$. Then every state on the path is a unit.

For example DDOOODO gives $P=128$, $Q=81$, $B=103$. The target must be $47\bmod81$. At 47 the reverse construction is
$$
 47\to94\to188\to125\to83\to55\to110\to73.
$$
So 73 is a seven-step ancestor. Averages follow without any randomness assumption. Across $1\le y\le3^d$ the mean number of $d$-step ancestors with $r$ odd steps is $\binom dr/3^r$, since each word contributes one class. Summing gives $(4/3)^d$.

## The restriction at a minimum

Fix $y$. Examine only proper incoming segments of a primitive cycle with minimum $y$. Equivalently for the local test, require **all** $d$ earlier values strictly above $y$ and coprime to three. Strictness is appropriate for $0<d<n$ where $n$ is the proposed period. Testing a whole closed word needs equality on the final return.

For every reverse prefix of length $i$ with $r_i$ odd inversions, (1) forces $2^i>3^{r_i}$. Consequently
$$
 \ell_j=\lfloor j\log_2 3\rfloor+1\le e_j\le d-r+j .
$$
The right endpoint leaves room for the remaining odd inversions. All terms in $B$ are positive, so
$$
 B_{\min}=3^r-2^r\le B\le
 B_{\max}=\sum_{j=1}^r3^{j-1}2^{d-\ell_j}.
$$
The lower bound is the geometric sum obtained at $e_j=d-r+j$. Therefore every possible ancestor lies in the explicit interval
$$
 \boxed{\quad \max\left(y+1,\left\lceil\frac{2^d y-B_{\max}}{3^r}\right\rceil\right)
 \le x\le\left\lfloor\frac{2^d y-B_{\min}}{3^r}\right\rfloor .\quad} \tag{2}
$$
A single integer gives only one forward path. The number of paths into a **fixed** $y$ is thus at most $1+\lfloor(B_{\max}-B_{\min})/3^r\rfloor$, independently of its size. When $2^d\le3^r$ there are no such proper paths. This constructs a list before simulating any candidate.

**A second filter.** Prescribe $0\le q<d$. If the first $i\le q$ forward steps from $x$ contain $s_i$ odd inputs, the remaining reverse prefix has to satisfy
$$
 0\le r-s_i,\qquad 2^{d-i}>3^{r-s_i}. \tag{3}
$$
The first $q$ bits depend only on $x\bmod2^q$, by the affine updates. Check (3) and the unit condition on residues modulo $3\cdot2^q$. Slide an interval of the maximum size from (2) around the residue circle, counting any full turns as well. This bounds all possible $y$ at once.

| $d$ | $r$ | Maximum integers by (2) | $q$ | Allowed residues | Upper bound on paths per target |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 7 | 4 | 1 | 6 | 14 of 192 | 1 |
| 9 | 5 | 2 | 8 | 60 of 768 | 2 |
| 27 | 17 | 4 | 8 | 38 of 768 | 1 |
| 46 | 29 | 7 | 8 | 38 of 768 | 2 |
| 65 | 41 | 9 | 8 | 38 of 768 | 2 |
| 512 | 323 | 80 | 8 | 38 of 768 | 6 |

The first two bounds are attained locally. For $d=7,r=4$, the carry lies between 65 and 119, a span below 81, and 47 works as above. For $d=9,r=5$, it lies between 211 and 638. With target 695 both allowed endpoints work in forward order.

* $1462\to731\to1097\to1646\to823\to1235\to1853\to2780\to1390\to695$.
* $1463\to2195\to3293\to4940\to2470\to1235\to1853\to2780\to1390\to695$.

Yet $695\to1043\to1565\to2348\to1174\to587$ rules out 695 as a cycle minimum. A locally admissible path may feed a smaller state.

**Uniform growth of the list.** Let $p=\log_3 2$ and $r=\lfloor pd\rfloor$. For these incoming segments the number of possible paths to any fixed target is
$$
 O\left(d^{H_2(p)}/\sqrt{\log d}\right),
$$
where $H_2$ denotes binary entropy. Indeed $2^d/3^r<3$ and every term of $B_{\max}$ is less than $2^d/3$, so (2) has at most $r+1$ integers. Take $q=\lceil\log_2(d+1)\rceil$ for sufficiently large $d$. The candidates are distinct modulo $2^q$. A given parity word fixes one starting residue modulo $2^q$ by subtracting affine equations. From (3), $s_q>pq-1$. Hence the number of admissible residues is bounded by the upper binomial tail starting at $\lfloor pq\rfloor$. The ratios between successive terms are bounded away from one for large $q$ since $p>1/2$. Stirling's formula bounds the first term by $O(2^{qH_2(p)}/\sqrt q)$. The same argument permits any fixed bounded deficit below $\lfloor pd\rfloor$, with a constant depending on the deficit and $q$ increased by a constant.

## From a specified target to unknown minima

At the [example period and odd count](Reverse-anchor.md), the [forward prefix count](Reverse-addresses.md) gives fewer than $3.667\cdot10^{68}$ possible minima. Thus **fewer than $2.2\cdot10^{69}$ different incoming words** of length 512 with 323 odd inputs can still qualify, using the exact bound before rounding. This is an upper bound on words over all possible minima for that example.

For scale, count the length-512 words with 323 odd inversions that pass just the inequalities $2^i>3^{r_i}$ at every reverse prefix. Start the count at one at $(0,0)$, sum the counts from $(i-1,j)$ and $(i-1,j-1)$ and zero the result when $2^i\le3^j$. There are more than $1.916\cdot10^{142}$ such words. The exact ratio of the upper bound to this count is below $1.15\cdot10^{-73}$. This fraction concerns a specified set of binary words. No probability measure on cycles is asserted. Other odd counts are possible, and even the upper bound for this one count is large.

### Removing the restriction on the number of odd steps

A separate finite count includes **all** $r$ simultaneously. For any unit $y$ and any depth, bound the number of paths with no multiple of three by a function of $y\bmod M$ where $M=3^7$. Set $F_0(a)=1$ on the unit residues. At the next depth begin with the doubling count $F_j(2a\bmod M)$. Only for $a\equiv2,8\bmod9$ add
$
 \max_{b\equiv(2a-1)/3\bmod (M/3)} F_j(b)
$
over the three lifts modulo $M$. This defines $F_{j+1}(a)$. Induction proves the upper bound. The actual odd predecessor has a single residue among those three. Taking a maximum allows the most favorable one for each branch. This count even allows intermediate values below the proposed minimum.

The exact calculation gives $\max_a F_{512}(a)<1.02\cdot10^{65}$. Multiply by the same upper bound on minima. At the specified period and total odd count, fewer than $3.74\cdot10^{133}$ incoming length-512 words can qualify across **all** minima and all local odd counts. The earlier prefix-inequality recurrence, now summed over its final row, gives more than $3.83\cdot10^{153}$ words. So the fraction left is below $10^{-20}$ even with the local odd count unrestricted. This compares two finite sets of words. It gives no exclusion of the period as a whole.

## Local compatibility and actual closure

For a nonempty word with $r>0$ set $\Delta=(P-Q)y-B$. It closes exactly if $\Delta=0$. Thus it has a positive integer fixed point exactly if $P>Q$ and $P-Q$ divides $B$. Test proper prefixes separately for a primitive return. For DDOOODO the would-be fixed point is $103/47$, ruling out integer closure at any target.

There is an exact limitation on tests that ask for longer repetitions of a chosen pattern. For $t\ge1$ the reverse word can be repeated $t$ times from $y$ exactly when $Q^t\mid\Delta$. Indeed the resulting difference from $y$ is
$$
 \frac{\Delta}{Q^t}\sum_{j=0}^{t-1}P^{t-1-j}Q^j.
$$
The sum is a unit modulo three. Integrality suffices by (1). Similarly the corresponding forward pattern, read in the opposite order, works $u$ times exactly when $P^u\mid\Delta$, by the forward affine formula and the parity test at each step. The two together require $P^u Q^t\mid\Delta$.

For any fixed finite $u,t$ there are infinitely many positive integer targets satisfying these congruences, because $P-Q$ is coprime to $PQ$. At most one closes. For example DODOO has $P=32,Q=27,B=23$. Target 523 works for one copy on both sides, with reverse ancestor 619 and forward endpoint 442. The fixed point is $23/5$. For a **fixed** target, a nonzero defect eventually fails these tests. The quantifier on the target matters. A height cap like the one in [Reverse-anchor.md](Reverse-anchor.md) lets finite congruences identify or eliminate a target. The open step is to eliminate all admissible histories for all possible periods. Excluding nontrivial cycles would still leave the question of escaping orbits.

## Reproduction

Run from the experiments directory. Ordinary mode counts the odd step separately. Each output line gives an ancestor and its word in reverse order. Unfiltered large layers can grow exponentially.

~~~sh
python inverse_layers.py 3 7 9
python inverse_layers.py 5 7 9 --ordinary
python inverse_layers.py 47 --word DDOOODO
python inverse_layers.py 695 9 --minimum --odds 5
python inverse_layers.py --check
~~~

The command-line constructor needs only the standard library. The final check also imports reverse_anchor.py and reverse_addresses.py from this branch. It checks 140 layers by independent forward scans, 3,066 lifted paths, 10,712 comparisons of endpoint lists against direct inverse construction and 16,208 repetition tests, plus the finite tables. The arguments here are paper proofs with exact arithmetic checks. No new Lean verification is claimed.
