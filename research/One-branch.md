# At most one branching residue at large resonance

This asymptotic paper argument strengthens the finite [branching bound](Resonant-flow.md). It uses a Diophantine finiteness theorem, with no claimed effective cutoff. The separate [interlacing certificate](Interlacing.md) supplies a finite test for uniqueness without that theorem.

**Claim.** Consider any sequence of closed labelled residue walks of length $n\to\infty$, with moduli $m$ coprime to six, $L=\log_2 m\ge n-o(n)$, and odd-step counts $s\le n\log_3 2$. Eventually each transition tensor has at most one branching residue. This includes all modular lifts of hypothetical long positive cycles at $m=2^n-3^s$ whenever the usual polynomial minimum bound is used. It is a restriction on the modular lifts. The actual primitive positive cycle already has simple support at its own residues for sufficiently large $n$ by the carry bound.

## Four paths and four small coefficients

Suppose two distinct residues branch. Mark one occurrence of each label at each, and cut cyclically at these four positions. There are four nonempty paths. Their two possible arrangements are two parallel paths in each direction, or one loop at each residue with one connecting path in each direction.

Use $\tau=\log_2 3$, $w_i=d_i+(\tau-1)s_i$, where $d_i,s_i$ are the length and odd count of path $i$. Thus
$$
 W=\sum_i w_i=n+(\tau-1)s\le(2-\log_3 2)n<1.37n .
$$
Take the four-by-three integer matrix of the affine path equations in variables $u,v,1$. A row for $u\to v$ is $(3^{s_i},-2^{d_i},C_i)$, for $v\to u$ its first two entries are swapped, and at a loop both coefficients go in the same column. Here $C_i$ is the standard carry. Modulo $m$ the matrix annihilates $(u,v,1)^{\mathsf T}$, so every maximal minor is divisible by $m$.

Every maximal minor is odd. Modulo two the first two entries in each row are the indicator of the source vertex, and the third is the outgoing bit. Thus the four rows modulo two consist precisely of $(1,0,0),(1,0,1),(0,1,0),(0,1,1)$ in some order, with any three independent. Divide the alternating signed minors by $m$ to obtain a left nullvector $k_i$ of odd nonzero integers. Since the three entries of each row have magnitudes at most $2^{w_i}$, writing $h_i=\log_2|k_i|$ gives
$$
 0\le h_i\le W-w_i-L+\log_2 6,\qquad
 \sum_i h_i\le3W-4L+4\log_2 6 .
$$
For all sufficiently large $n$, these imply
$$
 w_i<0.370n,\qquad
 w_i\ge 3L-2W-3\log_2 6>0.26n,\qquad
 d_i\ge w_i/\tau>0.16n,\qquad
 \sum_i h_i<0.11n .
$$
The strict margins use $2-\log_3 2<1.37$.

## Why cancellation must occur in pairs

