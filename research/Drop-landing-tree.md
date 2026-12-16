# How many first drops must overlap on one Collatz cycle?

[Checks](../experiments/drop_landing_tree.py) ·
[Two incompatible gcds](Drop-nested-compatibility.md) ·
[Sampling one orbit](Drop-landing-law.md) ·
[Return arithmetic](Drop-return-cost.md) ·
[Multiplicity at one landing](Drop-landing-cap.md) ·
[Rational examples](Drop-rational-cycles.md) ·
[Integer period bound](Drop-elementary-period.md)

Take any hypothetical positive integer Collatz cycle other than
the cycle through 1. Start a first-drop test at **every odd visit**.
Each test stops at the first later value strictly smaller than
its own start. The minimum has no such drop. Two tests overlap
in the sense studied here if they end at the **same occurrence**
of the same value.

**Theorem 1.** Let $s$ count odd inputs in a least period of $N$
shortened steps, with $T(x)=(3x+1)/2$ at odd inputs and $T(x)=x/2$
at even ones. Let $K_y$ be the number of odd starts landing at $y$.
Then

$$
\begin{aligned}
 \#\{y:K_y>0\}&=N-s,\\
 \sum_y(K_y-1)_+&=2s-N-1,\\
 \#\{y:K_y=1\}&\le\lfloor s/2\rfloor.
\end{aligned}                                                     \tag{1}
$$

In particular the number of **different** destinations shared
by two or more odd starts satisfies
$$
 \boxed{\#\{y:K_y\ge2\}\ \ge N-s-\lfloor s/2\rfloor
             > (\log_2 3-3/2)s .}                               \tag{2}
$$
The constant is $0.0849625\ldots$. At least $\lceil s/2\rceil-1$
odd starts share their first-drop destination with another odd
start. These conclusions require no upper bound on the period,
no ceiling on excursions and no large computational cutoff.

**Theorem 2.** Write $m$ for the minimum. Let $B$ count the
destinations $y<2m$ with $K_y\ge2$. All such $y$ are odd,
so **every** distance to each of them is even. For $m\ge2^{37}$
we obtain
$$
 \boxed{\quad
 5.651\max(1,B)>6m(N\ln2-s\ln3)-0.85736s .
 \quad}                                                         \tag{3}
$$
When the right side is small this need not force any such
destination. With the stronger assumption $m\ge 2^{71}$ and the period counts
$$
 (s,N)=j(72{,}057{,}431{,}991,\ 114{,}208{,}327{,}604),
 \qquad j\ge1,
$$
it gives **more than $s/25$ distinct odd destinations** each
receiving at least two even distances. For $j=1$ this is at
least 2,882,297,280 destinations. These counts are conditional.
We do not assume that such a cycle exists.

The two theorems use ordering within a single orbit. The
[statistical law](Drop-landing-law.md) for a random initial
integer is a separate statement.

## 1. The tree of first drops

Cut the period at its minimum, putting the minimum at the end.
For each visit other than that root, draw an edge to the next
strictly smaller value. Include even starts temporarily. Every
edge goes forward, and every path in the tree reaches the root.

For example, the shortened segment
$$
 379,\ 569,\ 854,\ 427,\ 641,\ 962,\ 481,\ 722,\ 361
$$
has these groups. Each even child is simply the input of the
last halving. The odd children are the starts of interest.

| Destination | Odd children in time order | Even child |
|---:|---|---:|
| 427 | 569 | 854 |
| 481 | 641 | 962 |
| 361 | 379, 427, 481 | 722 |

A visit reached from an odd input cannot receive an edge.
A visit $y$ reached by a halving always has the final child
$2y$. All earlier children are odd. Their values are strictly
increasing in chronological order, because each must survive
past every later child up to the common ending.

For each nonminimum visit $v$ let $p(v)$ denote the most recent
earlier value smaller than $v$. Use the initial copy of $m$ when
necessary. Put $p(m)=m$ using that initial copy for the final
root. For every $v$ the step from $p(v)$ is odd and its output
is at least $v$. Indeed a smaller output would be a more recent
qualifying value. Define
$$
 q(v)=\log_2\frac{v}{p(v)},\qquad
 0\le q(v)\le A=\log_2\frac{3+1/m}{2}<\frac23.
