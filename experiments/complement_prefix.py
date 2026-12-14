"""Exact finite tests of complementary parity and expanding-line prefixes."""
from fractions import Fraction
from itertools import permutations, product
import json


def scalar(x, q):
    return (3*x+q)//2 if x % 2 else x//2


def line(a, length):
    states = [a]
    for _ in range(length):
        a = (3*a+a % 2)//2
        states.append(a)
    return states


def closest(bits, q):
    """Pull back endpoint zero, reducing at each step to the required depth."""
    residue, modulus = 0, 1
    for bit in reversed(bits):
        modulus *= 2
        residue = ((2*residue-q)*pow(3, -1, modulus) if bit else 2*residue) % modulus
    x = min((residue, residue-modulus), key=abs)
    result = [x]
    for bit in bits:
        assert x % 2 == bit
        x = scalar(x, q)
        result.append(x)
    return result


def correction(q, m):
    result = Fraction(1)
    for i in range(m):
        minimum = 2*(i//2)+1
        result *= 1+Fraction(q, 3*minimum)
    return result


def verify_prefixes():
    checked = 0
    sample = []
    for a, length in product(range(1, 17), range(1, 65)):
        states = line(a, length)
        bits = [x % 2 for x in states[:-1]]
        admissible = [j for j in range(1, length+1)
                      if 2**(length-j) > states[j]-a]
        if not admissible:
            continue
        m = max(admissible)
        candidates = {}
        for flip, q in product((0, 1), (1, 3, 5, 7, 9)):
            orbit = closest([b ^ flip for b in bits], q)
            assert len(set(orbit[:m+1])) == m+1
            assert all(orbit[:m])
            candidates[flip, q] = (orbit, correction(q, m-1))
        for q, r in product((1, 3, 5, 7, 9), repeat=2):
            x, b = candidates[0, q]
            y, c = candidates[1, r]
            lower = Fraction(4, 3)**(m-1)/(b*c)
            assert m-1 < 60*max(abs(x[0]), abs(y[0]), q, r)
            assert abs(x[0]*y[0]) >= abs(x[m-1]*y[m-1])*lower
            checked += 1
            if a == q == r == 1 and length in (8, 16, 32, 64):
                sample.append(dict(length=length, m=m, x=x[0], y=y[0],
                                   product_lower_ceiling=-(-lower.numerator//lower.denominator)))
    return dict(tests=checked, integer_sample=sample)


def symbols(z, length):
    a, b = z
    for _ in range(length):
        c = a % 2 + 2*(b % 2)
        yield c
        u, v = ((0, 0), (1, 0), (0, 1), (-1, -1))[c]
        k = 3 if c else 1
        a, b = (k*a+u)//2, (k*b+v)//2


def witnesses():
    roots = ((0, 0), (1, 0), (0, 1), (-1, -1))
    count = 0
    for p in permutations(range(4)):
        if p[0] == 0:
            continue
        c = p.index(0)
        for e in {1, 2, 3}-{c}:
            for a in range(1, 17):
                def word(i, j):
                    z = tuple(a*x-(a+1)*y for x, y in zip(roots[i], roots[j]))
                    return [p[s] for s in symbols(z, 64)]
                left, right = word(c, e), word(e, c)
                for u, v, t in zip(left, right, line(a, 64)):
                    assert {u, v} == {0, p[e]}
                    assert (v != 0) == bool(t % 2)
                count += 1
    return count


def counterexamples():
    # Search positive pairs in order of increasing sum.
    failures = {}
    for total in range(2, 100):
        for x in range(1, total):
            y = total-x
            if x % 2 == y % 2:
                continue
            for q, r in ((1, 1), (3, 1)):
                after = scalar(x, q)*scalar(y, r)
                if after >= x*y:
                    failures.setdefault(f"no_strict_drop_q{q}_r{r}", [x, y, after])
    # A parity prefix of the line can match a repeating scalar orbit.
    for length in range(1, 65):
        bits = [x % 2 for x in line(1, length)[:-1]]
        for flip in (0, 1):
            path = closest([b ^ flip for b in bits], 1)
            if len(set(path[:-1])) < length:
                failures.setdefault("repeat_before_end", [length, flip, path])
    return failures


if __name__ == "__main__":
    print(json.dumps(dict(line_pairs=witnesses(), prefixes=verify_prefixes(),
                          counterexamples=counterexamples()), indent=2))
