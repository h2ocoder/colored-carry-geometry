"""Exact Fourier bounds for research/Cycle-minimum-extension.md.

Run from the repository root. Optional argument: a precompiled path to the
companion C++17 helper. By default it is built in a temporary directory.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt
import subprocess
import sys
import tempfile
from pathlib import Path

from cycle_phase_pair import preliminary, P, Q, one_sided


CUT = (61*P+999)//1000
TRIM = 10**6

@lru_cache(None)
def intervals(n):
    # Trim at every rotation threshold. Both outside cuts have to be
    # beyond the phases admitting an odd state more than 4m.
    cuts=sorted([(i*Q)%P for i in range(-n,1)]+[P])
    choices=[]
    for start,end in zip(cuts,cuts[1:]):
        lo,hi=start+TRIM,end-TRIM
        lo+=max(0,CUT+TRIM-min(lo,(lo+n*Q)%P))
        width=hi-lo
        if 50000*width<=P:continue
        S=lambda i:-((lo-i*Q)//P)
        pat=[]
        for i in range(-n,0):
            k=S(i+1)-S(i)
            assert k in [1,2]
            if (lo-i*Q)%P<CUT+TRIM:
                assert pat and pat[-1]==1 and k==2
                pat.pop()
                k=3
            pat.append(k)
        odd=-S(-n)
        assert sum(pat)==odd
        V=2**pat.count(1)*3**pat.count(2)*8**pat.count(3)
        choices.append((width,hi,V,3**odd,tuple(pat)))
    return choices


def options(s,m):
    # Here s is the lower endpoint, m the upper cap for this whole interval.
    pivot=m.bit_length()*P//(P+Q)
    for n in range(pivot-3,min(128,pivot+22)):
        for width,hi,V,B,pat in intervals(n):
            X=812*m*(2*P+hi)*width//(2000*P*P)
            if X>=B:continue
            Z=s*(2*(50000*width-P)-(2*n+1)*Q)//(100000*Q)+1
            if Z<=1:continue
            H=(17*V+10*Z-1)//(10*Z)
            if 5*H*X>3*B:continue
            yield H,X,B,Z,V,pat


def cases():
    expected=1
    for a,b,end,hi in one_sided():
        assert expected==b
        if b>1<<88:break
        expected=end
        m=1+int(F(348*b,1000*(a-hi*b)))
        if m<=1<<71:continue
        yield b,m
    assert expected>1<<88


SYMBOLS = {1: ("10", "01"), 2: ("110", "101", "011"),
           3: tuple(a+b for a in ("10", "01") for b in ("110", "101", "011"))
              + ("11010", "11001")}
BITS = 11
GRID = 1<<BITS
LEVEL=1<<16
SCALE=1<<46

def numerators(k):
    for w in SYMBOLS[k]:
        c=0
        for i,d in enumerate(w):
            if d=="1":
                c=3*c+(1<<i)
        yield c


def table(k):
    # Outward bounds on one normalized character magnitude. The 64-bit
    # frequency approximation and binning fit within two grid spacings.
    cs=list(numerators(k))
    diffs=[abs(x-y) for i,x in enumerate(cs) for y in cs[:i]]
    def sine2(i):
        t=F(314*i,100*GRID)
        assert 0<=t<=F(157,100)
        return (t-t**3/6+t**5/120-t**7/5040)**2
    sn=[int(sine2(i)*LEVEL**2) for i in range(GRID//2+1)]
    ans=[]
    for i in range(GRID):
        total=0
        for d in diffs:
            j=i*d%GRID
            total+=sn[max(0,min(j,GRID-j)-2*d)]
        sq=LEVEL**2-4*total//len(cs)**2
        ans.append(1+isqrt(sq-1))
    assert all(0<t<=LEVEL for t in ans)
    return ans


def phases(pat):
    # A block contributes 2^(-L_suffix) C/3^(O_prefix)
    # to the normalized endpoint residue, computed modulo 1.
    a,b=1,sum(len(SYMBOLS[k][0]) for k in pat)
    out=[]
    for k in pat:
        a*=3**k
        t=(pow(2,-b,a)<<64)//a
        out.append((k,t))
        b-=len(SYMBOLS[k][0])
    assert b==0
    return out



def character_sums(rows):
    tables=[table(k) for k in (1,2,3)]
    with tempfile.TemporaryDirectory() as tmp:
        if len(sys.argv)==2:
            app=Path(sys.argv[1]).resolve()
        else:
            app=Path(tmp)/"sum"
            subprocess.run(["c++","-O3","-std=c++17",Path(__file__).with_suffix(".cpp"),"-o",app],
                           check=True)
        data=[str(t) for row in tables for t in row]
        for H,_,_,_,_,pat in rows:
            assert 0<H<1<<30 and 0<len(pat)<=128
            data.extend((str(len(pat)),str(H)))
            for k,q in phases(pat):
                data.extend((str(k),str(q)))
        result=subprocess.run([app],input=" ".join(data),text=True,
                              capture_output=True,check=True)
        return list(map(int,result.stdout.split()))


def main():
    preliminary()
    assert 41**1000*2**61<40**1000*3**61
    rows=[]
    for s,m in cases():
        row=min(options(s,m))
        rows.append(row)
    sums=character_sums(rows)
    assert len(sums)==len(rows)
    for (H,X,B,Z,V,pat),total in zip(rows,sums):
        assert 5*H*X<=3*B and 10*H*Z>=17*V
        assert 0<=total<SCALE
        assert 400*V*(SCALE+2*total)<289*Z*H*SCALE
    print("Intervals",len(rows),"largest H",max(x[0] for x in rows),
          "total H",sum(x[0] for x in rows))
    print("Largest upper bound on Fourier sum times 10^6",1+10**6*max(sums)//SCALE)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    main()