$$
The bound uses $m\ge7$. The starts 3 and 5 reach 1 by direct
iteration, and a cycle minimum is odd. The sole zero is $q(m)$.

**The local identity.** If the children of $y$ are
$v_1,\ldots,v_k=2y$, then
$$
 p(v_1)=p(y),\qquad p(v_i)=v_{i-1}\quad (2\le i\le k),\qquad
 \boxed{\sum_i q(v_i)=1+q(y).}                                  \tag{4}
$$

For a proof, scan backwards from just before $y$ to just after
$p(y)$. The successive strict record minima are exactly the
children of $y$, in reverse order. Each one is smaller than all
later values before $y$, and all are greater than $y$. The
next smaller value in that backward scan gives its $p$ value.
The logarithms telescope from $p(y)$ up to $2y$.

In particular one child alone cannot supply the right side of
(4). Every one of the $N-s$ halvings from even inputs receives
at least one odd start. This proves the first equality in (1).
There are $s-1$ odd starts with a drop, proving the second.

## 2. A destination with a single odd start uses two distinct odd inputs

Call $y$ single if $K_y=1$. Its two children in the full tree
are an odd $x$ and the even $2y$. By (4),
$$
 q(x),q(2y)\ge1-A,\qquad q(y)\le 2A-1<1-A.                       \tag{5}
$$

Give $y$ the two odd inputs $p(x)=p(y)$ and $p(2y)=x$.
These are different. **No odd input is given out twice.**

To see why, suppose $v$ is a child of a single destination
$y$ and $p(v)=z$. If $v=2y$ is the second child, then the very
next step takes it to $y<z=x$. There can be no later visit
with the same previous smaller occurrence $z$. If $v=x$ is the
first child, all visits strictly between $x$ and $y$ are larger
than $x$, so none can have previous smaller occurrence $z$.
From $y$ onward every visit with previous smaller occurrence
$z$ must be at most $y$. Its $q$ is at most $q(y)<1-A$,
contradicting the child bound in (5). This argument counts the
initial minimum only once, as a possible previous smaller input.

There are $s$ odd inputs to give out. Thus at most $\lfloor s/2\rfloor$
destinations are single. Subtracting proves (1) and (2), since
multiplication of the exact step ratios gives $N>s\log_2 3$.
The claimed count of starts follows from $s-1-\lfloor s/2\rfloor$.

**Sharpness in the rational setting.** The
[rational avoidance family](Drop-rational-cycles.md) has $s=2n$,
$N=3n+b$. Each of its $n$ peaks drops to its own distinct
destination, and no valley drops to one of those destinations.
Hence it has at least $n$ single destinations. For large minimum
the proof above works without change for these odd-denominator
rational cycles, so there are exactly $n$ singles and exactly
$b$ shared destinations. Along that family $b/n\to\log_2(9/8)$,
giving the limiting ratio $\log_2 3-3/2$ in (2). The same
family has **no** destination with two gaps divisible by three.
This establishes sharpness for the ordering argument. It does
not assert sharpness for positive integer cycles.

**Finite segment version.** Take a completed first drop from
an odd $X\ge7$ with $s$ odd steps and $b$ even steps in shortened
time. The last result is $Y<X$. Every input before $Y$ is at
least $X$ and the inputs are distinct, since a repetition would
prevent the drop. Apply (4) to all intermediate landings with
$X$ as the initial value. The final landing has $X$ itself as
an odd child. Hence there are exactly $b$ occupied destinations,
$s-b$ excess starts and at least $b-1-\lfloor s/2\rfloor$
shared destinations. The lost unit allows for $Y$, which has
no previous smaller input inside the segment.

## 3. Which destinations force a common prime?

For the rest of the proof suppose $m\ge2^{37}$. Call a visit
low if its value is less than $2m$. Every low visit is odd,
because halving a low even input would violate minimality.
Let $W$ be the sum of $m/x$ over low visits, including $m$.

The main restriction on a single destination $y$ with odd child
$x$ is
$$
        2y\le (3x+1)/2,\qquad y-1\le(3/4)(x-1).                \tag{6}
