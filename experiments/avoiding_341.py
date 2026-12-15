"""Exact checks for research/Avoiding-341.md. Python 3, standard library."""
from fractions import Fraction
from hashlib import sha256
from math import gcd
import json

M = 341
BASE = 263
A = "11221212122211221212212121221212212122122112212121222"
B = "11221212122122121221212212122112212121222"
WORDS = {"A": A, "B": B}


def affine(w):
    # At the end the map is (3^s x + C) / 2^N.
    C = N = 0
    for e in map(int, w):
        C = 3*C+(1 << N)
        N += e
    return len(w), N, C


def residue_action(w, m):
    s, N, C = affine(w)
    inv = pow(2, -N, m)
    return pow(3, s, m)*inv % m, C*inv % m


def block(w):
    r, N = BASE, 0
    residues, prefixes = [r], [(Fraction(1), 0, 0)]
    for j, e in enumerate(map(int, w), 1):
        assert e in (1, 2)
        r = (3*r+1)*pow(2, -e, M) % M
        residues.append(r)
        N += e
        prefixes.append((Fraction(3**j, 2**N), j, N))
    assert r == BASE and all(gcd(v, M) == 1 for v in residues)
    return dict(word=w, steps=len(w), halvings=N, residues=residues,
                argmin=min(prefixes)[1:], argmax=max(prefixes)[1:],
                actions={p: residue_action(w, p) for p in (11, 31, 7)})


def word_for(a, b):
    # Counts give a net multiplier strictly between 2^(-c) and 1.
    # The boundary comparison with c reduces to 3^s versus 2^N.
    assert a % 30 == b % 30 == 1 and a >= 1 and b >= 1
    s, N = 53*a+41*b, 84*a+65*b
    assert (3**41 << N) < (3**s << 65) and 3**s < 2**N
    assert 2*(3**33 << N) < 5*(3**s << 51)
    t, H = 94, 149
    suffix = []
    for _ in range(a+b-2):
        if 3**t < 2**H:
            suffix.append("A")
            t, H = t+53, H+84
        else:
            suffix.append("B")
            t, H = t+41, H+65
    assert (t, H) == (s, N)
    for order in ("AB", "BA"):
        names = order+"".join(suffix)
        w = "".join(WORDS[z] for z in names)
        assert names.count("A") == a and names.count("B") == b
        if residue_action(w, 7)[1]:
            return names, w
    raise AssertionError("Both orders had a fixed point modulo 7")


