# Simultaneous signed tests at a phase mismatch

16 December 2026 · [Exact checker](../experiments/gaps_signed.py)
· [Earlier two-sided bound](Denominator-phase.md)

A single mismatch joins a ternary condition on the incoming
gap to a binary condition on the outgoing gap. Their common
unknown is a signed integer. At counts $(N,s)=(65,41)$ one
local pattern admits separate positive values 243 and 13,
but its least simultaneous positive value is 3645. This
excludes every integer completion within five levels
of the top. Sections 3–4 prove an asymptotic bound charging
the sum of the two lengths even for arbitrarily large
individual exponents. The [many-gap theorem](Gaps-many.md)
strengthens the asymptotic conclusion. The explicit signed
residues here remain useful for finite tests.

## 1. Compressing the two trajectories

Use a primitive positive rational return with $s$ odd steps,
$N$ halvings, $\alpha=\log_2 3<N/s<2$, reduced denominator $h$,
and odd integer numerators $y_j$ satisfying
$2^{a_j} y_{j+1}=3y_j+h$. Put
$$
 X=2^N,\quad Y=3^s,\quad D=X-Y,\quad
 H=\log_2(shX/D),\quad g=\gcd(N,s).
$$
In particular $h\mid D$ and $\gcd(h,6)=1$.
Write $A_j$ for the cumulative halvings, extended by
$A_{j+s}=A_j+N$. Use
$$
 e_j=A_j-\lfloor jN/s\rfloor,\quad
 f_j=e_j-\min e,\quad R=\max f.
$$
For $0<\ell<s$ with $\ell N\equiv g\bmod s$, put
$q=\lfloor\ell N/s\rfloor$, $d_j=A_{j+\ell}-A_j-q$.
For a signed integer $d$ put $d^+=\max(d,0)$,
$d^-=\max(-d,0)$. Define
$$
 m_j=A_j-d_j^-=\min(A_j,A_{j+\ell}-q),\qquad
 z_j=2^{d_j^+}y_{j+\ell}-2^{d_j^-}y_j,\qquad
 \epsilon_j=2^{d_j^+}-2^{d_j^-}.
$$
The $m_j$ increase strictly. Subtracting the two scaled
trajectory equations gives the exact identity
$$
             2^{m_{j+1}-m_j} z_{j+1}=3z_j+h\epsilon_j.             \tag{1}
$$
Here $z_j$ is odd precisely when $d_j\ne0$. Between such
mismatches $\epsilon_j=0$.

List the mismatches as $j_i$ in cyclic order, so
$j_{i+k}=j_i+s$ for their number $k\ge1$. At position $j=j_i$ let
$$
 L_i=j_i-j_{i-1},\quad T_i=m_{j_{i+1}}-m_{j_i},\qquad
 c_i=f_j-d_j^-=\min(f_j,f_{j+\ell}+w_j),
$$
where $w_j=\lfloor(j+\ell)N/s\rfloor-\lfloor jN/s\rfloor-q$
is zero or one. A run of zero discrepancies before $j_i$
gives $3^{L_i-1}\mid z_{j_i}$. Thus the numbers
$u_i=z_{j_i}/3^{L_i-1}$ are nonzero odd integers, and
composing (1) through the next gap gives
$$
          2^{T_i}u_{i+1}=3^{L_i}u_i+h\epsilon_{j_i}.              \tag{2}
$$

For the real bound write $K=3^\ell/2^q$. Then
$$
 -2^{R-c_i+H}(1-K)_+ < z_j <
       2^{R-c_i+H}(KX/Y-1) .                                     \tag{3}
