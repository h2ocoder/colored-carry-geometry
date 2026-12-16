# Power-length runs of canonical zero lifts

16 December 2026 · [Paired switches](Drop-switch-lifts.md) ·
[Close completions](Drop-close-completions.md) ·
[Weighted restrictions in the other direction](Drop-weighted-windows.md)

**Theorem.** There is an absolute $\sigma>0$ such that at every
sufficiently large even depth $D$, some capped binary exterior has
$\gg D^\sigma$ consecutive canonical zero lifts ending at $D$.
One can take the least representative $m$ to satisfy
$$
  2^{-D^\sigma/2-O(1)} < m/M < 2^{-D^\sigma/2+O(1)},             \tag{1}
$$
where $M$ includes the last extra opening and closing. The same
representative works throughout the run with or without those extra
pieces. All conclusions of the close completion theorem hold with
this run length, including uniqueness throughout the run. Counts
can depend on the example. The constructed cycle is rational and
fails integer continuation.

This improves the logarithmic run in the switch proof. The exponent
given below is extremely small. In particular it gives neither a
positive fraction of the depth nor a saving $m<M^{1-c}$ for fixed
$c>0$.

## 1. A short interval that distinguishes every frequency

Use the switches numbered from the inside out and write
$\theta_i=x_i+y_i$ in the circle. We recall the exact inputs from
[§§1–2](Drop-switch-lifts.md). For consecutive indices,
$$
 b x_{i+1}=a x_i,\quad d y_{i+1}=c y_i,\quad
 (a,b,c,d)\in\{(3^{10},2^{13},2^{25},3^{14}),
                 (3^{20},2^{26},2^{47},3^{26})\}.
$$
There are $\asymp D$ indices. The order of $x_i$ is $2^{e_i}$
with $13i-5\le e_i\le26i-5$. Let $T$ be the product of the two
absolute determinants $|ad-bc|$, and take
$$
 \eta=1/(2\max(a+b)),\qquad
 \epsilon=\eta/(2T\max(bd+bc)).
$$
If $\|h\theta_j\|<\epsilon$ at two consecutive indices, then
$\|Th x_j\|<\eta$ at the first by eliminating $y$. On a run of
such indices the centered values of $Th x_j$ up to the penultimate
obey $b v_{j+1}=a v_j$ over the reals, growing by a factor over
two in magnitude unless zero.

Let $s$ be a large integer, $H=2^s$, $w=8s$. **In each available
interval $[i,30i]$ with $i\ge32(s+\lceil\log_2 T\rceil+1)$,
there is a single window of $w$ consecutive indices on which every
$1\le h\le H$ has some $\|h\theta_j\|\ge\epsilon$.**
The window is common to all $h$. This quantifier is essential.

Indeed, suppose each such window starting at $j$ admits a possibly
different $h_j$ that stays below the threshold throughout it.
The real expansion just proved gives
$\|T h_j x_j\|\le 2^{-(w-2)}$. Thus $T x_j$ is within
$\xi=2^{-(w-2)}$ of a rational $r_j$ in the circle with denominator
at most $H$. Adjacent approximants satisfy
$$
             b r_{j+1}=a r_j\pmod1 .
$$
Otherwise the distance from equality is at least $H^{-2}$, but it
is at most $(a+b)\xi<H^{-2}$. The centered errors $T x_j-r_j$
therefore expand exactly by $a/b>2$ over the reals. At $j=i$
the error is nonzero, since $T x_i$ has order greater than $H$.
Its magnitude is at least $1/(H2^{26i})$ by rational separation.
There are $29i-w+1$ transitions of the window start, so the last
error would exceed one. This proves the claim. In particular we
did not need the denominators $h_j$ to stay fixed.

## 2. Paying for all frequencies simultaneously

Set $\sigma=\epsilon^2/128$ and $s=\lfloor D^\sigma\rfloor$.
Start at the first permitted $i$ and repeatedly multiply it by 31.
This gives $J\ge(\ln D)/8$ disjoint intervals as above for large
$D$, since $\sigma<1/2$ and $1/(2\ln31)>1/8$. Keep one common
window $I_\nu$ from each.

Give all switch vectors equal mass. The absolute Fourier coefficient
at $h$ of the normalized representatives is
$\prod_i|\cos(\pi h\theta_i)|$. Let $P_\nu(h)$ denote the product
restricted to $I_\nu$. We bound the **sum** of these coefficients,
because a pointwise power saving in $D$ alone cannot pay for $2^s$
frequencies.

Code each $0\le h\le H$ on one window by the $w$ bins of
$h\theta_j$. Use a central bin $\|x\|<\epsilon/4$ and a fixed
number $B$ of other bins of diameter less than $\epsilon$. No
two codes agree: subtracting the frequencies would contradict
the common window property. Zero has the all-central code.
Every noncentral letter contributes at most
$\rho=\cos(\pi\epsilon/4)\le\exp(-\epsilon^2/8)$, using
$\cos x\le e^{-x^2/2}$ on $[0,\pi/2)$.
Summing over all nonzero codes, even those never attained, yields
$$
 \sum_{h=1}^H P_\nu(h)^J
 \le (1+B\rho^J)^w-1=o(1).
$$
Indeed $w=O(D^\sigma)$ and $\rho^J\le D^{-2\sigma}$.
Hölder's inequality on the frequency variable now gives
$$
 \sum_{h=1}^H |\widehat\mu(h)|
 \le\prod_{\nu=1}^J\left(\sum_{h=1}^H P_\nu(h)^J\right)^{1/J}
 \le (1+B\rho^J)^w-1 .
$$
The windows need not be statistically independent. Independence
was used only for the freely chosen switches in the product formula.

## 3. Returning to integer representatives

As in the [kernel argument](Drop-switch-lifts.md), the mean of
$H^{-1}|\sum_{k=0}^{H-1}\exp(2\pi i k(x-t))|^2$ differs from
one by $o(1)$ uniformly in $t$. At distance at least $H^{-1/2}$
it is at most $1/4$ pointwise. Centering at $2H^{-1/2}$ proves
$H^{-1/2}<m/M<3H^{-1/2}$. For
$L=\lfloor s/(4\log_2 209952)\rfloor$, the plain modulus at
depth $D-L$ exceeds $m$ since $36H^{-1/4}<1$ eventually.
This proves (1) and the lift assertion.

The [completion proof](Drop-close-completions.md) needs only the
specified exterior, both final congruences, $\log m=\Theta(D)$,
and $m$ below each modulus in the run. All hold here, so the
same construction applies without altering its choice of drift.
The count selection still follows the switches. A global
incompatibility argument would have to deal with longer-range
conditions or the exact discrete offset.
