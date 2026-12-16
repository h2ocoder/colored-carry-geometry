# What prime indices predict about phase reversals

16 December 2026 · [Exact checks](../experiments/drop_prime_phase.py)
· [Return times and offset control](Drop-prime-returns.md)
· [Index and prime together](Drop-prime-boxes.md)
· [Integer candidates](Drop-prime-candidates.md)

There are two different occurrences of 23 here. The old length-19
first-drop stride is $2^{12}-3^7=23\cdot83$, with $83=P(23)$,
the 23rd prime. The phase rotation uses $3^{12}-2^{19}=23\cdot311$.
The shared factor explains why some entire resets can change timing
without changing the numerator modulo 23. The same invariance
modulo 83 is impossible. Also, a **prime reset label** excludes
a simultaneous slope hit at 23 and 83. A **prime number of remaining
nodes** allows such hits in every open phase interval.

These are results about the count law and its standard paired words.
For application to a cycle retain the [phase hypotheses](Drop-phase-lock.md)
including a line, halving cap four, the two landing conditions, and
the stated order and placement restrictions where used. A number is
called a candidate only for the tests actually imposed.

## 1. Labeling a low cut

Write $P(j)=p_j$, one-based, and put
$$
 v=9/8,\quad g=\log_2 v,\quad \eta=6-1/g,\quad
 \rho=2\eta,\qquad c=v^6/2=3^{12}/2^{19}.
$$
At a proper cut with $i$ nodes remaining the [phase law](Drop-phase-lock.md)
gives
$$
 r_i=\lfloor i\eta\rfloor,\quad q_i=6i-r_i=\lceil i/g\rceil,\quad
 \phi_i=\{i\eta\},\quad
 K=3q_i+i,\quad s=2q_i,\quad
 \lambda_i=3^s/2^K=c^i v^{-r_i}=v^{\phi_i}.
$$
The phase is also visible on the first-drop scale since
$\{s\log_2 3\}=g\phi_i$. Indeed for a proper standard word with
the count law down to its terminal, every nonempty prefix has
slope above one. Induct on the child, using the expanding $O,A$
and the final $Z=11000$ whose minimum prefix slope including its
end is at its end. Thus appending a zero gives a genuine first-drop
family of slope $\lambda_i/2<1$ on all sufficiently large lifts
of its parity class. For its gap $d$ from start $u$,
$2^{K+1}d=(2^{K+1}-3^s)u-C_i$, where $C_i$ is the unread
numerator offset. One can fix $u$ modulo any odd prime separately
in each parity class. This does not identify the starts.

A pair uses two layers, in placements $12$ or $21$.
Inward motion subtracts $\rho$ modulo one. A low start has
$0<\phi_i<\rho$. The positive label $r=r_i$ occurs at exactly
two low indices
$$
                  i_-=\lceil r/\eta\rceil,\qquad i_+=i_-+1 .
$$
This follows from $r/\eta<i<r/\eta+2$. A path of specified parity
visits exactly one. Inward passage to the next low decreases $r$
by one. Assume enough proper layers throughout (e.g. $r\ge2$).
A count is 3 iff $\phi_i<\eta$, and otherwise 4. Thus the first
pair of counts is $34$ at $i_-$ and $43$ at $i_+$. The remaining
pairs of that reset are all $44$. There are four or five pairs
in total, exactly four at $i_-$, since their number is
$\lfloor(1+\phi_i)/\rho\rfloor$ and $1/9<\eta<1/8$.

## 2. All primes insensitive to one whole reset

Fix the deeper tail and the surrounding word. Let $C_i$ be the
offset in $(3^s u+C_i)/2^K$. Form the gcd of all differences of
$C_i$ over the reset's placements, removing powers of two and
three. It equals **5 times the product of the qualifying rows**
below. A row qualifies precisely at $i_-$ with $r$ in the given
class modulo $m$. The last column instead records the slope
test $\lambda_i=1\bmod p$ at either low index.

| $p$ | $c\bmod p$ | $m=\operatorname{ord}_p(v)$ | $w=2^{18}/3^{11}\bmod p$ | Qualifying $r$ for even / odd $i$ | Slope hit $r$ for even / odd $i$ |
|---:|---:|---:|---:|---:|---:|
| 23 | 1 | 11 | 13 | 2 / 2 | 0 / 0 |
| 311 | 1 | 155 | 157 | 74 / 74 | 0 / 0 |
| 131 | −1 | 130 | 64 | 94 / 29 | 0 / 65 |
| 8059 | −1 | 8058 | 4028 | 2011 / 6040 | 0 / 4029 |

