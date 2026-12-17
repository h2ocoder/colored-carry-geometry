# One symbol per exception and a backwards ternary decoder

16 December 2026 · [Exact checker](../experiments/decode_entropy.py)
· [Signed states](Gaps-dense.md) · [Many gaps](Gaps-many.md)

Let $x_i=y_i/h$ be the odd states of a primitive positive rational
return, $h$ its reduced denominator, $s$ its least odd period and
$N$ the halving sum. Write $a_i$ for the exponents, $A_i$ for
prefix sums with $A_{i+s}=A_i+N$, $m=\min x_i$, $M=\max x_i$,
$\alpha=\log_2 3$ and $\delta=N-\alpha s$. Assume $0<\delta\le1$.
For **any** $0<\ell<s$ and integer $P$ put
$$
 t=\ell N-Ps,\quad d_i=A_{i+\ell}-A_i-P,\quad b_i=a_{i+\ell},
 \qquad L_* = h(M/m)\left(1+\frac{|t|}{s\delta}\right).
$$
We take $1\le |t|\le s$. The first inverse shift has $t=1$.
No coprimality of counts is needed for the estimates themselves.

* **General counts.** Call a step bad if $|d_{i+1}|\ne1$ or $a_i$
  is even. If $L_*\le s^{1/50}$ then, for sufficiently large $s$,
  **more than one in a thousand** steps must be bad. For
  $L_*=s^{o(1)}$ the bound improves to $0.00174s$.
  The first conclusion strengthens the [earlier estimate](Gaps-dense.md)
  by a factor of 1000 with a smaller exceptional set.
* **One or three halvings.** If every $a_i\in\{1,3\}$, $t$ is
  odd and $L_*=s^{o(1)}$, then for sufficiently large $s$,
  $$
   \Pr(a_i\ne b_i)>0.1433,\qquad
   \Pr(|d_i|>|d_{i+1}|)>0.01755.                               \tag{1}
  $$
  Here and below $i$ is uniform on one period. These comparisons
  apply to all odd phase shifts of size $s^{o(1)}$ simultaneously
  when $h(M/m)(1+1/(s\delta))=s^{o(1)}$.
  In particular $|d_i|\ge3$ at more than $1.755\%$ of the positions.
  If in addition $\delta=o(1)$, more than $0.8775\%$ of the states
  are at least $(8-o(1))m$, since at these positions one of
  $x_i,x_{i+\ell}$ reaches that height by (2) below, and each state
  appears in just two pairs.

There is also a finite information inequality using any fixed number
of ternary digits that allows arbitrary mixed exponents (§3). These
are necessary conditions. They permit sufficiently frequent changes
and do not exclude general integer cycles.

## 1. Signed states and cost convention

Use binary logs. Write $d^\pm=\max(\pm d,0)$ and
$$
 z_i=2^{d_i^+}y_{i+\ell}-2^{d_i^-}y_i,\quad
 T_i=a_i+d_i^- -d_{i+1}^-,\quad
 \epsilon_i=2^{d_i^+}-2^{d_i^-}.
$$
Then $d_{i+1}=d_i+b_i-a_i$, $T_i\ge1$ by differencing
$\min(A_i,A_{i+\ell}-P)$, and $\sum_{i<s} T_i=N$.
Subtraction gives
$$
                 2^{T_i}z_{i+1}=3z_i+h\epsilon_i .
$$
The rotated numerator identity gives $\gcd(y_i h,6)=1$.
For $E=\delta+|t|/s$ the product of step ratios gives
$$
 \left|\log\frac{2^{d_i^+}y_{i+\ell}}{2^{d_i^-}y_i}\right|
   \le E,\qquad m\le s/(3\delta\ln 2),                           \tag{2}
