# Independent recomputation of the three long windows of section 5.4 (own code, iterate the true maps)
from fractions import Fraction as F
import json
d = json.load(open('experiments/two_copies_windows_results.json'))
S, K = 5, 7; N, D = 3**S, 2**K
for lw in d['long_windows']:
    h, k, b, V, vs = lw['h'], lw['k'], lw['b'], lw['V'], lw['vs']
    assert len(vs) == b and sum(vs) == V and min(vs) >= 1
    c1, c2 = k*1, h*1      # g = 1: carries are k and h -> 61/67
    assert {c1, c2} == {61, 67}
    # affine map of the first copy by composition: x -> (P x + C)/Q
    P, C, Q = 1, 0, 1
    for v in vs:
        # y' = 3^v/4^v * (N y + c1)/D
        P, C, Q = 3**(S+v)*P, 3**(S+v)*C + 3**v*c1*Q, Q*2**(K+2*v)
    assert P == 3**(5*b+V) and Q == 2**(7*b+2*V)
    Delta = h*Q - k*P
    y0 = F(k*C, Delta)      # fixed point of S_lambda^-1 Omega : (P y + C)/Q = (h/k) y
    G = C // k; assert C % k == 0
    t = F(G, Delta)
    assert y0 == k*k*t
    ys = [y0]; y = y0
    for v in vs:
        z = (N*y + c1)/D
        y = z*F(3**v, 4**v)
        ys.append(y)
    assert ys[-1] == F(h, k)*y0
    # second copy
    y2 = ys[-1]; ys2 = [y2]
    for v in vs:
        z = (N*y2 + c2)/D
        y2 = z*F(3**v, 4**v); ys2.append(y2)
    assert all(ys2[i] == F(h, k)*ys[i] for i in range(b+1))
    sign = 1 if Delta > 0 else -1
    assert all((yy > 0) == (sign > 0) for yy in ys)
    tmin = 5 if Delta > 0 else 1
    m0 = abs(ys[0])/(tmin*3**vs[b-1]*k*k)
    ms = [abs(ys[i])/(3**vs[i-1]*k) for i in range(1, b)]
    mm = min([m0]+ms)
    arg = ([m0]+ms).index(mm)
    print(dict(b=b, V=V, lam=f'{h}/{k}', sign=sign, margin=float(mm), argmin=arg, m0=float(m0), bits=abs(Delta).bit_length(),
               divides=(G % abs(Delta) == 0), t_approx=float(t), log2_absDelta=abs(Delta).bit_length(),
               min_abs_y_over_k=float(min(abs(yy) for yy in ys)/k), maxv=max(vs),
               den_y0=y0.denominator.bit_length(), t0_abs=float(abs(t)/3**vs[b-1])))
    # distortion check: lambda/theta = prod(1 + c/(N y_i))
    prod = F(1)
    for yy in ys[:-1]: prod *= 1 + F(c1, N*yy)
    assert prod == F(h, k)*F(Q, P)
    print('   |lambda/theta - 1| =', float(abs(F(h*Q, k*P) - 1)), ' sum 1/|y_i| =', float(sum(1/abs(yy) for yy in ys[:-1])))
    # ternary/odd conditions that an integral solution would need: t0 ≡ 5 mod 6 can't be checked on rationals
a, bb = 67*3**275, 61*2**436
print('rel diff 67*3^275 vs 61*2^436:', float(F(abs(a-bb), bb)), float(F(abs(a-bb), a)), 'bits of diff', abs(a-bb).bit_length(), 'sign(61*2^436-67*3^275)', 1 if bb > a else -1)
print('balanced vs for 38/85:', [(85*(i+1))//38 - (85*i)//38 for i in range(38)] == d['long_windows'][0]['vs'])
