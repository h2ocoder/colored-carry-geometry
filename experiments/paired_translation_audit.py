"""Check the pooling of different incoming words in the far-pair estimate."""
from collections import Counter, defaultdict
import json
from paired_windows import word

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def audit(J, Q):
    # Independent choice of representatives -- keep the LAST input for a
    # given endpoint. No height or frequency cut and no parity model.
    a, M = J//4, 2**J
    b = J-a
    chosen = {}
    for x in range(-M, M+1):
        y, p = word(x, J, Q)
        z, q = word(y, J, Q)
        chosen[z] = y, p>>a, q%(2**a), q>>a
    groups = defaultdict(list)
    assert len({row[0] for row in chosen.values()}) == len(chosen)
    for y, w, v, r in chosen.values():
        groups[w,v.bit_count()].append((y,v,r))
    codes = set()
    incoming = defaultdict(set)
    mass = Counter()
    total = diagonal = 0
    for (w, s), rows in groups.items():
        l = w.bit_count()
        for y, v, r in rows:
            for Y, V, R in rows:
                total += 1
                diagonal += y==Y
                D,rem = divmod(Y-y,3**l)
                assert rem==0
                if (r^R).bit_count()*25 < J:
                    continue
                key = l,v,V,D
                block, i = divmod(y,M)
                code = key,block,r
                assert code not in codes
                codes.add(code)
                incoming[key].add(w)
                # Reconstruct both suffix inputs from this one translation.
                y0 = block*M + i%2**a
                u0,pre = word(y0,a,Q)
                v0,pre2 = word(y0+3**l*D,a,Q)
                assert (pre,pre2)==(v,V)
                shift = 3**s*(i>>a)
                assert word(u0+shift,b,Q)[1]==r
                assert word(v0+shift,b,Q)[1]==R
                h, k = (r^R).bit_count(), (r&R).bit_count()
                mass[key,block] += 100**h * 126**k * 74**(b-h-k)
    assert total*len(groups)>=len(chosen)**2
    assert diagonal==len(chosen)
    assert all(m<=(2*100)**b for m in mass.values())
    return dict(J=J, denominator=Q, representatives=len(chosen), groups=len(groups),
                ordered_pairs=total, far_pairs=len(codes), pooled_keys=len(incoming),
                periods=len(mass), keys_with_multiple_incoming_words=sum(len(v)>1 for v in incoming.values()),
                largest_variety=max(map(len,incoming.values()),default=0))


if __name__=='__main__':
    print(json.dumps([audit(j,q) for j,q in ((10,1),(14,1),(17,1),(18,1),(14,7),(14,25))],indent=2))
