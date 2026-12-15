# Counting all closed lifts of one parity word

This note gives an exact collision count conditional on the [one-branch property](One-branch.md), a bound on every repeated factor independent of it, and an asymptotic restriction on large collision classes for primitive integer cycles. These arguments leave room for almost all modular lifts to be simple.

Let $w$ be a primitive cyclic word with $n$ letters and $s$ ones. For each nonempty word $A$ of length $d$ and odd count $k$, let $D_A=2^d-3^k$, $w_A=d-k+k\log_2 3$, and $C_A$ be the carry in $2^d F_A(x)=3^k x+C_A$. Write $D=D_w>1$, $W=w_w$. Let $m>1$ be a divisor of both $D,C_w$, so every starting residue modulo $m$ closes with word $w$. Put $L=\log_2 m$. A lift here is one of these $m$ labelled modular walks, indexed by its time-zero residue. It need not come from that same positive integer input. For an integer cycle one may take $m=D$.

## A necessary condition on every repeated factor

For any common prefix $R$ of two distinct cyclic rotations $RU,RV$, one has
$$
 w_R<W-L.
$$
Indeed every rotation has carry divisible by $m$ since each step permutes the residues and the full word acts as the identity. The suffixes have the same clocks, so the difference of rotated carries is $2^{|R|}(C_U-C_V)$. It is nonzero because equal carries at equal clocks give equal starting classes modulo $2^n$, and those determine the parity word. Equivalently recover the first bit from the carry modulo two and recurse. Thus $m\le |C_U-C_V|<2^{W-w_R}$ by the carry bound in [Resonant-flow.md](Resonant-flow.md). For every occurrence of $A^k$ within the circle, $(k-1)w_A<W-L$. For mixed factors this weight exceeds both $|R|$ and $s_R\log_2 3$.

## Collision classes and the exact count

Write $f(A)=g_A\,1_{g_A\mid C_A}$ with $g_A=\gcd(m,D_A)$. This is the number of fixed points of $F_A$ modulo $m$ by the linear congruence $D_A x=C_A$. Since every prefix permutes the residues, a position pair splitting the circle into $A,B$ collides in exactly $f(A)=f(B)$ lifts. Set
$$
 P=\sum_{i<j:\,w_i\ne w_j} f(w_i\cdots w_{j-1}).
$$
For the rest of this section assume every lift has at most one branching residue and, if branching occurs, one of its two outgoing labels occurs exactly once there. A non-simple lift must branch because a deterministic closed walk with a repeated state has a shorter period, contradicting primitivity. At the branch there is one first-return excursion per label, since after leaving it all intervening outgoing bits are forced. Write $h$ for the larger label multiplicity there. The walk contributes $h$ to $P$ because all opposite-label collisions occur between the singleton and each other visit. In particular collisions from two disjoint opposite-label pairs cannot occur in one lift.

**When all proper arc denominators are units modulo $m$**, the number of non-simple lifts equals the number of unordered opposite-label position pairs for which **both** complementary words are primitive. To see this, each pair has exactly one collision lift. Every first-return word $U$ in that lift is primitive. If $U=A^k$ for $k>1$, the unique fixed point of $F_A$ is also the unique fixed point of $F_U$, contradicting first return. The branch excursions in cyclic order are $U^h V$. Exactly one opposite pair splits the word into two primitive arcs, namely the cut between the last majority excursion and the singleton (with the majority start immediately preceding the singleton start in branch order). All earlier majority starts give a power $U^j$ with $j\ge2$ on the arc ending at the singleton.

In this case the non-simple count lies between $s(n-s)-n\sum_{j\le n/2}1/j$ and $s(n-s)$. Indeed every excluded pair has an imprimitive oriented arc ending at an index $i$ with opposite outgoing bit. For a repeated base of length $j$, the comparison $w_i=w_{i-j}$ fails at $i$. If the preceding streak of true comparisons has length $q$, then at most $\lfloor q/j\rfloor$ candidate powers of exponent at least two can end there. For fixed $j$ these streaks are disjoint on the circle. Sum over $j$. In particular the unit condition holds for prime $m$ when $W<2L$: otherwise $m\mid D_A$ implies $m\mid D_B$ on the complementary arc by closure of slopes, impossible since $0<|D_A D_B|<2^W$.

**Composite-modulus formula.** For a primitive word $A$ put
$$
 p_A(r)= f(A^r)-\sum_{t\mid r,\ t<r}p_A(t).
