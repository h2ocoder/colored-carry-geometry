"""Independent checks for Drop-phase-lock.md (auditor's script). Exact rationals."""
from fractions import Fraction as Fr
from itertools import product
import mpmath
mpmath.mp.dps = 50

O, A, S, H = '11', '110', '1', '1000'
Z = S+H
v = Fr(9, 8)

from functools import lru_cache
@lru_cache(maxsize=None)
def aff(word):
    """return (slope, intercept) of the shortened-map composite x -> slope*x + icpt"""
    a, c = Fr(1), Fr(0)
    for bit in word:
        if bit == '1':
            a, c = 3*a/2, (3*c+1)/2
        else:
            a, c = a/2, c/2
    return a, c

def comp(*maps):
    """time-order composition of affine maps (slope, icpt)"""
    a, c = Fr(1), Fr(0)
    for (s, d) in maps:
        a, c = s*a, s*c+d
    return a, c

def G(b): return v**(b+2)/2

# basic maps
assert aff(O) == (Fr(9, 4), Fr(5, 4))
assert aff(A) == (v, Fr(5, 8))
assert aff(Z) == (Fr(9, 32), Fr(5, 32))
assert aff(H) == (Fr(3, 16), Fr(1, 16))

def flanks(b, order, p=None):
    if order == 1: return O+A*p, A*(b-p)+Z
    if order == 2: return O+A*p, A*(b-p-1)+S+A+H
    if order == 3: return O+A*b+S, H

def all_orders(b):
    for p in range(b+1): yield (1, p)
    for p in range(b): yield (2, p)
    yield (3, None)

# 1. slopes of bare words and intercepts > 1
for b in (3, 4):
    for (o, p) in all_orders(b):
        L, R = flanks(b, o, p)
        s, d = aff(L+R)
        assert s == G(b), (b, o, p)
        assert d > 1
    for term in (O+A*b+Z, O+A*(b-1)+S+A+H):
        s, d = aff(term); assert s == G(b) and d > 1
print('bare-word slopes G_b and intercepts > 1: ok; min bare intercepts',
      {b: float(min(aff(''.join(flanks(b, o, p)))[1] for o, p in all_orders(b))) for b in (3, 4)})

# 2. formula (4) checked by direct composition with a symbolic-ish child (several rational children)
for b in (3, 4):
    for p in range(b+1):
        L, R = flanks(b, 1, p)
        for lc, dc in [(Fr(1), Fr(0)), (Fr(103, 100), Fr(27, 10)), (Fr(11, 10), Fr(3, 2))]:
            lam, d = comp(aff(L), (lc, dc), aff(R))
            e = d - 5*(lam-1); ec = dc - 5*(lc-1)
            t = Fr(9, 32)*v**(b-p)
            assert e == Fr(15, 4) - Fr(20, 9)*lam + t*ec
            assert lam == G(b)*lc
print('formula (4) verified by direct composition')

# middle-interval constants
K = 5-4*Fr(8, 9)**5
K0 = 5*K/9
s, d = aff(O+A*4+S+H)
print('K =', float(K), ' offset B of OA^4SH =', float(d/s), ' K0 =', float(K0))
assert d/s == K0
print('(9/8)K/0.99 =', float(v*K/Fr(99, 100)))
print('z lower bound 2^(-11/4096) =', 2**(-11/4096))

# 3. slope intervals for count words
L99 = Fr(99, 100)
def count_words(h, lo, hi, lower):
    out = []
    def rec(w, a, bnd, F):
        if len(w) == h:
            out.append((tuple(w), a, bnd)); return
        for c in (3, 4):
            F2 = F*G(c)
            a2, b2 = max(a, lower*F2), min(bnd, v*F2)
            if a2 < b2: rec(w+[c], a2, b2, F2)
    rec([], lo, hi, Fr(1))
    return out

def d_value(ws, orders, lam, tail_e, full_terminal=False):
    """unshifted intercept at outer cut. ws counts outer->inner; orders list of (o,p);
    tail: inner block with slope lam/F and shifted intercept tail_e (unshifted d=e+5(l-1))."""
    F = Fr(1)
    for c in ws: F *= G(c)
    lt = lam/F
    m = (lt, tail_e+5*(lt-1))
    for c, (o, p) in zip(reversed(ws), reversed(orders)):
        Lw, Rw = flanks(c, o, p)
        m = comp(aff(Lw), m, aff(Rw))
    assert m[0] == lam
    return m[1]

cw5 = count_words(5, L99, v, L99)
print('five-level count words with nonempty interval:', len(cw5), [w for w, a, b in cw5])
lo_s, hi_s = 10, 0
for w, a, b in cw5:
    for ps in product(*[range(c+1) for c in w]):
        ords = [(1, p) for p in ps]
        for lam in (a, b):
            for te in (0, 5):
                dd = d_value(w, ords, lam, te)
                lo_s = min(lo_s, dd); hi_s = max(hi_s, dd)
