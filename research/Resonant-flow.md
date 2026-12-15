# Branching in a modular Collatz transition tensor

Paper proof for the shortened positive map, 15 December 2026. The first result is a restriction on which two-slice tensors arise from one closed walk. Its proof uses the identification of the input and output residue coordinates. The ordinary tensor rank bounds follow afterwards. The argument does not exclude general cycles.

## 1. A bound with no hypothesis on the minimum

Let $m>1$ be coprime to six. On residues modulo $m$, take the two labelled edges
$$
 r\longrightarrow F_a(r)=(3^a r+a)/2,\quad a\in\{0,1\}.
$$
For a nonempty closed labelled walk of length $n$ and $s$ one-edges let $T_{a,r,y}$ count its transitions. Equivalently, the entries are nonnegative integers supported on the indicated edges, the two state marginals agree, and the occupied vertices are weakly connected. These conditions give an Euler tour by following unused edges until returning to the starting vertex and splicing in further circuits. Counts include multiplicities. At a branching residue both labels occur, even if their outputs coincide. Write $b$ for the number of such residues, $V$ for the number of occupied input residues, and
$$
 W=n-s+s\log_2 3,\qquad L=\log_2 m.
$$

**Theorem.** If $2W\le3L$ then $b\le2$. If $3W+2\le4L$ then $b\le1$. Both are finite statements, valid for composite moduli as well. In particular, the first test is the integer inequality $(2^{n-s}3^s)^2\le m^3$.

For a word $P$ let $p=|P|$, $s_P$ its one-count, $w_P=p-s_P+s_P\log_2 3$, $D_P=2^p-3^{s_P}$, and $C_P$ its ordinary carry. Then
$$
 2^p F_P(r)=3^{s_P}r+C_P,\qquad C_{PQ}=3^{s_Q}C_P+2^p C_Q
$$
in the residue ring for the first identity and over the integers for the second. Moving a one past a zero to the right increases the carry. Thus $0\le C_P\le 2^{p-s_P}(3^{s_P}-2^{s_P})<2^{w_P}$. The parity of $C_P$ for a nonempty word is its initial bit.

Two short tests explain the theorem.

* Suppose loops $AS$ and $BS$ have the same base and distinct first bits, with $A,B$ nonempty. Concatenating in either order gives the same endpoint. The two carries differ by $3^{s_S}(C_{ASB}-C_{BSA})$. Since 3 is a unit and the difference in parentheses is odd, $m\mid C_{ASB}-C_{BSA}\ne0$. Hence $w_A+w_S+w_B>L$. The common suffix $S$ is charged once and may be empty.
* Suppose a loop $A$ at $u$ and a loop $B$ at $v$ are linked by a nonempty path $P$ from $u$ to $v$, with the first bits of $A,P$ distinct. Write $a=|A|$, $d=|B|$. The loop equations $D_Au=C_A$, $D_Bv=C_B$ imply divisibility by $m$ of
$$
 N=(3^{s_P} C_A+C_P D_A)D_B-2^p C_B D_A
   =-C_{APB}+2^d C_{AP}+3^{s_A} C_{PB}-3^{s_A}2^d C_P .
$$
The first expression is odd. In the second expression each of the four unsigned terms is smaller than $2^{w_A+w_B+w_P}$, with two of each sign. Thus $w_A+w_B+w_P>L-1$. No division by either loop denominator is required.

Choose three distinct branching residues if possible. At each, mark one occurrence of each outgoing label in the cyclic walk. Cut at these six marks. Each resulting nonempty path starts with a marked step and ends at the next marked vertex. Any other visits within it are immaterial. Regard these six paths as weighted arrows on the three chosen vertices. Both indegrees and outdegrees are two, and each vertex has two different first bits on its outgoing arrows. The arrow weights sum to $W$ and each is at least one.

The three-by-three array of arrow counts is a sum of two permutation matrices. Indeed its bipartite input-output multigraph has degree two everywhere, so split each even cycle into alternate edges. Up to relabelling, connectivity leaves exactly the following five possibilities. The preceding tests apply to any indicated concatenation of arrows because their residue endpoints match.

1. **Two distinct transpositions.** The graph is a bidirected path with a loop at each end. At each end the loop and the adjacent two-edge circuit cost more than $L$ together. These two tests use disjoint arrows, so $W>2L$.
2. **Two inverse three-cycles.** The graph is a bidirected triangle. At each vertex test the two incident two-edge circuits. Every arrow is charged twice in the three tests, giving $2W>3L$.
3. **The same three-cycle twice.** Choose the cheaper arrow on each side, with total $F\le W/2$. Replace one chosen arrow by its alternative. At the replacement vertex the two circuits share the rest of the cycle as a suffix. Thus $F$ plus the alternative's weight exceeds $L$. Summing over three choices gives $2W\ge W+2F>3L$.
4. **A transposition and a three-cycle.** In cyclic order the arrows are a loop at vertex 1, one arrow $1\to2$, two arrows $2\to3$ of weights $c,d$, one $3\to1$, and one $3\to2$ of weight $f$. Let $t$ sum the loop and the arrows $1\to2,3\to1$. The two circuits from vertex 2 sharing the return arrow give $c+d+f>L$. The loop at 1 and the cheaper triangle give $t+\min(c,d)>L$. Adding the first to twice the second gives $2W>3L$.
5. **The identity and a three-cycle.** There is a loop at each vertex. Apply the second test between consecutive loops along each triangle arrow. If the three triangle arrows weigh $P$ in total, this gives $2W-P>3L-3$. Since $P\ge3$, again $2W>3L$.