**Proof.** Let the two counts be $a,b$. The
[flank calculation](Drop-phase-moduli.md) gives changes
$\Delta=45/64$ and $\kappa_b\Delta$ in the left and inverse
right outputs, with $\kappa_b=(8/3)v^{-b}$. Their slopes are
unchanged. Thus switching a single pair changes the intercept
at its start by
$$
              R\Delta(\lambda_{\rm child}-\kappa_b),
$$
where $R$ is the forward right slope of the pair and the child
is the block after both layers. This follows by inserting the
changed left output in the child and subtracting the inverse
right translation before multiplying by $R$. Changes add.
Multiplying up to an outer numerator contributes only units away
from 2 and 3. All reductions of fractions below use these units.

After removing $\Delta$, a common prime power must have
$\lambda_{\rm child}=\kappa_b$ at *each* pair modulo that power.
Two successive $44$ pairs force $c^2=1$ because their child
slopes are in ratio $c^2$. The integer
$$
 3^{24}-2^{38}=(3^{12}-2^{19})(3^{12}+2^{19})
                 =23\cdot311\cdot131\cdot8059
$$
is squarefree. In particular 5 occurs just once from $\Delta$.
The first pair contributes $c^2/v$ in slope and each later pair
$c^2$, so all child slopes now equal $v\lambda_i$ modulo the
prime. Equality of the $\kappa_b$ forces first counts $34$,
since $v-1=1/8$. The remaining condition is precisely
$\lambda_i=\kappa_4/v=w$. This proves necessity and sufficiency.
Substitution of $c^iv^{-r}$ gives the table by finite powering.
Multiple rows can qualify, for example 23 and 311 at $i=7380$,
$r=849$.

**A restriction at closure.** For $t=1,2$,
$\gcd(3^{24}-2^{38},2^{18}-t3^{11})=1$. Hence for every prime
$p\ge7$ dividing $t2^K-3^s$, some switch changes $C_i\bmod p$.
Pairing schedules by this switch shows that at most half give
any specified residue at that prime. This applies to the raw
determinant ($t=1$) and appended-zero stride ($t=2$).

The same argument applies at a cycle root with the first four
pairs standard and paired. The [forced counts](Drop-spine-crt.md)
are $34,44,44,44$ there. The proof just uses their slopes and
the actual root slope, without a proper-cut floor formula at
the root. Thus every $p\ge7$ dividing $2^N-3^{2q}$ rules out at
least half the root placements for each fixed tail, by $p\mid C$.
Different primes can rule out the same schedules. No multiplication
of these fractions is justified.

## 3. When the timing itself can change

Take
$$
                   0<\phi_i<9\eta-1 .
$$
This is a nonempty portion of the $i_-$ window. At the last of
the four pairs the phase is $1+\phi_i-6\eta\in(\rho,3\rho/2)$.
With at least three proper pairs available there, the
[reversal bounds](Drop-phase-lock.md) give $d_{\rm last}>2.511$
for $12$ and $d_{\rm last}<2.488$ for $21$, where $d_{\rm last}$
is the intercept. Thus the return to negative sign relative to
$5/2$ shifts by one pair. If $r\equiv2\bmod11$, every choice
leaves $C_i\bmod23$ unchanged.

The checker uses the indicated counts, alternating placements
$1,2,\ldots$ **after** the reset and terminal $OA^4Z$. It composes
each whole word separately.

| Nodes $i$ | Label $r$ | Schedules | Distinct $C_i\bmod23$ | Distinct $C_i\bmod83$ |
|---:|---:|---:|---:|---:|
| 18 | 2 | 16 | 1 | 16 |
| 19 | 2 | 32 | 2 | 16 |
| 113 | 13 | 16 | 1 | 11 |
| 114 | 13 | 16 | 2 | 16 |

In particular the earlier ambiguous example $113=P(30)$ has
$r=13=P(6)$ and lies in the displayed timing window. Its
neighbor 114 keeps the label but changes the count order. The
primes 23 and 83 themselves both have $\phi_i>2\rho$, so both
are in the high phase when used as node counts.

## 4. Which index is prime?

