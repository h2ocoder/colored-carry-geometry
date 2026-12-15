# What survives pooling all lifts of a parity word

Fix a binary word $w$ of length $n$, with $B=s>0$ ones, $A=n-s>0$ zeros and $D=2^n-3^s>1$. Let $m>1$ divide $D$. Then $m$ is coprime to six. The central case is $m=D$. Use the shortened Collatz branches $F_a(r)=(3^a r+a)/2$ modulo $m$. A lift in this note means the **labelled modular walk starting at a chosen residue**, with the bits imposed by the word. Residues alone do not encode parity.

Three facts hold for one fixed word. Its pooled tensor has an exact complex rank and an explicit squared-norm capacity. Almost every individual transition table takes the same form when the modulus is large. Both conclusions hold for words that fail the closure test. A primitive rational example also passes a one-branch test at a large proper divisor of $D$.

## 1. The exact closure test and a nearby failure

Write $r_i(x)$ for the state at time $i$ from $x$, and $C_w$ for the carry obtained by starting at zero and updating $C\gets 3^{w_i}C+w_i2^i$. Since $2^n r_n(x)=3^s x+C_w$ modulo $m$, the return map is
$$
 r_n(x)=x+2^{-n}C_w\pmod m .
$$
Every initial residue closes if $m\mid C_w$, and none closes otherwise. At $m=D$, closure is equivalent to an integer cycle with this word, possibly a repetition. Indeed $x=C_w/D$ solves the integer end equation. Reduction modulo two selects the first branch, and removing that step gives the suffix equation with the same terminal value. Continue through the word. Conversely, any integer cycle obeys the end equation.

Replacing adjacent bits 10 by 01 at positions $i,i+1$ adds $2^i3^h$ to the carry, where $h$ counts later ones. This is a unit modulo $m$. The swap changes a closing word into a return translation of order $m$. It preserves both counts $A,B$.

### A joint rank test when labels are kept

There is an exact gap if the initial seed and the common identity of the state coordinates are retained. Put $P_a(r,y)=1_{y=F_a(r)}$, let $U_i(x,r)=1_{r=r_i(x)}$ and set $S_a=\sum_{i:w_i=a}U_i$. The columns of $S_a$ give the input counts for bit $a$ across all seeds. The matrix of input counts minus output counts telescopes,
$$
 \Delta=\sum_a S_a(I-P_a)=\sum_{i=0}^{n-1}(U_i-U_{i+1})=I-U_n.
$$
Write $g=\gcd(m,C_w)$ and $q=m/g$. The return translation has $g$ cycles of length $q$. Diagonalizing each cycle gives singular values $|1-\exp(2\pi i j/q)|$ for $0\le j<q$, each list repeated $g$ times. Thus $\operatorname{rank}\Delta=m-g$. The normalized rank is zero or at least $4/5$, since every nontrivial divisor $q$ of $m$ is at least five. At $m=D$ the order $q$ is exactly the reduced denominator of $C_w/D$. A swap from closure gives rank $m-1$. This sharp gap restates the carry congruence. It supplies no independent lower bound on the rank for a candidate cycle.

## 2. Exact geometry after pooling

Let $P_a$ have a 1 in row $r$, column $F_a(r)$ and zeros elsewhere. Let $T(x)$ count the transitions of the walk from $x$ by bit, input and output. Every prefix map is a permutation. Summing over all seeds therefore gives exactly
$$
 T_{\rm pool}=\sum_xT(x)=A e_0\otimes P_0+B e_1\otimes P_1 .
$$
This formula forgets the order of the word, including the outcome of the swap above. A related loss occurs if we record every position in a separate factor. Applying each inverse prefix permutation locally turns $\sum_x\bigotimes_{i=0}^n e_{r_i(x)}$ into $\sum_x e_x^{\otimes(n+1)}$. This relabelling drops the identification of the first and last coordinates. With their original identification, the trace of the return permutation is exactly $m$ or 0.

