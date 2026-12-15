# A dependency on shared residues that prevents closure

One conditional rule excludes an entire class of proposed cycles, even when the individual rows differ. It is a test on the gap data of a **single** path. It does not require simultaneous realization of alternative paths.

## The rows

Read a putative positive cycle **backward**, from odd input to previous odd input. A gap of $e\ge1$ shortened steps gives
$$
 R_e(y)=(2^e y-1)/3.
$$
A row starts at $y_i$ and applies the entries of $E_i=(e_{i1},\ldots,e_{iq})$ from left to right, ending at $y_{i+1}$. Write its affine map as $G_i(z)=A_i z+B_i$. All denominators are powers of three, so these maps reduce modulo every power of seven. A closed table of $h$ rows has indices modulo $h$ and returns to $y_0$. A positive integer cycle must additionally have legal odd inputs throughout.

For a concrete template take $q=4$ and $E_i\equiv(2,1,1,1)\pmod3$ entrywise. Since $2^3\equiv1\pmod7$, modulo seven each such row acts like
$$
 G(z)=R_1(R_1(R_1(R_2(z))))=(32z-65)/81\equiv z+3.
$$
Thus closure already forces $7\mid h$. The following test continues when that first check passes.

## Finite obstruction

Suppose every row acts modulo seven as $z\mapsto z+b$ for the **same** nonzero $b\bmod7$. Let $a=v_7(h)$, the exponent of seven dividing the proposed row count. Check the following functional dependency at levels $0\le k<a$ for all row pairs.
$$
 y_i\equiv y_j\pmod{7^k}
 \quad\Longrightarrow\quad
 E_i\equiv E_j\pmod{3\cdot7^{k+1}}\quad\text{entrywise}. \tag{F}
$$
At level zero this requires one common gap vector modulo 21. At subsequent levels, group rows by the displayed starting residue and demand one vector of gap residues per group. If $7\nmid h$ the list of checks is empty.

**Theorem.** Such a table cannot close, even modulo $7^{a+1}$. Equivalently, if a cycle has the common translation, either its row count is impossible already or there must be two rows that violate (F) at some $k<a$.

**Proof.** The binomial theorem gives
$$
 2^{3\cdot7^k}=8^{7^k}\equiv1+7^{k+1}\pmod{7^{k+2}}.
$$
Consequently rows sharing a key modulo $7^k$ have identical affine coefficients modulo $7^{k+2}$ by (F). Their outputs still agree modulo $7^k$. This persists along synchronized rows, so the affine compositions over any common number of rows have identical coefficients modulo $7^{k+2}$.

Repeat a hypothetical closed table periodically. We claim that at every starting index $i$,
$$
 y_{i+7^r}-y_i\equiv b\,7^r\pmod{7^{r+1}}\qquad(0\le r\le a). \tag{1}
$$
The common translation gives the base case. For $r<a$, set $l=7^r$. By (1) the seven starts $i+tl$ for $0\le t<7$ share a key modulo $7^r$. Their next $l$-row compositions therefore equal one common affine map $g(z)=Az+B$ modulo $7^{r+2}$. Here $A\equiv1\pmod7$. The sevenfold composition gives
$$
 y_{i+7l}-y_i\equiv (y_{i+l}-y_i)(1+A+\cdots+A^6)
 \equiv 7(y_{i+l}-y_i)\pmod{7^{r+2}}.
$$
The geometric sum is congruent to 7 modulo 49 by writing $A=1+7u$ and using $0+\cdots+6=21$. This proves (1). Sum (1) at $r=a$ over $h/7^a$ consecutive blocks to obtain $y_h-y_0\equiv bh\not\equiv0\pmod{7^{a+1}}$, a contradiction.

## Why the last check matters

For the concrete template and $h=7^a$, $a\ge1$, use the base row $(2,1,1,1)$ throughout except for adding $\Delta=3\cdot7^{a-1}t$ to the very last gap. Every dependency below level $a-1$ holds automatically. Start at residue 1. Before the adjustment the endpoint $z=G^h(1)$ satisfies $z-1\equiv3\cdot7^a\pmod{7^{a+1}}$ by the same affine calculation. The adjustment adds $(2^\Delta-1)(z+1/3)$, giving displacement
$$
 (3+6t)7^a\pmod{7^{a+1}}.
$$
Thus $t=3$ closes the ring at this precision. At the omitted level the last row and the row $7^{a-1}$ earlier have equal starting keys by (1) for the unadjusted rows, yet their last gaps differ modulo $3\cdot7^a$. Even higher finite precisions can be met by adjusting $t$. Starting at precision $7^r$, add $u7^{r-a}$ to $t$ for $u\in\{0,\ldots,6\}$. The endpoint changes by $6u7^r\bmod7^{r+1}$, so exactly one digit works. These are modular examples. The choice of the final gap can depend on the precision.

## Generation, checks and limits

Of the $3^4$ four-gap vector classes modulo three, 22 act by nonzero translations. They realize all six possible nonzero shifts. Each template supplies a rule. For instance $E_i=(2,1,1,1)+21 f(y_i)$ with $f$ any vector of nonnegative integer-coefficient polynomials satisfies (F) at every level. There is no proof that arbitrary Collatz cycles must follow any of these templates or obey their dependencies. A cycle may escape the test by varying the gap data within a shared key.

Run [seven_adic_rule.py](../experiments/seven_adic_rule.py) with Python 3.9 or later and assertions enabled. It checks 61,600 modular states across those 22 templates with varying gaps, a legal open integer path of 1,372 odd-to-odd steps constructed by congruences, and 20 modular closures with the last required dependency omitted. The proof is elementary and separate from the finite checks.
