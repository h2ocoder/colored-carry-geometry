# A drift bound independent of branching

16 December 2026 · [Exact certificate](../experiments/drop_branch_budget.py)

Use a least nontrivial positive **integer** cycle of minimum $m>4096$
(the [small check](Drop-spine-crt.md) suffices). Write
$\delta=N-s\log_2 3$. Assume no shared first-drop landing receives
two even distances from odd starts. The second row needs nothing more.

| Additional conditions | $t$ | $C$ | $\log_2(2t)$ exceeds |
|---|---:|---:|---:|
| No two incoming distances divisible by three either, all exponents at most four | .741 | 958 | .567 |
| None, including no exponent cap | .562 | 2735 | .168 |

For **every** integer $h\ge1$,
$$
 \sum_{x\text{ odd in cycle},\ x\ge2^h}
 \log_2(1+1/(3x)) < C(2t)^{-h}.                         \tag{1}
$$
One can even sum over distinct qualifying cycles together. In
particular $m\ge2^h$ gives $\delta<C(2t)^{-h}$. The capped saving
exceeds a square root with no bound on degree or depth. It uses
distinct integer states, so does not apply to rational examples.

## Application to the two ends

At fixed counts reject a least positive CRT representative $r$
if $\delta\ge C(2t)^{-\lfloor\log_2 r\rfloor}$ for $r\ge2$.
Equivalently the first $h$ for which $C(2t)^{-h}\le\delta$
gives $m<2^h$. In the notation of the
[middle equation](Drop-middle-interval.md), try only $m=r+Mj<2^h$.
For a complex middle starting at $u=am+c$, all its odd inputs
are at least $u$. With $G$ the product of its correction factors,
$$
 5z/9< a(1-z)m-af-zc=zB\le u\ln G
 < u(\ln2) C(2t)^{-\lfloor\log_2 u\rfloor}.               \tag{2}
$$
This replaces the unknown weighted node count even for unbounded
branching. Use the smaller bound if more structure is known.
For a common interval over all candidates, the last expression
is at most $2t C(\ln2)(a2^h+c)^{1-\log_2(2t)}$.
Compare its width with the spacing $3^E(1-z)$. This does not
exclude a last point.

The [complex-start bound](Drop-branch-weight.md) is sharper for
a whole capped middle. The fragment argument here also controls
arbitrary subsets of odd states, including the uncapped case.

**Finite improvement using the complex starts.** In the three
[pruned cases](Drop-pruned-lifts.md), in the same order, the
arbitrary-interior bounds can be raised from $2^{66},2^{99},2^{225}$
to **$2^{67},2^{105},2^{227}$** respectively. Indeed let
$(k,J,\rho)$ be $(120,9,9/4),(178,12,9/4),(380,24,81/32)$
in those cases. Use their minimum caps and exterior estimate,
but integrate actual starts for the interior as in the
[weight note](Drop-branch-weight.md). With $U=2^k\rho^J$
the inner start exceeds $U$. Thus
$$
 \delta\ln2 < 3/2^k + 69 U^{-0.567}.
$$
The first term covers exposed levels since $K<3$. The second
uses the node bound $K_0/w$ and
$25 K_0/0.567<69$. Round $U^{0.567}$ down to a power of two.
The checker verifies determinant-one neighbors of $g=\log_2(9/8)$
with upper error exceeding this rounded drift bound after division
by $\ln2$, exactly as in the pruned proof. This uses its enumeration
as input and imposes no restriction on the order below level $J$.

## Counting fragments

Use the [ordered tree](Drop-overlap-avoidance.md), with tokens
$O=11$, $A=110$, $S=1$, $H_e=10^{e-1}$. Call $A$ or a complete
complex block a block. A complex block is $O$, a list of blocks
and single $S$ children, then $H_e$. Weight a string by $t$ to
its bit length. Sum weights over a language, allowing overcounts.
Write $b$ for an upper bound on total block weight.

