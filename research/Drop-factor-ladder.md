# The 23rd prime and a factor that survives each first drop

16 December 2026 · [Exact checker](../experiments/drop_factor_ladder.py)
· [The obstruction at 431](Drop-factor-triangle.md)
· [Minimum search](Drop-factor-pairs.md) · [Independent lengths](Drop-factor-bound.md)
· [Original 345 examples](Drop-factor-swaps.md)

Write $P(j)$ for the $j$th prime and $F$ for the first strict
drop, allowing an even landing. Put $p=23$ and $q=P(p)=83$.
A factor replacement survives a drop if for some odd $a$
$$
                       F(pa)=pb,\qquad F(qa)=qb.                  \tag{1}
$$
The question is whether the cofactor changes **in exactly the
same way** on the two actual integer paths. The words can differ.
For instance both $a=689403539417$ and $b=419758989109$ are
prime and (1) holds. Here both starts and both landings are
products of exactly two distinct primes.

**Results.**

* Equal odd count $s$ in (1) is possible exactly for $s\ge21$.
  In fact **any finite list** of such counts, in any order,
  occurs at successive first drops of the two paths. Each
  step uses $k=\lceil s\log_2 3\rceil$ shortened bits, thus
  $s+k$ ordinary operations. In particular this works at 55,
  57, 60, 63, 65 operations and all subsequent such lengths.
  Even allowing different clocks cannot lower the minimum 55.
* Restrict the initial cofactor to a prime power $a=\ell^e$ with $e\ge1$.
  Every nonempty such list is attainable for some odd prime $\ell$
  **if and only if** $4\nmid e$. One can prescribe the prime's
  index modulo any fixed integer. Alternatively one may hold
  the prime fixed and vary the exponent as in §2.
* For arbitrarily many consecutive 55-operation drops the
  gcd of each record and its successor can be **exactly 23**
  on one path and **exactly 83** on the other. Arbitrarily
  many records on the same segment can simultaneously have
  prime cofactors (§4, using Maynard).

These statements are about finite open segments. Strictly
decreasing positive records cannot continue forever.

## 1. Twenty-one certificates imply all lengths

For a shortened word with $s$ ones, $k$ bits and offset $C$,
the map is $(3^s x+C)/2^k$. Require all nonempty proper prefix
slopes above one and the final slope below one. Two such
words with offsets $23c,83c$ suffice for (1) via
$$
        a\equiv -3^{-s}c\pmod{2^k},\qquad b=(3^s a+c)/2^k.
$$
Choose $a$ sufficiently large for strict descent. The
[matching lemma](Drop-factor-pairs.md) also proves that
any finite sequence of these pairs requires just one initial
class modulo $2^{\sum k}$, with all sufficiently large members
working. The [lower bound](Drop-factor-bound.md) excludes
$s<21$.

At $s=21$ write $U=2^{34}$, $V=3^{21}$. There are three choices
$$
       A=501439237,\qquad B=548014405,\qquad C=598346053.
$$
Both words of each pair end in at least two zeros. Delete the
last two bits on both sides. The offsets stay unchanged and
the resulting 32-bit blocks **expand at every nonempty prefix**.

For each $s=21,\ldots,41$ the checker supplies an integer $c_s$
in BASE and verifies both paths, the offsets, and every slope
inequality directly. For example $c_{21}=B$. For $34\le s\le41$
the stored formula combines the 32-bit block with a short suffix.
The complete words are certified directly, with no separate
assumption on that suffix. Now prepend a 32-bit pair with
normalized offset $d\in\{A,B,C\}$ to the word for $s$. The new
normalized offset is exactly
$$
                     c_{s+21}=3^s d+2^{32}c_s.                  \tag{2}
$$
All prefixes of the joined pair still expand, including the old
endpoint, because its slope exceeds $1/2$ and $3^{21}/2^{32}>2$.
Append zeros through the first crossing of slope one. This gives
the required length and leaves (2) unchanged. Induction covers
every $s\ge21$, with at least $3^{\lfloor(s-21)/21\rfloor}$
different word pairs for each $s$ by reading the 32-bit blocks.
Changing words at fixed counts thus gives freedom inside one
drop as well as between drops.

