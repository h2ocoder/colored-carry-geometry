# Factor complexity on one orbit, including one bit of unsigned change

Take a fixed odd integer $q>0$ and a fixed positive numerator $x_0$. Use
$$
 b_i=x_i\bmod 2,\qquad 2x_{i+1}=3^{b_i}x_i+qb_i,\qquad d_i=|x_{i+1}-x_i|.
$$
The integer problem has $q=1$. For the infinite sequence of parity bits, let $p(m)$ be the number of distinct length-$m$ words appearing anywhere. Write $p_a(m)$ for the corresponding number of words of unsigned numerator changes modulo $2^a$, $a\ge1$. Count all starts, including overlaps. Set
$$
 C=\limsup_{m\to\infty}p(m)/m,\qquad C_a=\limsup_{m\to\infty}p_a(m)/m,
 \quad r=\log_2(3/2),\quad \tau=1+r.
$$

**Conclusions, assuming the positive states never repeat.**

* For parity and for $a\ge3$, the same limsup $C=C_a$ governs the lower exponential growth rate. For finite $C$,
$$
 \liminf_{t\to\infty}\frac{\log_2 x_t}{t}
 \ \ge\ \max\left(0,\frac{1+1/r}{C}-1\right).
$$
Thus $C<2.7095$ forces uniform exponential growth. Even a subsequence of subexponential heights forces $C\ge1+1/r$.
* For **every** $a\ge1$, even a single bit of the unsigned changes, $C_a>1/r=1.709511\ldots$. This also holds for $C$. If there are arbitrarily long constant runs of parity, the lower bound for every one of these limsups improves to
$$
 B=1+\frac{1}{r(1+r)}=2.078581\ldots .
$$
If $C_a<B$, parity runs are bounded and $\limsup_t (\log_2 x_t)/t\ge1/C_a$.

These are conditional restrictions on one infinite orbit. In contrapositive form, a limsup at most $1/r$ for any of these observation schemes forces a repeated state, hence eventual periodicity. Zero entropy alone allows much larger factor counts. There is no assertion that an arbitrary trajectory meets a complexity upper bound, or that every periodic orbit reaches 1.

## 1. Two finite windows

Let $P(m,t)$ be the number of distinct length-$m$ parity factors starting at positions $0,\ldots,t$. Let $P_a(m,t)$ have the same meaning for changes. Assume the states at these $t+1$ starts are distinct, and extend the trajectory far enough to read every factor. The extended states may repeat. Define
$$
 F=\#\{0\le i\le t:3^i(x_0+q)\le2^i(2^m+q)\},\qquad
 J=\min(t+1,\max(0,1+m-\lceil\log_2 x_t\rceil)).
$$
Then with $U=\min(t+1,F+J)$,
$$
 P(m,t)\ge U,\qquad 2P_a(m,t)\ge U,\qquad
 P_a(m,t)\ge U-8\quad(a\ge3,\ m\ge2).
$$

Indeed $x_{i+1}+q\le (3/2)(x_i+q)$, so the first $F$ starts have height at most $2^m$. In reverse, $x_{i-1}\le2x_i$, so the last $J$ do too. Their union has size $U$. Agreement on $m$ parity bits forces $2^m$ to divide the difference of the starts by [the prefix argument](Arithmetic-copy-budgets.md). Two distinct integers in $[1,2^m]$ cannot agree. This argument permits an arbitrary excursion in the middle.

For changes, every record of length $m$ modulo $2^a$ is determined by the starting residue modulo $2^{m+a}$. The same residue is in bijection with a parity word of length $m+a$: forward congruences give one direction, and the prefix argument gives the other. Each record has at most two preimages, and for $a\ge3,m\ge2$ precisely eight records on the whole residue space have two preimages by [the unsigned decoder](Gap-decoder.md). Therefore
$$
 P_a(m,t)\le P(m+a,t)\le2P_a(m,t),\qquad
 P(m+a,t)\le P_a(m,t)+8\quad(a\ge3,\ m\ge2).
$$
The same comparisons hold without a cutoff $t$. At $q=1$, $a\ge3,m\ge2$ the decoder's interval threshold even gives $P_a(m,t)\ge U-1$, with a loss only if both 1 and 2 occur among the starts. For fixed $a\ge3$, the liminfs of the complexity ratios also coincide, by the bounded additive error and fixed index shift.