**Capped row.** Here $e=4$ and the unique $S$ is last or
penultimate. There must be at least four other children. Each
block has log gain at most $g+1/m$ by the opening inequality.
With three or fewer, including corrections from the four owned
odd steps, the total log gain is at most
$5g-1+5/m<0$, impossible. Thus $b=.4201$ works by induction on
height, since
$$
 t^3+2t^7 b^4/(1-b)<b.
$$

Consider any fragment of whole tokens in the repeated period.
Match $O,H$ as opening and closing parentheses. Unmatched closes
come before unmatched opens. Between these, matched pieces reduce
to blocks and $S$ at a single sibling level. A run crossing a root
boundary with no unmatched parentheses consists of complete roots.
An arbitrary contiguous sibling segment has weight at most
$C_0=(1+t(1+b))/(1-b)$, since it has at most one block after $S$.
This covers the empty segment too.

* Up to and including the first unmatched close costs at most
  $C_0t^4$. For each further close the preceding run follows a
  complex child. It is empty if that child followed $S$, otherwise
  it contains $S$ with at most one block after it. Thus each
  further piece costs at most $D=t^4(1+t(1+b)/(1-b))<1$.
* The central segment costs at most $C_0$.
* From one unmatched open to just before the next the cost is at
  most $P=t^2(1+tb^3)/(1-b)<1$. Indeed if $S$ precedes the next
  complex child, that child is last and at least three blocks
  precede $S$. The last unmatched open and its remaining run
  cost at most $t^2 C_0$.

These decompositions include fragments with just one kind of
unmatched parenthesis. To count odd-start bit fragments, allow
an initial proper token suffix ($1$ or $10$ or empty), and a final
proper prefix (empty, $1,11,10,100$). Their combined weight is
$J=(1+t+t^2)(1+t+2t^2+t^3)$. Fragments internal to one token
are also covered.

For any language of nonempty pieces of total weight at most one,
arbitrary concatenations have weight at **each fixed length** at
most one, by induction splitting off the first piece. Use this
for the repeated $P$ pieces, keeping total weights for the other
factors. The number of length-$k$ odd-start fragments times $t^k$
is bounded by
$$
 F=J(1+C_0t^4/(1-D))C_0(1+t^2 C_0)<624.
$$

**Uncapped row.** With $k$ single children and $j$ block children,
the closing exponent satisfies
$$
 (31+7k)/12\le e\le 2.760+.586k+.171j.
$$
Indeed the log gain from $O,H_e$ before correction is
$3\log_2 3-2-e$. Compare total gain with $g$ plus the opening
correction and cancel that correction. This gives
$e>\log_2 3+k(\log_2 3-1)$, since block children increase.
For the other direction use nonnegative total gain, corrections
below $1/(2m)$ per owned odd step and the previous block gain bound.

Take $b=.198$. For $k+j<40$ the checker sums
$\binom{k+j}k t^{2+e+k}b^j$ over the indicated integer exponents.
For the rest use $t^5(t+b)^{40}/((1-t)(1-t-b))$.
Together with $t^3$ this is below $b$, again proving the bound
by induction.

Each unmatched close including its preceding run now costs at most
$$
 D=\frac{\sum_{k=0}^{11} a^k t^{\lceil(31+7k)/12\rceil}}
 {(1-b)(1-t)(1-a^{12}t^7)}<1,\qquad a=t/(1-b).
$$
This uses only visible singles for the lower bound on $e$ and
sums arbitrary block runs between them. After the last unmatched
close, replace each unmatched $O$ by two $S$ bits. The remaining
string is a sequence of blocks and singles, of weight at most
$1/(1-t-b)$. The final partial token may now have any length,
so replace $t^3$ in the second factor of $J$ by $t^3/(1-t)$.
We get $F=J/((1-D)(1-t-b))<604$.

Finally distinct integers in $[2^k,2^{k+1})$ have distinct
length-$k$ parity words, since the word fixes a residue modulo
$2^k$. Least cycles do not repeat states and different cycles
are disjoint. Each odd input here contributes less than
$2^{-k}/2$ to the drift. Summing the geometric series proves
(1) with $F/(2(1-1/(2t)))$, rounded up using the unrounded $F$.
