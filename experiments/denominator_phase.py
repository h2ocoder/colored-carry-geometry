"""Two-sided phase tests on primitive rational returns. No floating point."""
from itertools import combinations
from math import gcd


def check(word):
    s = len(word)
    a = [0]
    C = 0
    for t in word:
        C = 3*C + (1 << a[-1])
        a.append(a[-1] + t)
    n = a[-1]
    D = 2**n - 3**s
    assert D > 0 and n < 2*s
    G = gcd(C, D)
    h = D//G
    y = [C//G]
    for t in word:
        z, rem = divmod(3*y[-1]+h, 1 << t)
        assert not rem and z % 2
        y.append(z)
    assert y.pop() == y[0]
    if len(set(y)) < s:
        return 0
    f = [a[i] - i*n//s for i in range(s)]
    low = min(f)
    f = [v-low for v in f]
    R = max(f)
    assert set(f) == set(range(R+1))
    # H0 = ceil(log2(s*h*2^n/D)). Use beta=19/12 below log2(3).
    H0 = ((s*h*(1 << n)-1)//D).bit_length()
    assert 2**19 < 3**12
    for z, u in zip(y, f):
        assert D*z < s*h*(1 << (n+R-u))
    g = gcd(n, s)
    a.extend(n+x for x in a[1:])
    K = count = 0
    hist = [0]*(R+1)
    A = max(word)
    for ell in range(1, s):
        if ell*n % s != g:
            continue
        count += 1
        d = [a[j+ell]-a[j]-ell*n//s for j in range(s)]
        assert sum(d) == g
        pos = [i for i, v in enumerate(d) if v]
        K += len(pos)
        for j, end in zip(pos, pos[1:]+[s+pos[0]]):
            L = end-j
            u = f[(j+ell) % s]
            hist[u] += 1
            if L >= 2:
                i = (j+1) % s
                r = (end-1) % s
                dx = abs(y[i]-y[(i+ell) % s])
                dy = abs(y[r]-y[(r+ell) % s])
                b = a[end-1]-a[j+1]
                assert dx and dy and dx % (2 << b) == dy % (2*3**(L-2)) == 0
                assert dx*3**(L-2) == dy << b
            assert L <= 2+H0+R-u
            assert 19*(L-2) <= 12*(H0+R-u+A-1)
            assert 19*(L-2-H0) <= 12*R-max(0, 19*u-7*R)
    assert count == g and K >= R*g
    # All increasing nonnegative weights by decomposing into upper tails.
    for u in range(R+1):
        assert sum(hist[u:]) >= g*(R-u)
    assert 2*19**2*s*g*g <= (2*19*12-12**2)*K*K + 2*19*((2+H0)*19+12)*K*g
    assert 2*19*s*g*g <= 12*K*K + 2*(2*19+12*(H0+A))*K*g
    return count


def main():
    total = shifts = 0
    for n in range(4, 19):
        for s in range(n//2+1, n):
            if 2**n < 3**s:
                continue
            # All compositions up to cyclic rotation, with no cap.
            for tail in combinations(range(1, n), s-1):
                starts = (0,)+tail
                word = tuple(b-a for a, b in zip(starts, tail+(n,)))
                if any(word[i:]+word[:i] <= word for i in range(1, s)):
                    continue
                k = check(word)
                assert k
                total += 1
                shifts += k
    print('primitive words through 18 halvings', total, 'shifts', shifts)
    for s, n in [(41, 65), (306, 485), (612, 970)]:
        w = [(i+1)*n//s-i*n//s for i in range(s)]
        w[:2] = reversed(w[:2])
        assert check(w) == gcd(s, n)
    print('three perturbed words passed')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    main()
