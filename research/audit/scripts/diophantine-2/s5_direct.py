"""Direct check of |N - s*alpha| > 1/(8230 s) for all 2 <= s <= 10^6 and every integer N (nearest N suffices),
with alpha = log2 3 known to 2^-300 (mpmath at 120 digits; margins are >> 2^-200)."""
import mpmath as mp
mp.mp.dps = 120
alpha = mp.log(3)/mp.log(2)
A = int(mp.floor(alpha * 2**300))  # alpha in [A, A+1] * 2^-300
best = None
for s in range(2, 10**6 + 1):
    x = s * A
    frac = x & ((1 << 300) - 1)
    dist = min(frac, (1 << 300) - frac)  # in units 2^-300, error <= s
    val = (dist - s) * 8230 * s  # lower bound of 8230 s ||s alpha|| in units 2^-300
    assert val > (1 << 300), s
    r = mp.mpf(dist) / 2**300 * s
    if best is None or r < best[0]:
        best = (r, s)
print("min s*||s alpha|| over 2<=s<=1e6:", mp.nstr(best[0], 8), "at s =", best[1], "; 1/8230 =", mp.nstr(mp.mpf(1)/8230, 8))