print('standard orders, all placements, 5 levels: d in [%.8f, %.8f]' % (lo_s, hi_s))
assert Fr(201, 100) < lo_s and hi_s < Fr(2994, 1000)
# all orders: exact extremes by level-wise optimisation (composite intercept is increasing
# in the inner intercept at fixed slopes, so the extremum over all order combinations is
# obtained by optimising level by level from the inside)
def extreme_all(w, lam, te, best):
    F = Fr(1)
    for c in w: F *= G(c)
    lt = lam/F
    m = (lt, te+5*(lt-1))
    for c in reversed(w):
        cands = [comp(aff(flanks(c, o, p)[0]), m, aff(flanks(c, o, p)[1])) for o, p in all_orders(c)]
        m = best(cands, key=lambda x: x[1])
    return m[1]
hi_all = max(extreme_all(w, lam, 5, max) for w, a, b in cw5 for lam in (a, b))
lo_all = min(extreme_all(w, lam, 0, min) for w, a, b in cw5 for lam in (a, b))
print('all orders, 5 levels: d max %.6f, d min %.6f' % (hi_all, lo_all))
assert hi_all < 3 and lo_all > 1
# short lines: k nodes, all counts 4
G4 = G(4)
assert G4**5/v < L99 and G4**5 < v and G(2)*v < L99 and G(3) < L99
for k in range(2, 6):
    w = (4,)*k
    vals = []
    for ps in product(range(5), repeat=k-1):
        for term in ('Z', 'SAH'):
            # build: inner terminal word then k-1 standard layers
            tw = O+A*4+Z if term == 'Z' else O+A*3+S+A+H
            m = aff(tw)
            for p in reversed(ps):
                Lw, Rw = flanks(4, 1, p)
                m = comp(aff(Lw), m, aff(Rw))
            assert m[0] == G4**k
            vals.append((m[1], term))
    print('k=%d nodes, standard nonterminal layers: d range [%.5f, %.5f]' % (k, min(vals)[0], max(vals)[0]),
          ' standard terminal only min %.5f' % min(x for x, t in vals if t == 'Z'))
print('single terminal d:', float(aff(O+A*4+Z)[1]), float(aff(O+A*3+S+A+H)[1]))

# 4. D certificate
for b in (3, 4):
    lo, hi = max(L99, L99*G(b)), min(v, v*G(b))
    for p in range(b+1):
        t = Fr(9, 32)*v**(b-p)
        for lam in (lo, hi):
            D = Fr(15, 4)-Fr(20, 9)*lam+5*(lam-1)-5*t*(lam/G(b)-1)
            x1, x2 = (2-D)/t, (3-D)/t
            assert 0 < x1 < x2 < 6, (b, p, lam, x1, x2)
print('D certificate ok')
# check the formula d = D + t_r d' by composition
for b in (3, 4):
    for p in range(b+1):
        Lw, Rw = flanks(b, 1, p)
        lc, dc = Fr(105, 100), Fr(23, 10)
        lam, d = comp(aff(Lw), (lc, dc), aff(Rw))
        t = Fr(9, 32)*v**(b-p)
        D = Fr(15, 4)-Fr(20, 9)*lam+5*(lam-1)-5*t*(lam/G(b)-1)
        assert d == D + t*dc
print('d = D + t_r d\' verified')

# residues of endpoints mod 9 and mod 8
def mod_of_word(word, mod2):
    # residue class mod 2^len of starts following word
    k = len(word)
    for x in range(2**k):
        y = x; ok = True
        for bit in word:
            if (y % 2) != int(bit): ok = False; break
            y = y//2 if y % 2 == 0 else (3*y+1)//2
        if ok: return x
print('class of 111 mod 8:', mod_of_word('111', 8), ' 110:', mod_of_word('110', 8), ' 100:', mod_of_word('100', 8))
print('O A 11 class mod 128:', mod_of_word(O+A+'11', 128), ' 110110 mod 64:', mod_of_word('110110', 64))
# u = A(x) mod 9: (9x+5)/8 mod 9
print('A output mod 9:', (5*pow(8, -1, 9)) % 9, ' AZ output mod 81:', (85*pow(256, -1, 81)) % 81,
      ' Z output mod 9:', (5*pow(32, -1, 9)) % 9, ' H of 1 mod 3 (x=1,4,7):', {(3*x+1)*pow(16, -1, 9) % 9 for x in (1, 4, 7)})
def crt(a1, m1, a2, m2):
    for x in range(m1*m2):
        if x % m1 == a1 and x % m2 == a2: return x
