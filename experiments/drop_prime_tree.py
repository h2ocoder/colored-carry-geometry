"""Exact open paths with common landings and no 2/3 overlaps. Python 3.10+."""
from collections import defaultdict
from itertools import product
from math import gcd
from drop_phase_lock import O,A,Z,affine
from drop_prime_phase import count


def block(i,alt):
    last = O+A*3+'1'+A+'1000' if alt else O+A*4+Z
    for n in range(2,i+1):
        last = O+A+last+A*(count(n)-1)+Z
    return last


def inspect(word):
    # Specify Y = 2 mod 4 by appending 01. Select x = 1 mod 15.
    U,V,C = affine(word+'01')
    x = -C*pow(V,-1,U)%U
    x += U*((1-x)*pow(U,-1,15)%15+15)
    trail = [x]
    pending = []
    incoming = defaultdict(list)
    counts = set()
    prev = None
    for i,bit in enumerate(word+'0'):
        z = trail[-1]
        assert z%2==int(bit)
        if z%2:
            pending.append(z)
            if prev is not None:
                counts.add(i-prev)
            prev=i
        y = (3*z+1)//2 if z%2 else z//2
        while pending and pending[-1]>y:
            incoming[i+1].append(pending.pop()-y)
        trail.append(y)
    assert not pending and trail[-1]%2==1
    counts.add(len(word)+1-prev)
    assert counts<={1,2,4}
    assert len(set(trail))==len(trail)
    for ds in incoming.values():
        for p in (2,3):
            assert sum(d%p==0 for d in ds)<=1
    Y = trail[-2]
    assert Y%4==2
    return trail, incoming


def check():
    assert affine('11101000')[2]-affine('11011000')[2]==-12
    # Directly test both closing parities with different bottom choices.
    for end in ('1100','11100'):
        for choices in product((False,True),repeat=4):
            word=''.join(block(i,b) for i,b in zip((1,3,2,5),choices))+end
            trail,inc=inspect(word)
            assert len(inc[len(word)])==5+(end=='11100')
    print('32 full landing tables verified')
    # Mod 5, 3 distinguished starts, primitive count pairs.
    v,w = block(18,False),block(18,True)
    U,V,C = affine(v)
    assert (len(v),v.count('1'))==(336,212)
    assert U%5==V%5 and (affine(w)[2]-C)%5!=0
    assert 27*V**16<32*U**16
    for shift in range(5):
        # W=V_18^5. Five further copies are the translation adjustment.
        options=[]
        for r in range(5):
            word = v*10+w*r+v*(5-r)+v+'11100'
            u,a,c = affine(word)
            assert (a-u)%5==0
            if (c-shift*u)%5==0:
                options.append((r,word))
        (r,word), = options
        trail,inc = inspect(word)
        Y = trail[-2]
        assert len(inc[len(word)])==18
        assert sum(len(ds)>1 for ds in inc.values())==289+r
        for j in (0,5,10):
            start=trail[len(v)*j]
            tail=word[len(v)*j:]
            s,k=tail.count('1'),len(tail)
            assert gcd(s,k)==1 and (2**k-3**s)%5==0
            assert start%5==1 and (Y-start)%5==shift
            assert start-Y in inc[len(word)]
        print('shift, alternate copies, shared landings, start bits',
              shift,r,289+r,trail[0].bit_length())


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check()