## 2. Which exponents allow a replacement?

The 21 base choices all give $a\equiv89\bmod128$.
In particular $89=P(24)$ and $23\cdot89=2^{11}-1$.
That numerical link is incidental to the proof. The construction
using any of $A,B,C$ at the front always has $a\equiv9\bmod16$
since (2) preserves that condition from the first block. Further
drops only refine the starting residue.

Let $2^N$ be the modulus of the entire list. Odd powers
permute the odd classes. For $e$ even and $v=v_2(e)$ the
image of the $e$th power map on odd classes consists exactly of
$$
                      1\bmod 2^{\min(N,v+2)} .
$$
Indeed odd squares are 1 modulo 8, and
$v_2(5^{2^i}-1)=i+2$ by successive squaring. Powers of $5^e$
therefore already exhaust that subgroup. The required initial
residue is 9 modulo 16. It is 1 modulo 8 and not 1 modulo 16.
So if $4\nmid e$, meaning $e$ odd or $v=1$, there is an odd
root of the required initial residue. Choose
$\ell$ prime in that class. One may even prescribe the residue
of its index, by the [joint occurrence theorem](Drop-prime-boxes.md).
For $4\mid e$, **every** odd $\ell$ gives $a\equiv1\bmod16$.
Then $83a\equiv3\bmod16$ drops by the word 1100 to
$(9\cdot83a+5)/16$, which is never divisible by 83. This
obstruction is independent of the count or the other path.

*Corrected 17 December 2026.* An earlier version stated the
criterion as $8\nmid e$. The image of the $e$th power map for
$v=2$ is already $1\bmod16$, which misses the required class.
With one matched drop of 55 operations, explicit primes $\ell$
exist for $e=1,2,3,6,10$ and no odd root exists for $e=4,8,12$.
See [the sign mirror](Sign-mirror.md) §5.

**Hold the bases fixed instead.** If $g\equiv17\bmod32$,
its powers run through all residues $1\bmod16$ modulo $2^N$,
since $v_2(g^{2^i}-1)=4+i$. Thus each row below can attain
every prescribed list by choosing $m$ in one class modulo
$2^{N-4}$ and sufficiently large.

| Initial cofactor $a$ | Initial residue mod 16 | Generator $g$ |
|---|---:|---:|
| $15\cdot23^{1+2m}$ | 9 | $23^2$ |
| $83^{2+4m}$ | 9 | $83^4$ |
| $3\cdot83^{1+4m}$ | 9 | $83^4$ |

For example to start with the middle template $B$ in the
first row, the exact exponent class is
$1+2m\equiv248894161\bmod 2^{31}$. The checker recovers it by
adding one bit at a time, without constructing that power.
In the first row the actual starts are $15\cdot23^{2+2m}$
and $15\cdot23^{1+2m}\cdot83$. This replaces exactly one copy.

A pure cofactor $a=23^e$ **never** works. For $e$ even it
is 1 modulo 16, and for $e$ odd both starts are 1 modulo 4,
so the drops have offset 1. For $a=83^e$ the same two
obstructions leave only $e\equiv2\bmod4$, and the second row
realizes arbitrarily long lists within this class. This is a
necessary class, not a claim that every exponent in it works.

The prime index can itself be used as an input. Give two
independent finite lists, one for the pair with $a=15j$
and another with $a=15P(j)$. The two congruences on $a$
give a residue on $j$ and an odd residue on $P(j)$ since 15
is invertible. The [same theorem](Drop-prime-boxes.md) gives
infinitely many simultaneous realizations, even with separately
chosen open phase windows for $j$ and $P(j)$. This concerns
unrestricted $j$, with no claim that $j$ is prime. In particular
the lists at an index and at its prime need not agree.

## 3. Controlling the gap as well

