"""Exact finite complements to the logarithmic projective-gap theorem."""
import json
import math


def carry(w):
    c, D = 0, 1
    for a in w:
        c = 3**a*c + (3**(a-1)-2**(a-1))*D
        D *= 2**(a+1)
    return c


def pairs_for(S, amin):
    N, D = 3**S, 2**(S+2)
    cs = [(a, N//3-2**S+3**(S-a-1)*2**(a-1))
          for a in range(amin, S-1)]
    checked, near = 0, []
    for a, c in cs:
        assert c == carry((a, S-a))
        for b, cp in cs:
            if a == b:
                continue
            g = math.gcd(c, cp)
            h, k = cp//g, c//g
            assert min(h, k) >= 5 and math.gcd(c, 6) == math.gcd(cp, 6) == 1
            if S >= 6:
                assert abs(cp-c)*3**amin <= c*2**amin
            v, A, B = 1, 3, 4
            while B*D*h <= A*N*k:
                v += 1
                A *= 3
                B *= 4
            delta = B*D*h-A*N*k
            checked += 1
            if 5*delta <= g:
                near.append([S, a, b, v, g, delta])
    return checked, near


def near_group(S, r, numerator, denominator, powers3, previous_v=None):
    """Find whether ANY v>=1 can have |R-1|<=numerator/denominator.

    R=3^(S+v)/2^(S+r+2v) is strictly decreasing. Only closest
    points above/below 1 need testing, not all v or all start heights.
    """
    v = previous_v or 1
    while powers3[S+v] > 1 << (S+r+2*v):
        v += 1
    while v > 1 and powers3[S+v-1] <= 1 << (S+r+2*(v-1)):
        v -= 1
    hits = []
    for u in (v, v-1) if v > 1 else (v,):
        X, Y = powers3[S+u], 1 << (S+r+2*u)
        if abs(X-Y)*denominator <= Y*numerator:
            hits.append(u)
    return v, hits


def main():
    cutoff = 1100
    # Lagarias 2009 Lemma 2.2, after conversion, gives
    # |log R| > 1/(1200*(12*S)^14) for the relevant v.
    # For both first labels >=ceil(S/3) the upper bound is
    # 27*(2/3)^ceil(S/3). Induct in S by increments of three.
    assert all(32400*(12*S)**14*2**((S+2)//3) < 3**((S+2)//3)
               for S in range(cutoff, cutoff+3))
    assert 2*(cutoff+3)**14 < 3*cutoff**14
    powers3 = [3**v for v in range(6*cutoff+1)]
    broad_groups, broad_hits = 0, []
    for S in range(24, cutoff):
        a = (S+2)//3
        rmax = 1+(S-a)//2
        v = None
        for r in range(1, rmax+1):
            v, hits = near_group(S, r, 18*2**a, 3**a, powers3, v)
            broad_groups += 1
            broad_hits.extend((S, r, u) for u in hits)
    assert all(S <= 60 for S, r, v in broad_hits)
    survivors, checks, bad, groups, skipped = [], 0, [], 0, 0
    for S in range(4, cutoff):
        amin = max(2, (S+2)//3)
        if S-1-amin < 2:  # fewer than two distinct words
            continue
        groups += 1
        if S >= 6 and not near_group(S, 2, 2**(amin+1), 3**amin, powers3)[1]:
            skipped += 1
            continue
        survivors.append(S)
        n, b = pairs_for(S, amin)
        checks += n
        bad += b
    assert not bad
    print(json.dumps(dict(cutoff=cutoff, broad_groups=broad_groups,
                          broad_near_clock_triples=len(broad_hits),
                          broad_max_S=max(S for S, r, v in broad_hits),
                          two_label_groups=groups,
                          two_label_groups_excluded_by_slope=skipped,
                          two_label_remaining_S=survivors,
                          ordered_pair_checks=checks,
                          determinant_candidates=bad), indent=2))


if __name__ == '__main__':
    main()
