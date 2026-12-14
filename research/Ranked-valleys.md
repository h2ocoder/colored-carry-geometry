# Ranked valleys and arbitrary even runs

14 December 2026. Paper proof with published inputs and an [exact rational certificate](../experiments/valley_audit.py). See [fixed windows](Valley-windows.md) for the asymptotic argument. Neither result proves nonexistence of cycles.

## Adversarial audit of the handoff

I checked the [single-cluster](Coherent-single-even-clusters.md) and [valley](Coherent-valley-propagation.md) proofs against the shortened map, including cyclic boundaries. For the old normalization only, let local minima be $6x+1$. The last odd step followed by **exactly one** even step gives that residue. The normalized run is $(3^a x+3^{a-1}-2^{a-1})/2^{a+1}$. Its carry for $a\ge2$ is positive and at most the difference between the slope numerator and denominator. Composition preserves both bounds. An expansion's last two odd steps force its output to be $2\bmod 3$ in these coordinates. Its first two force its input odd. Thus at an intervening maximal pair stretch $A^u$ the peak and valley are $4^u q,3^u q$ with $q\equiv5\pmod6$. The peak restriction needs the **previous** expansion, the parity restriction needs the **next** one. The reversed arc recurrence counts the target length first and omits the starting length from the intervening attenuation. The inequality $U\ge2k-3s>s/6$ follows by counting complete runs and $3^{12}>2^{19}$. I found no reversed inequality or missing mixed cyclic case.

Attempts to remove the hypotheses fail.

* $13\to20\to10\to5$ ends at an odd minimum outside the normalization. Even an isolated pair $9\to14\to7$ has normalized output 1, below 3, when its input is outside the normalization.
* The rational denominator-five orbit with numerators $23,37,58,29,46,23$ has normalized minimum $3/5$. The integer divisibility argument does real work.
* Replacing 18 extra halvings by 19 at the same charge below reverses the required multiplier comparison. On small inputs even 18 do not ensure the floor. A first stress test starting near $2^{100}$ failed after repeated halving chunks. The corrected test starts at least at $2^{200}$ and checks the floor at every node.

I reran both JavaScript certificates. Parsed outputs matched the records (178,503 and 1,610,115 pairs). The independent Python check starts at the first positive deficit using bit length, stops at first failure since the deficit and floor are nondecreasing, and uses a different quadratic test. For $D=2^k,N=3^s,E=D-N>0$,
$Ey^2<N(2y+1)$ iff $(Ey-N)^2<ND$, giving the exact upper endpoint $\lfloor(N+\lfloor\sqrt{ND-1}\rfloor)/E\rfloor$. It reproduced three pairs and six seeds (304 steps), then four intervals and 156 seeds (7,378 steps). This arithmetic is separate from the asymptotic theorem and the imported computations.

I checked the following source statements.

