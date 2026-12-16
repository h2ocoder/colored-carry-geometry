"""Integer certificate for research/Cycle-depth-growth.md.

From the repository root run python3 experiments/cycle_depth_growth.py.
"""
from fractions import Fraction as F
from cycle_depth_nine import parent_cap, duration, upper_neighbor, P, Q
from cycle_product_band import continued_fraction

R = F(99,80)
r = F(7,5)
q = 64
EPS = F(1,100)
K = 400
M = 2*K
SHORT = 146


def complete_counts():
    # For small first children, run their exact relaxation past M.
    end = parent_cap(SHORT-1)
    assert end == 4211
    T = [duration(i) for i in range(end+1)]
    A = [0]*(end+1)
    A[0] = A[1] = 1
    for f in range(1,M):
        if 1+T[f] == T[f+1]:
            A[f+1] = max(A[f+1], A[f])
            continue
        n = min(end, parent_cap(f)) if f < SHORT else M
        live = [0]*(n+1)
        live[f+1] = A[f]
        final = [0]*(n+1)
        for i in range(f+1,n+1):
            if not live[i]:
                continue
            final[i] += live[i]  # final zero-count child
            for j in range(1,min(f,n-i)+1):
                # T[i]-1 is the number of decisions before this child.
                if T[i]-1+T[j] == T[i+j]:
                    final[i+j] += live[i]*A[j]
                else:
                    live[i+j] += live[i]*A[j]
        for i in range(f+1,n+1):
            A[i] = max(A[i],final[i])
    for i in range(K,end+1):
        assert A[i]*i*i <= EPS*r**i
    return T, A


def partial_counts(T,A):
    # B[i] for sequences of complete children with deficit sum < beta.
    # H[i] takes the larger multiplicity at the two possible lengths.
    B = [1]
    H = [1]
    for i in range(1,M+1):
        x,y = A[i],0
        for j in range(1,i):
            if T[i-j]+T[j] == T[i]:
                x += B[i-j]*A[j]
            else:
                y += B[i-j]*A[j]
        B.append(x if T[i+1] == T[i]+2 else 0)
        H.append(max(x, y+B[i]))
    # q^{-delta(i)}=(3^i/2^{T[i]})^6
    weights = [F(3**i,2**T[i])**6/r**i for i in range(M+1)]
    for i in range(K,M+1):
        assert B[i]*weights[i]*i*i <= 16*EPS
        assert H[i]*i*i <= 17*729*EPS*r**i
    # For i >= M and j < K, (i/(i-j))^2 <= (M/(M-j))^2.
    # For K <= j <= i/2, use 4 and sum 1/j^2 <= 1/(K-1).
    for seq,c,goal in ((A,1,F(4,5)),(B,16,F(5,4))):
        total = sum(F(M,M-j)**2*weights[j]*seq[j] for j in range(1,K))
        assert total+4*c*EPS/(K-1) < goal
    assert 1+16*F(4,5)+F(5,4) < 16
    assert 16*(1+F(1,q)) <= 17
    assert q**1 * F(3,2)**6 == 729
    # Parent of size n=f+t+1, with n > M and f >= SHORT.
    for f in range(SHORT,K):
        assert A[f]*4*17*729 <= r**(f+1)
    for t in range(K):
        assert H[t]*(1+F(t+1,K))**2 <= r**(t+1)
    assert 17*729*EPS*(F(2,K)+F(1,K*K))**2 < r
    return B


def prefixes(T,A,B):
    # alpha > 79/50, hence R^alpha > r.
    assert 3**50 > 2**79 and R**79 > r**50
    # After a compulsory child containing f >= 61 odd decisions.
    assert sum(F(B[i],1)/r**i for i in range(K))+16*EPS*27/(K-1) < 7
    assert F(3,2)**6 < 27
    assert all(7*(f+1)*A[f] <= r**f for f in range(61,K))
    assert 7*(K+1)*EPS < K*K
    # Smaller compulsory children. For a fixed size k <= 60, U[k][t]
    # bounds the number of prefixes of length t for one fixed profile.
    U = [[1,1],[1,1,1]]
    extra = {}
    for f in range(1,61):
        # At least the compulsory child is complete, followed by zero or
        # more full children and a positive prefix of one last child.
        summed = [sum(row[v] for row in U if len(row)>v)
                  for v in range(1,T[f]+1)]
        for s in range(1,T[K-1]+T[f]+1):
            extra[f,s] = 0
        for j in range(K):
            if not B[j]:
                continue
            length = T[j] if j else 0
            for v, count in enumerate(summed,1):
                extra[f,length+v] += A[f]*B[j]*count
        for s in range(1,T[K-1]+T[f]+1):
            assert (2 if s>T[K-1] else 1)*extra[f,s] <= R**(1+T[f]+s)
        if f < 60:
            row = [1]
            for t in range(1,T[f+1]+1):
                lim = max(U[g][t-1] if t <= T[g]+1 else extra[g,t-1-T[g]]
                          for g in range(1,f+1))
                row.append(min(2**t,A[f+1],lim))
            U.append(row)
    # Terms j >= K can occur only at s > T[K-1]. Reserve half of the bound for them.
    # For each possible prefix length v of a last child, at most one j.
    assert max(A[f]/r**f*(f+1)*T[f] for f in range(1,61))*2*16*EPS*27 < K*K
    print('All depths: at most (99/80)^t distinct t-bit prefixes per fixed size.')


