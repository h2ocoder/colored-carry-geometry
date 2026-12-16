from math import gcd,lcm
from random import Random

def vp(n,p):
    assert n
    n=abs(n);v=0
    while n%p==0:n//=p;v+=1
    return v

def rough(n):
    n=abs(n)
    assert n
    for p in (2,3):
        n//=p**vp(n,p)
    return n

def factors(n):
    out={};d=2
    while d*d<=n:
        if n%d==0:
            e=vp(n,d);out[d]=e;n//=d**e
        d+=1
    if n>1:out[n]=1
    return out

def primitive(w):
    return all(w!=w[d:]+w[:d] for d in range(1,len(w)))

def canonical(w):return min(w[i:]+w[:i] for i in range(len(w)))

def prefix(w,half=False):
    cs=[0];ss=[0]
    for i,a in enumerate(w+w):
        cs.append((3 if a=='1' else 1)*cs[-1]+((1<<i) if half or a=='0' else 0))
        ss.append(ss[-1]+(a=='1'))
    return cs,ss

counts=dict(cycles=0,positive=0,negative=0,cuts=0,prime_checks=0,threshold_checks=0,
            equality_checks=0,partial_cancel_threshold=0,integer=0,full=0,partial=0,
            none=0,zero_detect_prime=0,normalized_cut_checks=0,transfer_checks=0)
examples={};largest=0

def check(w,smallprimes=None,half=False):
    n=len(w);s=w.count('1');b=n-s
    if not s or not b:return
    D0=(1<<n)-3**s
    D=abs(D0);cs,ss=prefix(w,half)
    def carry(i,j):
        c=cs[j]-3**(ss[j]-ss[i])*cs[i]
        assert c%(1<<i)==0
        return c>>i
    G=gcd(D,cs[n]);q=D//G
    ev=list(range(n)) if half else [i for i,a in enumerate(w) if a=='0']
    b=len(ev)
    counts['cycles']+=1;counts['positive' if D0>0 else 'negative']+=1
    if q==1:counts['integer']+=1
    detected=1
    cutdata=[]
    for ii,i in enumerate(ev):
        Ci=carry(i,i+n)
        assert gcd(D,Ci)==G
        for j in ev[ii+1:]:
            A=carry(i,j);B=carry(j,i+n)
            assert A>0 and B>0
            assert Ci==3**(ss[i+n]-ss[j])*A+(1<<(j-i))*B
            P,Q=3**(ss[j]-ss[i]),1<<(j-i)
            P2,Q2=3**(ss[i+n]-ss[j]),1<<(i+n-j)
            determinant=A*(Q2-P2)-B*(Q-P)
            assert determinant==carry(j,j+n)-Ci
            if half and j==i+1 and j+1<n:
                j2=j+1;A2=carry(i,j2);B2=carry(j2,i+n)
                det2=A2*((1<<(i+n-j2))-3**(ss[i+n]-ss[j2]))-B2*((1<<(j2-i))-3**(ss[j2]-ss[i]))
                assert gcd(D,determinant,det2)==G
                counts['adjacent_determinants']+=1
            da,db=gcd(D,A),gcd(D,B)
            m=gcd(da,db)
            delta=(da//m)*(db//m)
            supported=gcd(D,pow(delta,D.bit_length(),D))
            cert=supported//gcd(supported,m)
            assert q%cert==0 and gcd(q//cert,cert)==1
            detected=lcm(detected,cert)
            # Complementary carry common-prime transfer identity.
            ab=rough(gcd(A,B));aG=rough(gcd(A,G))
            assert ab==rough(gcd(A,Ci))
            assert ab//aG==rough(gcd(A//gcd(A,G),Ci//G))
            counts['transfer_checks']+=2
            counts['cuts']+=1
            cutdata.append((i,j,A,B,cert))
    assert q%detected==0 and gcd(detected,q//detected)==1
    if q>1:
        kind='full' if detected==q else 'none' if detected==1 else 'partial'
        counts[kind]+=1
        examples.setdefault((D0>0,kind),(w,D0,G,q,detected,b))
    primes=factors(D) if smallprimes is None else {p:vp(D,p) for p in smallprimes if D%p==0}
    for p,d in primes.items():
        g=vp(G,p)
        if g==d:
            assert all(vp(A,p)==vp(B,p) or min(vp(A,p),vp(B,p))>=d for _,_,A,B,_ in cutdata)
            continue
        counts['prime_checks']+=1
        m=p**(g+1);V=(cs[n]*pow(3,-s,m))%m
        assert V%p**g==0 and V%p**(g+1)!=0
        z={i:(cs[i]*pow(3,-ss[i],m))%m for i in ev}
        picked=False
        for i,j,A,B,cert in cutdata:
            assert (A%m==0)==((z[j]-z[i])%m==0)
            assert (B%m==0)==((V-(z[j]-z[i]))%m==0)
            mismatch=min(vp(A,p),d)!=min(vp(B,p),d)
            assert mismatch==(cert%p==0)
            if mismatch:
                assert vp(cert,p)==d-g
            if A%m==0 or B%m==0:assert mismatch
            if mismatch:picked=True
            counts['normalized_cut_checks']+=1
        assert picked==(detected%p==0)
        phi=m-m//p
        if b>phi:
            assert picked
            counts['threshold_checks']+=1
            if half:
                L=n//(phi+1)
                selected={j*L for j in range(phi+1)}
                hits=[(i,j) for i,j,A,B,cert in cutdata if i in selected and j in selected and cert%p==0]
                assert hits and all(min(j-i,n-j+i)>=L for i,j in hits)
                counts['balanced_threshold']+=1
            if g:counts['partial_cancel_threshold']+=1
        if g==0 and b==p-1:
            counts['equality_checks']+=1
            gap_ok=(all(2%p==pow(3,int(w[i]),p) for i in ev) if half else
                all(pow(2,(ev[(i+1)%b]-ev[i])%n,p)
                ==pow(3,((ev[(i+1)%b]-ev[i])%n)-1,p) for i in range(b)))
            assert (not picked)==gap_ok
            if D0>0 or half:assert picked
            if not picked:examples.setdefault('equality_negative',(w,D0,G,q,p,b))
        if not picked:counts['zero_detect_prime']+=1
    return q,detected

def run(half):
    global counts,examples
    counts={k:0 for k in counts};counts["adjacent_determinants"]=0;counts["balanced_threshold"]=0
    examples={}
    for n in range(2,15):
        for a in range(1,(1<<n)-1):
            w=f'{a:0{n}b}'
            if w!=canonical(w) or not primitive(w):continue
            if (1<<n)<=3**w.count('1'):continue
            check(w,half=half)

    rng=Random(812034)
    primes=(5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61)
    for n in (20,25,32,40,48,64):
        for _ in range(120):
            s=rng.randint(1,(n*63)//100)
            w=list('1'*s+'0'*(n-s));rng.shuffle(w);w=''.join(w)
            if (1<<n)>3**s and primitive(w):check(w,primes,half=half)
    # Sharp combinatorial boundary outside positive contraction: p=7,
    # (3/2)^4=2 mod 7, and varying one gap by order 6 keeps it so.
    w='1'*10+'0'+('11110'*5)
    assert primitive(w)
    q,detected=check(w,primes,half=half)
    if not half:assert q%7==0 and detected%7!=0

    print('half center:',half,'counts:',counts,flush=True)
    print('examples:',examples,flush=True)

run(False)
run(True)
