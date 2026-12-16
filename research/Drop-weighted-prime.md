# Two overlapping first drops forced to share a factor of four

[Exact checks](../experiments/drop_weighted_prime.py) ·
[The first-drop tree](Drop-landing-tree.md) ·
[Counting excursions](Cycle-excursion-cost.md)

Suppose a positive integer Collatz cycle has minimum $m\ge2^{71}$
and least period counts
$$
  (S,N)=j(72057431991,114208327604),\qquad j\ge1,
$$
where $S$ counts odd inputs and $N$ counts halvings. Use the
shortened steps $(3x+1)/2$ at odd inputs and $x/2$ at even inputs.
A first drop stops at the first later value strictly below its
start. Every visit except the minimum has a first drop.

**Theorem.** Put $a=\lfloor(4m-1)/3\rfloor$. Call a visit in
$[m,a)$ a band visit. Let $K_y$ count the starts **in this band**
whose first drops end at the occurrence $y$. Then
$$
 \boxed{
   \#\{y<a:K_y\ge2\}>S/15000,\qquad
   \sum_{y<a}(K_y-1)_+>S/151 .
 }
$$
At every counted destination all the indicated distances are
divisible by **four**. For $j=1$ this gives at least 4,803,829
different destinations and 477,201,537 excess starts. Other
starts outside the band may also land there.

The reason for choosing the band is elementary. If $x<a$, then
$x$ is odd, since halving an even $x<2m$ violates minimality.
Also $(3x+1)/2<2m$, so this next value must itself be odd. Thus
**every band visit is $3\bmod4$**. It remains to force enough
first drops to meet inside the band.

Sections 1–2 give a short proof of at least one meeting without
the excursion count. Sections 3–4 prove the two frequency bounds.
The argument is conditional on the stated period and minimum.
It neither forces a common odd prime nor proves that such a
cycle exists.

## 1. A narrow band cannot be empty except for the minimum

Put $\alpha=\log_2 3$, $\beta=\alpha-1$ and
$\mu=(N/S)\ln2-\ln3$. Use successive odd inputs $x_i$ and write
$2^{e_i}x_{i+1}=3x_i+1$, with $e_i\ge1$. Define
$$
 \log_2(x_i/a)=z_i+\phi_i,\qquad z_i\in\mathbb Z,\quad
 0\le\phi_i<1,\qquad z_i\ge-1.
$$
The band is exactly the set $z_i=-1$. Write $L$ for its size
and $f=L/S$. Multiplying the odd step equations gives
$$
 \frac1S\sum_i\frac m{x_i}>3m\mu\ge3\cdot2^{71}\mu>0.54174 .
$$
The first inequality uses $\ln(1+t)<t$ for $t>0$ and the last
is checked by rational log bounds. Consequently $m<2^{72}$.
Since $a\ge4m/3-2$, the same argument gives
$$
 \frac1S\sum_i\frac a{x_i}>0.72231.                              \tag{1}
$$

The [phase grid estimate](Drop-landing-tree.md#5-from-the-cycle-product-to-even-distances)
works for this origin too. In detail, every window of $q=190537$
odd visits has phases
$$
 \phi_i=\{c+i(301994/q)+\eta_i\},\qquad
 |\eta_i|<10^{-6},\qquad 0\le i<q .
$$
Indeed the log correction per step is
$\delta_i=\log_2(1+1/(3x_i))<1/(2m)$ and
$|q\alpha-301994|+q/(2m)<10^{-6}$. Shifting the regular grid
forward by $10^{-6}$ puts each shifted phase at most
$2\cdot10^{-6}$ above the corresponding actual phase, allowing
wraparound, which can only lower the shifted phase. The shifted
grid in increasing order is at least $i/q$ term by term.
Sum the geometric series and average over cyclic windows to get
$$
 \frac1S\sum_i2^{-\phi_i}
 \le\frac{2^{2\cdot10^{-6}}}{2q(1-2^{-1/q})}<0.72136 .           \tag{2}
$$
Outside the band $a/x_i\le2^{-\phi_i}$. In the band the surplus
is $2^{-\phi_i}=a/(2x_i)\le2/3$. Thus (1)–(2) give
$f>0.001425$.

## 2. Why at least two distances must meet

Cut the band list just after $m$, ending at the next occurrence
of $m$. If the list ever rises from $x$ to a larger entry,
consider the first later band entry $y<x$. This is the true
first drop of $x$, as every visit outside the band exceeds $x$.
The smallest intervening band entry also first drops at $y$.
Thus absence of a double landing forces the entire list to
decrease strictly.

For successive band entries at logarithmic heights
$t=\log_2(x/m)$ and $t'=\log_2(x'/m)$ write
$$
 w=t'-t=d\alpha-k+\delta,\qquad 0<\delta<d/(2m),                \tag{3}
