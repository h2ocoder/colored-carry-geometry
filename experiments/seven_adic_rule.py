"""Exact finite checks for Seven-adic-rule.md. Python 3.9+."""
from collections import Counter
from itertools import product

BASE = (2, 1, 1, 1)


def affine(row, modulus):
    """Return A,B for the inverse row y -> Ay+B, in order of application."""
    a, b = 1, 0
    inv3 = pow(3, -1, modulus)
    for e in row:
        assert e > 0
        u = pow(2, e, modulus)
        a, b = (u*a*inv3) % modulus, ((u*b-1)*inv3) % modulus
    return a, b


def run(y, row, modulus):
    a, b = affine(row, modulus)
    return (a*y+b) % modulus


def dependencies(keys, rows, levels):
    """Return the first conflicting key level, or None if they all pass."""
    assert len(keys) == len(rows)
    for k in range(levels):
        seen = {}
        for y, row in zip(keys, rows):
            key = y % 7**k
            value = tuple(e % (3*7**(k+1)) for e in row)
            if seen.setdefault(key, value) != value:
                return k
    return None


def modular_tests():
    assert affine(BASE, 7) == (1, 3)
    translations = {}
    for row in product((1, 2, 3), repeat=4):
        a, b = affine(row, 7)
        if a == 1 and b:
            translations[row] = b
    assert Counter(translations.values()) == {1: 5, 2: 3, 3: 3, 4: 3, 5: 5, 6: 3}
    checked = 0
    for base, b in translations.items():
        for level in range(1, 5):
            m = 7**level
            keys, rows = [], []
            y = 0
            for _ in range(m):
                keys.append(y)
                # Different gap rows computed from the key by integer polynomials.
                row = tuple(e+21*(y**2+i*y) for i, e in enumerate(base))
                rows.append(row)
                y = run(y, row, m)
            assert y == 0 and len(set(keys)) == m
            assert dependencies(keys, rows, level) is None
            for k in range(level):
                step = 7**k
                for i, x in enumerate(keys):
                    assert (keys[(i+step) % m]-x-b*step) % (7*step) == 0
            checked += m
    print("Nonzero translations, modular states", len(translations), checked)


def integer_path():
    # Construct an open path using both ternary legality and a residue modulo 7^4.
    h, mod = 343, 7**4
    rows, y = [], 1
    for _ in range(h):
        row = (2+21*int(y % 7 == 4), 1, 1, 1)
        rows.append(row)
        y = run(y, row, mod)
    # Invert the rows mod 3^(4h+1) from a terminal unit, then combine by CRT.
    q, root = 3**(4*h+1), 1
    for row in reversed(rows):
        for e in reversed(row):
            root = (3*root+1)*pow(2, -e, q) % q
    x = root + q*((1-root)*pow(q, -1, 2*mod) % (2*mod))
    keys = []
    for row in rows:
        keys.append(x)
        assert row == (2+21*int(x % 7 == 4), 1, 1, 1)
        for e in row:
            assert x > 0 and x % 2 and x % 3
            x, rem = divmod((x << e)-1, 3)
            assert rem == 0
    assert x > 0 and x % 2 and x % 3
    assert x % mod == y and (x-keys[0]) % mod == 3*h
    assert dependencies(keys, rows, 3) is None and len(set(rows)) == 2
    print("Properly integral odd-to-odd steps in an open path", 4*h)


def sharpness():
    # Without the last level, construct modular closures, not integer cycles.
    count = 0
    for a in range(1, 5):
        h, m = 7**a, 7**(a+5)
        x, keys = 1, [1]
        for _ in range(h-1):
            x = run(x, BASE, m)
            keys.append(x)
        t = 0
        for r in range(a, a+5):
            mod = 7**(r+1)
            candidates = []
            for digit in range(7):
                u = t + digit*7**(r-a)
                last = (2, 1, 1, 1+3*7**(a-1)*u)
                if run(x, last, mod) == 1:
                    candidates.append((u, last))
            assert len(candidates) == 1
            t, row = candidates[0]
            assert t % 7 == 3
            assert dependencies(keys, [BASE]*(h-1)+[row], a) == a-1
            count += 1
    print("Modular closures missing exactly the last required level", count)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    modular_tests()
    integer_path()
    sharpness()
