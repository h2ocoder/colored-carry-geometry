# An obstruction from the full closing denominator

[Exact integer checks](../experiments/clock_resultants.py) · [Reversal and fixed prime tests](Dual-sum.md)

A determinant built from where a word exceeds its lowest possible centered heights must absorb **every prime power the forward carry cancels**. A prime with too small a valuation in that determinant is an obstruction chosen from the particular word and closing denominator. A size estimate can certify a missing factor without factoring either integer.

The method applies to a unique minimum and less than two levels of centered height as specified below. For bands shrinking sufficiently quickly, essentially all bits of the closing denominator survive reduction. For a wider band the estimate may be vacuous. These are paper arguments with exact finite checks. No general cycle exclusion, Lean verification or priority claim is intended.

## 1. Statement

Use a shortened Collatz word $w$ of length $k$ with $s>0$ ones, $S_i$ ones strictly before bit $i$, and
$$
D=2^k-3^s>0,\qquad B=\sum_{i:w_i=1}2^i3^{s-1-S_i},\qquad G=\gcd(D,B),\qquad Q=D/G.
$$
The rational closing point is $B/D$ with reduced denominator $Q$. Since $D$ is coprime to six, cyclic rotations preserve $Q$ by $2B'=3^{w_0}B+Dw_0$. An integer return requires $Q=1$.

Set $g=\gcd(k,s)$, $K=k/g$, $S=s/g$. Choose the origin so that, for $0\le i<k$,
$$
h_i=K S_i-S i,\qquad h_0=0,\qquad 0<h_i<2K\quad (0<i<k).
$$
The strict lower bound holds automatically when $3^{S_i}/2^i>1$ on every proper nonempty prefix, since $S/K<\log_3 2$. Put $L=\max(0,1+\max_i h_i-K)$. We prove that for **any** integers $a,b\ge1$ with $d=|bK-aS|>0$,
$$
\boxed{\quad G^2\ \le\ \big[(4^a+9^b)^L N^d\big]^g,\qquad N\le g(L+1).\quad} \tag{1}
$$
Here $N$ is the number of nonzero coefficients of an explicit integer polynomial with coefficients $0,\pm1$. A small $d$ helps when $N$ is large, and small $a,b$ help when $L$ is large. An integer obstruction stronger than the size bound precedes (1).

## 2. Encode heights and retain the multiplicities

Choose $u,v\in\mathbb Z$ with $Su+Kv=1$. Work modulo $D$, where negative powers of 2 and 3 are defined. When $D=1$ the bound is immediate, so assume $D>1$. Write
$$
t=2^{-u}3^{-v},\qquad \omega=2^K3^{-S}.
$$
Then $\omega^g=1$, $t^K=3^{-1}\omega^{-u}$ and $t^S=2^{-1}\omega^v$.

Write $h_i=j+K\ell$ with $0\le j<K$ and $\ell\in\{0,1\}$. Give this position the second index $q=(i+uj)/K\bmod g$, taken in $[0,g)$. This is integral since $j\equiv-Si\bmod K$, and $q\equiv uS_i+vi-u\ell\bmod g$. Each $(j,q)$ occurs once, because it recovers $i\equiv Kq-uj\bmod k$. At that position,
$$
X_i=2^i3^{-S_i}=t^j\omega^q3^{-\ell}\pmod D.
$$
Mark a pair $(j,q)$ when $\ell=1$. Define
$$
F(X,Z)=\sum_{q=0}^{g-1}Z^q-(1-X)\sum_{\text{marked }(j,q)}X^jZ^q .
$$
The constant coefficient in $X$ equals 1 as a polynomial in $Z$. Indeed, for $j=0$ all positions other than $i=0$ have height $K$ by the unique minimum, so precisely the pairs $(0,q)$ with $q\ne0$ are marked. Each column is a first difference of zeros and ones, including the endpoints. This gives the coefficient bound and $\deg_X F=L$.

