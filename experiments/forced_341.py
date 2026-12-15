"""Exact first hit of 341 while above the starting value in a band."""
import json
from fractions import Fraction
from avoiding_341 import small_starts, band
from hashlib import sha256

M=341
H=10**11
NUM, DEN=2003,1000
L=11125


def thresholds():
    cutoff = 82346
    lo = Fraction(200391,100000)
    assert lo < Fraction(2453355,10**6) and 3*lo+Fraction(1,H) < 8
    end = band(cutoff, 1-Fraction(cutoff,3*H), lo, joint=True)
    assert end == cutoff
    u = Fraction(2003919,10**6)
    a = Fraction(3**15601,2**24727)
    b = Fraction(2**50508,3**31867)
    assert a<1 and b<1
    blocks=[]
    for n,E,lower,upper in [(31867,50508,Fraction(1),u*a),
                            (15601,24727,a,u*a*b)]:
        w = band(n,lower,upper,root=239,joint=True)
        assert isinstance(w,str) and len(w)==n
        r,h = 239,0
        l,v = lower.denominator,upper.denominator
        for e in map(int,w):
            assert e in (1,2)
            r = ((3*r+1)*pow(2,-e,M)) % M
            assert r
            h += e
            l *= 3
            v *= 3
            assert l >= lower.numerator<<h and v <= upper.numerator<<h
        assert (r,h)==(239,E)
        blocks.append(dict(steps=n,halvings=E,sha256=sha256(w.encode()).hexdigest()))
    return dict(lower=str(lo),extinction=end,root=239,upper=str(u),blocks=blocks)


def main():
    wide = Fraction(2453355,10**6)
    assert Fraction(NUM,DEN) < wide and 3*NUM*H+DEN < 8*DEN*H
    low = small_starts(H,wide)
    assert low["maximum_below_cutoff"][0] < L
    # For each feasible exponent sum track every nonzero residue.
    # Track every attained (sum, residue) pair via predecessor pointers.
    states={(0,r) for r in range(1,M)}
    trace=[]
    pow3=1
    for j in range(1,L+1):
        pow3*=3
        allowed=[]
        for F in sorted({t+1 for t,_ in states}|{t+2 for t,_ in states}):
            if DEN*pow3 > (NUM<<F) or 3*H*pow3 < ((3*H-j)<<F):
                continue
            # Both size tests hold even without the additive error.
            assert 2**F < pow3 and DEN*pow3 < (NUM<<F)
            allowed.append(F)
        choices={}
        for E,r in sorted(states):
            for e in [1,2]:
                s=(3*r+1)*pow(2,-e,M)%M
                if s and E+e in allowed:
                    choices.setdefault((E+e,s),(E,r))
        if j==L:
            assert not choices
            break
        assert choices
        trace.append(choices)
        states=set(choices)

    # Recover one witness just before extinction.
    assert states == {(17631,227)}
    final=min(states)
    t=final
    digits=[]
    for entry in reversed(trace):
        prev=entry[t]
        digits.append(t[0]-prev[0])
        t=prev
    digits.reverse()
    E=C=0
    for e in digits:
        C=3*C+2**E
        E+=e
    # Force the next actual step to stay in the band and land on 341Z.
    nxt = next(e for e in (1,2) if 2**(E+e) < pow3 and DEN*pow3 < NUM*2**(E+e))
    two=2**(E+nxt+1)
    u=(2**(E+nxt)-(3*C+2**E))*pow(pow3,-1,two)%two
    x=u+two*((t[1]-u)*pow(two,-1,M)%M)+M*two
    y=x
    highest=0
    for e in digits:
        assert y%M and y%2
        y,rem=divmod(3*y+1,2**e)
        assert rem==0 and x<y and DEN*y<=NUM*x
        highest=max(highest,y)
    assert (E,y%M)==final and y%M and y%2
    z=3*y+1
    z//=z & -z
    assert z % M == 0 and x<z and DEN*z<=NUM*x and z*2**nxt==3*y+1
    return dict(thresholds=thresholds(),last_exponent=nxt,hit_and_still_in_band=True,small_starts=low,band=[NUM,DEN],forced_by_step=L,
                witness_steps=len(digits),halvings=E,start_mod_341=t[1],
                last_mod_341=y%M,start_bits=x.bit_length(),
                start_sha256_hex=sha256(format(x,'x').encode()).hexdigest(),
                peak_over_start_millionths=highest*10**6//x)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    print(json.dumps(main(),indent=2))
