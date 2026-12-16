# Comparing a cycle with a shift of itself

[Exact checks](../experiments/cycle_self_overlap.py) ·
[Period estimates](Cycle-product-band.md) ·
[Other comparisons of two visits](Cycle-expanded-difference.md)

On a positive integer Collatz cycle of least odd period $s>1$ write
$$
 2^{e_i}x_{i+1}=3x_i+1,\quad x_0=m=\min_i x_i,\quad
 M=\max_i x_i,\quad N=\sum_i e_i.
$$
The shortened map halves at every step, applying $3x+1$ first for
odd inputs. Its least period is $N$. The smallest of all shortened
states is also $m$, since even states descend to odd ones.
Use base-two logs, $\alpha=\log 3$, $\beta=\alpha-1$, $c=\log(m+1)$.

**Self-overlap bounds.** At arbitrary height the following hold.

* For two distinct odd starts sharing $L$ exponents of sum $E$,
  $$ E+\beta L<\beta(s-1)+c-1. $$
  In particular $L<0.370s+(c-1)/\alpha$.
* A square of an exponent word of length $q$ beginning at the minimum
  requires $(1-\beta)q<c-1$. A square ending at the minimum requires
  $2(2\alpha-1)q<\beta s+2(c-1)$.
* If $s\ge1000$ and $c\le s/200$, every nonidentity cyclic shift
  changes at least **four** places of the exponent word, and every
  nonidentity cyclic shift of the shortened parity word changes at
  least **six** places of that word. These are separate comparisons,
  with shifts taken modulo $s$ and $N$ respectively.

The last hypotheses follow for $m\ge2^{71}$ and $s\le2^{16384}$
from the [continued fraction estimate](Cycle-product-band.md),
as detailed below. No upper bound on $M/m$ is imposed. The bounds
restrict repetition within one cycle. They leave open cycles whose
words differ sufficiently from all their shifts.

## 1. A common word forces a large difference all along it

Compare two different odd starts $y_0>x_0'$ on the cycle. Assume
the exponents match for $L$ consecutive odd steps, with partial
sums $E_i$ and total $E=E_L$. Subtraction gives
$$
             y_i-x_i'=3^i 2^{-E_i}(y_0-x_0').
$$
The final difference is a positive even integer, so
$y_0-x_0'=2^{E+1}k$ with $k$ a positive integer. Hence
$$
             y_i\ge m+2^{1+E-E_i}3^i,\qquad 0\le i\le L.       \tag{1}
$$
The larger track cannot meet the minimum at any of these positions.
Let $a$ be the forward distance in odd steps from $m$ to $y_0$,
with $1\le a<s$. Then $a+L\le s-1$. Each odd step satisfies
$x_{\rm next}+1\le(3/2)(x+1)$, whence
$$
             2^{E+1}\le (m+1)((3/2)^a-1).                     \tag{2}
$$
This gives the first bound since $E\ge L$ and
$\beta/\alpha<0.370$. Also $2\cdot3^L\le M-m$ by (1).
For a fixed nonidentity shift of the odd word, if $d$ digits differ,
the at most $d$ runs of matches therefore give
$$
             d\ge \frac{s}{1+\log_3((M-m)/2)}.
$$
A complete match is already impossible by (1).

For the shortened parity word the corresponding calculation starts
with any two distinct shortened states. If $\ell$ binary decisions
match, with $O_i$ odd decisions in the first $i$, then
$$
              y_i-x_i'=k\,2^{\ell-i}3^{O_i},\qquad k\ge1 .
$$
Here integrality of the final difference suffices. If $a$ now counts
the odd decisions from $m$ to the larger start within one period,
$$
                      \ell<c+\beta a.                         \tag{3}
$$
Indeed even steps decrease $x+1$ and odd steps multiply it by $3/2$.
The larger track still avoids $m$, so $a+O_\ell\le s$. In particular
a complete match in this word is impossible as well.

There is also a bound on copying from *any* earlier position. Parse
the exponent word from the minimum into single digits and phrases
copied from an earlier start, allowing overlap with the source.
A copy starting at odd index $i$ has length less than $c-1+\beta i$
by (2), since both starts have index at most $i$. A single digit
has length at most the same bound since $m\ge3$. Starting at zero,
each phrase therefore advances the parsed length $i$ to at most
$\alpha i+c-1$. A complete parse requires at least
$$
                     \log_\alpha(1+\beta s/(c-1))
