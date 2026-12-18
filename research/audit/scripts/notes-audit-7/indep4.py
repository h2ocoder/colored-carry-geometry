# Independent, vectorised re-implementation of the window searches of section 5.3 (not the repo script).
import sys, time, itertools
from math import gcd, log, log2, ceil, comb
from fractions import Fraction as F
import numpy as np

def carry(w):
    N, c, D = 1, 0, 1
    for a in w:
        ca = 3**(a-1) - 2**(a-1)
        N, c, D = 3**a * N, 3**a * c + ca * D, D * 2**(a+1)
    return c
def words(S, r):
    if r == 1:
        if S >= 2: yield (S,)
        return
    for a in range(2, S - 2*(r-1) + 1):
        for rest in words(S-a, r-1):
            yield (a,) + rest

def all_pairs(Smax):
    """dict ratio(h,k with h>k) -> list of (S, r, g, w_lo, w_hi)"""
    tab = {}
    for S in range(2, Smax+1):
        for r in range(1, S//2+1):
            ws = sorted(words(S, r), key=carry); cs = [carry(w) for w in ws]
            for i in range(len(ws)):
                for j in range(i+1, len(ws)):
                    g = gcd(cs[i], cs[j])
                    tab.setdefault((cs[j]//g, cs[i]//g), []).append((S, r, g, ws[i], ws[j]))
    return tab

_comp = {}
def comps(V, b):
    key = (V, b)
    if key not in _comp:
        # compositions of V into b positive parts via combinations of cut points
        if b == 1:
            arr = np.array([[V]], dtype=np.int64)
        else:
            cuts = np.array(list(itertools.combinations(range(1, V), b-1)), dtype=np.int64).reshape(-1, b-1)
            full = np.concatenate([np.zeros((len(cuts),1),dtype=np.int64), cuts, np.full((len(cuts),1), V, dtype=np.int64)], axis=1)
            arr = np.diff(full, axis=1)
        _comp[key] = arr
    return _comp[key]

L3 = log2(3)
def exact_G(types, vs):
    b = len(types); G = 0
    for i in range(b):
        S, K, g = types[i]
        e3 = vs[i] + sum(types[j][0] + vs[j] for j in range(i+1, b))
        e2 = sum(types[j][1] + 2*vs[j] for j in range(i))
        G += g * 3**e3 * 2**e2
    return G
def orbit(types, vs, k, y0):
    ys = [y0]; y = y0
    for (S, K, g), v in zip(types, vs):
        y = (3**S * y + k*g) / 2**K * F(3**v, 4**v); ys.append(y)
    return ys

def search(types, h, k, st, detail):
    b = len(types)
    Ssum = sum(t[0] for t in types); Ksum = sum(t[1] for t in types)
    N, D = 3**Ssum, 2**Ksum
    # least V >= b with h D 4^V > k N 3^V
    V = b
    while h*D*4**V <= k*N*3**V: V += 1
    xpos = (log(76/75) + (b-1)*log(6/5))/log(4/3); xneg = (log(75/74) + (b-1)*log(5/4))/log(4/3)
    below = max(2, ceil(xneg)); above = max(1, ceil(xpos) - 1)
    Sarr = np.array([t[0] for t in types], dtype=np.float64); Karr = np.array([t[1] for t in types], dtype=np.float64)
    lg = np.array([log2(t[2]) for t in types])
    for VV in range(max(b, V - below), V + above + 1):
        Delta = h*D*4**VV - k*N*3**VV; ad = abs(Delta); lad = log2(ad)
        C = comps(VV, b).astype(np.float64)
        st['windows'] += len(C)
        # e3_i = v_i + sum_{j>i}(S_j+v_j) ; e2_i = sum_{j<i}(K_j+2v_j)
        SV = Sarr + C; KV = Karr + 2*C
        suf = np.cumsum(SV[:, ::-1], axis=1)[:, ::-1]      # sum_{j>=i}
        e3 = C + suf - SV
        pre = np.cumsum(KV, axis=1) - KV
        lt = lg + e3*L3 + pre - lad
        ratio = np.exp2(lt).sum(axis=1)                    # G/|Delta| approx
        mx = ratio.max()
        if mx > st['maxratio'][0]:
            st['maxratio'] = (mx, types, h, k, tuple(int(x) for x in comps(VV,b)[ratio.argmax()]))
        idx = np.nonzero(ratio >= 1 - 1e-9)[0]
        for ii in idx:
            vs = tuple(int(x) for x in comps(VV, b)[ii])
            G = exact_G(types, vs)
            if ad > G: continue
            st['a'] += 1
            ys = orbit(types, vs, k, F(k*k*G, Delta))
            assert ys[b] == F(h, k)*ys[0]
            okb = all(abs(y) >= k for y in ys)
            tmin = 5 if Delta > 0 else 1
            okc = abs(ys[0]) >= tmin*3**vs[b-1]*k*k and all(abs(ys[i]) >= 3**vs[i-1]*k for i in range(1, b))
            st['b'] += okb; st['c'] += okc
            if G % ad == 0: st['hits'].append((types, h, k, vs))
            if okb or detail:
                st['list'].append((types, h, k, vs, Delta > 0, float(F(ad, G)), okb, [float(abs(y)/k) for y in ys]))

def run(mode, Smax, b, detail=False):
    t0 = time.time()
    tab = all_pairs(Smax)
    st = dict(sequences=0, windows=0, a=0, b=0, c=0, hits=[], list=[], maxratio=(0,))
    if mode == 'mixed':
        shared = {hk: v for hk, v in tab.items() if len(v) >= 2}
        st['shared'] = len(shared)
        for (h, k), prs in sorted(shared.items()):
            types = [(S, S+r, g) for S, r, g, _, _ in prs]
            assert len(set(types)) == len(types)
            for tup in itertools.product(types, repeat=b):
                if len(set(tup)) == 1: continue
                st['sequences'] += 2
                search(list(tup), h, k, st, detail); search(list(tup), k, h, st, detail)
    else:
        for (h, k), prs in tab.items():
            for S, r, g, _, _ in prs:
                st['sequences'] += 2
                search([(S, S+r, g)]*b, h, k, st, detail); search([(S, S+r, g)]*b, k, h, st, detail)
    st['time'] = round(time.time() - t0, 1)
    return st

if __name__ == '__main__':
    mode, Smax, b = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
    st = run(mode, Smax, b)
    mr = st['maxratio']
    print({k: v for k, v in st.items() if k not in ('list', 'maxratio')})
    print('closest |Delta|/G ~', 1/mr[0], mr[1:])
    L = st['list']
    print('windows passing (b):', len(L))
    from collections import Counter
    print(Counter((h, k) for _, h, k, *_ in L))
    for (types, h, k, vs, pos, r, okb, ysk) in L[:200]:
        print(types, h, k, vs, 'pos' if pos else 'neg', round(r, 4), [round(x, 3) for x in ysk])
