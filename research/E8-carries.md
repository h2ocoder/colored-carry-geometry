# Three synchronized colorings in the E6 section of E8

21 December 2026 · [Weight coordinates](SU3-weight-lattice.md) · [Parity cube](E8-parity-cubes.md) · [Transport](Closing-transport.md) · [Calculator](../experiments/e8_carries.py) · [Checks](../experiments/check_e8_carries.py) · [Results](../experiments/e8_carry_results.json)

Three colorings of the same binary word give a linear test for the
scalar carry. If all three pass modulo $M\mid |D|$ and the scalar
carry fails, appending a constant row to their matrix of distinct joint
colors **must raise its rank by one**. Equivalently the observed triples
of colors support signed weights with uniform marginals. Both ranks
persist at every prime of $D$. A four-coloring counterexample appears
in Section 6.

The word of length eight in the manuscript is an example. The number
of time steps is arbitrary in this construction. The [binary model](E8-parity-cubes.md)
uses the same ambient lattice to exclude transitions on a grid of
eight shifted scalar states.

![Two sections shown on the same 240 projected roots](../media/e8-sections.svg)

Both panels use the same Coxeter plane and the explicit basis
identification below. On the left, teal marks the $D_7$ section,
darkening on $D_6$ for mask `110`. On the right, purple marks the
$E_6$ section and copper the active triples. Lines within a highlighted
set join roots of inner product one. The [drawing script](../media/make_e8_plane.py)
uses the product of eight simple reflections and projects to its
frequency-one plane by a length-30 Fourier sum. The sections and
edges are computed before projection. Distances on the page do not
determine the inner products.

## 1. From color units to roots

Use the [weight-lattice coordinates](SU3-weight-lattice.md)
$P=A_2^*=\mathbb Z^2$, with
$\lambda(a,b)=(2a-b,2b-a,-a-b)/3$. The inner product has matrix

$$
          \frac13\begin{pmatrix}2&-1\\-1&2\end{pmatrix}.
$$

The charge is $c(a,b)=a+b\bmod3$ and $Q=\ker c$ is the $A_2$ root
lattice. The three corrections $U_0=(1,0), U_1=(0,1), U_2=(-1,-1)$
have charge one, squared length $2/3$ and sum zero. Glue four copies
of $P$ using the ternary tetracode

$$
 \Lambda_8=\{z\in P^4:(c(z_i))_{i=1}^4=(a,b,-a-b,a-b)
                        \text{ for some }a,b\in\mathbb F_3\}.
$$

Every nonzero codeword has weight three. The squared norm in one
slot is $2(u^2-uv+v^2)/3$, and $u^2-uv+v^2\equiv c(u,v)^2\bmod3$.
Thus $\Lambda_8$ is even and integral by polarization. Its index
in $P^4$ is nine, so its Gram determinant is $9^2/3^4=1$. Setting
the fourth slot to **zero** leaves precisely

$$
 \Lambda_6=\{(z_1,z_2,z_3)\in P^3:c(z_1)=c(z_2)=c(z_3)\}.
$$

It has Gram determinant $9^2/3^3=3$. These are the $E_8$ and $E_6$
root lattices. One can verify the identification directly using the
eight integer rows `TERNARY` in the [checker](../experiments/check_e8_carries.py).
In the indicated metric their Gram matrix has diagonal two, $-1$
on the chain $0$ through $6$ and the edge $2$ to $7$, and zero
elsewhere off the diagonal. Its determinant is one. The six rows
$0,1,2,3,4,7$ are in the section and have Gram determinant three.
Thus both sets of rows are full bases. The rows `BINARY` divided by
$\sqrt2$ give the same eight-dimensional Gram matrix in the parity
code model. Sending one ordered basis to the other is an explicit
isometry. It does not identify the $D_6$ section with the $E_6$ section.

There are $24+8\cdot27=240$ roots in $\Lambda_8$. Either one slot
contributes an $A_2$ root or a nonzero charge pattern uses one of
three shortest vectors in each occupied slot. In $\Lambda_6$ there
are $18+2\cdot27=72$ roots. Of these, the 27 vectors

$$
                      r_{ijk}=(U_i,U_j,U_k)
$$

are precisely the allowed active corrections for three simultaneous
colorings. Four simultaneous charge-one corrections could not give
a tetracode word, since they would have weight four.