To see the connection with the full carry, note $X_k=X_0\bmod D$ and $X_{i+1}=2X_i-(4/3)w_i X_i$. Summing gives $\sum_i X_i=4B/3^s\bmod D$. On the other hand,
$$
(1-t)\sum_i X_i
=(1-t^K)\sum_q\omega^q-\frac23(1-t)\sum_{\text{marked }(j,q)}t^j\omega^q
=\frac23 F(t,\omega)\pmod D,
$$
since multiplication by $\omega^{-u}$ permutes the $g$ terms of the geometric sum. Thus **$G\mid F(t,\omega)$**. No cancellation of $1-t$ is needed.

## 3. An integer that must contain all cancelled prime powers

Let $\delta=bK-aS$ and $r=-ub-va$. Start with $A=2^a,C=3^b$. If $\delta<0$, exchange $A,C$ and negate $r$. Then $t^d=(A/C)\omega^r$. Put
$$
P(X,Z)=C X^d-A Z^{r\bmod g}.
$$
Use the free integer module on the $g(L+d)$ monomials $X^j Z^q$, $0\le j<L+d$, $0\le q<g$, with $Z^g=1$. Build the square matrix whose rows are the coefficient vectors of

* $X^j Z^q F$ for $0\le j<d$ and all $q$,
* $X^j Z^q P$ for $0\le j<L$ and all $q$.

Let $R_{a,b}$ be the absolute determinant. Evaluating every monomial at $(t,\omega)$ gives a column containing 1 that the matrix sends to zero modulo $G$. Multiplying by the adjugate proves $G\mid R_{a,b}$. In particular
$$
\boxed{\quad \frac{D}{\gcd(D,R_{a,b})}\ \mid\ Q.\quad}
$$
One may take the gcd of several determinants in the same test. Each prime dividing the boxed left side must survive in the reduced denominator.

**Nonvanishing.** Over $\mathbb C$, evaluation at the $g$ distinct roots $\zeta^g=1$ is an invertible change of basis in the $Z$ coordinate. Apply the same change on the row and column sides, viewing the row map as $(U,V)\mapsto UF+VP$ with $X$ degrees below $d,L$ respectively. Up to sign the determinant is the product of the ordinary Sylvester determinants for $F(X,\zeta)$ and $P(X,\zeta)$ with the indicated degree bounds. Even if specialization lowers the degree of $F$, the map is injective when the polynomials are coprime, since $P$ has exact degree $d$ and would have to divide $U$.

A common root $x$ cannot be zero. Its reciprocal would satisfy the monic polynomial $Y^L F(1/Y,\zeta)$ over $\mathbb Z[\zeta]$ by the constant coefficient 1, so $x^{-1}$ would be an algebraic integer. Equivalently, multiply those monic polynomials over all $g$th roots of unity to obtain a monic polynomial in $\mathbb Z[Y]$ by symmetry. But $x^{-dg}=(C/A)^g$ is a nonintegral rational number, since $A,C$ are coprime and both exceed one. This is impossible for an algebraic integer by the rational root theorem. The determinant is therefore nonzero.

**Size.** Directly in the original integer matrix, each of the $gd$ shifted rows of $F$ has Euclidean norm $\sqrt N$, and each of the $gL$ shifted rows of $P$ has norm $\sqrt{C^2+A^2}$. Hadamard's inequality gives (1) from $G\le R_{a,b}$.

## 4. A small example that selects a prime

For 1101101100 we have $k=10$, $s=6$, $g=2$, $D=295=5\cdot59$. Take $u=2,v=-1$. The heights are $0,2,4,1,3,5,2,4,6,3$. The marked pairs are $(0,1),(1,0)$, so
$$
F(X,Z)=1+(Z-1)X+X^2.
$$
Choosing $(a,b)=(2,1)$ gives $P=4X-3$. The two Sylvester determinants at $Z=1,-1$ have absolute values $25$ and $1$, respectively, obtained by multiplying $F(3/4,Z)$ by 16. Therefore $59\mid Q$. Directly $B=1085$ and $Q=59$. This example uses a noncoprime count pair and illustrates the exact obstruction independent of the size relaxation.

