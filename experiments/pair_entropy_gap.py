from fractions import Fraction as F
from math import comb
from collections import defaultdict

def ln_series(x):
    assert 1 <= x <= 2
    z = (x-1)/(x+1)
    s = 2*sum((z**(2*j+1)/ (2*j+1) for j in range(24)), F(0))
    err = 2*z**49/(49*(1-z*z))
    return s,s+err

ln2 = ln_series(F(2))

def log2(x):
    k=0
    while x<1: x*=2; k-=1
    while x>2: x/=2; k+=1
    lo,hi=ln_series(x)
    return k+lo/ln2[1], k+hi/ln2[0]

def addmul(bounds, coeff, interval):
    a,b=sorted(coeff*x for x in interval)
    return bounds[0]+a,bounds[1]+b

def main():
    p=F(3,7); t=F(253,500); delta=F(1,320)
    b=[comb(3,k)*t**k*(1-t)**(3-k) for k in range(4)]
    db=[b[k]*(k/t-(3-k)/(1-t)) for k in range(4)]
    def conv(b):
        return [(1-p)*(b[k] if k<4 else 0)+p*(b[k-1] if k>0 else 0) for k in range(5)]
    f,df=conv(b),conv(db)
    assert sum(f)==1 and sum(df)==0
    h=d=(F(0),F(0))
    for x,y in zip(f,df):
        h=addmul(h,-x,log2(x)); d=addmul(d,-y,log2(x))
    H4=addmul((F(3),F(3)),-F(3,8),log2(F(6)))
    bound=h[1]+max(0,d[1]*(1-t),-d[0]*t)
    assert H4[0]-bound>delta
    cells=defaultdict(list)
    for a in range(5):
        for b in range(5): cells[3*a+4*b].append((a,b))
    assert {s:v for s,v in cells.items() if len(v)>1}=={12:[(0,3),(4,0)],16:[(0,4),(4,1)]}
    assert 2*p**8/ln2[1]>delta
    # Upper limiting residence exponent: beta=1-log_3(2), W=beta, W-a=3*beta-1.
    log3=log2(F(3)); beta=(1-1/log3[0],1-1/log3[1])
    upper=(H4[1]*beta[1]-delta*(3*beta[0]-1))/4
    assert upper<F(18728,100000)
    print('Marginal tangent deficit > 1/320; two collision loss > 1/320')
    print('Tangent deficit lower bound:', float(H4[0]-bound))
    print('Collision deficit lower bound:', float(2*p**8/ln2[1]))
    print('New limiting exponent upper bound:',float(upper))
    print('All exact rational checks passed')

if __name__=='__main__': main()
