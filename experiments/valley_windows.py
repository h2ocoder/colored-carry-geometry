"""Exact stress tests of actual integer windows and the signed carry trace."""
from fractions import Fraction as F
from itertools import product, groupby
import json

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def encode(w):
    return ''.join('10'*a if t == 'A' else '0'*a if t == 'E'
                   else '1'*a+'0' for t,a in w)


def lift(bits):
    # Build a legal positive start in [2^200, infinity) by bit lifting.
    n = x = 2**200
    p = 1
    for i,b in enumerate(bits):
        if x%2 != int(b):
            n += 2**i
            x += p
        if b == '1':
            p *= 3
            x = (3*x+1)//2
        else:
            x //= 2
    return n


def group(w):
    # In displacement coordinates n-1, keep the entire W carry together.
    G = []
    for t,a in w:
        if t == 'A':
            G.append((t, 3**a,4**a,0))
        elif t == 'E':
            assert 1 <= a <= 18
            G.append((t,1,2**a,1-2**a))
        else:
            assert a >= 2
            p,q = 3**a,2**(a+1)
            b = 2*p-3*2**a
            if G and G[-1][0] == 'W':
                _,l,m,c = G.pop()
                p,q,b = p*l,q*m,p*c+b*m
            assert 2*(p-q) <= b <= 6*(p-q) and b%4 == 2
            G.append(('W',p,q,b))
    return G


def test(w):
    bits = encode(w)
    n = lift(bits)
    z = n
    for b in bits:
        assert z%2 == int(b)
        z = z//2 if b == '0' else (3*z+1)//2
    X = [n-1]
    D = 1
    r = n
    u = h = v = 0
    J = []
    P = Q = 1
    for t,p,q,c in group(w):
        f,r0 = divmod(p*(r-1)+c,q)
        assert r0 == 0 and f > 0
        x = r
        r = f+1
        X = [p*a for a in X] + ([D*c] if c else [])
        D *= q
        assert sum(X) == D*(r-1)
        if t == 'W':
            assert 0 < q*r-p*x <= 5*(p-q)
            P *= p
            Q *= q
            continue
        if t == 'A':
            weight = (q.bit_length()-1)//2
            u += weight
        else:
            weight = 44
            h += q.bit_length()-1
            v += 1
        assert r > 3**weight and 4**weight*r >= 3**weight*x
        # Exact envelope for every arc ending at this node.
        J.append((weight,P,Q,u+44*v))
        for a,l,m,b in J:
            e = u+44*v-b
            assert r*4**e*Q*l >= 3**(a+e)*P*m
    assert z == r and D == 2**len(bits)
    assert X[0] > 2*sum(map(abs,X[1:]))
    vals = [(abs(a)&-abs(a)).bit_length()-1 for a in X[1:]]
    assert vals == sorted(set(vals))
    assert 3**u * P * n <= 4**u * Q * 2**h * z
    assert max(map(abs,X)) <= z**20*2**(20*h)*3**(7*u)
    return len(bits), len(J)*(len(J)+1)//2, len(X), v


def symbolic(mmax):
    # s,k are the actual prefix counts. The target M^2 >= 3^(3m)
    # is imposed at the END of a stage, before accepting that stage.
    s = k = j = 0
    data = []
    for m in range(1,mmax+1):
        while 3**(2*(s+2*m+2)) < 2**(2*(k+4*m+3))*3**(3*m):
            a = 2 + (j.bit_count()%2)
            j += 1
            s += a
            k += a+1
        s += 2*m+2
        k += 4*m+3
        assert 2**(2*k)*3**(3*m) <= 3**(2*s) < 4*2**(2*k)*3**(3*m)
        # Test both individual endpoint floors on the homogeneous path.
        assert 3**s > 3**m*2**k and 3**(s-m-2) > 3**m*2**(k-2*m-3)
        if m in (1, 8, 32, mmax):
            data.append(dict(m=m, digits=k, odds=s, expanding_fillers=j))
    return data


def prefix_checks(k=14):
    """Check open cuts independently, including all parity strings of length k."""
    assert 9**19 > 9*8**19 and 4**20 < 3**26
    seen = set()
    cuts = 0
    for r in range(2**k):
        n = 2**110+r
        bits = ''
        states = [n]
        for _ in range(k):
            bits += str(n%2)
            n = n//2 if n%2 == 0 else (3*n+1)//2
            states.append(n)
        seen.add(bits)
        prior = None
        for start in range(k):
            if bits[start] != '1' or (start and bits[start-1] == '1'):
                continue
            runs = [len(list(g)) for _,g in groupby(bits[start:])]
            N = U = 0
            last = start
            paired = False
            pos = start
            for a,e in zip(runs[::2],runs[1::2]):
                pos += a+e
                if a == 1:
                    N += int(not paired)
                    U += 1
                    last = pos
                paired = (a == e == 1)
                if e > 1:
                    chunks = (e-1+17)//18
                    N += chunks
                    U += 44*chunks
                    last = pos
            assert U >= 2*(k-start)-3*bits[start:].count('1')
            assert states[last] <= n
            assert prior is None or N <= prior
            prior = N
            cuts += 1
    assert len(seen) == 2**k
    return dict(bits=k, distinct_prefixes=len(seen), odd_run_cuts=cuts)


def main():
    choices = [('A',1),('A',7),('E',1),('E',18),('W',2),('W',3),('W',6)]
    totals = [0]*4
    count = mixed = 0
    # Includes cuts of longer runs, consecutive chunks and empty expansions.
    for w in product(choices, repeat=5):
        if w[-1][0] == 'W' or any(a[0]==b[0]=='A' for a,b in zip(w,w[1:])):
            continue
        vals = test(w)
        totals = [a+b for a,b in zip(totals,vals)]
        count += 1
        mixed += int(set(t for t,a in w) == set('AEW'))
    # Short explicit disproofs of tempting stronger claims.
    assert 3**44*2**19 > 4**44
    assert (2**18)//2**18 < 3**44  # E^18 on a small input
    assert (3*13+1)//8 == 5 and 5%6 != 1
    assert (3*9+1)//4 == 7 and (7-1)//6 < 3
    q = 23
    rational = [q]
    for b in '11010':
        assert q%2 == int(b)
        q = (3*q+5)//2 if q%2 else q//2
        rational.append(q)
    assert q == 23 and F(23-5,30) < 3
    print(json.dumps(dict(windows=count, all_three_types=mixed, digits=totals[0],
                          arc_envelopes=totals[1], trace_terms=totals[2],
                          extra_chunks=totals[3], denominator_five=rational,
                          open_prefixes=prefix_checks(), critical_stages=symbolic(80)), indent=2))


if __name__ == '__main__':
    main()
