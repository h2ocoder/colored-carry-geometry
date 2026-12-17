# What the prime index changes

**Research inventory · 16 December 2026**  
[Verification record](Verification-2026-12-16.md) · [Nine research questions](Research-questions-2026-12-16.md) · [Tree explorer](../experiments/prime_shape_explorer.html) · [Overnight log](Overnight-2026-12-16.md)

**The clearest structure is the one-edge change of a tree.** It has an exact polynomial formula. There is also a theorem that lets 23 and 83 keep their ratio through any prescribed finite list of sufficiently long first drops. The unsolved question is whether being prime-index neighbors helps explain which pairs can do that. In the examples so far, ordinary congruences are serious competitors.

This guide covers the prime-index and cycle investigations through [55292a6f](https://github.com/h2ocoder/colored-carry-geometry/commit/55292a6f256b1c6d90fcadd9aaef405822a433dd). The [earlier status file](STATUS.md) and [manuscript](../README.md) cover the wider project. A **proof** below means a written argument in the linked notes, sometimes with a finite certificate. A **census** ends at its stated cutoff. An **example** establishes existence. The audit did not formally certify these papers or establish priority. The existence of a nontrivial positive integer Collatz cycle remains open.

## 1. The 23 → 83 connection

Write $P(j)$ for prime number $j$, starting at $P(1)=2$. Its inverse on primes is $\pi$. Write $T(x)=x/2$ for even $x$ and $(3x+1)/2$ for odd $x$. A word of $k$ shortened steps with $s$ odd inputs takes $k+s$ ordinary operations. $F(x)$ means the first value strictly below $x$, including an even landing, when it exists. Each arrow labeled $F$ can compress many steps.

~~~mermaid
flowchart TD
    A["23"] -->|"23rd prime"| B["83"]
    A -->|"5 shortened steps"| C["20"]
    B -->|"5 shortened steps"| D["71"]
    C -->|"20th prime"| D
    E["27"] -->|"5 shortened steps"| D
~~~

The two ways around the square agree. Both prime lookups can also be reversed on the Collatz graph. Starting from 83, the successive strict records are $47,46,23$. Starting from 71, they are $61,46,23,20$. **Both returns take 59 shortened steps with exactly 36 odd inputs.** The prime lookup is an extra operation. Neither loop is a Collatz cycle.

| Finding | What is established | What remains unresolved |
|---|---|---|
| [Five-step square](Drop-index-square.md) | $T^5(P(23))=P(T^5(23))=T^5(27)=71$. Also $T^{14}(27)=103=P(27)$. | Classify every $n$ for the five-step equality alone. |
| [Two returns with the same counts](Drop-index-square.md) | Globally, only $n=20,23$ give a first arrival at or below $n$ from $P(n)$ exactly at $n$ with counts $(59,36)$. Positivity forces $P(n)<4n$, then elementary prime counting gives $n\le606$. | The bound 606 applies to this count test. It cannot be used to certify every five-step square. |
| [A whole family of mergers](Drop-index-square.md) | $T^4(x)=T^4(3x+2)=(27x+23)/16$ for $x\equiv11\bmod16$. The longer family $x=27+2^{59}t$, $p=3x+2$, $y=23+3^{37}t$ preserves the relevant drops for $t\ge0$. Only $t=0$ gives $p=P(y)$. | What other words give a prime lookup at their merger? |
| [The cofactor 15](Drop-factor-swaps.md) | $T^{10}(345)=83$. On the word 1011000101 the result from $15p$ is $(3645p+1157)/1024$. Only $p=23$ gives $P(p)$ on that word. | Other words have different offsets. |
| [First-drop gap stride](Drop-prime-indices.md) | $2^{12}-3^7=1909=23\cdot83$. Both primes first divide the stride at $s=7$, ordinary length 19. | Every fixed finite set of primes above 3 divides some stride. Simultaneous **first** occurrence is the sharper test. |
| [Another exact identity](Drop-prime-phase.md) | $3^{12}-2^{19}=23\cdot311$, and $1245-F(1245)=311=P(64)$. The common 23 has a role in the reset arithmetic. | No general law identifying the second factor with the new drop distance is known here. |
| [Exactly 83 rational cycles](Denominator-83.md) | Of mean halving count $12/7$ with reduced denominator dividing 1909, exactly 83 cycles exist up to rotation, across **all** least periods. There are 80 with denominator 1909 and three with denominator 83. None is integral. | The equality with $P(23)$ is isolated even without using ranks. In the range $\log_2 3<N/s<2$, the analogous count for denominators dividing $D=2^N-3^s$ is at least $Q$ for every divisor $Q$ with $Q^3\le D^2$. Equality occurs only at $(N,s,Q)=(12,7,83)$. |

The last count is exhaustive because scaling by 1909 bounds a candidate minimum by $4\cdot1909$. Every one of the 2,545 eligible minima was followed to a decisive event. There are 66 cycles with least odd period 7 and another 17 at periods 14, 21, 28, 42 and 84. The observed longest trace was not a search cutoff.

### Is the match unusually frequent?

| Test | Observation | Comparison |
|---|---|---|
| [Return census](Drop-index-returns.md), $2\le n\le50,000,000$ | 35 indices have $P(n)$ drop back to $n$ as a strict record. Nine are prime. In the reverse direction only $3,7,27$ reach $P(n)$ before dropping. | The paper gives an $O(X^{0.95})$ upper bound on return indices, with no time cutoff. Finitude and infinitude are both open here. |
| [Prime targets](Drop-index-returns.md), $5\le n\le50,000$ | Six hits for 5,131 prime targets. | In 15 of 31 rotations of the starting primes within nearby blocks the count was at least six. These dependent controls give little evidence of an excess. |
| [First stride appearances](Drop-stride-chains.md), same 5,131 parents | Only $23,83$ share an individual debut. Five links have the joint debut equal to a member's debut. | Under the particular nearby-endpoint permutation in §5, the chance of at least one equal debut is $13/48$. This is a property of that control, not a probability that the discovery was accidental. |
| [Primitive stride compatibility](Drop-stride-chains.md) | 1,884 links permit coprime stride counts. | The grouped control mean is $44395/24\approx1849.8$ with standard deviation about 25.5. Grouping was exploratory. |

The nine prime return indices in the census are $2,5,19,23,61,227,19997,308951,1323577$. In particular $19\to67\to38\to19$ gives another prime lookup followed by strict record drops. The claim that 23 has company depends on **which property** we ask it to share.

## 2. How a number becomes a tree

![One factor replacement in the prime-index tree](../media/prime-index-branches.svg)

In the [Matula–Göbel correspondence and Liu polynomial](Prime-tree-geometry.md), 1 is a single root. Each factor $P(j)$ contributes a child whose subtree encodes $j$. Repeated factors give repeated children. Multiplication merges roots. An unlabeled tree decodes recursively by taking the product of the primes indexed by its children.

For $345=3\cdot5\cdot23$ the root carries indices $2,3,9$. Since $9=3^2$, the last child branches. Replacing $23$ by $P(23)=83$ puts a new parent above that branch and preserves the rest. Every such swap adds exactly one edge. Height grows by one precisely when that branch was already among the deepest.

| Single edit starting at 345 | Start | Edges | Height | First landing | Ordinary operations | Gap |
|---|---:|---:|---:|---:|---:|---:|
| Original | 345 | 10 | 3 | 259 | 3 | 86 |
| $3\to5$ | 575 | 11 | 3 | 410 | 16 | 165 |
| $5\to11$ | 759 | 11 | 4 | 641 | 8 | 118 |
| $23\to83$ | 1245 | 11 | 4 | 934 | 3 | 311 |

[Landing theorem](Drop-factor-mergers.md). For every prime $p$ and positive cofactor $a$, $F(ap)<F(aP(p))$ when both exist. At the second drop even the inequality can reverse. The first meeting of 345 and 1245 is 263 at shortened times 29 and 7. Their first common strict record is 46.

### Three polynomial expressions worth keeping together

The full forest polynomial is injective. Its rules are $M(1)=1$, $M(2)=X$, $M(ab)=M(a)M(b)$ and $M(P(j))=M(j)+Y$ for $j\ge2$. Thus

$$
\begin{aligned}
 M(23)&=(X+Y)^2+Y,\\
 M(83)&=(X+Y)^2+2Y,\\
 M(431)&=(X+Y)^2+3Y.
\end{aligned}
$$

For **every** prime $p$, the entire substitution is governed by

$$
 \boxed{M(aP(p))-M(ap)=Y M(a).}
$$

In the example the increment is $Y(X+Y)(X+2Y)$. Repeating the swap gives $345,1245,6465,45015$, with ordinary first-drop lengths $3,3,3,8$. At $X=1,Y=\omega$, where $\omega^2+\omega+1=0$, the bare chain $9,23,83,431,3001$ visits $\omega,2\omega,3\omega,4\omega,5\omega$. The tree moves regularly even where the drop length changes.

### What each representation retains

| Object or move | Exact information | Limitation |
|---|---|---|
| [Edge count and height](Matula-envelope.md) | $g(ab)=g(a)+g(b)$, $g(P(j))=g(j)+1$. The real bound $g(n)\le3\log_5 n$ is attained exactly at powers of five, including 1. | Equally large trees can branch differently. The [two-point law](Matula-spectrum.md) averages over starting integers on specified cutoffs. It gives no individual orbit law. |
| [Polynomial](Prime-tree-geometry.md) | Prime factors and their multiplicities are recoverable. The coefficient of the monomial $Y$ counts index steps back to 2 or a composite. | Even on $5^m$ there is no fixed nonzero polynomial relation over $\mathbb Q(X,Y)$ between the two endpoint polynomials of every first drop. |
| [Product of indices](Prime-tree-geometry.md) $R(n)=\prod_{p^e\parallel n}\pi(p)^e$ | Odd preimages correspond to unordered multiplicative partitions of $R(n)$. Splitting $P(uv)$ into $P(u)P(v)$ connects each odd fiber. | $R=54$ has the seven odd lifts $251,299,305,309,325,345,375$. Even the specialization $M(n)(1,Y)$ agrees for 299 and 305, whose landings differ. |
| [Eisenstein evaluation](Prime-tree-fibers.md) $E(n)=M(n)(1,\omega)$ | Halving preserves the point, multiplication by 3 rotates it, and prime lookup adds $\omega$ for $n\ge2$. | Each point occurs in every residue class modulo $2^k3^\ell$. This projection alone cannot force a finite parity word. |
| [Actual drop edge](Prime-tree-edges.md) $x+F(x)\omega$ | The ray records the endpoint ratio. Equal normalized squared norms for two factors at the same cofactor detect proportional landings. | This coordinate uses the observed landing. It is distinct from evaluating the input tree. |
| [Leaf edit distance](Successor-edits.md) | Multiplying both trees by the same cofactor or applying $P$ to both preserves distance. | A parent insertion costs one **new edge**, but $23\to83$ requires five edits if only leaf addition and deletion are allowed. |
| [Prime-index carry](Prime-index-carries.md) $p^2\mapsto P(p)$ | On a chain with exponents $a_j$, the invariant $\sum_j2^ja_j$ gives a unique squarefree normal form. | Moving a whole power at once is a different rule. At 27 the pair rule gives 15 and whole-power lookup gives 11. Neither is a Collatz invariant. |

Open the [standalone tree explorer](../experiments/prime_shape_explorer.html) locally to compare branches and move within the fiber at 54.

## 3. Preserving a whole drop after replacing a factor

For distinct primes $p,q$ ask for an **odd** cofactor $a$ and an integer $b$ with
$$
                   F(pa)=pb,\qquad F(qa)=qb.
$$
Even $a$ would always work by halving. For $23,83$ take $a=2208772057$ and $b=1344860989$. Both paths take 55 ordinary operations. They can use different parity words.

* **[Sharp minimum and three offsets](Drop-factor-pairs.md).** With 21 odd inputs and 34 shortened steps the common cofactor update is $b=(3^{21}a+c)/2^{34}$. The entire list of $c$ is $501439237,548014405,598346053$. The [independent-clock bound](Drop-factor-bound.md) proves 55 is still optimal allowing different lengths. The first prime-index pair by this test is $29,109$ at 52.
* **[Arbitrary finite lists](Drop-factor-ladder.md).** For 23 and 83, equal odd counts are possible exactly for $s\ge21$. Every finite list of such counts, in any order, occurs at successive matched drops for some initial cofactor. The proof uses 21 base certificates and $c_{s+21}=3^s d+2^{32}c_s$ for a chosen base offset $d$. With variable prime base and fixed exponent $e\ge1$, every such nonempty list can start at a prime power precisely when $4\nmid e$ (corrected 17 December 2026 from $8\nmid e$). A single infinite descending integer path is impossible.
* **[Preserving a different feature](Drop-factor-swaps.md).** For $p=3+20t$, $q=5+32t$, $t\ge0$, the starts $15p,15q$ have the same gap $11+75t$ but durations 3 and 8. At $t=1$ this is $23\to37$. Infinitely many simultaneous prime pairs on the line remain unproved. On $15p^{32}$ the swap $23\to83$ keeps the whole first word and flips the landing parity.
* **[What mod 4 predicts](Drop-factor-prefix.md).** For odd $p,q$, congruence modulo four is equivalent to the existence of arbitrarily long simultaneous survival before the first drops, with equal odd counts at frequent checkpoints. For prime factors above 3 it is necessary for proportional landings. In the [finite table](Drop-factor-triangle.md) all 17 eligible prime-index links with $5\le p\le113$ match. Sufficiency for actual endpoints in general is open.

### The three-factor obstruction

| Pair | Minimum of the larger ordinary duration | Odd counts at a minimizing witness |
|---|---:|---:|
| 23 and 83 | 55 | 21 |
| 83 and 431 | 83 | 32 |
| 23 and 431 | 256 | 99 |

[Proof and finite certificate](Drop-factor-triangle.md). Every pair can preserve its factors through arbitrarily many finite successive drops. **For every odd cofactor $a$, at least one $r\in\{23,83,431\}$ gives a first drop from $ra$ within eight ordinary operations with $r\nmid F(ra)$.** The proof covers all 16 odd classes modulo 32. It applies to the corresponding three prime classes $23,19,15\bmod32$. Thus compatibility of each edge of a triangle can coexist with failure of the triple.

## 4. Adding one to the number

The [successor polynomial](Successor-steps.md) has the same three-term displacement
$$
                    M(n+1)-M(n)=Y+Y^2-XY
$$
at the following three places. The second start is $166=2P(23)$.

| $n\to n+1$ | $x=n/2$ | $F(x)$ | $F(2x+1)$ | $F(2x+1)=2F(x)$ |
|---|---:|---:|---:|---|
| $22\to23$ | 11 | 10 | 20 | Yes |
| $166\to167$ | 83 | 47 | 122 | No |
| $15766\to15767$ | 7883 | 6652 | 13304 | Yes |

**Restricted classification.** These are all solutions with $n=2P(P(j))$, and also all solutions with $n+1$ prime of index divisible by three. For every $v\ge1$ the pair $2P(P(3v)),P(3P(2v))$ already has this polynomial difference. Its numerical distance in that order is one exactly for $v=1,3,56$. **Unrestricted census.** The same three are the only examples through $n+1\le2,000,000,000$. The unrestricted theorem remains open.

The [landing calculation](Successor-phase.md) explains the two successes by $x\equiv11\bmod32$. Over odd integers the relative density of doubled landings is strictly between 12.522% and 12.534%. The [contracted tree](Successor-equality.md) is more rigid. $R(n)=R(n+1)$ has density zero, and $R(n)=R(T^j(n))$ has density $2^{-j}$ for fixed $j\ge1$. Neither density statement concerns a single exceptional cycle. There is also an exact link across scales. For $n\ge2$ and $j\ge0$, summing all successive polynomial changes from $P^j(n)$ up to $P^j(n+1)$ telescopes to $M(n+1)-M(n)$, even as the interval grows.


### How far can an index product shrink?

For $n>1$ put $r(n)=\log R(n)/\log n$. The [neighbor theorem](Successor-rank-loss.md) gives the sharp value
$$
  \liminf_{n\to\infty}\max(r(n),r(n+1))=\log3/\log(9/2).
$$
The [width theorem](Successor-width.md) gives $1/\log6$ for the upper limit of the smaller root width of $n,n+1$ divided by $\log n$, using natural logs. An odd state $z$ with $R(z)\le z^{9/10}$ has a large loss. [Four such losses](Rank-loss-spacing.md) in a hypothetical integer cycle need substantial separation at sufficiently large minimum. From the minimum the fourth takes more than $0.767\log m$ odd steps. There is no theorem here forcing even one. [Rational near returns](Successor-balanced.md) and [high-rank exteriors](Rank-loss-exteriors.md) show why the converse is delicate.

## 5. First appearances and three meanings of index

The **index of a prime** $p$ is $\pi(p)$. The **rank of a start** is its position among all starts of a fixed drop duration, including composites. A **family slot** orders the different parity words of that duration by their earliest representatives. These can give different answers on the very same input.

### Length 19 gives a genuine exclusion

For a first-drop word with $s$ ones at positions $t_j$ counted from zero and $k$ shortened bits, put
$$
 U=2^k,\quad V=3^s,\quad D=U-V,\quad
 C=\sum_{j=0}^{s-1}3^{s-1-j}2^{t_j}.
$$
Then $UF(x)=Vx+C$. If an infinite family starts at $a$ with landing $b$, its starts, landings and gaps are
$$
                     (a,b,a-b)+t(U,V,D),\qquad t\ge0.
$$
Thus the stride fixes residues of gaps at its prime factors. The offset decides whether the residue is zero.

At ordinary length 19 there are **30** families. Only slot 8 has gaps divisible by 23. No slot has gaps divisible by 83. The exceptional line is
$$
 \text{rank}=8+30t,\qquad x=1087+4096t,\qquad
 F(x)=581+2187t,\qquad x-F(x)=506+1909t .
$$
Its rank is always composite, even though $1087=P(181)$ is prime. **No prime-ranked start of this length drops by a multiple of 23 or 83.** [Derivation and slots](Drop-prime-indices.md) · [Family table](../experiments/drop_prime_indices.csv)

| Question | Answer and boundary |
|---|---|
| Can one word repeat at prime ranks? | [Rank sieve](Drop-rank-sieve.md). At length 19, 23 consecutive copies cannot all have prime ranks. At 22 there is no fixed finite prime obstruction for ranks in the eligible slots. Three copies in slot 11 have all three starts and all three ranks prime. |
| When does each length first appear? | [First appearances](Drop-first-appearances.md). At length 91 the first start and first prime are both 31. At length 96 the first start is 27 and the first prime is $25243=P(2785)$. Both 27 and 31 first land at 23. |
| Can different first primes share one tail? | At lengths $114,109,104,99$, the first primes are $24091,27103,30491,34303$. They meet at 51455 and all first land at **20098**. For consecutive entries, $8x_{j+1}-9x_j$ equals $5,1,5$. [The lifts](Drop-first-appearances.md) preserve the words and merger. Primality and being first do not automatically persist. |
| What happens across many words? | [First-representative law](Drop-first-appearances.md). With equal weight on infinite families and $s\to\infty$, normalized first start, start residue and landing residue become jointly uniform for fixed modulus coprime to six. This leaves extreme ranks and thin subsequences open. |
| Which odd start first drops by a given prime gap $z$? | Let $A(z)$ be that least odd start. The [limiting share](Drop-first-gap.md) for which $A(z)$ takes 19 operations lies strictly between 1.596% and 1.600%. The census through $z=15,000,000$ gives 15,578 of 970,704 primes. There are 25 prime $j$ with both $j$ and $P(j)$ winning at 19 in this sample. First is $8209\to84211$, with starts 17615 and 180687. |

### Three graphs with different rules

1. **[Stride graph](Drop-stride-chains.md).** Put $k_s=\lceil s\log_2 3\rceil$ and $D_s=2^{k_s}-3^s$. Join two primes above three when both divide some $D_s$ with $\gcd(s,k_s)=1$. A finite set admits a simultaneous primitive hit exactly when every pair does. For $23,83,431$ the first joint hit is at $s=25913$. Adding 3001 forces an even common count divisor through the nonadjacent pair $83,3001$. Checking only adjacent edges misses the obstruction.
2. **[Proportional landing](Drop-factor-triangle.md).** Here the multiplier $a$ must be the same on all rows. The triangle $23,83,431$ already fails, despite all three edges working separately. A data structure that stores only pairs loses this information.
3. **[Prime starts with a common landing](Drop-prime-tree.md).** Arbitrarily many primes can first land together on a finite open path, even with exponents in $\{1,2,4\}$ and no shared landing receiving two even gaps or two gaps divisible by three from odd starts. The [prime-selection argument](Drop-prime-common-landing.md) uses an external theorem on clusters among many admissible forms. It does not give simultaneous primality of any preselected list.

The inverse graph has another exact obstruction. [Four prime divisors](Prime-parent-modes.md) are necessary to cover all odd parents of a fixed odd target coprime to three when such a minimum cover exists. The only four-prime set that works is $\{3,5,7,13\}$, on 24 classes modulo 8190. At 557 every immediate parent is composite, yet $63317\to371\to557$ in odd steps.

## 6. Phase, return and the integer-cycle problem

**Keep the clocks separate.** For the stride $D_s$ the joint hits of $23,83$ have three possible spacings in $s$, namely **7, 991 or 998**. For low cuts on a [standard paired line](Drop-prime-returns.md) the possible increments are **594, 682 or 1276 resets**. They come from modular orders 11 and 82 plus the phase rotation. In the latter model a [prime reset label](Drop-prime-phase.md) excludes a joint hit, while a prime count of remaining nodes allows one. Neither is a test of whether the orbit value itself is prime. Even at joint hits the [offsets can be controlled](Drop-prime-candidates.md) on long exteriors.

For a return with $s$ odd inputs, halving counts $a_i$, prefix sums $A_j=\sum_{i<j}a_i$, $N=A_s$, put
$$
 C=\sum_{j<s}3^{s-1-j}2^{A_j},\quad D=2^N-3^s>0,\quad
 h=D/\gcd(C,D),\quad \delta=N-s\log_2 3.
$$
The rational candidate is $C/D$. Here $h$ denotes its reduced denominator. **An integer return needs $h=1$.** The denominator is unchanged by rotation. Excluding a nontrivial integer cycle would still leave divergent trajectories to address.

### Necessary conditions for an integer cycle

Use a primitive return of least odd period $s>1$ with minimum $m$. For a shift $0<\ell<s$ and integer target $P_0$, a match means $A_{i+\ell}-A_i=P_0$ on the periodic extension. Let $p$ be the fraction of mismatches and $t=\ell N-P_0s$. Conditions involving $h$ also describe the stated results for rational returns.

| Scope | Result |
|---|---|
| [Minimum bound](Drop-elementary-period.md) | The minimum $m$ satisfies $m<s^{20}$ for $s\ge2$. This does not bound every height by $s^{20}$. |
| [Single discrepancy](Successor-cancellation.md) | With $\log_2 3<N/s<2$, $g=\gcd(N,s)$ and an inverse shift $\ell N\equiv g\bmod s$, exactly one nonzero window discrepancy forces $\gcd(C,D)\mid2^g-1$. In particular the numerator and denominator are coprime when $g=1$. |
| [Many discrepancies](Gaps-many.md) | Across a sequence of primitive integer cycles with $s\to\infty$, the inverse-shift mismatch count averaged over the $g$ shifts, divided by $\sqrt{s}$, tends to infinity. Ineffective. The [earlier finite inequality](Denominator-phase.md) has explicit constants. |
| [Height versus matches](Decode-excursions.md) | Every shift $0<\ell<s$ and integer target $P_0$ are allowed. Write $p$ for the fraction of length-$\ell$ windows with sum different from $P_0$. If $p\le1/8192$, more than $s/8$ odd states exceed $2^{1/(64p)}m$. No exponent cap or drift condition. |
| [Almost all heights](Decode-density.md) | With $0<\delta\le1$, $t=\ell N-P_0s>0$, $t=o(s)$ and $s\delta/t$ bounded, $p\to0$ forces the proportion of numerators below every fixed power of $s$ to tend to zero. Another version uses $t=1$ and $3^\ell>2^{P_0}$. |
| [Entropy of histories](Decode-entropy.md) | On primitive returns with $0<\delta\le1$ and $h(1+1/(s\delta))=s^{o(1)}$, for sufficiently large $s$ more than $10^{-11}s$ states exceed $3.83m$. The threshold becomes $6.35m$ for counts in $\{1,2\}$, $56.25m$ for all odd counts and $233m$ for counts in $\{1,3\}$. |
| [Counting paired histories](Decode-collisions.md) | For $0<\delta\le1$ and $h(1+\max(1,\lvert t\rvert)/(s\delta))\le s^{1/200}$, more than $10^{-6}s$ indices satisfy $x_i>6m$ or have a matched window, for all sufficiently large $s$. The 40-step counts are finite certificates. There is no numerical onset here. |

For a rational return write $x_i=y_i/h$. The full [finite excursion inequality](Decode-excursions.md) is
$$
 1\le \big(\max(640,\lceil16\log_2(hR)\rceil)+768\big)p+
       \tfrac{32}{7}\Pr(x_i>Rm),\qquad R\ge1.
$$
This distinguishes high excursions from small denominators. A lower bound on the required high fraction leaves open the possibility that an actual cycle supplies it.

### First-drop trees and the cycle minimum

The [overlap theorem](Drop-overlap-avoidance.md) studies a hypothetical cycle in which no shared landing receives two even first-drop distances from odd starts. Along a sequence of such cycles with $s\to\infty$, the fraction above $Rm$ tends to one for every fixed $R$. For $m\ge64$ also forbid two gaps divisible by three at the same landing. Either some exponent is at least five, or all exponents belong to $\{1,2,4\}$ and $s$ is even. Under the latter cap the [branch weight bound](Drop-branch-weight.md) gives $m^{0.567}<264/(1-3^s/2^N)$, without bounding the branching degree. [The uncapped budget](Drop-branch-budget.md) bounds the drift contributed by high states under the even-gap hypothesis alone. Converting that weighted sum to a count of high states remains open.

### How much of the path can be reconstructed?

* [Two exterior maps](Drop-middle-interval.md). If $E$ odd inputs are exposed between the two ends, the required scaled middle offset lies on a translated lattice of spacing $3^E(1-3^s/2^N)$. The translation depends on the exterior. A narrow interval gives uniqueness. The surviving point must still be tested against the discrete middle.
* [Phase lock](Drop-phase-lock.md). Under the whole-line, cap-four and two landing hypotheses, the inner endpoint satisfies $y=2\lfloor\lambda u/2\rfloor+3$. Standard paired stretches reset every four or five pairs. [Changing weighted blocks](Drop-weighted-rank.md) force rational rank at least 59 out of 64 in the specified 320-row test with $m\le2^{59\cdot64}$.
* [Signed observations](Decode-ternary.md). For $t=1$, $\delta\le1/(\ell+2s)$, the full sequence of adjacent observations recovers all exponents in a genuine shifted return. The input includes binary scales, four mantissa bits and enough ternary digits for the discrepancy bound, with the denominator residue known. Shift propagation resolved all 12 ambiguous signs in the perturbed 306-step example. A single signed start still allows exponentially many open continuations.
* [Three simultaneous rows](Decode-neighbors.md). With exponents one or two, labels $(0,0,1)$ and differences $(0,6,15)$, every pair admits arbitrarily long finite inverse histories. All three together fail by depth three. This is a second, distinct three-way obstruction. Occurrence in an arbitrary cycle is unproved.

### What has already failed as a universal strategy

| Proposed shortcut | Obstruction to retain in every future test |
|---|---|
| Wait a fixed number of additional zero lifts after uniqueness | [Canonical lifts](Drop-power-lifts.md) can persist for a power of the exterior depth. [Prescribed counts](Drop-reset-root.md) and [canonical representatives](Drop-reset-canonical.md) have separate strong constructions with different quantifiers. |
| Test a few more primes or all ordinary pair spacings | [Five-prime examples](Drop-polynomial-primes.md) survive with polynomial counts. Other [near returns](Drop-phase-moduli.md) can agree modulo every integer through $N^{1/3}$ and retain $N-o(N)$ denominator bits. Do not silently combine hypotheses from different constructions. |
| Infer integer closure from dense mismatches or closed differences | [Dense rational examples](Gaps-obstruction.md) pass many signed tests. [Separately closed rows](Decode-ternary.md) can have integer signed differences everywhere while failing the required shift. |
| Multiply probabilities for overlapping observations | The two tests reuse the same integer and often the same exponents. [Joint rank](Drop-joint-rank.md) and [collision multiplicities](Decode-collisions.md) give ways to count actual freedom. A small positive count still permits an exceptional cycle. |

**Control for the next session.** The odd-step word of 17 ones followed by 24 twos has a rational minimum
$$
 m+1=\frac{2(1-(3/4)^{24})}{1-3^{41}/2^{65}}<176 .
$$
Every nontrivial shift misses every fixed target on at least $17/41$ of the windows. Yet an integer start for that run of ones requires $2^{17}\mid m+1$. The [quick replay](../experiments/verify_inventory.py) checks all 40 shifts. A useful general proof must work even when a long simple prefix like this is absent.

**Where to start next.** For the prime question, start with [Q1 and Q2](Research-questions-2026-12-16.md). For the direct cycle problem, start with Q8 and Q9. The open bridge is a constraint on the same integer throughout the orbit that survives both sparse and dense comparisons.