Fix $M$ coprime to 6. At $s\ge21M$, prepend $M-1$ blocks
in (2), choosing $B$ or $C$ independently, to a remaining word
of at least 21 ones. Each switch changes the final normalized
offset by a unit modulo $M$ since $C-B=3\cdot2^{24}$ and
the weights are products of powers of two and three. Each
new choice grows a non-full set of residues by at least one,
since a unit translation cannot preserve a proper nonempty set.
This gives **every** $c\bmod M$. In particular we can prescribe
any sequence of boundary cofactors modulo $M$ by choosing
$c\equiv2^k b-3^s a\bmod M$ and imposing the first residue by CRT.

For $M=23\cdot83=1909$, just **ten** front blocks with all three
choices suffice. Starting from $R_0=\{0\}$ take
$R_{i+1}=V R_i+2^{32i}\{A,B,C\}\bmod M$.
The successive sizes are $3,9,27,78,223,549,1148,1722,1903,1909$.
The remaining word multiplies that set by a unit and translates it.
Hence every $s\ge231$ works. Put every cofactor equal to 1
modulo 1909. Both actual gaps are then multiples of 1909 and
the cofactors are units at both primes. This is compatible with
all the permitted variable-prime powers in §2 by taking the
root prime also 1 modulo 1909.

The original stride $2^{12}-3^7=1909$ occurs **too early** for
(1). The next count with $1909\mid2^k-3^s$ is $(s,k)=(998,1582)$.
The next one with coprime counts is $(5981,9480)$. Both admit
the replacement with both gaps divisible by the stride factor
1909. The checker tests all intervening counts and traces a
single sequence $231,998,5981$ on each path, 11,429 shortened
bits per path. The [stride graph](Drop-stride-chains.md)
gives infinitely many more primitive hits.

## 4. Exact gcds and many prime cofactors on one pair of paths

Alternate the templates $A,C$ at $s=21$. Put $R=1909AC$ and
$$
     r=\frac{VA+UC}{U^2-V^2},\qquad
     t=\frac{VC+UA}{U^2-V^2}\pmod R.
$$
Direct gcd checks show both numerators and the denominator
are units. The maps alternate $r\to t\to r\bmod R$. Start
in class $r$ using CRT with the binary condition. Every cofactor
is a unit modulo $R$. Any common divisor of neighboring cofactors
divides the corresponding $A$ or $C$, hence is 1. Thus every
adjacent pair of actual records has gcd **exactly** 23 on the
first path and **exactly** 83 on the other.

For any fixed $L$ one can additionally obtain at least $L$
different stages with prime cofactors on this same pair of paths.
Here are the sieve details. Choose a sufficiently large fixed
number $m$ of candidate stages. The two-step map is an affine
permutation modulo every prime $5\le l\le m$ outside $R$.
Choose a common multiple $d$ of their permutation orders, or
1 for the empty list. Take candidates at stages $2di$ for
$0\le i<m$, numbered from the initial cofactor, and run at
least one more full drop beyond the last candidate.

Impose the initial residue 1 modulo those additional primes
and modulo 3, together with $r\bmod R$ and the binary condition.
Vary the initial cofactor over that progression. The $m$
candidate cofactors are distinct positive-leading integral
linear forms with different slopes, since each step multiplies
the slope by $V/U$. They are pairwise nonproportional because
each later form is a positive multiple of an earlier one plus
a strictly positive constant.

All candidates are odd, are units at the primes of $R$ and
are 1 at the additional primes up to $m$. After the first step
they are nonzero modulo 3 since neither template is divisible
by 3. At primes larger than $m$ outside $6R$ all leading
coefficients are units, hence at most $m$ residues are forbidden.
This is an admissible system. Apply the fixed-linear-form
[Maynard argument with hypotheses checked here](Drop-prime-common-landing.md)
to obtain at least $L$ prime values at once for infinitely many
parameters. The chosen prime cofactors decrease strictly,
so are distinct. Starting with more primes and using pigeonhole
one may require the selected prime indices to agree modulo any
fixed integer, in an unspecified common class. The sieve does
not ensure consecutive prime stages or primality at two
preassigned stages. The example opening this note certifies
one adjacent pair separately.
