# Totient tails and multiplicative relation budgets

16 December 2026. Paper proofs and executed exact checker. Pursues
Euler phi and Carmichael lambda following
[Growing peak overlap](Growing-peak-overlap.md) and
[Global peak novelty](Global-peak-novelty.md).
No priority or new kernel-verification claim.

## 1. Totient tails: a uniform ordinary-clock bound

Use shifted peaks X_i=x_i+1, with q_i=R_S(X_i), S containing
2 and 3. The proof also works for X_i itself. Count K starting
peaks spanning n shortened steps (terminal endpoint excluded).
For cyclic paths take all peaks in one period. For any prime p,
two successive marked peaks p|X_i, p|X_j at distance N obey

    p <= gcd(X_i,X_j) <= C_ij < 3^N.

Here the shifted carry C_ij is positive because the intervening
arc contains an even input. Thus each marked gap costs more
than log_3 p steps. If m_p counts marked peaks, cyclically
m_p <= n log_2(3)/log_2(p). On an open path add one
uncharged initial mark: m_p <= 1+n log_2(3)/log_2(p).
The same bound holds if some marked peaks are omitted.

The normalized totient loss is
    log_2(q/phi(q)) = sum_(p|q) log_2(p/(p-1))
                    <= sum_(p|q) 2/(p-1).
The inequality uses ln 2>1/2 and ln(1+t)<=t.
For integer j>=1, the number of primes in (2^j,2^(j+1)]
is <=2^(j+1)/j: their product divides the central binomial
coefficient choose(2^(j+1),2^j), which is <=2^(2^(j+1)).
For p in this bin, 2/(p-1)<=2/2^j and log_2 p>j.
Therefore the total loss weighted by m_p over this bin
is <=8n/j^2 cyclically, and <=8n/j^2+4/j on an open path,
using log_2 3<2. In particular for any integer J>=2,

    sum_i sum_(p|q_i, p>2^J) log_2(p/(p-1))
       <= 8n/(J-1)                                    (1)

cyclically, since sum_(j>=J) 1/j^2 <=1/(J-1).
For an open path add 4 sum_(j=J)^B 1/j (empty sum zero),
where B=ceil(log_2 max X_i) suffices. For a FIXED seed
B<=ceil(log_2 X_0)+n, so the boundary is O(log(n+1)).
No prime number theorem or independence is needed. The
same inequality holds for any adaptive S, since deleting
prime terms only decreases the left side.

Consequently total log totient loss is O(n) on cycles
and O(n+log(n+1)) on a fixed open trajectory. Per-step
loss is uniformly approximated by finitely many small
prime divisibility frequencies, with a vanishing tail.
It need not vanish, nor is this a bound per peak when
n/K is unbounded. Combined with the prior A/n=T->infty
and rough log mass/A->1, it gives
    sum_i log_2 phi(q_i)/A -> 1
for fixed S on hypothetical divergent fixed orbits and
high cycles. Height-weighted prime renewal and normalized
totient loss measure genuinely different objects.
No convergence of the finite-prime frequencies is proved.

## 2. Factorization-free order cutoff, amplified by exclusive windows

For L>=1 let M_L=lcm_(1<=h<=L)(2^h-1).
For any odd q, gcd(q,M_L) consists exactly of its prime-power
valuation layers p^a with ord_(p^a)(2)<=L. Indeed such a
prime power divides some 2^h-1 with h<=L iff its order is
at most L. Moreover
    log_2 M_L <= L(L+1)/2.
