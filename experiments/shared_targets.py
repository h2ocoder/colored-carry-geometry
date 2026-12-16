"""Exact checks for Shared-targets.md. Python 3.10+, standard library."""
from fractions import Fraction as F
from math import comb
from inverse_layers import layer, unit_tree_bound, step
from reverse_anchor import N, S, logs


def witness():
    # Separate branch caps, followed by a common choice of the next digit.
    first = unit_tree_bound(5, 2)
    second = unit_tree_bound(3, 2)
    rows = []
    for r in range(3):
        m = 5 + 9*r
        a, b = (8*m-1)//3 % 9, (32*m-1)//3 % 9
        rows.append((a, b, first[a], second[b]))
    assert rows == [(4, 8, 5, 4), (1, 5, 6, 2), (7, 2, 2, 4)]
    separate = 1+max(row[2] for row in rows)+max(row[3] for row in rows)
    common = 1+max(row[2]+row[3] for row in rows)
    assert separate == unit_tree_bound(8, 2)[5] == 11 and common == 10
    # Exhaust one full period for the unit test. Every path uses at most five O.
    attained = [0, 0]
    for m in range(23, 23+4*3**6, 36):
        paths = list(layer(m, 8, minimum=True))
        a = sum(w.startswith("DDO") for _, w in paths)
        b = sum(w.startswith("DDDDO") for _, w in paths)
        row = rows[(m-5)//9 % 3]
        assert a <= row[2] and b <= row[3] and a+b+1 == len(paths)
        attained[0] = max(attained[0], a)
        attained[1] = max(attained[1], b)
        for x, w in paths:
            assert w.count("O") <= 5
            for _ in range(8):
                assert x > m and x % 3
                x = step(x)
            assert x == m
    assert attained == [6, 4]
    assert sorted(x for x, _ in layer(167, 8, minimum=True)) == [
        175, 526, 527, 1580, 1582, 4744, 4748, 14240, 14248, 42752]
    v = 167
    for _ in range(29):
        v = step(v)
    assert v == 122
    print("Branch rows", rows, "separate", separate, "common", common)


def check_parity_grid():
    # For odd x, record the k parities AFTER the initial odd step.
    total = 0
    for k in range(1, 15):
        hist = [0]*(1 << k)
        for x in range(1, 3*(1 << (k+1)), 2):
            if x % 3 == 0:
                continue
            bits = 0
            for _ in range(k):
                x = step(x)
                bits = 2*bits+(x % 2)
            hist[bits] += 1
            total += 1
        assert min(hist) == max(hist) == 2
        for j in range(1, k+1):
            assert sum(v for b,v in enumerate(hist) if b.bit_count() >= j) == (
                2*sum(comb(k, r) for r in range(j, k+1)))
    print("Independent parity-grid checks", total)


def bound():
    # The strict contraction comparison for every k, including the infinite tail.
    L = 3*2**123
    assert 3+F(1,L) < F(30001,10000)
    assert 30001**6309 < 2**10000 * 10000**6309
    # A Pascal row is an independent check on the closed binomial sums.
    part, row = F(0), [1]
    for k in range(1, 513):
        row = [1]+[a+b for a,b in zip(row,row[1:])]+[1]
        if k < 123:
            continue
        j = 6309*k//10000
        count = 2*sum(row[j:])
        assert count == 2*sum(comb(k,r) for r in range(j,k+1))
        part += F(count, 9*2**k)
    assert part < F(187458,10**7)
    # t = 5/3, beta = (4/3) / t**0.63.
    a = F(967, 1000)
    assert F(4,3)**100 < F(5,3)**63 * a**100
    tail = F(10,27)*a**513/(1-a)
    assert tail < F(4,10**7)
    assert part+tail < F(18747,10**6) < F(3,160)
    print("Upper bound on total log gap, millionths rounded up",
          1+(10**6*(part+tail))//1)
    # Example clock from Reverse-anchor.md. Natural logarithms are enclosed.
    lo2, hi2 = logs(3)
    lo3, hi3 = logs(2)
    lower, upper = F(8653,10**42), F(8654,10**42)
    assert lower < N*lo2-S*hi3 < N*hi2-S*lo3 < upper < F(1,3*L+1)
    assert (part+tail)/lower < 217*10**34
    print("Cycle count at example clock strictly below", 217*10**34)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    witness()
    check_parity_grid()
    bound()
