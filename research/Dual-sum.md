# What reversing a Collatz word preserves

The first-drop [sum slope](Drop-sum-decoder.md) encodes an ordered word. A **closed orbit total** loses the distinction between the word and its reversal. There is an exact formula for the primes it can hide. Moreover, a bound on every prefix multiplier gives a sharp transition from one possible word to complete freedom of both carries modulo any fixed integer coprime to six.

These statements concern rational loops and candidate words. No nontrivial positive integer cycle is constructed or ruled out in general. [Exact checks](../experiments/dual_sum.py) · [Output](../experiments/dual_sum_results.txt) · [Quantitative proof](Dual-sum-bounds.md).

## 1. A product formula for the missing primes

Use shortened bits $0:x\mapsto x/2$ and $1:x\mapsto(3x+1)/2$. Fix a word $w$ of length $k$ with $s>0$ ones and $D=2^k-3^s>0$. Write $S_i$ for the ones strictly before bit $i$, starting at index zero. Put
$$
B=\sum_{i:w_i=1}2^i 3^{s-1-S_i},\qquad
R=\sum_{i:w_i=1}2^{k-1-i}3^{S_i}.
$$
The two rational closing points are $B/D$ and $R/D$. The latter reads the same branch symbols in reverse order. It does not apply inverse maps. Rotation preserves the reduced denominator, because the branch multipliers are units modulo $D$. In particular, an integral closing point gives an actual integer orbit, with the correct bits forced by the recurrence modulo two.

Let $T$ be the sum of all $k$ shortened inputs, $O$ the sum at bits 1, and $U$ the ordinary total, which also includes each intermediate $3x+1$. The following identities hold.
$$
T=2O+s,\qquad U=5O+2s,\qquad
T(w)=T(\mathrm{rev}\,w),\qquad U(w)=U(\mathrm{rev}\,w).
$$
Indeed, align the forward states $x_i$ and backward-indexed reverse states $y_i$ at the same boundaries. Put $b=w_i$. Then
$$
2x_{i+1}=3^b x_i+b,\qquad 2y_i=3^b y_{i+1}+b.
$$
Multiply by $y_{i+1}$ and $x_i$, respectively, and subtract. This yields
$$
2(x_{i+1}y_{i+1}-x_i y_i)=b(y_{i+1}-x_i).
$$
Summing over the period proves equality of the two marked sums $O$. Summing the forward recurrence gives $T=2O+s$. Inserting the intermediate values gives $U=T+3O+s$.

Write $\operatorname{den}$ for reduced positive denominator and $d_f,d_r$ for those of $B/D,R/D$. Then
$$
\boxed{\operatorname{den}(T)=\frac{D}{\gcd(D,BR)}
=\frac{d_f d_r}{\gcd(D,d_f d_r)}},\qquad
\operatorname{den}(U)=\frac{D}{\gcd(D,5BR)}.
$$
To prove this, $f_i=Dx_i$ is an integer and $2^if_i\equiv 3^{S_i}B\pmod D$. Multiply by $2^{k-1-i}$ and sum over the ones to get $2^{k-1}DO\equiv BR\pmod D$. Since $D$ is odd, this gives both formulas. The second expression for $\operatorname{den}(T)$ follows prime by prime. At $p^e\parallel D$ the exponent in $\operatorname{den}(T)$ is $\max(0,v_p(d_f)+v_p(d_r)-e)$.

Consequently, $T$ is an integer exactly when $d_f d_r\mid D$. For prime $D$ this requires at least one direction to close integrally. If reversal is a rotation and $D$ is squarefree, $T$ integral is equivalent to actual integral closure. The ordinary total admits an extra cancellation at 5.

| Word | $D$ | $B$ | $R$ | $d_f,d_r$ | $T$ | $U$ |
|---|---:|---:|---:|---|---:|---:|
| 11010 | 5 | 23 | 58 | 5, 5 | $193/5$ | 95 |
| 00010011101 | 1805 | 5320 | 437 | 19, 95 | 15 | 35 |
| 000100101 | 485 | 520 | 53 | 97, 485 | $425/97$ | $917/97$ |

The reversal 01011 is a rotation of 11010. In the second row even the shortened total is integral since $19\cdot95=1805$, although every state in both directions is fractional. See [three neighboring windows](Primitive-sums.md) for a way to detect the original denominator.

