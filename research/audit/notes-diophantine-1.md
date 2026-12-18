# Proof audit: the signed Padé lower bound for $n\ln2-s\ln3$ (Signed-pade.md, Period-thinning.md §5)

STATUS: complete

Independent line-by-line proof audit, 18 December 2026. Nothing audited here proves the Collatz conjecture or excludes nontrivial cycles. The notes give a lower bound for the linear form $\lambda=n\ln2-s\ln3$ and, as a consequence, an upper bound for the minimum of a hypothetical positive cycle in terms of its period; nothing below should be read as more than that.

## Summary

1. **Coverage.** `research/Signed-pade.md`, all 128 lines, every section (entries S1–S24). `research/Period-thinning.md` §5, lines 85–101 (entries P1–P9); the rest of that note was read only to see how §5 is used. Checkers `experiments/signed_pade.py` and `experiments/period_thinning.py` read and re-run. `Pade-height-cap.md` and the cited preprint were not audited; I checked only that Signed-pade does not depend on them logically (it does not).
2. **Verdicts on the headline results.**
   - Signed-pade: $\lambda>n^{-4.18}$ for $n>2^{4096}$, $0\le s<n\log_32$; $\lambda>n^{-4.13}$ for $n\ge2^{10^6}$; hence $m<n^{5.18}/3$, resp. $m<n^{5.13}/3$, for a positive cycle in those ranges. **The proof stands**, Conditional only on the quoted explicit Chebyshev bound ($\psi(d)<1.0101d$ for $d\ge10^4$, $\psi(d)<1.00135d$ for $d\ge488000$). Every other step was re-derived, and every constant recomputed with rigorous arithmetic.
   - Period-thinning §5: $|n\ln2-s\ln3|>n^{-4.13}$ for $n\ge2^{10^6}$, both signs. **The proof stands**, with the same condition. It is compressed, not a sketch: one routine omitted derivation (the constants 11 and 20) is supplied in P6.
3. **Status counts.** Signed-pade (24 entries): Checked 18, Conditional 6 (S1, S2 boxed bound, S3 first part, S15, S21, S24; all on the Chebyshev bound alone), Not checked 1 sub-claim (the comparison with Pade-height-cap in S3). Period-thinning §5 (9 entries): Checked 7, Checked with repair 1 (P6), Conditional 1 (P1). **Gap 0, False 0.**
4. **Gaps / False / repairs.** No Gap, no False. One repair: P6. Period-thinning l. 93–96 states $I<n\exp(11-2.832k)$ and $TA_1<\exp(20+11.6958k)$ without derivation. They follow from $|y-100|\le100$ and $\ln T<\ln70+k\ln2+1.00135(2k+3)$, giving constants 10.626 and 19.391.
5. **Thinnest margins** (all verified in interval arithmetic):
   - kernel bound $\max|g|/z^2=0.00397447568\ldots<0.00397448$ (relative margin $1.1\cdot10^{-6}$);
   - Period-thinning final exponent $4.12999155<4.13$ (margin $8.5\cdot10^{-6}$);
   - quoted Chebyshev form $0.94/\sqrt{488000}=0.0013456<0.00135$ (margin $4.4\cdot10^{-6}$);
   - §5 decay rate $2.8320142>2.832$ (margin $1.4\cdot10^{-5}$);
   - Signed-pade §5 final exponent $4.1299340<4.13$ (margin $6.6\cdot10^{-5}$);
   - growth $11.695698<11.6958$ (margin $1.0\cdot10^{-4}$);
   - finite lcm range $\max\ln L_d/d=1.0098986$ at $d=2861$ against 1.0101 ($1.1\cdot10^{-4}$, exact computation);
   - the 4.18 statement, margin $2.3\cdot10^{-3}$.
6. **What the conclusion depends on.** Only the explicit bound for $\psi$ quoted from Broadbent–Kadiri–Lumley–Ng–Wilk (arXiv 2002.11068, "Corollary 15.1, (A.30)"), whose $0.94\sqrt x$ part I recognise as Büthe's published bound for $x\le10^{19}$. I could not open the paper. The corollary number and the constant $1.93378\cdot10^{-8}$ are unverified. My non-rigorous sieve to $10^8$ is consistent with it: $\psi(d)/d\le1.000716$ for $488000\le d\le10^8$.
7. **Not checked.** The cited Chebyshev corollary against its source; the literature comparison (best published irrationality measure of $\log_32$, from unchecked recollection); Pade-height-cap.md; the consumers of these notes; Period-thinning §§1–4. No Lean (none exists for these notes; Lean not run).
8. **Answers to the six questions of the task** are collected in a section after Period-thinning below.

---

## Signed-pade.md (128 lines, all sections)

Notation as in the note: $p=\log_3 2$, $k$ the construction parameter, $d=2k+1$, $L_d=\mathrm{lcm}(1,\dots,d)$, $T=70\cdot2^kL_d$, $y=(x-35)^2$, $z=x(70-x)=1225-y$, $g(y)=y(y-25)(y-49)$, $\delta=0.00397448$.

**S1. Headline (lines 3–6).** For integers $n>2^{4096}$ and $0\le s<np$: $\lambda>n^{-4.18}$; for $n\ge2^{10^6}$: $\lambda>n^{-4.13}$.
- kind: theorem, proved in the note from §§1–5, with one external input (the Chebyshev bound of §4).
- proof check: every step of §§1–5 followed and every constant recomputed (entries S5–S24 below).
- depends on: the explicit bound $\psi(d)<1.0101d$ ($d\ge2000$) and $\psi(d)<1.00135d$ ($d\ge488000$), quoted from Broadbent–Kadiri–Lumley–Ng–Wilk (entry S15).
- status: **Conditional** on that published Chebyshev bound. With it, I found no gap.

