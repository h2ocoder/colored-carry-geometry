"""Audit of section 2: polynomial coefficients, integrality, signs, integrals (exact + mpmath)."""
from fractions import Fraction as F
from math import lcm, comb
import mpmath as mp

mp.mp.dps = 400


def poly(k):
    # exact expansion via binomial convolution
    def binpow(r, e):  # (x - r)^e coefficients, index = power of x
        return [comb(e, i) * (-r) ** (e - i) for i in range(e + 1)]
    def mul(a, b):
        out = [0] * (len(a) + len(b) - 1)
        for i, x in enumerate(a):
            if x:
                for j, y in enumerate(b):
                    out[i + j] += x * y
        return out
    return mul(mul(binpow(2, 7 * k), binpow(3, 11 * k)), binpow(4, 4 * k))


def vp(n, p):
    if n == 0:
        return 10 ** 9
    c = 0
    while n % p == 0:
        n //= p
        c += 1
    return c


C = F(5**7 * 6**11 * 7**4, 3**11)
for k in (1, 3, 5, 7):
    c = poly(k)
    d = 11 * k
    assert len(c) == 2 * d + 1
    # alternating signs, nonzero
    for j, cj in enumerate(c):
        assert cj != 0 and (cj > 0) == (j % 2 == 0), (k, j)
    assert c[d] < 0
    # 2-adic and 3-adic claims
    for j in range(d):
        assert vp(2 ** (7 * k) * c[j], 2) >= 2 * (d - j), (k, j)
        assert vp(c[j], 3) >= d - j, (k, j)
    # check the claim is not trivially loose: minimal slack
    slack2 = min(vp(2 ** (7 * k) * c[j], 2) - 2 * (d - j) for j in range(d))
    # |c_d| <= C^k via P(-3)
    P3 = sum(cj * (-3) ** j for j, cj in enumerate(c))
    assert P3 == (5**7 * 6**11 * 7**4) ** k
    assert abs(c[d]) * 3**d <= P3 and abs(c[d]) < C**k
    L = 2 ** (7 * k) * lcm(*range(1, d + 1))
    # rational parts times L are integers
    rat = {}
    for a in (2, 3):
        r = F(0)
        for j, cj in enumerate(c):
            if j != d:
                r += F(cj, j - d) * (F(a + 1) ** (j - d) - F(a) ** (j - d))
        assert (L * r).denominator == 1
        rat[a] = r
    # numerical integrals vs closed form
    def Pm(x):
        return mp.fprod([(x - 2) ** (7 * k), (x - 3) ** (11 * k), (x - 4) ** (4 * k)])
    I = {}
    for a in (2, 3):
        num = mp.quad(lambda x: Pm(x) / x ** (d + 1), [a, mp.mpf('2.3049') if a == 2 else mp.mpf('3.7468'), a + 1])
        closed = c[d] * mp.log(mp.mpf(a + 1) / a) + mp.mpf(rat[a].numerator) / rat[a].denominator
        assert abs(num - closed) < mp.mpf(10) ** (-300) * max(1, abs(closed)) or abs(num - closed) < abs(closed) * mp.mpf(10) ** -100, (k, a, num, closed)
        I[a] = closed
    assert I[2] < 0 < I[3]
    gmax = mp.mpf('4.023e-9')
    assert abs(I[2]) < gmax**k and abs(I[3]) < gmax**k
    print(f"k={k}: d={d}, c_d={c[d]:.6e}, |c_d|/C^k={mp.mpf(abs(c[d]))/mp.mpf(C.numerator/C.denominator)**k:.3e},"
          f" min 2-adic slack={slack2}, I2={mp.nstr(I[2],6)}, I3={mp.nstr(I[3],6)}, L*|I|max/10^-k={mp.nstr(L*max(abs(I[2]),abs(I[3]))*10**k,6)}")

# Check the identity and the lemma on actual (N,s): close approximations N/s to log2 3
alpha = mp.log(3) / mp.log(2)
cf = mp.identify  # unused
# convergents
x = alpha
p0, q0, p1, q1 = 1, 0, int(mp.floor(x)), 1
x = 1 / (x - mp.floor(x))
worst = None
for _ in range(60):
    a = int(mp.floor(x))
    x = 1 / (x - a)
    p0, q0, p1, q1 = p1, q1, a * p1 + p0, a * q1 + q0
    for (N, s) in ((p1, q1), (p1 + 1, q1), (p0, q0)):
        if N * mp.log(2) - s * mp.log(3) > 0 and s >= 1:
            Lam = N * mp.log(2) - s * mp.log(3)
            k = 1
            while 10 ** k < 2 * s:
                k += 2
            bound = 1 / (2 * mp.mpf(10) ** (mp.mpf(949) * k / 50))
            assert Lam > bound
            ratio = mp.log10(Lam / bound)
            if worst is None or ratio < worst[0]:
                worst = (ratio, N, s)
print("lemma (2) holds on tested convergent pairs; smallest log10(Lambda/bound) =", mp.nstr(worst[0], 6), "at s =", worst[2])

# Identity check of (4) for k=1 on a few (N,s) with s<N<=2s
k = 1
c = poly(k); d = 11; L = 2**7 * lcm(*range(1, 12))
def Ia(a):
    r = sum(F(cj, j - d) * (F(a + 1) ** (j - d) - F(a) ** (j - d)) for j, cj in enumerate(c) if j != d)
    return c[d] * mp.log(mp.mpf(a + 1) / a) + mp.mpf(r.numerator) / r.denominator
for (N, s) in ((8, 5), (19, 12), (65, 41), (2, 1), (16, 10)):
    Lam = N * mp.log(2) - s * mp.log(3)
    S = (N - 2 * s) * Ia(2) + (N - s) * Ia(3)
    val = L * (S - c[d] * Lam)
    assert abs(val - mp.nint(val)) < mp.mpf(10) ** -200
    assert (Lam > 0) == (mp.nint(val) >= 1)
    print(f"(N,s)=({N},{s}), Lambda>0: {Lam>0}: L(S-c_d Lambda) = {mp.nint(val)}, L*S = {mp.nstr(L*S,5)}")