$$
Indeed the only intermediate child after $x$ is $2y$, so
$p(2y)=x$. This proves the first inequality and the second follows.
In particular, a first drop to a value **above** $(3x+1)/4$
necessarily shares its destination with another odd start.

Read only the low visits around the cycle. Mark each low
destination with two or more incoming odd drops, counting all
its starts whether low or high. If there are no marks, mark
$m$ for the decomposition only. This gives $B'=\max(1,B)$
stretches, each beginning at a mark and ending immediately
before the next mark. The only possible mark in a stretch
is its very first entry.

Split each stretch after every strict right-to-left minimum
of its list, including the last entry. The pieces have strictly
increasing final values, called their roots. **Each piece
strictly decreases to its root.** If a rise $x<z$ occurred
at two successive entries in a piece, the root later in that
piece would be smaller than $x$. Let $y$ be the first subsequent
low value below $x$. Every intervening high visit is above
$x$, so this is a genuine first drop. The smallest intervening
low value, which exists because of $z$, is a second odd start
falling first to $y$. This puts a mark strictly after the initial
entry of a stretch, a contradiction.

Consecutive entries within a piece therefore give actual drops,
and their destinations are single. Apply (6) on each such edge.
Starting below $2m$, three decreases of this kind would go
below $m$. Thus the first piece has length at most three.

**Every later piece has length at most two.** If it had length
three, its root $v$ would be at most
$1+(3/4)^2(2m-2)<9m/8$. The preceding root $u$ is smaller.
Then $T(u)=(3u+1)/2<2m$ is itself the next low visit. It
begins the piece of length three. But two applications of (6)
from this visit give an endpoint at most
$1+(3/4)^2(27m/16+1/2-1)<m$. This is impossible.

## 4. Estimating the low visits

We prove the following inequality, counting each shared low
destination only once regardless of its multiplicity.
$$
                         W\le0.136s+5.651 B'.                    \tag{7}
$$

For each piece count the odd steps $d$ from the previous root
through the step before its own root. At the beginning of a
stretch use the last root of the previous stretch, cyclically.
If the piece has length $\ell$, then $d\ge\ell$ because the
preceding root and all but the last entry of the piece are
included. These arcs partition the entire odd period.

Put $\lambda=0.136$, $\alpha=\log_2 3$. Let $u,v$ denote
successive roots, $a=\log_2(u/m)$, $b=\log_2(v/m)$, and
$C$ the weight of the piece ending at $v$. The two heights
belong to $[0,1)$. Each decreasing edge $x\to y$ of that piece
satisfies $y/x\le3/4+1/(4m)$ by (6). Consequently $C$ is bounded
by 1, 1.75001 or 2.31251 at lengths 1, 2 or 3 respectively.
If this is a noninitial piece, then $a<b$ and
$$
 C\le G(b),\quad
 G(t)=2^{-t}\left(1+0.75001\,\mathbf1_{\{t<\alpha-1\}}\right).
$$
Indeed a piece of length two ends below $3m/2$ by (6) and
integrality. There is no noninitial piece of length three.

Define an increasing concave function by
$$
 \Psi(t)=\int_0^t (8\ln2\,G(r)-1.6)\,dr .
$$
The integrand is decreasing and positive. Also
$\Psi(0)=0$ and $\Psi(1)=8(1/2+0.75001/3)-1.6<4.40003$.
The purpose of $\Psi$ is to bound each piece by the number of
odd steps and a change in height that cancels upon summation.
We claim
$$
 C\le \lambda d+\Psi(b)-\Psi(a)
                +5.651\,\mathbf1_{\{\text{first piece of stretch}\}}.
                                                                    \tag{8}
$$

For an arc using $k$ shortened steps, $w=b-a=d\alpha-k+\delta$
with $0<\delta<d/(2m)$. Let $h_d=\{d\alpha\}$. For $d\le12$
the checker verifies $h_d+d/(2m)<1$. Thus $w\ge h_d$ if
$w>0$ and $w\ge h_d-1$ in all cases.

**Noninitial pieces.** For $d\ge13$ we have $\lambda d>1.75001$.
Otherwise use $G(t)\ge 2^{b-t}G(b)$ on $[a,b]$ to obtain
$$
 \Psi(b)-\Psi(a)\ge 8G(b)(2^w-1)-1.6w.