**S2. Cycle identity and consequence (lines 9–13).** For a positive cycle of the shortened map with period $n$, odd count $s$ and minimum $m$: $0<\lambda=\sum_{x_i\text{ odd}}\ln(1+1/(3x_i))<n/(3m)$, hence $m<n^{5.18}/3$ (for $n>2^{4096}$).
- kind: proved in the note (short derivation).
- proof check: the product of $T(x)/x$ over the cycle is 1; even steps give $1/2$, odd steps $(3x+1)/(2x)=\tfrac32(1+1/(3x))$. Hence $2^{-n}3^s\prod(1+1/(3x_i))=1$, which is the identity. Each term is $<1/(3x_i)\le1/(3m)$ and there are $s<n$ terms. With S1, $n^{-4.18}<\lambda<n/(3m)$ gives $m<n^{5.18}/3$. The identity also shows $\lambda>0$, i.e. $s<np$, so S1 applies. The boxed bound tacitly needs $n>2^{4096}$, which line 14 says ("only concerns positive gaps above the stated cutoff").
- status: identity **Checked**; boxed bound **Conditional** (inherits S1).

**S3. Line 14.** "For $n\ge2^{10^6}$ ... $m<n^{5.13}/3$"; "strengthens the long-period estimate in Padé height cap"; "uses no finite verification of Collatz".
- kind: consequence of S24; comparative remark; remark.
- proof check: the first follows from S24 exactly as in S2. No finite Collatz verification is used anywhere in the proof (true). The comparison with Pade-height-cap.md was not checked (that note is not assigned).
- status: first part **Conditional** (inherits S1); comparison **Not checked**; third part **Checked**.

**S4. Independence from the preprint (line 16).** "The proof below does not assume the preprint's theorems. Its analytic number theory input is the Chebyshev estimate specified in §4."
- kind: assertion about the logical structure.
- proof check: true. Every step (kernel, signs, partial fractions, scaling, integrality, residue formula, positivity, majorant, integral bound, final arithmetic) is proved in the note itself; I re-derived each one (below). The preprint (Sadeghi, Ma and Pasumarthi; link not opened) and Pade-height-cap.md are cited only for the origin of the idea and for comparison; neither is used logically. The only external input is the explicit $\psi$ bound of §4.
- status: **Checked**.

### §1. Two opposite signs

**S5. Reduction (lines 20–24).** If $s\le n/2$ then $\lambda\ge(n/2)\ln(4/3)>1$; otherwise $n/2<s<2n/3$, and $\lambda=(2n-3s)\ln(4/3)+(n-2s)\ln(9/8)$ with $2n-3s>0>n-2s$.
- proof check: $\lambda\ge n\ln2-(n/2)\ln3=(n/2)\ln(4/3)$, and $(n/2)\ln(4/3)>1$ for $n\ge7$. Since $p<2/3\iff 8<9$, $s<np<2n/3$. Expanding $(2n-3s)(2\ln2-\ln3)+(n-2s)(2\ln3-3\ln2)$ gives $n\ln2-s\ln3$. For integers, $2n-3s\ge1$ and $n-2s\le-1$ in the remaining case (strict inequalities $s<2n/3$ and $s>n/2$). Also $1>n^{-4.18}$, so the first case is settled.
- status: **Checked**.

**S6. Kernel and signs (lines 26–37).** $k=\lceil(\ln n+5)/2.814\rceil$, $c=25$ ($k$ even) or $49$ ($k$ odd), $F=(y-c)g(y)^k/z^{2k+1}$, $J_-=\int_{35}^{40}F$, $J_+=\int_{40}^{42}F$; claim $J_-<0<J_+$.
- proof check: $z=1225-(x-35)^2=x(70-x)$; on $[35,42]$, $z\ge1176>0$. On $[35,40]$, $y\in[0,25]$; for $0<y<25$, $g>0$, $g^k>0$, $y-c<0$, so $F<0$. On $[40,42]$, $y\in[25,49]$; for $25<y<49$, $g<0$, $g^k$ has sign $(-1)^k$; $y-25>0$ for $k$ even, $y-49<0$ for $k$ odd, so $(y-c)$ has sign $(-1)^k$ and $F>0$. $F$ vanishes only at isolated points, so the inequalities are strict. Confirmed numerically for $k=1..10$ (kernel_exact.py).
- status: **Checked**.

### §2. A common integer denominator

**S7. Partial fractions, $P\in\mathbb Z[x]$, $\deg P\le2k$ (lines 41–45).**
- proof check: $F(70-x)=F(x)$, so the principal parts at $0$ and $70$ correspond under $x\mapsto70-x$, giving the displayed symmetric form with pole order $\le d$. The numerator $(y-c)g(y)^k$ is an integer polynomial in $y=1225-z$, hence in $z$, of degree $3k+1$; division by $z^{2k+1}$ leaves an integer polynomial in $z$ of degree $\le k$ (degree $\le2k$ in $x$, integer coefficients because $z\in\mathbb Z[x]$) plus terms $b_jz^{-m}$, $m\ge1$, which are proper rational functions. So $P\in\mathbb Z[x]$, $\deg P\le 2k$. Independently: kernel_exact.py computes the decomposition by exact polynomial long division for $k=1..10$ and finds $P\in\mathbb Z[x]$ of degree exactly $2k$, symmetric.
- status: **Checked**.

**S8. Roots and product (line 47).** $g(y)=\prod_{r\in R}(x-r)$, $R=(28,30,35,35,40,42)$, and $2\prod r=70^2\cdot840^2$.
- proof check: $y-25=(x-30)(x-40)$, $y-49=(x-28)(x-42)$, $y=(x-35)^2$. $2\cdot28\cdot30\cdot35^2\cdot40\cdot42=3\,457\,440\,000=70^2\cdot840^2$ (exact integer check).
- status: **Checked**.

