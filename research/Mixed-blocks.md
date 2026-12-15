# How tall must a cycle get before a parity pattern repeats?

Use the shortened Collatz map and a primitive binary word of length $n$ with $s>0$ ones, $D=2^n-3^s>0$ and $\lambda=\log(2^n/3^s)$. All logs are natural. For a word $P$ let $A_P=3^{s_P}$, $B_P=2^{|P|}$ and $C_P$ be its carry. Thus $C_{PQ}=A_Q C_P+B_P C_Q$ with $C_0=0,C_1=1$. The [rational orbit construction](Block-clock.md) gives distinct positive numerator states $x$ over the common denominator $Q=D/\gcd(D,C_w)$. A block takes $x$ to $x'$ by
$$
 B_P x'=A_P x+Q C_P.
$$
Integrality means $Q=1$. The results below are necessary conditions. The large example tests a specified pair $(n,s)$, with an additional block restriction only in sections 2 and 3. Its length is an arithmetic test case. There is no assertion that a nontrivial integer cycle exists there.

## 1. A bound at every starting position

Cut the cyclic word into any nonempty blocks $P_i$. Write $x_*$ for the smallest boundary numerator and number the blocks forward from that boundary. Set
$$
 S=\sum_i C_{P_i}/A_{P_i},\qquad M_j=\prod_{i<j} A_{P_i}/B_{P_i}.
$$
The product of all the correction factors $1+Q C_{P_i}/(A_{P_i}x_i)$ equals $e^\lambda$ by telescoping. All factors are at least one and at least one exceeds one. Hence
$$
 \lambda< QS/x_*,\qquad x_j\le x_* M_j e^\lambda < Q S M_j e^\lambda/\lambda. \tag{1}
$$
Two distinct starts with identical next $k$ bits have $2^k\mid x_i-x_j$ by subtraction of the two block maps. Their difference is nonzero by primitivity. Consequently **all starts with $Q S M_j e^\lambda/\lambda\le 2^k$ have pairwise distinct next $k$ bits**, even when those bits cross the cut.

With single-bit blocks the minimum is the actual minimum of the cycle and $S=s/3$. If starts $i,j$ repeat a length-$k$ factor, then
$$
 Q\max(M_i,M_j)>3\lambda e^{-\lambda}2^k/s,\qquad M_t=3^{s_t}/2^t, \tag{2}
$$
where $s_t$ counts ones before $t$ from the minimum. This is a test for an arbitrary word. It does not force a repeated factor below the threshold.

### A numerical case without any restriction on the cuts

Take
$$
 n=58747876685935641174643852319853461199,\quad
 s=37065783360303743706198517700062797662 .
$$
These are coprime, so every such binary word is primitive. The rational arithmetic at the end proves
$$
 8653/10^{42}<\lambda<8654/10^{42},\qquad
 s e^\lambda/(3\lambda)<2^{250}.
$$
Thus any positive integer cycle at this pair must have distinct next 1,054 bits at **all** starts where $3^{s_t}/2^t\le2^{804}$. If there is a repeat, at least one of the two states exceeds $2^{1054}$, and its raw multiplier from the minimum exceeds $2^{804}$. The first conclusion also follows directly from positivity and the nonzero difference divisible by $2^{1054}$.

### An explicit window with no block hypothesis

Let $p(k)$ count distinct cyclic factors of length $k$ and let $f,r$ be nonnegative integers. For **any** primitive positive cycle we have
$$
 \frac{Q s}{3\lambda}\max\big(e^\lambda(3/2)^f,\,2^r\big)\le 2^k
 \quad\Longrightarrow\quad p(k)\ \ge\ \min(n,1+f+r).
$$

Indeed, from the true minimum the first $f$ forward steps have raw multipliers at most $(3/2)^f$ and total correction at most $e^\lambda$ within one turn. Going backwards, each step increases the numerator by at most a factor two. Thus the starts from $r$ positions before the minimum through $f$ after it lie below $2^k$ and have pairwise different length-$k$ factors at distinct positions modulo $n$. If the window covers a full turn, use one representative per position, at most one turn away.

