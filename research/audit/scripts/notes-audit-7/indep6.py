# Synthetic test of Prop. 2's descent and of the algebra of Thm 1 / section 1.2 (exact arithmetic).
# "Carries" here are arbitrary odd integers c_i = k g_i prime to 3 (not carries of words): the descent uses only
# N odd, D even, c odd.  We force Delta | G by solving for g_0 mod Delta.
import random
from fractions import Fraction as F
from math import gcd
rng = random.Random(12345)
done = 0; signs = {1:0, -1:0}
while done < 400:
    b = rng.randrange(1, 6)
    h, k = rng.choice([(67,61),(61,67),(7,5),(5,7),(11,13),(233,203),(355,197),(13,5),(25,49),(49,25)])
    S = [rng.randrange(2, 12) for _ in range(b)]
    r = [rng.randrange(1, s//2+1) for s in S]
    K = [s+rr for s, rr in zip(S, r)]
    v = [rng.randrange(1, 6) for _ in range(b)]
    P = 3**(sum(S)+sum(v)); Q = 2**(sum(K)+2*sum(v))
    Delta = h*Q - k*P
    assert gcd(abs(Delta), 6*h*k) == 1            # remark 1 of section 1.2 (needs only h,k coprime, prime to 6)
    g = [rng.randrange(1, 10**4)*6 + rng.choice([1,5]) for _ in range(b)]   # odd, prime to 3
    coef = []
    for i in range(b):
        e3 = v[i] + sum(S[j]+v[j] for j in range(i+1, b)); e2 = sum(K[j]+2*v[j] for j in range(i))
        coef.append(3**e3 * 2**e2)
    ad = abs(Delta)
    if ad == 1: continue
    rest = sum(g[i]*coef[i] for i in range(1, b))
    g0 = (-rest * pow(coef[0], -1, ad)) % ad
    if g0 % 2 == 0: g0 += ad
    if g0 % 3 == 0: g0 += 2*ad
    if g0 % 3 == 0 or g0 % 2 == 0: continue
    g[0] = g0
    G = sum(g[i]*coef[i] for i in range(b)); assert G % ad == 0
    t = G // Delta
    C = k*G
    # window affine: Q y_b = P y_0 + C
    y0 = k*k*t
    ys = [F(y0)]; zs = []
    y = F(y0)
    for copy, scale in ((0, k), (1, h)):
        for i in range(b):
            z = (3**S[i]*y + scale*g[i]) / 2**K[i]
            y = z * F(3**v[i], 4**v[i]); zs.append(z); ys.append(y)
    assert ys[b] == h*k*t and ys[2*b] == h*h*t
    assert Q*ys[b] == P*ys[0] + C
    assert all(x.denominator == 1 for x in ys) and all(x.denominator == 1 for x in zs), (b, h, k)
    assert all(int(x) % 2 == 1 for x in ys)                    # all valleys odd (so nonzero)
    assert all(ys[i+b]*k == ys[i]*h for i in range(b+1)) and all(zs[i+b]*k == zs[i]*h for i in range(b))
    assert t % 3**v[b-1] == 0                                   # 3^{v_{b-1}} | t
    # reduced form: y_i = 3^{v_{i-1}} k u_i (0<i<=b), u_0 = k t0, u_b = h t0
    t0 = t // 3**v[b-1]
    u = [k*t0] + [ys[i] / (3**v[i-1]*k) for i in range(1, b+1)]
    assert all(x.denominator == 1 for x in u[1:]) and u[b] == h*t0
    for i in range(b):
        vm = v[i-1] if i > 0 else v[b-1]
        assert 2**(K[i]+2*v[i]) * u[i+1] == 3**(S[i]+vm) * u[i] + g[i]
    # distortion and tau
    theta = F(P, Q); lam = F(h, k)
    prod = F(1)
    for i in range(b): prod *= 1 + F(k*g[i], 3**S[i]*ys[i])
    assert prod == lam/theta
    tau = F(C, Q)
    th = [F(3**(S[i]+v[i]), 2**(K[i]+2*v[i])) for i in range(b)]
    tau2 = F(0)
    for i in range(b):
        pr = F(1)
        for j in range(i, b): pr *= th[j]
        tau2 += F(k*g[i], 3**S[i]) * pr
    assert tau == tau2 and abs(lam - theta) == tau/(k*k*abs(t))
    signs[1 if Delta > 0 else -1] += 1
    done += 1
print('synthetic windows with Delta | G checked:', done, signs)

# within-word descent with real words: if y and z=(N y + c)/D are integers then every run boundary is an integer
def words(S, r):
    if r == 1:
        if S >= 2: yield (S,)
        return
    for a in range(2, S - 2*(r-1) + 1):
        for rest in words(S-a, r-1):
            yield (a,) + rest
cnt = 0
for S in range(2, 13):
    for r in range(1, S//2+1):
        for w in words(S, r):
            N, c, D = 1, 0, 1
            for a in w:
                ca = 3**(a-1) - 2**(a-1); N, c, D = 3**a*N, 3**a*c + ca*D, D*2**(a+1)
            y = (-c * pow(N, -1, D)) % D
            for yy in (y, y - D, y + 3*D):
                x = F(yy); ok = True
                for a in w:
                    x = (3**a*x + 3**(a-1) - 2**(a-1)) / 2**(a+1)
                    assert x.denominator == 1
                    # the previous point must be odd (run length >= 2) -- check v2(6x+2) = a on the predecessor is implied
                cnt += 1
print('within-word integrality checks:', cnt)
