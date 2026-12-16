"""Exact checks for research/Drop-single-rigidity.md. Python 3.10+, standard library."""
from collections import defaultdict
from fractions import Fraction as F
from math import comb, gcd


Q = 1 << 40
P = 643173071355
MINIMUM = 1 << 71


def log_bounds(x):
    v = F(x-1, x+1)
    lo = 2 * sum(v**i / i for i in range(1, 100, 2))
    return lo, lo + 2*v**101/(101*(1-v*v))


def constants():
    # A < 10/17 for m >= 256 and delta > 1/6.
    assert 769**17 < 2**10 * 512**17
    assert 9**6 > 2**19
    for start in range(3, 256, 2):
        x = start
        for _ in range(1000):
            x = (3*x+1)//2 if x % 2 else x//2
            if x < start:
                break
        assert x < start

    for r in range(4):
        ratio = (F(9, 8)**(r+1) * (1 + F(5, 256)) - F(5, 256))/2
        assert ratio < F(8, 1)/(3 + F(1, 256))**2 < 1
        if r == 0:
            assert ratio*F(769, 512) < 1

    a, A = log_bounds(2)
    b, B = log_bounds(3)
    assert a > F(2, 3)
    assert P < Q*(b/A-1) < Q*(B/a-1) < P+1
    assert gcd(P, Q) == 1 and 1024*(1+F(Q, 2*MINIMUM)) < 2**20
    assert B/a + F(1, 2*MINIMUM) < F(8, 5)
    lo, hi = F(103768467013, 65470613321), F(10439860591, 6586818670)
    assert lo < b/A < B/a + F(1, 2*MINIMUM) < hi
    assert hi.numerator*lo.denominator - hi.denominator*lo.numerator == 1
    assert hi.denominator + lo.denominator > 2**36
    assert 11**50 < 2**173
    for w, cost in ((4, 21), (6, 36)):
        for r in (1, 2):
            assert comb(w + 8*(r+1)//5, r+1) <= cost**r
        assert 2**(5*w + 8*4) < cost**15 and 2**8 < cost**5


def graph(alphabet):
    """Build the suffix automaton for the five forbidden types."""
    digits = range(1, alphabet+1)
    forbidden = {(2, e) for e in digits if e >= 2}
    forbidden.update((1,) + (1, 2)*r + (1, e)
                     for r in range(4) for e in digits if e >= 3)
    prefixes = sorted({w[:j] for w in forbidden for j in range(len(w))})
    index = {w: j for j, w in enumerate(prefixes)}
    edges = defaultdict(list)
    for j, w in enumerate(prefixes):
        for e in digits:
            v = w + (e,)
            if any(v[i:] in forbidden for i in range(len(v))):
                continue
            dest = next(index[v[i:]] for i in range(len(v)+1) if v[i:] in index)
            delta = P - Q*(e-1)
            edges[1, j].append((dest, delta))
            edges[-1, dest].append((j, -delta))
    return len(prefixes), edges


def counts(alphabet, width, n):
    """Count admissible exponent words by splitting at the unique minimum."""
    size, edges = graph(alphabet)
    nodes = range(size)
    paths = {(sign, 0, h, h): 1 for sign in (-1, 1) for h in nodes}
    left = [[int(h == 0) for h in nodes]]
    right = [[1]*size]
    for _ in range(n):
        new = defaultdict(int)
        ll, rr = [0]*size, [0]*size
        for (sign, y, h, old), count in paths.items():
            for dest, delta in edges[sign, old]:
                z = y+delta
                if not 0 <= z < width:
                    continue
                new[sign, z, h, dest] += count
                if sign == 1:
                    rr[h] += count
                elif dest == 0:
                    ll[h] += count
        paths = new
        left.append(ll)
        right.append(rr)
    return [sum(x*y for j in range(k+1) for x, y in zip(left[j], right[k-j]))
            for k in range(n+1)]


def row(R, alphabet, width, n, bits, b, cutoff, growth, C, D, J, t, v):
    assert 3*R*MINIMUM + 1 < 2**(alphabet+1)*MINIMUM
    assert 3*(R-1)*4115 < 2*D**2
    cost = 21 if R == 11 else 36
    assert cost*C < J*growth**2 and C > growth
    A = counts(alphabet, width+2**20, n)
    assert A[n] < growth**n
    assert all(x < C*growth**j for j, x in enumerate(A))
    assert cutoff <= min(n, b-1)
    for j in range(1, cutoff):
        assert (b*A[j] < (b-1-j)*2**bits
                or (b*D*A[j])**2 < (b-1-j)**2 * 3**j)
    assert (growth*(1+J*t))**(b-2) < t*v**(b-2)
    assert v**2 < 3
    assert (b*C*D*v**cutoff)**2 < (b-2)**2 * 3**cutoff
    print(f'R={R}: D + H_{R} > s/{b} for s >= 2^{bits}.')


def check_word(word):
    """Build a rational cycle and test the incidence identities without logs."""
    c, v = 0, 1
    for j, bit in enumerate(word):
        if bit == '1':
            c, v = 3*c + 2**j, 3*v
    den = 2**len(word) - v
    if den <= 0:
        return None
    path, x = [], c
    for bit in word:
        assert x % 2 == int(bit)
        path.append(x)
        x = (3*x+den)//2 if x % 2 else x//2
    assert x == c
    m = min(path)
    if m < 256*den or len(set(path)) < len(path):
        return None
    pos = path.index(m)
    path = path[pos:] + path[:pos+1]
    n = len(word)
    stack, children, prev = [0], {}, {}
    for j in range(1, n+1):
        popped = []
        while path[stack[-1]] > path[j]:
            popped.append(stack.pop())
        if popped:
            children[j] = popped[::-1]
        prev[j] = stack[-1]
        stack.append(j)
    assert stack == [0, n]
    odd = [j for j in range(n) if path[j] % 2]
    assigned = set()
    product = {j: F(1) for j in odd}
    hist = defaultdict(int)
    for y, row_indices in children.items():
        k = len(row_indices)-1
        assert k >= 1 and path[row_indices[-1]] == 2*path[y]
        hist[k] += 1
        inputs = [prev[y]] + row_indices[:-1]
        assert inputs == [prev[j] for j in row_indices]
        for z, numerator, divisor in zip(inputs, row_indices, [y]+row_indices[:-1]):
            product[z] *= F(path[numerator], path[divisor])
        if k == 1:
            assert assigned.isdisjoint(inputs)
            assigned.update(inputs)
    assert all(product[j] == F(path[j+1], path[j]) for j in odd)
    defect = len(odd)-2*hist[1]
    assert 4*hist[2] + 3*hist[3] + 2*hist[4] <= 3*defect
    bits = word[pos:] + word[:pos]
    repeat = bits*2
    hits = set()
    for j in odd:
        w = repeat[j:j+5]
        if w in ('11010', '11100'):
            target = j if w == '11100' else (j+3) % n
            assert target not in assigned and target not in hits
            hits.add(target)
    if not defect:
        h = len(children)-hist[1]
        assert hist[2] == hist[3] == hist[4] == 0
        assert hist[5] >= 6*h-len(odd)//2+1
        assert '110'*5+'0' in repeat
        assert sum(repeat[j:j+3] == '110' for j in odd) >= len(odd)//2 - h
    return defect


def examples():
    word = '110'*7 + ('110'*5+'0')*8
    assert check_word(word) == 0
    tested = 0
    for j in range(len(word)-1):
        if word[j] == word[j+1]:
            continue
        w = word[:j] + word[j:j+2][::-1] + word[j+2:]
        if check_word(w) is not None:
            tested += 1
    assert tested > 50
    print(f'Incidence checks on the extremal rational cycle and {tested} swaps.')


def terminal_arithmetic():
    """Congruences and gap gcd for the five consecutive pair boundaries."""
    coefficients = [8**(5-j)*9**j for j in range(6)]
    assert coefficients[0] == 2**15 and coefficients[-1] == 3**10
    assert all(v % 8 == 0 for v in coefficients[:5])
    assert gcd(*(coefficients[j+1] - coefficients[j] for j in range(4))) == 8
    assert 2*coefficients[0] - coefficients[-1] == 6487
    assert all((3*z+1) % 4 == 2 for z in range(3, 256, 4))
    assert all((3*z+1) % 4 == 0 for z in range(1, 256, 4))
    # Check all odd residues modulo 80 (16 for the 2-part and 5 for the odd part).
    observed = set()
    for t in range(1, 81, 2):
        starts = [v*t - 5 for v in coefficients[:5]]
        y = (coefficients[-1]*t - 5)//2
        assert starts[0] % 65536 == 32763 and all(x % 8 == 3 for x in starts)
        assert (2*y+5) % 3**10 == 0
        for i, x in enumerate(starts):
            target = starts[i+1] if i < 4 else 2*y
            assert (9*x+5) == 8*target
        assert y < starts[0] and starts == sorted(starts)
        g = gcd(*(x-y for x in starts))
        assert g == gcd(8*t, (6487*t-5)//2) == gcd(8, starts[0]-y)*gcd(5, t)
        observed.add(g)
    assert observed == {1, 2, 4, 5, 8, 10, 20, 40}


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    constants()
    examples()
    terminal_arithmetic()
    row(11, 5, (173*Q+49)//50, 256, 36, 200, 170,
        F(155, 100), 15, 249, 132, F(1, 25000), F(1641, 1000))
    row(32, 6, 5*Q, 512, 120, 400, 380,
        F(163, 100), 43, 438, 583, F(1, 230000), F(1686, 1000))
    row(64, 7, 6*Q, 1024, 300, 1000, 800,
        F(168, 100), 111, 624, 1416, F(1, 1400000), F(1707, 1000))
