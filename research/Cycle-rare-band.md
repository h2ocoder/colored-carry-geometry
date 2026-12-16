# Frequent visits above four times the minimum at long periods

[Exact checker](../experiments/cycle_rare_band.py) ·
[Phase blocks](Cycle-four-band.md) ·
[Stronger pair count](Cycle-reverse-norm.md)

Use $m$ for the minimum of a positive integer Collatz cycle,
$s$ for its least odd period and $H_4$ for the number of odd
states above $4m$.

**Computer-assisted theorem.** Assume $m\ge2^{71}$ and
either $s\le2^{16384}$ or $m\le2^{32781}$. Then
$$
 s\ge2^{105}\quad\Longrightarrow\quad H_4>s/1000.
$$

Assume $H_4\le s/1000$. The [previous bound](Cycle-four-band.md),
last row, already forces $s<2^{400}$. The continued-fraction
bound $2m<8230s^2$ therefore gives $m\le2^{813}$.

## Counting windows without high visits

Keep the blocks and notation of §§1–5 of the previous bound.
Each nominal odd visit belongs to exactly one block, even if
its actual time falls outside it. Mark every block containing
a nominal visit above $4m$. There are at most $H_4$ marks.
Use $b,a,b$ blocks in $r,v,w$ with $n=a+b$, $l=n+b$.
Discard each reference position whose $l$ blocks or the one
immediately following them contain a mark.

The remaining reference positions number at least
$$
 N-s-(l+1)H_4 > zs,\qquad z=0.5849-(l+1)/1000 .
$$
Here $N$ counts halvings and $N-s>s\log_2(3/2)$. Each
undiscarded position has a usable boundary at every cut,
including the end. Thus the actual odd counts in each block
agree with the nominal counts. In particular an earlier or
later high visit cannot enter the window. Indeed at either
end the boundary lies strictly after its previous odd input
and at or before its first nominal odd input.

## Combining the two counts

For a current bound $m\le C$, use the phase partition of the
previous bound with $H=\lceil4C/2^{L(n)}\rceil$. There are
at most $H+l$ cells. The same separation witnesses in its
§5 give the distinctness of the pasts $r$ in each common
future $w$ and both multiplicities in the backward count
are one. The [reverse norm inequality](Cycle-reverse-norm.md),
equation (3), therefore bounds the number of surviving
visits in any cell by $U$ where
$$
 U^3\ge W_n^2(8/3)^{b-B_b}(27/7)^{B_b},
 \qquad B_b=\lfloor b/\log_2(3/2)\rfloor+1-b .
$$
Indeed $W_n$ bounds the combined number of middle and future
words. There are at most $B_b$ length-three past blocks,
and $27/7>8/3$. Consequently
$$
 s\le\left\lfloor (H+l)U/z\right\rfloor
$$
whenever $z>0$ and the separation and phase conditions hold.

The checker verifies all these conditions and applies the
determinant-one update of §6 of the previous bound to obtain
a smaller $C$ from each new period bound. The first choice is
$(n,b,H)=(298,152,256)$. At iteration 42 the choice
$(75,40,340)$ gives
$$
 s\le40442403527327083367954063664555<2^{105}.
$$

To reproduce the arithmetic, run both commands from the
repository root with assertions enabled. The first checks
the earlier period bound and the logarithmic enclosures
used by the second.

~~~bash
python3 experiments/cycle_four_band.py
python3 experiments/cycle_rare_band.py
~~~