For the numerical pair, take $Q=1$, $k=1054$, $f=1374$, $r=804$. Since $3^{1374}<2^{1374+804}$, all **2,179 consecutive starts** in this window have distinct next 1,054 bits. This holds without the cut used below. It is a necessary lower bound on complexity and allows many words.

## 2. Two block sizes with freely varying internal patterns

Assume a cyclic cut into $u$ expanding blocks of type $U$ and $v$ contracting blocks of type $V$, in any order. Each occurrence may be a **different word**. Write
$$
 A=3^{665},\quad B=2^{1054},\quad a=3^{306},\quad b=2^{485},\qquad
 L=A-B>0,\quad R=b-a>0.
$$
Type $U$ has 1,054 bits with 665 ones. Type $V$ has 485 bits with 306 ones. The counts below give precisely the $(n,s)$ above.
$$
 u=485s-306n=54663851009498065262274655297739176,\qquad
 v=665n-1054s=2334387055514804924136836362961587.
$$

Moving a one right past a zero increases the carry, by the concatenation formula. A block of length $k$ with $t$ ones thus has carry at most $2^{k-t}(3^t-2^t)$. In (1) take the minimum over the specified block boundaries. We get
$$
 x_*<Q(u\,2^{389}+v\,2^{179})/\lambda < Q\,2^{631}.
$$

**Proposition.** For $Q=1$ the first $K=6{,}715{,}125$ occurrences of type $U$ from this minimum must all differ.

**Proof.** Before each of these starts the product $M_j$ is at most $(A/B)^K$ as each $V$ contributes a factor below one. Exact arithmetic gives $K L/B+\lambda<423\log 2$. Since $\log(A/B)<L/B$, each such starting numerator is less than $Q 2^{631+423}=Q 2^{1054}$. Apply the divisibility argument of section 1. There are more than $K$ expanding blocks. The short blocks may be arbitrarily interspersed. $\square$

**Denominator bound for a repeated initial block.** The first 24 blocks after the minimum must all be of type $U$. Otherwise after $j\le23$ of them the first $V$ would end below the minimum, since
$$
 (A/B)^{23}(a/b)<1-\lambda\le e^{-\lambda}
$$
and even the entire correction product is just $e^\lambda$. If those first 24 layouts are identical with carry $c$, let $Y=Lx+Qc$. On these blocks $B Y'=A Y$, so $B^{24}\mid Lx_*+Qc$ since $\gcd(A,B)=1$. Consequently
$$
 Q>\frac{B^{24}}{L\,2^{631}+2^{389}(A-2^{665})}>2^{23625}.
$$
This applies in particular to a single fixed expanding layout with arbitrary contracting layouts. No assumption on later expanding layouts is needed. This is a lower bound on the reduced denominator of the rational orbit.

## 3. A second bound for any two fixed layouts

This part applies to arbitrary lengths and odd counts with $A>B,\ b>a$, using the same conventions for the two powers, $L=A-B,\ R=b-a$. Now fix one word of each type with carries $c,d$ respectively. Use $u,v>0$ copies and retain $D>0$ and primitivity. Put
$$
 W=R c+L d,\qquad h=\gcd(QW,D),\qquad \Gamma=QW/h .
$$
The integer $W$ is positive. Write $H_j=\sum_{i=1}^j 1/i$, with $H_0=0$.

**Proposition.** Regardless of the order,
$$
 \lambda < \frac{h}{a}\left(\frac{R}{Lb+h}+\frac{H_{v-1}}{Lb}\right)
 \le \frac{h(R+v-1)}{a L b}. \tag{3}
$$
In particular $h\,2^n(R+v-1)>D a L b$ since $\lambda>D/2^n$. We have $h=\gcd(W,D)\gcd(Q,D/\gcd(W,D))$ by factoring out the first gcd. Thus (3) bounds a specific divisor of $Q$ even if $W$ and $D$ share factors.