$$
This counts residues of exact period $r$ under the permutation $F_A$. At each position $i$ consider every primitive $A$ whose first bit differs from $w_i$ and whose power $A^K$ occurs immediately before $i$ with maximal $K\ge2$ within one turn of the circle. For $h\ge2$ let
$$
 B_h=\sum_{i,A}\sum_{r:\,\lfloor K/r\rfloor=h}p_A(r).
$$
Then the number of non-simple lifts is exactly
$$
 P-\sum_{h\ge2}(h-1)B_h.
$$
For a counted residue at $i$, each of the $h$ earlier positions spaced $r|A|$ steps apart visits the same residue with the opposite label. Therefore $i$ is the unique minority, and the majority first-return word $U$ repeats immediately before it. The segment $A^r$ between two such visits is a power of $U$. Consequently $U$ has primitive root $A$, by uniqueness of primitive roots (repeat both words infinitely and use the least period). Minimality of $r$ now forces $U=A^r$. The maximal number of preceding copies is exactly $h=\lfloor K/r\rfloor$. Conversely every lift with $h\ge2$ gives this unique minority index, root and period. This proves the formula. These counts apply to one word, with no independence across primes or positions.

## Which collisions can give exponentially many lifts?

Here assume $m=D$ for a family of genuine primitive positive integer cycles, $n\to\infty$, with minimum $M=2^{o(n)}$. The polynomial minimum bound recorded in [Resonant-flow.md](Resonant-flow.md) suffices. Thus $\log_2 D=n-o(n)$ and $s/n\le p=\log_3 2$. The number of non-simple lifts is at most $2^{n/4+o(n)}$, and at most $2^{o(n)}$ if $\gcd(n,s)=1$. This part does not require the one-branch theorem.

If $nk\ne sd$, [Corvaja and Zannier, Corollary 1, inequality (1.3)](https://arxiv.org/pdf/math/0311030) gives $g_A=2^{o(n)}$ uniformly. Apply it to the multiplicatively independent rationals $2^n/3^s,2^d/3^k$ in the fixed group generated by 2 and 3 on both coordinates. The heights are $O(n)$ and the first tends to infinity. Each prime other than 2,3 contributes the negative of its logarithmic gcd contribution to the sum in (1.3), all remaining summands are nonpositive, and $D$ is coprime to six. This argument supplies no effective cutoff.

Otherwise put $d=tu,k=tv,n=ru,s=rv$ with $0<t<r$ and $\gcd(t,r)=1$. Then
$$
 g_A=2^u-3^v\le2^{n/r}.
$$
This follows by the Euclidean algorithm on the exponents of the difference of powers with coprime bases. Moreover $g_A\ge2^u D/(r2^n)$ by factoring $1-(3^v/2^u)^r$. A collision requires $g_A\mid C_A$, so it divides the difference of the actual states at the endpoints by the affine identity. This difference is nonzero.

For $r=2,3$ this is impossible for sufficiently large $n$. Across any part of the cycle the product of the odd correction factors is at most $B=\exp((1+\log n)/3)$ with natural logarithm, by distinctness of the positive integers. Both arcs have uncorrected slope below one, so their two endpoints are within a factor $B$ of each other. On the arc containing the true minimum, the endpoint after that minimum is at most $MB(3/2)^{v\max(t,r-t)}$. Thus both endpoints have binary log at most
$$
 (1-p)\max(t,r-t)u+o(n)\le2(1-p)u+o(n)<u-o(n)
$$
with a linear margin, contrary to divisibility by $g_A\ge2^{u-o(n)}$. This leaves $r\ge4$ and establishes the assertion by summing over fewer than $n^2$ pairs. If $r=4$, one arc has clock $u,v$ and divisibility forces that arc itself to give a shorter positive integer cycle. This last observation is conditional on the collision occurring and gives no forced descent.

## Checks and limitations

Run [distinct_lifts_test.py](../experiments/distinct_lifts_test.py) with assertions enabled. The script enumerates primitive binary necklaces through length 19 with positive clock and all common divisors $5\le m\le2000$ of $D,C_w$. Of these, 5,165 word/modulus instances failed the required modular branching hypothesis and were excluded. Ten instances passed, including four with composite modulus. The exact count matched all 6,802 lifts, with 6,295 simple, 435 having one visit per branch label, and 72 with repeated majority. Five instances satisfied the unit condition, and 1,317 repeated-prefix inequalities passed. These are modular examples, not nontrivial integer cycles. Neither the upper bound nor the exact count requires a collision in the lift determined by the true integer states.
