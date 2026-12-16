from math import gcd

def v2(x):
    return (x & -x).bit_length()-1

def odd_step(x):
    z=3*x+1
    e=v2(z)
    return z>>e,e

def threshold(h):
    d=1
    while 3**d <= 1<<(h+d):
        d+=1
    return d

def test():
    count=0; stays=0; non_drop=0
    for h in range(2,13):
        M=(1<<h)-1; b=threshold(h)
        for d in range(1,21):
            for u in range(1,200,2):
                x=M*(1<<d)*u-1; y=x
                for _ in range(d-1):
                    y,e=odd_step(y); assert e==1 and y%M==M-1
                y,e=odd_step(y)
                assert e==1+v2(3**d*M*u-1)
                assert y== (3**d*M*u-1)//(1<<(e-1))
                assert (y%M==M-1)==((e-1)%h==0)
                if y%M==M-1:
                    stays+=1
                    if y>=x:
                        non_drop+=1
                        assert d>=b and x>=M*(1<<b)-1
                count+=1
        # Construct a non-dropping run at the minimum possible d, with exact e=h+1.
        u=(-pow(3**b,-1,1<<(h+1)))%(1<<(h+1))
        x=M*(1<<b)*u-1; y=x
        for j in range(b):
            y,e=odd_step(y)
            assert y>x and y%M==M-1 and e==(1 if j<b-1 else h+1)
        print(h,b,u,x.bit_length())
    print('cases, preserved residue, preserved and non-dropping:',count,stays,non_drop)
    # General constant residues: first growing step can only preserve -1.
    general=0
    for M in range(3,100,2):
        for x in range(3,1000,2):
            y,e=odd_step(x)
            if y%M==x%M:
                assert gcd(x,M)==1
                if y>=x:
                    assert e==1 and x%M==M-1
            general+=1
    print('general residue cases:',general)
    windows=0
    for x in range(1,2000,2):
        values=[x]; es=[]
        for _ in range(32):
            y,e=odd_step(values[-1]); values.append(y); es.append(e)
        for i in range(0,32,4):
            g=0; G=values[i]+1
            for j in range(i,32):
                g=gcd(g,es[j]-1); G=gcd(G,values[j+1]+1)
                assert G>>v2(G)==gcd((values[i]+1)>>v2(values[i]+1),(1<<g)-1)
                windows+=1
    print('exact common-divisor window checks:',windows)
if __name__=='__main__':test()
