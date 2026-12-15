# Three surviving residues represent every allowed product at the average order

[Parity words and Fourier estimates](Power-descent-fourier.md) · [Three simultaneous paths](Three-product-control.md) · [Ratios of two survivors](Product-differences.md)

Let $T(x)=x/2$ at even inputs and $(3x+1)/2$ at odd inputs.
For $L\ge2$ let $W_L$ consist of the residues modulo $2^L$ for
which every prefix of the first $L$ input parities satisfies
$3^{S_j}>2^j$, where $S_j$ counts odd inputs up to that point.
Each such start stays strictly above its starting value through
step $L$. These are precisely the residues testable by the
positive slope condition. For starts at least $3^L$, this is
equivalent to no first drop through step $L$.

Every element of $W_L$ is 3 modulo 4 because the first two
inputs must be odd. Thus a product of three odd powers
of such elements is 3 modulo 4.

**Theorem.** For all $L\ge2$, all odd integers $c_1,c_2,c_3$
of either sign, and every $u\equiv3\pmod4$, the number of ordered
triples satisfying

$$
x_i\in W_L,\qquad
x_1^{c_1}x_2^{c_2}x_3^{c_3}\equiv u\pmod{2^L}
$$

is bounded above and below by absolute positive constants times

$$
\boxed{\quad |W_L|^3/2^{L-2}.\quad}                               \tag{1}
$$

This is the exact average over the $2^{L-2}$ possible targets.
The estimate gives constant factors, without asserting that
the ratio to the average tends to 1. Negative powers mean modular
inverses. For example, every allowed residue has the predicted
order of representations both as a product of three survivors
and as a ratio $xy/z$ of survivors.

The same conclusion holds for any number $n\ge3$ of odd powers,
with $u\equiv(-1)^n\pmod4$ and average $|W_L|^n/2^{L-2}$.
Simply fix the remaining $n-3$ entries and sum (1). In
particular, the constants need not grow with $n$. The threshold
three is sharp for a uniform statement. For two entries and
$u=1$, taking $c_1=1,c_2=-1$ gives $|W_L|$ representations,
exceeding the mean by the unbounded factor $2^{L-2}/|W_L|$.

## 1. Weights on shorter words

Write $G_l=(\mathbb Z/2^l\mathbb Z)^\times$ and let $P_L$ be the
uniform probability distribution on $W_L$. Its projection
$P_{L,l}$ to $G_l$ gives the probability of a length-$l$ prefix
under this distribution. Throughout this proof logarithms are
to base 2. Set

$$
t=1/\log 3,\quad h=-t\log t-(1-t)\log(1-t),\quad
q=t^2+(1-t)^2=0.5342852\ldots .
$$

For a word $w\in W_l$ with $s$ ones and $2\le l\le L$, we claim

$$
2^{-hl}\ll P_{L,l}(w)\ll
(1+l)^{5/2}\,t^s(1-t)^{l-s}.                                      \tag{2}
$$

The constants are absolute. For the lower bound append any word
in $W_{L-l}$ and use the [path count in §2](Power-descent-fourier.md),

$$
|W_m|\asymp 2^{hm}(1+m)^{-3/2},\qquad |W_0|=1 .
$$

For the upper bound, generate independent bits with probability
$t$ of one. If the current height is $y=s-tl\ge0$, let $Z_i$
denote the height after $i$ additional bits, with each bit
contributing its value minus $t$. Write $n=L-l$ and $R=t/(1-t)>1$.
A particular continuation to height $x$ has probability
$2^{-hn} R^{x-y}$. The number of valid continuations is at most

$$
C (1+y) R^y 2^{hn}(1+n)^{-3/2}.
$$

Indeed the chance of ending at any specified $x>0$ while staying
positive is at most $C(1+y)(1+x)(1+n)^{-3/2}$. This follows by
the same three-part argument as in the path count. Survive the
first third from $y$, survive the last third in reverse with
negated increments from $x$, and use the maximum binomial point
probability for the middle third. These factors are bounded by
$C(1+y)/\sqrt{1+n}$, $C(1+x)/\sqrt{1+n}$ and
$C/\sqrt{1+n}$, respectively, using the stopped-walk estimate
there. The endpoint heights are one unit apart, so the sum
weighted by $R^{-x}$ converges uniformly. Dividing the resulting
continuation count by $|W_L|$ proves (2), since
$1+y\le1+l$, $(1+L)/(1+n)\le1+l$ and
$2^{-hl}R^{s-tl}=t^s(1-t)^{l-s}$.

