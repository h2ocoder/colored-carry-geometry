"""Individual-orbit exclusions and a universal finite-box audit for shortened T.

python3 experiments/visit_exclusions.py 27 16 32 54 41 --steps 1
python3 experiments/visit_exclusions.py 27 16 32 54 41
python3 experiments/visit_exclusions.py
"""
import argparse
from array import array
import json
from residue_operator import T


def check(seed, targets, steps):
    if seed < 1 or any(y < 1 for y in targets) or steps < 0:
        raise ValueError('Require positive inputs and a nonnegative step limit')
    seen = {}
    x = seed
    for i in range(steps+1):
        if x in seen:
            break
        seen[x] = i
        x = T(x)
    # x is the next state after the recorded distinct prefix.
    closed = x in seen
    # In the initial halving run the only multiples of 3 are obtained by
    # dividing the seed by powers of 2. No odd transition can produce one.
    def classify(y):
        if y in seen:
            return dict(target=y, result='visited', time=seen[y])
        if y%3 == 0:
            power,r = divmod(seed,y)
            if r == 0 and power > 0 and power & (power-1) == 0:
                return dict(target=y, result='forced', time=power.bit_length()-1)
            return dict(target=y, result='excluded', reason='initial halvings and mod 3')
        # T(5)=T(16)=8. Since 8 never returns to 8, these two
        # branches are mutually exclusive, including their ancestors.
        for a,b in ((5,16),(16,5)):
            if a not in seen:
                continue
            z = y
            for j in range(steps+1):
                if z == b:
                    return dict(target=y, result='excluded', reason='incompatible branches',
                                visited=a, other=b, target_steps=j)
                if z in (1,2,a):
                    break
                z = T(z)
        if closed:
            return dict(target=y, result='excluded', reason='complete finite orbit')
        return dict(target=y, result='unresolved', absent_through=steps)
    return dict(seed=seed, distinct_prefix=len(seen), closed=closed,
                peak_in_prefix=max(seen), targets=[classify(y) for y in targets])


def box(M):
    # The Boolean image sizes are the ranks of restricted pushforwards.
    states = set(range(1,M+1))
    best = (M,0,M)
    records = []
    for k in range(401):
        best = min(best,(len(states)+k,k,len(states)))
        if k in (0,6,60,100,200,300) or len(states)==2:
            records.append([k,len(states)])
        if len(states)==2:
            assert states == {1,2}
            break
        states = {T(n) for n in states}
    else:
        raise AssertionError('Did not reach the expected finite image')

    # Independent dynamic program. Occupancy for 1 and 2 includes both.
    counts = array('I',[0])*(M+1)
    counts[1] = counts[2] = 2
    for n in range(3,M+1):
        if counts[n]:
            continue
        x = n
        path = []
        for _ in range(402):
            if x<=M and counts[x]:
                break
            path.append(x)
            x = T(x)
        else:
            raise AssertionError('Uncertified tail')
        c = counts[x]
        for z in reversed(path):
            if z<=M:
                c += 1
                counts[z] = c
    maximum = max(counts)
    witness = counts.index(maximum)
    seen = set()
    x = witness
    while x not in seen:
        seen.add(x)
        x = T(x)
    assert x == 1 or x == 2
    assert sum(z<=M for z in seen) == maximum <= best[0]
    return dict(M=M, image_sizes=records, rank_bound=best[0], at_k=best[1],
                rank=best[2], exact_maximum=maximum, witness=witness,
                distinct_on_witness=len(seen), never_visited_at_least=M-maximum)


def audit():
    assert T(5)==T(16)==8 and [T(i) for i in (8,4,2,1)]==[4,2,1,2]
    assert 423%9==27%9
    targets = [5,16,32,41,54]
    examples = [check(27, targets, 1),check(27, targets, 100),check(423,targets,100)]
    assert [v['result'] for v in examples[0]['targets']]==[
        'unresolved','unresolved','unresolved','visited','excluded']
    assert examples[1]['targets'][0]['time']==66
    assert examples[2]['targets'][1]['result']=='visited'
    # Cross-check certificates issued from short prefixes against full
    # orbits in a small box. A complete prefix must decide every query.
    tests = 0
    for n in range(1,301):
        true = {}
        v = n
        while v not in true:
            assert len(true)<1000
            true[v] = len(true)
            v = T(v)
        for k in (0,1,5,len(true)):
            for cert in check(n, range(1,101), k)['targets']:
                y = cert['target']
                if cert['result'] in ('visited','forced'):
                    assert true[y]==cert['time']
                elif cert['result']=='excluded':
                    assert y not in true
                else:
                    assert k<len(true) and true.get(y,k+1)>k
                tests += 1
    return dict(examples=examples, cases=tests, finite_box=box(10**6))


if __name__=='__main__':
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('seed',type=int,nargs='?')
    cli.add_argument('targets',type=int,nargs='*')
    cli.add_argument('--steps',type=int,default=1000)
    args = cli.parse_args()
    print(json.dumps(audit() if args.seed is None else check(args.seed,args.targets,args.steps),
                     indent=2))