## 2. Actual orbits and a rank obstruction

Fix $n$ binary steps, $s>0$ active positions $t_0<\cdots<t_{s-1}$
and $h_j=2^{t_j}3^{s-1-j}$, $H=\sum h_j$, $D=2^n-3^s$.
Let $M>1$ divide $|D|$. In particular $(M,6)=1$.
For the three simultaneous color strings let $c_j$ denote the triple
at time $t_j$ and put $X=\sum_j h_j r_{c_j}$. The three tests pass
when $X\equiv0\bmod M$ in the six integer coordinates. This is a
local test if $M<|D|$. For $M=|D|$ it is exactly closure in the
three Eisenstein copies.

At full closure the initial triple is $X/D$ and its charges agree
because $X$ has common charge $H$ and $3\nmid D$. At each step
$2Z'=3^a Z+R$, with $R$ zero or one of the 27 roots. Agreement of
charges persists. The three synchronized orbits thus stay in
$\Lambda_6$. The map on arbitrary triples need not preserve
synchronization, and there is no asserted action of the $E_8$ Weyl
group on Collatz orbits.

Let $S$ be the distinct triples seen, let $R$ now denote the
$6\times |S|$ matrix of their roots and let $R^+$ append a row of
ones. Put $g_c=\sum_{j:c_j=c}h_j$, so $X=Rg$ and $H=\mathbf1^T g$.

**Theorem.** If $M\mid X$ and $M\nmid H$, then
$\operatorname{rank}_{\mathbb Q}R^+=\operatorname{rank}_{\mathbb Q}R+1$.
Equivalently there exist rational $t_c$ with

$$
 \sum_{c\in S}t_c=1,\qquad
 \sum_{c\in S:\ c_i=j} t_c=\tfrac13
       \quad (i=1,2,3,\quad j=0,1,2).                      \tag{1}
$$

Here the $t_c$ may be negative. In each slot the sum of weighted
unit vectors vanishes exactly when the three color totals agree.
So (1) is $Rt=0$, $\mathbf1^Tt=1$, the rank increase condition.

**Proof without enumeration.** Suppose the rank stays the same.
There is a rational linear functional $f$ on the column span with
$f(r_c)=1$ for all $c$. Select $d$ independent columns spanning it
and let $L$ be their integer span. Its saturation
$\Gamma=\Lambda_6\cap\operatorname{span}_{\mathbb Q} L$ has
index $\delta=[\Gamma:L]$. Then

$$
     \delta^2\det\Gamma=\det L\le2^d,\qquad \delta\le4.
$$

Here determinants are Gram determinants. The first bound is Hadamard.
For $d\le4$ use $\det\Gamma\ge1$. For $d=5$ the even integral lattice
has even determinant since its Gram matrix reduces to an odd-dimensional
alternating matrix modulo two. For $d=6$ use $\det\Lambda_6=3$.
By the charge condition, $X/M$ lies in $\Gamma$, as $M$ is invertible
modulo three. Hence $\delta f(X/M)=\delta H/M$ is integral. Every
prime of $M$ is at least five, proving $M\mid H$, a contradiction.

For example the support `000 110 220` lies in an affine hyperplane
away from zero. The first coordinate of the last slot already gives
a constant form. Any three such accepted colorings would prove scalar
acceptance. With repetitions allowed, the existence of **some** accepted
triple with no rank increase is equivalent to scalar acceptance, since
one can take monochromatic copies in the reverse direction. A rank
increase for one triple alone does not decide scalar acceptance.

## 3. Arithmetic tensor geometry and simultaneous lifts

There is a stronger finite statement about $R$ and $R^+$. At every
$p\ge5$, **every subset of columns** has the same rank as over
$\mathbb Q$ in both matrices. For $R$ extend a rationally independent
set to six independent columns of the full 27-root matrix. Its
absolute determinant in weight coordinates is $9\delta$, with
$\delta\le4$ by the preceding proof, so it stays nonzero modulo $p$.
A dependent rational set cannot become independent on reduction.

For $R^+$ use the seven rows consisting of the indicators for colors
1 and 2 in each slot and the constant row. Recover the root pair
in a slot by $(1-b-2c,b-c)$ from these indicators $b,c$. Thus
absolute full determinants differ by a factor $3^3$. Independent
permutations of colors in each slot preserve absolute determinants
in both descriptions. On indicators with a constant row each such
change and its inverse are integral. Send one selected cell to `000`
and expand along its column. The remaining six-rowed binary determinants
can be checked by just $\binom{26}{6}=230230$ choices.

