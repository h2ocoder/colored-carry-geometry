# How many first contractions can a parity word contain?

Use the shortened positive map $T(x)=x/2$ on even inputs and $(3x+1)/2$ on odd inputs. A bit records the parity of the input. Let $n$ be the length, $s$ the number of ones, $S_j$ the number of ones in the first $j$ bits, and
$$
R_j=3^{S_j}/2^j,\qquad R_0=1,\qquad p=\log_3 2.
$$
For the separate count theorem for actual first drops in ordinary steps see [First-drop counts](First-drop-counts.md).

A cut occurs at $j>0$ when $R_j$ is strictly smaller than every earlier $R_i$, including $R_0$. Call a word ending at its first cut an **atom** here. Its total multiplier is below one and each nonempty proper prefix has multiplier greater than one. Distinct prefix lengths always have different multipliers by unique prime factorization.

The count theorem below concerns abstract words **ending at a cut**. They can all be realized as finite parity itineraries. Demanding an actual first drop or an integral return at the endpoint imposes further conditions.

## 1. The exact interval

Fix $0\le s<np$. Across all words with these counts ending at a cut, the attainable numbers $r$ of cuts are **every integer** in
$$
\boxed{\quad n-\lfloor s\log_2 3\rfloor\ \le r\le\
\min_{\substack{C,D\in\mathbb Z_{>0}\\ C/D>p}}(Cn-Ds).\quad} \tag{1}
$$
Cutting at the successive record minima is the unique parsing into atoms. Multiplicativity makes the next cut precisely the first contraction of the remaining suffix measured from its new start.

A word is **primitive** if it is not a proper power and **unbordered** if no proper nonempty prefix equals a suffix. Both extra requirements leave the same interval, with just these exceptions removed from it when $r\ge2$.

* $s=0$ forces a power of the one-bit word 0.
* $(n,s)=(2r,r)$ forces a power of the two-bit word 10.

Here are three unbordered examples with $n=15,s=9$. The separators mark the ends of atoms. The last columns show actual integer trajectories using the least positive representative of each word.

| Word | Cuts | Start | Values at cuts | Actual first drop time |
|---|---:|---:|---|---:|
| 111111111000000 | 1 | 5631 | 3383 | 15 |
| 1111110000 · 11100 | 2 | 5695 | 4055, 3422 | 10 |
| 11100 · 11100 · 11010 | 3 | 823 | 695, 587, 496 | 5 |

All have multiplier $3^9/2^{15}$. They differ in the order of operations and the additive term.

## 2. Constructing every count in (1)

An atom with $t$ ones ends in zero. Just before the last step the multiplier is at least one. Thus its length is exactly
$$
k(t)=1+\lfloor t\log_2 3\rfloor,
$$
including $k(0)=1$. For every $t$, the word of $t$ ones followed by $k(t)-t$ zeros is an atom. For parts $t_i$ summing to $s$, the sum of their lengths is at most $r+\lfloor s\log_2 3\rfloor$, giving the lower bound. One part of weight $s$ and the remaining parts of weight zero attain that bound for $r=n-\lfloor s\log_2 3\rfloor$.

For any $C/D>p$, the integer $Ck-Dt$ is at least one for each contracting word of length $k$ and weight $t$. Add over the atoms to get the upper bound. The following Stern–Brocot construction finds a certificate of equality using only two generator vectors.

Write vectors as (length, ones), slope as ones divided by length. Start with $L=(1,0)$ and $U=(1,1)$ bracketing $p$. Let $V=L+U$. If its slope exceeds $p$, replace $U$ by $V$. If its slope is below $s/n$, replace $L$ by $V$. Otherwise stop. All replacements preserve $\det(L,U)=1$ and keep $s/n$ and $p$ in the bracket. If this never terminated, the bracket width would tend to zero because it is the reciprocal of the product of the two lengths and one length increases at each step. This contradicts $s/n<p$.

At termination $L,V$ both contract and bracket $s/n$. Since $\det(L,V)=1$,
$$
(n,s)=aL+bV,\qquad
a=\det((n,s),V)\ge0,\quad b=\det(L,(n,s))\ge0
$$
with integral $a,b$. Write $U=(D,C)$. Both generators have cost one under $(k,t)\mapsto Ck-Dt$. Each can be realized by a single atom. Indeed, put all ones first, then all zeros. A proper contraction in this order would split the generator into two contractions, since the leftover zeros contract as well. That would cost at least two. Concatenating $a+b=Cn-Ds$ such atoms attains the optimum. This proves that the minimum over upper rational slopes in (1) is attained.

