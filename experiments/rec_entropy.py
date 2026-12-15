"""Exact checks for rec_entropy.md, standard library only. Python 3.10+."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product


def ln_unit(x, terms=20):
    """Bounds for log x on [1,2] via atanh and a geometric tail."""
    assert 1 <= x <= 2
    t = (x-1)/(x+1)
    a = sum(2*t**k/k for k in range(1,2*terms,2))
    return a, a+2*t**(2*terms+1)/((2*terms+1)*(1-t*t))


LO, HI = ln_unit(F(2))


def bits_upper(x):
    assert 0 < x <= 1
    k = 0
    while x < 1:
        x *= 2
        k += 1
    return F(k)-ln_unit(x)[0]/HI


def entropy_upper(x):
    return x*bits_upper(x)+(1-x)*bits_upper(1-x)


def constants():
    assert 3**6309 < 2**10000 < 3**6310
    p = F(6309,10000)
    for A, simple, shell in [(F(3,2),1730,1790), (F(2),1100,1120),
                             (F(3),614,623), (F(5),311,314),
                             (F(5116201,10**6),302,305), (F(143,10),83,84)]:
        z, y = F(simple,10000), F(shell,10000)
        assert 0 < z <= y < 2*p*(1-p)
        h = entropy_upper(z)
        g = p*entropy_upper(y/(2*p))+(1-p)*entropy_upper(y/(2*(1-p)))
        assert h*A < 1 and g*A < 1
        print('exponent', A, 'error ≥', z, 'shell ≥', y,
              'integer slack ppm', int(10**6*(1-h*A)), int(10**6*(1-g*A)))


def bin_of(x, y=1):
    """Membership in phase [0,log_3 2) for x/y, by integer comparisons."""
    while x < y:
        x *= 3
    while x >= 3*y:
        y *= 3
    return int(x < 2*y)


def states(seed, n=180):
    x, seen, xs = seed, set(), []
    while x not in seen and len(xs) < n:
        xs.append(x)
        seen.add(x)
        x = (3*x+1)//2 if x%2 else x//2
    return xs


def coverage():
    stats = Counter()
    seeds = list(range(2,202))+[2**k-1 for k in range(9,43)]+[
        27, 703, 6171, 837799, 869889, 192751, 2954041617]
    for seed in seeds:
        xs = states(seed)
        for J in (4,8,16,32):
            words = set()
            sizes = [(x-1).bit_length() for x in xs]
            load = [0]*(len(xs)-1)
            weight = 0
            for i, width in enumerate(sizes[:-1]):
                g = 1+sizes[i+1]-width
                assert 0 <= g <= 2
                if width <= J:
                    weight += g
                    for j in range(i,min(i+width,len(load))):
                        load[j] += g
            assert weight >= sum(v <= J for v in sizes[:-1])+min(sizes[-1],J)-min(sizes[0],J)
            assert all(v <= min(sizes[i+1],J+1) for i,v in enumerate(load))
            stats['variable_window_charges'] += len(load)
            for i in range(len(xs)-J+1):
                window = xs[i:i+J]
                B = min(window)
                b = max([1]+[j for j in range(2,J+1) if J*2**j < 3*B])
                E = min(J,2*((J+b-1)//b))
                y = [bin_of(x) for x in window]
                ideal = [bin_of(window[0],2**j) for j in range(J)]
                err = sum(a != b for a,b in zip(y,ideal))
                assert err <= E
                stats['windows'] += 1
                stats['genuine_phase_edits'] += err
                stats['bound_below_length'] += int(E<J)
                # Track a finite feature using the affine action modulo five.
                r = xs[i] % 5
                for x in window:
                    assert r == x % 5
                    r = (3*(3**(x%2)*r+x%2)) % 5
                if xs[i] <= 2**J:
                    w = tuple(x%2 for x in window)
                    assert w not in words
                    words.add(w)
                    stats['injection_checks'] += 1
    print('trajectory', dict(sorted(stats.items())))


def probability(types):
    """Maximized Bernoulli product likelihood for context counts, exactly."""
    value = F(1)
    for a,b in types:
        value *= F(a**a*b**b, (a+b)**(a+b))
    return value


def kraft():
    # For each fixed word of phase labels, initial state and transition
    # table, group words by fitted counts and check total mass <= 1 per fit.
    J, R, t = 6, 2, 2
    stats = Counter()
    for labels in [(0,1,0,0,1,0), (0,0,0,0,0,0)]:
        for table in product(range(t), repeat=2*R*t):
            for first in range(t):
                masses = defaultdict(F)
                for w in product((0,1), repeat=J):
                    counts = [[0,0] for _ in range(t*R)]
                    state = first
                    for bit, label in zip(w,labels):
                        c = state*R+label
                        counts[c][bit] += 1
                        state = table[2*c+bit]
                    key = tuple(map(tuple,counts))
                    masses[key] += probability(key)
                    stats['word_records'] += 1
                assert len(masses) <= (J+1)**(2*t*R)
                assert all(0 < val <= 1 for val in masses.values())
                stats['fitted_groups'] += len(masses)
    print('coding', dict(sorted(stats.items())))


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled')
    constants()
    coverage()
    kraft()
