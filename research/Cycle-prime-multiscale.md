# A multiscale bound on the primes of a cycle

This uses the notation of [the single-scale estimate](Cycle-prime-growth.md), §§1–2. All logarithms are natural.

**Theorem.** In Theorem 1 of that estimate one can take
$$
 A=\ln a,\quad l=\ln 2,\quad b=A-l,\qquad
 \boxed{K_a=\frac{2}{A}\left(1-\left(\frac bA\right)^{A/l}\right).}
$$
For $a=3,5,7$ these values are approximately
$1.44545,0.90669,0.72927$. The estimate includes either sign
of the constant term.

The proof keeps track of the local mean halving count. A piece
with unusually many halvings can concentrate divisibility by
large powers, but only up to the total size of the integers in
that piece. At the next scale up, a piece can contribute excess
halvings to a gap that contains it only if its mean exceeds
$\log_2 a$.

## 1. The claim to prove

Write $M$ for the largest odd state and $B=\ln M$.
Use the last $L=\lfloor\epsilon B\rfloor$ odd states immediately
preceding $M$ as in §1 of the single-scale estimate, with
$\epsilon>0$ sufficiently small and fixed. Denote this interval
by $I$. For each subinterval $J$ put
$$
 \mu_J=\frac{1}{|J|}\sum_{i\in J}e_i l,\qquad
 \mu_J\ge l,\qquad \mu_I\le A+o(1).
$$
The last bound uses the ascent to the maximum. For a prime set
$\mathcal P$ of cardinality at most $u B/\ln B$, with fixed
$0<u<K_a$, put
$$
 U_{ip}=v_p(x_i)\ln p,\qquad
 C_J(t)=\sum_{i\in J}\sum_{p\in\mathcal P}\min(t,U_{ip}).
$$
Always $C_J(t)\le |J|B$. We will prove
$$
 C_I(B)\le (1-\rho)LB                                            \tag{1}
$$
for some $\rho>0$ depending only on $u,a$ and all sufficiently
large $B$, where the starting threshold for $B$ may depend on
$\epsilon$. Choose $u>\lambda+\eta$ and apply this with the
union of the support of $z$ and $S$ as in the single-scale
estimate. Since $\ln x_i\ge B-L\ln((a+1)/2)$, reducing
$\epsilon$ if necessary gives the desired lower bound on the
logarithm of the product outside this union.

## 2. Charging a gap to a partition

Fix a parent interval $J$ partitioned into children $D$ of
length at most $h$. For every child distribute the halving
mass $e_i l$ into a retained part and a surplus part $w_i$,
both nonnegative, so the retained total is
$|D|\min(\mu_D,A)$. This gives
$$
 \sum_{i\in D}w_i=|D|(\mu_D-A)_+.
$$
For any consecutive subinterval $Q\subseteq J$ we have
$$
 \sum_{i\in Q}(e_i l-A)\le 2Ah+\sum_{i\in Q}w_i.
$$
Complete children have nonpositive retained discrepancy.
At most two partial children each contribute at most $Ah$.

Mark successive positions for a fixed $p$ with $U_{ip}\ge t$.
For a gap of length $d$ from one mark to the next let $E_j$
denote the sum of the first $j$ exponents in the gap.
The gcd of the marked states divides the positive integer
$\sum_{j<d}a^{d-1-j}2^{E_j}$. Taking its log gives
$$
 t\le dA+\ln d+\max_{0\le j<d}(E_j l-jA)
 \le dA+\ln L+2Ah+\sum_{\rm gap} w_i .
$$
Count each starting mark in its gap and exclude its ending
mark. The gaps then have disjoint steps. For $t>H=2Ah+\ln L$
the number of marks in $J$ is at most
$$
 1+\frac{\sum_{D\subseteq J}|D|\max(A,\mu_D)}{t-H}.             \tag{2}
$$
At every $t>0$ the elementary estimate (2) of the single-scale
note gives the alternative bound
$$
 1+|J|(b+\mu_J)/t .                                             \tag{3}
$$

## 3. Passing from one scale to the next

Fix an integer $k\ge2$, set $\delta=1/(2k)$, and use thresholds
$t_j=B^{1/2+j\delta}$ for $1\le j\le k$. At level $k$ take
the single cell $I$. Recursively split each level $j$ cell,
$j\ge2$, into $\lfloor B^\delta\rfloor$ children at level $j-1$
as equal in size as possible. At each level $j$ all cell
lengths are comparable to $t_j$ with constants depending on
$k,\epsilon$. This follows by induction since $L\sim\epsilon B$.

Use $T=\sqrt B/\ln B$. The low-power estimate in §2 of the
single-scale note gives $C_I(T)=o(LB)$. For clarity, divide
$I$ into pieces of length at most $\lceil T\rceil$ and use
$n\le1+\binom n2$ on the number of marks per prime and piece.
After integration to $T$, the constant terms cost
$O(L|\mathcal P|)=o(LB)$. The pairs cost at most
$O(T^2\sum_{i\in I}(b+e_i l))=o(LB)$ by (3)'s gap estimate.

For a first-level cell $D$ integrate (3) from $T$ to $t_1$.
Since $\ln(t_1/T)=\delta\ln B+\ln\ln B$, we obtain
$$
 C_D(t_1)\le |D|B\cdot u\delta(b+\mu_D)+E_D,
 \qquad \sum_D E_D=o(LB).                                     \tag{4}