To construct an intermediate $r$, start at the maximum and merge any pairs of odd counts until $r$ parts remain. The new sum of lengths is at most $n$ since $k(x+y)\le k(x)+k(y)$. Transfer ones to the first part one at a time from all other parts. When all ones are concentrated there, the sum of lengths is at least $n$ by the prescribed lower bound on $r$. One transfer changes the length sum by at most one because every increment $k(t+1)-k(t)$ is either one or two. Stop at the first equality. The resulting list gives a word with exactly the required counts and cuts.

## 3. Choosing an unbordered word

Every nonempty suffix of an atom is contracting, since deleting a proper prefix divides its multiplier by a number at least one. Thus an atom is itself unbordered. If we have at least two distinct atom types, group equal types consecutively and put a type of maximal length first. A hypothetical nonempty proper border starting inside an atom would begin with a contracting proper suffix shorter than the first atom. The identical prefix cannot contract that early. So it starts at an atom boundary. It must then be a concatenation of whole atoms and the identical prefix has exactly the same parsing. This is impossible for a nonconstant grouped list. A later start in its first group meets the second type earlier, while a start in any other group already has a different first type.

If all parts have equal weight $t$ and $r\ge2$, the following changes supply distinct types where possible.

* For $t\ge3$ replace one all-ones-first atom by $110\,1^{t-2}0^{k(t)-t-1}$. The multiplier at 110 is $9/8$, then it grows before the final run of zeros. The first contraction remains at the last step.
* For $t=2$ replace two parts $2,2$ by $0,4$, since $k(2)+k(2)=8=k(0)+k(4)$.
* For $t=1$ the counts are $(2r,r)$. Since $k(v)\ge v+1$ with equality only for $v=0,1$, every part must have weight one. The only possible atom is 10.
* For $t=0$ all bits are zero.

An unbordered word is primitive. The last two cases therefore account for all missing primitive representatives as well.

## 4. What an actual first drop adds

Suppose $x_j=T^j(x)$ and $x_n<x\le x_j$ for $0\le j<n$. For each $j<n$, the suffix from $j$ to $n$ has multiplier $R_n/R_j$ and nonnegative additive term. This forces $R_n<R_j$, so the word ends at a cut. In every atom all internal states are strictly greater than the input to that atom. Checking the initial value against the cut values alone therefore suffices.

Every actual first-drop word is unbordered for another reason. If a proper prefix were also a suffix, the same increasing affine function would send $x$ to a value at least $x$ at the prefix, and an input at least $x$ to a value below $x$ at the suffix. That is impossible.

