"""Joint ternary endpoint capacities. Run from repo root with python3."""
from fractions import Fraction as Q
from floor_conditioned_budget import thresholds, step, count


def weights(h, need):
    # Least positive offset d=k-K+1 satisfying every prefix floor.
    levels = [0]*(h+1)
    for i in range(1,h+1):
        levels[need[i]] = i
    groups = {}
    delta = [[0]*(h+1) for _ in range(h+1)]

    def visit(t, b, m, C, d):
        d = max(d, t-levels[b] if b < need[t] else 1)
        if t < h:
            visit(t+1, b, m, C, d)
            visit(t+1, b+1, 3*m, 3*C+(1<<t), d)
            return
        key = (b, C % m)
        lift = (C//m) % 3
        if key not in groups:
            groups[key] = [h+1]*3
        row = groups[key]
        row[lift] = min(row[lift], d)

    visit(1, 1, 3, 1, 1)
    for (b, _), row in groups.items():
        first, second, _ = sorted(row)
        delta[first][b] += 2
        if second <= h:
            delta[second][b] += 1
    for d in range(1,h+1):
        delta[d] = [x+y for x,y in zip(delta[d],delta[d-1])]
    return delta


def capacity(K, k, need, table):
    h = len(table)-1
    d = k-K+1
    dp = table[min(h,d)]
    for t in range(h+1,k+2):
        low = need[max(0,t-d)]
        dp = [dp[0]] + [x+y for x,y in zip(dp,dp[1:])] + [dp[-1]]
        dp[:low] = [0]*low
    return sum(dp[need[k]:])


def checks():
    for t in (0, 3, 3 << 123):
        for base, word in ((305, '1010001'), (307, '1100100')):
            x = base + 128*t
            for bit in word:
                assert x % 2 == int(bit)
                x = step(x)
            assert x == 65 + 27*t
    # Direct integer representatives, including those below L. Only the
    # relaxed prefix tests are imposed, so equality of residue counts holds.
    cases = inputs = saved = 0
    for K in range(1, 10):
        L = 3 << K
        need = thresholds(L, 12)
        for k in range(K, 13):
            X = 3 << (k+1)
            keys = [set() for _ in range(k+2)]
            accepted = 0
            for x in range(1, X+1, 2):
                if x % 3 == 0:
                    continue
                inputs += 1
                y = x
                a = 0
                path = []
                for t in range(1, k+2):
                    a += y & 1
                    y = step(y)
                    if (3*L+1)**a * (X//L) <= L**a << t:
                        break
                    path.append((a,y))
                else:
                    if a >= need[k]:
                        accepted += 1
                        for h,(b,z) in enumerate(path,1):
                            keys[h].add((b, z % (3**(b+1) << (k+1-h))))
            assert accepted == 2*count(K,k,need)[1]
            previous = accepted
            for h in range(1,k+2):
                cap = capacity(K,k,need,weights(h,need))
                assert len(keys[h]) == cap <= previous
                previous = cap
                cases += 1
            saved += accepted-previous
    print('grid inputs, capacities checked, duplicate labels at final cut:', inputs,cases,saved)


def bound():
    K, N = 123, 512
    L = 3 << K
    need = thresholds(L,N)
    a = Q(967,1000)
    assert 3+Q(1,L)<Q(30001,10000)
    assert 30001**6309<2**10000*10000**6309
    assert Q(4,3)**100<Q(5,3)**63*a**100
    tail = Q(10,27)*a**(N+1)/(1-a)
    boundary = Q(K+2,9*2**(K-1))
    print('h, finite upper, total upper (units 1e-12)')
    for h in (1, 8, 16, 20):
        assert 2**h <= L and h<=K+1
        table = weights(h,need)
        part = sum(Q(capacity(K,k,need,table),9<<k) for k in range(K,N+1))
        total = part+tail+boundary
        print(h, 1+int(10**12*part), 1+int(10**12*total), flush=True)


    assert total < Q(14167,10**6)
    assert total/Q(8653,10**42) < 164*10**34
    assert 1/(1-total) < Q(10144,10000)


if __name__ == '__main__':
    checks()
    bound()
