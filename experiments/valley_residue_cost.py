from math import gcd


def v2(n):
    return (n & -n).bit_length() - 1


def block(x):
    d = v2(x+1)
    u = (x+1) >> d
    z = 3**d*u-1
    a = v2(z)
    return z >> a, d, a, u


def witness(h):
    M = (1 << h)-1
    d = 1
    while 3**d <= 1 << (h+d):
        d += 1
    t = (-pow(3**d,-1,1 << (h+1))) % (1 << (h+1))
    return (M*t << d)-1


def least(h):
    M = (1 << h)-1
    best = witness(h)
    count = 0
    # For a nondecreasing block 2^a < 2*(3/2)^d < 2^(d+1).
    # Also 2^d <= x+1. For fixed d,a only the smallest exact lift
    # can minimize x; if the slope is <=1 a larger lift cannot help.
    for d in range(1,(best+1).bit_length()):
        P = 3**d*M
        for a in range(h,d+1,h):
            mod = 1 << (a+1)
            t = ((1+(1 << a))*pow(P,-1,mod)) % mod
            x = (M*t << d)-1
            count += 1
            if x < best:
                y,dd,aa,u = block(x)
                assert (dd,aa)==(d,a)
                if y >= x:
                    best = x
    y,d,a,u = block(best)
    assert y >= best and gcd(u,(1 << a)-1) >= M
    assert u%M==0 and a%h==0
    return best,d,a,u//M,count


def test():
    cases=nondecrease=nontrivial=0
    for x in range(1,200000,2):
        y,d,a,u=block(x)
        M=gcd(u,(1 << a)-1)
        assert M==gcd(x+1,y+1) >> v2(gcd(x+1,y+1))
        t,k=u//M,((1 << a)-1)//M
        assert (3**d*t+k)%(1 << a)==0
        # Elementary exact power/height inequality underlying the proof.
        assert M*y < 3**d*u
        if y>=x:
            nondecrease+=1
            assert a<=d and M*(1 << d)<2*3**d
            if M>1: nontrivial+=1
        cases+=1
    print('block checks, nondecreasing, nontrivial gcd:',cases,nondecrease,nontrivial)
    total=0
    for h in range(2,257):
        x,d,a,t,count=least(h)
        total+=count
        w=witness(h)
        y,dd,aa,u=block(w)
        assert y>w and aa==h and u%((1 << h)-1)==0
        assert x<=w
        # Replay every constructed minimizing block by ordinary odd iteration.
        z=x
        for j in range(d):
            e=v2(3*z+1)
            z=(3*z+1)>>e
            assert e==(1 if j<d-1 else 1+a)
            assert (z+1)%((1 << h)-1)==0 and z>=x
        assert z==block(x)[0]
        if h in (2,4,8,16,32,64,128,256):
            print('h, minimum bits, d, a, cofactor bits:',h,x.bit_length(),d,a,t.bit_length())
    print('exact minimization cases:',total,'moduli:',255)


if __name__=='__main__':
    test()
