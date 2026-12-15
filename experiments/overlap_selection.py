"""Fit one conditional probability on the selected bits. Integer powers only."""
from itertools import accumulate
from math import prod
import json
from overlap import trajectory, mask

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def selected():
    trials = windows = omissions = strict = helpful = harmful = fair = 0
    witness = []
    for x in [*range(1, 257), 6171, 77031, 837799]:
        z = list(trajectory(x))
        bits = [a & 1 for a in z]
        n = len(bits)
        w = sum(a << i for i, a in enumerate(bits))
        for J in sorted({x.bit_length(), (max(z)-1).bit_length()}):
            times = [t for t in range(n-J+1) if z[t] <= 2**J]
            V = len(times)
            if V < 2:
                continue
            for d in range(1, J-1):
                f = mask(w, n, d)
                cover = [0]*(n+1)
                count = []
                for t in times:
                    cover[t+d+1] += 1
                    cover[t+J] -= 1
                    v = w >> t & ((1 << J)-1)
                    g = mask(v, J, d)
                    assert g == (f >> t & ((1 << J)-1)) >> (d+1) << (d+1)
                    count.append((v.bit_count(), g.bit_count(), (g & v).bit_count()))
                c = list(accumulate(cover))[:n]
                S, M, U = map(sum, zip(*count))
                assert sum(c) == V*(J-d-1) and max(c) <= J-d-1
                assert M == sum(c[i] for i in range(n) if f >> i & 1)
                assert U == sum(c[i]*bits[i] for i in range(n) if f >> i & 1)
                # P has one-weight 16/25. Fit q=U/M (or use 1/2 if M=0).
                a, b = (U, M-U) if M else (1, 1)
                def weight(s, m, u):
                    return (16**(s-u) * 9**(J-s-m+u) * (a+b)**(J-m)
                            * a**u * b**(m-u) * 25**m)
                D = (25*(a+b))**J
                weights = [weight(*data) for data in count]
                assert sum(weights) <= D
                assert V**V * prod(weights) <= D**V
                opt = a**U * b**(M-U) * 25**M
                base = 16**U * 9**(M-U) * (a+b)**M
                assert opt >= base
                assert (opt == base) == (25*U == 16*M)
                # Fair replacement is forced by normalization of the affinity.
                left, right = 25**M, 2**M * 16**U * 9**(M-U)
                helpful += left > right
                harmful += left < right
                fair += left == right
                trials += 1
                windows += V
                omissions += V < n-J+1
                strict += opt > base
                if x == 837799 and J == 31 and d <= 3:
                    witness.append(dict(seed=x, J=J, lag=d, visits=V, total_ones=S,
                                        selected=M, selected_ones=U, fair_improves=left>right))
    return dict(tests=trials, windows=windows, sparse=omissions, strict_fitted_gain=strict,
                fair_gain=helpful, fair_loss=harmful, fair_tie=fair, examples=witness)


def long_prefix(J, multiple):
    """Enumerate J-bit starts. Keep strict growth above the seed throughout."""
    n = multiple*J
    tested = 2**(J-1)
    counts = [0, 0, 0]
    best = None
    s = 0
    while 3**s < 2**n:
        s += 1
    # Use the true critical tilt, enclosed by exact powers.
    assert 3**6309 < 2**10_000 < 3**6310
    for x in range(tested, 2*tested):
        v = x
        w = 0
        for i in range(n):
            w |= (v & 1) << i
            v = (3*v+1)//2 if v & 1 else v//2
            if v <= x:
                break
        else:
            counts[0] += 1
            if w.bit_count() != s:
                continue
            counts[1] += 1
            # Finite nonrepetition is checked independently.
            states = [x]
            for _ in range(n):
                y = states[-1]
                states.append((3*y+1)//2 if y & 1 else y//2)
            if len(set(states)) != n+1:
                continue
            assert states[-1] == v and min(states[1:]) > x
            worst = (1, 1)
            min_m = n
            for d in range(1, n//2+1):
                f = mask(w, n, d)
                m, u = f.bit_count(), (w & f).bit_count()
                min_m = min(min_m, m)
                if 16*m < n:
                    break
                # The Bernoulli likelihood is log-concave in p, so its
                # minimum on our enclosing interval is at an endpoint.
                top = u**u * (m-u)**(m-u) * 10_000**m
                bottom = m**m * min(a**u*(10_000-a)**(m-u) for a in (6309, 6310))
                if top*worst[1] > bottom*worst[0]:
                    worst = (top, bottom)
            else:
                counts[2] += 1
                if best is None or worst[0]*best[1] < best[0]*worst[1]:
                    best = (*worst, x, v, min_m)
    result = dict(J=J, steps=n, tested=tested, strict_above=counts[0],
                  strict_and_critical=counts[1], distinct_and_dense_among_these=counts[2])
    if best:
        top, bottom, seed, end, least = best
        bits = 0
        while top > bottom << bits:
            bits += 1
        # Cross-check all lags on a direct orbit without bit packing.
        path = list(trajectory(seed))
        assert path[n] == end and sum(a & 1 for a in path[:n]) == s
        first = next(i for i, a in enumerate(path) if a < seed)
        assert first > n
        for d in range(1, n//2+1):
            flags = [i for i in range(d+1, n) if path[i-1] % 2 != path[i-1-d] % 2]
            m = len(flags)
            u = sum(path[i] % 2 for i in flags)
            assert m >= least
            for a in (6309, 6310):
                assert (u*10_000)**u * ((m-u)*10_000)**(m-u) <= (
                    2**bits * (m*a)**u * (m*(10_000-a))**(m-u))
        result.update(witness=seed, end=end, ones=s, lags=n//2, min_M=least,
                      first_descent=[first, path[first]],
                      fitted_gain_bits_at_most=bits)
    return result


if __name__ == "__main__":
    print(json.dumps(dict(selection=selected(), long_prefix=[
        long_prefix(j, r) for j in (14, 18) for r in (6, 10, 12)
    ]), indent=2))
