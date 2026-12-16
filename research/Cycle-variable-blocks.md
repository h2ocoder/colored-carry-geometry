# A boundary range for blocks with different odd counts

[Fixed threshold argument](Cycle-block-rigidity.md) ·
[Exact checks](../experiments/cycle_variable_blocks.py)

**Theorem.** Partition one least period of a positive integer Collatz
cycle into nonempty blocks of consecutive odd steps. Each block may
have its own number $h$ of odd inputs and total $f$ of halvings.
Suppose
$$
                 1\le h\le L,\qquad 2^f>3^h
$$
on each block. Put $E_h=\lceil h\log_2 3\rceil$, $U_h=2^{E_h}$,
$E=E_L$ and $U=U_L$. Then the odd boundary values satisfy
$$
                 \boxed{\ \max b_j-\min b_j<U/2.\ }
$$
The same bound holds for the rise from any earlier boundary to
any later one on an open path with distinct block starts.

Here the required number of halvings depends on the block's own
odd count. Short blocks can have far fewer than $E$ halvings.
Distinct boundaries on the cycle cannot agree on their first $E-1$
shortened parity decisions, even across block boundaries. Indeed,
subtracting the two affine equations for those decisions would
make their difference divisible by $2^{E-1}$. This excludes repeats
of blocks with $f\ge E-1$. The range alone need not exclude repeats
of shorter words.

## 1. Reducing to one exceptional pair of counts

For an open path consider a largest positive rise $W$ between
boundaries in time order. If none exists the conclusion holds.
Every intermediate boundary lies between those two values,
or a larger rise would be possible. For a cycle take the arc from
a least boundary to a greatest one, with $W$ their difference.
The block starts on either arc are distinct.

Let $t_i$ count the halvings before odd input $i$ in a block $v$,
numbered from zero. From $2^{e_i}x_{i+1}=3x_i+1$,
$$
 b'=(1-\delta)b+C_v/2^f,\qquad
 \delta=1-3^h/2^f,\qquad
 C_v=\sum_{i=0}^{h-1}3^{h-1-i}2^{t_i}.
$$
Write $A_h=(3/2)^{h-1}$. Since $t_0=0$ and $t_i\le f-h+i$,
$$
             C_v/2^f\le 3^{h-1}/2^f + A_h-1 < A_h.            \tag{1}
$$

Assume $L\ge100$ for now. Set
$$
        \eta=\frac1{4\cdot3^{L/2}},\qquad
        T=A_L/\eta=\frac83(3\sqrt3/2)^L<U/8 .
$$
The last inequality follows from $(4/3)^{50}>64/3$ and $U>3^L$.
If $\delta\ge\eta$, (1) shows that $(b-T)_+=\max(b-T,0)$
cannot increase. There is **at most one** pair $(h,f)$ with
$\delta<\eta$. Indeed $f>E_h$ gives $\delta>1/2$, and for
$f=E_h$ the gap is at least $1/U_h>1/(2\cdot3^h)$, sufficient
when $h\le L/2$. For $L/2<h<k\le L$ the two remaining gaps differ by
$$
 \frac{3^h}{U_k}\left|2^{E_k-E_h}-3^{k-h}\right|
 \ge \frac{3^h}{U_k}>\frac1{2\cdot3^{L/2}},
$$
since the integer inside the absolute value is nonzero.

## 2. Counting the possible rises

If there is no exceptional pair then $W\le T$. Otherwise denote
it by $(h,E_h)$. Let $S_h$ sum $C_v$ once over all words with these
counts. The coefficient estimate in
[§2 of the fixed threshold argument](Cycle-block-rigidity.md) gives
$$
          U_h/2-S_h/U_h>\tfrac23\binom{E_h-1}{h-1}.             \tag{2}
$$
Each such word occurs at most $1+W/(2U_h)$ times on the arc.
Subtracting the two block equations for a repeated word shows
that $2U_h$ divides the difference of its starts, since the
endpoints are odd. Its contribution per occurrence to the rise
of $(b-T)_+$ is at most $C_v/U_h$. Hence
$$
 W\le T+\left(1+\frac{W}{2U_h}\right)\frac{S_h}{U_h}
   < T+U_h/2+W/4.                                               \tag{3}
$$
If $h<L$, then $U_h\le U/2$ and $T<U/8$ give $W<U/2$.
If $h=L$, (3) first gives $W<2U$, so every exceptional word
occurs at most once. Now $W\le T+S_L/U$. It suffices by (2)
to prove $\tfrac23\binom{E-1}{L-1}>T$.

Put $r=E/L$ and $F(r)=r^r/(r-1)^{r-1}$. The largest mass of a
binomial distribution with $E$ trials and success probability
$L/E$ is at $L$ by the ratio of successive masses. It is at least
$1/(E+1)$. Therefore
$$
 \tfrac23\binom{E-1}{L-1}
 =\frac{2L}{3E}\binom EL
 \ge\frac{F(r)^L}{3(E+1)}.
$$
Here $19/12<r\le2$ since $2^{19}<3^{12}$ and $3<4$.
The function $F$ increases, since $(\log F)'=\log(r/(r-1))$.
The two numerical comparisons needed are
$$
 F(19/12)>(27/25)(3\sqrt3/2),\qquad
 (27/25)^L>8(2L+1).
$$
Raise the first to the twelfth power. The second holds at 100
and its left side grows by a larger factor at every subsequent
step. Together they give the required strict inequality.

## 3. The finite range

For $1\le h<100$ the largest possible fixed point of a block
with $h$ odd inputs and $f\ge E_h$ is at most
$$
 \frac{3^{h-1}+U_h(A_h-1)}{U_h-3^h}<U_h/2 .
$$
Indeed in (1) increasing $f$ decreases the upper bound on the
offset and increases the slope gap. The strict inequality is
checked by integer arithmetic for the 99 indicated values.
Thus for $L<100$ every block moves toward a fixed point below
$U/2$ without overshooting. No positive rise reaches $U/2$.
This completes the proof.

Run the following from the project root to check the finite
inequalities, the constants used above, and (2) by direct word
enumeration through $h=10$.

~~~bash
python3 experiments/cycle_variable_blocks.py
~~~
