# Intermediate prime selections in one mixed-center trace

15 December 2026. Paper proof using the p-adic Subspace Theorem directly.
Extends [Mixed-center budget](Mixed-center-budget.md). This is a single
local-product argument; it is not a multiplication of overlapping
window estimates. No priority or Lean verification claim.

## 1. Statement

Fix a finite nonempty parity-word dictionary, and a maximum r on the
number of chunks (each a positive power of a dictionary word).
Use the shortened map. Choose L and b_w=L*c_w as in Mixed-center-budget.
Fix finite S containing 2,3 and the prime factors of all nonzero
center differences b_v-b_w. Additional fixed primes are allowed.

A genuine positive arc consists of t<=r chunks. Write n_j for input
of chunk j (j=0,...,t-1), n_t for output, b_j for its scaled center,
Z_j=L n_j-b_j and W_j=L n_(j+1)-b_j. Let P_j=3^(# odds in chunk j),
Q_j=2^(length of chunk j); put X=Z_0, Y=W_(t-1), total length k,
total odd count s. Let k_j,s_j be the counts strictly before chunk j.

Define the **cleared prefix observation**

    F_j = 2^k_j 3^(s-s_j) Z_j
        = 2^k_(j+1) 3^(s-s_(j+1)) W_j.             (1)

Thus F_0=3^s X and F_(t-1)=2^k Y. The two formulas represent both
sides of one homogeneous chunk: they are not two observations.

Let
    D_2=max_j(k_j+v2(Z_j)),
    D_3=max_j(v3(Z_j)-s_j).

In particular D_2>=k+v2(Y), D_3>=v3(X).
At each extra prime p in S minus {2,3}, choose a nonempty set I_p of
chunk indices. Any of the following selections are allowed:

* one index;
* two indices with distinct integer F_j values, even if their
  p-adic valuations coincide;
* any number of indices whose v_p(F_j) are pairwise separated
  by more than K, for a constant K specified below.

Then for every delta>0, there exist ineffective constants H_0,K
depending only on the dictionary, r, S and delta, such that if
all chunk boundary states exceed H_0, the joint precision budget is

    2^D_2 3^D_3 product_(p in S minus {2,3})
         p^(sum_(j in I_p) v_p(Z_j)) <= X^(1+delta).  (2)

At p coprime to six, v_p(F_j)=v_p(Z_j)=v_p(W_j), since the omitted
propagation factors are units at p. Selections at different primes
can be completely different. The gap K is needed only for the
third, multi-observation rule; the two-distinct rule has no gap
condition. The cutoff H_0 now depends on delta and S, unlike the
fixed cutoff plus additive constant in the previous endpoint theorem.

Taking one maximum over all chunks for each p recovers and strengthens
the old endpoint charge. The two-distinct rule can charge two equally
large valuations at the same prime, if they are not the same cleared
trace value. We cannot simply sum every observed valuation without
such a restriction.

## 2. A dominant-coordinate local-product lemma

Let S be a fixed finite set of finite primes, let A>0 be an integer,
and let C_1,...,C_m be nonzero signed integer S-units. At a subset
E of the primes require also that v_p(C_i)<=B for fixed B. For each
p choose a fixed finite nonempty family of rational linear forms

    L_(p,j)(A,C) = A + sum_i alpha_(p,j,i) C_i.

For p outside E choose exactly one form. For p in E choose a single
form, a pair with distinct evaluated values, or a family with all
evaluated nonzero p-adic valuations separated by more than K.
For every eta>0 there exist theta>0, H*, K depending on these fixed
data such that, when A>=H*, max|C_i|<=theta A, and the selection
conditions hold,

    A product_(p in S) product_j |L_(p,j)(A,C)|_p >= A^(-eta).  (3)

The finite families may be selected from finite menus: take the
minimum theta and maximum thresholds over all choices.
The statement includes the base m=0 where every selected form is A.
The admissibility rules prohibit multiple copies in this base case,
and the product formula gives A product_p |A|_p>=1.

**External theorem.** The p-adic Subspace Theorem in the integer-vector
form is stated as [Evertse, Diophantine Approximation chapter 9,
Theorem 9.2, equation (9.2)](https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf).
For each of finitely many places including infinity, take a full
linearly independent system of rational linear forms on Q^d.
The integer vectors for which the product of the local absolute
values of these forms is at most max(|x_i|)^(-epsilon) lie in finitely
many proper rational subspaces. No primitivity condition is needed in
this version. This is the precise external input, not a new proof
of the Subspace Theorem.

**Induction on m.** Take theta<=1, hence the height is A.
In any dependent family of selected forms all the A-coefficients
are 1. A single form cannot be dependent; two are dependent iff
identical, excluded by distinct evaluations. For a larger dependent
family choose a fixed nonzero rational relation among its forms.
If all evaluated valuation differences exceed the maximum difference
of the p-adic valuations of the nonzero rational relation coefficients,
then the relation has a unique minimum-valuation term and cannot
vanish. We can enlarge K to this fixed maximum. Thus any dependent
case is excluded, or it has no admissible points, and we may assume
all selected local families independent.

At infinity use the coordinates A,C_i. At each finite p, extend
the selected family to a basis by adjoining some C-coordinate
forms: this is possible because one selected form has A-coefficient
1 and the C coordinates span the remaining hyperplane. At p outside
E all C coordinates are included; at p in E at most m coordinates
are omitted. The product of all local basis evaluations equals

    A product_(p,j)|L_(p,j)(A,C)|_p *
        product_(p in E, omitted i) |C_i|_p^(-1)

because each C_i is an S-unit. The extra factor is at most
product_(p in E) p^(mB), fixed. If (3) fails for sufficiently large
A, the local product is at most A^(-eta/2). The external theorem
therefore gives a finite collection of proper rational subspaces.

For each subspace, choose a nonzero rational equation
beta_0 A + sum_i beta_i C_i=0 vanishing on it.
If beta_0 !=0, then making theta smaller excludes the subspace:
|beta_0|<=theta sum_i |beta_i| is impossible. If beta_0=0, eliminate
one C-coordinate with a nonzero coefficient, retaining the other
coordinates as the original signed integer S-units. Substitute
its rational linear expression into every selected form. The
coefficient of A remains 1 and every selected evaluated value
is preserved exactly. In particular the distinctness and valuation
gap conditions survive. Apply the induction hypothesis to the
smaller system; the remaining units retain all the valuation
bounds at p in E. The selected family may become dependent under
restriction, handled by the same first step of the induction.
There are finitely many subspaces, so choose the strongest of their
thresholds, including gap thresholds. This proves (3).

Important: simply quoting the Subspace Theorem without this induction
would leave exceptional subspaces unresolved. The dominant A permits
discarding only equations involving A; the other equations are
handled by elimination. No zero-subsums need be deleted from the
observations. The argument also covers repeated C-coordinates and
rational relations between corrections.

## 3. Application to the Collatz trace

The corrected composition identity from Mixed-center-budget is

    F_j=A+sum_(i<j) C_i,
    A=3^s X,
    C_i=(b_i-b_(i+1)) product_(h<=i) Q_h product_(h>i) P_h.

Omit zero corrections as coordinates, but retain every prefix
observation with its corresponding coefficient vector. The suffix
index here is h>i (the previous note originally had a typographical
h>i+1; its Python checker already used the correct index, now the
note has also been corrected).

For sufficiently high chunk boundaries, max|C_i|/A tends to zero
uniformly for fixed r and dictionary. Indeed at each change of
center the shifted height changes by a bounded additive amount;
the ratio to its prior value is 1+O(1/min n_j). The product of at
most r such ratios is uniformly bounded and each C_i/A is
O(1/min n_j), as in the previous trace proof.
Also A<=C X^a with C,a fixed, by Q_j|Z_j and T(n)<=2n.
Nonzero C_i are signed S-units. For p in E=S minus {2,3},
their valuations equal v_p(b_i-b_(i+1)), bounded by a dictionary
constant B. Thus the local lemma applies.

At 2 choose the prefix form attaining D_2; at 3 choose the prefix
form with valuation s+D_3. At each extra prime choose the forms
specified by I_p. Using (1), the local lemma gives

    2^D_2 3^(s+D_3) product_(p in E) p^(sum_I_p v_p(Z_j))
       <= A^(1+eta).

Since A=3^s X, division by 3^s leaves X A^eta. Choosing eta sufficiently
small relative to delta and the fixed polynomial height exponent,
and enlarging H_0, bounds this by X^(1+delta). All choices of
indices and numbers of chunks are finite for fixed r, so thresholds
can be uniform over them. This proves (2).

The same lemma would permit other fixed linear combinations of
correction terms with A-coefficient 1, rather than just prefix
sums, but we make no claim that such virtual observations are
forced to have large prime valuations.

## 4. Why distinctness matters; sharp repeated-charge construction

For a pure 1^k chunk choose x=2^k*5^h-1, y=3^k*5^h-1. Every cleared
prefix observation equals 3^k (x+1); it is one value, not several.
If one counted the same 5^h at both endpoints, then already
2^k*5^(2h) would exceed (x+1)^(1+delta) for fixed k, any delta<1
and sufficiently large h. Consequently a naive product of all
observed valuations is false even for one dictionary word.

In contrast, arbitrarily high equal valuations at two distinct
cleared prefixes are actually attainable. For the word 1 0^b 1
take b=4*5^(h-1), so v5(2^b-1)=h by lifting the exponent.
With shifted centers -1,0,-1, the first and last observations are

    F_first=9(x+1),
    F_last=9(x+1)+6(2^b-1).

Choose x+1=5^h u modulo 5^(h+1), with u mod 5 nonzero and
9u+6(2^b-1)/5^h nonzero mod 5. There are at least three choices.
Any binary word of length b+2 has exactly one realizing start
class mod 2^(b+2) (or solve the affine endpoint congruence and
check prefixes inductively). CRT combines this with the chosen
5-adic class and allows arbitrarily high starts. Thus the two
distinct observations both have valuation exactly h.

The old endpoint maximum charged only 5^h, while (2) charges
5^(2h), without selecting 5 twice as an independent place.
This construction does not violate (2): b grows exponentially
in h, and the seed can have enormous height. It does not form a
cycle. It shows the new option is not vacuous.

## 5. Consequences and remaining obstruction

Taking logarithms, write H=log_2 X. Every sufficiently high arc of
fixed dictionary and chunk count satisfies

    D_2 + log2(3)*D_3
        + sum_(p in E) log2(p) sum_(j in I_p) v_p(Z_j)
      <= (1+delta) H.

In any family where D_2/H tends to 1, the entire nonnegative
ternary and selected extra-prime charge is o(H). More generally
if any limiting combination of selected terms exceeds H by a
fixed positive fraction, such a high arc is impossible. This
also applies to chunks inside a hypothetical primitive cycle,
not just on open trajectories. It does not establish that a
cycle must contain such a saturated arc, a fixed prime family
with large valuations, or bounded dictionary complexity on its
critical excursion. The dimension and prime set cannot grow
with the arc. The gaps and cutoffs are ineffective. In particular
there is no unconditional cycle exclusion or divergence proof here.

Next: find an independent lower bound forcing a saturated dyadic
window to carry a positive-height-scale combined prime charge,
or a bounded-complexity return to a minimum with such valuations.
Avoid replacing fixed S by a variable set of actual large primes
without establishing uniformity.

## 6. Exact execution

[Checker](../experiments/intermediate_prime_budget.py) uses nine words,
L=5, E={5,7,11,13,19,29}, fixed random seed. It checks exact prefix
form identities, basis completion and rational local products,
repeated-prime selections, and preservation of all F_j under
elimination of an actual zero relation. Results:

* 7,000 genuine lifted arcs, 606,462 parity steps, 55,856 prefix
  identity checks, 42,000 prime choices;
* 3,454 arcs where single intermediate choices improve the old
  endpoint budget; 4,872 arcs where distinct-pair choices improve
  the single intermediate budget;
* 6,019 positive second-prime charges, of which 3,585 are two
  distinct observations of equal positive valuation;
* six zero-relation arcs, 36 distinct-pair independence checks
  after exact elimination; 25 choices with more than two
  valuation levels separated by >1 (illustrative, not the
  ineffective theorem threshold);
* largest exact ratio of pair budget to previous endpoint budget
  43,917,248,375; six explicit Mersenne-order-derived 5-adic
  witnesses with h=1,...,6 and 64 same-trace counterexamples.

All assertions passed. Tests confirm exact algebra and selection
rules; they do not test the ineffective thresholds or prove the
external theorem. No Lean or manuscript changes; both scalar
problems remain open.
