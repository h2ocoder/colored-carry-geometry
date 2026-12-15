"""Exact tests for the height-sensitive proper-trace-period bound."""
from itertools import product
from math import gcd, isqrt
from random import Random
import json


def strip6(g):
    for p in (2, 3):
        while g % p == 0:
            g //= p
    return g


def cycle(w):
    n, s = len(w), sum(w)
    H = 0
    for i, a in enumerate(w):
        if a:
            H = 3*H + 2**i
    D = 2**n - 3**s
    g = gcd(H, D)
    q, x = D//g, H//g
    xs = []
    for a in w:
        assert x > 0 and x % 2 == a and gcd(x, q) == 1
        xs.append(x)
        x = (3*x+q)//2 if a else x//2
    assert x == xs[0] and len(set(xs)) == n
    return xs, q, D


def check(w, stats, lags=None):
    n, s = len(w), sum(w)
    xs, q, D = cycle(w)
    L = min(xs)
    i0 = xs.index(L)
    X, W = xs+xs, w+w
    A, B = 3**s, 2**n
    Z = 2*L+q
    h = isqrt(n//2)
    if 2*h*h < n:
        h += 1
    stats['cycles'] += 1
    stats['integral_cycles'] += q == 1
    for d in range(1,n) if lags is None else lags:
        g = strip6(gcd(*(X[i+d]-xs[i] for i in range(n))))
        r = sum(w[i] != W[i+d] for i in range(n))
        assert r > 0 and r % 2 == 0
        assert X[i0+d] >= L+g
        assert (L+g)*A <= X[i0+d]*A <= L*3**(r//2)*B
        assert g <= 3**(n//r)-2**(n//r)
        # Shifted coordinates remove the entire correction product.
        assert 2*g <= Z*(3**(r//2)-1)
        assert 2*g < Z*3**h
        # A quadratic bound using a conservative integral log floor.
        k = 0
        while 3**(k+1) <= g:
            k += 1
        j = 0
        while Z > 2*3**j:
            j += 1
        assert 2*k*(k-j) < n if k else True
        stats['lags'] += 1
        stats['nontrivial_lags'] += g > 1
        stats['strictly_improved_ratio_bounds'] += (Z*(3**(r//2)-1))*A < 2*L*(3**(r//2)*B-A)
        stats['uniform_bound_improves_carry_bound'] += Z*3**h < 2*(3**(n//r)-2**(n//r))
        if g > stats.get('max_content',0):
            stats['max_content'] = g
        if g > 3**h and r == 2 and 2**n < 9*3**s:
            stats['near_resonant_counterexample'] = {'n':n,'s':s,'q_bits':q.bit_length(),'L_bits':L.bit_length(),'g_bits':g.bit_length(),'g':str(g),'lag':d,'r':r}
    return q, L


def check_open(xs, stats):
    for d in range(1,min(16,len(xs))):
        for i in range(0,len(xs)-d-1,7):
            X, Y = 2*xs[i]+1, 2*xs[i+d]+1
            u = v = 0
            g = 0
            conflicts = []
            for t in range(min(25,len(xs)-i-d-1)+1):
                x,y = xs[i+t],xs[i+t+d]
                z,w = 2*x+1,2*y+1
                g = gcd(g,y-x)
                assert w*X <= z*max(X,Y)*3**u
                assert z*Y <= w*max(X,Y)*3**v
                stats['open_ratio_checks'] = stats.get('open_ratio_checks',0)+2
                if Y <= X and y > x and g:
                    m = strip6(g)
                    assert 2*m <= z*(3**u-1)
                    if len(conflicts)>=2:
                        gap = min(b-a for a,b in zip(conflicts,conflicts[1:]))
                        assert m <= 3**gap-2**gap
                    stats['open_reversal_checks'] = stats.get('open_reversal_checks',0)+1
                    if m>1:
                        stats['open_nontrivial_reversal_checks'] = stats.get('open_nontrivial_reversal_checks',0)+1
                if x%2 != y%2:
                    conflicts.append(t)
                    u += y%2
                    v += x%2


def lift(w):
    A,C=1,0
    for i,a in enumerate(w):
        if a:
            A,C=3*A,3*C+2**i
    M=2**len(w)
    return (-C*pow(A,-1,M))%M or M


def run():
    stats = dict(cycles=0, integral_cycles=0, lags=0, nontrivial_lags=0, strictly_improved_ratio_bounds=0, uniform_bound_improves_carry_bound=0)
    for n in range(2,15):
        for w in product((0,1),repeat=n):
            if not sum(w) or 3**sum(w)>=2**n or any(w>=w[d:]+w[:d] for d in range(1,n)):
                continue
            check(w,stats)
    for text in ('1000100110001101','100100101100101111'):
        check(tuple(map(int,text)),stats)
    rng = Random(61215)
    for _ in range(300):
        n = rng.randrange(15,129)
        s = rng.randrange(1,n)
        w = [1]*s+[0]*(n-s)
        rng.shuffle(w)
        w = tuple(w)
        if 3**s>=2**n or any(w==w[d:]+w[:d] for d in range(1,n)):
            continue
        check(w,stats)
    for d in (3,5,9,17,33,65,129,257):
        w = (0,)*d+(1,)+(0,)*(d-1)
        q,L = check(w,stats,[d])
        xs,_,_ = cycle(w)
        g = strip6(gcd(*(xs[(i+d)%(2*d)]-xs[i] for i in range(2*d))))
        assert g == 2**d-1 and q == 2**(2*d)-3 and L == 1
    for d in (17,33,65,129,257,513):
        k = 0
        while 3**(2*k+3)<2**(2*d):
            k += 1
        U = (1,)*k+(0,)*(d-1-k)
        w = (0,)+U+(1,)+U
        assert 3**sum(w)<2**len(w)<9*3**sum(w)
        check(w,stats,[d])
    for x in list(range(1,501))+[lift([rng.randrange(2) for _ in range(100)]) for _ in range(40)]:
        xs = []
        for _ in range(150):
            if x in xs:
                break
            xs.append(x)
            x = (3*x+1)//2 if x%2 else x//2
        check_open(xs,stats)
    assert stats['integral_cycles']==1 and stats['nontrivial_lags']>0
    print(json.dumps(stats,indent=2,sort_keys=True))

if __name__=='__main__':
    assert __debug__
    run()
