"""Exact certificate for the fixed-endpoint extended residue obstruction."""
from fractions import Fraction as F
from math import gcd

N,S=10439860591,6586818670
P=79*1153*5821007
M=P**3
X,Y=2**66-1,2**66

def log_bounds(a, terms=160):
    t=F(a-1,a+1)
    lo=2*sum((t**(2*j+1)/ (2*j+1) for j in range(terms)),F(0))
    return lo,lo+2*t**(2*terms+1)/((2*terms+1)*(1-t*t))

def step(z):
    return (3*z+1)//2 if z%2 else z//2

def base(i):
    return (i*S+N-1)//N

def main():
    l2,u2=log_bounds(2); l3,u3=log_bounds(3)
    low,up=N*l2-S*u3,N*u2-S*l3
    assert 0<low<up and N*up<l3 and gcd(N,S)==1
    assert up<F(1,6) # exp(-lambda)>1-lambda>5/6
    assert up*F(12023,100)*2**60+1120000000<2**32
    assert F(S,3)<2**32 and M>2**116
    z=X;b=0
    for i in range(1,246):
        b+=z%2;z=step(z)
        assert z>X and 3**b>2**i
        if i==5:assert 3**b>5*2**i
    assert b==155==base(245) and z%2==0 and step(z)<X
    print('actual first drop',246,step(z))
    z=Y;t=b=0;two=three=1; high=0;last=0;maxgap=0
    while b<10000:
        if z%3==2 and z%9!=5 and (2*z-1)//3>Y:
            new=(2*z-1)//3; b+=1;three*=3
        else:new=2*z
        assert step(new)==z
        z=new;t+=1;two*=2
        assert z>Y and z%3 and two>three
        if two>6*three:
            maxgap=max(maxgap,t-last);last=t;high+=1
    assert last==t and maxgap<=5 and high==t-4
    chunks=(N-t-245-2*t)//180
    i=245+180*chunks; length=N-t-i; ones=S-b-base(i)
    assert chunks>=20000 and 5<=ones<=length and S-b>base(N-t)-1
    assert two>6*three
    # Bridge starts above 1; first five odds cross 5; end above 5.
    assert 3**5>5*2**5
    # The original 180-step chunks and Fourier switches remain unchanged.
    assert 168-(168*S+N-1)//N-1>=60
    assert 2*S>N and 3*S<2*N and M<2**118
    assert 2*M*287**20000<289**20000
    print('reverse steps, odd steps, ancestor bits',t,b,z.bit_length())
    print('reverse high states, max high gap',high,maxgap)
    print('chunks, bridge length, bridge odds',chunks,length,ones)
    print('combined modulus bits',(M*2**245*three).bit_length())
    print('nonzero defect bound 2^(N+32); sufficient boundary product 2^(N-84)')

if __name__=='__main__':
    if not __debug__:raise SystemExit('enable assertions')
    main()
