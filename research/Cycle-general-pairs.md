# A reverse inequality for merged blocks

[Matrix certificate](../experiments/cycle_pair_matrix.cpp) ·
[Period certificate](../experiments/cycle_general_pairs.py) ·
[Phase intervals](Cycle-phase-refine.md) · [Reverse norm](Cycle-reverse-norm.md)

Two of the eight allowed words at a merged block give the same residue
modulo 27. We can keep both words in a single reverse count by sharing
the available weight among all pairs with the same residue difference.
This reduces the factor in the cube bound for one merged past unit from
$(72/7)(1.638)^3$ to $5000/219$.

**Application.** For the positive integer Collatz map let $s$ be the
least odd period and $m$ the minimum. Assume $m\ge 2^{71}$ and either
$s\le 2^{16384}$ or $m\le 2^{32781}$. If $s\ge 2^{214}$, more than
$s/100000$ of the odd visits exceed $4.25m$. The application uses
the coarse $4.25$ result of the [phase proof](Cycle-phase-refine.md).
The local inequality below is independent of the period bounds.

## 1. Sharing the difference classes

For a unit of length $L$ with $O$ odd decisions, write the affine
map as $(3^O x+C)/2^L$. The merged units have $L=5$, $O=3$.

| Word | 10110 | 10101 | 10011 | 01110 | 01101 | 11010 | 01011 | 11001 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| $C$ | 29 | 37 | 49 | 38 | 46 | 23 | 58 | 31 |
| Group | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 7 |

For any unit, assign nonnegative weights $W_{ab}$ to ordered pairs of
words. The two requirements are
$$
 \sum_{C_a-C_b\equiv t\bmod 3^O} W_{ab}\le 1\quad\text{for every }t,
 \qquad x^{\mathsf T}Wy\ge cF(x)F(y),\qquad
 F(x)=\left(\sum_a x_a^{2/3}\right)^{3/2}                         \tag{1}
$$
for nonnegative vectors $x,y$. For ordinary units with $k=2,3$ symbols,
divide the matrix in [the reverse norm proof](Cycle-reverse-norm.md)
by $k$. The two constants $c$ are $3/8$ and $7/27$ respectively.

**Local lemma.** For the eight merged words, (1) holds with
$c=219/5000$. Use $W_{ab}=M_{ij}/100000$ when $a,b$ are in groups
$i,j$, with the seven by seven integer matrix $M$ named
`weights` in the [certificate](../experiments/cycle_pair_matrix.cpp).
Its first test enumerates the 64 ordered pairs, including all four
pairs within group seven, and checks the 27 sums in (1).

To prove the second part, assume $F(x)=1$ by homogeneity. Put
$n_i=1$ for the first six groups and $n_7=2$. Write
$u_i=\sum_{a\text{ in }i}x_a^{2/3}$, so $u$ is in the unit simplex.
Convexity gives $\sum_{a\text{ in }i}x_a\ge u_i^{3/2}/\sqrt{n_i}$.
Therefore for a symbol $b$ in group $j$,
$$
 (x^{\mathsf T} W)_b\ge d_j(u)
 =\frac{1}{100000}\sum_i M_{ij}\frac{u_i^{3/2}}{\sqrt{n_i}} .
$$
By Hölder's inequality,
$$
 F(y)^2\le
 \left(\sum_b y_b d_{j(b)}(u)\right)^2\sum_j\frac{n_j}{d_j(u)^2}.
$$
Thus it suffices to check
$$
 \sum_j n_j\left(\frac{c}{d_j(u)}\right)^2\le 1                 \tag{2}
$$
on the simplex.

## 2. A finite proof on the full simplex

For each smaller simplex choose one $t_i\ge 0$ per coordinate.
The global tangent bound
$$
 \frac{u_i^{3/2}}{\sqrt{n_i}}\ge\frac{3t_i u_i-n_i t_i^3}{2}
$$
gives affine lower bounds on every $d_j$. If they are positive at all
vertices, they are positive throughout. Replacing $d_j$ by these
lower bounds gives a convex upper bound on the left of (2), since
$z\mapsto z^{-2}$ is convex for $z>0$. A check at the vertices then
suffices. When this test fails, bisect a longest edge, retain both
children and test them separately.

