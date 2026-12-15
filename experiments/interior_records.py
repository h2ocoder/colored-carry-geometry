"""Exact test of interior unsigned gap bounds for shortened integer Collatz.

Only the specified neighbors are required to stay inside the cap. Every
locally permitted state is tested, whether or not it lies on a cycle.
Run Python 3.9 or newer with assertions enabled.
"""
from collections import Counter


def step(x):
    return x//2 if x % 2 == 0 else (3*x+1)//2


def record(x, k, length):
    code = 0
    for _ in range(length):
        y = step(x)
        code = (code << k) + abs(x-y) % (1 << k)
        x = y
    return code


def bounds(K):
    r = 1 << (K-2)
    if K % 2 == 0:
        yield 4*r+3, 1, 4
    else:
        yield 6*r+1, 1, 5
        yield 15*r//2+1, 2, 5


def eligible(cap, back, forward):
    # Enumerate from the earliest required neighbor. Merge equal starts.
    result = set()
    for z in range(1, cap+1):
        if z % 3 == 0:
            continue
        x = z
        for _ in range(back):
            x = step(x)
            if x > cap:
                break
        else:
            if x < 3:
                continue
            y = x
            for _ in range(forward):
                y = step(y)
                if y > cap:
                    break
            else:
                result.add(x)
    return result


def boundary_tests():
    # k, L, profile index, the two earliest required predecessors
    examples = [(4, 4, 0, 8, 173), (3, 4, 0, 68, 194),
                (3, 4, 1, 43, 71)]
    for k,length,profile,p,q in examples:
        cap,back,forward = list(bounds(k+length))[profile]
        starts = []
        for z in (p,q):
            path = [z]
            for _ in range(back+forward):
                path.append(step(path[-1]))
            assert max(path) <= cap+1
            assert all(x%3 for x in path)
            starts.append(path[back])
        x,y = starts
        assert x != y and min(x,y)>2
        assert record(x,k,length)==record(y,k,length)
        assert {x,y} <= eligible(cap+1,back,forward)
        assert not {x,y} <= eligible(cap,back,forward)
        print('above cap', cap+1, 'collision at', x,y)
    # The even K witness also occurs inside a single positive trajectory.
    path = [173]
    for _ in range(24):
        path.append(step(path[-1]))
    assert path[1]==260 and path[20]==4 and max(path)==260
    assert all(x%3 for x in path)


def main():
    if not __debug__:
        raise SystemExit('Enable assertions')
    counts = Counter()
    for K in range(6, 16):
        for cap,back,forward in bounds(K):
            starts = eligible(cap,back,forward)
            counts['profiles'] += 1
            for k in range(3, K-1):
                length = K-k
                codes = {record(x,k,length) for x in starts}
                assert len(codes)==len(starts)
                counts['grids'] += 1
                counts['records'] += len(codes)
    print(dict(counts))
    boundary_tests()


if __name__=='__main__':
    main()