$$
The right side increases with $w\ge0$ since $G(b)\ge1/2$.
It suffices to check
$$
 \lambda d+(8\cdot 2^{h_d}-9)g-1.6h_d>0
 \quad(1\le d\le12,\ \ g\in\{1/2,1.75001\}).
$$
These 24 inequalities, linear in $g$, cover every possible value
of $G(b)$. The least margin exceeds 0.00011.

**First pieces.** It is enough to bound
$C-\lambda d-[\Psi(1)+\Psi(b)-\Psi(a)]$ by $1.25$.
The bracket is nonnegative, so $d\ge8$ is immediate.
For $1\le d\le7$ the possible decrease of the argument of
$\Psi$ is at most $1-h_d$. By concavity the largest corresponding
loss occurs in the leftmost interval of this length. Thus
$$
 \Psi(1)+\Psi(b)-\Psi(a)
 \ge\Psi(1)-\Psi(1-h_d)
 \ge8(2^{h_d-1}-1/2)-1.6h_d .
$$
The second inequality integrates the lower bound
$G(t)\ge2^{-t}$. The checker verifies the seven inequalities
using $C\le1$ at $d=1$, $C\le1.75001$ at $d=2$ and
$C\le2.31251$ thereafter. This proves (8). The height
differences telescope around the cycle, proving (7).

## 5. From the cycle product to even distances

Put $W_*=\sum_{\rm odd}m/x$ and
$\phi_i=\{\log_2(x_i/m)\}$ for the successive odd visits.
Each low visit has weight $2^{-\phi_i}$. All other weights
are at most $2^{-\phi_i}/2$. Consequently
$$
 3m(N\ln2-s\ln3)<W_*
       \le\tfrac12 W+\tfrac12\sum_i2^{-\phi_i}.                 \tag{9}
$$
The first inequality follows by multiplying the step ratios and
applying $\ln(1+1/(3x))<1/(3x)$.

Here is a period-independent phase estimate. Take a cyclic window
of $q=190537$ consecutive odd visits, allowing wraparound.
In that window the $j$th phase comes from
$$
 \log_2(x_j/m)=c+j(301994/q)-n_j+\eta_j,\qquad
 |\eta_j|<10^{-6},\quad 0\le j<q ,
$$
where $c$ is the first log height and $n_j$ counts intervening
halvings. Use $|q\alpha-301994|+q/(2m)<10^{-6}$.
The fractional parts $r_j=\{c+j(301994/q)+10^{-6}\}$
form a regular grid. Since the shift from $\phi_j$ to $r_j$
is forward by at most $2\cdot10^{-6}$ modulo one,
$r_j\le\phi_j+2\cdot10^{-6}$ even when it wraps past one.
The geometric sum gives
$$
 \sum_{j<q}2^{-\phi_j}\le
 \frac{2^{2\cdot10^{-6}}}{2(1-2^{-1/q})}<0.72136q .
$$
Sum this inequality over all $s$ choices of the first visit.
Every phase occurs exactly $q$ times, so the phase sum for the
period is less than $0.72136s$. Combine (7) and (9) to obtain (3).

For the displayed period counts with $m\ge2^{71}$ the checker verifies
$3\cdot2^{71}(N\ln2-s\ln3)/s>0.54174$. Therefore
$5.651B'>(2\cdot0.54174-0.85736)s>5.651s/25$.
This forces $B'=B$ and proves Theorem 2.

## Reproduction and scope

Run the following with Python 3.10 or later. The numerical
inequalities are checked with rational bounds for logarithms.
The additional tests include actual finite drops and rational
cycles, where strict order, the tree identity and the sharp
single-destination bound can be checked without an integer cycle.

~~~bash
python3 experiments/drop_landing_tree.py
~~~

These arguments force shared destinations and, in the regime of
(3), a common factor of two. They do not force a shared odd prime
on every hypothetical cycle. The distinction matters because
[finite examples](Drop-common-landing.md) can realize prescribed
prime powers, while [nested tests](Drop-nested-compatibility.md)
can conflict once the internal word is fixed.
