"""Test a strict-prefix decomposition of the unrestricted all-time union."""
import json
from fractions import Fraction as Q
from pooled_targets import envelope
from residue_operator import T

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def strict(X, H):
    # Emit actual endpoints and ternary cylinders for strictly expanding
    # words, with their exact additive terms included in the former.
    L = X.bit_length()-1
    nodes = {(1,0):0}
    images = set(range(1,X+1))
    last = set()
    layer = [(1,0)]
    counts = [1]
    for t in range(1,L+1):
        den = 2**t
        nxt = []
        for p, c in layer:
            for q, carry in ((p,c), (3*p,3*c+den//2)):
                if q<=den:
                    continue
                nxt.append((q,carry))
                r = carry*pow(den,-1,q)%q
                nodes.setdefault((q,r),t)
                lo, hi = carry//den+1, (q*X+carry)//den
                interval = range(lo+(r-lo)%q, hi+1, q)
                if t == L:
                    last.update(interval)
                images.update(x for x in interval if x<=H)
        counts.append(len(nxt))
        layer = nxt
    profile = envelope(nodes,L)[0][str(Q(H,X))]
    assert abs(len(images)-X*profile)<=3*sum(counts)
    assert len(last)<=2*counts[-1]
    return images, last, profile, counts


def full(starts, H):
    seen = set()
    for x in starts:
        k = 0
        while x not in seen:
            assert k<3000, "unresolved path"
            seen.add(x)
            x = T(x)
            k += 1
    return {x for x in seen if x<=H}


def compare(X,ratio):
    H = X*ratio
    L = X.bit_length()-1
    early, last, profile, counts = strict(X,H)
    raw = full(range(1,X+1),H)
    independent, reached, spill = set(range(1,X+1)), set(), set()
    for x in range(1,X+1):
        y, q = x, 1
        for j in range(1,L+1):
            q *= 3 if y%2 else 1
            y = T(y)
            if q<=2**j:
                if y>X:
                    assert y-X <= 3**L//(2**L)
                    spill.add(y)
                break
            if y<=H:
                independent.add(y)
        else:
            reached.add(y)
    assert early==independent and reached==last
    assert raw == early | full(last|spill,H)
    return dict(X=X,H=H,depth=L,strict_words=counts[-1],all_strict_words=sum(counts),
                exact_early=len(early),profile=str(profile),last=len(last),
                spill=len(spill),all_time=len(raw),missing_at_cut=len(raw-early))


if __name__=='__main__':
    print(json.dumps([compare(x,ratio) for x in (100,1000,10000,100000,131071)
                      for ratio in (2,10)],indent=2))