For a fixed atom of length $k$ and weight $t$, write $2^k T^k(x)=3^t x+B$ on its parity class. The first drop occurs at the end exactly when
$$
x>H=\frac{B}{2^k-3^t}.
$$
Also $H\le 2^{k-2}$, with equality only at 10. To see this expand the affine term,
$$
B/3^t=\frac13\sum_{\substack{0\le j<k\\ \text{bit }j=1}}\frac1{R_j}\le t/3.
$$
Here bits are numbered from zero. For $k<128$ the checker verifies $4t3^t\le3(2^k-3^t)2^k$ for every contracting pair, with equality only at $(2,1)$. For larger $k$, Lagarias, [Ternary expansions of powers of 2, Lemma 2.2(i)](https://arxiv.org/pdf/math/0512006), gives $\lambda=k\ln2-t\ln3\ge(\ln3)k^{-13.3}/1200$. Hence
$$
H\le \frac{t}{3(e^\lambda-1)}<400k^{14.3}<2^{k-2}.
$$
The last inequality holds by integer powers at 128 and the ratio decreases thereafter by logarithmic differentiation.

Each $k$-bit word selects a single residue class modulo $2^k$. Indeed the two lifts of a prefix modulo $2^{j+1}$ differ by $2^j$ and their $j$-step outputs differ by $3^{S_j}$, so the next bit selects one lift. Thus every atom gives a first drop for **all lifts except possibly its least positive representative**. A word with multiple atoms can be an actual first drop for at most one integer, since its very first atom must have failed to drop at that least representative. Ruling out such failures for all $x\ge2$, including starts that never drop, is the [coefficient stopping time conjecture of Terras](https://arxiv.org/abs/2502.00948).

## 5. A cyclic consequence

Start a primitive positive integer cycle at its minimum. Each proper nonempty suffix takes a strictly larger input back to the minimum, so it contracts. The full multiplier is also below one by the positive affine term. Therefore the word ends at a cut. The cuts are intrinsic to the cyclic order. Exactly at a cut, all suffixes of lengths 1 through $n$ ending there contract, as each is a suffix of an atom followed by whole atoms. At an interior position the prefix from the preceding cut expands.

Apply (1) to the 115 count pairs through $2^{41}$ surviving the [odd fraction test at 0.1243](Shared-lifts.md). All allow one cut in the abstract model. The largest upper limit is 19, and exactly three pairs **force** a single cut.

| Period | Odd inputs |
|---:|---:|
| 114,208,327,604 | 72,057,431,991 |
| 217,976,794,617 | 137,528,045,312 |
| 1,411,629,234,715 | 890,638,885,193 |

The [38-digit example](Cycle-spread.md) also forces one cut. At any such period a cycle word starting at the minimum would have to be an atom with exact equality $x=H$ at its least positive lift. This is a necessary integrality test and leaves the existence question open.

The [Python checker](../experiments/drop_factor_counts.py) uses exact integer and rational comparisons. It tests all 131,070 nonempty binary words of length at most 16, checks 203 constructed representatives, and computes the large-period bounds without expanding their words. No literature priority or Lean verification is claimed.

## 6. Corollary on primitive circular classes

Let $a(n,s)$ count atoms, $A(z,u)=\sum a(n,s)z^nu^s$, and $c(n,s)=\binom ns$ for $0\le s\le n$, $n\ge1$, $3^s<2^n$, with $c=0$ elsewhere. Put $F(n,s,r)=[z^nu^s]A^r$. Then
$$
-\log(1-A)=\sum_{n\ge1,s\ge0}\frac{c(n,s)}n z^nu^s,
\qquad
P(n,s,r)=\frac1r\sum_{d\mid\gcd(n,s,r)}\mu(d)\,F(n/d,s/d,r/d).
$$
Here $P$ counts primitive circular classes with exactly $r\ge1$ cuts up to rotation. The Möbius function $\mu(d)$ vanishes when a prime square divides $d$ and equals $(-1)^j$ for products of $j$ distinct primes.

**Proof.** Every contracting word has a circular cut at its smallest prefix multiplier, including all prefixes from length zero to $n$. A suffix crossing the start has multiplier equal to the total multiplier times the ratio of that minimum to an earlier cyclic position's prefix multiplier, hence contracts. Other suffixes contract by strict minimality. Rotate to end at this cut. By §5 the circular cuts are exactly the atom boundaries. Thus $F$ counts ordered lists whose linear words end at a cut. Mark one of the $r$ cuts in a general linear word and rotate it to the end while marking the original start. This is a bijection even for periodic words with positions indexed. Consequently $nF/r$ counts all linear words with $r$ circular cuts. Summing over $r$ proves the formal series identity.

If an ordered word is a $d$-fold power, its primitive root contracts. Rotation by the root length preserves all cuts, so the root ends at a cut and has $r/d$ atoms. Conversely each such root yields a power. Möbius inversion counts the primitive ordered words. Each primitive circular class has exactly $r$ distinct representatives ending at cuts, proving the second identity.

Differentiation of the first identity with respect to $z$ followed by multiplication by $z(1-A)$ gives the integer recursion $n a(n,s)=c(n,s)-\sum_{j=1}^{n-1}\sum_{t=0}^s a(j,t)c(n-j,s-t)$. The checker uses it with convolution and verifies both counts by enumeration. For $(n,s)=(15,9)$ the 5,005 words split as follows.

| Cuts | Ordered lists | Linear words at all rotations | Primitive circular classes |
|---:|---:|---:|---:|
| 1 | 173 | 2,595 | 173 |
| 2 | 260 | 1,950 | 130 |
| 3 | 92 | 460 | 30 |

The two atoms 11100 and 11010 of length 5 with 3 ones have cubes among the 92 ordered lists in the last row, yielding $(92-2)/3=30$ primitive classes. Prime divisors of the three counts enter exactly here. These are combinatorial candidates before integral closure.
