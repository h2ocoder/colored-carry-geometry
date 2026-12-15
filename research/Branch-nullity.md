# A necessary rank test on branch counts across all lifts

Use the notation in [Pooled lifts](Pooled-lifts.md). For a word $w$, $m>1$ dividing $D$, retain the two matrices $S_a(x,r)$ counting visits with label $a$ to residue $r$ from each starting seed $x$. Let $P_a$ be the branch permutations. Write $c_a(m)$ for the number of cycles of $P_a$, including fixed points, and set $c_a(1)=1$.

**Necessary test.** If the word closes, for either choice of distinct bits $a,b$,
$$
 \operatorname{nullity}_{\mathbb C}S_a\ge c_b(m)-1 .
$$
This applies to every cyclic rotation, since a rotation conjugates the return permutation by an invertible prefix map. The matrices use only the branch positions and prefix maps. To reject a word it suffices to find one rotation and one branch for which a matrix minor of size $m-c_b(m)+2$ is nonzero, for instance modulo a prime.

To prove this, telescoping gives $S_0(I-P_0)+S_1(I-P_1)=I-U_n$, where $U_n$ is the return permutation. Thus at closure $S_a$ kills
$$
 E_{a,b}=(I-P_a)\operatorname{Fix}(P_b).
$$
The fixed space of $P_b$ consists of functions constant on its cycles. The common fixed space of the two permutations consists of constants, since the two compositions of the branch maps differ by the translation $1/4$, a generator modulo $m$. Therefore $\dim E_{a,b}=c_b(m)-1$.

Each branch has a fixed point and at least one further cycle. Thus neither bit can occur just once at closure, since then $S_a$ is a permutation. If a bit occurs twice, its two prefix permutations $U_i,U_j$ must have $U_i^{-1}U_j$ with at least $c_b(m)-1$ even cycles. Indeed $I+U_i^{-1}U_j$ has nullity equal to that count by alternating signs around a cycle.

**Exact subspace test.** Writing $g=\gcd(m,C_w)$, the sharper identity is
$$
 \operatorname{rank}(S_a|_{E_{a,b}})=c_b(m)-c_b(g).
$$
On $\operatorname{Fix}(P_b)$ the product $S_a(I-P_a)$ equals $I-U_n$. Its kernel there consists of branch-invariant functions unchanged by translation by $2^{-n}C_w$, hence of branch-invariant functions modulo $g$. This proves the formula. The right side vanishes precisely at closure. For $g<m$, the preimage of the fixed point of $P_b$ modulo $g$ contains the fixed point modulo $m$ and at least one other cycle, and each other cycle downstairs lifts to at least one cycle. This equivalence by itself does not force nonclosure.

**Weakness of the dimension test.** At $m=D=37$ the word 000111 has carry 152 and fails closure. The two nullities are $(2,2)$ with required lower bounds $(1,1)$. The rotation 001110 has $S_0$ invertible. At a proper divisor, even checking all rotations can leave a false positive. For the primitive word 00011011, $D=175$, $m=25$, $C_w=680$. The required lower bounds are $(4,2)$. All eight rotations have first nullity 7, and their second nullities in order are $5,5,5,5,3,5,5,4$.

The script [resonant_tensor_note.py](../experiments/resonant_tensor_note.py) checks these examples by rational elimination. It also tests primitive necklaces at $m=D>1$ with both symbols and lengths 3 through 8. Taking the least rotation first, the dimension test rejects all 54 necklaces, 50 on the first rotation and 4 on the next. Nonzero minors modulo 1,000,003 certify the required complex lower bounds on rank. This is a small finite check. Matrix sizes can already be exponential in the word length, and the test is more expensive than the carry congruence.
