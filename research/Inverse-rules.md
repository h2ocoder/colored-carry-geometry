# Generating inverse rules from their structure

[Question model](Collatz-questions.md) · [Python generator](../experiments/inverse_rules.py) · [Independent tests](../experiments/test_inverse_rules.py) · [Complete group census](../experiments/inverse_rule_census.cpp).

This note separates three questions. Can several specified paths exist at one target? Can several sets of paths reach their best counts at one target? Does a particular path close? The first has a complete classification here. The second depends critically on how the groups were made. The third needs information the first classification forgets.

We use the shortened positive Collatz map. Read reverse words from the target with D for doubling and O for $(2y-1)/3$. All states must be coprime to three, as on a positive cycle. A proper incoming path must additionally stay strictly above its target after each inverse step. For minimum tests the generator restricts $m$ to $3\bmod4$, which is necessary for a nontrivial minimum. The arithmetic code itself imposes neither that restriction nor a height test.

Pruned inverse trees and congruence classes occur in Applegate and Lagarias, [On the Distribution of $3x+1$ Trees](https://websites.umich.edu/lagarias/doc/3x%2B1trees.pdf). The arguments below are self-contained. No priority claim is made.

## 1. One key for the arithmetic rule

For a word $w$ of length $d$ with O positions $e_1<\cdots<e_r$, define
$$
 A(w)=\sum_{j=1}^r3^{j-1}2^{-e_j},\qquad
 a=A(w)\bmod3^{r+1}.
$$
Here powers of two are invertible modulo powers of three. The reverse endpoint is $2^d(m-A(w))/3^r$. A word gives an integral unit path exactly when
$$
 m\equiv a\bmod3^r,\qquad m\not\equiv a\bmod3^{r+1}. \tag{1}
$$
An illegal division by three leaves a factor of three in the denominator under every subsequent step. An intermediate multiple of three can only be doubled while retaining integrality, so the endpoint unit condition suffices. Legal operations preserve positivity.

Store the $r+1$ trits of $a$ from least to most significant, keeping zeros. Match the first $r$ and avoid the last one. The all-D word has code 0. For $r>0$ the first trit is nonzero since the first summand is a unit. Every such code occurs, as proved below. Different codes define different subsets. At a fixed $r$ they have different parents or different excluded children. Different $r$ give different densities $2/3^{r+1}$ among all positive integers. Thus this is a complete, irredundant key for the arithmetic predicate.

**The generator.** Start at $(0,0)$ and read the word from right to left. Prepending D divides the address by two at the current precision. Prepending O sends $(r,a)$ to $(r+1,(1+3a)/2\bmod3^{r+2})$. These updates follow from
$$
 A(uv)=A(u)+3^{r(u)}2^{-|u|} A(v). \tag{2}
$$
Right-padding D leaves the predicate unchanged. A common prefix multiplies all address differences by a power of three times a unit. It preserves compatibility of arithmetic predicates because it embeds the suffix classes into the corresponding finer classes. Equivalently a positive unit suffix target can be chosen arbitrarily large in its residue class and lifted back through the prefix by imposing the compatible parity class modulo $2^{|u|}$. Height and closure must be checked separately.

**Build a word from a key.** Given unit $a\bmod3^{r+1}$ choose a gap $b$ between 2 and 7 with $2^b a$ congruent to 4 or 7 modulo 9 when $r>1$, or to 1 when $r=1$. Such choices exist because these six powers of two run over all units modulo nine. Output $b-1$ copies of D followed by O and recurse with $(2^b a-1)/3\bmod3^r$ and one fewer odd step. The final remainder is zero modulo three, as required to produce the forbidden address. At actual allowed targets $m>1$ every gap sends $y$ to $(2^b y-1)/3>y$. Hence the constructed words also satisfy the strict comparisons. With gaps from 2 through $6c+1$ there are $c(2c)^{r-1}$ choices for a fixed address. Pad on the right with D to common length $(6c+1)r$. Different gap lists remain distinct.

Consequently at level $r>0$ there are exactly $2\cdot3^r$ different one-word predicates. A fixed finite set of states cannot distinguish them at every precision. Even if the only later question is compatibility, pick a residue in the symmetric difference of two predicates and construct a probe supported inside it by the preceding recipe.

## 2. Minimal contradictions between individual paths

Call a conflict minimal if the whole family is infeasible and deleting any one member makes it feasible. For arithmetic predicates the following list is complete.

* **Two paths.** At equal depth $r$, their required parents differ. At unequal depths $r<s$, the deeper parent does not satisfy the shallower predicate.
* **Three paths.** All have the same $r$ and parent, and together forbid the three different next digits.

To prove this, select a deepest predicate. Unless a pair already conflicts, all equally deep parents agree and each shallower predicate contains that entire parent. The only remaining way to fail is to forbid every child. If the family is feasible, at most two deepest predicates specify its exact intersection.

For example DODDDD, DDDODD and DDDDDO require $m=1\bmod3$ while forbidding respectively $7,4,1\bmod9$. Every pair works, even with the minimum tests, and the three cannot coexist.

**Floors and caps.** At a prefix with inverse expression $(Pm-B)/Q$, the comparison with $m$ requires $P>Q$ and $m\ge1+\lfloor B/(P-Q)\rfloor$. The strict floor for a word is the largest of these floors, or impossible if a slope fails. Thus with any common external target restriction, including a finite cap, a failed intersection still has a witness of size at most three. If the arithmetic intersection is nonempty take its at most two defining predicates and one word attaining the largest floor. This proof is about coexistence in an inverse tree. An individual cycle needs just one incoming path at each depth.

## 3. The matrix for constructing groups

Fix $r>0$ and $m=1\bmod3$. The $3^r$ remaining leaves modulo $3^{r+1}$ split into sibling triples by parent modulo $3^r$. Let $w_i$ count selected words forbidding child $i$ at one parent. Their scores, meaning the counts of admitted words at each child, obey
$$
 \begin{pmatrix}s_0\\s_1\\s_2\end{pmatrix}
 =
 \begin{pmatrix}0&1&1\\1&0&1\\1&1&0\end{pmatrix}
 \begin{pmatrix}w_0\\w_1\\w_2\end{pmatrix}.
$$
On the whole domain the matrix is $I_{3^{r-1}}\otimes(J_3-I_3)$ in parent order, with $J_3$ the all-ones matrix. It doubles the constant component and negates differences. Inverting gives
$$
 w_i=(s_0+s_1+s_2)/2-s_i.
$$
A nonnegative integer score triple is realizable exactly when its sum is even and each score is at most the sum of the other two. Necessity is algebraic. Sufficiency uses the distinct copies constructed in §1.

**Any nonempty chosen subset of leaves can be the exact set of maximizers of a selected group.** At a parent with zero, one, two or three desired winners choose, up to permutations, $(0,0,0),(2,1,1),(2,2,0),(2,2,2)$. All satisfy the criterion. The global maximum is two. Every parent uses at most two copies of each address per group.

**Any finite downward-closed pattern of joint compatibility on named groups can be constructed**, assuming each named group can win alone. Assign each inclusion-maximal allowed combination to a leaf, repeating labels on unused leaves. Choose $r$ large enough. For each group construct its maximizing set as the leaves whose labels contain that group. Use sufficiently many copies to make the groups disjoint, all at one length. Then a group collection can win together exactly when it lies in some allowed combination. The command below realizes four groups where every three can win but all four cannot. The same construction gives minimal conflicts of arbitrary size.

This is a statement about **selected** groups. It does not imply arbitrary behavior for the complete groups below. It also explains why retaining just the maximum count, without the winning residues, loses decisive information.

## 4. Complete groups by the position of the first O

Fix the depth $d$ and target restriction $m=a+3^q t$, $q\ge1$, $a$ a unit. For each first O position $e$ take **every** proper unit path with that position. The all-D word contributes one. The maximum over all $m\equiv3\bmod4$ within a residue is computed exactly by discarding impossible slopes, then keeping the arithmetic predicates. Each retained word has a finite floor and a common sufficiently large lift satisfies all those floors at once. A prescribed finite upper cap would require extra checks.

The Python generator attaches each word to the two children of its matching ternary parent and propagates scores down the tree. A leaf now gives a vector of simultaneously attainable counts. For each group record the leaves attaining its maximum. A minimal conflict is a minimal collection of those sets with empty intersection. The prior [eight-step example](Shared-targets.md) has independent sum 11 and true maximum 10.

**A pairwise test fails at depth ten.** For $m=4\bmod9$ the only nonconstant groups are $e=2,6,8$. Their absolute maxima are 10, 4 and 3. The following rows are actual simultaneous counts.

| $m$ | $e=2$ | $e=6$ | $e=8$ | Maximizing pair |
| ---: | ---: | ---: | ---: | --- |
| 31 | 7 | 4 | 3 | 6 and 8 |
| 1219 | 10 | 2 | 3 | 2 and 8 |
| 1615 | 10 | 4 | 1 | 2 and 6 |

To see the contradiction, write $m=4+9t$. The following are upper bounds attained separately in each column.

| Group | $t=0$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 2 | 10 | 4 | 6 | 9 | 4 | 10 | 7 | 6 | 10 |
| 6 | 2 | 2 | 4 | 4 | 2 | 3 | 3 | 2 | 4 |
| 8 | 3 | 2 | 1 | 3 | 2 | 1 | 2 | 2 | 1 |

The columns are residues of $t$ modulo nine. The maximizing sets $\{0,5,8\}$, $\{2,3,8\}$ and $\{0,3\}$ have empty intersection. Including all D, the sum of independent maxima is 18. Sharing one digit leaves the upper bound 18. Sharing two lowers it to 17. Sharing all relevant digits gives an exact maximum of 16, attained at 1219.

### What the finite census tells us

For $1\le d\le27$ the C++ sweep checks all unit classes $a\bmod3^q$ with $q\ge1$. At $q>\lfloor d\log_3 2\rfloor$ all relevant digits are fixed, so no new conflicts occur. Each count refers to a tuple $(d,q,a,K)$ with $K$ a minimal conflicting set of first-O positions. Different tuples can be related by symmetry or refinement.

| Size of minimal conflict | Count | First depth |
| --- | ---: | ---: |
| 2 | 1,654,063 | 5 |
| 3 | 1,900 | 10 |
| 4 or more | 0 | none through 27 |

The sweep reverses the ordering of ternary digits so a predicate occupies a parent interval minus one child interval. It records changes at interval boundaries. For each tree node retain the vector of group maxima and the inclusion-maximal sets of groups attaining those maxima together. Intersect each child's simultaneous sets with the groups tying the parent maximum in that child, then take the maximal sets of the union. This recurrence is exact because each target is in one child. A conflict lies in no retained set while every one-element deletion lies in at least one. A constant interval has no conflicts at any finer precision.

**Open question.** Must every incompatibility of these complete first-O groups have a witness of size at most three at arbitrary depth? The census cannot establish this. Section 3 shows that a proof would have to use the structure of complete groups. No bound on the number of alternatives alone forces an orbit to close or excludes a nontrivial cycle.

## Run from the experiments directory

~~~sh
python inverse_rules.py inspect DODDDD DDDODD DDDDDO
python inverse_rules.py realize 2 7 --copies 3
python inverse_rules.py branches 8 5 2
python inverse_rules.py branches 10 4 2 --reveal 2
python inverse_rules.py design ABC ABD ACD BCD
python test_inverse_rules.py
g++ -std=c++17 -O3 -Wall -Wextra inverse_rule_census.cpp -o inverse_rule_census
./inverse_rule_census
~~~

The Python checks use independent inverse steps, including 528,374 predicate checks, 45,760 families with cap tests, all 166 nonempty antichains of nonempty subsets of up to four available labels in a four-label universe, two additional designs, and 2,084 complete-group reports through depth 11. The C++ check additionally compares all 486 lifts at the two marked examples of depths 10 and 17. Search costs grow rapidly with depth. The paper proofs and executable checks are separate from Lean verification.