Squaring (2) and summing over all words, extending the
upper bound to all binary strings of length $l$, gives

$$
\sum_{w\in G_l} P_{L,l}(w)^2\ll (1+l)^5 q^l.                       \tag{3}
$$

## 2. Uniform decay of the third moment at high conductors

Write $\widehat P_L(\chi)=\sum_x P_L(x)\chi(x)$ for a
multiplicative character of $G_L$. If $2^l$ is its least
modulus, this is equally a transform of $P_{L,l}$.
For $l\ge2$ put $j=\lceil l/2\rceil$ and $Q=2^{l-j}$.

Split each length-$l$ word after $j$ decisions. For a given
number $s$ of ones in the prefix, let $A_s$ count all allowed
prefixes having this count. The weight $B_{s,v}$ of a full
length-$l$ word with that prefix and remaining word $v$ is
independent of which such prefix is used. Both the suffix
survival test and the count of further extensions to length
$L$ depend only on the height at the split and on $v$.
Assign weight zero for an illegal suffix.

The [character calculation in §3](Power-descent-fourier.md)
writes the character of a word with prefix $a$ and suffix $v$
as a unit complex row factor times

$$
\exp(2\pi i\, f_a b_v/Q).
$$

Here $b_v$ is the input residue of $v$ modulo $Q$, with no
repetitions as $v$ varies. For fixed $s$, the frequency $f_a$
is a fixed odd unit times the inverse of the prefix residue
modulo $Q$, with multiplicity at most $2^{2j-l}$.
Indeed the full residue has the form
$z_a+2^j3^{-s} b_v$ with odd $z_a$ distinct modulo $2^j$,
and the character on $1+2^j z$ has odd additive frequency
modulo $Q$.

The discrete Fourier matrix has Euclidean norm $\sqrt Q$.
Grouping equal rows and applying Cauchy–Schwarz over $s$ gives

$$
\begin{aligned}
|\widehat P_L(\chi)|
&\le 2^{j/2}\sum_s\sqrt{A_s\sum_v B_{s,v}^2}\\
&\le 2^{j/2}\sqrt{j+1}\,
       \left(\sum_w P_{L,l}(w)^2\right)^{1/2}.
\end{aligned}                                                      \tag{4}
$$

On the other hand orthogonality gives the sum of the squared
transforms over all characters factoring modulo $2^l$ as
$|G_l|\sum_w P_{L,l}(w)^2$. Multiplying this by the maximum
from (4) and using (3) yields

$$
\sum_{\operatorname{cond}(\chi)=2^l}|\widehat P_L(\chi)|^3
\ll (1+l)^8 2^{-\delta l},\qquad
\delta=-\tfrac32\log q-\tfrac54=0.106477\ldots .                  \tag{5}
$$

Indeed $|G_l|2^{j/2}\ll2^{5l/4}$, and the collision sum in
(3) occurs to power $3/2$. For any odd integer $c$, the map
$\chi\mapsto\chi^c$ permutes the characters of each exact conductor
since their orders are powers of 2. By Hölder, the same bound holds
for the sum of $\prod_{i=1}^3|\widehat P_L(\chi^{c_i})|$ over
that conductor.

Let $F_L(u)$ be $|G_L|$ times the probability of the desired
product residue for three independent draws from $P_L$.
Write $F_{L,k}(u)$ for the corresponding density after projection
to modulus $2^k$, normalized by $|G_k|$. Character inversion
and the sum of (5) over $l>k$ give

$$
|F_L(u)-F_{L,k}(u)|\ll (1+k)^8 2^{-\delta k}
\qquad(2\le k\le L).                                              \tag{6}
$$

In particular $F_L$ is uniformly bounded above. A lower bound
requires more than this estimate, since some projected densities
could in principle be very small.

## 3. Three surviving inputs with a prescribed product

We claim that for every $k\ge2$ and $u\equiv3\pmod4$, at least
$c\,2^{1.80 k}$ ordered triples satisfy

