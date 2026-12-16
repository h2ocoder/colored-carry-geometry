"""Exact checks for Drop-landing-tree.md. Python 3.10+, standard library."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import gcd

MINIMUM = 1 << 37
S, N = 72_057_431_991, 114_208_327_604


def log_interval(x):
    u = F(x-1, x+1)
    lo = 2*sum(u**j/j for j in range(1, 160, 2))
    return lo, lo + 2*u**161/(161*(1-u*u))


def constants():
    l2, u2 = log_interval(2)
    l3, u3 = log_interval(3)
    a, b = l3/u2, u3/l2
    assert F(11, 7)**3 < 4 and a-F(3, 2) > F('0.0849625')
    assert 2*l2 > 1 and 4*l2 > F('1.6')
    rate = F('0.136')
    cost = F('5.651')
    upper = [1, F('1.75001'), F('2.31251')]
    rho = F(3, 4)+F(1, 4*MINIMUM)
    assert (F(3, 4)**3)*2 < 1 and F(9, 16)*F(27, 16) < 1
    assert all(sum(rho**i for i in range(k+1)) <= upper[k] for k in range(3))
    assert rate*13 > upper[1] and rate*8 + F('1.25') > upper[2]
    psi1 = 8*(F(1, 2)+F('0.75001')/3)-F('1.6')
    assert psi1 < F('4.40003') and psi1 + F('1.25') < cost
    for d in range(1, 13):
        n = (3**d).bit_length()-1
        lo, hi = d*a-n, d*b-n
        assert 0 < lo < hi and hi+F(d, 2*MINIMUM) < 1
        factor = F(3**d, 2**n)
        for g in (F(1, 2), upper[1]):
            assert rate*d+(8*factor-9)*g-F('1.6')*hi > F('0.00011')
        if d <= 7:
            assert (upper[min(d-1, 2)]-rate*d-8*(factor/2-F(1, 2))
                    +F('1.6')*hi < F('1.25'))
    p, q = 301994, 190537
    eps = F(1, 10**6)
    assert gcd(p, q) == 1
    assert max(abs(q*a-p), abs(q*b-p)) + F(q, 2*MINIMUM) < eps
    # e^t <= 1/(1-t) and 1-e^-x >= x-x^2/2.
    t, x = 2*eps*u2, l2/q
    bound = F('0.72136')
    assert 0 < t < 1 and 0 < x < 1
    assert 1/((1-t)*2*q*(x-x*x/2)) < bound
    assert bound+rate == F('0.85736')
    floor = F('0.54174')
    assert 3*(1 << 71)*(N*l2-S*u3) > floor*S
    assert (2*floor-bound-rate)*S > cost*S/25
    assert S//25+1 == 2_882_297_280
    print('31 potential inequalities, phase grid and period constants passed.')


def check_tree(path, cyclic, denominator=1):
    """Use occurrence indices. All values are scaled by one odd denominator."""
    m = path[0]
    assert m % 2 and m >= 7*denominator and denominator % 2
    assert all(v > m for v in path[1:-1]) and path[-1] <= m
    assert (path[-1] == m) == cyclic
    assert len(set(path[:-1])) == len(path)-1
    n = len(path)-1
    s = sum(x % 2 for x in path[:-1])
    t = n-s
    # First smaller to the right, including even starts in the tree.
    children = defaultdict(list)
    stack = []
    for j, v in enumerate(path):
        while stack and path[stack[-1]] > v:
            children[j].append(stack.pop())
        stack.append(j)
    assert stack == ([0, n] if cyclic else [n])
    assert set(children) == {j+1 for j, v in enumerate(path[:-1]) if v % 2 == 0}
    # Most recent smaller to the left, treating the initial minimum as sentinel.
    stack, prev = [0], [0]
    for j in range(1, n):
        while path[stack[-1]] > path[j]:
            stack.pop()
        prev.append(stack[-1])
        stack.append(j)
    prev.append(0)
    assignments = set()
    singles = excess = 0
    for j, indices in children.items():
        v = list(reversed(indices))
        assert v[-1] == j-1 and path[v[-1]] == 2*path[j]
        assert len(v) >= 2 and all(path[i] % 2 for i in v[:-1])
        assert all(path[i] < path[l] for i, l in zip(v, v[1:]))
        excess += len(v)-2
        singles += len(v) == 2
        if j == n and not cyclic:
            continue
        assert [prev[i] for i in v] == [prev[j]] + v[:-1]
        if len(v) == 2:
            for i in v:
                z = prev[i]
                assert path[z] % 2 and z not in assignments
                assignments.add(z)
                assert path[i]*(3*m+denominator) >= path[z]*4*m
    assert len(children) == t and excess == s-t-int(cyclic)
    assert singles <= s//2+int(not cyclic)
    return singles, len(children)-singles


def finite():
    tested = 0
    for x in range(7, 20001, 2):
        path = [x]
        for _ in range(1000):
            z = path[-1]
            path.append((3*z+1)//2 if z % 2 else z//2)
            if path[-1] < x:
                break
        assert path[-1] < x
        check_tree(path, False)
        tested += 1
    print(f'Finite first drops checked: {tested:,}.')


def rational_cycle(word):
    """Odd-denominator positive cycle specified by one shortened word."""
    c, v = 0, 1
    for i, b in enumerate(word):
        if b == '1':
            c = 3*c+2**i
            v *= 3
    den = 2**len(word)-v
    if den <= 0:
        return None
    x, path = c, []
    for b in word:
        assert x % 2 == int(b)
        path.append(x)
        x = (3*x+den)//2 if b == '1' else x//2
    assert x == c
    if min(path) < 7*den or len(set(path)) < len(word):
        return None
    pos = path.index(min(path))
    return path[pos:]+path[:pos+1], den


def cycles():
    tested = 0
    for s in range(3, 12):
        n = (3**s).bit_length()
        for ones in combinations(range(1, n), s-1):
            word = ['0']*n
            for j in (0,)+ones:
                word[j] = '1'
            if any(''.join(word[j:]+word[:j]) > ''.join(word) for j in ones):
                continue
            r = rational_cycle(word)
            if r:
                check_tree(r[0], True, r[1])
                tested += 1
    assert tested > 10
    sharp = 0
    for n in range(6, 128):
        for b in range(1, (n-1)//5+1):
            if 9**n >= 2**(3*n+b):
                continue
            word = '110'*(n-5*b)+('110'*4+'1100')*b
            path, den = rational_cycle(word)
            assert check_tree(path, True, den) == (n, b)
            sharp += 1
    print(f'Rational cycles checked: {tested:,} plus {sharp} sharpness examples.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    constants()
    finite()
    cycles()