Relabel outputs by $y\mapsto 2y$. The pooled pencil now has an identity slice and a permutation slice, multiplied by $A,B$. The permutation $F:r\mapsto3r+1$ is conjugate via $r\mapsto2r+1$ to multiplication by 3. For its cycles $O$ put $\ell_O=|O|$. The determinant, up to sign, is
$$
 \prod_O\big((Au)^{\ell_O}-(-Bv)^{\ell_O}\big).
$$
Unitary diagonalization of the permutation gives a sum of $m$ simple tensors. The invertible first slice forces **complex tensor rank exactly $m$**.

### Squared-norm capacity

Define $K(T)=\inf_g\|gT\|_F^2$ for $g\in SL_2(\mathbb C)\times SL_m(\mathbb C)\times SL_m(\mathbb C)$. For the unnormalized count tensor,
$$
 \boxed{\displaystyle
 \frac{K(T_{\rm pool})}{2mAB}
   =\min_{0\le r<1}\frac{\big(\prod_O(1-r^{\ell_O})\big)^{2/m}}{1-r^2}.}
$$
The unique minimizing $r$ lies in $(1/(m-1),2/m)$. Uniformly in these moduli the ratio equals $1-m^{-2}+O(m^{-3})$.

To prove the formula, determinant-one bit scaling replaces $A,B$ by $\sqrt{AB},\sqrt{AB}$. Remove this common factor. After diagonalizing the permutation, the tensor has terms $(1,\lambda_j)\otimes e_j\otimes e_j$, where the $\lambda_j$ range over the roots of unity of each cycle with multiplicities. Unitary changes of basis preserve capacity, since they conjugate the special linear groups to themselves.

For a fixed bit map $g$, let $h_j=\|g(1,\lambda_j)^{\mathsf T}\|$. The infimum over the two remaining factors is $m(\prod h_j^2)^{1/m}$. Indeed a determinant-one diagonal map equalizes the $m$ lengths to their geometric mean. The two state flattenings of the resulting tensor have Gram matrices proportional to the identity. Further state maps cannot reduce its norm. In their singular value decompositions the initial unitaries preserve those uniform marginals. The weighted geometric mean of the squared diagonal multipliers is 1, with weights given by normalized squared entries. The arithmetic mean is at least 1.

Write $g^*g=\left(\begin{smallmatrix}a&b\\\bar b&d\end{smallmatrix}\right)$. Each $h_j^2=a+d+2\operatorname{Re}(b\lambda_j)$. At fixed $b$ all lengths are minimized simultaneously by $a=d=\sqrt{1+|b|^2}$. Parameterize $b=-2z/(1-|z|^2)$ with $|z|<1$. Then $h_j^2=2|1-z\lambda_j|^2/(1-|z|^2)$. A cycle contributes the factor $|1-z^{\ell_O}|^2$ in the numerator product. Taking $z=r=|z|$ minimizes every such factor. This proves the formula.

With $r=\tanh t$, each log length squared differs from $\log(\cosh(2t)-\operatorname{Re}(\lambda_j)\sinh(2t))$ by a constant. Its second derivative is $4(1-(\operatorname{Re}\lambda_j)^2)$ divided by the square of the log argument. There is exactly one fixed point of $F$, and no two-cycle because $8x=0$ modulo odd $m$ forces $x=0$. Some eigenvalue is therefore nonreal and the log objective is strictly convex in $t$. Its derivative in $r$ has the sign of
$$
 H(r)=\frac{mr}{1-r^2}-\frac1{1-r}
       -\sum_{\ell_O\ge3}\frac{\ell_O r^{\ell_O-1}}{1-r^{\ell_O}} .
$$
At $1/(m-1)$ the first two terms cancel. At $r=2/m$ their difference is $1/(1+r)$, greater than the final sum, which is at most $(m-1)r^2/(1-r^3)$ because $m^2>4m+4$ for $m\ge5$. This proves uniqueness and the interval. The same estimate at the zero gives $r=m^{-1}+O(m^{-2})$. The logarithm of the ratio is $-2r/m+r^2+O(r^2/m+r^3)$ by the cycle length bound, giving the stated expansion.

## 3. Most individual tensors also agree up to relabelling