The Mersenne lcm is classical (see OEIS A034268,
https://oeis.org/A034268); the crude product bound suffices.

For a block of peaks use pairwise coprime exclusive factors
u_i=q_i/gcd(q_i,lcm_(j!=i) q_j) from Growing-peak-overlap.
Then product_i gcd(u_i,M_L) divides M_L. Thus the TOTAL
low-order logarithmic mass of the exclusive factors in
one block is <=L(L+1)/2, NOT this amount per peak.

Partition K starting peaks into b blocks of at most r.
The joint loss of logarithmic height mass from removing
nonexclusive layers and small-order layers is bounded by
the earlier exact overlap/roughness losses plus
    b L(L+1)/2.                                       (2)
Consequently if r=o(sqrt T) and b L^2=o(A), almost all
logarithmic height mass is exclusive and in layers with
order >L. Use balanced consecutive blocks of length r
except possibly the last, 1<=r<=K, so b<=2K/r and
A/K>=2T. It suffices that L=o(sqrt(r T)).
For instance for 0<eta<1/2, where K>=floor(T^(1/2-eta)),
take r=floor(T^(1/2-eta)), L=floor(T^(3/4-eta));
the two losses vanish relative to A. If K is smaller,
choose r<=K and use the exact conditions instead;
no assumption that K grows at a prescribed rate.

Each surviving layer p^a refers to the ORIGINAL exponent
a in u_i, not to the exponent of p in u_i/gcd(u_i,M_L).
For it lambda(p^a)>=ord_(p^a)(2)>L. Adjacent retained
rough gcds divide 2^h_i-1, so their order divides h_i
(and the lcm of all their prime-power orders is paid
by this same h_i). No analogous bound on lambda of a
retained gcd follows solely from ord(2)|h_i.

## 3. Two generators: remove all short multiplicative relations

For integer R>=1 take the lcm M_R* of the positive differences

    |2^max(a,0) 3^max(b,0)-2^max(-a,0) 3^max(-b,0)|

over -R<=a,b<=R, (a,b)!=(0,0). All are nonzero by unique
factorization. Their logarithms are <=R(1+log_2 3)<3R;
thus log_2 M_R* <=3R[(2R+1)^2-1].
For any prime power p^e coprime to 6, the (R+1)-by-(R+1)
grid of units 2^i 3^j, 0<=i,j<=R, is injective modulo p^e
iff p^e does NOT divide M_R*. Indeed grid collisions are
exactly the signed relations in the displayed square.
Hence for a surviving exponent layer the subgroup
<2,3> modulo p^e has >=(R+1)^2 elements. In particular
phi(p^e)>=(R+1)^2 and, since units mod an odd prime power
form a cyclic group, the lcm of the two orders (and the
Carmichael exponent) is >=(R+1)^2.

Again the product of gcd(u_i,M_R*) within each exclusive
block divides M_R*, so the logarithmic mass cost is only
O(b R^3). If r=o(sqrt T) and R=o((rT)^(1/3)) with r<=K,
almost all logarithmic height mass is in exclusive layers
having no such short relation. E.g. if K>=floor(T^(1/2-eta)),
the r above and R=floor(T^(1/2-eta)) work. This is a
stronger description than merely large primes: it
constrains the joint residue group. It does not say that
prime powers are coprime to M_R*, only that the surviving
high valuation layers do not divide it.

## 4. Exact affine return clocks, including the ramified case

A fixed nonempty parity block with at least one even input
has shifted affine map Q X'=P X+C, P=3^s, Q=2^n, C>0.
Consider its modular repetition starting at X=0 mod p^a
for p>=5. Write g=v_p(C). If g>=a, every repetition
returns to zero. Otherwise, with m=a-g, the zero returns
occur at precisely the positive multiples of

    r0 = ord_(p^m)(P/Q),     if p does not divide P-Q;
    r0 = p^m,               if p divides P-Q.

Proof: Q^r X_r=C sum_(j=0)^(r-1) P^(r-1-j)Q^j
mod p^a after starting at zero; Q is a unit.
For p not dividing P-Q, the sum is (P^r-Q^r)/(P-Q),
so the ordinary multiplicative order criterion applies.
For p dividing P-Q, the odd-prime lifting-the-exponent
identity gives valuation v_p(r) for this sum. Hence
exact return clocks for every prime power, not merely
the unramified multiplicative-order case. Repetition here
is an affine modular experiment, not a claim that a
specified repeated block occurs indefinitely on one
integer trajectory. The theorem can certify zero-return
timing whenever the intervening blocks are identical
modulo the relevant prime power.

## 5. Verification, prior work, and limits

[Exact checker](../experiments/totient_order_budget.py).
Executed with Python and SymPy 1.14.0. 1,030 paths, 10,447
starting peaks, 2,569 marked gaps, 8,594 prime-count checks,
6,180 rational-tail checks, 9,182 totient/order checks,
45,910 order-layer checks, 35,172 exclusive-order block
checks, 1,824 joint-relation-grid checks, 4,500 modular
affine clock cases with 308,480 return tests. All passed.
Five varying-seed expanding (h,d)=(1,2) witnesses also
passed; the sole cyclic example is the trivial cycle.
Prime ranges and finite samples are explicitly limited.
The asymptotic claims are deductions, not experiment fits.

Actual prior CI job 152902375217 logs fetched again:
1,219 successful build jobs and 1,517 declarations audited
within the standard allowlist. Compare checkpoint bc13ec4d
to starting branch: no Lean, manuscript, or workflow files
changed. Local lean executable absent; git ls-remote failed
certificate validation. Preserve the existing checkpoint;
no new kernel verification or manuscript changes.

The results use elementary prime spacing, finite group
arithmetic and previous A/n and growing-window conclusions.
They provide necessary constraints, not a drift potential.
In particular lambda can be large on expanding finite
trajectories with varying seeds. The literature search
identified generalized Collatz system order methods and
the classical Mersenne lcm; no novelty or direct
literature implication for scalar Collatz is asserted.

Next investigate the relation lattice of the exact closing
denominator D=2^n-3^s and of prime powers retained at separated
peaks; the long global relation (n,-s) by itself is compatible
with arbitrarily large local orders. Seek a bridge that
forces a SHORT relation at a positive fraction of the
exclusive high-order layers, or a fixed-seed upper bound
on their cumulative group size. Neither scalar question
is closed.