$$
where $d$ counts odd inputs and $k$ counts halvings on the arc.
All heights belong to $[0,H)$ with $H=0.41504>2-\alpha$.
For a decrease the integer $1054d-665k$ is negative, since
$0<665\alpha-1054<0.000063$. Hence
$$
  1\le665(t-t')+(665\alpha-1054)d+665\delta.
$$
If the whole list decreased, summing would give
$L-1<665H+0.000064 S$, contradicting §1. This proves at
least one band landing with two band starts.

## 3. More than 5.27% of the visits are in the band

Here we strengthen §1 using the
[excursion code](Cycle-excursion-cost.md), §§1–3.
We describe the changes explicitly. Write
$u_i=\max(0,z_i)$ and
$$
 P_i=2^{-\phi_i}(1-2^{-u_i}),\qquad
 \overline P=\frac1S\sum_i P_i.
$$
This charges for visits above the first interval $[a,2a)$
and makes no charge for band visits. By (1) and (2),
$$
                \overline P<\tfrac23 f-0.00095.                \tag{4}
$$

In the shifted coordinates the carry and exponent still obey
$$
 \phi_i=\phi_{i-1}+\beta+\delta_{i-1}-c_i,\qquad
 c_i=[\phi_i<\beta],\qquad
 e_{i-1}=1+c_i+z_{i-1}-z_i .
$$
Indeed the upper boundary $a\,2^{z_{i-1}+1}$ is an integer
even when $z_{i-1}=-1$. Therefore adding $1/3$ to $x_{i-1}$
cannot reach it. In particular $0\le u_i\le u_{i-1}+c_i$.
The fraction of zero carries is exactly $2-N/S<0.41504$.
Crucially, **a band arrival always has zero carry**, because
$\phi_i=\log_2(2x_i/a)\ge\log_2(3/2)$ in the band.

For clarity, the following are the description and the probability
assignment used to count distinct paths. All code costs are
negative base-two logarithms of probabilities. Call visits with
$z_i\le1$ eligible and write $g$ for their fraction. For each
eligible endpoint begin at the 42nd preceding eligible visit
and describe the path forward to that endpoint. A path stops on
reaching 42 new eligible visits. Repetitions around the period
are allowed. Every transition is used exactly 42 times across
these descriptions by counting gaps between eligible visits.

* Send the initial label in $\{-1,0,1\}$ at cost $\log_2 3$.
  At the beginning of each piece of $J=2^{20}$ transitions,
  including the last possibly shorter piece, send the current
  phase bin among 128 equal half-open bins at cost 7.
* At each step predict the arriving phase by rotating the last
  bin forward by the accumulated ideal rotation and enlarging it
  forward by $2^{-72}$ per elapsed step. Its width is below
  $1/125$. Give equal probability to possible carries. Report
  $u_i$ by the weights described below.
* **Only at zero carry**, report whether $z_i=-1$, using
  probability $1/8$ for yes and $7/8$ for no. This extra bit of
  information distinguishes the band from label zero. Across
  one period its total cost divided by $S$ is at most
  $0.41504\log_2(8/7)+f\log_2 7$. Unused combinations of
  reports cause no problem for an upper bound on total probability.

The descriptions determine all true labels and exponents and
the stopping time. Distinct eligible endpoints have distinct
descriptions. Indeed equal descriptions put the last phases
within $1/125$ as ordinary real numbers by the common last
bin and identical carries. With the same last label and values
below $4a$, their difference is less than
$4a(\ln2)/125<a/40$. Subtracting the common exponent equations
of length $T\ge42$ forces distinct odd endpoints to differ
by at least $2\cdot3^T\ge a/40$, since $a<4\cdot2^{72}/3$.
This is a contradiction.

For the label probabilities use the reciprocal-loss calculation
of the cited code with $\lambda=8$ and $b=1.3$. Specifically,
for a prediction arc $I_i$ and proposed label $v$ put
$$
 p_i(v)=(1-2^{-v})\inf_{\phi\in I_i}2^{-\phi}.
$$
Give $0\le v\le u_{i-1}+c_i$ probability proportional to
$$
             b^{v-u_{i-1}}2^{-8p_i(v)+0.8[v\ge2]} .
$$
The mean upper bound on the carry cost plus the log normalizer
plus $7/J$ is $U=0.15058$. This uses the same 665-phase
intervals as [the earlier finite estimate](Cycle-excursion-cost.md#3-finite-estimates-for-the-probabilities)
with the new parameters. Those intervals depend only on phase
increments, so translating the origin preserves them. The checker
reruns the rounded integer calculation. The bounds apply to each
arrival independently of where its description began. The
terms $(u_{i-1}-u_i)\log_2 b$ cancel around the cycle.

The descriptions are prefix-free, so their probabilities sum
to at most one. The arithmetic-geometric mean inequality bounds
their total cost below by $gS\log_2(gS)$. Summing the upper
charges and using $p_i(u_i)\le P_i$ gives
$$
 \begin{aligned}
 8\overline P\ge{}&
   g\frac{\log_2 S-7-\log_2 3}{42}
   +\frac{g\log_2 g}{42}+0.8(1-g)\\
   &{}-U-0.41504\log_2(8/7)-f\log_2 7 .
 \end{aligned}                                                  \tag{5}
$$
As $S>2^{36}$ and $g\log_2 g\ge-(1-g)/\ln2$, the first line
exceeds $27.415/42$. Using (4) and the rational bounds
$\log_2(8/7)<0.19265$, $\log_2 7<2.80736$ now yields
$$
                             f>0.0527.                          \tag{6}
$$

## 4. Counting the meetings

Include the cyclic edge out of $m$ in the band list. Let $R$
count its rises. Between consecutive band entries the later
one receives a band first drop precisely when the arc is
descending. In fact a descending arc contributes the immediately
preceding entry, while a rising arc prevents every earlier larger
entry from surviving to that landing. Thus there are $L-R$
occupied band destinations. The $L-1$ nonminimum band starts
all first drop inside the band. In particular
$$
                        \sum_{y<a}(K_y-1)_+=R-1.                 \tag{7}
$$

For each of the $L$ arcs define the integer
$$
 I=1+19d-12k=1+12w-(12\alpha-19)d-12\delta .
$$
On a decrease $I\le0$. On a rise from $t$, we have
$I<1+12(H-t)$, so $I\le5$. Also $I\ge h$ for $1\le h\le5$
requires $t<H_h=H-(h-1)/12$. Summing the integers around
the cycle and using $12N/S-19<0.01956$ gives
$$
 L-0.01956S<\sum I\le5R .                                       \tag{8}
$$
By (6) and $S\ge72057431991$, this proves $R-1>S/151$.

It remains to ensure the rises do not all feed just a few
destinations. Mark the $B$ band entries with $K_y\ge2$. We
know $B\ge1$. Split the cyclic band list into $B$ stretches,
each beginning at a mark and ending immediately before the
next mark.

**The origins of rises within any one stretch are strictly
increasing.** Indeed if a rise begins at $x$, every later entry
in the stretch must exceed $x$. Otherwise the first smaller
entry and the smallest intervening entry would give the double
landing of §2 strictly after the initial mark, a contradiction.
Include the last entry of a stretch if it begins a rise across
the boundary.

For each $h$ count rise origins below $H_h$ separately in
each stretch. Between any two consecutive such origins the
change $w$ in (3) is positive. Since
$306/(2m)<485-306\alpha<0.001475$, the integer
$$
      485d-306k=306w+(485-306\alpha)d-306\delta
$$
is positive. Consequently $1\le306w+0.001475d$.
The changes telescope to at most $H_h$ within each stretch,
and for this fixed $h$ the arcs use at most $S$ odd inputs
altogether. Allowing one first origin per stretch gives
at most $(1+306H_h)B+0.001475 S$ such rises.

Each positive integer $I$ in (8) contributes one to each of
the first $I$ layers. Summing the five bounds gives
$$
 L-0.01956 S<
       \left(5+306(5H-10/12)\right)B+5\cdot0.001475 S .
$$
Together with (6) this gives $B>S/15000$ as claimed.

## Checks

Run the following with Python 3.10 or later and assertions
enabled. The script checks the phase, log and entropy bounds
by integer or rational arithmetic, then tests the counting
identities on finite cyclic lists.

~~~bash
python3 experiments/drop_weighted_prime.py
~~~