**S9. Scaling identity (lines 48–52).** At $x=840w$: $x^dF(x)=\frac{840^{2k}}{70\cdot2^k}\big((840w-35)^2-c\big)\frac{\prod_r(1-(840/r)w)^k}{(1-12w)^d}$.
- proof check: $x^dF=(y-c)g^k/(70-x)^d$; $\prod(x-r)=\prod r\cdot\prod(1-x/r)$ (six factors, sign $+$), so $g^k=(70^2840^2/2)^k\prod(1-(840/r)w)^k$; $(70-x)^d=70^d(1-12w)^d$; $70^{2k}/70^{2k+1}=1/70$. All $840/r\in\{30,28,24,24,21,20\}$ are integers and $(1-12w)^{-d}$ has integer coefficients, so the series after the constant factor lies in $\mathbb Z[[w]]$.
- status: **Checked**.

**S10. $70\cdot2^kA_\ell/840^{\ell-1}\in\mathbb Z$ (lines 53–56).**
- proof check: near $0$, $x^dF=\sum_{\ell=1}^dA_\ell x^{d-\ell}+O(x^d)$ (the polynomial part and the $(70-x)^{-\ell}$ terms are holomorphic at $0$). Comparing coefficients of $w^{d-\ell}$: $A_\ell840^{d-\ell}=\frac{840^{2k}}{70\cdot2^k}\,a_{d-\ell}$ with $a_{d-\ell}\in\mathbb Z$, i.e. $70\cdot2^kA_\ell=840^{\ell-1}a_{d-\ell}$. Verified exactly for all $\ell$ and $k=1..10$ in kernel_exact.py (and by the repository's `small_checks` for $k\le12$).
- status: **Checked**.

**S11. $TA_1\in\mathbb Z$, $T(J_--A_1\ln\frac43)\in\mathbb Z$, $T(J_+-A_1\ln\frac98)\in\mathbb Z$ (lines 57–62).** This answers question 1 of the task.
- proof check: (i) $\ell=1$: $A_1(x^{-1}+(70-x)^{-1})$ has primitive $A_1\ln(x/(70-x))$, values $1,\,4/3,\,3/2$ at $x=35,40,42$; so the log parts are $A_1\ln(4/3)$ and $A_1\ln(3/2)-A_1\ln(4/3)=A_1\ln(9/8)$. $70\cdot2^kA_1\in\mathbb Z$ by S10, so $TA_1\in\mathbb Z$. (ii) $\ell\ge2$: the contribution is $A_\ell\big[\frac{a^{1-\ell}}{1-\ell}\big]$ over endpoints $a\in\{35,40\}$ or $\{40,42\}$ and $\frac{(70-a)^{1-\ell}}{\ell-1}$ over the reflections $\{35,30\}$ or $\{30,28\}$. Each term equals $\pm\frac{1}{\ell-1}(840/a)^{\ell-1}\cdot\frac{A_\ell}{840^{\ell-1}}$ with $840/a\in\mathbb Z$; multiplied by $70\cdot2^k$ it is an integer divided by $\ell-1\le 2k$, and $\ell-1\mid L_d$. (iii) Polynomial part: $\int_a^bP=\sum_ip_i(b^{i+1}-a^{i+1})/(i+1)$ with $p_i\in\mathbb Z$, $i+1\le2k+1=d$, cleared by $L_d$. Hence the factor is exactly: $L_d$ (for the divisors $\ell-1\le2k$ and $i+1\le2k+1$), times $70\cdot2^k$ (the scaling of $A_\ell/840^{\ell-1}$), with all endpoint powers absorbed by $840^{\ell-1}$. The note says this in compressed form; the one step it leaves implicit is (ii)'s combination $(840/a)^{\ell-1}\cdot A_\ell/840^{\ell-1}$, which is immediate.
- independent check: kernel_exact.py computes $A_\ell$, $P$, and the rational parts $R_\pm=J_\pm-A_1\log(\cdot)$ exactly for $k=1..10$, verifies $TA_1,TR_-,TR_+\in\mathbb Z$, and compares $A_1\ln\frac43+R_-$ and $A_1\ln\frac98+R_+$ with 60-digit quadrature of $J_\pm$ (agreement to relative error $<10^{-40}$). (Remark: the least common denominator actually occurring is smaller than $T$, by factors between 56 and 23520 for $k\le10$; $T$ is valid, not optimal.)
- status: **Checked**.

### §3. Positive coefficient

**S12. Residue formula (lines 66–70).** $A_1=\frac{1}{70\cdot1225^k}[t^{2k}](1+t)^{k-1/2}(1200+1225t)^k(1176+1225t)^k(1225-c+1225t)$.
- proof check: $A_1=\operatorname{Res}_{x=0}F\,dx$ (the other partial-fraction terms are holomorphic at 0). With $y=1225(1+t)$, $x=35-35\sqrt{1+t}$ is a local biholomorphism near $t=0$ ($dx/dt=-\frac{35}{2}(1+t)^{-1/2}\ne0$), and residues of differentials are invariant (the note's argument: $x^jdx$ exact for $j\ne-1$, $dx/x=dt/t+$holomorphic, is the standard proof). Then $z=-1225t$, $y-25=1200+1225t$, $y-49=1176+1225t$, $y-c=1225-c+1225t$, $y^k=1225^k(1+t)^k$, and $F\,dx=\frac{35/2}{1225^{k+1}}t^{-2k-1}(1+t)^{k-1/2}(\cdots)\,dt$ after the two signs $(-1)^{2k+1}$ and $-35/2$ cancel; $\frac{35}{2\cdot1225}=\frac1{70}$. Exact agreement with the partial-fraction $A_1$ verified for $k=1..10$ (kernel_exact.py) and $k\le12$ (repository checker).
- status: **Checked**.

**S13. Positivity and majorant (lines 73–77).**
- proof check: each factor is $a(1+t)+(1225-a)t$ with $a\in\{1200,1176,1225-c\}\subset(0,1225)$. Choosing $j$ factors to supply $t$: the term is a positive constant times $t^j(1+t)^{3k+1/2-j}$, with $[t^{2k}]$-coefficient $\binom{3k+1/2-j}{2k-j}$. Its falling-product factors are $3k+\frac12-j-i$ for $0\le i<2k-j$, all $\ge k+\frac32>0$; replacing $\frac12$ by $1$ increases each factor, so it is $\le\binom{3k+1-j}{2k-j}$. $j=2k+1$ contributes nothing. Hence $0<A_1\le[t^{2k}]Q(t)/(70\cdot1225^k)$ where $Q=(1+t)^k(\cdots)$ has nonnegative coefficients, so $[t^{2k}]Q\le Q(t_0)/t_0^{2k}$ for every $t_0>0$.
- status: **Checked**.

**S14. $0<A_1\le\frac{3675-c}{70}\big(\frac{3675\cdot3650\cdot3626}{2450^2}\big)^k<53\cdot8103^k$ (lines 78–82).**
- proof check: at $t_0=2$: $Q(2)=3^k3650^k3626^k(3675-c)$, and dividing by $2^{2k}\cdot70\cdot1225^k$ uses $\frac{3^k}{4^k1225^k}=\big(\frac{3675}{2450^2}\big)^k$. $3675\cdot3650\cdot3626=48\,638\,257\,500=8103\cdot2450^2$ exactly. $(3675-c)/70\le3650/70<52.15<53$. Checked numerically against the true $A_1$ for $k=1..10$: $A_1/8103^k$ decreases from 11.1 to 4.46.
- status: **Checked**.

### §4. Numerical margins

**S15. Chebyshev input (line 86).** $\ln L_d=\psi(d)<1.0101d$ for $d\ge2000$: by exact computation for $2000\le d<10^4$, and for $d\ge10^4$ by "Broadbent, Kadiri, Lumley, Ng and Wilk, Corollary 15.1, (A.30)" with $b=\ln10^4$, relative error $\le\max(0.94/100,\,1.93378\cdot10^{-8})$. This answers question 3 of the task (together with S21).
- kind: finite computation (checker) plus a quoted published theorem. Not proved in the note.
- proof check: (a) $2000\le d<10^4$: the repository checker computes $L_d$ exactly and checks $0.693148\cdot\mathrm{bitlen}(L_d^4)<4\cdot1.0101d$, which implies $\ln L_d<1.0101d$ since $L_d^4<2^{\mathrm{bitlen}}$ and $\ln2<0.693148$ (proved by `log_bounds`, a rigorous truncated series with tail bound). Re-run: passes. Independently (psi_check.py) I computed $\max_{2000\le d<20000}\ln L_d/d=1.0098986$ from exact integer lcms, attained at $d=2861$; **margin $1.1\cdot10^{-4}$** below 1.0101. (b) $d\ge10^4$: quoted. My own sieve (psi_check.py, floating-point accumulation with compensated summation, so evidence rather than proof) gives $\max_{2000\le d\le10^8}\psi(d)/d=1.0098986$ and $\max_{488000\le d\le10^8}\psi(d)/d=1.0007157$ (at $d=617819$), and $\max_{11<x\le10^8}|\psi(x)-x|/\sqrt x=0.748$, all consistent with the quoted bounds. (c) The citation: arXiv 2002.11068 is, to my recollection, Broadbent–Kadiri–Lumley–Ng–Wilk, "Sharper bounds for the Chebyshev function $\theta(x)$" (Math. Comp. 2021). The form of the quoted bound, $\max(0.94e^{-b/2},\,1.93378\cdot10^{-8})$, matches what I recall of how that paper combines Büthe's bound $|\psi(x)-x|\le0.94\sqrt x$ for $11<x\le10^{19}$ (Büthe, Math. Comp. 2018) with a uniform relative bound for $x>10^{19}$. I recognise Büthe's 0.94 bound as correct to my knowledge. I could **not** verify the numbering "Corollary 15.1, (A.30)" or the constant $1.93378\cdot10^{-8}$ (no access to the paper); that recollection is unchecked. The needed inequality is far from tight for $x\ge10^4$: the relative error must be below 0.0101, while $0.94/100=0.0094$.
- status: **Conditional** on the cited published bound (for $d\ge10^4$; my computation covers $d\le10^8$ non-rigorously).

**S16. $\max_{0\le y\le49}|g(y)|/(1225-y)^2<\delta=0.00397448$ (lines 88–92).**
- proof check: derivative numerator: $g'(1225-y)+2g=-y^3+3675y^2-180075y+1500625$ (re-derived by hand; checked at 4 rational points, which determines a cubic). Roots: bisection in exact rationals to $2^{-120}$ puts them at $10.634793385\ldots\in(10.63479338,10.63479339)$ and $38.92081017\ldots\in(38.92081,38.92082)$; the sign change on $(1225,10000)$ accounts for the third real root, so $|g|/z^2$ (zero at $0,25,49$) attains its maximum on each subinterval at these points. Value at the first: $0.0039744756807\ldots$; at the second: $0.0038819\ldots$. The note's interval enclosure on the bracket is re-run in kernel_max.py and passes. **Margin: $4.3\cdot10^{-9}$ absolute, $1.09\cdot10^{-6}$ relative** — the thinnest margin in the note, but rigorous.
- status: **Checked**.

**S17. Integral and coefficient bounds (lines 94–99).** $|I|\le nT\frac{7\cdot49}{1176}\delta^k<n\exp(4.1-2.814k)<1/2$ and $0<TA_1<\exp(9.3+11.714k)$.
- proof check: $|F|=|y-c|(|g|/z^2)^k/z\le49\delta^k/1176$ on $[35,42]$ ($|y-c|\le49$ for $c\in\{25,49\}$, $z\ge1176$); lengths $5+2=7$; $|2n-3s|<n/2$ and $|n-2s|<n/3$, so both $\le n$ as claimed. With $\ln T<\ln70+k\ln2+1.0101(2k+1)$: constant term $1.0101+\ln(70\cdot343/1176)=4.0265<4.1$; slope $2(1.0101)+\ln2+\ln\delta=-2.81451<-2.814$ (**margin $5.1\cdot10^{-4}$**). Since $2.814k\ge\ln n+5$, $n e^{4.1-2.814k}\le e^{-0.9}=0.4066<1/2$. For $TA_1$: $1.0101+\ln(70\cdot53)=9.2289<9.3$; $2(1.0101)+\ln2+\ln8103=11.71334<11.714$ (**margin $6.6\cdot10^{-4}$**). All verified in interval arithmetic (constants.py).
- status: **Checked** (given S15).

**S18. The integer argument (line 100).** $I-TA_1\lambda\in\mathbb Z$, strictly negative, so $TA_1\lambda\ge1+I>1/2$.
- proof check: $I-TA_1\lambda=T[(2n-3s)(J_--A_1\ln\frac43)+(n-2s)(J_+-A_1\ln\frac98)]\in\mathbb Z$ by S5 and S11. $I<0$ because $2n-3s\ge1$, $J_-<0$, $n-2s\le-1$, $J_+>0$; $TA_1\lambda>0$ because $A_1>0$ (S13) and $\lambda>0$ (assumption $s<np$). So the integer is $\le-1$, and $TA_1\lambda\ge1+I>1-\frac12$. This is complete for every $(n,s)$ with $n/2<s<np$; no separate nonvanishing (determinant) argument is needed, because the sign is forced. This answers question 2 of the task. Toy test (kernel_exact.py, $k=4,5$, all $n<400$ with $n/2<s<np$, 10,348 pairs each): the integer computed exactly equals $I-TA_1\lambda$ to 20 digits and is negative in every case.
- status: **Checked**.

**S19. Final exponent (lines 101–107).** $\lambda>\exp(-10-11.714k)>n^{-4.18}$ using $k<(\ln n+5)/2.814+1$ and $\frac{11.714}{2.814}+\frac{10+11.714(1+5/2.814)}{2838}<4.18$.
- proof check: $\lambda>1/(2TA_1)>\exp(-9.3-\ln2-11.714k)$ and $9.3+\ln2=9.9931<10$. Substituting the upper bound for $k$, $10+11.714k<\frac{11.714}{2.814}\ln n+10+11.714(1+\frac5{2.814})$; dividing by $\ln n$ the second term decreases in $\ln n$, so checking it at the least value $\ln n>4096\ln2=2839.13>2838$ covers **all** $n>2^{4096}$. LHS $=4.177743$, **margin $2.26\cdot10^{-3}$**. Also $k\ge2843/2.814$ gives $k\ge1011$, $d\ge2023\ge2000$, so S15 applies for every such $n$. This answers question 4: there is no interpolation between parameter values; $k$ is a function of $n$, every estimate holds for every integer $k$ above the threshold with $k$-independent constants, and the final inequality is monotone in $\ln n$.
- status: **Checked** (given S15).

**S20. Checker statement (line 109).**
- proof check: re-ran `experiments/signed_pade.py`; output identical to `signed_pade_results.txt`. It covers: the finite lcm range $[2000,10^4)$; the numerical side conditions of the quoted Chebyshev bound (not the theorem); the critical-point brackets and enclosure of S16 (not the derivative identity); the identities of S8, S14; every inequality of S17, S19, S22–S24 with rigorous rational log bounds; the expansions for $k\le12$. It does not cover the general-$k$ symbolic arguments (S6, S7, S10–S13, S18), which are proved in the text and re-derived by me.
- status: **Checked**.

### §5. Sharper estimate for $n\ge2^{10^6}$

**S21. Parameters and lcm bound (line 113).** $k=\lceil(\ln n+5)/2.832\rceil$, $\ln n>693147$, $d\ge488000$, $\ln L_d<1.00135d$ from Corollary 15.1 with $b=\ln488000$, since $0.94/\sqrt{488000}$ and $1.93378\cdot10^{-8}$ are $<0.00135$.
- proof check: $10^6\ln2=693147.18$; $k\ge244758$, $d\ge489517$. $0.94/\sqrt{488000}=0.00134561$: **margin $4.4\cdot10^{-6}$**, thin; if the published constant were even slightly larger than 0.94 the bound would fail near $d=488000$. Numerically (psi_check.py) $\psi(d)/d\le1.000716$ on $[488000,10^8]$, far below 1.00135, so the thin margin is an artifact of the quoted form, not of $\psi$.
- status: **Conditional** on the cited Chebyshev bound (S15).

**S22. Majorant at $t_0=2400/1225$ (lines 113–118).** $0<A_1\le\frac{3625-c}{70}\big(\frac{3625\cdot3600\cdot3576}{2400^2}\big)^k<53\cdot8101.875^k$.
- proof check: $Q(t_0)/t_0^{2k}/(70\cdot1225^k)$ with $1+t_0=3625/1225$, $1200+2400=3600$, $1176+2400=3576$, $1225-c+2400=3625-c$; ratio $=3625\cdot3576/1600=8101.875$ exactly; $3600/70<53$. Verified against true $A_1$ for $k\le10$.
- status: **Checked**.

**S23. Bounds (lines 119–123).** $|I|<n\exp(4.1-2.832k)<1/2$, $0<TA_1<\exp(9.3+11.6958k)$.
- proof check: slope $2(1.00135)+\ln2+\ln\delta=-2.8320142$: **margin $1.42\cdot10^{-5}$** against $-2.832$; growth $2(1.00135)+\ln2+\ln8101.875=11.6956980$: margin $1.02\cdot10^{-4}$; constants $4.0177<4.1$, $9.2201<9.3$. Interval arithmetic (constants.py).
- status: **Checked** (given S21).

**S24. Final inequality and $m<n^{5.13}/3$ (lines 124–128).**
- proof check: same integer argument (S18). LHS of the displayed inequality $=4.1299340$; **margin $6.6\cdot10^{-5}$**; monotone in $\ln n$, so valid for all $n\ge2^{10^6}$. Cycle consequence as in S2.
- status: **Conditional** (inherits S21); arithmetic **Checked**.

---
## Period-thinning.md §5 (lines 85–101), "Both signs of the logarithmic gap"

The rest of the note was read only to see where §5 is used (§4, line 78: $\Lambda(q,a)\gg|q|^{-\kappa}$ with $\kappa=4.13$, for primitive directions of either sign).

**P1. Statement (lines 87–89).** For $n\ge2^{10^6}$ and every integer $s$: $|n\ln2-s\ln3|>n^{-4.13}$.
- kind: theorem; proof by reference to Signed-pade §5 plus a modified kernel.
- status: **Conditional** on the Chebyshev bound (S15/S21); every other step checked (P2–P7).

**P2. Case split (line 91).** Positive case: Signed-pade §5 for $0\le s<np$, immediate for $s<0$. Negative case: immediate for $s\ge2n/3$; remaining $np<s<2n/3$.
- proof check: $s<0$: $\lambda>n\ln2$. $s\ge2n/3$: $-\lambda\ge(n/3)\ln(9/8)>1$. $s=np$ is impossible. In the remaining case $2n-3s\ge1$, $n-2s\le-1$ (since $s>np>n/2$) and $\lambda<0$. All four ranges together cover all integers $s$.
- status: **Checked**.

**P3. Modified kernel (line 91).** $k=\lceil(\ln n+12)/2.832\rceil$; kernel $(y-100)F$; both integral signs reverse, so $I>0$.
- proof check: $y-100<0$ on $[0,49]$, so $\tilde J_->0>\tilde J_+$ and $I=T[(2n-3s)\tilde J_-+(n-2s)\tilde J_+]>0$ (both terms positive). Confirmed for $k=1..8$ (kernel_exact.py).
- status: **Checked**.

**P4. Integrality with $T=70\cdot2^kL_{2k+3}$ (line 91).**
- proof check: numerator degree in $z$ is $3k+2$, so the polynomial part has degree $\le k+1$ in $z$, $\le2k+2$ in $x$, integer coefficients; its integration needs denominators $\le2k+3$. The pole order is still $2k+1$. At $x=840w$ the extra factor is $(840w-35)^2-100\in\mathbb Z[w]$, so S10 holds verbatim, and the $\ell\ge2$ terms need $\ell-1\le2k$, dividing $L_{2k+3}$. Verified exactly for $k=1..8$ (kernel_exact.py: $P\in\mathbb Z[x]$ of degree $2k+2$; $TA_1$, $T\tilde R_\pm\in\mathbb Z$; quadrature agreement $<10^{-40}$).
- status: **Checked**.

**P5. Positive residue and majorant (line 93).** Extra factor $1125+1225t$; binomials $\binom{3k+3/2-j}{2k-j}$, positive and $\le\binom{3k+2-j}{2k-j}$; majorant times $3525$.
- proof check: $y-100=1225(1+t)-100=1125(1+t)+100t$, of the required form with $a=1125$. Now $2k+2$ linear factors and $(1+t)^{k-1/2}$: exponent $3k+3/2-j$; falling factors $\ge k+5/2>0$; $j\ge2k+1$ contributes nothing. Replacing $k-\frac12$ by $k$ gives the bound; at $t_0=2400/1225$ the extra factor is $1125+2400=3525$. So $0<A_1\le\frac{3625-c}{70}\cdot3525\cdot8101.875^k<53\cdot3525\cdot8101.875^k$. Exact residue formula and the bound confirmed for $k=1..8$.
- status: **Checked**.

**P6. $0<I<n\exp(11-2.832k)<1/2$ and $0<TA_1<\exp(20+11.6958k)$ (lines 93–96).**
- proof check: the note does not write out the derivation of the constants 11 and 20. Supplied: $|y-100|\le100$ on $[0,49]$, so $|I|\le100\,nT\frac{7\cdot49}{1176}\delta^k$ with $\ln T<\ln70+k\ln2+1.00135(2k+3)$ (valid since $2k+3\ge489523\ge488000$). Constant: $\ln100+\ln(70\cdot343/1176)+3(1.00135)=10.6256<11$; slope as in S23. Since $2.832k\ge\ln n+12$, $I\le e^{-1}<1/2$. For $TA_1$: $\ln(70\cdot53\cdot3525)+3(1.00135)=19.3905<20$, slope $11.6957<11.6958$. These are exactly the repository checker's assertions in `period_thinning.py` lines 23–31, which pass; I re-did them in interval arithmetic (constants.py).
- status: **Checked with repair** (omitted derivation of the constants, supplied above; no misstatement).

**P7. Integer and final inequality (lines 97–99).** $I-TA_1\lambda$ is a strictly positive integer; $\frac{11.6958}{2.832}+\frac{21+11.6958(1+12/2.832)}{693147}<4.13$.
- proof check: $I-TA_1\lambda=T[(2n-3s)\tilde R_-+(n-2s)\tilde R_+]\in\mathbb Z$, and $I>0$, $-TA_1\lambda=TA_1|\lambda|>0$, so it is $\ge1$ and $TA_1|\lambda|\ge1-I>1/2$; $|\lambda|>\exp(-20-\ln2-11.6958k)>\exp(-21-11.6958k)$; with $k<(\ln n+12)/2.832+1$ this gives the displayed inequality. LHS $=4.12999155$: **margin $8.45\cdot10^{-6}$**, the thinnest final margin in the audited material; rigorous (interval arithmetic) and monotone in $\ln n$, so valid for all $n\ge2^{10^6}$. Toy test ($k=4,5$, all $n<400$ with $np<s<2n/3$, 2,786 pairs each): the integer is positive in every case.
- status: **Checked**.

**P8. Small $n$ and negative first coordinates (line 101).**
- proof check: for $n<2^{10^6}$ a positive constant exists because there are finitely many $n$ and $\lambda\ne0$ by irrationality of $p$ (this is all §4 needs, since it writes $\gg$). $|(-n)\ln2-(-s)\ln3|=|n\ln2-s\ln3|$.
- status: **Checked**.

**P9. Checker remark (line 101).** "The common kernel and lcm estimates should be checked there as well."
- proof check: `period_thinning.py` (function `exponents`, lines 21–32) checks only the arithmetic of P6–P7; the kernel bound $\delta$, the identity $8101.875$ and the lcm bound are taken from `signed_pade.py`, which checks the first two and the numerical side condition of the third. Re-run: output lines identical to the stored results.
- verdict on question 5 of the task: the negative-sign case is written as a compressed argument by reference, but every changed ingredient is named (extra factor, its sign, its effect on degree, pole order, scaling, residue, majorant, integrand) and each is correct; the only omitted derivations are the constants 11 and 20, supplied in P6. I consider it **proved**, with the same external Chebyshev dependence as Signed-pade §5. It is not merely a sketch.

---

## Answers to the six questions of the task

1. **Integrality (§2).** Fully proved. The factor is $T=70\cdot2^kL_d$, $d=2k+1$: $70\cdot2^k$ makes $A_\ell/840^{\ell-1}$ integral for every $\ell=1,\dots,d$ (power series of the scaled kernel at $x=840w$ has integer coefficients); the endpoint powers $a^{1-\ell}$, $a\in\{28,30,35,40,42\}$, are absorbed because $a\mid840$; $L_d$ clears the divisors $\ell-1\le2k$ from integrating $x^{-\ell}$ and $i+1\le2k+1$ from integrating $P\in\mathbb Z[x]$. Statements: $TA_1$, $T(J_--A_1\ln\frac43)$, $T(J_+-A_1\ln\frac98)\in\mathbb Z$. Verified exactly for $k\le10$. For the variant in Period-thinning §5: $T=70\cdot2^kL_{2k+3}$, same reasoning, verified for $k\le8$.
2. **Nonvanishing/sign (§§1, 3).** Complete for every $n,s$ in range: $s\le n/2$ gives $\lambda>1$; otherwise $n/2<s<np<2n/3$ forces $2n-3s\ge1$, $n-2s\le-1$; $J_-<0<J_+$ for both parities of $k$; $A_1>0$ by a positive binomial expansion valid for all $k$; so the integer $I-TA_1\lambda$ is $\le-1$ without any determinant argument.
3. **Chebyshev bound.** Not proved in the note. For $2000\le d<10^4$ it is an exact computation (re-run, passes; worst ratio $1.0098986$ at $d=2861$). For $d\ge10^4$ it is quoted from Broadbent–Kadiri–Lumley–Ng–Wilk (arXiv 2002.11068), "Corollary 15.1, (A.30)", in the form $\psi(x)/x-1\le\max(0.94e^{-b/2},1.93378\cdot10^{-8})$ for $x\ge e^b$. The $0.94\sqrt x$ part matches Büthe's published bound for $x\le10^{19}$, which I recognise; I could not check the corollary number or the constant $1.93378\cdot10^{-8}$. The bound $\ln L_d<1.00135d$ for $d\ge488000$ rests on $0.94/\sqrt{488000}=0.0013456<0.00135$ (margin $4.4\cdot10^{-6}$). My own sieve to $10^8$ shows $\psi(d)/d\le1.000716$ for $488000\le d\le10^8$. Status: Conditional on the cited source.
4. **Thresholds and uniformity.** Sufficient for all $n$ above them, not only at sample values: $k$ is defined from $n$; all estimates hold for every integer $k$ above the minimal value with $k$-independent constants; the final inequality has the form $a+b/\ln n<\mu$ with $b>0$ and is checked at the least admissible $\ln n$. No interpolation between parameter values is needed or used. Margins: 4.18 by $2.26\cdot10^{-3}$; 4.13 by $6.6\cdot10^{-5}$ (positive case) and $8.45\cdot10^{-6}$ (negative case).
5. **Period-thinning §5.** Proved, in compressed form (P2–P7); the omitted computation of the constants 11 and 20 is supplied in P6.
6. **Literature.** Signed-pade alone bounds only approximations $s/n$ from below ($\lambda>0$), giving $p-s/n>n^{-5.18}/\ln3$ for $n>2^{4096}$. Together with Period-thinning §5 (both signs, $n\ge2^{10^6}$) the implied effective irrationality exponent bound is $\mu(\log_32)\le5.13$; letting the Chebyshev constant tend to 1, the same kernel would give about $1+11.693/2.835\approx5.125$. My recollection (not checked) is that published irrationality measure bounds for $\log 3/\log 2$ and related numbers in recent decades are of this order (values a little above 5), with stronger methods that use arithmetic (prime-saving) factors in the denominators; this note uses no prime saving and a crude majorant, so it would be surprising for it to beat the best published value, and it does not claim to. What I can confirm: every step of the note is correct as checked above, with rigorous margins, and a toy test of the integer/sign mechanism succeeds. What I cannot confirm: the literature comparison, and the exact form of the cited Chebyshev corollary. The extra care was applied by re-deriving each identity, by exact computation of the partial fractions for small $k$ with comparison to high-precision quadrature, and by interval arithmetic for every final inequality.

## Dependencies and consumers

**What the audited material uses.**
- Signed-pade.md: one published input, the explicit Chebyshev bound (Broadbent–Kadiri–Lumley–Ng–Wilk, arXiv 2002.11068, "Corollary 15.1, (A.30)"; its $0.94\sqrt x$ part is Büthe's bound), for $d\ge10^4$. No logical dependence on the preprint of Sadeghi, Ma and Pasumarthi or on Pade-height-cap.md (cited for the idea and for comparison only). No dependence on any Collatz verification.
- Period-thinning.md §5: Signed-pade.md §§2–5 (kernel, integrality, residue, $\delta$, $8101.875$, the lcm bound $1.00135$); nothing else.

**Who uses them** (text search of `research/*.md` for the file names; INVENTORY/STATUS/FORMALIZATION/Backlog are bookkeeping).
- Signed-pade.md is used by: Dilated-sums.md (l. 18) and Dilated-triples.md (l. 18), both "$m<q^{5.13}/3$ by Signed Padé §5" for $q\ge2^{10^6}$; Nine-signs.md (l. 54), "signed Padé estimate, §5" for $L>4\cdot10^6$; Period-thinning.md §5. Listed in Backlog.md (l. 131, "audit ... separately"), STATUS.md, FORMALIZATION.md ("U").
- Period-thinning.md §5 is used by: Period-thinning.md §4 itself (the $o(N^{0.668})$ total, $\kappa=4.13$); Escape-time.md (l. 9, "two-sided logarithmic estimate in Period thinning, §5"); Open-stretches.md (l. 10 and l. 38, $\Delta\gg q^{-4.13}$). Adaptive-period.md uses the note's notation and finite part, not §5 as far as its first line shows (not checked further).
- Consumers inherit the Conditional status on the cited Chebyshev bound. I did not audit any consumer.

## Comparison with the triage

Triage entries: `research/audit/notes-uncited-6.md` ("Signed-pade.md (129 lines)") and `research/audit/notes-uncited-9.md` ("Period-thinning.md (101 lines)", claim 5); INVENTORY.md §10.4 bullet "In-house Diophantine estimates". Read after this audit was written.
- **Agreements.** Signed-pade: same verdict (Conditional only on the Broadbent et al. corollary, otherwise sound); same recomputed values ($8103$ exact, kernel maximum $0.0039745$ near $y=10.635$, per-$k$ exponents $-2.8146$ and $11.7133$, $4.1777<4.18$). The triage's script confirmed integrality for $k\le5$ only in floating point; here it is exact for $k\le10$ with 60-digit quadrature, and the triage's "not checked" items (§5 beyond arithmetic, the lcm range $2000\le d<10^4$, the external corollary) are now covered except the corollary itself. Period-thinning: the triage's tight values ($4.1299915<4.13$) reproduce (my value $4.12999155$).
- **Disagreement / refinement.** The triage (and INVENTORY §10.4) call Period-thinning §5 a "sketch". I find it a compressed but complete argument: every modified ingredient is stated correctly; only the derivation of the constants 11 and 20 is omitted, and it is routine (P6). I classify it Checked with repair, Conditional on the same Chebyshev bound.
- **On the triage's "unconfirmed concern by nature"** (exponent near the best published values): I found no error. The mechanism that gives the strength is elementary and verified: the sign trick (two integrals of opposite signs combined with coefficients of opposite signs) replaces a nonvanishing-determinant argument, and the decay/growth constants are recomputed. A thin point worth recording is not mathematical but bibliographic: the bound $\ln L_d<1.00135d$ rests on the quoted form $0.94/\sqrt{d}$ with margin $4.4\cdot10^{-6}$ at $d=488000$, and on the exact wording of a corollary I could not open.
- Line count: the note has 128 lines (`wc -l`); the triage says 129 (probably counting a final newline). Harmless.

## Scripts and checkers

My scripts, in `research/audit/scripts/diophantine-1/`:
- `constants.py` — every numerical inequality of Signed-pade §§4–5 and Period-thinning §5 in mpmath interval arithmetic (50 digits, outward rounding), with margins. All pass.
- `kernel_exact.py` — exact partial fractions by polynomial long division, integrality of $TA_1$, $T R_\pm$, scaling of all $A_\ell$, residue formula, positivity and both majorants, sign of $J_\pm$, integral bound, 60-digit quadrature comparison; $k=1..10$ (base kernel) and $k=1..8$ (kernel times $y-100$, $T$ with $L_{2k+3}$); toy test of the integer-sign mechanism for $k=4,5$ and all $n<400$. All pass.
- `kernel_max.py` — derivative identity, critical points by exact bisection, enclosure of $\max|g|/z^2$ and its margin. Passes.
- `psi_check.py` — sieve of $\psi(d)$ to $10^8$ (floating point with compensated summation; evidence, not proof) and exact $\ln L_d$ for $d<20000$. Results quoted in S15, S21.

Repository checkers (run read-only from `experiments/`):
- `python3 signed_pade.py` — passes; output identical to `signed_pade_results.txt` (5 lines). Coverage described in S20.
- `python3 period_thinning.py` — exit code 0; full output identical to `period_thinning_results.txt` (7 lines). Only the function `exponents` (lines 21–32) concerns §5; the rest (budget, scan) belongs to §§1–4 and was not audited. (Importing `signed_pade` writes into the git-ignored `experiments/__pycache__/`, which already existed.)

Not done: Lean (not permitted); no access to the cited papers; consumers not audited; Period-thinning.md §§1–4 not audited.
