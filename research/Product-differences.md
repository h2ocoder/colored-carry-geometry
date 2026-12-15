# Two arbitrary translates can stay up together, three need not

[Prime classes](Prime-classes.md) · [Paired steering and counting proof](Paired-powers.md)

Use $T(x)=x/2$ at even inputs, $T(x)=(3x+1)/2$ at odd ones.
Write $\tau(x)$ for the first time $j\ge1$ with $T^j(x)<x$,
or infinity. Let $S_j$ count odd inputs in the first $j$ steps.
The **margin** is $S_j\log_2 3-j$. If all margins through step
$L$ are positive then $\tau(x)>L$, because
$2^j T^j(x)=3^{S_j}x+C_j$ with $C_j\ge0$.

For a product $3^a5^b>1$ with nonnegative exponents, even $a$
gives an immediate simplification. The product is 1 modulo 4
and drops at step two. In particular $45=3^2\cdot5$ drops to 34
at step two. From here on we look at **odd** $a$.

## 1. Full difference set on the allowed grid

Take any even horizontal shift $h$ and any vertical shift $k$,
of either sign. For every $L\ge2$ one can find two products

$$
3^a5^b,\qquad 3^{a+h}5^{b+k}
$$

with all four exponents positive and **both** first drops later
than $L$. The same is true for every prescribed odd $a$ with
$a,a+h>0$, by varying $b$ alone. This includes zero shifts.

Here is a stronger uniform statement. Let $U,V$ be any positive
integers congruent to 3 modulo 4, and let $G$ be any positive
integer congruent to 5 modulo 8. For every $r\ge0$ there is
a residue class of $m\bmod 2^r$ giving positive margins through
step $r+2$ for both $UG^m$ and $VG^m$. For some absolute $c>0$
there are at least

$$
\boxed{c\,2^{0.64r}}
$$

such classes. This counts distinct exponents in any interval of
$2^r$ consecutive nonnegative integers. For example, choosing
$U=3^a5^{b_0}$ and $V=3^{a+h}5^{b_0+k}$ with $b_0,b_0+k>0$,
then taking $G=5$ and $b=b_0+m$, proves the grid statement.

The geometric meaning is also exact in finite residue grids.
Let $W_L$ be the starts modulo $2^L$ whose margins remain positive
through step $L$. The first $L$ parities are fixed by this residue
since each shared decision removes one factor of two from a
difference. For $L\ge2$,

$$
W_L/W_L=\{u\bmod 2^L:\ u\equiv1\pmod4\}.
$$

All words in $W_L$ start with two ones, giving one inclusion.
For the other choose $U=3$, $V=3u$ and $G=5$. The two surviving
residues have ratio $u$ and distinct $m\bmod2^{L-2}$ give distinct
first residues. Thus **each** such ratio occurs at least
$c\,2^{0.64(L-2)}$ times. In the grid of exponents modulo
$2^{L-2}$ for $L\ge3$, every difference with even first coordinate
occurs among surviving cells, and no difference with odd first
coordinate occurs.

### Proof by controlling a common exponent

For every $r\ge0$,
$v_2(G^{2^r}-1)=r+2$ by successive squaring, starting with
$v_2(G-1)=2$. The low $r$ bits of $m$ therefore determine
$i=r+2$ decisions for both starts. At $r=0$ both initial words
are 11. Their margins after two decisions are
$2\log_2 3-2>1$.

Suppose the current odd counts are $s,t$. Changing a low-bit
representative $m$ to $m+2^r$ changes the two states at time $i$
by respectively

$$
A=3^s UG^m D_r,\qquad B=3^t VG^m D_r,\qquad
D_r=(G^{2^r}-1)/2^{r+2}.
$$

This follows by subtracting the affine iteration formulas along
each shared prefix. Both increments are odd. Thus changing this
bit toggles both next parities, say $b,c$. Write $g=b\oplus c$
for their mismatch bit and $z=[A\not\equiv B\pmod4]$.
Because $U\equiv V\pmod4$ and $D_r$ is common to both,
$z=(s-t)\bmod2$. In particular $z$ starts at zero and after
the choice it becomes $z'=z\oplus g$. This works even at $r=0$,
where $D_r$ need not have stabilized modulo 4.

The parity of $T(x)$ is bit 1 of $x$, numbering from zero.
Adding an odd $A$ changes that bit by
$(x\bmod 2)\oplus [A\equiv3\pmod4]$. Hence the two choices
give opposite values of the following mismatch precisely when
$z'=1$. A still higher exponent bit toggles both following
parities together, preserving their mismatch.

These are exactly the two control rules in the
[paired proof](Paired-powers.md). For clarity, on matches take
11. At a mismatch with $z=0$ force a match next. At the next
mismatch, now with $z=1$, give the one to the side that received
a zero at the preceding mismatch. The two mismatches and one
intervening match give each side two ones in three steps, gaining
$2\log_2 3-3>0$ in margin. The temporary loss on either side is
at most one, which the initial margin covers. Extra matches only
increase both margins. This gives an extension at every length.