**Prime nodes.** For $i=P(j)$ the phase is uniform modulo one.
More precisely for fixed $m$, $r_i\bmod m$ and $\phi_i$ have
the product of uniform limiting laws, even within a fixed reduced
progression of primes. Apply [Vinogradov's theorem](https://www.math.purdue.edu/~twooley/publ/20240627welldist.pdf)
to $\eta/m$. Restricting to a progression works by expanding the
indicator in additive characters, since adding a rational to a
nonzero integral multiple of the frequency keeps it irrational.
Use the [prime number theorem in progressions](https://personal.science.psu.edu/rcv4/Bombieri.pdf)
for the constant term. Split the resulting unit interval into
$m$ equal pieces. Thus the low fraction is $\rho$, and conditional
on low the invariant fraction is $1/(2m)$ for each row, e.g.
$1/22$ for 23. In the smaller window in §3 the 23 fraction is
$1/11$. This is a limit over counts, with no assumption that
cycles sample them.

**Prime reset labels.** On one parity take $r=P(j)$ and use
its unique low index of that parity. For fixed $h$ the residue
of $i_-=\lceil r/\eta\rceil$ modulo $h$ is uniform even conditional
on a reduced class of $r$ modulo any fixed modulus. Use the same
argument with frequency $1/(h\eta)$. Thus $i_-$ is selected half
the time. Invariance modulo 23 now has frequency $1/20$ since
$r\equiv2\bmod11$ has prime frequency $1/10$.

The [slope-hit formula](Drop-prime-returns.md) is
$$
  p\mid D_i=2^K-3^s\quad\Longleftrightarrow\quad
   3r_i-11i\equiv0\pmod{m_p},\qquad (m_{23},m_{83})=(11,82).
$$
For a prime node the two tests have independent limiting frequencies
$1/11,1/82$ even in each open phase interval, by fixing $i\bmod902$
and using the uniform label modulo 902. For example $i=P(1578)=13291$ is a low joint hit, with label
$1529=11\cdot139$. For a prime **label** the
23 test forces $r=11$. At its two low indices 96 and 97 the
83 test gives remainders 43 and 32. **No prime label gives both
hits.** The 83 test alone has frequency $1/41$ on the odd clock
and zero on the even clock. Indeed outside $r=2$ it requires odd
$i$, and selects one of the 41 odd classes modulo 82. Passing
from $i_-$ to the chosen odd index maps two classes to each odd
one. At $r=2$ the even index 18 also fails.

The effect of prime labels in these limits for 23 and 83 is reproduced by
sampling labels coprime to 22. The same rotation argument on
each such progression uses elementary irrational equidistribution.
Here are counts on the odd clock for the first 100,000 labels
of each kind starting at 2 or above.

| Labels | Invariant at 23 | 23 slope hit | 83 slope hit |
|---|---:|---:|---:|
| All | 4,544 | 9,091 | 1,220 |
| Prime | 5,095 | 1 | 2,452 |
| Coprime to 22 | 5,002 | 0 | 2,438 |

For comparison, these are **node** samples. Only the first two
rows have limiting laws proved here. The low column includes
the formal phase at $i=1$ and excludes the boundary $i=2$.

| Nodes | Inputs $j=1,\ldots,J$ | Low | Invariant at 23 | Invariant and in §3 window |
|---|---:|---:|---:|---:|
| $j$ | 100,000 | 23,010 | 1,046 | 320 |
| $P(j)$ | 100,000 | 22,843 | 1,037 | 315 |
| $P(P(j))$ | 100,000 | 22,854 | 1,023 | 304 |
| $P(P(P(j)))$ | 10,000 | 2,252 | 104 | 35 |

## 5. Two cuts on the very same word

The [joint occurrence theorem](Drop-prime-boxes.md) allows
arbitrary open windows for $j$ and $P(j)$, even with both
position residues fixed compatibly. Apply it with frequencies
$\eta/11$ and windows $(2,2+9\eta-1)/11$ at both, requiring
$j$ odd. Infinitely often **both** are in §3 with $r\equiv2\bmod11$.
The checker finds $j=312949$, $P(j)=4454293$, with labels
36005 and 512470. These are nodes on one parity and can be
arbitrarily far apart by prime growth.

On the same standard word starting with $P(j)$ nodes, choose
either reversal timing at each cut independently. All four
choices leave both numerator residues modulo 23 fixed. Indeed
the changes from the inner reset propagate to the outer cut
multiplied by a unit and the outer choices do not affect the
inner word. This is a precise limit on prediction from the
old shared prime.

More generally all 16 divisibility patterns for the two $D_i$
at the two primes occur with both phases in §3, even with
$j$ odd, by the same theorem using $\eta/902$ and the desired
label classes. In this version drop $r\equiv2\bmod11$. Choose
either timing at both locations and prescribe **both** offsets
modulo 1909 arbitrarily. Keep four pairs for timing and use
[17 control pairs](Drop-prime-returns.md) immediately inside each
reset. Work from the inside out. The coefficient of the deeper
offset is a unit modulo 1909, and the two groups are disjoint
for sufficiently large $j$. This shows occurrence, without a
joint frequency claim. Parity lifting realizes each resulting
word on open integer paths. Neither the common integer at the
root nor the least positive CRT representative is supplied by
this construction.

Run `python3 experiments/drop_prime_phase.py`. All floor and
interval decisions use rational bounds for logarithms with
integer comparisons, including the prime samples. For prime
**positions of starts** in an ordered first-drop set see the
separate [rank sieve](Drop-rank-sieve.md).