## 2. Two growth rates

From here assume all states are distinct. Write $h_t=\log_2 x_t$, $\alpha=\limsup h_t/t$ and $\lambda=\liminf h_t/t$. Then $0\le\lambda\le\alpha\le r$. For any $\beta>\alpha$ there is a constant $K$ with $h_i\le K+\beta i$ at every start. Thus the first $m/\beta-O(1)$ starts are below $2^m$. In particular
$$
 \liminf p(m)/m\ge 1/\alpha,\qquad
 \liminf p_a(m)/m\ge 1/(2\alpha),
$$
interpreted as infinity for $\alpha=0$. In that case all complexity ratios diverge. For $\alpha>0$ the first inequality applies to $p_a$ as well when $a\ge3$.

Suppose $C<\infty$. For $\epsilon>0$, put $m=\lfloor t/(C+\epsilon)\rfloor$. Then $p(m)\le(C+\epsilon/2)m<t+1$ for large $t$. Using the improved initial window from $\beta>\alpha$ and the reverse window of Section 1 gives
$$
 (C+\epsilon/2)m\ge p(m)\ge m/\beta+m-h_t-O(1).
$$
Here the two windows cannot cover every start, and if $h_t>m$ the reverse contribution on the right is negative and still valid. Divide by $t$ and let $\epsilon\downarrow0$, $\beta\downarrow\alpha$. This proves
$$
 \boxed{\lambda\ge\max(0,(1+1/\alpha)/C-1)}. \tag{1}
$$
For any $a$ one may replace $C$ by $2C_a$ using Section 1. For $a\ge3$ one can use $C_a$ itself.

Let $Z(t)$ count zeros among the first $t$ parity bits. The exact multiplier product gives
$$
 h_t=h_0+r t-\tau Z(t)+\sum_{i<t:b_i=1}\log_2(1+q/(3x_i)).
$$
The sum is $O_q(\log(t+1))$ since distinct positive numerators make $\sum_{i<t}1/x_i\le1+\log t$. In particular
$$
 \sigma=\liminf Z(t)/t=(r-\alpha)/\tau,\qquad
 \limsup Z(t)/t=(r-\lambda)/\tau\le r/\tau<1/2. \tag{2}
$$

## 3. What can be lost with a single bit?

Write $A=C_1$. Since $d_i\bmod2=b_i\mathbin{\mathrm{xor}}b_{i+1}$, equal $m$-records imply that the corresponding parity words of length $m+1$ are equal or complementary. If $Z(t)/t$ converges, the density of zeros in every length-$m$ word starting at $i\le cm$, for any fixed $c$, tends uniformly to that limit. Indeed subtract the prefix counts, whose errors are uniformly $o(m)$ on $0\le i\le(1+c)m$. The limit is below one half by (2), so complements are impossible in those windows. Taking any $c<1/\alpha$ shows that then even $\liminf p_1(m)/m\ge1/\alpha$.

Here is a bound requiring **no** frequency limit. For $\alpha>0$ we have the dichotomy
$$
 A\ge 1/\alpha\quad\text{or}\quad
 A\ge \frac{1+\sqrt{1-r^2}}{r}-1=2.096028\ldots . \tag{3}
$$
Suppose $A<1/\alpha$. For each $A<c<1/\alpha$ and every sufficiently large $m$, the first $\lfloor c m\rfloor$ parity words of length $m$ are distinct by Section 2. Two starts $i<j$ among them share the same one-bit change record because $p_1(m)<\lfloor c m\rfloor$. They have complementary length-$m$ parity words. Even with overlap this gives exactly
$$
 Z(i+m)+Z(j+m)=m+Z(i)+Z(j)\le 2Z(\lceil(c+1)m\rceil). \tag{4}
$$
On the prefix range in (4), $\sigma t-o(m)\le Z(t)\le (r/\tau)t+o(m)$ uniformly by (2). Applying the upper estimate to the left of the equality and the lower estimate to the right forces
$$
 i+j\ge(1-r)m/\alpha-o(m).
$$
Apply the lower estimate again to $Z(i)+Z(j)$ in (4). Taking a liminf yields
$$
 2\sigma(c+1)\ge 1+\sigma(1-r)/\alpha.