The first two columns each give a four-term zero sum, with two terms of the form $3^{s_i}k_i$ and two of the form $-2^{d_i}k_i$. A loop at that column contributes both kinds with the same index. Use [J.-H. Evertse, *On sums of S-units and linear recurrences*, Corollary 1, p. 227](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf#page=4). For fixed $0\le d<1$ there are only finitely many primitive integer zero-sum tuples of length four without a nonempty proper zero subsum whose product of absolute parts away from $2,3$ is at most the maximum absolute coordinate to power $d$. The absolute part away from $2,3$ of a nonzero integer is its magnitude with all factors of two and three removed.

Divide the four terms by their common positive gcd $g$. It is odd, so for every term $-2^{d_i} k_i$ we have $g\mid k_i$. The maximum normalized magnitude $H$ is therefore at least $2^{0.16n}$ and at most $2^{2n}$. In a column without a loop the product of absolute parts away from $2,3$ is at most $\prod_i|k_i|<2^{0.11n}$. In a column with a loop $i$, the repeated coefficient costs at most one extra factor $|k_i|/g$ beyond $\prod_j|k_j|$. Indeed the two normalized loop terms have their parts away from $2,3$ bounded by $|k_i|/g$ each, and normalization can only reduce the parts of the other terms. As $2^{d_i}|k_i|/g\le H$, the product in either case is at most $H2^{-0.05n}\le H^{0.98}$.

It follows that both columns eventually have proper zero subsums, since $H$ grows without bound. No term vanishes, so the four terms cancel in pairs. The odd terms must cancel with each other, and the even terms with each other.

## Excluding the two arrangements

**Parallel paths.** Let $P,Q$ go from $u$ to $v$ and $R,S$ the other way. Cancellation of the two powers-of-two terms of the $v$ column gives $d_P=d_Q$ and $k_P=-k_Q$, since the coefficients are odd. The $u$ column then gives $s_P=s_Q$. Thus $m$ divides $C_P-C_Q$, an odd difference since the first labels differ, yet its magnitude is below $2^{0.370n}$. This is impossible.

**Loops with connecting paths.** Write $A$ for the loop at $u$, $B$ for the loop at $v$, $P:u\to v$, $Q:v\to u$. Pair cancellation at $u$ gives
$$
 d_A=d_Q,\quad k_A=-k_Q,\quad 3^{s_A}k_A=-3^{s_P}k_P.
$$
At $v$ it gives $d_B=d_P$, $k_B=-k_P$ and $3^{s_B}k_B=-3^{s_Q}k_Q$. Multiplication shows $s_A+s_B=s_P+s_Q=s/2$. Relabel the two vertices if necessary to put $a=d_A=d_Q\le n/4$, $b=d_B=d_P=n/2-a$.

Now $w_A+w_B=w_P+w_Q=W/2$, so $w_i\ge L-W/2-\log_2 6>0.314n$ eventually. Hence $s_A,s_Q>(0.314-0.25)n/0.585>0.109n$. Put $M=\max(b,\tau s_B)$. Since $\tau s\le n$, $\tau s_A>0.172n$, and $a\le n/4$, we have
$$
 M+a\le\max(n/2,n/2-\tau s_A+a)<0.578n .
$$
Expanding the minor omitting row $A$ along the $B$ row, its magnitude is at most
$$
 2^{w_B+n/2}+2^{M+a+w_P}+2^{M+\tau s_P+w_Q}.
$$
In the first term use $|3^{s_P+s_Q}-2^{a+b}|\le2^{n/2}$. The last exponent equals $M+\tau s/2+a-s_Q<0.969n$, and the other two are smaller than $0.969n$ as well. Again this contradicts a nonzero multiple of $m$.

This proves the claim. For a single branching residue the two forced first-return paths cannot both occur twice by the common-base loop bound. Consequently every such large tensor determines the cycle of labels up to rotation, and its ordinary tensor rank lies between $V$ and $V+1$ where $V$ is the number of visited residues. No contradiction with a general positive cycle or a nonrepeating path has been derived.

## Exact tensor rank with one or zero branches

Over either the real or complex numbers the following is a finite consequence for every closed labelled walk with $b\le1$. Write $V$ for the number of active residues. With no branch, or with a single branch whose two labels go to the same output, the tensor has rank $V$. In every other case with one branch it has rank $V+1$.

Indeed the two state flattenings have rank $V$ by the permutation supports. In the first cases, group together the two entries of any shared input-output pair into a single parity vector. This gives the matching upper bound. Otherwise the table has $V+1$ occupied cells. Rank $V$ would give bases at both state factors, so the pencil on the active coordinates would be equivalent to a diagonal matrix of nonzero linear forms. Its determinant would not vanish identically and every projective root would have multiplicity equal to the corank of the corresponding slice.

To refute that possibility consider the bipartite support. There is one input and one output of degree two and all other vertices have degree one. If these exceptional vertices do not meet, the two rectangular star components force every contraction to be singular. If they meet, the component is a path of three edges. The two arms have the same label, since each label is a partial permutation. Its block is triangular after reordering with nonzero multiples of one variable on the diagonal and of the other on the off-diagonal. Setting the arm variable to zero gives root multiplicity two and corank one. Every remaining component is a single edge and contributes equally to both counts. Hence rank $V$ is impossible.

## Checks

[transition_minors.py](../experiments/transition_minors.py) checks both four-path arrangements using 2,171 parallel and 5,142 loop examples. It verifies the odd minors, divisibility and signed nullvector identities exactly. Among the single-branch cases there were 4,018 with disjoint stars, 4,432 with a shared edge and 236 with a shared output for the two labels. The finite check uses lengths 4 through 10 and eight indicated moduli. It does not verify the asymptotic argument, which is subject to independent mathematical review.