[Lean](../lean/ColoredCarry/DualSum.lean) proves the scaled marked-sum congruence and reversal identity, including a finite telescoping formula with boundary terms. [The build and axiom audit](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49627811369/job/152840365403) passed at d1698bbb. The denominator consequences and the rest of this note are paper arguments.

## 2. A sharp change at prefix multiplier 3

Fix $s\ge1$, $k=1+\lfloor s\log_2 3\rfloor$, $\alpha=\log_3 2$ and $Q_j=3^{S_j}/2^j$. Require $1<Q_j\le H$ for every $0<j<k$. These words are [first contractions](Drop-factor-counts.md) because $Q_k<1$. They are unbordered and primitive. Indeed every proper nonempty suffix has multiplier $Q_k/Q_j<1$ while every proper nonempty prefix expands. On their parity class, every sufficiently high integer start really does first drop at $k$ because $Dx>B$ eventually.

**Theorem.** At $H=3$ there is exactly one word for each $s$. For every fixed $H>3$ and every fixed $m>1$ coprime to 6, all $m^2$ possible pairs $(B,R)\bmod m$ occur for every sufficiently large $s$. The size needed may depend on both $H$ and $m$.

**The unique base.** At $H=3$ one needs $0<S_j-j\alpha\le1$. Thus $S_j=\lceil j\alpha\rceil$ for $0<j<k$. The increments are bits and $S_{k-1}=s$, so the last bit is zero. The base also shows why any fixed $H<3$ becomes impossible eventually. The fractional parts of $j\alpha$ approach zero from above.

**The free choices.** Let $\eta=\min(\log_3 H-1,1-\alpha)>0$. Select sites $j$ with $1\le j\le k-2$ and
$$
0<\delta_j=\lceil j\alpha\rceil-j\alpha<\eta.
$$
The pair at positions $i=j-1$ and $i+1$ is 01 since $\delta_j+\alpha<1$ and $\delta_j<\alpha$. Change it to 10 or keep it. These pairs are disjoint. Each swap raises only $S_j$ by one, respecting the cap. The change to $(B,R)$ is
$$
v_i=\left(-2^i3^{s-S_i-1},\quad 2^{k-i-2}3^{S_i}\right).
$$
All changes add independently because earlier swaps preserve the number of ones at every subsequent pair boundary. At $H=9/2=3^{2-\alpha}$ these are precisely all internal 01 pairs. In fact for $3<H\le9/2$ these swaps describe the whole admissible family, allowing equality at the cap when $\delta_j=\eta$ and 01 is present. At $\eta=1-\alpha$ equality requires $j=1$, where the first count is already maximal. Each prefix count can exceed the base by at most one, and then its excess must be at one of the indicated sites. The penultimate count is fixed at $s$.

**Generating both coordinates.** Suppose two sites have separation $d$ and intervening odd count $t=S_{i+d}-S_i$. The two coordinates of their vectors differ by factors $r=2^d/3^t$ and $r^{-1}$. Their determinant is a unit modulo $m$ times $4^d-9^t$. We need a group of vectors generating both coordinates simultaneously, even for composite $m$.

