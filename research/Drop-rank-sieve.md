# Prime positions during repeated first drops

16 December 2026 · [Exact checker](../experiments/drop_rank_sieve.py)
· [Family table and numbering](Drop-prime-indices.md)

Use ordinary first-drop length 19 and number the starts of that length
in increasing order from one. Each time the *same word* repeats on the
next drop, we can ask whether the next start, its position in this
ordered list, or both are prime.

* No 23 successive copies can all have prime positions. For 22
  copies, no finite sieve by fixed primes excludes all positions in
  any of the eight eligible slots.
* Requiring prime starts as well changes the local bound, quite
  differently across the slots. In slot 23 the bound falls to five.
* Three consecutive copies in slot 11 actually have all six numbers
  prime. Existence at the larger local bounds is not asserted.

Here a prime position refers to an index in the dropping set. It
does not require the start to have prime index in the list of primes.

## Rank recurrence and a sharp local bound

Use the [30 slots](Drop-prime-indices.md#4-prime-positions-in-the-ordered-dropping-set),
with $U=4096$, $V=2187$, $R=30$ and $D=U-V=23\cdot83$.
In slot $i$ the parameter $t\ge0$ gives start $x=a_i+Ut$,
position $j=i+Rt$, and gap $g=b_i+Dt$. On successive copies
indexed by $h=0,\ldots,r-1$, subtraction of the gap gives
$$
 t_{h+1}=t_h-g_h/U,\qquad
 Uj_{h+1}=Vj_h+F_i,\qquad F_i=D i-R b_i .
$$
By the [repetition criterion](Drop-prime-indices.md#prime-positions-predict-repetitions)
at least $r$ copies occur precisely when
$$
 t_0\equiv-b_iD^{-1}\pmod{U^{r-1}} .
$$
Indeed at each repeat $g_{h+1}=Vg_h/U$ and $V$ is odd. Writing
$t_0=t_*+U^{r-1}n$ with the least nonnegative residue $t_*$,
the parameter $t_h$ is affine in $n\ge0$ with coefficient
$U^{r-1-h}V^h$. Thus all starts and positions are affine forms.
The last gap is at least $V^{r-1}$.

For $r\ge2$ the initial gap is at least $U$, so $j_0>R$.
Primality requires $(i,R)=1$, giving just the slots below.
All their $b_i$ are units modulo $D$. At $p=23$ or $83$,
$$
             j_h\equiv j_0-h R b_i/U\pmod p.
$$
Thus any $p$ consecutive ranks meet zero modulo $p$. At $r\ge3$
the lower bound on the last gap implies even the last start and
position exceed 83, so divisibility is a genuine obstruction.

Call a list of forms locally admissible if for each prime there is
a parameter at which every form avoids zero modulo that prime.
This is equivalent by CRT to simultaneous avoidance of any finite
set of primes. For positions alone this holds through $r=22$.
At $2,3,5$ every position is a unit, and at $23,83$ fewer than
$p$ residues are excluded. At any other prime, $j_0$ ranges over
the field. If $F_i\not\equiv0$, use the nonzero fixed point
$F_i/D$ of the rank recurrence. Otherwise any nonzero initial
position works.

## Controlling also for prime starts

| Slot $i$ | 1 | 7 | 11 | 13 | 17 | 19 | 23 | 29 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Maximum locally admissible copies with both lists | 11 | 20 | 19 | 14 | 22 | 11 | 5 | 12 |

This is an exhaustive finite proof. For each proposed maximum
and its successor the checker evaluates the $2r$ affine forms
on all residues for every prime up to 46. Larger primes cannot
obstruct these lengths because each slope has prime factors only
$2,3,5$, so at most $2r\le46$ residues are excluded. Admissibility
is inherited by prefixes. The bounds therefore exclude actual
longer runs but make no prime-tuple conjecture about shorter ones.

For example, at 23 the forbidden values of $x_0/b_i$ for the two
lists are $0,\ldots,r-1$ and their translate by
$(R a_i-U i)/(R b_i)$, since $x_h=x_0-h b_i$ modulo 23.
For slot 17 these coincide and the bound stays at 22.
In slot 23 there is an earlier obstruction at **seven**.
Here $a_i=2975$, $b_i=1386$, $C=2219$ and $F_i=2327$.
Since $7\mid C$, the starts follow $x_h=(V/U)^h x_0$ modulo 7.
The ratio has order six. For nonzero $x_0$ one of the first
six starts must hit the nonzero residue $a_i-U i/R$ of a
zero position, and for zero $x_0$ the start itself fails.

## A prime-rank control and an actual triple

Among initial **prime positions** in one eligible slot with at least
$r$ copies, consider the fraction for which all $r$ positions avoid
23 and 83. For any fixed $r\le22$ this fraction tends to
$$
                       \frac{23-r}{22}\frac{83-r}{82}.
$$
Indeed the initial position is restricted to one unit class
modulo $R U^{r-1}$. By the
[prime number theorem in fixed progressions](https://personal.science.psu.edu/rcv4/Bombieri.pdf)
it is uniform in the limit on the units modulo $23\cdot83$.
Each rank progression excludes $r$ residues including zero.
The same answer results from sampling all initial positions in
that progression coprime to $23\cdot83$. No assumption about
independence or distribution of iterated prime indices is used.

An exact example in slot 11 has word $111101101000$ throughout.

| Start | Position |
|---:|---:|
| 98481572530738799 | 721300580059121 |
| 52582812286309999 | 385128019675121 |
| 28075832634316399 | 205633539802121 |

The third drop lands at 14990685051574699. Run
`python3 experiments/drop_rank_sieve.py` to verify the drops,
positions and table. The primality proof builds up from trial
division, factoring each further $n-1$ over earlier certified
primes and checking an element of order $n-1$ modulo $n$.
This forces the full set of nonzero residues to be units.

These results require repeated copies of one family. Changing
words changes the translation modulo each stride prime and the
constant-step argument need no longer apply.
