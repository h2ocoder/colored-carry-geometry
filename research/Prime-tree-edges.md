# The shape of a first-drop edge

16 December 2026 · [Integer checks](../experiments/prime_tree_edges.py)
· [The tree and its projection](Prime-tree-geometry.md)
· [Prime replacements](Drop-factor-swaps.md) · [Three factors](Drop-factor-triangle.md)

For an actual first strict drop $x\to d=F(x)$ put
$$
          z(x)=x+d\omega,\qquad \omega=(-1+i\sqrt3)/2,\qquad
          N(z)=z\bar z=x^2-xd+d^2 .
$$
This is a choice of coordinates for an edge. It works for every
edge, including those whose initial value cannot itself be written
as an Eisenstein norm. We apply ordinary Collatz to positive integers
throughout.

## 1. Lines, rays and primes above a rational prime

Since $x/2\le d<x$, all these lattice points lie in the sector
$30^\circ\le\arg z<60^\circ$. For a fixed first-drop word
$Ud=Vx+C$ with $U=2^k,V=3^s$, we have
$$
                  Uz=(U+V\omega)x+C\omega .
$$
The lattice step is $U+V\omega$ and the determinant of the two
coordinate vectors $(U,V),(x,d)$ is $C$. Different words with the
same counts give parallel lines. To preserve the ratio of endpoints
under a factor replacement the points must lie on one ray. Indeed
$N(z)/x^2=3/4+(d/x-1/2)^2$ increases strictly with $d/x$ on this
sector. Thus for distinct primes $p,q$ and a common multiplier $a$,
$$
 F(pa)=pb,\quad F(qa)=qb\quad\text{for some integer }b
 \quad\Longleftrightarrow\quad
 \frac{N(z(pa))}{p^2}=\frac{N(z(qa))}{q^2}.
$$
The ratio condition gives $qF(pa)=pF(qa)$, so integrality of $b$
follows from coprimality. The [matched drops](Drop-factor-ladder.md)
therefore have identical direction even when the words differ.

There is extra information in the point $z$ compared with its norm
alone. For $E=\mathbb Z[\omega]$ and rational prime $\ell$,
$$
            E/\ell E=\mathbb F_\ell[T]/(T^2+T+1).