Choose two integer pairs $(d,t),(d',t')$ with positive entries, $|dt'-d't|=1$ and both $|d\alpha-t|,|d'\alpha-t'|<\eta/4$. For example start with $(1,0),(1,1)$ bracketing $\alpha$ and replace one side by the sum of the vectors while keeping the bracket. The determinant stays one, the bracket width is $1/(dd')$, both denominators grow because $\alpha$ is irrational, and the two errors are below $1/d'$ and $1/d$, respectively.

Whenever $\eta/3<\delta_j<2\eta/3$, sites $j,j+d,j+d'$ are eligible away from the ends and the odd count differences are exactly $t,t'$. The two numbers $4^d-9^t,4^{d'}-9^{t'}$ are relatively prime. A common prime would be coprime to 6 and the determinant-one relations would force $4\equiv9\equiv1$ there, impossible. The three vectors therefore generate $(\mathbb Z/m)^2$. This follows by the adjugate identity on each two-column matrix and Bézout on the two minors.

Such triples occur with bounded gaps depending only on $H$. An irrational rotation visits any open interval with bounded gaps. Indeed, pigeonholing multiples gives a nonzero signed step of magnitude smaller than half the interval length modulo one. A finite run of multiples of this step forms a net hitting the interval from every initial phase. Consequently we can choose arbitrarily many disjoint triples as $s$ grows.

Starting at the base pair, let $A$ be the nonempty set of residues reached so far. Each new triple increases $|A|$ unless $A$ is already the whole group. Otherwise adding each generator separately would preserve $A$, making it invariant under all translations. Thus $m^2-1$ disjoint triples suffice. This proves the theorem without a distribution assumption. A [quantitative version](Dual-sum-bounds.md) reduces the sufficient length to order $\log m\log\log m$ for fixed $H$ and gives explicit constants for $9/2$.

## 3. Fixed primes, including their full valuations

Given any finite set $P$ of primes at least 5, add a fresh prime $q\ge5$. We can pass every integrality test at all primes in $P$ in both directions while forcing both directions to fail at $q$. This holds for arbitrarily long primitive words, even with $H>3$ arbitrarily close to 3.

Let $h$ be the least common multiple of $p-1$ over $P\cup\{q\}$. For each such prime put $u_p=v_p(2^h-3^h)\ge1$, and put $m=\prod p^{u_p+1}$. Take arbitrarily large $k,s\equiv h\pmod{\varphi(m)}$ with $0<k-s\log_2 3$ arbitrarily small. To see this take $s=h+b\varphi(m)$, and choose $k$ to be the next permitted integer above $s\log_2 3$. The normalized distance to the next permitted integer approaches zero along a subsequence by irrational rotation. Thus $k=1+\lfloor s\log_2 3\rfloor$. Euler's theorem gives $D\equiv2^h-3^h\bmod m$, so $v_p(D)=u_p$ exactly.

Prescribe $B,R\equiv0\bmod p^{u_p}$ at all $p\in P$ and $B,R\equiv1\bmod q$. The theorem realizes both requirements at once by the Chinese remainder theorem. All rotated states are integral at the specified primes, and none are integers because both denominators keep $q$. Primes 2 and 3 never divide $D$.

The minimum of both rational loops can be made arbitrarily high. Every cyclic segment has multiplier at most $H$ by taking a ratio of prefix multipliers, with an extra factor $Q_k<1$ for a wrap. Reversal preserves the collection of segment products. Thus for every rotation of either word, $B_{\rm rot}/3^s=\sum_{i:w_i=1}1/(3Q_i^{\rm rot})\ge s/(3H)$, so every state is at least $s/(3H(2^k/3^s-1))$.

The quantifier matters. The words vary with the finite prime set. This does not defeat a test that chooses a new divisor from the full $D$ of each proposed word.

## 4. A finite construction

At $(k,s)=(65,41)$, $D=420491770248316829$ is divisible by $551=19\cdot29$. There are 23 independent swaps under $H=9/2$. Updating an exact multiplicity table by the two choices at each swap gives these counts.

| Modulus | Possible pairs | Pairs attained | Words with forward residue zero | Words with both zero |
|---:|---:|---:|---:|---:|
| 19 | 361 | 361 | 441,506 | 25,277 |
| 29 | 841 | 841 | 289,262 | 9,919 |
| 551 | 303,601 | 303,601 | 15,232 | 39 |

All $2^{23}=8,388,608$ words are accounted for. The first height cap giving all pairs modulo 551 is $1162261467/268435456\approx4.32976137$. Just below it 302,774 pairs occur. The first simultaneous zero occurs at $531441/131072$. At $(27,17)$ an independent recursion over all admissible prefixes confirms the full distribution modulo 5.

The next divisor settles this restricted example. Factor $D=19\cdot29\cdot17021\cdot44835377399$. Split the 23 swaps into groups of 11 and 12. Group the $2^{11}$ left choices by forward remainder modulo 551 and match each of the $2^{12}$ right choices with its required opposite remainder. This lists every forward survivor once. Reconstructing the word and recomputing both full carries shows that **every one of the 15,232 forward survivors has $\gcd(D,B)=551$** and fails at 17,021. All 39 simultaneous survivors have $\gcd(D,R)=551$ as well. For example the word

    11101101100111010101101110110101011011010111011010101101011011010

has $B=310236748972416847211$ and $R=1328798264934841112938$. Both vanish modulo 551 and give 12,188 and 10,693 respectively modulo 17,021. Thus none of the 8,388,608 words in this height band closes integrally. This is a demonstration of the filter on a restricted family, with no improvement claimed to the known period bound.