These exhaust the cases. For two branching residues use the same marking procedure on four paths. With two parallel paths each way, any three arrows consist of two parallel arrows and a common return. All four triple costs exceed $L$. With two loops and two crossing arrows, two triples are a loop and the two-edge circuit, and the other two link the loops. Their costs sum to $3W>4L-2$. This proves the second assertion.

## 2. What survives in the tensor

The number of occupied entries is $E=V+b$. The state flattenings both have rank $V$ over the reals. Input rows have disjoint column supports because each $F_a$ is injective, output rows because each $F_a$ is a function. Consequently
$$
 V\le \operatorname{rank}_{\mathrm{CP}}(T)\le V+b.
$$
There are also exactly $b$ output residues with two distinct incoming labelled entries. Deleting the branching input and output coordinates removes at most $4b$ entries, leaving a partial matching. This is an actual coordinate restriction, independent of any asymptotic spectral theorem.

For a further support bound count each distinct labelled entry once, with weight one for even and $\log_2 3$ for odd. Its total weight $W_*$ exceeds $L$ whenever $b>0$. To see this choose a directed simple cycle through a branching vertex $u$ using one of the two outgoing labels. Starting with the other label, take a simple path to the first point $v$ where it meets that cycle, possible by strong connectivity. The two resulting loops $AS,BS$ at $u$ have a common suffix from $v$ to $u$ and otherwise disjoint labelled edges. This also covers $v=u$ and different parallel labels. The first test charges their union once. Every additional occurrence costs at least one, so $n-E\le W-W_*<W-L$ and $V>n-W+L-b$. If $b=0$, the connected support is a single directed cycle. A primitive parity word in that case forces $V=n$.

## 3. Why the modulus matters

Take $s\ge1$ and $m=D=2^n-3^s>1$. A closed flow with these clocks exists exactly when a positive integer cycle with these clocks exists, allowing repetitions. Indeed an Euler word $w$ fixes a residue, hence $D\mid C_w$, and $x=C_w/D$ is a positive integer. The affine identity $2^n x=3^s x+C_w$ recovers the genuine parity word. Modulo two the initial bit agrees with $x$, and after one shortened step cancellation of a factor of two gives the same identity on the remaining suffix with the same terminal value. Conversely reduce a genuine cycle modulo $D$. To infer primitive period $n$, require a primitive parity word. For instance $1010$ gives the vertex-simple labelled modular circuit $4,3,5,1,4$ modulo 7, yet its integer realization is the doubled cycle through 1.

When $D\mid C_w$, **every** initial residue closes with that word. The lifted integer need not have the specified initial residue. The branching theorem applies simultaneously to all these modular walks when the explicit size test holds. An open segment has no Euler closure requirement, and for a general modulus the fixed-point equation retains the term $(2^n-3^s)r$.

For a hypothetical unbounded family of primitive positive cycles write $p=\log_3 2$. The size test holds eventually whenever $\log_2 D=n-o(n)$, since $s/n<p$ and $W/n<2-p<3/2$. In that case $V\ge pn-o(n)$ for every modular lift, and the two state flattenings determine the tensor rank to within two. A sufficient condition is any polynomial upper bound on the true minimum $x_{\min}$. At a rotation attaining that minimum, $C_w\ge3^{s-1}$ from the first odd step, so $2^n/D=1+3^s/D\le1+3x_{\min}$. The previous [geometric crossing note](Geometric-crossing-codes.md) records such a bound from the external two-logarithm estimate. None of the finite arguments above uses it.

The actual integer cycle at its own residues is even simpler when $D^2\ge2^W$. Every actual height is a rotated carry divided by $D$, hence strictly below $D$. Its primitive states remain distinct modulo $D$. For a primitive word the proportion of the $D$ closed lifts with any collision is at most $\binom n2 2^W/D^2$. For each pair of positions a distance $d$ apart with $k$ intervening ones, the collision equation in the first residue has either no solutions or $g=\gcd(D,2^d-3^k)$ solutions. In the latter case $g$ divides the intervening carry, hence divides the nonzero actual state difference after cancelling $2^d$. Therefore $g<2^W/D$ and the union bound applies, since each residue transition is invertible. This explains why a rank estimate alone need not distinguish the genuine lift from most other lifts.

The resonance graph may be exponentially large. Small branching alone does not exclude long directed simple cycles, and no proof of either scalar problem follows.

## 4. Verification

Run [resonant_flow.py](../experiments/resonant_flow.py) with assertions enabled. It checks all labelled closed walks of lengths 1 through 11 for moduli 5 through 71 coprime to six, solving the linear congruence for every starting class. There were 95,067 walks, 51,645 branching cases, 2,666 under the first size condition (137 with branching), and 1,190 under the stricter test. All five three-vertex graphs occurred in the unrestricted sample. There were 2,829 transfer identities and 3,108 further tests of the positive-denominator condition with $D>1$ and positive carry. The latter included eight integral words, counting repetitions. These are finite checks of paper arguments. See [transition observables](Transition-tensor.md) for alternating walks, the separate Lean results, and controls.
