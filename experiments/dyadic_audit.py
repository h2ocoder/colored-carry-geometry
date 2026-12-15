"""Independent exhaustive check of the unsigned-gap observation theorem.

Each modular input class is represented by a positive numerator x for
the fixed odd parameter q. The numerator need not be in lowest terms.
Use Python 3.9 or newer, with assertions enabled.
"""
from collections import defaultdict, Counter


def trace(x, k, length, q=1):
    packed = 0
    for _ in range(length):
        y = x//2 if x%2 == 0 else (3*x+q)//2
        gap = abs(y-x)
        packed = (packed << k) | (gap % (1 << k))
        x = y
    return packed


def census(k, length, q):
    n = 1 << (k + length)
    r = n//4
    classes = defaultdict(list)
    for x in range(1, n+1):
        word = trace(x, k, length, q)
        assert word == trace(x+n, k, length, q)
        classes[word].append(x)

    sharp = k >= 3 and length >= 2
    expected = Counter({2: 8, 1: n-16}) if sharp else Counter({2: n//2})
    assert Counter(map(len, classes.values())) == expected
    exceptional = {s % r for s in (-q, 0, q, 2*q)}
    pairs = set()
    for group in classes.values():
        if len(group) == 2:
            assert group[0]%2 != group[1]%2
            even, odd = sorted(group, key=lambda x: x%2)
            pairs.add((even % n, odd % n))
        for x in group:
            assert (len(group) == 2) == (not sharp or x%r in exceptional)
    if sharp:
        sign = (-1)**(length-1)
        assert pairs == {((2*c+j*r)%n, (2*c-q+sign*j*r)%n)
                         for c in (0, q) for j in range(4)}
        if q == 1:
            first = r if length%2 == 1 else 2*r
            collisions = [group for group in classes.values()
                          if len(group) == 2 and group != [1, 2]]
            assert min(collisions, key=max) == [first-1, first]
    return n


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    count = grids = 0
    for k in range(1, 9):
        for length in range(1, 14):
            if k + length > 15:
                continue
            for q in (1, 3, 5, 23, 101):
                count += census(k, length, q)
                grids += 1
    print('class checks', count, 'grids', grids)