$$
This uses (4) at **all** large $m$. The integers $\lceil(c+1)m\rceil$ have bounded gaps, so restricting the liminf in (2) to those integers does not change it. Thus $\sigma>0$. Let $c\downarrow A$ and substitute $\sigma=(r-\alpha)/\tau$ to get
$$
 A\ge\frac{\tau}{2(r-\alpha)}+\frac{1-r}{2\alpha}-1
 \ge\frac{(\sqrt\tau+\sqrt{1-r})^2}{2r}-1.
$$
The last step follows from Cauchy–Schwarz and proves (3).

## 4. The additional cost of arbitrarily long constant runs

Assume the parity word contains arbitrarily long runs of a constant symbol. No run is infinite: at a run of length $l$ starting at $i$, $2^l$ divides $x_i$ for zeros and $x_i+q$ for ones. In particular
$$
 l\le\log_2(x_i+q)\le\log_2(x_0+q)+ri. \tag{5}
$$
If all initial runs at starts $0\le i<t$ have length at most $L<m$, then a later run of length at least $m$ supplies at least $m-L$ additional one-bit change records. Start with $u$ symbols remaining in that run, for $u=L+1,\ldots,m$. Each record begins with $u-1$ zeros and then a one at the change of parity, so it is distinct from every record at the first $t$ starts and from the others.

If $\alpha\le r-r/(2\tau)$, Section 2 or (3) already implies $A\ge B$. Otherwise $\sigma<r/(2\tau^2)$. Fix $0<c<1/r$ and $\theta=cr/\tau$. Pick arbitrarily large $T$ with $Z(T)/T\to\sigma$, and put $M=\lfloor T/(1+c)\rfloor$, $J=\lfloor cM\rfloor$. Then
$$
 Z(T)<(1/(2\tau)-\eta)M
$$
for some fixed $\eta>0$ and all sufficiently large chosen $T$, since $(1+c)\sigma<1/(2\tau)$.

We find a length $m$ between $M/\tau-O(1)$ and $M$ and a count $t=cm+O(1)$ with $t\le cm$, $t+m\le T$, such that all initial runs at the first $t$ starts have length at most $\theta m+O(1)$.

* If no start before $J$ has a run longer than $\theta M$, use $m=M,t=J$.
* Otherwise take the first such start $t<J$, and set $m=\lceil t/c\rceil$. By (5), $t\ge\theta M/r-O(1)$, giving the required lower bound on $m$. For large $T$ this is a run boundary, since starting one position earlier in the same run would give a longer run. A longest preceding run, of length $L$ starting at $i<t$, finishes at or before $t$. Thus $t\ge i+L\ge(1+1/r)L-O(1)$ by (5). It follows that $L\le rt/\tau+O(1)\le\theta m+O(1)$.

At these $t$ starts the length-$m$ parity factors are distinct by the height bound $\log_2(x_i+q)\le O(1)+ri$ and $c<1/r$. Complementary factors are impossible because $2Z(T)<m$ and $t+m\le T$. Thus the $t$ one-bit records are distinct as well. Counting the additional records from a long run proves
$$
 p_1(m)\ge t+m-\theta m-O(1).
$$
The lengths tend to infinity. Letting $c\uparrow1/r$ yields $A\ge1+1/(r\tau)=B$.

When run lengths are bounded by $K$, every $K+1$ consecutive bits contain a zero. Thus $\alpha\le r-\tau/(K+1)<r$ by (2). Either branch of (3), or Section 2 for $\alpha=0$, gives $A>1/r$. Finally $p_a(m)\ge p_1(m)$ for every $a\ge1$ by projection and $p(m+1)\ge p_1(m)$ by the xor identity. This proves the claims for all stated observations.

## 5. Verification and limits

Run [return_complexity.py](../experiments/return_complexity.py) with Python 3.9 or newer and assertions enabled. It checks 775 distinct-state segments covering 18,213 starts, 145,704 two-window inequalities, 28,876 cases in which the reverse window adds starts, 24,800 finite decoder comparisons and 18,213 run divisibilities. A separate scan of all 16,368 binary words of lengths 4 through 13 checks 98,736 complementary pairs and 24,080 opportunities to count additional factors. Rational inequalities and integer powers certify conservative decimal bounds for the constants. The asymptotic arguments are paper proofs and are not formalized in Lean.

The finite proofs use the common-prefix divisibility and observation maps already in the repository. They assume neither a bound on intermediate excursions nor a statistical model for the odd steps. No unconditional upper bound on the observed factor counts is proved here.
