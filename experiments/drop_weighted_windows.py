"""Exact checks for Drop-weighted-windows.md. Python 3.10+, standard library."""
from fractions import Fraction as F
from random import Random
from drop_spine_crt import O,A,S,H,affine,options
from drop_switch_lifts import counts,words


def maps():
    choices = [(O+l[:-2],r[4:]+H) for b in range(5) for l,r in options(b,'all')]
    assert len(choices)==30
    for l,r in choices:
        a,b,c = affine(l)
        d,e,f = affine(r)
        assert b>2*a and d>2*e and (d-2*e)*4096>f
        for l2,r2 in choices:
            a2,b2,c2 = affine(l2)
            d2,e2,f2 = affine(r2)
            L,B,C = affine(l+l2)
            R,E,G = affine(r2+r)
            assert F(C,B)==F(c,b)+F(a,b)*F(c2,b2)
            assert F(G,R)==F(f,d)+F(e,d)*F(f2,d2)
    # alpha>19/12 and g<17/100
    assert 3**12>2**19 and 3**200<2**317
    assert 3/F(17,100)+F(19,12)-3>F(1623,100)
    assert F(1623,100)*32-6>16*32
    assert 3*(4-F(19,12))+F(1,2)+F(3,32)<8
    print('30 layers, 900 compositions, growth and cut constants verified')


def schedule():
    L = 256
    rng = Random(17)
    rows = ('0000','1111','0101','0110','1001','1010')
    blocks = [''.join(x) for x in zip(*(rng.choice(rows) for _ in range(L)))]
    assert len(set(blocks))==4
    bits = ''.join(blocks)
    ps = [p for bit in bits for p in ((1,2) if bit=='0' else (2,1))]
    bs = counts(len(ps))
    # No repeat even of the placements alone in 64-level windows.
    seen = {tuple(ps[i:i+64]) for i in range(len(ps)-63)}
    assert len(seen)==len(ps)-63
    assert 2**(8*64)*3**(8*64)<2**1800
    offsets = []
    for i in range(4):
        left,_ = words(bs[2*i*L:2*(i+1)*L],ps[2*i*L:2*(i+1)*L])
        u,v,c = affine(left)
        assert (u,v)==(2**(13*L),3**(10*L))
        offsets.append(c)
    assert offsets[0]+offsets[1]==offsets[2]+offsets[3]
    for pair in ([1,2],[2,1]):
        left,_=words([4,4],pair)
        assert affine(left)==(8192,59049,71225+5760*(pair[0]-1))
    lam = F(59049,8192)
    assert 7<lam and F(76985,59049-8192)<2
    assert lam**4<2**12 and 6*(59049-8192)*lam/(lam-1)*2*(lam**4/2**12)**64 < 1
    assert 6*F(59049-8192,1)*lam/(lam-1)*(2**900+2)*lam**(3*L)<u
    print('four distinct blocks, no 64-level placement repeat, exact weighted cancellation')
    print('excluded through m = 2^900 for this schedule')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    maps()
    schedule()
