# Forcing a large excursion or a product mismatch within one cycle

[Arithmetic certificate](../experiments/cycle_height_exclusion.py) · [Product theorem](Cycle-product-transfer.md) · [Parity-word bounds](Cycle-product-band.md) · [Power split at the minimum](Cycle-drop-bridge.md)

Let $x_i$ be the odd states of a positive integer cycle with
least odd period $s$, and let $m=\min x_i$. Write
$2^{e_i}x_{i+1}=3x_i+1$ and $F(x_i)=x_{i+1}$.
The shortened map $T$ counts one division by two per step.
Define $H_R=\#\{i:x_i>Rm\}$.

**Computer-assisted theorem.** Assume $m\ge2^{71}$ and
$s\le2^{16384}$. There is no restriction on the maximum.

1. More than $s/2000$ odd states exceed $7m/2$.
   In particular a cycle confined to $[m,7m/2]$ at its odd
   states is impossible.
2. If $H_4\le s/6000$, the cycle contains four distinct odd
   states $u,v,w,z\le4m$ satisfying
   $$
    uvw\equiv z\pmod{192},\qquad
    F^2(u)F^2(v)F^2(w)\equiv -F^2(z)\pmod3 .
   $$
   Each of $u,v,w$ survives four shortened steps, while both
   $z$ and $uvw$ first fall at the fourth step. Thus a cycle
   avoiding this configuration must have more than $s/6000$
   odd states above $4m$.

The first conclusion rules out a range outright. The second
forces a product relation on actual visits even with some
outliers. It does not require the integer $uvw$ to occur as a
state. The minus sign represents failure to preserve a product
modulo three under the odd-to-odd map. The cycle equations do
not themselves require preservation.

