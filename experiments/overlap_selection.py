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


if __name__ == "__main__":
    print(json.dumps(selected(), indent=2))