$$
phrases, even if the source shift is chosen anew at every copy.

## 2. Powers at the minimum

Take $r\ge2$ consecutive copies of a word of $q$ exponents and sum
$B$ per copy, with $rq\le s$. Compare the starts of the first and
second copies. Their common word has $L=(r-1)q$ and $E=(r-1)B$.
If the first starts at $m$, the second is larger and $a=q$ in (2).
Consequently
$$
                    (r-1-\beta)q<c-1 .
$$

If the last copy ends at $m$, call its starting value $z$. The
difference between $z$ and $m$ is the absolute final difference
between the two tracks. It is nonzero by distinctness, and hence
$z-m\ge2\cdot3^{(r-1)q}$. The positive additive term in the last
copy gives
$$
                 2^B m>3^q z>2\cdot3^{rq}.
$$
The first track is larger throughout and starts $s-rq$ steps after
$m$. Combining $B>1+r\alpha q-\log m$ with (2) now gives
$$
                r(r\alpha-1)q<\beta s+r(c-1).
$$
These arguments include the case of a putative exact power around
the full cycle, already excluded by distinctness and the fixed sign.

## 3. Many matches cannot all start late

Fix a nonidentity shift of the odd exponent word. In each maximal
run of matches, one of the two tracks is larger throughout. Group
runs according to which track is larger. Within one group, the
larger copies of all runs are disjoint as intervals of decisions
because they all use the same translation. They do not cross $m$.
Let their lengths, in order starting after $m$, be $L_1,\ldots,L_k$.
By (2),
$$
 L_j< c-1+\beta\left(s-1-\sum_{i=j}^k L_i\right).
$$
Moving the term $\beta L_j$ to the left and iterating backwards
gives
$$
        \sum_{i=1}^k L_i\le (1-\alpha^{-k})
                      \left(s-1+\frac{c-1}{\beta}\right).
$$
If at most three places differ, there are at most three runs.
The sum of the two factors $1-\alpha^{-k}$ is largest at a
split of one and two, by decreasing successive increments.
We would need
$$
         s-3\le(2-\alpha^{-1}-\alpha^{-2})(s+c/\beta).
$$
This fails for $s\ge1000$, $c\le s/200$ by $0.58<\beta<0.59$.

## 4. A stronger count for binary decisions

Suppose a nonidentity shift of the shortened parity word changes
at most four places. Half the changes remove an odd decision and
half add one, so at least $s-2$ odd positions are matched. Again
split the at most four matching runs by their larger track and
order each group from the minimum. Write $\ell_j,O_j$ for the
length and odd count within a group. By (3),
$$
                \ell_j<c+\beta\left(s-\sum_{i=j}^k O_i\right).
$$
In both groups together let $T$ be the total odd count of the runs
and $F$ the odd count of their first runs, omitting empty groups.
Then $T\ge s-2$ and $F\le2c+\beta(2s-T)$ since $O_j\le\ell_j$.
In the sum of all the suffix counts every odd position contributes
at least twice except those in the first runs. Therefore
$$
\begin{aligned}
 N-4
 &\le 4c+4\beta s-\beta(2T-F)\\
 &\le (2\beta+\beta^2)s+(4+2\beta)c+4\beta+2\beta^2.
\end{aligned}
$$
But $N>\alpha s$ by multiplying the cycle equations, and the right
side is below $\alpha s-4$ under the stated hypotheses. The number
of changes is even, so at least six are necessary.

## 5. Numerical scope and checks

For $s\le2^{16384}$ the continued fraction certificate gives
$m<4115s^2$. If $m\ge2^{71}$ then $s>2^{29}$. For
$2^j\le s<2^{j+1}$, $j\ge29$, we have $c<15+2j<2^j/200$.
Thus the two mismatch conclusions apply throughout that range.
The exact checker verifies these arithmetic inequalities and
tests the difference identities on ordinary integer trajectories
without assuming any nontrivial cycle exists.

~~~bash
python3 experiments/cycle_self_overlap.py
~~~
