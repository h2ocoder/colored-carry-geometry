"""Exact certificate for critical synchronized zero-return blocks."""
from fractions import Fraction as F
from functools import lru_cache
import json

CASES = [
    ((0, 1), ("101111111000", "111000101111"),
     ("1001001", "1100000"), 1000),
    ((0, 1, 3), ("1000110111111000110100000000",
                  "1101000011010010111011000000",
                  "1100001000000000100110111111"),
     ("1000110111", "1101000011", "1100001000"), 2200),
]
# A 1 denotes an even input, not an odd input.
def affine(w):
    A, P = 0, 1
    for j, bit in enumerate(w):
        if bit == "1": A += 1 << j
        else: A *= 3; P *= 3
    return P, A

def slopes(w):
    z = F(1); out = [z]
    for bit in w:
        z *= F(1 if bit == "1" else 3, 2); out.append(z)
    return out

def zero_search(a, E):
    r = len(a); powers = [3**i for i in range(max(a)+E+2)]
    @lru_cache(None)
    def f(D, b):
        if len(set(zip(D, b))) < r: return False
        if not any(D) and b[0] > a[0] and len({x-y for x,y in zip(b,a)}) == 1:
            return True
        for u in (0, 1):
            if not any(D) and not u: continue  # zero odd self-loop
            v = tuple(u ^ (d & 1) for d in D)
            c = tuple(x+y for x,y in zip(b,v))
            if any(x-y > E for x,y in zip(c,a)): continue
            N = tuple(3*d+z*powers[x+1]-u*powers[b[0]+1] for d,z,x in zip(D,v,b))
            assert all(n % 2 == 0 for n in N)
            if f(tuple(n//2 for n in N), c): return True
        return False
    result = f((0,)*r, a); nodes = f.cache_info().currsize
    f.cache_clear()
    return result, nodes

def critical_length(E):
    lo, hi = E, 4*E+1
    assert 3**(hi-E) > 2**hi
    while hi-lo > 1:
        mid = (hi+lo)//2
        if 3**(mid-E) < 2**mid: lo = mid
        else: hi = mid
    return lo

def main():
    out = []
    for a, Rw, Sw, band in CASES:
        r,b,l,e,ell = len(a), max(a), len(Rw[0]), Rw[0].count("1"), len(Sw[0])
        E0 = a[0]+Sw[0].count("1"); L0=b+ell
        Pwords = tuple("1"*v+"0"*(b-v) for v in a)
        factors = [3**(b-v) for v in a]
        carries = [affine(w)[1] for w in Rw]
        assert all(len(w)==l and w.count("1")==e for w in Rw)
        assert all(c==d*carries[-1] for c,d in zip(carries,factors))
        assert all(len(w)==ell and v+w.count("1")==E0 for v,w in zip(a,Sw))
        suffix_carries = [affine(w)[1] for w in Sw]
        assert all((c-suffix_carries[0])%2**ell==0 for c in suffix_carries)
        gaps = [(c-suffix_carries[0])//2**ell for c in suffix_carries]
        assert len(set(gaps))==r
        dead,nodes = zero_search(a,e-1)
        assert not dead
        H = slopes(Pwords[0]+Sw[0])[-1]; R = slopes(Rw[0])[-1]
        assert 0<H<1 and 0<R<1
        lo,hi = min(1,F(2,3)/H),max(1,1/H)
        lower,upper = [F(1)],[F(1)]
        for pw,rw,sw in zip(Pwords,Rw,Sw):
            ps,rs,ss = map(slopes,(pw,rw,sw)); q=ps[-1]
            assert q*ss[-1]==H
            lower += [min(ps),q*F(2,3)*lo,q*F(2,3)*lo/R*min(rs),q*F(2,3)/H*min(ss)]
            upper += [max(ps),q*hi/R*max(rs),q/H*max(ss)]
        c,C = min(lower),max(upper)
        assert F(430,399)*C/c < band and C/c < 2100
        # L <= 50t for all t >= 1 by evaluating the slope at 50t.
        assert 3**(50-E0-e)>2**50 and 3**(50-e)>2**50
        # Sufficient polynomial comparison for all t >= 40 (Lagarias Lemma 2.2).
        assert 2**(6*(40-2))>1890000*(50*40)**15
        assert 2**6*40**15>41**15
        records=[]; best=F(1); schedule_checks=0
        for t in range(1,513):
            E=E0+e*t; L=critical_length(E); K=L-L0-l*t
            assert K>=0 and 20<=L<=50*t
            lam=F(3**(L-E),2**L); assert F(2,3)<lam<1
            if 1-lam<best:
                best=1-lam; records.append((t,L,E))
            if t>=3:
                h=(t-1)//2; d=h*(l+K//t)
                assert 2**d*(1-lam)>C*L/(2*c)
                schedule_checks+=1
        chosen=sorted(set(range(1,65))|{128,256,512}|{t for t,L,E in records})
        steps=full_distinct=macro_checks=repeat_checks=0; max_L=max_bits=0; best_witness=None
        for t in chosen:
            E=E0+e*t; L=critical_length(E); K=L-L0-l*t
            pads=[(j+1)*K//t-j*K//t for j in range(t)]
            body=["".join("0"*k+rw for k in pads)+sw for rw,sw in zip(Rw,Sw)]
            words=[pw+w for pw,w in zip(Pwords,body)]
            assert all(len(w)==L and w.count("1")==E for w in words)
            # One base row fixes the common lift; proportional carries realize all others.
            p,A=affine(body[-1]); M=1<<len(body[-1]); w0=(-A*pow(p,-1,M))%M
            B=C*(2**b+F(L,2)/c)
            q0=max(1,(int((1<<(L+1))*B)//(2**b)+1)//M+1)
            w=w0+M*q0
            target=3*(t%385)
            w+=M*((target-w)*pow(M,-1,1155)%1155)
            assert w%1155==target
            starts=[2**b*w-2**v for v in a]
            assert all(x>0 and x%3 for x in starts)
            assert 2**b*w>2**(L+1)*B
            assert c*(min(starts)+1)>=L*L
            assert max(starts)-min(starts)<=F(min(starts)+1,L)
            if t>=3:
                h=(t-1)//2; patterns={}
                for j in range(t-h+1):
                    key=tuple(pads[j:j+h]); patterns.setdefault(key,j)
                assert len(patterns)<=h+1<t-h+1
                repeat_checks+=1
            boundary=[b]
            for k in pads: boundary.append(boundary[-1]+k+l)
            checkset=set(boundary); phase=[]; ends=[]; mn=min(starts); mx=max(starts)
            seen=set() if t<=64 else None
            for x,word in zip(starts,words):
                x0=x; phases=[]; num=den=1
                if seen is not None:
                    assert x not in seen;seen.add(x);full_distinct+=1
                for j,bit in enumerate(word,1):
                    assert (x%2==0)==(bit=="1")
                    if bit=="1": x//=2
                    else: x=(3*x+1)//2;num*=3
                    den*=2
                    assert c.numerator*den<=c.denominator*num
                    assert C.denominator*num<=C.numerator*den
                    if j in checkset: phases.append(x+1)
                    if seen is not None:
                        assert x not in seen;seen.add(x);full_distinct+=1
                    mn=min(mn,x);mx=max(mx,x);steps+=1
                assert x<x0
                phase.append(phases); ends.append(x)
            for j in range(t+1):
                assert all(phase[i][j]==factors[i]*phase[-1][j] for i in range(r));macro_checks+=1
            assert [x-ends[0] for x in ends]==gaps
            assert mx<band*mn
            if t==records[-1][0]:
                best_witness={"blocks":t,"length":L,"even_count":E,
                              "homogeneous_defect":format(float(1-F(3**(L-E),2**L)),".12g"),
                              "observed_band_ratio":format(float(F(mx,mn)),".9g")}
            max_L=max(max_L,L);max_bits=max(max_bits,max(x.bit_length() for x in starts))
        out.append(dict(rows=r,offsets=sorted(2**b-2**v for v in a),return_length=l,return_evens=e,
                        return_carries=carries,dead_budget=e-1,dead_search_nodes=nodes,
                        final_even_count_base=E0,endpoint_gaps=gaps,prefix_floor=str(c),prefix_cap=str(C),
                        certified_band=band,exact_drop_checks=schedule_checks,full_lifts=len(chosen),
                        replayed_steps=steps,direct_distinct_state_checks=full_distinct,
                        repeated_factor_checks=repeat_checks,proportional_boundary_checks=macro_checks,
                        longest=max_L,largest_seed_bits=max_bits,best_near_return=best_witness))
    print(json.dumps(out,indent=2)); print("all assertions passed")

if __name__=="__main__": main()
