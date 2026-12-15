"""Integer checks for Return-complexity.md. Python 3.9+, no dependencies."""
from collections import Counter
from fractions import Fraction as F
from itertools import product


def check_orbit(x, q, limit, stats):
    # Distinct start indices only. Later steps used to decode a record may repeat.
    assert x>0 and q>0 and q%2
    seen = set()
    X = []
    while len(X)<limit and x not in seen:
        seen.add(x)
        X.append(x)
        x = (3*x+q)//2 if x%2 else x//2
    count = len(X)
    for _ in range(18):
        X.append(x)
        x = (3*x+q)//2 if x%2 else x//2
    b = tuple(v%2 for v in X)
    d = tuple(abs(i-j) for i,j in zip(X,X[1:]))
    assert all((u^v)==a%2 for u,v,a in zip(b,b[1:],d))
    Z = [0]
    for bit in b:
        Z.append(Z[-1]+1-bit)
    def parity(i,m):
        return b[i:i+m]
    stats['segments']+=1
    stats['starts']+=count
    for m in (1,2,3,4,5,7,9,12):
        H = 1<<m
        a = X[0]+q
        c = H+q
        f = 0
        while f<count and a<=c:
            assert X[f]<=H
            f+=1
            a*=3
            c*=2
        patterns=set()
        records={h:set() for h in (1,2,3,5)}
        for t in range(count):
            reverse=max(0,min(t+1,m+1-(X[t]-1).bit_length()))
            assert all(X[j]<=H for j in range(t+1-reverse,t+1))
            u = min(t+1,f+reverse)
            patterns.add(parity(t,m))
            assert len(patterns)>=u
            for h,s in records.items():
                s.add(tuple(v%(1<<h) for v in d[t:t+m]))
                assert 2*len(s)>=u
                if h>=3 and m>=2:
                    assert len(s)>=u-8
                    if q==1:
                        assert len(s)>=u-int(1 in seen and 2 in seen)
            stats['windows']+=1
            if u>f and f and reverse:
                stats['reverse_gains']+=1
        for h in records:
            P = len({parity(i,m+h) for i in range(count)})
            assert len(records[h])<=P<=2*len(records[h])
            if h>=3 and m>=2:
                assert P<=len(records[h])+8
            stats['decoder_levels']+=1
        # An initial segment with few zeros rules out complementary words.
        z=min(count,1+3*m)
        if 2*Z[z-1+m]<m:
            assert len({tuple(v%2 for v in d[i:i+m]) for i in range(z)}) >= len({parity(i,m) for i in range(z)})
            stats['sparse_prefixes']+=1
    # Completed constant runs up to this observation horizon.
    for i in range(count):
        k=1
        while i+k<len(b) and b[i+k]==b[i]:
            k+=1
        assert (X[i]+q*b[i])%(1<<k)==0
        assert (1<<k)<=X[i]+q
        stats['run_divisibilities']+=1


def check_symbolic(w, stats):
    """No arithmetic assumption in the complement or extra-record lemma."""
    n=len(w)
    d=tuple(a^b for a,b in zip(w,w[1:]))
    Z=[0]
    for a in w:
        Z.append(Z[-1]+1-a)
    runs=[1]*n
    for i in range(n-2,-1,-1):
        if w[i]==w[i+1]:
            runs[i]+=runs[i+1]
    for m in range(2,n-1):
        seen={}
        first_end=None
        for j in range(n-m):
            key=d[j:j+m]
            if key in seen:
                i=seen[key]
                if w[i]!=w[j]:
                    assert all(u+v==1 for u,v in zip(w[i:i+m+1],w[j:j+m+1]))
                    assert Z[i+m]+Z[j+m]==m+Z[i]+Z[j]
                    assert 2*Z[j+m]>=m+Z[i]+Z[j]
                    stats['complement_checks']+=1
            else:
                seen[key]=j
            if runs[j]>=m:
                if first_end is None:
                    first_end=j
        if first_end:
            t=first_end
            L=max(runs[:t])
            # A completed run followed by the opposite bit is needed for
            # the m one-bit *changes*, even if the initial parity test is shorter.
            if first_end+runs[first_end]-L-1+m>=n:
                continue
            g=len({d[i:i+m] for i in range(t)})
            p=len({w[i:i+m] for i in range(t)})
            assert len(seen)>=g+m-L
            assert len({w[i:i+m] for i in range(n-m+1)})>=p+m-L
            stats['extension_checks']+=1


def constants():
    d=10**6
    a,b=584962,584963
    assert 2**(a+d)<3**d<2**(b+d)
    lo,hi=F(a,d),F(b,d)
    assert 1/hi>F(170950,100000)
    assert 1+1/(hi*(1+hi))>F(207857,100000)
    # (1+sqrt(1-r^2))/r-1 > 2.096
    assert (hi*F(3096,1000)-1)**2<1-hi*hi
    assert 1/(hi-hi/(2*(1+hi)))>F(2096,1000)


def main():
    if not __debug__:
        raise SystemExit('Enable assertions')
    constants()
    stats=Counter()
    for q in (1,3,5,7,23,101):
        for x in range(1,129):
            check_orbit(x,q,120,stats)
    for x in (27,871,6171,192751,3141592,2**128-1,2**256):
        check_orbit(x,1,560,stats)
    for n in range(4,14):
        for w in product((0,1), repeat=n):
            check_symbolic(w,stats)
            stats['binary_words']+=1
    print(dict(sorted(stats.items())))


if __name__=='__main__':
    main()
