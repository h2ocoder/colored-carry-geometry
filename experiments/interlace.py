"""Exact certificate for Interlacing.md. Run with assertions enabled."""
from itertools import product

def interlacing_certificate():
    # Columns of a positive term of C_{P R Q}, indexed by the four paths.
    # Each pair gives 1000 times the coefficients of its even and odd counts.
    assert 3**1000 < 2**1585 and 2**1000 < 3**631
    zero, two, three, carry = (0,0),(1000,1000),(0,1585),(1000,1585)
    rows = []
    for omit in range(4):
        middle = omit ^ 1
        first, last = (2,3) if omit<2 else (0,1)
        options = []
        for i,k in [(first,last),(last,first)]:
            order = [i,middle,k]
            for j in range(3):
                row = [zero]*4
                for t,h in enumerate(order):
                    row[h] = two if t<j else carry if t==j else three
                options.append(row)
        rows.append(options)
    total = 0
    for selected in product(*rows):
        for w in product((1000,1585), repeat=4):
            A,B = [max(sum(w[j]*selected[j][i][d] for j in range(4))
                       for i in range(4)) for d in range(2)]
            if 128*(369*A+631*B) < 127000000*sum(w):
                break
        else:
            raise AssertionError(selected)
        total += 1
    print("interlacing certificates", total)

if __name__ == '__main__':
    if not __debug__: raise SystemExit('Enable assertions')
    interlacing_certificate()
    def walk(x):
        rows=[]
        for _ in range(8):
            a=x%2
            y=(3**a*x+a)//2
            rows.append((a,x%5,y%5))
            x=y
        assert rows[0][1]==rows[-1][2]==1
        return ''.join(str(r[0]) for r in rows), sorted(rows)
    a,I=walk(151)
    b,J=walk(291)
    assert (a,b)==('11100000','11000010') and I==J and a not in b+b
    print('Identical mod-5 tables, different cyclic words:',a,b)
