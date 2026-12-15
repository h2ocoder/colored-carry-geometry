"""Exact numerical checks for Renyi-bound.md, using integers and rational numbers."""
from fractions import Fraction as Q


def check():
    alpha = Q(93,100)
    lo_a, hi_a = Q('3.63007'), Q('3.63008')
    lo_b, hi_b = Q('5.29274'), Q('5.29275')
    assert lo_a**100 < 4**93 < hi_a**100
    assert lo_b**100 < 6**93 < hi_b**100
    # (t+1)[(4-a)(t^2+t+1)+(3a-2b)t] <= (14/93)D(t),
    # D(t)=4+3at+2bt^2+at^3. Check coefficientwise, starting at t^0.
    edge, middle = 4-lo_a, 8+hi_a-2*lo_b
    lhs = [edge, middle, middle, edge]
    rhs = [4, 3*lo_a, 2*lo_b, lo_a]
    assert all(v < Q(14,93)*w for v,w in zip(lhs,rhs))
    # Binomial count entropy at p=1/2.
    cap = Q('2.047')
    exponent = 4*alpha + (1-alpha)*cap
    q = 2 + 2*hi_a + hi_b
    assert q.numerator**exponent.denominator < (q.denominator**exponent.denominator << exponent.numerator)
    print('Coefficientwise derivative bound checked, H_0.93(Bin(4,1/2)) < 2.047 bits')
    delta = Q('0.0011')
    h = cap + alpha*delta/(1-alpha)
    assert h < Q('2.061615')
    assert (4-h)*60/delta < 105731
    print('Good coordinate bound', h, 'bits, net wringing cost below 105731 bits')
    # Example including additive error in the count of variable times.
    def margin(L):
        V = Q('0.37521') * (Q('5.13')*L + 13) + 1000
        return 4*L - h*V - (4-h)*60/delta
    assert margin(4000001)>margin(4000000)>19000
    print('At L >= 4000000, slack exceeds 19000 bits for V <= 0.37521*(5.13*L+13)+1000')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    check()
