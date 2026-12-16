"""Integer and rational checks for research/Cycle-self-overlap.md."""
from fractions import Fraction as F

from cycle_product_band import continued_fraction


def coefficients():
    # Bounds on alpha=log_2(3) and beta=alpha-1.
    assert 2**316 < 3**200 < 2**317
    lo, hi = F(58,100), F(117,200)
    assert hi/(1+hi) < F(370,1000)
    c = F(1,200)
    inv = 1/(1+hi)
    assert (2-inv-inv**2)*(1+c/lo) < 1-F(3,1000)
    assert (2*hi+hi**2+(4+2*hi)*c
            +(4+4*hi+2*hi**2)/1000 < 1+lo)
    # m < 4115 s^2 from the continued fraction certificate.
    assert 4115*2**58 < 2**71 and 4115 < 2**13
    for j in range(29,16385):
        assert 200*(15+2*j) < 1 << j


def step(x, odd_only):
    """A shortened decision, or the complete odd-to-odd step."""
    if odd_only:
        assert x % 2
        z = 3*x+1
        e = (z & -z).bit_length()-1
        return z >> e,e
    return ((3*x+1) if x%2 else x)//2,x%2


def differences(odd_only):
    # Compare two shifts on the same actual path. The trajectory tests are
    # independent checks of the formulas, not inputs to the cycle theorem.
    pairs = longest = 0
    for start in (7,27,97,871,6171,2**71-1):
        path, symbols = [start], []
        while path[-1] != 1 and len(symbols) < 128:
            z,digit = step(path[-1],odd_only)
            path.append(z)
            symbols.append(digit)
        for j in range(1,len(symbols)):
            for i in range(j):
                length = exponent = odd = 0
                delta = path[j]-path[i]
                assert delta
                while (j+length < len(symbols)
                       and symbols[i+length] == symbols[j+length]):
                    digit = symbols[i+length]
                    exponent += digit if odd_only else 1
                    odd += 1 if odd_only else digit
                    length += 1
                    gap = path[j+length]-path[i+length]
                    assert gap << exponent == delta*3**odd
                    assert delta % (1 << (exponent+int(odd_only))) == 0
                if length:
                    pairs += 1
                    longest = max(longest,length)
    assert longest >= 60
    print('Odd exponents' if odd_only else 'Shortened parities',
          'matching pairs',pairs,'longest overlap',longest)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    continued_fraction()
    coefficients()
    differences(True)
    differences(False)