$$
Indeed $z_j=2^{d_j^-} y_j(KP_j-1)$ with
$P_j=\prod_{a=0}^{\ell-1}(1+h/(3y_{j+a}))$ strictly
between 1 and $X/Y$ by taking the product over the whole cycle.
Also $KX/Y>1$ since $\ell N/s-q>0$ and $N/s>\alpha$.
Now use $y_j<2^{R-f_j+H}$ from
[the return sum](Denominator-phase.md#2-length-available-after-an-individual-mismatch).
For arbitrary drift the simpler bound
$$
                       |z_j|<2^{R-c_i+1+H}                        \tag{4}
$$
follows by bounding each of its two positive terms separately,
using $w_j\le1$.

## 2. A finite certificate that needs the sign

For $h=1$, the required simultaneous class is
$$
 z_{j_i}\equiv0\pmod{3^{L_i-1}},\qquad
 3z_{j_i}\equiv 2^{T_i}-\epsilon_{j_i}\pmod{2^{T_i+1}}.             \tag{5}
$$
The extra binary digit comes from the oddness of $u_{i+1}$.
An empty intersection with (3) rules out an integer cycle.

Take $s=41$, $N=65$, $\ell=12$, $q=19$. Then $K>1$ and
$91<(KX/Y-1)sX/D<92$. At any mismatch with
$d_j=1$, $L_i=6$, $T_i=3$, (5) gives
$$
 z_j\equiv0\pmod{243},\qquad z_j\equiv13\pmod{16}.
$$
The least positive joint value is $3645=15\cdot243$.
Consequently $R-f_j\ge6$ is necessary, regardless of the
remaining word, since $92\cdot2^5<3645$.

Here is a specific exponent word realizing the local pattern
as a rational return, with positions indexed from zero.

~~~
21121221211221221121221121222222112211222
~~~

It has $R=3$, 27 mismatches, and the displayed case occurs
at $j=38$ with $f_j=1$. At that position (3) requires
$0<z_j<364.47$ under the integer hypothesis. Separate positive
values 243 and 13 fit, and the simultaneous negative value
$-243$ would pass a test retaining only the absolute upper bound.
The signed simultaneous test fails. The checker verifies that
at **every** mismatch each of the two tests separately admits
an odd integer in its required interval, and that the
[earlier single-gap obstruction](Successor-cancellation.md#1-a-shift-determined-by-the-total-counts)
does not exclude this word. These comparisons concern only
the stated tests.

## 3. An asymptotic cost for two consecutive gaps

Here all logs are binary. A useful local consequence of (2)
for integers $h\ge1$ coprime to six is
$$
 \log |u_i|\ \ge\ T_i-2\log h-\eta M-O_\eta(1),\qquad
 M=\log\max(3^{L_i}|u_i|,h2^{|d_j|}),                            \tag{6}
$$
for every fixed $\eta>0$. The bound is ineffective.

**Proof.** Write $L=L_i$, $T=T_i$, $u=u_i$, $v=u_{i+1}$,
$d=|d_j|\ge1$ and $\epsilon_j=\sigma(2^d-1)$ with sign
$\sigma$. If (6) fails by an unbounded additive amount, pass
to a sequence with $M\to\infty$ and $T\to\infty$, a fixed
sign, and $d$ either fixed or tending to infinity.
Use the [p-adic Subspace Theorem](Successor-width.md#1-the-valuation-estimate)
on $(3^L u,h2^d,h)$ at infinity, 3 and 2. Take coordinate
forms except at 2 where the first coordinate is replaced by
the sum $3^L u+\sigma h2^d-\sigma h=2^T v$.
The product of all absolute values is at most $|u|h^2/2^T$.
Dividing out a common divisor to make the vector primitive
only decreases this product, since that divisor divides $h$
and is prime to six. The product is less than $2^{-\eta M}$.
Thus some fixed rational linear dependence recurs on a subsequence.

If $d$ is fixed, instead use $(3^L u,h)$ and replace the first
coordinate at 2 by $3^L u+h\epsilon_j$. The product is at
most $|u|h/2^T$. The resulting fixed ratio $3^Lu/h$ forces
$T$ bounded by taking the 2-adic order of the nonzero sum
divided by $h$.

When $d\to\infty$, a recurring dependence must take the form
$3^L u=h(a2^d+b)$ for fixed rationals $a,b$. If $b\ne\sigma$,
then $T=v_2((a+\sigma)2^d+b-\sigma)$ is eventually constant.
If $b=\sigma$, then $a\ne0$ by divisibility by three,
$a+\sigma\ne0$ by $v\ne0$, and $T=d+O(1)$. Furthermore
$v_3(a2^d+\sigma)=o(d)$. To see this, apply the same theorem
to $(2^d,1)$ with coordinate forms at infinity and 2,
and $a2^d+\sigma,1$ at 3. A violation would force a fixed
ratio infinitely often. Hence $L=o(d)$ and
$\log|u|=\log h+d-o(d)$, which excludes the purported failure.
This handles all exceptional subspaces.

## 4. Summing over the levels

For $h=1$ put $P=R+\log s$. By (4) and $|d_j|\le R+1$ we have
$M=O(P)$ uniformly, using $H=O(\log s)$ from the
[elementary log estimate](Drop-reset-height.md#1-a-sharper-elementary-height-estimate).
Equations (4) and (6) therefore imply
$$
 \alpha L_i + (N/s)L_{i+1}+c_{i+1}
       \le R+O(\log s)+o(P),                                     \tag{7}
$$
since $T_i=(N/s)L_{i+1}+c_{i+1}-c_i+O(1)$ by the floor
formula for $m_j$. The little-oh is uniform in the mismatch
and shift, as $s\to\infty$ along any putative integer cycles.

Average $k$ over all $g$ allowed shifts to obtain $\bar k$.
The [weighted phase count](Denominator-phase.md#1-a-weighted-count-of-the-levels-reached-by-mismatches)
gives $R\le\bar k$, and for nonnegative increasing $w$ the
average sum over mismatches of $w(f_{j+\ell})$ is at least
$\sum_{a=0}^R w(a)-w(R)$. The same bound holds for $w(f_j)$
by ordering the phase groups in reverse, starting at the last
group. Each newly seen source level cannot match any target in
the next group. At the wrap each target can match at most one
of the chosen distinct source levels.

For $0\le t\le R$ put $w(a)=\min(a,t)$. Then
$c_i\ge w(f_j)+w(f_{j+\ell})-t$. Using the integral of $w$
and taking $t=(R-\bar k/2)_+$ gives the averaged bound
$$
 \operatorname{avg}_\ell\sum_i c_i\ge
       2Rt-t^2-2t-\bar k t=t^2-2t.
$$
Sum (7) and average. As $\bar k R-(R-\bar k/2)_+^2$
is at most $3\bar k^2/4$ on $[0,\bar k]$, this yields
$$
 2\alpha s\le (3/4+o(1))\bar k^2+O(\bar k\log s),\qquad
 \bar k\ge (\sqrt{8\alpha/3}-o(1))\sqrt s .
$$

If the exponents are bounded by fixed $A$, (7) also holds
with $c_{i+1}$ replaced by $f_{j_{i+1}+\ell}$. Indeed if
$L_{i+1}>1$ then $|d_{j_{i+1}}|\le A-1$ by comparison
to the preceding zero discrepancy. If $L_{i+1}=1$ and
$L_i>1$ the same comparison over two steps gives $2(A-1)$.
If both lengths equal one the bound follows directly from
$f\le R$. Now $w(a)=a$ gives a penalty of at least
$R(R-1)/2$ on average. Maximizing
$\bar k R-R^2/2$ gives $\bar k\ge(2\sqrt\alpha-o(1))\sqrt s$.

These are necessary conditions only. The explicit residues
in §2 are effective even though the Subspace Theorem estimates
supply no numerical threshold. Run python3 experiments/gaps_signed.py
for the finite tests and a direct check of the compressed
recurrences on 95,651 mismatch pairs across all 9,339 primitive
words through 18 halvings in this count range, up to rotation.