The certificate writes the seven vertices as $b_h/2^{28}$ and chooses
$t_i=T_i/2^{14}$ with $7 n_iT_i^2\le\sum_h b_{hi}$. Only the choice of
a trial integer uses a square root. All inequalities are checked by
integer arithmetic. At vertex $h$ the lower bound for $d_j$ is
$Y_j/(100000\cdot 2^{43})$, where
$$
 Y_j=\sum_i M_{ij} T_i(3b_{hi}-n_i T_i^2).
$$
The code requires $Y_j>0$, sets $D_j=\lfloor Y_j/2^{32}\rfloor$
and $a=4380\cdot 2^{11}$, and accepts the vertex only if
$D_j\ge a$ for every $j$ and
$$
 \sum_j n_j\left(1+\left\lfloor 2^{16}a^2/D_j^2\right\rfloor\right)
 \le 2^{16}.
$$
This implies the required bound. For signed 64-bit arithmetic,
$\sum_i n_iT_i^2\le2^{28}$ and $\max T_i\le2^{14}$ give
$|Y_j|\le 4\cdot 10^5\cdot2^{42}<2^{61}$.
Also $2^{16}a^2<2^{63}$, $D_j^2<2^{58}$, and the squared
edge lengths are at most $2\cdot2^{56}$. The midpoint coordinates
are checked for exact divisibility. The run visits 34,467,279
simplices with maximum depth 46. This proves (2) and the local lemma.

## 3. Applying the local inequality to a cycle

Use the clean intervals, separation test and multiplicities $U,T$
in [the phase proof](Cycle-phase-refine.md), §4. As there, $Z$ counts
the retained visits, $V,W$ are the ordinary middle and future word
counts, $A,B$ are the counts of nominal past blocks of lengths two
and three, and $g,h$ count eligible mergers in the past and in the
middle and future combined. Put $h=h_v+h_w$ according to the
string containing each merger. Here $W$ denotes a count.

In the [backward argument](Cycle-four-band.md), §3, at fixed
middle words and fixed difference the possible ordered pairs at
one past unit belong to a single difference class of (1).
After a particular pair has been chosen, the affine maps determine
the difference to be used at the preceding unit. A complete
choice fixes one endpoint residue modulo $3^{O_r}$, regardless
of collisions between symbols. The first part of (1) therefore
bounds the sum of product weights by one per full run of residues.
The upper bound on all weighted pairs with common future is
$V^2(4/3)^{2h_v}UT$.

For the lower bound the second part of (1) tensorizes by slicing
the arrays one symbol at a time, exactly as in
[the reverse norm proof](Cycle-reverse-norm.md), §2. Separation
makes all pasts in one future class distinct. The lower bound is
the product of the local constants times $Z^3/(W(4/3)^{h_w})^2$.
Combining gives
$$
 \boxed{Z^3\le (VW)^2 U T (8/3)^A(27/7)^B
   (16/9)^h \left(\frac{5000}{219}\frac{7}{72}\right)^g.}       \tag{3}
$$

Suppose at most $s/100000$ odd visits exceed $4.25m$. By the
coarse bound in [the phase proof](Cycle-phase-refine.md), §5,
$s<2^{2100}$. Starting with this cap, the Python certificate
reuses the same minimum bounds, phase cells, $E=1497/10000$,
trimming, occupancy bound, and separation test in §§4–5 there.
The change in the interval inequality is precisely (3).
The function `marked` counts a circular interval of residues by
binary search. The search for block counts affects which valid
interval supplies the next upper bound. Every update checks a
strict decrease. In 142 updates the upper bound on $s$ reaches
$$
 23304126130293631333846376095112484837046269154953337226521803945
 < 2^{214}.
$$

Run both checks with assertions enabled, after the referenced
phase proof's checks.

~~~bash
g++ -O3 -std=c++17 experiments/cycle_pair_matrix.cpp -o /tmp/cycle_pair_matrix
/tmp/cycle_pair_matrix
python3 experiments/cycle_general_pairs.py
~~~
