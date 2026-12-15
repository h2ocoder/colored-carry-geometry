"""Integer checks for overlap, the causal flip, and the limit of a mass argument."""
from hashlib import sha256
from itertools import accumulate
from math import prod
import json

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def trajectory(x):
    seen = set()
    while x not in seen:
        seen.add(x)
        yield x
        x = step(x)


def parity(x, n):
    w = 0
    for i in range(n):
        w |= (x & 1) << i
        x = step(x)
    return w


def mask(w, n, d):
    # position k is predicted from positions k-1 and k-1-d
    return (((w ^ (w << d)) >> d) << (d+1)) & ((1 << n)-1)


def shear(n):
    # p=16/25, gamma=24/25. All denominators are integer powers.
    words = [parity(x, n) for x in range(1, 2**n+1)]
    assert len(set(words)) == 2**n
    wt = [16**s * 9**(n-s) for s in range(n+1)]
    assert sum(wt[w.bit_count()] for w in words) == 25**n
    for d in range(1, n-1):
        images = set()
        tilted = normalized = affinity = raw = 0
        for w in words:
            f = mask(w, n, d)
            images.add(w ^ f)
            m, u, s = f.bit_count(), (w & f).bit_count(), w.bit_count()
            P, Q = wt[s], wt[(w ^ f).bit_count()]
            assert (w ^ f).bit_count() == s + m - 2*u
            R = 32**(s-u) * 18**(n-m-s+u) * 25**m
            A = 32**(s-u) * 18**(n-m-s+u) * 24**m
            assert A*A == 4**n * P * Q and A*25**m == R*24**m
            tilted += Q
            normalized += R
            affinity += A
            raw += P * 25**m * 24**(n-m)
        assert len(images) == 2**n
        assert tilted == 25**n and normalized == 50**n
        assert affinity < 50**n and raw > (25*24)**n
        assert affinity * 625**(n-d-1) <= 50**n * 616**(n-d-1)
    return dict(bits=n, words=len(words), lags=n-2, paths=(n-2)*len(words),
                last_lag=d, affinity_fraction=[affinity, 50**n],
                naive_mass_fraction=[raw, (25*24)**n])


def packing():
    tests = selected = total = saturated = sparse = 0
    largest = (0,)
    charged = 0
    for x in [*range(1, 2049), 6171, 77031, 837799]:
        states = list(trajectory(x))
        n = len(states)
        for J in sorted({max(3, x.bit_length()), max(3, (max(states)-1).bit_length())}):
            for d in range(1, J):
                L, N = J-d, n-d
                times = [t for t in range(n-J+1) if states[t] <= 2**J]
                V = len(times)
                if V < 2:
                    continue
                err = [(states[j] ^ states[j+d]) & 1 for j in range(N)]
                pref = list(accumulate(err, initial=0))
                m = pref[-1]
                vals = [pref[t+L]-pref[t] for t in times]
                # Independently count how often each absolute pair is covered.
                dif = [0]*(N+1)
                for t in times:
                    dif[t] += 1
                    dif[t+L] -= 1
                mult = list(accumulate(dif))[:-1]
                assert max(mult) <= L
                assert sum(mult) == V*L
                E = sum(vals)
                assert E == sum(c*e for c, e in zip(mult, err)) <= L*m
                assert V*L-E <= L*(N-m)
                if E > largest[0]:
                    largest = (E, x, J, d, V, m, L, max(mult))
                # Optimize weights for the observed overlapping words.
                a, b = V*L-E, E
                weights = [a**(L-e)*b**e for e in vals]
                assert sum(weights) <= 2**d*(a+b)**L
                assert V**V * prod(weights) <= (2**d * (a+b)**L)**V
                # Independently optimize the once-per-comparison version.
                a, b = N-m, m
                assert V**V * (a**a*b**b)**L <= (2**d)**V*(N**N)**L
                tests += 1
                sparse += V < n-J+1
                selected += V
                total += m
                charged += E
                saturated += any(c == L and e for c, e in zip(mult, err))
    return dict(tests=tests, sparse=sparse, windows=selected, mismatch_occurrences=charged,
                absolute_mismatches_summed_over_tests=total, attained_multiplicity_L=saturated,
                largest=dict(zip(("occurrences", "seed", "J", "lag", "visits",
                                  "mismatches", "L", "max_multiplicity"), largest)))


def critical(n):
    # Deterministic fixed-type words. Find ceil(n log_3 2) by integer comparison.
    s = 0
    while 3**s < 2**n:
        s += 1
    order = sorted(range(n), key=lambda i: sha256(f"{n}/{i}".encode()).digest())
    b = [0]*n
    for i in order[:s]:
        b[i] = 1
    # Rotate after a minimum of 3^s_i / 2^i.
    heights = [2**n]
    for bit in b:
        heights.append(heights[-1] * (3 if bit else 1) // 2)
    cut = heights.index(min(heights))
    b = b[cut:] + b[:cut]
    C, g, w = 0, 1, 0
    for i, bit in enumerate(b):
        if bit:
            C = 3*C + 2**i
            g *= 3
            w |= 1 << i
        assert g >= 2**(i+1)
    x = 2**n + (-C*pow(g, -1, 2**n)) % 2**n
    assert parity(x, n) == w
    y = x
    seen = {x}
    for _ in range(n):
        y = step(y)
        assert y >= x and y not in seen
        seen.add(y)
    assert y*2**n == g*x+C and x < y < 4*x
    assert 3**6309 < 2**10000 < 3**6310
    assert 2**n.bit_length() == 2*n
    assert 16**7 * 9**5 * 2**12 > 25**12
    minimum, ratio, upper_bits = n, (1, 1, 0), 0
    for d in range(1, n//2+1):
        f = mask(w, n, d)
        m, u = f.bit_count(), (f & w).bit_count()
        minimum = min(minimum, m)
        if u*ratio[1] < ratio[0]*m:
            ratio = (u, m, d)
        assert 16*m >= n
        # D2(q||p) <= (q-p)^2/(p(1-p) ln 2) <= 7(q-p)^2.
        diff = max(abs(10_000*u-c*m) for c in (6309, 6310))
        upper_bits = max(upper_bits, -((-7*diff**2)//(m*10_000**2)))
    assert upper_bits <= 5*(n.bit_length()-1)
    assert 12*ratio[0] >= 7*ratio[1], ratio
    return dict(bits=n, ones=s, seed_sha256=sha256(x.to_bytes(n//8+1, "big")).hexdigest(),
                lags=n//2, min_m=minimum, fitted_gain_bits_at_most=upper_bits, least_selected_odd_fraction_and_lag=ratio,
                peak_bits=max(seen).bit_length(), final_bits=y.bit_length())


if __name__ == "__main__":
    print(json.dumps(dict(shear=[shear(n) for n in (6, 10, 15)], packing=packing(),
                          critical=[critical(n) for n in (8192, 16384)]), indent=2))
