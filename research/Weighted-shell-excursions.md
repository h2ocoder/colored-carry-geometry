# A weighted count of excursions above the first ternary shell

15 December 2026. Paper argument for the ordinary shortened Collatz map. The [integer certificate](../experiments/cycle_weight.py) checks the constants and finite run counts. No Lean verification or literature priority is claimed.

## Result

Suppose primitive positive integer cycles have periods $n$ tending to infinity. Let $L$ be the minimum, $s$ the number of odd inputs, $D=2^n-3^s$, and

$$
F=\sum_{k=0}^{s-1}3^{s-1-k}2^{\lfloor kn/s\rfloor}.
$$

Then the following asymptotic restriction holds on every such family.

$$
\boxed{\displaystyle
\limsup\frac{L}{F/D}
\ \le\ 1-\frac{97\ln 3}{3000}
\ <\ 0.9645.}
$$

The denominator $F/D$ is the classical mechanical extremal minimum for the clock $(n,s)$, as in Halbeisen and Hungerbühler, [Optimal bounds for the length of rational Collatz cycles](https://www.math.ch/norbert.hungerbuehler/publications/Optimal_bounds_for_the_length_of_rational_Collatz_cycles.pdf) (1997). The proof gives a gap of more than 3.55 percent in the limit. It does not exclude cycles below this threshold or provide a finite period cutoff.

We use a published estimate for two logarithms in §1 and give a separate version using only the earlier Lagarias bound. The principal counting step in §§3–4 estimates how much reciprocal mass a word loses when an orbit moves to higher shells. The first three positions of each excursion restrict both its geometric cost and its parity choices.

## 1. Clock size

Let $a_i=x_i\bmod 2$ and $x_{i+1}=(3^{a_i}x_i+a_i)/2$, with cyclic indexing. The $n$ inputs are distinct. Along a family with $n\to\infty$, also $L\to\infty$, since each bounded minimum can occur on at most one primitive cycle. Set

$$
p=\log_3 2,\qquad C=n\ln 2-s\ln 3
=\sum_{i:a_i=1}\ln(1+1/(3x_i)).
$$

This follows by multiplying the ratios of successive states. Hence $0<C\le s/(3L)$, $s/n\to p$, and $C/s\to0$.

Bondareva, Luchin and Salikhov, [Chebyshevskii Sb. 19:1 (2018), 15–25](https://www.mathnet.ru/eng/cheb619), [Theorem 1, p. 18](https://m.mathnet.ru/links/79505d0269e906a6bf62eae1d2929560/cheb619.pdf), DOI 10.22405/2226-8383-2018-19-1-15-25, give

$$
|h_1\ln2+h_2\ln3+h|>H^{-4.116201},
\qquad H=\max(|h_1|,|h_2|)
$$

for integer coefficients with sufficiently large $H$. Apply their **linear form theorem** with $(h_1,h_2,h)=(n,-s,0)$. Their scalar corollary about the irrationality measure of $\ln3$ alone would be insufficient. It follows that $L<n^{5.116201}/3$ eventually. In the argument below we may take

$$
\limsup\frac{\log L}{\log n}\le A=5.116201.
$$

Alternatively, Lagarias, [Ternary expansions of powers of 2](https://deepblue.lib.umich.edu/bitstream/handle/2027.42/135390/jlms0562.pdf?sequence=1) (2009), Lemma 2.2(i), implies $C\ge(\ln3)n^{-13.3}/1200$, giving the weaker choice $A=14.3$.

## 2. Reciprocal loss relative to the mechanical value

Write $\tau=C/s$. Direct summation gives

$$
\frac FD=\frac{1}{3(e^\tau-1)}
\frac{\sum_{k<s}e^{k\tau}2^{-\{kn/s\}}}{\sum_{k<s}e^{k\tau}}.
$$

The weighted average tends to $\int_0^1 2^{-t}\,dt=1/(2\ln2)$. Here is a short justification. For fixed integer $d\ne0$, the absolute value of the corresponding normalized Fourier coefficient of the weights on $\{kn/s\}$ is bounded by

$$
\frac{(e^\tau-1)(e^C+1)}
{|e^{\tau+2\pi\mathrm{i}dn/s}-1|(e^C-1)}.
$$

The denominator factor in absolute values stays away from zero since $n/s\to1/p$ is irrational. The remaining ratio is $O(\tau+1/s)$, using $e^C-1\ge C$. Thus the probability measures converge to uniform measure by trigonometric approximation. The one jump of the integrand has zero limiting mass. Consequently

$$
\frac Cn\frac FD\longrightarrow\frac{1}{6\ln3}.
\tag{1}
$$

Define the shell and phase **relative to the minimum** by

$$
h_i=\lfloor\log_3(x_i/L)\rfloor,\qquad
\theta_i=\{\log_3(x_i/L)\},\qquad
c_i=3^{1-\theta_i},\qquad m_i=1_{\theta_i<p}.
$$

We have $h_i\ge0$, $1<c_i\le3$, and the exact rule

$$
h_{i+1}-h_i=a_i-m_i.
\tag{2}
$$

Indeed an even step crosses down exactly when $x_i<2L3^{h_i}$, and an odd step crosses up exactly when $x_i\ge 2L3^{h_i}$, by integrality. Also

$$
\theta_{i+1}=\theta_i-p+\epsilon_i\bmod1,\qquad
0\le\epsilon_i=\frac{a_i\ln(1+1/(3x_i))}{\ln3}\le\frac1{3L\ln3}.
$$

The phase distribution over the cycle tends to uniform. For each fixed nonzero Fourier mode $d$ its average times $1-e^{-2\pi\mathrm{i}dp}$ is $O_d(1/L)$ by cyclic reindexing. Thus the mean of $3^{-\theta_i}$ tends to $2/(3\ln3)$.

Put $R=\sum_i1/x_i$, $O=\sum_{a_i=1}1/x_i$. Summing $1/x_{i+1}-1/x_i$ around the cycle gives $R-O=\sum_{a_i=1}(x_i+1)/(x_i(3x_i+1))\ge O/3$. In particular $C\le O/3\le R/4$. Define

$$
W=\sum_i c_i1_{h_i>0},\qquad J=\#\{i:h_i\ge2\}.
$$

At each positive shell $3^{-\theta_i}-L/x_i=3^{-\theta_i}(1-3^{-h_i})$ is at least $2c_i/9$. At shell two or higher the loss is at least $8c_i/27$, giving an extra $2/27$ or more. Together with (1),

$$
\frac L{F/D}
\le 1-\frac{\ln3}{3n}(W+J/3)+o(1).
\tag{3}
$$

This extra allowance for visits to shell two or higher will cover all starts discarded in the word count.

## 3. Counting short parity windows by weighted excursions

Take $\ell=\lceil\log_2(9L)\rceil$. The $n-J$ starting states with $h_i\in\{0,1\}$ belong to $[L,9L)$. Their cyclic length-$\ell$ parity words are distinct. Equal words give $2^\ell(x_{i+\ell}-x_{j+\ell})=3^b(x_i-x_j)$ for their common odd count $b$, impossible for a nonzero difference of magnitude less than $2^\ell$. Use the weight

$$
W_i=\sum_{j=0}^{\ell-1}c_{i+j}1_{h_{i+j}>0}
$$

and choose $0<z<1/2$. We will show that

$$
\sum_{i:h_i\le1}z^{W_i}\ \le\ 2^{\ell(P(z)+o(1))}.
\tag{4}
$$

The explicit function $P$ is given below. All errors are uniform in the start.

### Phase encoding

Use local window indices starting at zero. Record the initial shell, the integer $\lfloor\ell\theta_0\rfloor$, and the actual bits $m_j$ up to $j=\ell+1$. With $v=\lfloor\ell\theta_0\rfloor/\ell$, the ideal orbit $\tilde\theta_j=\{v-jp\}$ satisfies

$$
\operatorname{dist}_{\mathbb R/\mathbb Z}(\theta_j,\tilde\theta_j)
\le 1/\ell+(\ell+1)/(3L\ln3)=o(1).
$$

An irrational rotation of length $\ell$ is equidistributed uniformly over its starting phase. This follows by bounding each nonconstant normalized Fourier sum by $2/(\ell|1-e^{2\pi\mathrm{i}dp}|)$ and approximating interval indicators from above and below. In particular, the number of visits in shrinking neighborhoods of any fixed finite set of endpoints is $o(\ell)$. Thus $m_j$ differs from $1_{\tilde\theta_j<p}$ in $o(\ell)$ positions and there are at most $2^{o(\ell)}$ recorded codes, by the binomial bound for a vanishing fraction of changed bits. Moreover $\sum_{j<\ell}|c_j-\tilde c_j|=o(\ell)$ with $\tilde c_j=3^{1-\tilde\theta_j}$, allowing for the jump at zero. We may use the ideal costs in the weight at a factor $2^{o(\ell)}$.

### Counting runs for a fixed code

A run is a maximal sequence of consecutive positive $h_j$ within the window. A complete run has a zero shell on each side inside the window. The remaining runs touch an end. Each end fragment of length $k$ has at most $2^k$ choices of outgoing bits from its high positions, with total weight per choice at most $z^k$. Sum the two fragment lengths at cost at most $(1-2z)^{-2}$, counting an all-high window once as a leading fragment. For every interior zero position its bit is forced by (2) and the next shell. Allow a factor of two for the final outgoing bit if it starts in shell zero.

A complete run beginning at $j$ must have $m_{j-1}=0$, and it starts in shell one. The exit bit is forced. Except at $o(\ell)$ possible start positions the ideal threshold bits agree with the actual ones throughout $j-1,\ldots,j+2$. At exceptional starts simply allow total weight at most $\sum_{k\ge1}(2z)^k$ for a run, contributing a bounded factor per position. Exact phase endpoints can also be included among the exceptions.

At an ordinary possible entry, $u=\tilde c_j\in(2,3)$ and $\tilde c_{j+1}=2u/3$. This follows by rotating from $\tilde\theta_{j-1}\ge p$, and $m_j=1$ since $1-p<p$. Thus a run of length at least two has a forced first continuation in shell one. The next two threshold bits follow from the rotation.

| Range of $u$ | $(m_j,m_{j+1},m_{j+2})$ | $\tilde c_{j+2}$ | Possible counts at lengths 1, 2, 3 | Upper bound at $k\ge4$ |
|---|---|---|---|---|
| $(2,9/4)$ | $(1,0,1)$ | $4u/3$ | $1,0,1$ | $2^{k-2}$ |
| $(9/4,3)$ | $(1,1,0)$ | $4u/9$ | $1,1,0$ | $2^{k-3}$ |

In the first row a run cannot exit at the second position. To exit at the third it has to stay in shell one at the second. In the second row the first two continuations of any run reaching the third position are forced, and the third position cannot exit. For longer runs allow both parity choices on each remaining internal step and count only one choice of exit.

For $k\ge4$, the first three high positions cost $3u$ in the first row and $19u/9$ in the second. Every further high position costs at least one. Summing the table with these weights bounds the contribution of one complete run at a given possible start by

$$
B_z(u)=
\begin{cases}
z^u+\left(1+\dfrac{4z}{1-2z}\right) z^{3u}, & 2<u<9/4,\\[4pt]
z^u+z^{5u/3}+\dfrac{2z}{1-2z} z^{19u/9}, &9/4<u<3.
\end{cases}
$$

Allowing no run contributes one more. Multiplying these factors over all eligible positions gives an upper bound, since dropping disjointness restrictions adds only nonnegative terms. An actual parity word is recovered from its run starts, lengths, high-position choices, code and final bit. The estimate uses no independence assumption and includes the cost of every high input within the window.

Uniform equidistribution of the ideal phase maps the entry arc to the measure $du/(u\ln3)$ on $(2,3)$. The logarithm of the product, divided by $\ell$, therefore tends to

$$
P(z)=\frac1{\ln2\,\ln3}\int_2^3\frac{\ln(1+B_z(u))}{u}\,du.
\tag{5}
$$

The bounded jumps cause no issue by interval approximation. The end fragments, exceptional entries and codes cost $2^{o(\ell)}$ in total. This proves (4).

## 4. Charging and certified constants

Let $0<r\le1/3$ and suppose

$$
A\,[P(z)+r\log_2(1/z)]<1.
\tag{6}
$$

By (4), the number of eligible starts with $W_i\le r\ell$ is at most $2^{\ell(P(z)+r\log_2(1/z)+o(1))}=o(n)$, using $\limsup\ell/\log_2 n\le A$. The cyclic sum of all the $W_i$ is exactly $\ell W$, whence

$$
W\ge r(n-J)-o(n),\qquad W+J/3\ge rn-o(n).
$$

Substitution in (3) proves the stated inequality with $r=0.097$. The estimates below are upper bounds, rounded upward.

| Exponent $A$ | $z$ | $r$ | $P(z)$ | Left side of (6) | $\limsup L/(F/D)$ |
|---|---|---|---|---|---|
| 5.116201 | 0.35 | 0.097 | 0.047942440 | 0.996922654 | 0.964478203 |
| 14.3 | 0.22 | 0.025 | 0.014464226 | 0.987770215 | 0.990844898 |
| 3, conditional | 0.40 | 0.195 | 0.074235569 | 0.996034641 | 0.928590202 |

The last row illustrates sensitivity to the height exponent. It requires the additional input $\limsup\log L/\log n\le3$. The main bound uses only the published 2018 estimate.

Run `python3 experiments/cycle_weight.py` from the repository root. The certificate checks all 2,050 combinations of the two threshold prefixes and their binary extensions through length 12. It then bounds (5) by a left sum over 512 equal subintervals with a grid boundary at $9/4$, using the right limit at that boundary. On each side the integrand decreases. For $b\ge0$, $\ln(1+b)\le b-b^2/2+b^3/3$ and this polynomial is increasing. The script bounds logarithms by the positive atanh series with a geometric remainder and bounds $z^a$ from above by reciprocating a downward-rounded partial sum for $\exp(a\ln(1/z))$. All certificate comparisons use rational arithmetic. The argument for all run lengths, the external logarithm estimate and the asymptotic steps are mathematical inputs beyond these finite checks.

