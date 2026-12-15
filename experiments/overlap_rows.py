"""Integer tests of the block rotation and recovery steps. Q=1 throughout."""
from collections import defaultdict
from itertools import accumulate
import json
from overlap import trajectory, step, parity

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def phases():
    # Test the phase comparison, carry, identification of absolute errors,
    # and charging if the best lag is chosen separately at every window.
    K = 4
    rows = phases_checked = trials = edges = incidences = exact_copies = 0
    most = (0,)
    for x in [*range(1, 4097), 6171, 77031, 837799]:
        z = list(trajectory(x))
        J = x.bit_length()
        B = (J+K)//K
        n = len(z)
        if n < 2*J*K:
            continue
        w = sum((u & 1) << i for i, u in enumerate(z))
        W = 2*J
        use = [0]*n
        total = 0
        for t in range(W, n-W+1):
            sub = w >> (t-W) & ((1 << (2*W))-1)
            m, d, f = min((((sub ^ (sub >> d)) & ((1 << (2*W-d))-1)).bit_count(),
                           d, (sub ^ (sub >> d)) & ((1 << (2*W-d))-1))
                          for d in range(1, J+1))
            while f:
                j = (f & -f).bit_length()-1
                use[t-W+j+d] += 1
                f &= f-1
            total += m
            trials += 1
        assert sum(use) == total <= 2*W*sum(bool(j) for j in use)
        assert max(use) <= 2*W
        most = max(most, (max(use), x, W))
        for d in (J-1, J, J+1, 2*J):
            k = (2*J+d-1)//d
            L = k*d
            if n < (K+1)*L+1:
                continue
            short = (w ^ (w >> d)) & ((1 << (n-d))-1)
            long = (w ^ (w >> L)) & ((1 << (n-L))-1)
            assert long.bit_count() <= k * short.bit_count()
            for j in range(n//L-1):
                a = j*L
                if a+2*L >= n:
                    break
                e = ((long >> a) & ((1 << L)-1)).bit_count()
                # Distinct integers give product(1+1/(3x)) <= L+1.
                factor = 3**e * (L+1)
                for u in range(L+1):
                    v1, v2 = z[a+L+u]*z[a], z[a+u]*z[a+L]
                    assert v1 <= factor*v2 and v2 <= factor*v1
                    phases_checked += 1
                edges += 1
            a = min(range(L), key=z.__getitem__)
            times = [a+i*L for i in range(K)]
            low = min(z[a:times[-1]+1])
            syndromes = 0
            visits = defaultdict(int)
            for t in times[:-1]:
                s = ((w >> t) & ((1 << L)-1)).bit_count()
                carry = (z[t+L] << L) - z[t]*3**s
                assert 0 <= carry and carry*low*2 <= (L*z[t+L] << L)
                assert z[t+L] * 2**L <= 3**s * (z[t]+2**L)
                for u in range(t, t+B):
                    syndromes += (long >> u) & 1
                    for j in range(k):
                        visits[u+j*d] += 1
            assert max(visits.values()) <= k
            assert syndromes <= sum(c*((short >> j) & 1) for j,c in visits.items())
            assert syndromes <= k*short.bit_count()
            incidences += sum(visits.values())
            exact_copies += int(not syndromes)
            rows += 1
    return dict(K=K, local_windows=trials, largest_coverage_seed_width=most,
                block_edges=edges, phase_inequalities=phases_checked, row_groups=rows,
                lag_incidences=incidences, identical_prefix_groups=exact_copies)


def collisions(J, K):
    # Search for a failure of a premature *effective* recovery rule.
    # Keep transients distinct and impose caps and a relative carry bound.
    L, B = 2*J, (J+K)//K
    tables = [dict() for _ in range(2)]
    accepted = [0, 0]
    collisions = [0, 0]
    first = [None, None]
    for x in range(1, 2**J+1):
        z = [x]
        for _ in range((K-1)*L):
            z.append(step(z[-1]))
        if len(set(z)) < len(z):
            continue
        y = z[::L]
        if max(y) > 2**J:
            continue
        c = list(accumulate((a & 1 for a in z), initial=0))
        key = (tuple(c[i+L]-c[i] for i in range(0, len(z)-1, L)),
               tuple(u % 2**B for u in y))
        for i in range(1+int(max(y) <= 4*min(z))):
            accepted[i] += 1
            a, b = tables[i].setdefault(key, (x, y[-1]))
            if b != y[-1]:
                collisions[i] += 1
                if first[i] is None:
                    first[i] = (a, x, b, y[-1], key)
                    assert all(parity(u, B) == parity(v, B)
                               for u,v in zip(y, key[1]))
    return dict(J=J, K=K, L=L, B=B, accepted=accepted,
                distinct_terminal_collisions=collisions, first=first)


if __name__ == "__main__":
    print(json.dumps(dict(phases=phases(), search=[collisions(j, k)
                          for j, k in [(12, 4), (15, 4), (17, 3)]]), indent=2))
