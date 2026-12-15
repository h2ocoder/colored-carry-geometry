"""Rational upper bounds for the two integrals and the resulting cycle ratio.

No external packages. Run python3 experiments/cycle_weight.py with assertions on.
All strict comparisons use integers or fractions. Decimal text is rounded up.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product

SCALE = 10**15
GRID = 512


def up(x):
    return -(-x.numerator // x.denominator)


def show(x, places=9):
    k = up(x * 10**places)
    return f"{k // 10**places}.{k % 10**places:0{places}d}"


@lru_cache(None)
def logs(x):
    """Lower and upper bounds for log x, x>1, via 2*atanh."""
    assert x > 1
    b = (x - 1) / (x + 1)
    m = 60
    lower = 2 * sum(b**(2*j+1) / (2*j+1) for j in range(m))
    upper = lower + 2 * b**(2*m+1) / ((2*m+1) * (1 - b*b))
    low = F(int(lower * SCALE), SCALE)
    high = F(up(upper * SCALE), SCALE)
    assert 0 < low < high and high-low <= F(2,SCALE)
    return low, high


def decay(log_inv_lo, a):
    """Upper bound for z^a from a lower bound on log(1/z)."""
    y = int(a * log_inv_lo * SCALE)
    assert y >= 0
    # term/SCALE is a lower bound on (a log(1/z))^j/j!.
    term = total = SCALE
    for j in range(1, 49):
        term = term * y // (j * SCALE)
        total += term
    return F(up(F(SCALE**2, total)), SCALE)


def pressure(z):
    assert 0 < z < F(1,2) and GRID % 4 == 0
    lam_lo, _ = logs(1/z)
    ln2_lo, _ = logs(F(2))
    ln3_lo, _ = logs(F(3))
    upper_sum = 0
    for j in range(GRID):
        u = 2 + F(j, GRID)
        p = decay(lam_lo, u)
        if u < F(9,4):
            p += (1 + 4*z/(1-2*z)) * decay(lam_lo, 3*u)
        else:
            p += decay(lam_lo, 5*u/3)
            p += 2*z/(1-2*z) * decay(lam_lo, 19*u/9)
        # Integral over this interval is bounded by its left limit from
        # inside the interval times the width. The split is a grid point.
        # log(1+p) <= p-p^2/2+p^3/3 for p>=0; the RHS is increasing.
        upper_sum += up(SCALE * (p-p*p/2+p**3/3) / u)
    return F(upper_sum, SCALE*GRID) / (ln2_lo * ln3_lo)


def test_runs():
    """Check the combinatorial count for every admissible prefix, k<=12."""
    tested = 0
    for lo in (True,False):
        prefix = (1,0,1) if lo else (1,1,0)
        for k in range(1,13):
            for tail in product((0,1), repeat=max(k-3,0)):
                m = (prefix+tail)[:k]
                counts = {1:1}
                for j,b in enumerate(m):
                    nxt = {}
                    for h,count in counts.items():
                        for parity in (0,1):
                            h_new = h+parity-b
                            if (h_new == 0) if j == k-1 else (h_new > 0):
                                nxt[h_new] = nxt.get(h_new,0)+count
                    counts = nxt
                cap = (1 if k == 1 else
                       int(not lo) if k == 2 else
                       int(lo) if k == 3 else
                       2**(k-2) if lo else 2**(k-3))
                assert counts.get(0,0) <= cap
                tested += 1
    print(f"run counts passed for {tested} cases")


def certify(alpha, z, r):
    assert 0 < r <= F(1,3)
    p = pressure(z)
    exponent = p + r * logs(1/z)[1] / logs(F(2))[0]
    ratio = 1 - r * logs(F(3))[0]/3
    assert exponent * alpha < 1
    print(f"alpha={alpha}, z={z}, r={r}, P<={show(p)}, "
          f"alpha*(P+r*log2(1/z))<={show(alpha*exponent)}, ratio<={show(ratio)}")
    return ratio


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    test_runs()
    assert certify(F('5.116201'), F('0.35'), F('0.097')) < F('0.9645')
    assert certify(F('14.3'), F('0.22'), F('0.025')) < F('0.991')
    assert certify(F(3), F('0.40'), F('0.195')) < F('0.929')