| Absolute determinant with `000` fixed | 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
| Indicator matrix | 127141 | 92561 | 10024 | 420 | 84 |
| Six-row root matrix, determinant divided by 9 | 33950 | 29448 | 2304 | 78 | 0 |

The table uses exact integer elimination on subsets, one column per
distinct cell. It proves the analogous basis-extension claim for
the augmented matrix. The unaugmented row provides a separate check
of the volume argument. The nonzero entries in each row also verify
the required full ranks six and seven for the complete sets.

Consequently every nonzero Smith factor of either matrix is supported
on 2 and 3. The rank conclusion persists through all depths $p^e$ for
$p\ge5$, with rank understood as the number of surviving Smith factors.
It also holds for columns repeated according to the word and multiplied
by their $h_j$, since the multipliers are units at these primes.

**Two-site tensors.** Place the rows and columns a unit apart. For
either matrix of rank $d$, the [simultaneous comparison](Recorded-windows.md#1-cost-and-hypotheses)
gives $H_{\rm geom}=P_{v,\lambda}=\log_2 d$ at every closing prime
and scale. A minor of size $d$ invertible at that prime gives the local
restriction to the size-$d$ identity. Geometric rank gives the matching
upper bound. Thus when the theorem applies, the rank increase costs precisely
$\log_2((d+1)/d)$ additional bits there and globally. If a time label
is recorded at two sites, the [nested-span lower bounds](Recorded-windows.md#a-stronger-lower-bound-from-nested-spans)
are unchanged by reduction at these primes, for each fixed basis
order. A two-site rank alone does not give the exact three-site cost.

**Exact lift of one relation.** Write $F$ for either matrix, with
repetitions if desired. If $Fg\equiv0\bmod M$, there is a single
integer vector $u\equiv g\bmod M$ with $Fu=0$. Solve
$Fy=Fg/M$ over the rationals using independent columns. Extending
them to a full basis as above shows their coefficients have a common
denominator $d$ coprime to $M$. For $b$ with $bd\equiv1\bmod M$ take
$u=bd(g-My)$. This is integral, has the required residues and lies
in the exact kernel. Applied to the [transport row](Closing-transport.md#2-a-one-dimensional-residue-and-its-quotient)
at full closure, this permits the **same rank-one lift** to kill all
three corrections, and also the scalar correction if it passes.
Use the active coordinates of that row for $g$ and leave the zero-step
pivot unchanged. The quotient still has the $n-1$ independent columns
seen there.

## 4. How short can a signed certificate be?

A minimal support of (1) has independent augmented columns. Otherwise
a dependence among them would permit eliminating a nonzero coefficient
without changing any equation in (1). The original columns therefore
have exactly one relation up to scale, all its coefficients nonzero
and its total nonzero. Conversely these conditions give a minimal
support. Its size is at most seven.

The [exhaustive enumeration](../experiments/check_e8_carries.py) adds
columns in increasing order, keeping exact integer combinations during
elimination. Once dependent, a set need not be extended, since no
minimal set can contain a dependent proper subset. By transitivity
fix `000` in the set, then multiply the counts at size $k$ by $27/k$
by counting incidences with a marked cell. These are labeled subsets,
without multiplicity or order. Normalize the unique integral relation
to have gcd one and positive total.

| Cells | Minimal sets | All-positive relation |
|---:|---:|---:|
| 3 | 36 | 36 |
| 5 | 1,080 | 54 |
| 6 | 3,672 | 432 |
| 7 | 25,677 | 864 |
| **Total** | **30,465** | **1,386** |

Every coefficient has absolute value at most three, and the totals
are $3,6,9,12$. The [output](../experiments/e8_carry_results.json)
records counts by total divided by three. All these totals are
units modulo $M$. Thus a rational solution of (1) supplies a solution
modulo $M$ as well. In the other direction, Section 2's functional
with denominator prime to $M$ excludes a modular solution when the
rank stays the same.

### A restriction on singly occupied cells

Suppose $R^+$ has independent columns and the three colorings pass.
Then $g\bmod M$ is uniquely determined by $H\bmod M$, by Section 3.
In particular if $M\mid H$ then $M\mid g_c$ for every cell $c$, so
**there can be no singleton cell**. Every individual $h_j$ is a unit.

Otherwise let $b_c$ be the primitive relation of a minimal subset,
filled out by zeros, and put $T=\sum b_c$. Then

$$
                       Tg_c\equiv H b_c\pmod M.              \tag{2}
$$

Both sides have the same image under $R^+$, giving the claim.
For two singleton cells at active indices $i,j$, take the shorter
forward time arc from one to the other, say $i$ to $j$, of length
$1\le a\le\lfloor n/2\rfloor$. Let $b$ count active steps on that
arc, including the initial step and excluding the final step.
Since $2^n\equiv3^s\bmod M$ even an arc through time zero gives
$h_j/h_i\equiv2^a/3^b$. Applying (2) at both cells yields

$$
                  M\mid b_{c_i}2^a-b_{c_j}3^b.              \tag{3}
$$

Both coefficients are nonzero. If
$M>3(2^{\lfloor n/2\rfloor}+3^{\lfloor n/2\rfloor})$, the difference
must vanish. Since $1\le b\le a$ and the coefficients have absolute
value at most three, this forces $a=b=1$ and
$b_{c_i}:b_{c_j}=3:2$. Thus there can be at most two singleton cells
under this size condition. Three pairwise adjacent distinct times
would require a circle of length three, and then multiplying the
three successive ratios would give $(3/2)^3=1$. Moreover, the
coefficient 3 in absolute value occurs only for seven-cell relations
in the enumeration. Two singleton cells therefore require all seven
cells and at least $2+2\cdot5=12$ active steps.

## 5. Two examples

At `11101010` choose the three active color strings
`01102 12210 20021`. The support is `012 120 201`, and the
primitive relation is $(1,1,1)$. The first carry is $(65,26)$.
The other two are $(-26,39)$ and $(-39,-65)$. All divide by 13,
whereas $H=283$ does not. The two ranks are two and three.
The lifted weights $(3,2,10,9,12)$ annihilate all six rows over
the integers. The checker finds precisely six accepted colorings
among $3^5$, then verifies all $6^3=216$ ordered triples for eight
actual steps, including return and equal charge.

At `11001001001` use `00012 00012 01200`. The weights are
$81,54,144,384,1024$, and $D=1805=5\cdot19^2$. Modulo five, all three
pass and $H=1687$ fails. On `000 001 002 110 220` the unique
normalized solution is $(-1,1,1,1,1)/3$. The negative sign is
essential. The calculator lifts to $(-4,4,4,4,4)$ in time order.
This example fails the full denominator test.

## 6. Why three slots matter

With four simultaneous colorings, use

```text
binary    1110111000100100
colors    02122210  12121100  02001200  11021220
```

Here $D=58975$ and $H=18617$. The eight joint cells in time order
are `0101 2221 1100 2202 2111 2122 1002 0000`. The $8\times8$
matrix built by stacking four color pairs has absolute determinant
135. Its rank falls from eight to seven modulo five. The four
colorings pass modulo five, yet the scalar carry fails. A square
nonsingular rational matrix has **no** signed balance. It cannot
lift this nonzero residue relation to its exact kernel. Each
projection onto three slots passes the preceding rank-increase test.
The example asserts no full closure of the four colorings.

Reproduce from the repository root with Python 3.9 or newer.

```bash
python3 experiments/e8_carries.py 11101010 --colors 01102 12210 20021
python3 experiments/e8_carries.py 11001001001 --colors 00012 00012 01200 --modulus 5
python3 experiments/e8_carries.py --support 000 110 220
python3 experiments/check_e8_carries.py > /tmp/e8.json
diff -u experiments/e8_carry_results.json /tmp/e8.json
```

For a positive scalar cycle, $D=1$ with $s>0$ forces $n=2,s=1$
by reduction modulo eight. For $D>1$, scalar closure is equivalent to
acceptance of the monochromatic triple at modulus $D$. Its single
column cannot support uniform marginals. Thus demanding balance for
**all** accepted triples, including the monochromatic one, already
contains the scalar problem. Progress requires an independent
constraint on the weights or the orbit. The rank test only describes
what happens when scalar closure fails.
