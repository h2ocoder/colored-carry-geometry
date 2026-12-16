"""Exact witness for Drop-prime-switches.md. Run with assertions."""
from functools import cache
from drop_spine_primes import (initial, step, boundaries, choices, offset, M)
from drop_spine_crt import affine, O, H
from drop_switch_lifts import counts, words, residue, interval


def domains():
    h,S = initial()
    for b in [4]*7+[3]+[4]*7:
        h,S = step(h,S,b)
    out = {}
    for _ in range(4):
        for b in [3]+[4]*7:
            h,S = step(h,S,b)
        out[h] = set(S)
    assert [len(out[h]) for h in range(4)] == [24140,20210,26635,26600]
    return out


@cache
def inv(b,p):
    q = {s:i for i,s in enumerate(boundaries(b,p)) if s is not None}
    assert len(q)==sum(s is not None for s in boundaries(b,p))
    return q


@cache
def back(b,h,state):
    # Known outer state. Invert exactly one edge toward the center.
    pair,w = divmod(state,5)
    nh = (h-b-3)%4
    ret = []
    for p in choices(b,h):
        pp = inv(b,p).get(pair)
        if pp is None:
            continue
        v, = [v for v in range(5) if offset(b,p,nh,v)==w]
        ret.append((p,5*pp+v))
    return ret


def paths(bs,h,state,sets):
    if not bs:
        if state in sets[h]:
            yield state,()
        return
    b = bs[0]
    for p,t in back(b,h,state):
        for u,path in paths(bs[1:],(h-b-3)%4,t,sets):
            yield u,(p,)+path


def switches(bs,sets,size):
    start = 1
    state,first = next(paths([3],0,5*(M+1)+1,sets))
    h = 2
    found = []
    def chunks():
        nonlocal start
        while True:
            assert bs[start:start+8]==[4]*7+[3]
            stop = start+8+int(bs[start+15]==4)
            chunk = bs[start:stop]
            start = stop
            yield chunk
    stream = chunks()
    for _ in range(size):
        before = start
        seen = {}
        rows = []
        for length in range(1,13):
            rows.append(next(stream))
            seen.clear()
            def walk(h,state,path=(),depth=0):
                chunk=rows[depth]
                nh=(h-sum(chunk)-3*len(chunk))%4
                for u,tail in paths(chunk,h,state,sets):
                    full=path+tail
                    if depth+1==length:
                        key=u,sum(full)
                        if key in seen:
                            return nh,u,seen[key],full
                        seen[key]=full
                    else:
                        t=walk(nh,u,full,depth+1)
                        if t:return t
            match=walk(h,state)
            if match:break
        assert match
        h,state,x,y=match
        assert x!=y and len(x)==len(y)==start-before and sum(x)==sum(y)
        found.append((x,y))
    return first,found


def exact_div(x,d):
    a,r=divmod(x,d)
    assert not r and a%2
    return a


def test_boundaries(bs,ps,m):
    x=y=m
    totals={p:0 for p in (2,3,5,7,11)}
    for b,p in zip(bs,ps):
        target=2*y
        x=exact_div(9*x+5,4)
        left=[x]
        for _ in range(p):
            x=exact_div(9*x+5,8)
            left.append(x)
        y=exact_div(32*y-5,9)
        right=[y]
        for _ in range(b-p):
            y=exact_div(8*y-5,9)
            right.append(y)
        z=left+right[::-1]
        assert target<z[0] and z[-1]<2*target
        assert all(u<v for u,v in zip(z,z[1:]))
        for prime in totals:
            hits=sum((v-target)%prime==0 for v in z)
            assert hits<=1
            totals[prime]+=hits
    print('individual matches at exposed shared landings',totals)


def shifts(bs,first,groups,ps,m):
    # Common baseline and exact normalized shifts, inside out.
    p0=first+sum((g[0] for g in groups),())
    l,r=words(bs,p0)
    a,b,c=affine(l+O)
    f,d,g=affine(H+r)
    mod=385*a*d
    il=-pow(b*385*d,-1,a)
    ir=pow(f*385*a,-1,d)
    total=c*il*d*385+g*ir*a*385+a*d*pow(a*d,-1,385)
    ka,fa=4,3
    bi,fi=9,16
    end=len(bs)
    prev=None
    distinct=0
    for x,y in reversed(groups):
        j=end-len(x)
        l,r=words(bs[j:end],x)
        ll,rr=words(bs[j:end],y)
        u,v,z=affine(l)
        w,t,s=affine(r)
        dl,dr=affine(ll)[2]-z,affine(rr)[2]-s
        assert dl and dr
        ka*=u
        fa*=t
        X=(dl*bi*il)%ka
        Y=(dr*fi*ir)%fa
        if prev:
            U,V,W,T,P,Q,XX,YY=prev
            # Inner odd-left and bit-right counts versus outer bit-left
            # and odd-right counts. These need not come from the same group.
            assert (u*P*X-V*dl*XX*u)%ka==0
            assert (t*Q*Y-W*dr*YY*t)%fa==0
            distinct+=int((U,T)!=(u,t))
        if ps[j:end]==y:
            total+=X*(mod//ka)+Y*(mod//fa)
        else:
            assert ps[j:end]==x
        prev=u,v,w,t,dl,dr,X,Y
        bi*=v
        fi*=w
        end=j
    assert total%mod==m and distinct>0
    print('neighbor pairs with unequal flank counts',distinct)


def check():
    assert 4**12 > 26635*(4*108+1)
    assert 3**(17*108)<2**5000 and 250000*96>2*5000
    assert (2**10-9**3)%25 == 20 and 2**10%5==4
    assert 7500*2400+4800 < 20000000
    assert 128*40>=2400*2
    assert 250000*192-5000>40000000 and 250000*1836+2<500000000
    assert 19*115<=2400 and 16*10>=128
    assert (2600+7500)*100+8<11000*100
    assert 19*250000+11000*100<=62500*100
    assert 2*4800**2*2*4<2**50
    bs=counts(1400)
    first,groups=switches(bs,domains(),72)
    mask=0x1c25488aed9f00be8d
    ps=first+sum((g[(mask>>i)&1] for i,g in enumerate(groups)),())
    D=len(ps)
    assert D==1001
    bs=bs[:D]
    start=1
    for p,q in groups:
        chunk=bs[start:start+len(p)]
        for a,b in zip(words(chunk,p),words(chunk,q)):
            x,y,z=affine(a)
            X,Y,Z=affine(b)
            assert (x,y)==(X,Y) and z!=Z
        start+=len(p)
    l,r=words(bs,ps)
    m,mod=residue(l+O,H+r)
    assert m.bit_length()==17158 and m%385==1
    for j in range(D-2,D+1):
        l,r=words(bs[:j],ps[:j])
        a,B=residue(l,r)
        b,C=residue(l+O,H+r)
        assert a==b==m and C==12*B
        print('cut',j,'floor(M_j/m)',B//m)
    shifts(bs,first,groups,ps,m)
    interval(bs,ps,m)
    test_boundaries(bs,ps,m)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check()