$$
x_i\in W_k,\qquad x_1^{c_1}x_2^{c_2}x_3^{c_3}
\equiv u\pmod{2^k},                                               \tag{7}
$$

with $c>0$ absolute for all odd signed powers. Begin at precision
two with all three residues 3 modulo 4. Each word starts 11,
with margin $2\log 3-2>1$. The product condition holds at this
precision, regardless of the odd powers.

At precision $j\ge2$, adding $2^j$ to any one input toggles
its decision at index $j$ counting from zero, by the parity
correspondence. This also toggles the product residue modulo
$2^{j+1}$, because

$$
(1+2^j x_i^{-1})^{c_i}\equiv1+2^j\pmod{2^{j+1}}
$$

for odd $x_i,c_i$. This holds for negative powers too since
$1+2^j$ is its own inverse at that precision. Hence the four lifts
preserving the required product have all four possible decision
vectors with one prescribed parity of the number of zeros.

This is the [three-entry control and count](Three-product-control.md#3-counting-simultaneous-delays).
When possible give all three a one. Otherwise rotate the single
compulsory zero among the three paths. No path ever loses more
than one unit relative to its initial margin, and every complete
cycle gains $2\log 3-3>0$ per path. Extra 111 decisions only help.
All margins thus exceed 200,000 after a bounded absolute number of
bits, as each path receives at least $2n/3-1$ ones in $n$
additional decisions.

After that, use distinct streams of decision vectors for the two
parities. In each block of 60,000 symbols in the even-zero stream,
take 26,790 copies of 111 and 11,070 copies of each vector with
two zeros. In the odd-zero stream take 18,930 copies of each
vector with one zero and 3,210 copies of 000. Each full block
gives each path 37,860 ones, with $3^{37860}>2^{60000}$.
The two incomplete blocks can cost at most 120,000 in margin.

The [multinomial checks](../experiments/three_product_control.py)
give more than $2^{108000}$ permutations per block in either
stream. Choosing block permutations independently and uniformly,
a specified continuation of $n$ positions has probability at most
$2^{-108000(n/60000-2)}$. Indeed its bits determine every consumed
symbol, since the parity class is determined before choosing
the vector. Every continuation produces a distinct residue triple
by the parity correspondence. Taking reciprocals proves (7),
reducing the absolute constant for the initial segment and the
shorter lengths.

## 4. The low-conductor contribution dominates the tail

Fix $L\ge k\ge2$. Equation (7) supplies at least $c2^{1.80k}$
triples at precision $k$, each with projected probability
$\gg 2^{-3hk}$ by (2). Multiplying by $|G_k|$ gives

$$
F_{L,k}(u)\gg 2^{-\sigma k},\qquad
\sigma=3h-1-1.80=0.049866\ldots .                                 \tag{8}
$$

The strict numerical gap in (6) and (8) is important.
For example $q<0.535$ and $h<0.951$ give
$\delta>0.10$ and $\sigma<0.053$.
Choose one sufficiently large absolute $k_0$ so that the
upper bound on the tail in (6) is less than half the lower
bound in (8) at $k_0$. This is possible because
$\delta>\sigma$ even with the polynomial factor in (6).
For $L\ge k_0$ this gives $F_L(u)\gg1$. For $2\le L<k_0$,
take $k=L$ in (8), which is still a uniform positive lower
bound after reducing the absolute constant. The bound
$F_L(u)\asymp1$ proves (1) since $|G_L|=2^{L-1}$.

These counts concern congruences of products of inputs that
survive a finite slope test. They do not imply simultaneous
survival of their product or absence of a first drop forever.

## 5. Consequences for prime powers and their products

Both classifications in [the simultaneous-control note](Three-product-control.md)
admit sharp orders of magnitude. Use its notation, fix the bases
and any shift $r$, take $2^K\le a_i<2^{K+1}$, and require all the
specified starts to have their first drops later than $K$.

* For $m\ge3$ individual factors and their full product, in every
  passing case the number of exponent tuples is
  $$\asymp 2^{((m+1)h-1)K}K^{-3(m+1)/2}.$$
  For three factors the exponent of 2 is
  $(4h-1)K\approx2.7998221K$.
* For $x,y,xy^{2^r}$, in every passing case the number of exponent
  pairs is
  $$\asymp 2^{(3h-1)K}K^{-9/2}.$$

Constants in this section may depend on all fixed parameters.
Failing cases have no such tuples for large $K$ by the finite
obstructions in that note.

**A version with fixed initial decisions.** In each of $n\ge3$
coordinates independently, restrict $W_L$ either to one fixed
allowed prefix or to all of $W_L$. The number of leaves in each
restricted set is comparable to $|W_L|$ because one can append
any surviving suffix after that prefix. Let each $P_L^{(i)}$ be
uniform on its restricted set. For $l$ beyond all prefix lengths,
the projections on admissible prefixes still obey (2) with fixed
constants, by conditioning on an event of probability bounded
below. In (4), once $j$ is at least every fixed prefix length,
restrict the rows to the chosen prefixes. The suffix weights
still depend only on $s$ and the suffix. Thus (5) holds separately
for each restricted distribution, adjusting constants for the
finitely many smaller conductors.

Allow fixed nonzero integer powers, including even ones. For
$c=2^e c'$ with $c'$ odd, a character of exact conductor $2^l$
maps under $\chi\mapsto\chi^c$ to one of conductor $2^{l-e}$
when $l\ge e+3$, with at most $2^{e+1}$ preimages. Indeed the
units are generated by $-1$ and 5, since 5 generates the
$1\bmod4$ subgroup by squaring. At exact conductor $2^l$ the
value at 5 has order $2^{l-2}$, since otherwise the character
would be trivial on the last kernel of reduction. The asserted
bounds follow on taking powers of this root and the sign at
$-1$. The shift and multiplicity cost fixed factors in (5).
Apply Hölder to any three transforms and bound the remaining
ones by 1. It follows that (6) holds also for these restricted
laws and powers.

Consequently, suppose a fixed product congruence among these
$n$ entries has at least
$2^{(nh-1-\epsilon)k}$ solutions at every sufficiently large
precision $k$, for some $\epsilon<\delta$. The projected density
is then $\gg 2^{-\epsilon k}$ by (2). As in §4, choose one
sufficiently large fixed $k$ and apply (6) for every $L\ge k$.
The resulting number of solutions is

$$
\asymp |W_L|^n/2^L.                                                \tag{9}
$$

**Application.** Take each factor of depth $d_i$ to have its
forced prefix of $d_i$ ones and a zero. The entry representing
the product has no initial restriction beyond $W_K$.
Every residue of that factor prefix at precision $K$ occurs
exactly $2^{d_i}$ times among odd exponents in the stated block,
once $K\ge d_i+1$, by the [odd-power bijection](Prime-classes.md).
All starts are at least $3^K$ for large $K$, so first-drop and
slope tests agree. The entry representing the product is uniquely
determined by the others. Thus the desired counts differ from
the corresponding residue counts by fixed factors.

For $x,y,w=xy^{2^r}$ the equation is $xy^{2^r}w^{-1}=1$.
The [three-path construction](Three-product-control.md#3-counting-simultaneous-delays)
gives $\gg 2^{1.80 k}$ solutions at precision $k$ in each passing
case. Since $3h-1-1.80<0.05<\delta$, (9) applies.

For $m$ factors and their full product $w$, impose
$(\prod_i x_i)w^{-1}=1$. In a passing case follow the
[same simultaneous-control construction](Three-product-control.md)
through a fixed length $k_*$ at which all factor bits are free
and all margins exceed 200,000. For each of $m-3$ factors now
append any word from $W_{k-k_*}$ independently. Each such
continuation stays positive. After these bits are fixed, the
remaining three factors and $w$ have the same eight available
four-entry vectors at each step, determined by one parity
constraint. The two four-entry streams in that construction
give $\gg2^{2.79(k-k_*)}$ distinct completions, uniformly in
the prescribed extra bits. Thus the number of solutions is at
least a fixed positive constant times

$$
|W_{k-k_*}|^{m-3}2^{2.79(k-k_*)}
\asymp 2^{((m-3)h+2.79)k} k^{-3(m-3)/2}.
$$

Here $(m+1)h-1-((m-3)h+2.79)=4h-3.79<0.01$.
For every fixed $m$, the polynomial factor and the fixed
constants are absorbed by choosing $\epsilon=0.05$ for all
sufficiently large $k$. Applying (9) with $n=m+1$ proves the
first count. Both results concern a finite first-drop deadline.