The [stronger counting argument](Paired-powers.md#a-stronger-count-from-the-same-choices)
uses just these rules. Its constants are uniform here. The
deterministic strategy gives each side at least $2n/3-2$ ones in
$n$ additional steps, so the 80,000 units of reserve used there
are reached after an absolute number of steps. All later block
lengths and probability bounds there are absolute. Decreasing
$c$ to cover shorter lengths proves the bound for every $r$.

For each $L$ the powers of 5 modulo $2^L$ run exactly through the
units congruent to 1 modulo 4, by the preceding valuation formula
and counting. A base $G\equiv5\pmod8$ is an **odd** power of 5
at this precision for $L\ge3$ and permutes the common exponent
classes. Merely assuming $G\equiv1\pmod4$ would be insufficient.
For instance $G=17$ fixes $3G^m\equiv3\pmod{16}$ and all these
starts drop by step four.

### Both delays can be finite

For any prescribed $L\ge 2$, the common exponent can even be
chosen so both actual first drops are finite and later than $L$.
Write $f(n)=\lfloor n\log_2 3\rfloor+1$. After securing positive
margins through $L$, use the next free bits to insist on even
inputs on the first side through $f(L)$. This is possible because
each new bit toggles its next parity. There were at most $L$ odd
inputs, so the first slope is now below one. Insist on even
inputs on the other side from that point through $f(f(L))$.
Its slope is then also below one, and none of the earlier
decisions have changed.

Choose $m$ sufficiently large in the resulting residue class
that both starts exceed $3^{f(f(L))}$. The affine constant at
time $j$ is at most $3^j-2^j$, by induction, so a slope below
one forces an actual drop at that time. This gives
$L<\tau(UG^m),\tau(VG^m)\le f(f(L))$ for infinitely many
$m$. Here the deadline is fixed first. No upper bound on the
binary length of these exponents is required.

## 2. The first forbidden rectangles

Five decisions already reveal a restriction on **four** corners.
For odd $a$ put $\ell=3a+b\bmod8$. Since $-3\equiv5^3\pmod{32}$,
we have $3^a5^b\equiv-5^\ell\pmod{32}$. By the
[five-step test](Prime-classes.md),

$$
\tau(3^a5^b)>5\quad\Longleftrightarrow\quad
\ell\in\{0,1,2,4\}\pmod8.
$$

In a rectangle with side lengths $h,k$ and $h$ even, the four
labels are $\ell,\ell+3h,\ell+k,\ell+3h+k$. If they are distinct
then **some corner drops by step five**. Indeed their sum is
even, whereas $0+1+2+4$ is odd. Distinctness holds precisely if
$3h,k$ are both nonzero and $3h\not\equiv\pm k\pmod8$.
In particular this applies to every adjacent rectangle in the
eligible grid, with $h=2,k=1$. The starts at its corners are

$$
\begin{pmatrix}x&5x\\9x&45x\end{pmatrix},
\qquad x=3^a5^b .
$$

For $x=3$ the four starts $3,15,27,135$ have first drops at
$4,7,59,7$ respectively. Thus three of the four corners really can
be late through step five.

## 3. A stronger restriction on three corners

In the adjacent rectangle one can already rule out **three**
corners at step five. If $5x$ and $9x$ both stay up through
step five then $x\equiv3\pmod{32}$. Indeed the labels
$\ell+1,\ell+6$ must both lie in $\{0,1,2,4\}\pmod8$, forcing
$\ell=3$. Therefore $x$ drops at step four and $45x$ remains
up through step five. No choice of $x\equiv3\pmod4$ keeps
$x,5x,9x$ up through step five, even though the other three
triangles are possible. The five-step bound is sharp. At $x=15$,
the first drops of $15,75,135$ occur at $7,5,7$ respectively.

Through eight steps there is additional rigidity. If $5x$ and
$9x$ both stay up then $x\equiv227\pmod{256}$. This forces $45x$
to stay up through eight steps too. For example at $x=227$ the
four first drops, in the order $x,5x,9x,45x$, are $4,13,18,10$.
Along one row, steps five through seven still allow simultaneous
survival of $x,5x,125x$ or of $x,25x,625x$. Step eight rules out
each of these triples.

| Starts required to stay up through step 8 | Possible $x\bmod256$ |
|---|---|
| $x,5x,25x$ | 255 |
| $x,5x,125x$ | none |
| $x,25x,625x$ | none |
| $5x,9x$ | 227 |
| $5x,9x,45x$ | 227 |
| $x,5x,45x$ | 251 |
| $x,9x,45x$ | 103, 167, 231 |

Here is the full short calculation. Write
$x\equiv-5^u\pmod{256}$ for $u\bmod64$. The eight-step
surviving labels are exactly

$$
R=\{0,1,2,8,9,16,20,26,28,32,34,40,41,44,48,50,56,57,60\}.
$$

To reproduce the list, take the least positive representative of
$-5^u\bmod256$ for each $0\le u<64$ and iterate through time eight.
At every prefix $j\le8$, the survival test on that representative
agrees with $3^{S_i}>2^i$ for every $1\le i\le j$. A positive
margin guarantees survival for the entire class. If the smallest
representative drops then its affine slope at that step is less
than one, forcing all larger members to drop as well. Now
$9\equiv5^6$ and $45\equiv5^7\pmod{256}$. Intersect the translates
of $R$ by the required offsets. For example, $u+1,u+6\in R$
forces $u=59$, giving $x\equiv227$, $u\notin R$ and $u+7\equiv2\in R$.
The row exclusions at eight are sharp. Take $x=91$ and $x=63$ for the two triples
respectively. Their first drops are $45,8,18$ and $54,8,13$.

Thus even though every two prescribed offsets can be kept up
together for as long as desired, there are three prescribed
offsets for which eight steps are impossible. The successful
common exponent can change with the deadline. These results do
not produce an individual positive integer that stays up forever.
