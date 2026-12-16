"""Two-pair analogue of three_sum_barrier.py at 3^(1+W)=6."""
from fractions import Fraction as Q
from three_sum_barrier import advance, retreat


def build(padding):
    # z[0]=0, and f=3^z. All four levels vanish outside [-5,0].
    f={0:Q(1)}
    for t in range(-1,-7-padding,-1):
        f[t]=retreat(f[t+1])
    for t in range(1,2+padding):
        f[t]=advance(f[t-1])
    l,r=min(f),max(f)
    e={t:(0,0,0,0) for t in f}
    e.update({-5:(1,1,0,0),-4:(1,0,0,0),-2:(0,0,1,0),
              -1:(0,0,1,0),0:(1,0,1,1)})
    assert f[-1]==2 and all(f[t]<=2 for t in f if any(e[t]))
    M=2**(r-l)
    P=3*M
    A=3**sum(f[t]<2 for t in range(l,r))
    words=[]
    seeds=[]
    for i in range(4):
        row=[int(f[t]<2)+e[t+1][i]-e[t][i] for t in range(l,r)]
        assert set(row)=={0,1} and 3**sum(row)==A
        C=0
        for t,d in enumerate(row):
            C=3**d*C+d*(1<<t)
        u=-C*pow(A,-1,M)%M
        seeds.append(u+M*((1-u)*pow(M,-1,3)%3))
        words.append(row)
    k=sum(seeds[:2])-sum(seeds[2:])
    assert k%P==0
    seeds[-1]+=k
    for shift in range(256):
        starts=[u+(2**shift+10*j)*P for u,j in zip(seeds,[0,3,1,2])]
        x=starts[:]
        assert sum(x[:2])==sum(x[2:]) and max(x)==x[1]
        states=[]
        for t in range(l,r+1):
            assert all(y%3 and y>0 for y in x)
            states.extend(x)
            Z=[3**(1-j)*(2*y+1) for y,j in zip(x,e[t])]
            assert Z[0]<Z[2]<Z[3]<Z[1]
            d={-5:2,-4:4,-3:6,-2:2,-1:2}.get(t,0)
            assert sum(Z[2:])-sum(Z[:2])==d
            if t<r:
                assert all(y%2==words[i][t-l] for i,y in enumerate(x))
                x=[(3*y+1)//2 if y%2 else y//2 for y in x]
        assert sum(x[:2])==sum(x[2:])
        m=states[-4*l+1]
        if (len(set(states))==len(states) and min(states)==m
                and max(states)<6*m):
            print('steps',r-l,'starts',*starts)
            print('distinct',len(states),'minimum',m,'maximum',max(states),
                  'gap below six times minimum',6*m-max(states))
            return
    raise AssertionError('Insufficient common shift')


if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    build(0)
    build(40)