## 5. A uniform consequence for shrinking bands

Along any family satisfying §1 with $S/K\to\log_3 2$, $\log_2D=k-o(k)$ and $L\log(2k)=o(K)$, one has
$$
\log_2G=o(k),\qquad \log_2Q=k-o(k).
$$
For $L=0$ the unique minimum forces $g=1$, $F=1$ and $G=1$. Otherwise take $J=\lfloor\sqrt{K\log_2(2k)/L}\rfloor$. Then $J\to\infty$ and $J=o(K)$. Pigeonholing $0,S/K,\ldots,JS/K$ modulo one gives $1\le a\le J$ and an integer $b$ with $0<|bK-aS|\le K/J$. There is no exact equality since $\gcd(K,S)=1$ and $a<K$. Eventually $1\le b\le J$ since $S/K$ stays inside $(0,1)$ away from both endpoints. The logarithm in (1), divided by $k$, is $O(JL/K+\log(2k)/J)=o(1)$. This statement bounds the entire cancelled part regardless of which primes divide $D$.

## 6. Large clocks with explicit denominator bounds

Require the proper nonempty prefix multipliers to lie in $(1,3^{1+1/c}]$. The checker gives the following bounds for **every** such word with the listed counts. The final column is a lower bound on the number of distinct words covered.

| $k$ | $s$ | $g$ | $c$ | $(a,b)$ | $\log_2 Q/k$ exceeds | Word count at least |
|---:|---:|---:|---:|---:|---:|---:|
| 114208327604 | 72057431991 | 1 | 100 | (19,12) | 0.61 | $2^{1142083276}$ |
| 435953589234 | 275056090624 | 2 | 100 | (19,12) | 0.60 | $2^{4359535892}$ |
| 58747876685935641174643852319853461199 | 37065783360303743706198517700062797662 | 1 | 1000 | (84,53) | 0.80 | $2^{58747876685935641174643852319853461}$ |

Here $\lambda=k\ln2-s\ln3$ satisfies $2^{-150}<\lambda<(\ln3)/K$ by rational logarithm bounds. Thus $D=2^k(1-e^{-\lambda})>2^{k-151}$, using $1-e^{-\lambda}\ge\lambda/(1+\lambda)$ and $\lambda<1$. Also
$$
\frac{3^{S_i}}{2^i}=3^{h_i/K}e^{-\lambda i/k}.
$$
Consequently $h_i<K(1+1/c)+1$ for $0<i<k$. With $M=\lfloor K/c\rfloor$, the choice $L\le M+2$ is sufficient and below $K$. In (1) the checker uses $N\le g(M+3)$ and rounds $\log_2 x$ up by using the bit length of $x^{1000}$ divided by 1000.

To count an explicit subfamily, start with prefix counts $\lceil i S/K\rceil$, so the base heights are the residues $j\in[0,K)$, each repeated $g$ times. At every interior height $0\le j\le M$ the adjacent pair straddling that position is 01. Indeed $M<\min(S,K-S)$, so the previous height is $j+S$ and the next is $j+K-S$. Change 01 to 10 at all $g-1$ interior occurrences of $j=0$ and independently at any of the $gM$ occurrences with $1\le j\le M$. The pairs are disjoint, and each change raises only that height by $K$. The proper heights are now between 1 and $K+M$. The displayed multiplier formula and the upper bound for $\lambda$ prove the claimed prefix conditions. These $2^{gM}$ choices even represent distinct circular classes, as each has a unique minimum of the centered height.

The [checker](../experiments/clock_resultants.py) also tests all 3,448 rooted words through length 16 satisfying §1, using 6,768 fraction-free integer determinants. The large cases use inequalities, without constructing the words or the determinants. The denominator bounds exclude these restricted families from integer closure. They do not improve the existing [minimum-to-maximum spread requirements](Cycle-spread.md) for general integer cycles.
