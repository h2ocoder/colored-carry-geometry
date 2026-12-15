# Adjacent Collatz windows with different complex tensor geometry

Use the shortened Collatz step $x'=(3^b x+b)/2$ with $b=x\bmod 2$. Record the number of transitions of each type $(b,r,y)$ where $r=x\bmod 5$ and $y=x'\bmod 5$. Write $A,B$ for the two slices in parity order, with inputs indexing rows. All ranks below are over $\mathbb C$. Define
$$
 D(s,t)=\det(sA+tB),\qquad
 K(T)=\inf_{g\in SL_2\times SL_5\times SL_5}\|gT\|_F^2 .
$$
This squared-norm capacity distinguishes membership in the null cone. Its numerical value depends on normalization. Zero versus positive is invariant under arbitrary invertible local maps, since each invertible matrix is a scalar times a determinant-one matrix. This is a finite calculation and gives no long-time bound.

## 1. Consecutive genuine windows

Starting at $2\,954\,041\,617$, the states at steps 16 and 32 are $295\,737\,722$ and $29\,607\,167$. Each of the two windows runs from residue 2 to residue 2. The parity totals are $(8,8)$, the input and output counts are both $(3,4,4,3,2)$, the three flattening ranks are $(2,5,5)$ and the squared Frobenius norm is 38 in each window.

| Window | Ordered bits | Even counts by input | Odd counts by input | $D(s,t)$ |
|---|---|---|---|---|
| First | 1010010010001111 | $(2,2,0,2,2)$ | $(1,2,4,1,0)$ | $-64s^4t$ |
| Second | 0100111010100101 | $(1,1,4,1,1)$ | $(2,3,0,2,1)$ | $-4s(s^4-12t^4)$ |

Each entry goes to the unique output $2y\equiv 3^b r+b\pmod 5$. Thus parity-specific input counts would determine the tensor entirely. Here it is the three separate one-index counts that agree. The **first** tensor has rank 6 and $K=0$. The **second** has rank 5 and $K\approx27.50679$.

Arbitrary finite concatenations of the two displayed bit words occur at some positive integer seed with the same window residues. At length $j$, adding $2^j$ to the seed preserves all earlier bits and changes the state at time $j$ by $3^h$, where $h$ earlier bits were odd. This proves by induction that any prescribed length-$n$ word selects one residue class modulo $2^n$. Impose starting residue 2 modulo 5 by CRT. Both words return that residue to itself, so the pieces concatenate. This argument allows the seed to depend on the word.

## 2. A control preserving more information

The nine steps from 58 visit $58,29,44,22,11,17,26,13,20,10$. Hold fixed their bits 010011010 and exchange the residues at times 6 and 8.

| Walk | Residue sequence | $D(s,t)$ |
|---|---|---|
| Genuine | $3,4,4,2,1,2,1,3,0,0$ | $-s^4(s+t)$ |
| Synthetic | $3,4,4,2,1,2,0,3,1,0$ | $s(s^4-t^4)$ |

The exchanged positions both have incoming and outgoing bits $(1,0)$. This preserves the full ordered parity word, endpoints and the input and output counts separately for each parity. Each sequence is a continuous walk through every residue. Both slices are partial permutations in each walk, with flattening ranks $(2,5,5)$ for the tensor and squared norm 9. The synthetic walk violates the affine rule, as any different walk with the same start and bits must. The genuine tensor has rank 6 and $K=0$. The synthetic tensor has rank 5 and $K\approx8.48830$.

## 3. Proof of the rank and capacity statements

The determinants follow by expanding the two slices. For each genuine tensor one can instead relabel output $y$ by $2y$ and use the even diagonal and the odd permutation $r\mapsto 3r+1$, with cycles $(0,1,4,3)$ and $(2)$. In the synthetic tensor, labelling the columns by the preimages under its even permutation gives the odd cycle $(1,4,3,2)$ with no odd entry at 0.

Each nonzero determinant implies that both residue flattenings have rank 5. The slices are linearly independent. With five distinct projective roots, taking an invertible linear combination as the first slice and reducing it to the identity gives a second matrix with simple spectrum. Diagonalization gives tensor rank 5. Conversely a rank-5 decomposition of any regular pencil must use bases on the two residue factors, making the pencil diagonal in these bases. Every root then has multiplicity equal to the corank of the slice there. Both multiple-root examples have multiplicity four at $s=0$ but $B$ has corank one. To see rank at most 6, add one rank-one entry. In the first 16-step window add 1 at $(1,4,4)$ to obtain determinant $-64s^4t+8t^5$. In the nine-step genuine walk add 2 at $(1,0,3)$ to obtain $-(s+t)(s^4-2t^4)$. Both corrected determinants have simple roots. Subtraction gives the claimed bound.