def truncated(num, den, digits=8):
    q, r = divmod(num*(10**digits)//den, 10**digits)
    return str(q)+"."+str(r).zfill(digits)


def integer_passage(w, p, q, length):
    # The 94-step example permits 93 above-start steps in this rotation.
    ratios, h = [], 0
    for j, e in enumerate(map(int, w)):
        ratios.append(Fraction(3**j, 2**h))
        h += e
    k = ratios.index(min(ratios))
    for e in map(int, w[:k]):
        p, r = divmod(3*p+q, 1 << e)
        assert r == 0
    v = (w[k:]+w[:k])[:length]
    m = M << (sum(map(int, v))+1)
    x = p*pow(q, -1, m) % m
    # Use the smallest representative in these two concrete examples.
    assert x % 2 and gcd(x, M) == 1
    start = x
    values = []
    h = 0
    for j, e in enumerate(map(int, v), 1):
        h += e
        assert 3**j > 2**h
        x, r = divmod(3*x+1, 1 << e)
        assert r == 0 and x % 2 == 1 and gcd(x, M) == 1
        assert x > start and 2*x < 5*start
        values.append(x)
    return dict(rotation=k, steps=length, word=v, halvings=h, start=start,
                least_later=min(values), largest=max(values), last=values[-1])


def example(a, b):
    names, w = word_for(a, b)
    s, N, C = affine(w)
    D = (1 << N)-3**s
    assert D > 0 and gcd(D, M) == 1 and D % 7 == 0 and C % 7
    g = gcd(C, D)
    p, q = C//g, D//g
    assert q % 7 == 0 and gcd(q, 6*M) == 1 and p % 7
    assert p % M == BASE*q % M
    assert gcd(s, N) == 1  # Primitive for the two examples here.
    z = low = high = p
    for e in map(int, w):
        assert z % 2 and gcd(z, M) == 1
        z, r = divmod(3*z+q, 1 << e)
        assert r == 0 and z > 0
        low, high = min(low, z), max(high, z)
    assert z == p and 2*high < 5*low
    assert 3*D*low >= 3**s*q
    assert high*(3**s << 51) <= low*(3**33 << N)
    data = dict(a=a, b=b, order=names, steps=s, halvings=N,
                denominator_bits=q.bit_length(),
                minimum_truncated=truncated(low, q),
                maximum_truncated=truncated(high, q),
                ratio_truncated=truncated(high, low))
    if a == b == 1:
        data.update(numerator=p, denominator=q,
                    integer_passages=[integer_passage(w, p, q, l) for l in (20, 93)])
    return data


ROOT=125
def band(length, low, high, root=None, *, joint=False):
    """Reachable masks by total halvings, with optional witness extraction."""
    allowed = (lambda r: r%M != 0) if joint else (lambda r: gcd(r,M)==1)
    edges = {e:[1 << ((3*r+1)*pow(2,-e,M) % M) if allowed(3*r+1) else 0
                for r in range(M)] for e in [1,2]}
    units=sum(1<<r for r in range(M) if allowed(r))
    live={0:units if root is None else 1<<root}
    history=[live]
    l,h = low.denominator, high.denominator
    for j in range(1,length+1):
        l*=3
        h*=3
        new={}
        for E,reached in live.items():
            for e in (1,2):
                n=E+e
                if l < low.numerator << n or h > high.numerator << n:
                    continue
                out=0
                mask=reached
                f=edges[e]
                while mask:
                    bit=mask & -mask
                    out |= f[bit.bit_length()-1]
                    mask -= bit
                if out:
                    new[n]=new.get(n,0)|out
        live=new
        if not live:
            return j
        if root is not None:
            history.append(live)
    if root is None:return None
    terminals=[E for E,mask in live.items() if mask>>root & 1]
    if not terminals:return None
    E=min(terminals)
    word=[]
    r=root
    for layer in reversed(history[:-1]):
        for e in (1,2):
            u=((r<<e)-1)*pow(3,-1,M)%M
            if layer.get(E-e,0)>>u & 1:
                word.append(str(e))
                E-=e
                r=u
                break
        else:raise AssertionError("backtracking failed")
    assert r==root and E==0
    return ''.join(reversed(word))


def verify_word(w, low, high, expected):
    """Independent replay, including integer comparisons at every prefix."""
    h = 0
    r = ROOT
    l, u = low.denominator, high.denominator
    for e in map(int, w):
        assert e in (1, 2)
        r = (3*r+1)*pow(2, -e, M) % M
        assert gcd(r, M) == 1
        h += e
        l *= 3
        u *= 3
        assert l >= low.numerator << h and u <= high.numerator << h
    assert r == ROOT
    actions = {p:residue_action(w,p) for p in (11,31,7)}
    assert actions == expected
    return dict(steps=len(w), halvings=h, actions=actions,
                sha256=sha256(w.encode("ascii")).hexdigest())


def small_starts(cutoff, ratio):
    # Ignore divisibility entirely. Starts 1 < x < cutoff.
    depth = 24
    base = 1001
    low = 1-Fraction(depth, 3*base)
    assert 3*ratio+Fraction(1, base) < 8
    words = [(0,0)]
    for j in range(1,depth+1):
        words = [(h+e,3*C+2**h) for h,C in words for e in (1,2)
                 if low <= Fraction(3**j,2**(h+e)) <= ratio]
    assert len(words) == 256 and {h for h,_ in words} == {37,38}
    candidates = set()
    for h,C in words:
        m = 2**(h+1)
        assert m > cutoff
        x = (2**h-C)*pow(3**depth,-1,m) % m
        if base <= x < cutoff:
            candidates.add(x)
    assert len(candidates) == 68

    def first_exit(x):
        y = x
        for j in range(1,29):
            y = 3*y+1
            y //= y & -y
            if y < x or y > ratio*x:
                return j
        raise AssertionError("Small start remains in band")

    first = max((first_exit(x), x) for x in range(3, base, 2))
    second = max((first_exit(x), x) for x in candidates)
    assert first == (8,71) and second == (28,96485827655)
    return dict(depth=depth, words=len(words), candidates=len(candidates),
                maximum_below_1001=first, maximum_below_cutoff=second)


def narrow():
    K = 95596
    X = 10**11
    bottom = Fraction(2453355, 10**6)
    upper = Fraction(2453365, 10**6)
    width = Fraction(24533649, 10**7)
    assert 3*bottom+Fraction(1,X) < 8
    stop = band(K, 1-Fraction(K, 3*X), bottom)
    assert stop == K
    inv_c = Fraction(3**15601, 2**24727)
    inv_d = Fraction(2**50508, 3**31867)
    assert inv_c < 1 and inv_d < 1
    assert 31867*24727-15601*50508 == 1
    a, b = width*inv_c, width*inv_c*inv_d
    p = band(31867, Fraction(1), a, ROOT)
    q = band(15601, inv_c, b, ROOT)
    assert isinstance(p,str) and isinstance(q,str)
    assert sum(map(int,p)) == 50508 and sum(map(int,q)) == 24727
    P = verify_word(p, Fraction(1), a, {11:(3,3),31:(6,26),7:(3,4)})
    Q = verify_word(q, inv_c, b, {11:(2,7),31:(24,8),7:(5,2)})
    assert residue_action(p+q,7) == (1,1)
    assert residue_action(q+p,7) == (1,3)
    # Integer representatives from the narrow pair of words.
    small = max(Fraction(3**j, 2**h) for j in range(1,25) for h in range(j,2*j+1)
                if Fraction(3**j, 2**h) <= width)
    assert small == Fraction(3**21, 2**32)
    assert small*Fraction(2047,2046) < upper
    assert width*(1+Fraction(25, 3*M*2**26)) < upper
    return dict(small=small_starts(X, bottom),
                lower=dict(start_at_least=X, ratio=str(bottom), extinction=stop),
                upper=dict(root=ROOT, width=str(width), ratio=str(upper),
                           A=P, B=Q))


def main():
    P, Q = block(A), block(B)
    assert (P["steps"], P["halvings"]) == (53, 84)
    assert (Q["steps"], Q["halvings"]) == (41, 65)
    assert P["argmin"] == (41, 65) and Q["argmin"] == (29, 46)
    assert P["argmax"] == Q["argmax"] == (9, 13)
    assert P["actions"] == {11: (1, 0), 31: (22, 26), 7: (5, 5)}
    assert Q["actions"] == {11: (8, 7), 31: (13, 6), 7: (3, 3)}
    assert residue_action(A+B, 7) == (1, 4)
    assert residue_action(B+A, 7) == (1, 6)
    assert 3**53 > 2**84 and 3**41 < 2**65
    # The exact multiplicative width, with common budget offsets included.
    dc = Fraction(3**12, 2**19)
    c = Fraction(2**65, 3**41)
    lower = min(Fraction(3**41, 2**65), c*Fraction(3**29, 2**46))
    upper = max(c, dc)*Fraction(3**9, 2**13)
    assert lower == 1/dc and upper/lower == Fraction(3**33, 2**51)
    assert upper/lower < Fraction(247, 100)
    assert upper/lower*Fraction(2047, 2046) < Fraction(5, 2)
    return dict(base=BASE, A=P, B=Q, multiplier_width=str(upper/lower),
                examples=[example(1, 1), example(331, 61)], narrow=narrow())


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    print(json.dumps(main(), indent=2))
