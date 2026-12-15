"""Exact checks for Cyclic-weights.md. Run odd_density.py for the base lemma."""
from fractions import Fraction as F

from odd_density import M, N, S, SCALE, L2, OLD, check_inputs, counts, slope, census

K = 65
G = (0, 2, 6, 10)
CAP = F('0.127')


def weight(t, factor, shift):
    # Lower bound for 3^(1-theta) using the right edge of one cell.
    c = F(2)**t * F(3)**(-(t*S//N)) * (1-F(1,10**36))
    assert F(99,100) <= c <= F(3)
    adjusted = c*factor - F(shift,K)
    assert adjusted > 0
    v = adjusted*F(693147,1000000)
    total = term = F(1)
    for i in range(1,13):
        term *= v/i
        total += term
    # The reciprocal of a positive partial exponential sum is an upper bound.
    return (SCALE*total.denominator+total.numerator-1)//total.numerator


def transfer(ratio, logmass):
    # Rational indices only order the cuts. The actual cut heights are
    # exact rational powers, since 3^(j log_3 2) = 2^j.
    phases = {j*S % N:j for j in range(K+1)}
    cuts = sorted(list(phases)+[N])
    assert len(cuts) == K+2
    def height(cut):
        if cut == N:
            return F(3)
        j = phases[cut]
        return F(2**j,3**(j*S//N))
    # Charge 2/3 at shell 1 and shells >= 4. Charge the full cost at 2 and 3.
    costs = ((F(2,3),G[1]), (F(8,9),G[2]), (F(26,27),G[3]), (F(2,3),0))
    weights = {d:tuple(weight(d, c, g) for c,g in costs) for d in range(-K,K)}
    mass = 0
    for l,u in zip(cuts,cuts[1:]):
        j = phases[u%N]
        width = height(u)-height(l)
        assert width > 0
        mult = [1+(ratio*M*3**h*width)//2**K for h in range(4)]
        # All the lifts lie in a progression of step 2^K, and no cycle input
        # is divisible by 3. Apply an initial factor 2^(-G[h]) to each lift.
        v = [(SCALE >> G[h])*(x-x//3) for h,x in enumerate(mult)]
        for t in range(K):
            lower, upper = (l-t*S) % N, (u-t*S) % N or N
            assert upper-lower == u-l and not lower < S < upper
            w = weights[t-j]
            for h in range(1, len(v)):
                factor = w[min(h,4)-1]
                v[h] = (v[h]*factor+SCALE-1)//SCALE
            if lower < S:
                v = [a+b for a,b in zip(v, v[1:]+[0])]
            else:
                v = [a+b for a,b in zip([0]+v, v+[0])]
        mass += sum(v)
    assert mass**logmass.denominator < SCALE**logmass.denominator * 2**logmass.numerator
    print("66 cells, 65 steps, m/M <", ratio, "upper mass times 2^256 =",mass)
    return mass


def bound(logn, logmass, minimum_period):
    bad = 4*(K+1)*(54*K+2)
    assert minimum_period**logn.denominator > 2**logn.numerator
    assert F(K,3*M) < F(1,10**12)
    b = (logn-logmass)/K
    cost = b+F(3,2*K)
    assert cost < F(26,81)
    loss = (1-F(1,10**12))*(b-cost*F(bad,minimum_period))
    return (F('1.8205')-loss)/12


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    check_inputs()
    assert F('0.693147') < L2
    assert F(max(G),K) < F(2,3)
    assert slope(1,1)[1] < CAP and slope(16,15)[0] > CAP
    assert OLD/CAP < F(6,5)
    assert counts(17,16)[0] == 1837773102255
    n0 = counts(16,15)[0]
    assert n0 == 1723564774651
    transfer(F(6,5),F('21.50'))
    assert bound(F('40.64'),F('21.50'),n0) < F('0.128')
    assert F('0.128')/CAP < F('1.01')
    transfer(F('1.01'),F('21.35'))
    assert bound(F('40.64'),F('21.35'),n0) < CAP
    print("Verified scaled gap cap",CAP,"given the base lemma.")
    transfer(F(2384,2048),F('21.47'))
    assert bound(F('36.73'),F('21.47'),counts(1,1)[0])/slope(1,1)[0] < F(2376,2048)
    print("At the first surviving odd fraction, m < 2376 * 2^60")
    assert census(2**40,CAP)[:2] == (34,30)
    assert census(2**41,CAP)[:2] == (141,119)
