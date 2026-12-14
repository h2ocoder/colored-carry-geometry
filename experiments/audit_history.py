"""Cross-check cylinder search totals by Euclidean summation and replay
each surviving path directly. This does not use the C++ lattice basis.
"""
from pathlib import Path
from paired_windows import word, floor_sum

if not __debug__:
    raise RuntimeError("Assertions are required.")

H, A, X, Y, Z = 2**64, 3**40, 8780560539440286595, 5786989679856511943, 11442065482382244443


def points(b):
    M = 2**b
    start, stop = (H//64-1-X)//M+1, (H-X)//M+1
    carry = H*Y-A*X
    lo, hi = (carry-1408*H+M-1)//M, carry//M

    def sum_floors(shift):
        q,r = divmod(A*start+shift,H)
        return (stop-start)*q + floor_sum(stop-start,H,A,r)

    # Number of e satisfying lo <= A*d-H*e <= hi, summed over d.
    return sum_floors(-lo)-sum_floors(-hi-1)


def audit():
    lines = iter(Path(__file__).with_name('window_history_results.txt').read_text().splitlines())
    previous = set()
    for b in reversed(range(25,31)):
        header = next(lines).split()
        assert header[:2] == ['past_bits',str(b)]
        paths = set()
        for line in lines:
            tokens = line.split()
            if tokens[0]=='points':
                assert int(tokens[1]) == points(b)
                assert len(paths) == int(tokens[-1]) <= int(tokens[3])
                break
            x,y,z = map(int,tokens[:3])
            assert 0 < min(x,y,z) and max(x,y,z) <= H
            assert (x-X)%2**b == (y-Y)%2**b == 0
            assert min(word(x,t)[0] for t in range(128)) >= H//64
            yy,w = word(x,64)
            zz,v = word(y,64)
            assert (yy,zz,w.bit_count(),v.bit_count()) == (y,z,40,41)
            if z==Z:
                assert tokens[3:] == ['reference']
            else:
                assert tokens[3:] == ['common_bits',str(((z-Z) & (Z-z)).bit_length()-1)]
            assert (x,y,z) not in paths
            paths.add((x,y,z))
        else:
            raise ValueError('No totals')
        assert previous <= paths and (X,Y,Z) in paths
        previous = paths
        ends = {z for x,y,z in paths}
        counts = [sum((z-Z)%2**j==0 for z in ends) for j in range(65)]
        first = counts.index(1)
        print(b,points(b),len(paths),counts[:first+1])
    assert not list(lines)


if __name__ == '__main__':
    audit()