$$
For $\ell=3$ the polynomial has a double root. Otherwise its roots
are precisely the nontrivial cube roots of unity. For $\ell=2\bmod3$
there are none, so the quotient is a field and $\ell$ is inert.
For $\ell=1\bmod3$ there are two roots $\lambda,\bar\lambda$ and
the quotient is a product of two fields. The two components of
$z$ are $x+\lambda d$ and $x+\bar\lambda d$. A norm divisible by
$\ell$ tells us that at least one vanishes. The point tells us
**which**. For the ring facts see [Alkam and Abu Osba, *On
Eisenstein Integers Modulo n*](https://www.m-hikari.com/imf-2010/21-24-2010/alkamIMF21-24-2010.pdf).

At each inert prime, dividing both coordinates by their common
power of $\ell$ leaves a nonzero element of the field. Thus
$$
 v_\ell(N(z))=2\min(v_\ell(x),v_\ell(d))
             =2\min(v_\ell(x),v_\ell(C))
$$
for odd starts, using $\gcd(x,d)=\gcd(x,C)$. For instance the
drop $575\to410$ gives $N(z)=5^2\cdot67\cdot157$. The inert
prime 5 occurs exactly twice because both endpoints contain 5
but the start has one more copy.

## 2. Either the normalized maps agree or common norm divisors are bounded

Fix two odd-start words at $pa,qa$ respectively, and consider
multipliers for which both are first drops. Write
$$
    Z_1=U_1 z(pa)=A a+C_1\omega,\quad A=p(U_1+V_1\omega),
    \qquad
    Z_2=U_2 z(qa)=B a+C_2\omega,\quad B=q(U_2+V_2\omega).
$$
The two eliminations
$$
          H_+=B Z_1-A Z_2,\qquad H_-=\bar B Z_1-A\bar Z_2
$$
are constants independent of $a$. We obtain
$$
         \gcd(N(z(pa)),N(z(qa)))\mid N(H_+)N(H_-).              \tag{1}
$$
Indeed modulo the gcd, $N(Z_1)=N(Z_2)=0$. Expanding $H_+H_-$
gives a multiple of $Z_1$ plus $A^2 N(Z_2)$. Taking norms
proves (1).

The constant $H_-$ cannot vanish. The numbers $C_1\omega/A$
and $C_2\omega/B$ have positive imaginary part since each
$C_i,U_i$ is positive, so one cannot equal the conjugate of the
other. And $H_+=0$ exactly when
$$
        V_1/U_1=V_2/U_2,\qquad C_1/(pU_1)=C_2/(qU_2).
$$
These are exactly the conditions for the two affine functions
$F(pa)/p$ and $F(qa)/q$ on the specified words to agree identically.
In that case the norm gcd equals $N(a+b\omega)$ and grows without
bound if the shared class of multipliers is infinite. Otherwise
(1) gives a fixed nonzero bound, even if the individual norms grow.
This concerns a **fixed pair of words**. The bound can change with
the words.

## 3. A sharp computation for 23, 83 and 431

For $r$ among these three primes and $a=3\bmod4$ positive,
$x=ra$ always gives $d=(3x+1)/4$. Write $z_r=z(ra)$ and
$M_r=N(z_r)$. Then
$$
       4 z_r=(4+3\omega)ra+\omega,\qquad
       16M_r=13r^2a^2+2ra+1.
$$

| $a=15$ | Landing | Edge norm $M_r$ |
|---:|---:|---:|
| 345 | 259 | $96751=31\cdot3121$ |
| 1245 | 934 | $1259551$ prime |
| 6465 | 4849 | $33960241=7\cdot4851463$ |

As the common cofactor varies, the largest possible norm overlaps
are as follows. Each maximum is attained even at a prime cofactor.

| $p,q$ | Maximum of $\gcd(M_p,M_q)$ | Witness $a$ |
|---|---:|---:|
| 23, 83 | $3\cdot7\cdot103=2163$ | 3943 |
| 23, 431 | $3\cdot43\cdot1279=164991$ | 1370359 |
| 83, 431 | $3\cdot7\cdot31\cdot79=51429$ | 687403 |

**Proof.** The two coordinates of each point are coprime, so its
norm has no inert factors, including 2. Its exponent at 3 is at
most one by $N=(x+d)^2-3xd$. Let $G=\gcd(M_p,M_q)$ and remove
its possible factor 3 to get $H$. The differences $p-q$ have
no split factors, and neither polynomial vanishes modulo any
prime dividing $a$. Thus subtracting the two polynomials gives
$H\mid13(p+q)a+2$. Substitution gives
$$
                       H\mid 13(p+q)^2-4pq.
$$
The odd part of this last integer is exactly the corresponding
table maximum $M$, with $v_3(M)=1$. So $G\mid M$. Conversely
$13(p+q)$ is invertible modulo $M$, and imposing
$13(p+q)a=-2\bmod M$ suffices for $M$ to divide both norms.
The required residue is a unit. Combined with $a=3\bmod4$ it
allows a prime cofactor even with its prime index prescribed
modulo any fixed integer by [the index theorem](Drop-prime-boxes.md).

**What is shared?** From $4(qz_p-pz_q)=(q-p)\omega$ no split
prime can vanish in the same component of both points. Every
shared split factor in the table occurs on **opposite conjugate
components**. Even at the overlap 164991, the two Eisenstein
integers have gcd just $1-\omega$ up to units. The three rational
norms together have gcd 3 if $a=1\bmod3$ and 1 otherwise, since
the maxima have gcd 3 and $x+d=0\bmod3$ exactly then.

## 4. Prescribing split primes by changing one factor

Fix an odd-start word defining an infinite family and an odd cofactor $m$. Replace
the remaining factor by $P(j)$, the $j$th prime. For $t=P(j)$,
$$
 U^2 N(z(mt))=m^2(U^2-UV+V^2)t^2+mC(2V-U)t+C^2 .
$$
For **any finite list** of split primes $\ell\nmid mC$ one may
prescribe the exact nonnegative valuations of this edge norm,
while independently prescribing $j$ modulo any fixed integer.

The polynomial has discriminant $-3(mUC)^2$. At a selected
prime this is a nonzero square since $T^2+T+1$ splits. Thus
there is a simple nonzero root, also when the quadratic reduces
to a linear polynomial. To request positive valuation $e$, lift
the root to $\ell^e$ and choose any next digit except the one
giving higher valuation. For valuation zero choose any nonzero
nonroot, possible since $\ell\ge7$. Combine these congruences
with the word's one odd binary class for $t$ by CRT and apply
the same index theorem for sufficiently large $t$.
In particular $m=15$ and the three-operation word allow every
split prime. Such prescribed projections on one edge do not
ensure that the next landing satisfies any specified word or
that an integer cycle closes.
