# Finite prime avoidance at the critical rate

15 December 2026. Paper proof, with exact integer examples in
[finite_prime_avoidance.py](../experiments/finite_prime_avoidance.py).
This is a barrier to deriving forced prime visits from average division
rate alone, not a construction of a divergent integer orbit.

Let M>1 be odd and coprime to 3 and h=ord_M(2). Write
alpha=log_2(3)-1. For the accelerated odd map, all exponents congruent
to 1 modulo h preserve the residue -1 modulo M:
(3(-1)+1)2^(-e)=-1. Thus every prime dividing M is absent.

## 1. Arbitrarily long integer paths above their start

For an arbitrary length s choose cumulative exponents
E_i=i+h floor(i alpha/h), for 0<=i<=s.
Every difference e_i is 1 or 1+h. The homogeneous multipliers
R_i=3^i/2^E_i satisfy 1<R_i<2^h for i>0 (irrationality),
and R_0=1. Their mean E_s/s tends to log_2(3) from below.

With C the affine carry of the word, impose
3^s x_0+C = 2^E_s mod 2^(E_s+1)
and x_0=-1 mod M. Both determine a single class by CRT.
The final quotient is an odd integer; backwards substitution
gives all preceding states odd rationals with odd denominator,
while the forward equations have dyadic denominators. Hence all
are odd integers and all exponents are exact. Take a positive
representative as large as desired. Direct iteration gives
x_i=R_i(x_0+sum_{j<i} 1/(3 R_j)).
Consequently x_0<x_i<2^h(x_0+s/3). For any fixed eta>0
choose x_0>s/(3 eta); the whole path stays between x_0 and
(1+eta)2^h x_0. Every odd state is -1 modulo M.

This works for every finite collection of odd primes, omitting 3
from M since no subsequent odd output of 3x+1 is divisible by 3.
One may also impose x_0=-1 modulo 3 by including it in the CRT
and in h; the same open-path argument works without coprimality
to 3. It does not fix the initial integer as s grows. The scale
of the lift can grow exponentially with s. Nor is the band
narrow uniformly in M.

## 2. Exact rational closure with the same missing primes

Let H be the multiplicative order of 3/2 modulo M. Choose
s=1 mod H, and k=ceil(s alpha/h), so 0<k<=s.
Set e_i=1+h(floor((i+1)k/s)-floor(ik/s)).
Then N=s+hk and 0<Delta=N-s log_2(3)<h. All exponents
still preserve -1 mod M. Let D=2^N-3^s>0 and C be the carry.
Since 2^N=2^s mod M, D=2^s(1-(3/2)^s)=-2^(s-1) mod M,
a unit. The modular fixed point -1 gives C=-D mod M.
The exact rational starting point C/D is positive and has
odd numerator and denominator; its reduced denominator
is coprime to M. Each successive numerator is odd by
backwards substitution from the closing odd numerator and
the dyadic formula, so the e_i are exact in the odd-denominator
rational map. All states reduce to -1 modulo M.

For these balanced words -h<log_2 R_i<h, and
2^(-h)<R_s<1. Closure in the affine identity yields
x_0=R_s/(1-R_s) sum_{j<s}1/(3R_j) > s/(3*2^(2h)).
Every state is greater than s/(3*2^(3h)).
Thus arbitrarily large real minima, exact rational closure,
near-critical average halvings and complete avoidance of
the selected primes coexist. This asserts rational closure,
not integer closure; the tested examples have nonunit reduced
denominators. A fixed finite prime reward which vanishes on
units cannot exclude these rational examples. It does not
follow that all finite modular observables fail, or that
an actual infinite integer path avoids these primes.

Observed output:
    modulus, two-order, ratio-order: 1705 20 30
    s,N,max e, denominator bits,min,spread: (31, 51, 21, 51, 0.3779825368606193, 699049.78479171)
    s,N,max e, denominator bits,min,spread: (301, 481, 21, 481, 2.297251427148073, 1037863.5548237982)
    s,N,max e, denominator bits,min,spread: (3001, 4761, 21, 4761, 22.884150387494344, 1047883.738189864)
    1000 strictly above-start odd steps, same residue -1, total halvings: 1580

The minima and spread in the output are displayed as floats; all
divisibility, parity, closure, and open-path inequalities are
checked with exact integers or fractions. No formal verification
or literature priority is claimed. Future work should charge
the large exponents and size of the least lift jointly, rather
than assume a finite list of prime returns must occur. The
coherent valley and upper-exit problems remain open.