print('u mod 1152:', crt(111, 128, 4, 9), ' y mod 5184:', crt(59, 64, 19, 81), ' 19 mod 72 check:', crt(3, 8, 1, 9))
print('F with v3(4F+5)>=3 mod 9:', sorted({F % 9 for F in range(1, 2000) if (4*F+5) % 27 == 0}))

# 5. Clock table: six paired levels, all pair sequences
eta = 6-mpmath.log(2)/mpmath.log(mpmath.mpf(9)/8)
print('eta =', eta, ' rho =', 2*eta, ' G4^8<v<G4^9:', G4**8 < v < G4**9)

def pair_range(lam_lo, lam_hi, prefix=None, levels=6):
    """min/max of d over count words, all paired placements (with given first pair), tails 0..5"""
    lo, hi = 10, 0
    for w, a, b in count_words(levels, lam_lo, lam_hi, Fr(1)):
        npairs = levels//2
        for pairs in product([(1, 2), (2, 1)], repeat=npairs):
            if prefix and pairs[0] != prefix: continue
            ps = [x for pr in pairs for x in pr]
            ords = [(1, p) for p in ps]
            for lam in (a, b):
                for te in (0, 5):
                    dd = d_value(w, ords, lam, te)
                    lo = min(lo, dd); hi = max(hi, dd)
    return lo, hi
print('phase (0,rho): d max %.8f' % pair_range(Fr(1), G4**2)[1])
print('phase (2rho,1): d min %.8f' % pair_range(G4**4, v)[0])
print('phase (rho,3rho/2) first (1,2): d min %.8f' % pair_range(G4**2, G4**3, (1, 2))[0])
print('phase (rho,3rho/2) first (2,1): d max %.8f' % pair_range(G4**2, G4**3, (2, 1))[1])
r_mid = pair_range(G4**2, G4**4)
print('phase (rho,2rho): d range %.5f..%.5f (spans 5/2)' % r_mid)

# 6. shifted crossing windows: e over prefix + 14 paired layers, all pair choices
def e_value(ws, ps, lam, tail_e):
    d = d_value(ws, [(1, p) for p in ps], lam, tail_e)
    return d - 5*(lam-1)
def shifted_range(prefix, lam_lo=Fr(1), lam_hi=v, npairs=7):
    lo, hi = 10, 0
    h = len(prefix)+2*npairs
    for w, a, b in count_words(h, lam_lo, lam_hi, Fr(1)):
        for pairs in product([(1, 2), (2, 1)], repeat=npairs):
            ps = list(prefix)+[x for pr in pairs for x in pr]
            for lam in (a, b):
                for te in (0, 5):
                    ee = e_value(w, ps, lam, te)
                    lo = min(lo, ee); hi = max(hi, ee)
    return lo, hi
for pre in [(), (1,), (2,), (2, 1, 2)]:
    lo, hi = shifted_range(pre)
    print('prefix', pre, 'e in (%.8f, %.8f)' % (lo, hi))
lo, hi = shifted_range((2, 2, 1), Fr(1), Fr(11202, 10000))
print('2,2,1 lam<=1.1202: e min %.8f' % lo)
lo, hi = shifted_range((2, 2, 1), Fr(11213, 10000), v)
print('2,2,1 lam>=1.1213: e max %.8f' % hi)

# 7. return times by rotation (high-precision floats, breakpoints reported)
def returns(a):
    lv = lambda x: mpmath.log(x)/mpmath.log(mpmath.mpf(9)/8)
    x0 = lv(mpmath.mpf(a.numerator)/a.denominator)
    # phase phi in (x0,1); after k layers phi-k*eta mod 1; find first even k>=2 in (x0,1)
    # breakpoints: phi = x0 + {k eta} or {k eta} (mod 1) -> collect, sample midpoints
    pts = set([x0, mpmath.mpf(1)])
    for k in range(1, 400):
        for base in (x0, mpmath.mpf(0)):
            y = base + k*eta
            y = y - mpmath.floor(y)
            if x0 < y < 1: pts.add(y)
    pts = sorted(pts)
    res = []
    gaps = []
    for lo, hi in zip(pts, pts[1:]):
        mid = (lo+hi)/2
        for k in range(2, 400, 2):
            y = mid - k*eta; y = y - mpmath.floor(y)
            if x0 < y < 1:
                break
        if res and res[-1][0] == k: res[-1] = (k, res[-1][1], hi)
        else: res.append((k, lo, hi))
        gaps.append(hi-lo)
    return res, min(gaps)
for a in (Fr(11202, 10000), Fr(11213, 10000)):
    res, mg = returns(a)
    print('returns into (%s, v):' % float(a), [k for k, lo, hi in res], ' min breakpoint gap', mpmath.nstr(mg, 5))
