"""Local bounds on simultaneous prime positions and starts. Python 3.10+."""
from math import gcd
from drop_prime_indices import classify, follow

U, V, R = 4096, 2187, 30
D = U-V
SLOTS = [1,7,11,13,17,19,23,29]
TRIPLE = [(98481572530738799,721300580059121),
          (52582812286309999,385128019675121),
          (28075832634316399,205633539802121)]


def primes_proved():
    # In increasing order prove each n prime by an element of order n-1.
    # Trial division gives the initial primes. The larger listed numbers
    # are suggestions only, checked here along with the six target primes.
    proved = []
    for n in range(2,10000):
        if all(n%p for p in proved if p*p <= n):
            proved.append(n)
    extra = [28901,74017,825101,1512569,1490788693,2809678171,
             9829519111,168375077417,275253261120749]
    for n in sorted(extra + [v for pair in TRIPLE for v in pair]):
        k = n-1
        factors = []
        for p in proved:
            if k%p == 0:
                factors.append(p)
                while k%p == 0:
                    k //= p
            if k == 1:
                break
        assert k==1
        assert any(pow(a,n-1,n)==1 and all(
            pow(a,(n-1)//p,n)!=1 for p in factors) for a in range(2,100))
        proved.append(n)
    return proved


def forms(i, f, r):
    # t + U^(r-1)*n is the first family parameter. Subsequent
    # parameters are also affine in n. Return start and rank forms.
    t = -f.g*pow(D,-1,U**(r-1)) % U**(r-1)
    for a in range(r):
        v = U**(r-1-a)*V**a
        yield (f.x+U*t,U*v), (i+R*t,R*v)
        if a+1 < r:
            assert (f.g+D*t)%U==0
            t -= (f.g+D*t)//U


def check():
    primes = primes_proved()
    fs = classify(19)[19]
    assert len(fs)==R and D==23*83
    assert SLOTS==[i for i in range(1,R+1) if gcd(i,R)==1]
    for i,maximum in zip(SLOTS,[11,20,19,14,22,11,5,12]):
        f = fs[i-1]
        assert gcd(f.g,D)==1
        # Explicitly test all primes up to 46. Larger primes
        # cannot obstruct 2r forms for r<=23, since all slopes
        # have prime factors only 2,3,5.
        for r in (maximum,maximum+1,22,23):
            pairs = list(forms(i,f,r))
            for both in (False,True):
                aff = [z for pair in pairs for z in (pair if both else pair[1:])]
                bad = [p for p in primes if p<=46 and
                       not any(all((a+b*t)%p for a,b in aff) for t in range(p))]
                assert bool(bad)==(r>(maximum if both else 22))
                if r==23 and not both:
                    assert bad==[23]
        print('slot',i,'joint local maximum',maximum)
    x = TRIPLE[0][0]
    f = fs[10]
    for start,rank in TRIPLE:
        assert start==x and rank%R==11
        assert x==f.x+U*(rank//R)
        w,g = follow(x,12)
        assert w==f.word=='111101101000'
        assert g==f.g+D*(rank//R)
        x -= g
    print('six primes certified, final landing',x)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check()
