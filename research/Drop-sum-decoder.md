# What the sum remembers about a first drop

The sum of the inputs to a prescribed path is affine on its parity class, as described in [Affine Orbit Structure](https://whycollatzworks.com/proofs/affine-orbit.html). The **slope** of this sum determines the entire shortened first-drop word, including both its length and the positions of its ones. The total itself can collide even at fixed length and odd count.

## 1. An infinite family of collisions

Write 1 for $(3u+1)/2$ and 0 for $u/2$. When summing, include the initial input and the intermediate $3u+1$ of each 1, and exclude the final destination. These are the ordinary-map sums used in the [Dropping Sets definitions](https://whycollatzworks.com/foundations/definitions.html).

| Start | Shortened word | Full length | Odd count | Destination | Sum | Change at start + 128 |
|---:|---|---:|---:|---:|---:|---:|
| 8327 | 1110100 | 11 | 4 | 5270 | 274162 | 4214 |
| 10043 | 1101100 | 11 | 4 | 6356 | 274162 | 3494 |

All proper nonempty prefixes of both words have multiplier greater than one. Their full multipliers are $81/128<1$. Thus increasing the starts by any nonnegative multiple of 128 preserves each first-drop word. Since $\gcd(4214,3494)=2$, the starts
$$
8327+223616t,\qquad10043+269696t,\qquad t=0,1,2,\ldots
$$
have the same ordinary sum $274162+7361858t$. In contrast, the slopes $2107/64$ and $1747/64$ distinguish the two words.

## 2. Two carries for one word

Let $w$ have shortened length $k\ge1$, $s$ ones at zero-based positions $d_1<\cdots<d_s$, and $h=k+s$ ordinary steps. Define
$$
B(w)=\sum_{t=1}^s 3^{s-t}2^{d_t},\qquad
R(w)=B(\mathrm{rev}\,w)=\sum_{t=1}^s3^{t-1}2^{k-1-d_t},\qquad D=2^k-3^s.
$$
Appending bit $b$ gives $B(wb)=3^b B(w)+b2^k$ and $R(wb)=2R(w)+b3^s$. Both start at zero. The endpoint satisfies $2^k d=3^s x+B(w)$.

Let $O$ and $E$ be the sums of the odd and even ordinary inputs. Telescoping gives $d-x=2O+s-E/2$, so the ordinary sum is
$$
\Sigma_w(x)=5O+2s+2(x-d)\equiv7s+2(x-d)\pmod {10}.
$$
Increasing $x$ by $2^k$ preserves the prescribed word. The $t$th odd input increases by $3^{t-1}2^{k-d_t}$, so $O$ increases by $2R(w)$ and $d$ increases by $3^s$. Thus the slope $L_w$ of the sum obeys
$$
\boxed{\quad 2^k L_w=\Sigma_w(x+2^k)-\Sigma_w(x)=10 R(w)+2D.\quad}
$$
This compares the **same prescribed number of steps**. Even when $x$ realizes a first drop, a higher lift could in principle drop earlier if the word had an earlier coefficient contraction. An atom that drops at $x$ drops at every higher lift. See [factorization](Drop-factor-counts.md).

## 3. Recover the word from the reduced slope alone

Assume $L$ is the slope of an actual finite first-drop word. No length or odd count is supplied.

1. The final bit is 0, so $R$ is even. Since $D$ is odd, $2^k L$ has exactly one factor of two. In lowest terms $L=N/2^{k-1}$ with $N=5R+2^k-3^s$ odd. Read $k$ from the denominator.
2. The [first-drop count theorem](First-drop-counts.md) implies $1<2^k/3^s<6$. For this $k$ there are at most two consecutive choices of $s$, as $3^2>6$. Reduce $3^s\equiv2^k-N\pmod5$. Since 3 has order four modulo 5, exactly one of the candidates works.
3. Recover $R=(N-2^k+3^s)/5$. For $t=s,s-1,\ldots,1$, put $v=v_2(R)$, the exponent of two in $R$. Record $d_t=k-1-v$ and subtract $3^{t-1}2^v$ from $R$. The lowest remaining power of two occurs in just one term and its coefficient is odd. The final remainder is zero. If $s=0$ the word is 0.

These instructions establish injectivity on the stated domain. To recognize valid slopes, also require a valid bit pattern and a nonempty set of starts from §4.

For example [Table 4 in the 2024 paper](https://rxiv.org/pdf/2403.0077v2.pdf) gives two families.

| Starts | Sums | Reduced slope | $R$ | Word | Residue |
|---|---|---|---:|---|---|
| 11, 43 | 213, 803 | $295/16$ | 58 | 11010 | 11 mod 32 |
| 23, 55 | 567, 1337 | $385/16$ | 76 | 11100 | 23 mod 32 |

For $295/16$ the denominator gives $k=5$. The choices are $s=2,3$. Modulo 5 the target is $32-295\equiv2$, so $s=3$. Now $R=58$ and the successive remainders are $58\to40\to16\to0$, giving positions $3,1,0$ in that order.

## 4. Construct the starts without traversing the orbit

Every length-$k$ word selects exactly one residue by the lifting argument in the [count proof](First-drop-counts.md). For each prefix of length $i$ compute $B_i$ and $D_i=2^i-3^{s_i}$ by appending symbols. Then the first-drop starts are **exactly** the integers $x\ge2$ with
$$
x\equiv-3^{-s}B(w)\pmod {2^k},\qquad
D_i x\le B_i\quad(1\le i<k),\qquad D x>B(w).
$$
The congruence enforces the bits and the inequalities are the prefix endpoint comparisons with $x$. A proper prefix with $D_i\le0$ imposes no condition. Otherwise it contributes the upper bound $\lfloor B_i/D_i\rfloor$. The final condition requires $D>0$ and gives a strict lower bound. For 11010, $B=23,D=5$, and the result is $11+32t$ for $t\ge0$.

A quick rejection test is **no nonempty proper prefix may also be a suffix**. The same increasing affine map would send $x$ to a value at least $x$ and a suffix input at least $x$ to a value below $x$. In particular every first-drop word is primitive. The converse fails.

## 5. What survives on a loop

For $s>0,D>0$ the rational point closing $w$ is $B(w)/D$. Integer closure requires and suffices that $D\mid B(w)$, since $D\equiv-3^s\bmod 2^k$ enforces the parity class. Reversing the order of the symbols gives a second rational point
$$
\frac{L_w}{1-3^s/2^k}=2+10\frac{B(\mathrm{rev}\,w)}D.
$$
Membership of this expression in $2+10\mathbb Z$ tests closure of the **reversed** word. Reversal differs from reversing a trajectory via inverse maps. No implication to closure of the original word is assumed. See [primitive loop sums](Primitive-sums.md) for a test using overlapping sums on the original rational loop.

One more restriction comes from exchanging adjacent symbols. Put $a_w=3^s/2^k$ and $b_w=B(w)/2^k$. For $w=u01v$, $z=u10v$,
$$
L_z-L_w=\frac52 a_u,\qquad b_w-b_z=\frac14 a_v,\qquad
(L_z-L_w)(b_w-b_z)=\frac56 a_w .
$$
Indeed 01 and 10 have offsets $1/2$ and $1/4$, with ordinary sum slopes $3$ and $11/2$. The prefix rescales the slope difference and the suffix rescales the offset difference. Thus $B(w)-B(z)=2^{|u|}3^{s_v}$ where $s_v$ counts the ones of $v$. This is coprime to $D$, so for $D>1$ at most one of the two words closes integrally. If $D=1$, then $k$ is even by reduction modulo 3. The coprime factors $2^{k/2}-1$ and $2^{k/2}+1$ multiply to $3^s$, forcing $(k,s)=(2,1)$.

## Verification

[Lean](../lean/ColoredCarry/DropSum.lean) proves the telescoping identity, the exact sum difference for arbitrary same-word lifts, and injectivity of the difference at fixed $k,s$. The [successful build and axiom audit](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49623520946/job/152824981084) checked the module. The count proof and recovery of unknown $k,s$ are separate paper arguments.

The [Python checker](../experiments/drop_sum_decoder.py) tests all 32,766 nonempty words through length 14, including 3,964 decodings in the indicated count range and 98,305 adjacent exchanges. [Recorded results](../experiments/drop_results.txt).
