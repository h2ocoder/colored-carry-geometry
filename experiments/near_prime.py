"""Finite checks for Near-prime.md. Use Python 3.10+, assertions enabled.

The group length is deliberately enlarged at finite K. The second test
also shrinks the counter radix to exercise multi-digit carry and wrap.
These are construction tests, not a finite version of the asymptotic bounds.
"""
from itertools import combinations
from math import gcd, lcm


def codebook(weight):
    result = []
    for zeros in combinations(range(1, 15), 15-weight):
        chars = ['1']*15
        for i in zeros:
            chars[i] = '0'
        result.append(''.join(chars))
        if len(result) == 1024:
            break
    assert len(result) == 1024 and result == sorted(result)
    return result


BOOK = {w: codebook(w) for w in (9, 10)}
DECODE = {bits: v for book in BOOK.values() for v, bits in enumerate(book)}
assert len(DECODE) == 2048


def channel(j, h):
    tag = '0'+format(j % h, f'0{(h-1).bit_length()}b')
    return tag if (j//h) % 2 == 0 else tag.translate(str.maketrans('01', '10'))


def pair(t):
    return '01' if int(t) else '10'


def carry(bits):
    c = 0
    for i, bit in enumerate(bits):
        if bit == '1':
            c = 3*c+(1 << i)
    return c


def check(T, K, S, u, ell, radix_bits, primes):
    assert K % T == 2 and S % T == 1
    h, H = T*u, T*(u+1)
    r = lcm(2*h, 2*H)
    B, A = 2**K, 3**S
    assert B > A and r == 2*T*u*(u+1)
    m = (K-303)//(256*ell)*ell
    extra = K-303-256*m
    base = 1 << radix_bits
    assert 0 <= extra <= m and m > ell+3 and m//ell <= base**ell
    L = 257*(ell+3)+303
    n = r*K
    tags = {a: [channel(j, a) for j in range(2*a)] for a in (h,H)}
    assert all(len(set(tag)) == len(tag) and 2*len(tag[0]) <= ell
               for tag in tags.values())

    def block(j, flip):
        cells, offset = [], 0
        for i in range(m):
            special = i == 0
            size = 256+(i >= m-extra)+303*special
            wt = (offset+size)*S//K - offset*S//K
            prefix = '0'*(127 if special else 15)+'1'
            for a in (h,H):
                tag = tags[a][j % (2*a)]
                prefix += pair(tag[i % len(tag)])
            tail = '010'
            if special:
                bit = (j % (2*h) >= h) ^ (flip and j % h == 0)
                tail = pair(bit)
            tail += '1'*(size-len(prefix)-225-len(tail))
            b, pos = divmod(i, ell)
            digit = b//(base**pos) % base
            v = digit+((pos == 0) << 148)+((b == m//ell-1) << 149)
            tens = wt-prefix.count('1')-tail.count('1')-15*9
            assert 0 <= tens <= 15
            groups = ''.join(BOOK[9+(k < tens)][(v >> (10*k)) & 1023]
                             for k in range(15))
            cell = prefix+groups+tail
            assert len(cell) == size and cell.count('1') == wt
            cells.append(cell)
            offset += size
        w = ''.join(cells)
        assert len(w) == K and w.count('1') == S
        return w

    def addresses(w):
        marker = '0'*15+'1'
        starts = [i for i in range(n) if w.startswith(marker, i)]
        assert len(starts) == m*r
        out = []
        for start in starts:
            t = start+len(marker)
            bits = w[t:t+4]
            assert bits[:2] in ('01','10') and bits[2:] in ('01','10')
            v = sum(DECODE[w[t+4+15*i:t+19+15*i]] << (10*i) for i in range(15))
            out.append((v % (1 << 148), (v >> 148)&1, v >> 149,
                        bits[1], bits[3]))
        seq = out+out[:ell]
        starts2 = starts+[x+n for x in starts[:ell]]
        for z, start in enumerate(starts):
            read = seq[z:z+ell]
            # The preceding trigger plus one is the earliest window
            # start for which this is the first complete trigger.
            prev = starts[z-1] if z else starts[-1]-n
            assert starts2[z+ell-1]+16+4+225-(prev+1) <= L
            offsets = [i for i, x in enumerate(read) if x[1]]
            assert len(offsets) == 1
            a = -offsets[0] % ell
            if read[0][2]:
                b = m//ell-1
            else:
                high = sum(read[i][0]*base**(i+a) for i in range(ell-a))
                low = sum(read[ell-a+i][0]*base**i for i in range(a))
                b = high+((low-1) % base**a)
            cell = b*ell+a
            skip = m-cell if m-cell < (ell+1)//2 else 0
            residues = []
            for idx, period in enumerate((h,H)):
                length = len(tags[period][0])
                chars = ['?']*length
                for i in range(length):
                    chars[((cell+skip) % m+i) % length] = read[skip+i][3+idx]
                residues.append(tags[period].index(''.join(chars)))
            blocks = [j for j in range(r) if j % (2*h) == residues[0]
                      and j % (2*H) == residues[1]]
            assert len(blocks) == 1
            assert ((blocks[0]-(skip>0)) % r)*m+cell == z
        # Independent all-bit check using exact integer keys, no hashes.
        mask, current, seen = (1 << L)-1, 0, set()
        for i, ch in enumerate(w+w[:L-1]):
            current = ((current << 1) | int(ch)) & mask
            if i >= L-1:
                seen.add(current)
        assert len(seen) == n

    D = B**r-A**r
    bound = 2*(B-A)*(B**h+A**h)*(B**H+A**H)
    nums, qs = [], []
    for flip in (False, True):
        blocks = [block(j,flip) for j in range(r)]
        w = ''.join(blocks)
        addresses(w)
        C = sum((B**j)*(A**(r-1-j))*carry(x) for j,x in enumerate(blocks))
        assert C == carry(w)
        d = gcd(C,D)
        Q = D//d
        assert bound % Q == 0
        for p,e in primes:
            assert D % p**e == 0 and Q % p != 0
        nums.append(C)
        qs.append(Q)
    first, second = block(0,False), block(0,True)
    pos = [i for i in range(K) if first[i] != second[i]]
    assert pos == [357,358]
    gap = 2**pos[0]*3**first[pos[-1]+1:].count('1')
    P = B**h+A**h
    assert abs(nums[1]-nums[0])*P == D*gap*A**(h-1)
    assert D//gcd(D,nums[1]-nums[0]) == P
    assert max(qs)**2 >= P
    print('K',K,'S',S,'n',n,'radix bits',radix_bits,'ell',ell,'cells',m,
          'L',L,'distinct windows per word',n,'Q bits',[x.bit_length() for x in qs],
          'pulse denominator bits',P.bit_length(),'prime powers',primes)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    assert 3**6309 < 2**10000 < 3**6310
    check(4,6462,4077,1,8,148,[(5,1)])
    check(4,6462,4077,1,8,1,[(5,1)])