def certify():
    continued_fraction()
    T,A = complete_counts()
    print('Whole blocks checked up to',M,'and short-child parents up to',parent_cap(SHORT-1))
    B = partial_counts(T,A)
    prefixes(T,A,B)
    test(T,A,B)


def prefix_tables(T,A,B,upto):
    # G[f][s] is the bound at s binary decisions for a block whose
    # mandatory first child has f odd inputs. Evaluate the recurrence
    # in increasing f. Any child has a strictly smaller first child.
    G={}
    Y=[[1,1],[1,1,1]]
    opt=[1]*(upto+1)
    accum=[0]*(upto+1)
    accum[1]=1
    for f in range(1,len(A)):
        if T[f]>=upto:
            break
        g=[1]+Y[f]+[0]*(upto-T[f]-1)
        G[f]=g
        for j,c in enumerate(Y[f]):
            accum[j]+=c
        V=[0]*(upto+1)
        for v in range(1,T[f]+1):
            forced=1+int(v==1)+sum(min(1<<(v-1-d),opt[v]) for d in range(1,v))
            V[v]=min(accum[v],forced)
        if T[f]+1<T[f+1]:
            for s in range(1,upto-T[f]):
                count=0
                for j in range(s):
                    length=T[j] if j else 0
                    if length>=s:
                        break
                    if j==0 or T[f+j+1]==T[f]+T[j]+2:
                        count+=B[j]*V[s-length]
                i=1+T[f]+s
                g[i]=A[f]*count
                opt[i]=max(opt[i],g[i])
        for j,x in enumerate(g):
            opt[j]=max(opt[j],x)
        Y.append([min(A[f+1],v) for v in opt[:1+T[f+1]]])
    return G


def visit_bounds(T,A,B,upto):
    G=prefix_tables(T,A,B,upto)
    counts=[0]*(upto+1)
    for f,g in G.items():
        charge=parent_cap(f)
        acc=0
        for j,x in enumerate(g):
            acc+=x
            if T[f]<j:
                counts[j]=max(counts[j],charge*acc)
    return counts


def direct(b,d):
    # A depth d start is 2^d u - 1, u odd. Check every exception.
    assert b+1-d<=15
    count=0
    peak=0
    for u in range(((1<<b)//(1<<d)+1)|1,(1<<(b+1))//(1<<d)+1,2):
        assert u%2==1
        y=(1<<d)*u-1
        assert 1<<b<=y<1<<(b+1)
        v=3**d*u-1
        i=d
        while v>=y:
            v=(3*v+1)//2 if v%2 else v//2
            i+=1
            assert i<2**20
        count+=1
        peak=max(peak,i)
    return count, peak


def test(T,A,B):
    # 1/(3 log 2) < 49/100, beta < 585/1000.
    assert 2*(F(1,3)+F(1,81))*3*49>100
    assert P+1 < F(1585,1000)*Q
    # For m < 2^16500 the penultimate uniform child at the minimum
    # has count below 2^8100. Thus the parent meets the count cutoff.
    assert F(72,1000)+F(1585,1000)*16500 < 26154
    assert 6*5000*26154**2*R**26154 < 1 << 8100
    assert 5000 * (1 << 16200) < 1 << 16384
    # For b >= 32782, direct correction bound.
    assert 8230*(1 << 32768) < 1 << 32783
    # For 500 <= b < 32782, use 8b/5 as an upper bound
    # on the number of bits. The actual threshold
    # t=b+1+ceil((585*d+72)/1000) is no larger than 8b/5.
    assert F(1585,1000)*501+F(72,1000)+1 <= 800
    assert 2+F(585,1000)*8230 < 5000
    assert 6*5000*F(8,5)**2 < 1<<17
    assert F(49,100)*(1+R/(2-R))<2
    assert R**13 < 16
    assert 2**49*500**4 < 2**100 and F(501,500)**20 < 2
    # For 71 <= b < 500, test all depths.

    upto=800
    counts=visit_bounds(T,A,B,upto)
    print('count at 72, 115, 200, 400, 800',*[counts[i] for i in (72,115,200,400,800)])
    assert all(counts[i]>=i for i in range(72,upto+1))
    n=0
    peak=0
    for b in range(71,500):
        weak=[]
        for d in range(2,b+2):
            t=b+1+(585*d+72+999)//1000
            k=counts[t]
            cost_num=sum(counts[i]<<(t-i) for i in range(b+1,t+1))+counts[t]
            assert 49*1000*cost_num < (100*72)<<t
            if 49*8230*k*cost_num < 100<<t:
                continue
            a,c=upper_neighbor(k)
            assert a*Q>c*(P+1)
            if 49*Q*cost_num<100*(a*Q-c*(P+1))<<t:
                continue
            weak.append(d)
        if weak:
            print('direct check, b',b,'depths',min(weak),max(weak))
            for d in weak:
                total, steps = direct(b,d)
                n+=total
                peak=max(peak,steps)
    assert 8230*(1 << 40) < 1 << 72
    print('direct checks',n,'maximum first drop',peak)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    certify()
