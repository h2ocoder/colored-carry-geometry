# How many first drops can end at one visit in a cycle?

[Exact checker](../experiments/drop_landing_cap.py) ·
[Arbitrary multiplicity on finite orbits](Drop-common-landing.md) ·
[Common endings](Drop-suffix-decoder.md) ·
[Distance ratios](Drop-distance-recovery.md)

On a finite Collatz path, arbitrarily many odd starts can have their
first strict drop at the same position. In a cycle, the path from
the landing back to the earliest of these starts places an additional
restriction on the count.

Let $S$ count odd inputs in one least period of $N$ shortened steps
in a positive integer cycle. A shortened step sends an odd input $x$
to $(3x+1)/2$ and halves an even input. Let $m$ be the cycle minimum.
Fix a landing $y$ and let $K\ge1$ count the **odd** starts in the
preceding turn whose first strict drop ends at that occurrence of $y$.
Even landings are allowed. Neither admissibility of the words nor
an upper bound on the largest state is assumed.

**General bound.** Write $\alpha=\log_2 3$. Every rational $P/Q$ with
positive denominator satisfying
$$
 \frac PQ>\alpha+\frac1{3m\ln 2}
$$
gives
$$
 \boxed{K\le Q+PS-QN-1.}                                      \tag{1}
$$
Section 2 gives an alternative using approximations on either side.

**Conditional example.** Assume
$$
 S=72{,}057{,}431{,}991,\qquad N=114{,}208{,}327{,}604,
 \qquad m\ge B=2^{71}.
$$
Then $K\le197{,}242$. Near this bound the landing must be low.
In particular, **an even landing has at most 193,382 odd starts**.

| At least this many odd starts | Necessary upper bound on the landing |
|---:|:---|
| 197,230 | $y<(49/40)B$ |
| 196,748 | $y<(5/4)B$ |
| 195,649 | $y<(4/3)B$ |
| 194,528 | $y<(3/2)B$ |
| 193,383 | $y<2B$ |
| 192,607 | $y<4B$ |
| 192,383 | $y<8B$ |
| 192,294 | $y<16B$ |

For example, if $4\mid y$, the next two steps give $y/4\ge B$.
Thus $K\le192{,}606$ for this landing. The table states necessary
conditions. The argument does not establish that this period exists
or that any bound is attained.

## 1. Cutting the cycle at the starts

The final step into a first drop must be $2y\to y$.
Write the qualifying starts in chronological order as
$x_1,\ldots,x_K$. Each is below every later visit before $y$,
since an earlier smaller value would have ended its drop and
the states in a least period are distinct. In particular
$$
 y<x_1<x_2<\cdots<x_K<2y.
$$
Delete just the final halving and begin at the preceding occurrence
of $y$. The remaining $N-1$ steps split into $K+1$ arcs
$$
 y\longrightarrow x_1\longrightarrow x_2\longrightarrow\cdots
 \longrightarrow x_K\longrightarrow 2y .
$$
Each arrow may contain many steps. Its endpoint exceeds its start.
Call the first arc the return arc and number it 0. The other arcs
begin at $x_i$, $1\le i\le K$.

On arc $i$ let $d_i$ count odd inputs, $k_i$ count shortened steps,
and $u_i$ be the base-two logarithm of the endpoint divided by the
start. The exact product of the step ratios gives

$$
 u_i=d_i\alpha-k_i+e_i,\qquad
 e_i=\sum_{x\ {\rm odd\ input\ on\ arc}\ i}
       \log_2\left(1+\frac1{3x}\right).
$$

Since each $u_i>0$, every $d_i\ge1$. Summing gives

$$
 \sum d_i=S,\qquad \sum k_i=N-1,\qquad \sum u_i=1,\qquad
 \sum e_i=N-S\alpha=:\Delta .
$$

For the rational in (1), set $\varepsilon=P-Q\alpha$. The integer
$$
 t_i=P d_i-Q k_i=Q u_i+\varepsilon d_i-Q e_i