**Proof.** The carry gap $C_{VU}-C_{UV}$ is $W$. Embedding the swap in a longer word multiplies the gap by the power of two of the prefix and the power of three of the suffix. All block rotations are permutations, so their carries agree modulo $W$. Since $D x_i=Q C_{w_i}$ at the rotation $w_i$, every boundary difference is divisible by $\Gamma$.

Set $Y_i=(Lx_i+Qc)/\Gamma$ and $Z_i=(Rx_i-Qd)/\Gamma$. Both are integral. At a $U$ start the first numerator is $B(x_{i+1}-x_i)$ and at a $V$ start the second is $b(x_i-x_{i+1})$. Congruence of all boundary states modulo $\Gamma$ extends integrality to every start. Entry into the boundary minimum is a strict decrease, necessarily along $V$. Thus $b x_*=a x_{\rm prev}+Qd>a x_*+Qd$, giving $Z_i>0$ everywhere and $Z_i\ge b$ at each $V$ start. Also $Y_i>0$. Direct substitution gives
$$
 RY_i=LZ_i+h,\quad
 BY_{i+1}=A Y_i\quad(U),\qquad bY_{i+1}=aY_i+h\quad(V).
$$
For distinct $V$ starts, subtract the two $V$ recurrences for $x$ and divide by $\Gamma$. Coprimality of $a,b$ forces the start difference to be a multiple of $b\Gamma$. Thus their $Y$ values are spaced by at least $Lb$. In increasing order they satisfy $Y_{(j)}\ge(Lb+h)/R+jLb$ for $0\le j<v$. Telescope the ratios of successive $Y$ to obtain
$$
 \lambda=\sum_{i:\ V}\log(1+h/(aY_i)) < \frac{h}{a}\sum_{i:\ V} 1/Y_i .
$$
Use the first term bound and $Y_{(j)}\ge j Lb$ for the rest. This proves (3). $\square$

For the numerical pair of section 2, $aLb\lambda>(R+n)2^{1408}$, so $h>2^{1408}$ independently of the layouts. For example take the bits at positions $t$ starting at zero to be $[it\bmod1054<665]$ and $[jt\bmod485<306]$, respectively. The pairs $(i,j)=(71,43),(1,1),(239,257),(5,7)$ all give $\gcd(W,D)=1$ by modular exponentiation. Section 2 gives a stronger exclusion there. The point of (3) is that it can also work when no long initial run is forced.

## Reproduction and limits

Run [mixed_blocks.py](../experiments/mixed_blocks.py) under Python 3.9 or newer with assertions enabled. For $t=1/3,1/2$ respectively, enclose $\log 2,\log 3$ by
$$
 2\sum_{i=0}^{159}\frac{t^{2i+1}}{2i+1}
 \quad\text{and this sum plus}\quad \frac{2t^{321}}{1-t^2}.
$$
This follows from the geometric series integrated from zero to $t$. Subtract the opposing endpoints after multiplying by $n,s$ to bound $\lambda$. Use $e^\lambda\le1/(1-\lambda)$ for the small positive interval here. The program compares fractions and integers throughout, without constructing $2^n$ for the long example. The independent short-word loop checks 9,173 primitive rational instances, 6,727 of unequal block lengths and 1,581 with a shared factor. The coarse integer test from (3) rules out 8,429 of the 9,173. These counts test the algebra and are not estimates of a probability of a cycle.

A general exclusion would need a reason that every candidate has two equal factors at starts whose heights are too small, or a different obstruction for those that do not. A forced cut of the form in section 2 has not been proved. These arguments concern periodic words only and say nothing about nonperiodic escape. The inequalities in this note are paper proofs with numerical certificates, separate from the [Lean closure theorem](../lean/ColoredCarry/ResonantClosure.lean).
