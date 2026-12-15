"""Find positive starts from the low k bits of unsigned Collatz changes.

With odd q the observations are numerator differences on the denominator q.
Every residue 0 is represented by the positive modulus when listing starts.
Python 3.10+, standard library only.
"""
import argparse
from itertools import product


def trace(x, k, length, q=1):
    if min(x,k,length,q)<1 or not q%2:
        raise ValueError('use positive inputs and odd q')
    mask = (1<<k)-1
    result = []
    for _ in range(length):
        y = (3*x+q)//2 if x%2 else x//2
        result.append(abs(x-y) & mask)
        x = y
    return tuple(result)


def decode(observations, k=3, q=1):
    """Return (modulus, sorted positive representatives), no seed search."""
    gaps = tuple(observations)
    if not gaps or k<1 or q<1 or not q%2:
        raise ValueError('require a nonempty observation, positive k and odd positive q')
    base = 1<<k
    if any(not 0<=g<base for g in gaps):
        raise ValueError('observation outside the k-bit range')
    full = base << len(gaps)
    starts = []
    # Try either parity at the LAST input. Each backward step adds one bit.
    for b in (0,1):
        modulus = base*2
        x = (2*gaps[-1]-q*b)%modulus
        for d in reversed(gaps[:-1]):
            b ^= d & 1
            modulus *= 2
            x = (2*x-q*b)%modulus
            if b:
                # Unique integer x' modulo modulus satisfying 3*x' = x.
                x = (x+((-x*modulus)%3)*modulus)//3
            if (x+q*b)//2 % base != d:
                break
        else:
            starts.append(x or full)
    return full, tuple(sorted(starts))


def exceptions(k, length, q=1):
    if k<3 or length<2 or q<1 or not q%2:
        raise ValueError('require k >= 3, length >= 2, odd positive q')
    r = 1 << (k+length-2)
    sign = 1 if length%2 else -1
    def rep(x):
        return x%(4*r) or 4*r
    return sorted(tuple(sorted((rep(2*c+j*r),rep(2*c-q+sign*j*r))))
                  for c in (0,q) for j in range(4))