For each rank-6 example, use local diagonal maps with entries $\lambda^{w_i}$ in natural index order. The three weight vectors on each line have sum zero individually.

| Example | Bit | Input | Output |
|---|---|---|---|
| First 16 steps | $(3,-3)$ | $(3,-3,0,9,-9)$ | $(-4,4,8,2,-10)$ |
| Genuine nine steps | $(3,-3)$ | $(-9,9,0,-3,3)$ | $(8,4,-4,-10,2)$ |

The sum of the three corresponding weights is strictly positive at every occupied cell. Sending $\lambda$ to zero proves $K=0$.

For each rank-5 example, label columns by even preimages. Let $a_i$ be the even diagonal coefficient, $b_i$ the odd coefficient in column $F(i)$ of row $i$, where $F$ is a four-cycle on $S$ and the remaining row $u$ has only its even entry. Put
$$
 q^4=\frac{25}{9}\prod_{i\in S}\frac{a_i}{b_i},\quad q>0,
 \qquad K=\frac{(\sqrt5\,(40/3)^2\prod_i a_i)^{2/5}}{q}.
$$
The two cases have $(\prod a_i,q^4)=(4,25/108)$ and $(1,25/9)$ respectively.

To prove the formula, apply bit factors $(q^{-1/2},q^{1/2})$ and positive output factors $d_i$ satisfying
$$
 \frac{d_{F(i)}}{d_i}=\sqrt{5/3}\,\frac{a_i}{q b_i}\quad(i\in S),\qquad \prod_i d_i=1.
$$
The product of ratios around the cycle is 1. The odd to even amplitude ratio is now $\sqrt{5/3}$ on $S$. Choose positive row factors so the even amplitudes become $L\sqrt{3/40}$ on $S$ and $L/\sqrt5$ at $u$. Their product is one exactly when $L^5(3/40)^2/\sqrt5=q^{-5/2}\prod_i a_i$. The new norm squared is $L^2=K$.

After normalization the squared weights are $3/40,1/8$ on the even and odd entries of each row in $S$, and $1/5$ on the single remaining entry. No two occupied cells agree in two coordinates. Consequently each mode flattening times its conjugate transpose is the identity divided by its dimension. These identities persist after local unitary rotations. By singular value decomposition any additional local determinant-one maps act on such a rotated tensor by positive diagonal factors of product one in each mode, followed by unitaries. The weighted geometric mean of their squared cell multipliers is 1 by the uniform marginals. The arithmetic mean is at least 1, proving global minimality.

## 4. Why length 16 is sharp for the genuine comparison

Consider two closed walks modulo 5 satisfying the affine transition rule, visiting all residues, with equal input counts and parity totals. Write $a_i,b_i$ for even and odd counts. Balance at the five residues gives
$$
 a_1=a_3=a_4=h,\quad b_0=b_3=q,\quad a_1+b_1=a_2+b_2=w.
$$
Equality of the visit and parity totals means that if the tensors differ, after interchanging the walks the second increases $b_i$ by $d\ge1$ at each $i\ne2$ and decreases $b_2$ by $4d$. Indeed, fixing the visits makes $b_1,b_3,b_4$ change by the common amount $-\Delta h$, and $b_0=b_3$.

In the first walk $a_0\ge d$, $w\ge4d$, $q\ge1$ since it must leave 0, and $h\ge d+1$ since the second must leave 4. Hence
$$
 n=2w+2h+2q+a_0+b_4\ge 11d+4\ge15.
$$
Equality at 15 forces $w=4,h=2,q=a_0=1,b_4=0$. The first tensor then has an invertible even diagonal on the four-cycle with exactly one odd edge missing. In the second, the odd part is invertible there with exactly one even edge missing. Exchange the two bit labels in the second tensor. Each four-dimensional block now reduces to the identity and one length-four nilpotent Jordan block, since removing one edge of a weighted cycle leaves a path with nonzero weights. The remaining one-dimensional block in both is a pure odd term. The two tensors are therefore equivalent under invertible local maps. Section 1 attains the first possible length for inequivalence under these hypotheses.

The accompanying check is [transition_pencils.py](../experiments/transition_pencils.py). It uses only the Python standard library, expands determinants directly, computes exact rational flattening ranks and checks the weights and scaling data. Finite checks complement the arguments above.
