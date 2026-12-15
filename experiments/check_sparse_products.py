"""Audit sparse_products_results.txt with Python 3.9+ and assertions enabled.

A separate recursion with direct modular exponentiation checks all maxima
through weight four. Each attaining exponent is also replayed independently,
including higher weights. The full upper bound uses sparse_products.cpp.
"""
from pathlib import Path


def crossing(a, b, precision):
    """Replay one step at a time using exact modular exponentiation."""
    mod = 1 << precision
    x = pow(3, a, mod) * pow(5, b, mod) % mod
    scale = 1
    constant = 0
    for i in range(precision):
        if x & 1:
            scale *= 3
            constant = 3*constant+(1 << i)
            x = 3*x+1
        x >>= 1
        if scale < 2 << i:
            if a > 0 and b > 0 and a+b <= i:
                assert constant < ((2 << i)-scale)*3**a*5**b
            assert constant < 3**(i+1)
            return i+1
    raise AssertionError('Increase precision')


def small_check(limit):
    """Combine all active coordinates at a bit position in a single step.

    The threshold t-2 is sufficient here. If a bit above t-2 is added
    then its final coordinate has value >=2^(t-2)>=t because t>=4.
    """
    maxima = {(i, j): 0 for i in range(1, limit) for j in range(1, limit-i+1)}

    def visit(a, b, wa, wb, last_a, last_b):
        need_a = wa+int(a <= 0)
        need_b = wb+int(b <= 0)
        if need_a+need_b > limit:
            return
        t = crossing(a, b, 512)
        for pair in maxima:
            if pair[0] >= need_a and pair[1] >= need_b:
                maxima[pair] = max(maxima[pair], t)
        if wa+wb >= limit:
            return
        for h in range(max(last_a, last_b)+1, t-1):
            for da in ((0, 1, -1) if h >= last_a+2 else (0,)):
                for db in ((0, 1, -1) if h >= last_b+2 else (0,)):
                    if da or db:
                        visit(a+(da << h), b+(db << h), wa+abs(da), wb+abs(db),
                              h if da else last_a, h if db else last_b)

    for a in (1, -1):
        for b in (-1, 0, 1):
            visit(a, b, 1, abs(b), 0, 0 if b else -2)
    return maxima


def value(terms, budget):
    assert 0 < len(terms) <= budget
    assert all(s.startswith(('+2^', '-2^')) for s in terms)
    bits = [int(s[3:]) for s in terms]
    assert all(j >= i+2 for i, j in zip(bits, bits[1:]))
    result = sum((1 if s[0] == '+' else -1) << bit for s, bit in zip(terms, bits))
    assert result > 0
    return result


def verify():
    path = Path(__file__).with_name('sparse_products_results.txt')
    lines = path.read_text().splitlines()
    limit = int(lines[0].split()[4])
    assert sum(map(int, lines[1].split()[1:])) == int(lines[2].split()[1])
    records = {}
    for line in lines[3:-1]:
        row = line.split()
        assert row[0] == 'weights' and row[3] == 'maximum' and row[5] == 'a'
        u, v = map(int, row[1:3])
        t = int(row[4])
        k = row.index('b')
        a = value(row[6:k], u)
        b = value(row[k+1:], v)
        assert crossing(a, b, t) == t
        records[u, v] = t
    assert set(records) == {(i, j) for i in range(1, limit) for j in range(1, limit-i+1)}
    assert max(records.values()) == int(lines[-1].split()[1])
    small = small_check(4)
    assert all(records[pair] == t for pair, t in small.items())
    print(f'Checked {len(records)} witnesses and {len(small)} upper bounds.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    verify()
