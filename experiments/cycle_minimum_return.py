"""Exact examples for research/Cycle-minimum-return.md. No cycle search."""
from fractions import Fraction as F
from math import gcd


def floor_rho(times):
    # rho = log2(3/2)
    return (3**times).bit_length()-1-times


def exponents(s):
    n = 1 + floor_rho(s)
    assert s >= 24 and 2**(32*(s+n)) < 2 * 3**(32*s)
    word = [1+floor_rho(i+1)-floor_rho(i) for i in range(s-3)]
    assert word[15:17] == [2, 1]
    word[15:17] = [1, 2]
    word.extend((1, 1, 3))
    assert sum(word) == s+n
    return word


def affine(word):
    C, shift = 0, 0
    for e in word:
        C = 3*C + (1 << shift)
        shift += e
    return C, shift


def residue(f, modulus):
    return f.numerator*pow(f.denominator, -1, modulus) % modulus


def segment(m, word):
    s = len(word)
    x = {0: m}
    for j, e in enumerate(word):
        x[j+1] = (3*x[j]+1)/(1 << e)
    for j in range(-1, -s, -1):
        x[j] = ((1 << word[j])*x[j+1]-1)/3
    assert all(gcd(v.numerator*v.denominator, 6) == 1 for v in x.values())
    assert all(x[j] > m for j in range(1-s, s) if j)
    assert max(x.values()) == x[-1] == (8*m-1)/3
    assert x[-2] == (16*m-5)/9
    assert [residue(x[i], 192) for i in (-2, 0, 4, 12)] == [83, 59, 43, 91]
    assert residue(m, 27) == 20
    assert residue(x[-2]-m*x[4]*x[12], 192) == 0
    assert residue(x[-2]-m**7, 192) == 0
    assert all(residue(x[i+2],3) == 1 for i in (0, 4, 12))
    assert residue(x[0], 3) == 2
    return x


def lifted_power(m, z, ell, k):
    # Lift the exponent separately at the two primes.
    a = 7
    for i in range(6, ell):
        if (pow(m, a, 2**(i+1))-z) % 2**(i+1):
            a += 2**(i-2)
    for j in range(1, k):
        a = next(b for b in (a+h*2**(ell-2)*3**(j-1) for h in range(3))
                 if (pow(m, b, 3**(j+1))-z) % 3**(j+1) == 0)
    modulus = 2**ell*3**k
    assert a % 16 == 7 and (pow(m, a, modulus)-z) % modulus == 0
    return a


def check(s):
    word = exponents(s)
    C, N = affine(word)
    y = F(C, 2**N-3**s)
    r = segment(y, word)
    assert y == r[s] and y.denominator > 1
    assert len(set(r[j] for j in range(s))) == s
    modulus = 2**(N+6)*3**(s+1)
    m = F(residue(y, modulus)+modulus*(1+int(y)))
    x = segment(m, word)
    assert all(v.denominator == 1 for v in x.values())
    assert all(residue(x[j]-r[j],192) == 0 for j in x)
    assert x[s] < m and len(set(x.values())) == len(x)
    assert 0 < (m-x[s])/m < F(2**N-3**s,2**N)
    lifted_power(int(m), int(x[-2]), 96, 48)
    print("odd steps",s,"halvings",N,"integer bits",int(m).bit_length(),
          "relative undershoot < 1/"+str(int(m/(m-x[s]))))


def small_example():
    """The two consecutive four-step segments in Cycle-bridge-results.md."""
    def step(x):
        return (3*x+1)//2 if x % 2 else x//2

    a,b,power=155,275,155**15
    assert a==5*31 and b==25*11 and b%192==power%192==83
    assert a%27==20 and a%8==3
    for i,delta in enumerate([4,6,9,20,10]):
        assert (power-b)%31==delta
        assert b==[275,413,620,310,155][i]
        assert a==[155,233,350,175,263][i]
        assert (b-power)%(1<<(6-i))==0
        if i<4:
            b,power=step(b),step(power)
            a=step(a)
    for i in range(5,41):
        a=step(a)
        assert a>155 if i<40 else a==122


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    assert (3**16)**32*2 < 2**(32*(16+9-1))*F(8,3)**32
    assert (F(3,2)**3)**32 * 2 < 4**32
    small_example()
    for size in (41, 94, 306):
        check(size)
