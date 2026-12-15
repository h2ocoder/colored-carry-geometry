# A lower bound on every state of a proposed Collatz cycle

Use the shortened map $T(x)=x/2$ at even inputs and $T(x)=(3x+1)/2$ at odd inputs. Suppose a positive cycle has $N$ inputs, including $S>0$ odd inputs. Put

$$
t=2/3,\qquad E=2^N/3^S-1.
$$

Choose **any** state $x$ on the cycle. Write $u_j$ and $v_j=j-u_j$ for the odd and even counts among the first $j$ inputs starting at $x$. The input at index $j$ is $T^j(x)$, with indices starting at zero.

## How each even input increases the carry

Let $h_i$ count the even inputs before odd input number $i$, with odd inputs numbered from one. Expanding the affine recurrence over the full period gives

$$
E x=\sum_{i=1}^{S}\frac{t^{i-1}}{3}\,2^{h_i}.
$$

In particular $E>0$. If all odds precede all evens, this sum is $1-t^S$. For a general order, expand $2^{h_i}=1+\sum_{a=0}^{h_i-1}2^a$ and interchange the sums. Each even input at index $j$ adds $2^{v_j}$ times the unshifted weights of all later odds. Thus

$$
E x=1-t^S+
\sum_{\substack{0\le j<N\\T^j(x)\ {\rm even}}}
 2^{v_j}(t^{u_j}-t^S). \tag{1}
$$

Every term is nonnegative. Dropping terms with $j\ge k$ and summing the corrections $2^{v_j}t^S$ for $j<k$ gives

$$
\sum_{\substack{0\le j<k\\T^j(x)\ {\rm even}}}
  \frac{2^j}{3^{u_j}}\le E x-1+2^{v_k}t^S. \tag{2}
$$

Once (2) fails, no continuation to the proposed cycle exists.

## Forced prefixes and a bound on the number of states

Fix $1\le A\le S$. Consider a state in the interval

$$
\frac{1-t^S}{E}\le x<
\frac{1+t^{A-1}-2t^S}{E}. \tag{3}
$$

If the first even input is at index $a<A$, it alone adds $t^a-t^S\ge t^{A-1}-t^S$ to (1), a contradiction. Hence the first $A$ inputs must be odd. Equivalently $x\equiv-1\pmod{2^A}$, since each odd step multiplies $x+1$ by $3/2$.

There is also a restriction on **every subsequent prefix**. Set $k=A+r\le S-4$, $u=u_k$, $v=v_k$. Ignoring shifts for the first $u$ odd inputs and using the factor $2^v$ for all later ones gives

$$
E x\ge 1-t^u+2^v(t^u-t^S)
=1+(1-2^{-v}-t^{S-u})\,2^k/3^u.
$$

For $v\ge2$ the coefficient exceeds $1/2$, so (3) implies $2^r/3^{u-A}<3$. For $v\le1$ the same ratio is at most $2$. Therefore

$$
u_{A+r}-A\ \ge\ \lfloor r\log_3 2\rfloor. \tag{4}
$$

For a stronger joint test, put $q_i=u_{A+i}-A$. Dividing (2) by $t^A$ and applying (3) yields

$$
C_r:=\sum_{\substack{0\le i<r\\ T^{A+i}(x)\ {\rm even}}}
\frac{2^i}{3^{q_i}}
<\frac32+(2^{v_{A+r}}-2)t^{S-A}.
$$

If $2\cdot 6^r t^{S-A}<1$ the extra term is less than $1/(2\cdot3^r)$. Since $C_r$ is an integer multiple of $3^{-r}$, this forces $C_r<3/2$.

Any two starting values with the same first $A+r$ parities differ by a multiple of $2^{A+r}$. Indeed their difference after those steps is their original difference multiplied by $3^{u_{A+r}}/2^{A+r}$. Consequently, in any interval of at most $2^{A+r}$ consecutive integers within (3), the number of distinct possible states is at most the number of suffixes passing the preceding tests.

## Exact finite example

Use the proposed counts

$$
N=58747876685935641174643852319853461199,\qquad
S=37065783360303743706198517700062797662.
$$

At $A=68$ the integers in (3) form the half-open interval $[B,H)$ with

$$
B=115559895576511924111805073135966251221,\qquad
H=115559895576695871143445961397827517575.
$$

Its width is less than $2^{88}$. Thus twenty additional parities suffice to distinguish the candidates. Among all $2^{20}$ suffixes, 126,743 satisfy (4) at each prefix and 26,856 satisfy $C_{20}<3/2$. For the second count start with $R=3$ and store $R=2\cdot3^{q_i}(3/2-C_i)$. At step $i$, an odd input triples $R$. An even input subtracts $2^{i+1}$. Keep only positive results.

A separate check applies (2) directly to every lift in the interval.

| Test | Count |
|---|---:|
| Integers in $[B,H)$ | 183,947,031,640,888,261,861,266,354 |
| Congruent to $-1$ modulo $2^{68}$ | 623,237 |
| Excluded as multiples of three | 207,745 |
| Excluded by (2) in at most 309 steps, including the first 68 | 415,492 |
| Remaining | 0 |

A cycle with odd inputs cannot contain a multiple of three. An odd step gives a nonzero residue modulo three, and every subsequent even step preserves nondivisibility by three.

The [verifier](../experiments/shift_floor.py) uses rational bounds $\ell<N\log2-S\log3<h$ from the positive series for $2\operatorname{atanh}(1/j)$ with $j=3,2$. Since $0<\ell<h<1$, the exponential series gives
$\ell+\ell^2/2<E<h+h^2/(2(1-h))$. The endpoints are certified by matching ceilings with $0<t^S<t^{2000}$. With $M=2^{250}$, the correction $M2^{v_k}t^S$ is less than one for $k\le350$. To check (2) the verifier rounds the right side upward and each left-side term downward. A negative remaining budget certifies a genuine violation.

**Conclusion.** Every state in any positive cycle with these counts would be at least $H$. The improvement over $B$ is about $1.59\times10^{-12}$ in relative terms. This excludes a narrow interval and leaves existence of a cycle with the proposed counts open.