$$
is strictly larger than $Q u_i$, because $e_i\le d_i/(3m\ln2)$.
Therefore $t_i\ge1$. Adding gives
$K+1\le\sum t_i=Q+PS-QN$, proving (1).

## 2. A bound from any convergent

Take a reduced fraction $p/q$ with $q>0$ and $|p-q\alpha|<1/q$,
for example any continued fraction convergent. Then

$$
 \boxed{K+1\ \le\ S/q+q(1+\Delta).}                            \tag{2}
$$

Indeed if $p d_i-q k_i=0$, then $q\mid d_i$, so $d_i/q\ge1$.
Otherwise
$$
 1\le |p d_i-q k_i|
   \le d_i/q+q(u_i+e_i).
$$
Add these inequalities over the same arcs.

In particular the maximum multiplicity is sublinear in $S$ along
cycles with $m\ge2^{71}$. The [drift estimate](Cycle-visit-count.md)
gives $\Delta<0.072$. Fix an arbitrarily large convergent denominator
$q$ and divide (2) by $S$. The resulting limsup is at most $1/q$.

For a quantitative version, the
[arithmetic estimate](Drop-phase-dimension.md#6-arithmetic-input-and-comparisons)
gives $q'\ll q^\nu$ for consecutive convergent denominators, with
$\nu=4.117$. Take $q\le\sqrt S<q'$. Applying (2) at both gives
$$
 K\ll\min(S/q,q')\ll S^{\nu/(1+\nu)}.
$$
The last inequality follows by splitting at $q=S^{1/(1+\nu)}$.
The numerical results below use only rational calculations.

## 3. How close to equality can the arcs be?

For the stated numerical hypothesis take
$$
 (P,Q)=(301994,190537),\qquad (D,T)=(111202,176251).
$$
The checker verifies the approximation required in (1) and

$$
 PS-QN=6706,\qquad PD-QT=1,\qquad
 0<\Delta<1/S,\qquad S\varepsilon=6706+Q\Delta>6706.
$$

This gives the upper bound $K\le197242$. Write
$$
 r=197242-K=\sum_{i=0}^K(t_i-1).
$$
At most $r$ arcs have $t_i\ge2$. Every arc with $t_i=1$ has
$$
 (d_i,k_i)=(D,T)+\ell_i(Q,P),\qquad \ell_i\ge0
$$
by the determinant and $0<D<Q$.

Here the uncorrected gain $d_i\alpha-k_i$ is strictly positive on
**every** arc. Indeed $0<d_i<S$ and
$$
 u_i=\frac{d_i N-k_i S}{S}-\frac{d_i\Delta}{S}+e_i .
$$
The last two terms together have absolute value below $1/S$.
Coprimality of $S,N$ makes the numerator nonzero, so $u_i>0$
forces $d_i N-k_i S\ge1$. Removing $e_i$ still leaves positive gain.
Consequently $t_i>\varepsilon d_i$. On the return arc this gives
$$
 \frac{d_0}{S}<\frac{t_0}{S\varepsilon}
 <\frac{r+1}{6706}=: f_r.                                    \tag{3}
$$

For $t_i=1$ we have $d_i<1/\varepsilon<D+56Q$, so
$0\le\ell_i\le55$. In particular, if $K=197242$, **all** the
arcs have this form, $\sum\ell_i=263065$, and the return arc
uses at most $10{,}590{,}737$ odd inputs. More than 99.985 percent
of the odd visits must therefore lie strictly above $y$.

## 4. The contribution of one stretch to the drift

For $d$ consecutive odd visits $z_j\ge v>0$ in this period we have
$$
 \sum_{j=0}^{d-1}\frac{v}{z_j}\ \le\ 0.7218d+185.               \tag{4}
$$

To see this, split them into groups of $q=665$ odd visits with one
possible shorter remainder. In a full group, set
$\theta_j=\log_2(z_j/v)\ge0$ and $p=1054$. Then
$$
 \theta_j=\theta_0+j p/q-\text{integer}+\delta_j,\qquad
 0\le\delta_j\le q\alpha-p+\Delta<0.000064=:\eta .
$$
Here $q\alpha-p>0$ and the accumulated correction is at most
$\Delta$. Write $\{a\}$ for fractional part. The phases
$\phi_j=\{\theta_0+j p/q+\eta\}$ form a uniform translated grid
since $\gcd(p,q)=1$. Also $\phi_j\le\theta_j+\eta$, since
$\theta_j+\eta-\delta_j\ge0$ and has fractional part $\phi_j$.
Thus
$$
 \sum_{j=0}^{q-1}2^{-\theta_j}
 \le 2^\eta\sum_{j=0}^{q-1}2^{-j/q}
 =\frac{2^\eta}{2(1-2^{-1/q})}<0.7218q.
$$
Each leftover term is at most 1 and there are at most 664 of them.
Their excess over the linear bound is below 185, proving (4).

## 5. Accounting for the rising starts

Every odd input on arc $i\ge1$ is at least $x_i$.
Set $A_i=\log_2(x_i/y)$ and let $F(a)=1-2^{-a}$.
The intervals $[A_i,A_i+u_i]$ for $i\ge1$, together with
$[0,u_0]$, partition $[0,1]$ up to shared endpoints.

Keep only the intervals with $i\ge1$ and $t_i=1$. The omitted
length is at most $(2r+1)/Q$. Indeed $u_i<t_i/Q$ and
$\sum_{t_i\ge2} t_i\le 2\sum(t_i-1)=2r$, with at most one extra
unit for the return arc. On each retained interval $u_i<1/Q$
and $d_i\ge D$. Since $0\le F\le1/2$ and $F$ is 1-Lipschitz
on $[0,1]$, we obtain

$$
 \begin{aligned}
 \sum_{i=1}^K d_i F(A_i)
 &\ge DQ\sum_{\rm retained} u_i F(A_i)\\
 &\ge DQ\left(\int_0^1 F(a)\,da-\frac{2r+1}{2Q}-\frac1Q\right)
 >S L_r,\\
 L_r&=\frac{DQ}{S}\left(0.27865-\frac{2r+3}{2Q}\right).
 \end{aligned}                                                \tag{5}
$$
The integral equals $1-1/(2\ln2)>0.27865$.

Finally put $\rho=B/y\le1$. Apply (4) with baseline $B$ on the
return arc and $x_i$ on each other arc. On these latter arcs
$B/x_i=\rho(1-F(A_i))$. Summing over all the odd inputs of the
cycle and using (3) and (5) gives

$$
 \begin{aligned}
 0.54174
 &<\frac{3B\ln2\,\Delta}{S}
 \le\frac1S\sum_{x\ {\rm odd}}\frac{B}{x}\\
 &\le 0.7218\big[f_r+\rho(1-f_r-L_r)\big]
     +\frac{185\cdot197243}{S}.
 \end{aligned}                                                \tag{6}
$$

The first line uses the exact drift and $\ln(1+u)\le u$.
For fixed $\rho\in[0,1]$ the last expression increases with $r$.
To verify a table row with minimum count $K_*$ and landing limit
$R B$, substitute $r=197242-K_*$ and $\rho=1/R$ in (6).
The coefficient of $\rho$ is positive at this $r$ and the
inequality fails there. Thus $K\ge K_*$ implies $y<R B$.

## Reproduction

From the project root run

~~~bash
python3 experiments/drop_landing_cap.py
~~~

The checker uses integer and rational arithmetic only. It bounds
$\ln2,\ln3$ by summing the series for twice the inverse hyperbolic
tangent with a geometric bound on the tail. It verifies the arc
constants, the grid estimate and every landing cutoff. It does
not simulate a hypothetical period.