$$
Here and below errors are nonnegative and summed over one level.
Indeed the terms $|\mathcal P|t_1$ total $O(LB/\ln B)$, and
the terms with $\ln\ln B$ are negligible by the global bound
on $\mu_I$. Include $C_D(T)$ in the errors.

For each parent $J$ at level $j+1$, $1\le j<k$, integrate (2)
over $t_j\le t\le t_{j+1}$, using (3) until
$\max(t_j,2H)$. Since $H=O(t_j)$ this first portion costs
$O(|\mathcal P|(t_j+|J|(b+\mu_J)))$, negligible summed over
parents. On the rest the integral of $1/(t-H)$ is at most
$\delta\ln B+O(1)$. The constant term costs
$|\mathcal P|t_{j+1}$ per parent, again negligible in total.
Thus
$$
 C_J(t_{j+1})\le
 \sum_{D\subseteq J}\left(C_D(t_j)+
        |D|B\cdot u\delta\max(A,\mu_D)\right)+E_J,\qquad
 \sum_J E_J=o(LB).                                             \tag{5}
$$
All sums over $D$ here refer to immediate children. The fixed
number of levels is important for the error accounting.

## 4. Saturation and the recurrence

Set $F_j=uAj\delta$, $S_0=0$ and
$$
 S_{j+1}=S_j+u\delta\left(1-\frac{b S_j}{1-F_j}\right).
$$
Choose $k$ sufficiently large that at every step $F_j+bS_j<1$
and $u\delta b\le1-F_j$. We verify this choice below. We claim
at level $j$ that
$$
 C_D(t_j)\le |D|B\min\{1,F_j+S_j(\mu_D-l)\}+E_D',
 \qquad\sum_D E_D'=o(LB).                                      \tag{6}
$$
This holds at $j=1$ by (4) and the trivial size bound. To
pass upward it suffices by (5) and averaging of $\mu_D$ to
show, for all $x\ge0$,
$$
 \min(1,F_j+S_jx)+u\delta\max(A,l+x)
 \le F_{j+1}+S_{j+1}x.                                        \tag{7}
$$
The two sides agree at $x=0$ and at $x_*=(1-F_j)/S_j>b$.
On $[0,x_*]$ the left side is convex, so its chord dominates.
Beyond $x_*$ its slope $u\delta$ is at most $S_{j+1}$
since $u\delta b\le1-F_j$. This proves (7). Apply again
the trivial size bound to the parent. Summing errors incurs
no loss since each child belongs to a single parent.

To justify the choice of $k$, the recurrence is the Euler
approximation on $0\le x\le1/2$ to
$$
 S'(x)=u\left(1-\frac{bS(x)}{1-uAx}\right),\qquad S(0)=0.
$$
With $y=1-uAx$ its exact solution is
$$
 S(x)=\frac{y^{b/A}-y}{l}.
$$
Because $u<K_a$, we have
$y\ge1-uA/2>(b/A)^{A/l}>0$, equivalently $bS(x)<y$
with a uniform positive margin. The discrete solution converges
uniformly. Indeed $S''$ is bounded and the one-step multiplier
of the incoming error is $1-u\delta b/(1-F_j)\in[0,1]$ for
large $k$, so the accumulated Taylor errors are $O(k\delta^2)$.
Fix $k$ large enough to retain half the positive margin.
Apply (6) at the root with $\mu_I\le A+o(1)$. This proves (1).

## 5. A consequence for one state and one repeating pattern

For $3x+1$ and $3x-1$ let $\mathcal P_{\rm all}$ be the union of
the prime supports of the odd states. The result with $z=1$ and
$\eta$ arbitrarily close to $K_3$ gives
$|\mathcal P_{\rm all}|\ge (K_3-o(1))B/\ln B$.
For any single positive integer $z\le M$, the factorial bound
$\omega(z)!\le z$ gives $\omega(z)\le(1+o(1))B/\ln B$.
Therefore, uniformly over the choice of a target state $z$,
$$
 \frac{\#\{p\in\mathcal P_{\rm all}:p\nmid z\}}
 {|\mathcal P_{\rm all}|}
 \ge 1-\frac1{K_3}-o(1)=0.30817\ldots-o(1).
$$
The omitted primes may depend on the target. This estimate also
holds with $\mathcal P_{\rm all}$ replaced by the union from
the last $\lfloor\epsilon B\rfloor$ visits before the maximum
if $\epsilon$ is chosen sufficiently small for the desired accuracy.
In that version first fix the accuracy, then choose $\epsilon$,
then take $B$ sufficiently large.

When an exponent word of length below the least odd period
occurs $r$ times consecutively, the
[repetition estimate](Cycle-prime-growth.md#7-repeating-any-binary-word-forces-linearly-many-primes)
supplies another lower bound on the same total support. Hence
the number of primes missed by any individual state is at least
$$
 \max\left\{(K_3-o(1))\frac{B}{\ln B},\
             \frac r4-3-\frac12\ln r\right\}
       -(1+o(1))\frac{B}{\ln B}.
$$
No prime ordering or choice of special primes enters this argument.