The lower cutoff can be supplied by
[Barina's verification](https://doi.org/10.1007/s11227-025-07337-0).
The period cutoff is part of this theorem. The estimates of
[the drift budget](Cycle-visit-count.md) and the
[depth argument](Cycle-drop-bridge.md) have no upper cutoff
on the period.

## 1. Counting windows confined to a band

For a specified $R\le4$ call an odd state low if it is at most
$Rm$. Of the $s$ windows of $k$ consecutive exponents, at least
$s-(k+1)H_R$ have all $k+1$ states low. Every digit inside
such a window belongs to $\{1,2,3\}$ because $3Rm+1<16m$.
Thus all the local counting estimates in
[the band proof](Cycle-product-band.md), §§1–3, apply to
these windows alone. The total period and the minimum still
refer to the whole cycle.

We recall three facts used in the proof.

* If the words of two $k$-digit windows agree, the difference
  of their odd endpoints is divisible by $2\cdot 3^k$.
  All endpoints on one least period are distinct.
* Put $Q=2^{40}$, $P=643173071355$ and add $P/Q-(e_i-1)$
  per digit. The spread of the partial sums on an all-low
  window of $k\le21000$ digits is below
  $\log_2 R+2^{-20}$. The slight surplus covers rounding
  and every additive correction on this window.
* $2m<8230s^2$ and $s>2^{36}$ for the present hypotheses.
  Indeed $\rho=\log_2(3/2)$ and $n=\sum(e_i-1)$ satisfy
  $0<n-s\rho<s/(2m)$ for the entire cycle. The continued
  fraction check in the band proof gives the first estimate.
  The twelve-phase estimate and adjacent fractions in §4
  there give the second. They require only the lower bound on
  the minimum, since each fractional log height advances by
  $\rho$ plus an error below $1/(2m)$ modulo one irrespective
  of the digit. The same continued fraction calculation with
  the smaller cutoff $s\le2^{200}$ gives maximum coefficient
  55, and hence $2m<57s^2$ in that range.

In particular none of these facts needs an a priori restriction
on the height of a state outside a window being counted.

## 2. The factor $7/2$ for large periods

Let $R=7/2$. Use the integer width
$W=\lfloor 1.808Q\rfloor$ in units of $1/Q$.
Indeed $\log_2(7/2)<1.8075$ by $7^{400}<2^{1123}$.
Let $A_j$ count all words of $j$ digits whose ideal spread in
these units is strictly below $W$. To count them, split each
path at its unique minimum, translate this to zero, and count
both sides by adding or subtracting $P-Q(e-1)$ within $[0,W)$.
The [transfer checker](../experiments/cycle_product_transfer.py)
implements this count with the single forbidden symbol 4,
outside the alphabet. No word over $1,2,3$ is excluded by it.

Let $k$ be least with $3^k\ge 2m$. Then $k\le21000$ and
each word has at most one all-low window. With $q=512$ put
$D_j=A_q^{\lfloor j/q\rfloor} A_{j\bmod q}$. Dropping restrictions
between consecutive pieces gives an upper bound $D_k$ on
the number of all-low windows.

For $2^{130}\le s\le2^{200}$ take $(B,C)=(130,57)$ and for
$2^{200}\le s\le2^{16384}$ take $(B,C)=(200,8230)$.
The certificate checks $A_q^2<3^q$ and, for $1\le j\le 2q$,
$$
 (j\le q\ \text{and}\ 5D_j<2^B)
 \qquad\text{or}\qquad 25C D_j^2<3^{j-1}.
$$
The second inequality persists on adding $q$ above the first
block. Since $3^{k-1}<2m<Cs^2$, either test gives $D_k<s/5$.
When $k\le1024$, this gives $H_{7/2}>(4/5)s/1025>s/2000$.
For larger $k$ we use §4.

## 3. Using more than one backward precision for small periods

For $s\le2^{130}$ use the same Stern–Brocot intervals as
[§4 of the band proof](Cycle-product-band.md). In each interval
$b\le s<b+q'$ there is an upper bound $m<m_0$ from the
twelve-phase estimate. Discard those with $m_0<2^{71}$.
There are 162 remaining interval checks. First choose $j$ least
with $2\cdot3^j>3m_0$. Then $j\le512$ and endpoints of
all-low windows with a common word cannot be distinct, because
their difference is at most $(5/2)m<3m_0$. When $A_j<0.97 b$
this suffices.

The remaining 26 cases use a different count. For these, count
endpoints $y$ with all $j$ preceding odd visits ($j\le210$) and $y$ itself
low. Refine the incoming exponent word one digit at a time,
working backwards. For an already fixed word of $i$ digits
with sum $E$, the endpoint satisfies
$$
 \frac{3^i}{2^E}\le\frac ym
 \le\frac{3^i}{2^E}\frac72\exp(210/(3m))
 <\frac{3^i}{2^E}\frac{U}{G},\qquad
 G=2^{40},\qquad U=7G/2+2 .
$$
This follows by composing the step ratios from the corresponding
earlier state. Intersect all the resulting intervals, rounding
outwards to multiples of $1/G$. If the resulting interval
is $[l/G,h/G]$, set
$$
 n_0=1+\left\lfloor\frac{(h-l)m_0}{2G3^i}\right\rfloor .
$$

For this **fixed word**, all possible endpoints fit in at most
$n_0$ consecutive slots spaced $2\cdot3^i$ apart. For each
increase by one slot, the state $i$ digits earlier increases
by $2^{E+1}$, by subtracting the affine equations. Hence in
every three consecutive slots one would make that earlier state
divisible by three. This cannot occur on a cycle, since an
odd-to-odd step always produces a unit modulo three. The slot
bound is therefore $n_0-\lfloor n_0/3\rfloor$.

Use the **smaller** of that bound and the sum of the bounds
for the three possible preceding digits. Empty intervals cost
zero. At depth $j$ use just the slot bound. This is the function
`backward` in the certificate. The same numerical bound can
be reused for any other word with the same $(i,E,l,h)$ because
the argument is uniform in the unspecified affine constant.
Each such word is counted with its proper multiplicity.

The largest ratio of this refined bound to $b$ is
$33317624215/34382011328<0.97$. In all 162 cases, writing $V$ for the bound used, the
certificate checks $(j+1)b<2000(b-V)$. Since
$s-(j+1)H_{7/2}\le V$ and $s\ge b$, this proves
$H_{7/2}>s/2000$ in the small-period range.

## 4. Windows with a few exceptional positions

This step deals with $k>1024$, where $k$ is least with
$3^k\ge2m$. A marked set of positions must include all
states above $Rm$. It may also include positions matching
specified forbidden patterns. On each contiguous string
of unmarked states require that its internal exponents belong
to the tested language. We use 24 languages.

* At $R=7/2$ count all words that fit in the width of §2.
* At $R=4$ use the width $2+2^{-20}$ and the three single-pattern
  avoidance tests as in the [band proof](Cycle-product-band.md)
  for that ratio, or one of the twenty simultaneous exclusions
  of the [transfer proof](Cycle-product-transfer.md).

Write $A_i$ for the word count of the selected language.
The checker verifies $A_i^4\le 2^{16+3i}$ up through 511
and $A_{512}^4\le2^{3\cdot512}$. Splitting into consecutive
pieces gives $A_i\le2^{4+3i/4}$ at all lengths.

Count windows with both endpoints unmarked and at most
$k/1024$ marked interior positions. For a run of $h\ge1$
marks between unmarked states, the $h+1$ exponents spanning
this run have total at most $5h$. Indeed the total is at most
$$
 (h+1)\alpha+\log_2 R+(h+1)/(2m)<5h+1,\qquad
 \alpha=\log_2 3 ,
$$
using $R\le4$, $h+1\le21000$ and $m\ge2^{71}$.
There are at most $2^{5h}$ such lists of positive exponents
by encoding their partial sums as subsets of $[1,5h]$.

With $t$ marks the unmarked states form at most $t+1$ runs.
For each placement of the marks, multiplying their word
bounds and the intervening list bounds gives at most
$2^{4+3k/4+9t}$ words. Endpoint uniqueness still holds
because both endpoints are low. Hence the window count
is at most
$$
 2^{4+3k/4}\sum_{t\le k/1024}\binom kt 2^{9t}
 \ \le\ 2^{4+(789/1024)k}<s/4 .
$$
For the middle inequality insert $2^{19(k/1024-t)}\ge1$
and use $(1+1/1024)^{1024}<4$. For the last inequality use
$s^2>3^{k-1}/8230$ and check $k=1025$, since
$2^{1578/1024}<3$.

If there are $H$ marked positions, at most $2H$ windows
have a marked endpoint. At most $1024H$ others contain
more than $k/1024$ internal marks by counting incidences.
Thus $H>(3/4)s/1026>s/2000$. Marking only the high
positions at $R=7/2$ completes part 1.

## 5. A small number of outliers and the product relation

Take $R=4$ and assume $H_4\le s/6000$.
For each of the classes $27,11,19\bmod32$, mark all outliers
and all low starts in that class. An unmarked run avoids the
corresponding exponent pattern. Each class must have at least
$s/10^6$ low starts, by the following three cases.

* For $s\le2^{130}$ use the small-period count of the band
  proof. Its chosen length $j$ is at most 171 because the
  certificate checks $m_0<2^{272}<3^{172}$ for the relevant
  intervals. At most $0.97s$ windows can be entirely unmarked.
  But $172(1/6000+10^{-6})<0.03$.
* For larger $s$ with $k\le1024$ the corresponding count is
  at most $s/2$, and $1025(1/6000+10^{-6})<1/2$.
* For larger $s$ with $k>1024$ apply §4, using
  $1/6000+10^{-6}<1/2000$.

The [transfer proof](Cycle-product-transfer.md) now applies
to the codes occurring at least $s/10^7$ times at low states
in each class. If the product cannot be matched modulo 192,
one of twenty simultaneous exclusions applies. Mark the
outliers and the low states bearing the excluded codes,
fewer than $(1/6000+12/10^7)s$ marks in total.
For $k\le1024$, the transfer count bounds entirely unmarked
windows by $s/2$, contrary to $1025(1/6000+12/10^7)<1/2$.
For $k>1024$ apply §4 again, since $1/6000+12/10^7<1/2000$.
This argument reads a code, including
its preceding digit, only when the entire associated word is
inside the window. It does not require every digit on the
cycle to be at most three. The code abundance allows distinct
choices even when a code is used repeatedly.

All three factors are $11\bmod16$, while $z=19\bmod32$.
Their first two odd-step digits are $(1,2)$ and $(1,3)$
respectively. Since $F(x)\equiv(-1)^{e(x)}\pmod3$, the
three advanced factors are each $+1\bmod3$, and the advanced
target is $-1\bmod3$. The original agreement modulo three
has reversed. For the shortened step,
$T^4(z)=(9z+5)/16$ and the same formula holds for the product.
All three factors have positive margin through four steps.
Thus the mismatch and the first drop occur on the stated
classes. The constraint $z\ge(16m-5)/9$ explains why the
drop can coexist with the cycle minimum.

Run the four checks together from the repository root with
Python 3.9 or later and assertions enabled.

```bash
python3 experiments/cycle_product_band.py
python3 experiments/cycle_product_transfer.py
python3 experiments/cycle_height_exclusion.py
python3 experiments/cycle_visit_count.py
```