* [Simons and de Weger, version 1.44](https://math.deweger.net/papers/%5B35a%5DSidW-3n%2B1-v1.44%5B2010%5D.pdf), pp. 10–11, Lemma 12 uses Rhin with $K=s$, $K+L=k$. It gives $\Lambda>\exp[-13.3(0.46057+\log s)]>(2s)^{-14}$. Its proof invokes Lemma 8, which uses a verified lower bound for the minimum. The earlier small certificates need no separate Hercher input. Calling the cited proof entirely independent of verified ranges would overlook that dependency.
* [Hercher, Corollary 29](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html), pp. 20–21, assumes verification through $1536\cdot2^{60}=3\cdot2^{69}$ and gives **odd** count $s>1.375\cdot10^{11}$. The linked corrigendum addresses Theorem 21. The corollary uses a computational argument. [Bařina](https://doi.org/10.1007/s11227-025-07337-0) reports verification below $2^{71}$, enough for both premises. I did not repeat either large computation.
* For the old $b\le71$ contradiction the script verifies $4^{80}<3^{101}$, $\sum_{i=0}^{70}(101/80)^i<59000000=C$, $s_0/(6C)>14\cdot39\cdot0.7+3$, $2s_0<2^{39}$, $e^3>71/5$ by a lower Taylor sum and $s_0>84C$. Here $s_0=137500000000$. These suffice by monotonicity. The **72 bound survives** the audit subject to its published inputs.

## Theorem

For a nontrivial positive integer cycle, split each cyclic block $1^a0^e$ into $C_a=1^a0$ followed by $e-1$ extra halvings $E$. Write $A=C_1$. Let $b$ count the cyclic maximal nonempty stretches of consecutive $A$ tokens. An $E$ breaks such a stretch. Then

$$
 N=b+\sum_{\text{even runs}}\left\lceil(e-1)/18\right\rceil\ \ge 165.
$$

In particular $b\ge165$ when every even run is single. With longer even runs the bound concerns the sum displayed above. We use Bařina and Lemma 12 directly, dispensing with Hercher's odd-count computation for this theorem.

### Weights and actual affine errors

Write $X=2^{71}$. Every actual state is at least $X$. A **node** is a maximal $A^u$ of weight $u$, or a chunk of 1 to 18 consecutive extra halvings of weight 44 (take 18 at a time, then the remainder). The all-pair cycle is trivial. Without nodes every complete run strictly expands, so assume $N\ge1$. After node $i$, at raw state $y_i$, is a possibly empty stretch $W_i$ of complete $C_a$, $a\ge2$, up to the next node. All heights below are raw.

For a node of weight $w$ with input $z$ and output $y$,

$$
 y>3^w,\qquad y\ge(3/4)^w z.
$$

For pairs use $4^u(y-1)=3^u(z-1)$ and coprimality. For halvings use $3^{44}<X$ and $3^{44}2^{18}<4^{44}$. With $k$ shortened steps and $s$ odd steps the total weight $U$ satisfies
$$
 U\ge \#A+2\sum(e-1)\ge 2k-3s>s/6.
$$
Indeed $2k-3s=\sum(2-a)+2\sum(e-1)$ and $2^k>3^s$ by multiplying the actual positive ratios.

On raw inputs $C_a$ has slope $R=3^a/2^{a+1}$ and carry $(3^a-2^a)/2^{a+1}=(R-1)p$ with $1\le p\le5$ for $a\ge2$, by $4\cdot3^a\ge9\cdot2^a$. The same form holds for each $W_i$ by convexity of shifts. Use $R_i=1$ for the identity. The logarithmic excess over the homogeneous slope at $W_i$ is $\log(1+p_i(1-1/R_i)/y_i)\le5/y_i$. At the preceding pair node it is $\log(y_i/(y_i-1+(3/4)^u))<1/(y_i-1)$, and extra halvings have zero excess. Telescoping gives
$$
 0<\Lambda=k\log 2-s\log 3 <6\sum_{i=1}^N (y_i-1)^{-1}. \tag{1}
$$

### Counting several low endpoints

For node $i$ through a later target $j$ let $P$ count weight strictly after $i$ through $j$. Actual affine propagation gives
$$
 y_j\ge3^{w_i}(3/4)^P\prod_{\ell=i}^{j-1}R_\ell.
$$
This includes $i=j$ with empty product. If $y_j\le3^T$, the next reverse partial sum is bounded by
$T+\alpha P-\sum\log_3 R_\ell$, $\alpha=\log_3 4$. Keep the subtraction for specified stretches. For a uniform certificate drop it and use $a_*=631/500>\alpha$. A backward arc of $d$ nodes thus costs at most $TC_d$ with $C_d=\sum_{h<d} a_*^h$.

If $j$ distinct endpoints are low, cut **after** each to obtain $j$ disjoint nonempty arcs ending at them. Since $C_{m+1}+C_{n+1}\le C_{m+n+1}+1$ for nonnegative $m,n$ (increasing successive differences), their total cost gives
$$
 s<6T(C_{N-j+1}+j-1). \tag{2}
$$
This count is what improves the reciprocal sum over using only a single global minimum.

### Exact gap certificate

Assume $N\le M=164$. Start with $L=6M/(X-1)$. When $s\ge6T(C_{M-j+1}+j-1)$, (2) permits at most $j-1$ endpoints below or equal to $3^T$ (also true if $N<j$). For $3^T>X$, replace the cap in (1) by
$$
 L=6\left(\frac{j-1}{X-1}+\frac{M-j+1}{3^T-1}\right).
$$
In each row the [script](../experiments/valley_audit.py) supplies positive integer pairs $(p,q),(r,t)$ with
$pt-rq=1$, $r\log2-t\log3<0$, $p\log2-q\log3>L$.
Then $(k,s)=a(p,q)+c(r,t)$ with $a=kt-rs>0$ integral. If $c\le0$ then $\Lambda>L$, impossible. Thus $s\ge q+t$, without any primitivity condition on $(k,s)$.

| $T$ | $j$ | required lower bound on $s$ (rounded up) | resulting $q+t$ |
|---:|---:|---:|---:|
| initial | | 0 | 397560349370386783 |
| 54 | 22 | 349728858803098342 | 4640282259296926456 |
| 54 | 11 | 4522560390080751261 | 27444133206411171953 |
| 54 | 4 | 23056843888695009243 | 77692117359936589403 |
| 70 | 1 | 60073398812483088749 | 7941964418702608664581 |

For $x=1/3,1/2$, the first 100 terms of $2\sum_{i\ge0} x^{2i+1}/(2i+1)$ enclose the needed logs from below with error at most $2x^{201}/(201(1-x^2))$. The [record](../experiments/valley_audit_results.json) shows outward-rounded scaled margins. All comparisons used exact arithmetic. As a separate check, sum the first 130 terms of $-\log(1-1/n)$ for $n=3,4$ rounding each down in units of $10^{-68}$. Add one such unit per term and the tail bound $1/(131(n-1)n^{130})$ for the upper endpoint. Writing these logs as $a,b$ gives $\log 2=a+b$, $\log 3=2a+b$. This also verifies all five gap comparisons.

Finally apply the one-target recurrence to the smallest node output to obtain $\log y_{\min}> s/(6C_M)$. Thus $(2s)^{-14}<\Lambda<1968\exp[-s/(6C_M)]$. At $s_*=10^{21}$, $s_* /(6C_M)>708$, whereas $14\log(2s_*)+\log1968<14\cdot50+8$. The difference increases for $s\ge s_*$ since $s_*>84C_M$. This contradicts the final row.

Reproduce with `python3 experiments/valley_audit.py` and the two earlier Node programs. The rational certificate does not validate the imported theorems. The Lean modules verify individual arithmetic lemmas, not the cycle theorem.

## Dimer corollary after the concurrent update

The [bidirectional dimer argument](Bidirectional-dimer-bound.md) also benefits from the first and last determinant rows. This applies only to $A,C_2$ with no extra halvings. I reproduced the concurrent JavaScript record. Use its normalized valley $v=(y-1)/6$ and number $V$ of $C_2$ tokens. It gives $V>41s/100$ and $V\log8\le W_b\log(v_{\min}+1)$ using the two-sided height chain attributed there to rStation 71 v2, Lemma 3.

Assume $b\le705$. Then $\Lambda<b/v_{\min}\le6\cdot705/(X-1)$, still smaller than the upper gap in the first row. Thus $s\ge397560349370386783$. By termwise monotonicity
$$
 W_b\le\sum_{i=0}^{704}\min\{(317/300)^i,(631/500)^{705-i}\}<2\cdot10^{15}.
$$
Consequently $\log(v_{\min}+1)>cs$ where $c=0.82/(2\cdot10^{15})$, using $\log8>2$. Already $cs>71\log3$. Since $v_{\min}\ge15$,
$$
 \Lambda < (16\cdot705/15)\exp(-cs)<6\cdot164/(3^{70}-1).
$$
The last row now gives $s>10^{21}$. This contradicts Lemma 12 since $cs>708$ at $10^{21}$ and $cs-14\log(2s)$ increases thereafter. Thus **at least 706 circuits** are necessary in the dimer restriction. The dimer section of the certificate verifies the modified comparisons. The improvement comes from changing the input bound on $s$, not a new height chain.