$$
as in [the signed bound](Gaps-dense.md#1-the-denominator-survives-the-signed-difference-intact).
Indeed the signed logarithm is $t/s-\ell\delta/s$ plus a partial
sum of nonnegative corrections totaling $\delta$. Hence
$|d_i|\le E+\log(M/m)$ and $|z_i|\le hM(2^E-1)$ using whichever
end is unscaled.

Write $H$ for Shannon entropy in bits under the uniform random
starting index, $H_2$ for binary entropy. The return and counts
are fixed throughout each encoding. An encoding recovering the
index exactly has entropy $\log s$. By the chain rule and
conditioning, the cost of each symbol in this encoding is bounded
by its entropy given any information already decoded. These facts
also follow by expanding $H=-\sum p\log p$ and using
$H(p)\le-\sum p\log q$ for any reference distribution $q$
by concavity of the logarithm. Cyclically translated symbols
have identical distributions. In particular a positive integer
of mean $u$ has entropy at most $u H_2(1/u)\le\log(eu)$ by
comparison with the geometric distribution of that mean. Here
$e$ denotes Euler's number.

## 2. Forward decoding with a single exceptional symbol

For each step record one of three types of advice.

* Good. There is just one symbol.
* If $d_{i+1}=0$, record a zero flag, with the value $T_i$
  attached only when it has not been sent separately.
* Otherwise, at a bad step record the signed integer $b_i-a_i$.

Given $z_i,d_i$, first recover $T_i$ when it has not been sent.
It is given by the zero flag data, or else
$T_i=v_2(3z_i+h\epsilon_i)$ since $z_{i+1}$ is then odd.
Given $T_i,d_i$ and the advice, $d_{i+1}$ is now known.
At a good step $d_{i+1}^-$ is a bit of known parity because
$a_i$ is odd. This works for **any** incoming $d_i$.
Recover $a_i$ and propagate the signed equation. In particular
when the $T_i$ are supplied, the discrepancy and exponent
decoding requires no knowledge of $z_i$.

For the bad fraction $p$ and $\beta=N/s-1$, the entropy of the
advice is at most
$$
 C_q(p,\beta)=H_2(p)+p\log\!\left(qe(2\beta+p)/p\right),
$$
with value zero at $p=0$. Use $q=2$ when $T_i$ is sent separately
and $q=3$ otherwise. Indeed assign cost index $1+|b_i-a_i|$
to a signed integer, and 1 or $T_i$ respectively to a zero flag.
There are at most $q$ possible bad symbols per positive index.
In both cases the index is bounded by $\max(a_i,b_i)$, since at
a zero flag $T_i=\max(a_i,b_i)$. Its conditional mean on the
bad steps is at most $(2\beta+p)/p$ by subtracting one from both
exponents. Use the geometric entropy bound.

Let $n=\log s$, $L_*\le s^\lambda$ and take
$$
 L=\left\lceil((1+\lambda)n+6)/\alpha\right\rceil,\qquad
 J=\max\left(L,\left\lceil\log(hM+1)/\alpha\right\rceil\right).
$$
From a random start $i$ send $d_i$, the first $L$ positive $T$
values and the first $J$ advice symbols. Iterating the signed
equation gives $z_i$ modulo $2^S$, $S=\sum_{j=i}^{i+L-1} T_j$.
This residue uniquely recovers the signed integer. To verify that
fact write $B_i=2^{d_i^-}y_i$. By (2), $B_i\le2^E hM$.
Composition and telescoping give
$2^S B_{i+L}\ge3^L B_i$. Consequently
$$
 2^{-S}|z_i|\le 3^{-L}(2^E-1)2^E hM
     \le 3^{-L}8E hM < 1/2.
$$
The last steps use $E\le2$, $2^E-1\le2E$ and
$E hM\le s L_* /(3\ln2)$. Now decode all $J$ exponents.
For their sum $B$ the input $y_i$ is determined modulo $2^B$
by composition and $0<y_i/2^B\le hM/3^J<1$. Thus $y_i$ is
identified, giving the unique start by primitivity.

Writing $u=N/s$ and using $J\le (2+\lambda)n/\alpha+O(1)$,
which follows from $hM\le s^2 L_* /(3\ln2)$ when $|t|\ge1$,
we obtain
$$
 \alpha\le(1+\lambda)\big[\alpha H_2(1/\alpha)
            +C_2(p,\alpha-1)\big]+ C_3(p,\alpha-1)+o(1).        \tag{3}
$$
Here $H(d_i)=O(\log n)$, $H(T_i)\le uH_2(1/u)$ and
$u=\alpha+O(1/s)$. The conclusion also holds under
$L_*=s^{o(1)}$ by using $\lambda=o(1)$.
For $\lambda=1/50$, $p\le0.001$ makes the right side before
the error less than $1.58492$. For $\lambda=0$, $p\le0.00174$
gives less than $1.58479$. Both are below $\alpha$. The bounds
use monotonicity on these intervals and the exact rational
checks in the linked program.

## 3. Backwards from any number of trits

Put $V_i=(-1)^{d_i^-}z_i$ and $r_i=|d_i|$. For the pair
$C_i=(a_i,b_i)$ we have
$$
 (-2)^{T_i}V_{i+1}=(-1)^{a_i}(3V_i+h F(d_i)),\qquad
 F(d)=(-1)^{d^-}(2^{d^+}-2^{d^-}).                              \tag{4}
$$
This follows by substitution. Importantly $F(d)=2^{|d|}-1$
for odd $d$. For even $d$ it is zero modulo three.
Define, for an arbitrary chosen $q\ge1$,
$$
 A=H(C_i\mid d_{i+1}),\qquad
 B_q=H(C_i\mid d_{i+1},\ V_{i+1}/h\bmod 3^q).
$$
Let $Z=\max |V_i|$, $L=\lceil\log_3(2Z+1)\rceil$ and
$J=\max(L,\lceil\log_3(hM+1)\rceil)$. The following is a
finite inequality with no error term.
$$
           \log s\le H(d_i)+L A+(J-L) B_q.                     \tag{5}
$$
Start at $i$ and send $d_i$ followed by the preceding $J$ pairs
in reverse time. Each pair and its known output discrepancy yield
the preceding discrepancy, so the first $L$ pairs cost at most
$LA$. They also determine $V_i$ modulo $3^L$ by (4), since the
earlier state is multiplied by $3^L$ times a unit. This determines
$V_i$ exactly, hence all earlier $V$ values through these steps.
For all remaining pairs the output trits and discrepancy are
available, giving cost at most $(J-L)B_q$. Finally all $J$ pairs
determine $y_i$ modulo $3^J$ by the original forward equations.
The size bound determines $y_i$ itself.

For $L_*\le s^\lambda$, the same size estimates as in §2 give
$L\le(1+\lambda)n/\alpha+O(1)$ and
$J\le(2+\lambda)n/\alpha+O(1)$. Since
$0\le B_q\le A\le H(a_i)+H(b_i)\le 2uH_2(1/u)$,
$$
             \alpha\le(1+\lambda)A+B_q+o(1).                   \tag{6}
$$
The proof allows arbitrary $q$, even depending on the cycle.
For $q$ beyond the point of identifying the exact signed state,
no further saving from those digits alone is possible.

## 4. The trits governing the mixed cases

Set $\gamma_i=V_{i+1}/h\bmod 3$. Equation (4) yields the
immediate identification
$$
 \gamma_i=\begin{cases}0&d_i\text{ even},\\
                         (-1)^{a_i}&d_i\text{ odd}.
             \end{cases}
$$
For odd $d_i$, write $W_i=(a_i+b_i)/2$. Then
$T_i=W_i+(r_i-r_{i+1})/2$. Since
$F(d_i)\equiv1+3(r_i-1)\bmod9$ and
$(-2)^{-T_i}\equiv1+3T_i\bmod9$, (4) gives
$$
 (-1)^{a_i}V_{i+1}/h\equiv
  1+3\left(\gamma_{i-1}+W_i+(1-r_{i+1})/2\right)\pmod9.         \tag{7}
$$
This uses $T_i+r_i-1\equiv W_i+(1-r_{i+1})/2\bmod3$.
For even $d_i$ the corresponding rule is
$V_{i+1}/(3h)\equiv(-1)^{a_i}(\gamma_{i-1}+d_i/2)\bmod3$
since $F(d_i)\equiv3d_i/2\bmod9$.

Now assume **all** original exponents odd and $t$ odd. Then
$N$ and $s$ have the same parity, and $t=\ell N-Ps$ forces
$s$ odd and $\ell-P$ odd. All discrepancies are odd. Thus
$\gamma_{i-1}=-1$ and
$$
 V_{i+1}/h \equiv 2+6\big(W_i-(r_{i+1}-1)/2\big)\pmod9 .
$$
Hence $W_i\bmod3$ is known in reverse time. Given $d_{i+1}$,
the symbol $C_i$ is equivalent to
$(W_i,U_i)$ with $U_i=\operatorname{sign}(d_{i+1})(b_i-a_i)/2$.
Consequently (6) gives the necessary condition
$$
 \alpha\le(1+\lambda)H(W)+(2+\lambda)H(U\mid W)
                   +H(W\mid W\bmod3)+o(1).                    \tag{8}
$$
This holds even for unbounded odd exponents and unbounded
discrepancy magnitudes.

## 5. A quantitative departure from unit discrepancies

Restrict to $a_i\in\{1,3\}$, $t$ odd, and $L_*=s^{o(1)}$.
Now the second trit determines $W$ itself, and $U=0$ except
at $W=2$. At those positions $U=\pm1$ with $U=-1$ precisely
when $r_i>r_{i+1}$, by $r_i=|r_{i+1}-2U_i|$. Thus there is
one binary choice at each mixed pair, irrespective of how large
the incoming discrepancy is.

Write $p=\Pr(W=2)$ and $f=\Pr(r_i>r_{i+1})$. The frequencies
of $W=1,2,3$ are
$$
      (q,p,v)=\left(1-\frac{\beta+p}2,p,\frac{\beta-p}2\right),
              \qquad\beta=N/s-1.
$$
Thus (8) gives
$$
 \alpha\le H(q,p,v)+2p H_2(f/p)+o(1),                            \tag{9}
$$
with zero conditional term when $p=0$. Rises and falls change
the magnitude by two. They balance over one period, so $f\le p/2$.

For completeness the decimal exclusions in (1) follow from
simple rational tangents. Upper bound $H(q,p,v)$ by the cross
entropy $-q\log q_0-p\log p_0-v\log v_0$.

* For $p\le0.1433$ take $(q_0,p_0,v_0)=(635869,143300,220831)/10^6$
  and bound the conditional cost by $2p$. Substituting
  $\beta=\alpha-1$ gives an affine function of $p$ below
  $1.5848$ at both endpoints $0,0.1433$.
* For $f\le0.01755$ take
  $(q_0,p_0,v_0)=(552604,309830,137566)/10^6$. Use
  $-2f\log w-2(p-f)\log(1-w)$ as upper bound for the conditional
  cost with $w=1755/30983$. It increases with $f$.
  At $f=0.01755$, $\beta=\alpha-1$ the resulting affine
  expression is below $1.58487$ at $p=0,1$.

Since $\beta=\alpha-1+o(1)$, both possibilities contradict (9).
The checker verifies the numerical margins by rational logarithm
intervals and tests the forward and backward identities on small
primitive words. These finite tests do not give an onset threshold
for the asymptotic exclusions.

## 6. Large peaks or many changes of alphabet

There is also an entropy obstruction **without any peak assumption**.
Keep $0<\delta\le1$ and suppose
$$
                  h(1+1/(s\delta))=s^{o(1)}.
$$
No choice of shift is needed. For each row of the table, for all
sufficiently large $s$, more than $10^{-11}s$ indices satisfy
$$
                 x_i>R m\qquad\text{or}\qquad a_i\notin\mathcal A.
$$
In particular if the whole word uses that alphabet the indicated
height must be exceeded at a positive proportion of odd states.

| $\mathcal A$ | $R$ | Block length $k$ | Certified saving $j$ |
|---|---:|---:|---:|
| All positive | 3.83 | 20000 | 25 |
| 1, 2 | 6.35 | 20000 | 17 |
| All positive odd | 56.25 | 20000 | 9 |
| 1, 3 | 233 | 40000 | 5 |

**Counting a block.** Let $B_k$ count length-$k$ words in
$\mathcal A$ such that the largest divided by the smallest of
their $k+1$ partial gains $3^i/2^{A_i}$ is at most $R$.
There is a unique minimum by unique factorization. Let $F_i$
count words of length $i$ with every gain in $[1,R]$.
Similarly $G_i$ counts words using the inverse gains
$2^{A_i}/3^i$ in $[1,R]$. Start at $F_0=G_0=1$.
Splitting at the minimum and reading the earlier part backwards
gives the exact count
$$
              B_k=\sum_{i=0}^k G_i F_{k-i}.
$$
The two parts are independent since normalizing at their shared
minimum puts both into the same band. To compute either count,
retain the cumulative halving sum, advance by each allowed
exponent and discard values with gain outside the band.
Every allowed step has $2^a\le3R$, so the unrestricted and
odd rows need only exponents through three and seven respectively.
The [integer checker](../experiments/decode_entropy.py) proves
$2^j B_k^2\le3^k$ for each row.

**Transferring to the return.** Suppose the fraction $p$ of
indices violating the height or alphabet condition is at most
$10^{-11}$ along a sequence with $s\to\infty$. The product
identity for the drift gives
$1\ge\delta\ge(1-p)s\log(1+1/(3Rm))$, so $m\gg_R s$.
A block whose $k+1$ indices satisfy the conditions has
$2^{a_i}\le(3+1/m)R$ on its $k$ steps, hence a fixed finite
alphabet for all large $s$. Its actual partial gains are the
uncorrected gains times numbers in $[1,(1+1/(3m))^k]$.
Since $k$ is fixed, any uncorrected ratio exceeding $R$
has a fixed positive gap from $R$ among this finite list of
possibilities. Thus every such block belongs to the $B_k$
count for sufficiently large $s$.

Choose $J$ the smallest positive multiple of $k$ with
$3^J>hRm$. Then $J\le(2+o(1))\log s/\alpha$ by (2),
and $J\to\infty$. At a uniform terminal index read the
preceding $J$ steps as $J/k$ consecutive blocks. Flag a block
if any of its $k+1$ indices violates either condition.
The expected fraction flagged is at most $(k+1)p$, even
including both endpoints. Put $q=2^{-20}$.
A positive fraction of terminal indices simultaneously have

* height at most $Rm$,
* at most a fraction $q$ of blocks flagged,
* halving sum over $J$ steps at most $6J$.

Indeed the discarded fractions total at most
$p+(k+1)p/q+(N/s)/6<1$ with a fixed margin for large $s$.
All retained histories are distinct, since their exponents
specify the terminal numerator modulo $3^J$ and the height
condition puts it below that modulus.

The flag patterns cost at most $J H_2(q)/k$ bits by the
binomial sum bound. Encode the unflagged words in at most
$(J/k)\log B_k$ bits. The flagged words together are a
positive list of at most $qJ$ entries of total at most $6J$.
For fixed flags, with $u$ such entries, there are at most
$\binom{6J}{u}\le(6e/q)^{qJ}$ choices, using monotonicity
of the standard bound up to $qJ$. Thus
$$
 \log s-O(1)\le
 J\left(\frac\alpha2-\frac{j}{2k}
          +H_2(q)/k+q\log(6e/q)\right).
$$
Here $H_2(q)\le22q$ and $q\log(6e/q)<25q$, while
$47q<5/80000\le j/(2k)$. This contradicts the upper bound
on $J$ and proves the claim. The constants concern the stated
asymptotic regime. No effective onset or claim of optimality
is made.

Run python3 experiments/decode_entropy.py for the thresholds,
small-word checks, and the exact block counts. The largest
integer counts have tens of thousands of bits.
