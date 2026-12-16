"""Exact arithmetic for research/Cycle-drop-bridge.md. No cycle search."""
from fractions import Fraction as F


def log_bounds(x):
    z = F(x-1, x+1)
    partial = 2*sum(z**(2*j+1)/(2*j+1) for j in range(90))
    return partial, partial+2*z**181/(181*(1-z*z))


l2, h2 = log_bounds(2)
l3, h3 = log_bounds(3)
assert l2 > F(2, 3)
Q = 10**45
P = int(Q*l3/h2)
assert F(P, Q) < l3/h2 < h3/l2 < F(P+1, Q)


def duration(k):
    """First negative prefix containing k ones, including the last zero."""
    assert k >= 0
    n = P*k//Q+1
    assert (P+1)*k < Q*n
    return n


def children(profile):
    """All possible counts at the next depth given uniform lower depths.

    The first decision is odd. Its first child is compulsory. A prefix
    not yet below slope 1 with i ones has length floor(i*alpha) just
    after appending a child, since it started with margin < 1. Thus
    the count of ones determines the full margin and suffices as a key.
    """
    blocks = [(u, duration(u)) for u in profile]
    first, n = blocks[-1]
    todo = [(first+1, n+1)]
    seen, results = set(), set()
    while todo:
        i, t = todo.pop()
        end = duration(i)
        if t >= end:
            assert t == end
            results.add(i)
        elif i not in seen:
            assert t == end-1
            seen.add(i)
            todo.extend((i+u, t+v) for u, v in blocks)
    return results


def check():
    # The states in a generation are the distinct count profiles.
    profiles = [(0, 1)]
    best_p, best_q, cap = 2, 1, 1
    for d in range(2, 7):
        total = 0
        extended = []
        for old in profiles:
            for k in children(old):
                total += 1
                assert k > old[-1]
                cap = max(cap, k)
                n = duration(k)
                if n*best_q < k*best_p:
                    best_p, best_q = n, k
                if d < 6:
                    extended.append(old+(k,))
        profiles = extended
        print("depth", d, "profiles", total, "maximum ones", cap,
              "minimum ratio", F(best_p, best_q))
        assert (total, cap) == {2:(2,3), 3:(6,10), 4:(59,41),
                                5:(2131,1477), 6:(798341,259232)}[d]
    assert F(best_p, best_q) == F(200978, 126803)
    max_nonfinal = (P+1-Q)*best_q//(Q*best_p-(P+1)*best_q)
    assert max_nonfinal == 3522877232
    assert (P-Q)*best_q//(Q*best_p-P*best_q) == max_nonfinal
    bound = 1+cap+max_nonfinal
    assert bound == 3523136465
    print("depth 7 upper bound", bound, "ones,", duration(bound), "steps")
    # Adjacent Farey fractions around alpha. No fraction of denominator
    # <= 2^36 lies strictly between the endpoints.
    a, b, c, d = 1, 1, 2, 1
    while b+d <= 1 << 36:
        if (a+c)*Q < (b+d)*P:
            a, b = a+c, b+d
        else:
            assert (a+c)*Q > (b+d)*(P+1)
            c, d = a+c, b+d
    assert b*c-a*d == 1 and (a*Q < b*P)
    assert b+d > 1 << 36 > bound
    assert F(c,d) > F(P+1,Q)+F(1,1 << 72)
    print("Farey neighbors", F(a,b), F(c,d))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    check()