def first_difference(x, y, k=3, q=1):
    """First 1-based index where records differ, or None for eternal agreement.

    Positive numerators on a fixed odd denominator. Uses only the starting
    inputs, no iteration. For k>=3, candidate lengths of each parity have
    separate valuation bounds.
    """
    if min(x,y,q)<1 or not q%2 or k<3:
        raise ValueError('use positive starts, odd positive q and k >= 3')

    def v2(n):
        return (n & -n).bit_length()-1 if n else float('inf')

    if x==y or {x,y}=={q,2*q}:
        return None
    if (x-y)%2==0:
        return 1+max(0,v2(x-y)-k)
    if x%2:
        x,y = y,x
    if (x-y-q) % (2 << k):
        return 1
    c = q if (x//2)%2 else 0
    u,v = x-2*c, y-(2*c-q)
    t = min(v2(u),v2(v))
    best = 1
    for parity, gap in [(0,u+v),(1,u-v)]:
        bound = min(t+2,v2(gap))-k
        bound -= (bound-parity)%2
        best = max(best,bound)
    return best+1


def required_length(bound, k=3):
    """Least L >= 2 guaranteeing separation up to the 1,2 phase."""
    if bound < 1 or k < 3:
        raise ValueError('use a positive bound and k >= 3')
    return 2*max(1,(bound.bit_length()-k+2)//2)


def selftest():
    if not __debug__:
        raise SystemExit('enable assertions')
    classes = words = 0
    for k in range(1,6):
        for length in range(1,11):
            if k+length>13:
                continue
            N = 1 << (k+length)
            for q in (1,3,5,23):
                groups = {}
                for x in range(1,N+1):
                    groups.setdefault(trace(x,k,length,q),[]).append(x)
                classes += N
                for key, vals in groups.items():
                    assert decode(key,k,q)==(N,tuple(vals))
                if k>=3 and length>=2:
                    assert sorted(tuple(z) for z in groups.values() if len(z)>1)==exceptions(k,length,q)
                if k*length<=10:
                    for key in product(range(1<<k),repeat=length):
                        assert decode(key,k,q)==(N,tuple(groups.get(key,())))
                        words += 1
    count = 0
    for q in (1,3,5,23):
        for k in range(3,7):
            traces = {x:trace(x,k,18,q) for x in range(1,193)}
            for x in traces:
                for y in range(1,x+1):
                    exact = next((i for i,(a,b) in enumerate(zip(traces[x],traces[y]),1) if a!=b),None)
                    assert first_difference(x,y,k,q)==exact
                    count += 1
            for length in range(2,15):
                for x,y in exceptions(k,length,q):
                    j=first_difference(x,y,k,q)
                    assert j is None or j>length
                    assert trace(x,k,length,q)==trace(y,k,length,q)
                    if j is not None:
                        assert trace(x,k,j-1,q)==trace(y,k,j-1,q)
                        assert trace(x,k,j,q)!=trace(y,k,j,q)
    assert required_length(8388608)==22
    assert first_difference(4194303,4194304)==22
    assert first_difference(1,2) is None
    assert first_difference(2**1000-1,2**1000)==1000
    print('first-difference comparisons',count)
    print('starting classes',classes,'small observation strings including invalid',words)
    x=3141592
    seq=trace(x,3,20)
    assert decode(seq)==(8388608,(x,))
    print('demo',x,''.join(map(str,seq)))
    for a,b in exceptions(3,20):
        assert trace(a,3,20)==trace(b,3,20)
        assert decode(trace(a,3,20))==(8388608,(a,b))
        print('pair',a,b,''.join(map(str,trace(a,3,20))), 'first difference',first_difference(a,b))


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--bits',type=int,default=3)
    p.add_argument('--q',type=int,default=1)
    sub=p.add_subparsers(dest='command',required=True)
    sub.add_parser('selftest')
    a=sub.add_parser('trace')
    a.add_argument('start',type=int)
    a.add_argument('length',type=int)
    b=sub.add_parser('decode')
    b.add_argument('record',help='a digit string, or comma-separated values')
    b.add_argument('--bound',type=int,help='optional inclusive upper bound on the start')
    c=sub.add_parser('pairs')
    c.add_argument('length',type=int)
    z=sub.add_parser('separate',help='first distinguishing step without iterating')
    z.add_argument('x',type=int)
    z.add_argument('y',type=int)
    z=sub.add_parser('length',help='least sufficient record length L >= 2 for integers')
    z.add_argument('bound',type=int)
    t=p.parse_args()
    try:
        if t.command=='selftest':
            return selftest()
        if t.command=='separate':
            print('first distinguishing step',first_difference(t.x,t.y,t.bits,t.q) or 'never')
        if t.command=='length':
            if t.q!=1:
                raise ValueError('the range theorem uses integer starts, q=1')
            print('steps needed except for 1 and 2',required_length(t.bound,t.bits))
        if t.command=='trace':
            digits=trace(t.start,t.bits,t.length,t.q)
            print(('' if t.bits<=3 else ',').join(map(str,digits)))
        if t.command=='pairs':
            for a,b in exceptions(t.bits,t.length,t.q):
                print(a,b)
        if t.command=='decode':
            items=t.record.split(',') if ',' in t.record or t.bits>3 else list(t.record)
            N,starts=decode(map(int,items),t.bits,t.q)
            if not starts:
                print('Impossible observation string.')
                return
            if t.bound is not None and t.bound<=0:
                raise ValueError('use a positive bound')
            print('modulus',N)
            for x in starts:
                if t.bound is None:
                    print('starts',x,'+',N,'* j for integers j >= 0')
                elif x<=t.bound:
                    j=(t.bound-x)//N
                    if not j:
                        print('start',x)
                    else:
                        print('starts',x,'+',N,'* j for j = 0 through',j)
            if t.bound is not None and min(starts)>t.bound:
                print('No positive start within the bound.')
    except ValueError as exc:
        p.error(str(exc))


if __name__=='__main__':
    main()