Put $Q=2^{n-s}3^s$. Call a seed exceptional if its $n$ inputs or its $n$ outputs include a repeated residue. Comparing the initial and final residue with each other is deliberately excluded. For every pair $0\le i<j\le n$ other than $(0,n)$, write $P$ for the intervening block, $d=j-i$, $k$ for its one-count and $g=\gcd(m,2^d-3^k)$. The number of seeds with $r_i(x)=r_j(x)$ is **exactly** $g$ if $g\mid C_P$ and zero otherwise. This follows from the congruence $(2^d-3^k)r_i=C_P$ and bijectivity of the prefix map.

Because $m\mid D$ and 2 and 3 are units, $g$ also divides $2^{n-d}-3^{s-k}$. The two nonempty lengths give nonzero differences, so
$$
 g<\min(2^{d-k}3^k,2^{n-d-s+k}3^{s-k})\le\sqrt Q .
$$
There are $\binom{n+1}2-1$ pairs in the union. If the walk closes, $r_n=r_0$ and $\binom n2$ pairs suffice. In particular the exceptional proportion is bounded by $(\binom{n+1}2-1)\sqrt Q/m$ without assuming closure. For $\log_2m\ge n-o(n)$ this is at most $2^{-(\log_3 2)n/2+o(n)}$ since $s/n<\log_3 2$.

At every other seed the inputs are distinct and the outputs are distinct. Independent permutations on the two residue factors put the transition table in the form
$$
 e_0\otimes\sum_{j=1}^{A} e_j\otimes e_j+
 e_1\otimes\sum_{j=A+1}^{n} e_j\otimes e_j .
$$
The complex rank is exactly $n$ by a state flattening. This equivalence need not respect the common identity of input and output labels or use the same permutations across lifts. For a closing word and its adjacent swap, coupling by the same initial seed gives this identical normal form in both walks outside the union of the two exceptional sets.

## 4. Checks and scope

At $m=D=781$, compare $(10)^5$ with $01(10)^4$. Each has five ones. The first is a repetition of the known integer cycle. Their pooled tensors are literally equal. The cycle lengths of $F$ are one 1, two 5s and twenty-two 35s. Exact rational bracketing gives $0.999998358449<K/(2mAB)<0.999998358450$ for both.

| Word | Carry | Return shift | Closing seeds | Exceptional seeds | Seeds with any branching |
|---|---:|---:|---:|---:|---:|
| 1010101010 | 781 | 0 | 781 | 26 | 25 |
| 0110101010 | 862 | 521 | 0 | 28 | 23 |

A separate control shows why replacing $D$ by a large divisor requires care. For $w=(100)^k$, $D=8^k-3^k$ and $C_w=D/5$. Every seed closes modulo $m=D/5$ for $k\ge2$ and $\log_2m=3k-O(1)$. No seed closes modulo $D$. The word repeats a shorter word.

For a **primitive** finite example use
`10001011001011010110111010001100000000`. It has $n=38$, $s=16$, $D=274834860223$ and $C_w=3569283899=D/77$. Its rational starting state $1/77$ follows the word, which can be checked on integer numerators by $v\gets(3^a v+77a)/2$, taking $a=v\bmod2$. The first 38 numerators are distinct and the next is 1. At $m=D/77$ every seed closes and $Q^2\le m^3$. Exactly 323 seeds are exceptional, **each with one branching residue**. At $m=D$ no seed closes. There are 376 exceptional seeds, of which 347 have one branching residue and 29 have none. Thus the one-branch bound holds even at the full modulus in this nonclosing example.

The accompanying [pooled_lifts.py](../experiments/pooled_lifts.py) checks these numbers. For the large moduli it solves each collision congruence, transports all its solutions back by the inverse prefix and takes their union. Only these seeds require individual branching counts. Every omitted seed has distinct inputs. The script also checks 7,232 adjacent swaps through length 11 and brackets the capacity ratio by exact rational comparisons.

These results limit pooled invariants, typical individual ranks and the condition of at most one branching residue. They leave open arguments using the exceptional sets jointly, common residue coordinates, the precise word order or the full return congruence. A closed rational walk at a proper divisor does not supply a nontrivial integer cycle.
