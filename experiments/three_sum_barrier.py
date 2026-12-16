"""Construct six genuine integer fragments for Three-sum-barrier.md.

Only the Python standard library is used. Two exact examples are checked.
The six initial values are distinct. They are not asserted to lie on one orbit.
"""
from fractions import Fraction as Q


def advance(f):
    # f = 3^z, z in [0,1). beta = log_3(3/2).
    return f * (3 if f < 2 else 1) / 2


def retreat(f):
    return f * 2 / (1 if f < Q(3, 2) else 3)


def histories(height, pad):
    assert Q(81, 16) < height < Q(16, 3)
    w = height / 3
    a = Q(4, 3)                   # 3^(1-2 beta)
    u = 2*w/3                     # 3^(W-beta)
    launch_width = w*16/27        # 3^(W-(4 beta-1))
    z = {0: Q(1)}
    S = 0
    while not (S < -10 and z[S] < launch_width):
        z[S-1] = retreat(z[S])
        S -= 1
    R = 0
    while not (R > 10 and launch_width < z[R] < u):
        z[R+1] = advance(z[R])
        R += 1
    lo, hi = S, R
    while lo >= S-pad or z[lo] <= w:
        z[lo-1] = retreat(z[lo])
        lo -= 1
    while hi <= R+3+pad or z[hi] <= w:
        z[hi+1] = advance(z[hi])
        hi += 1
    assert all(Q(1) <= f < 3 for f in z.values())
    assert all(advance(z[t]) == z[t+1] for t in range(lo, hi))
    var = [t for t in range(S, R+4) if z[t] <= w]
    assert var[:5] == [S, S+1, S+3, S+4, S+6]
    assert var[-5:] == [R-5, R-2, R, R+1, R+3]
    target = {t: (12 if z[t] >= a else 8) for t in var}
    target.update({S: 2, S+1: 4, S+3: 6, R-2: 8, R: 4, R+1: 4, R+3: 0})
    level = {lo: (0,)*6}
    carry = {lo: 0}
    for t in range(lo+1, hi+1):
        q = carry[t-1]*(3 if z[t-1] < 2 else 1)
        assert q % 2 == 0
        d = q//2
        delta = target.get(t,d) - d
        assert abs(delta) <= 3
        carry[t] = d+delta
        left, right = max(0,delta), max(0,-delta)
        if t == 0:
            assert delta == -1
            left, right = 2, 3
        level[t] = tuple(int(j < k) for k in [left, right] for j in range(3))
        if z[t] > w:
            assert not any(level[t])
    assert carry[hi] == 0 and carry[-2] == 12 and carry[0] == 8
    assert level[0] == (1,1,0,1,1,1)
    return lo, hi, z, level, carry, S, R


def solve(height, pad=3):
    lo,hi,z,e,carry,S,R = histories(height,pad)
    word = [tuple(int(z[t] < 2)+e[t+1][i]-e[t][i] for t in range(lo,hi))
            for i in range(6)]
    N = hi-lo
    A = 3**sum(word[0])
    M = 1 << N
    C = []
    for row in word:
        assert all(b in (0,1) for b in row) and 3**sum(row) == A
        n = 0
        for t,b in enumerate(row):
            n = 3**b * n + b*(1 << t)
        C.append(n)
    assert sum(C[:3]) == sum(C[3:])

    period = 3*M
    seeds = []
    for c in C:
        r = -c * pow(A,-1,M) % M
        seeds.append(r + M*((1-r)*pow(M,-1,3) % 3))
    correction = sum(seeds[:3])-sum(seeds[3:])
    assert correction % period == 0
    seeds[-1] += correction
    seeds = [v + 10*k*period for v,k in zip(seeds,[0,1,9,2,3,5])]
    assert sum(seeds[:3]) == sum(seeds[3:]) and max(seeds)==seeds[2]

    # Let the common multiple grow until every exact geometric test passes.
    for shift in range(2000):
        starts = [v+(period << shift) for v in seeds]
        if min(starts)<=0:
            continue
        values = starts[:]
        order = sorted(range(6),key=values.__getitem__)
        table = []
        for t in range(lo,hi+1):
            assert all(v>0 and v%3 for v in values)
            table.extend(values)
            Z = [(2*v+1)*3**(1-j) for v,j in zip(values,e[t])]
            assert sum(Z[3:])-sum(Z[:3]) == carry[t]
            if not all(Z[a]<Z[b] for a,b in zip(order,order[1:])):
                table.clear()
                break
            if t==hi:
                break
            assert [v%2 for v in values] == [row[t-lo] for row in word]
            values = [(3*v+1)//2 if v%2 else v//2 for v in values]
        if (len(table) == len(set(table)) == 6*(N+1)
                and min(table)==table[-6*lo+2]
                and max(table)<height*min(table)):
            break
    else:
        raise AssertionError('Increase the common multiple')
    assert sum(values[:3])==sum(values[3:])
    print('Range below', height, 'steps', N, 'indices', lo, hi,
          'launch', S, 'reset at', R+3)
    print('Starts', *starts)
    print('Distinct states',len(table),'all coprime to 3')
    print('Initial sums equal, final sums equal, exposure D[-2]=12, D[0]=8')
    print('Maximum / minimum in millionths (rounded upward)',
          (max(table)*10**6+min(table)-1)//min(table))


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    solve(Q(21,4))
    solve(Q(507,100))
