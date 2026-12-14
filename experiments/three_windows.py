"""Audit three linked parity prefixes without choosing representatives.

The small boxes deliberately have much wider slack than the asymptotic
proof. The two- and three-observation trees use exactly the same starts.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
import json

from paired_windows import word
from three_window_lattice import reduce_basis, check_basis

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def constants():
    # p in (.630,.631), alpha > .949, lambda in (.75,.8),
    # lambda*p > .45, log2(3)<1.6, gamma < 2^(-.05), ln 2 < .7.
    assert 3**63 < 2**100 and 3**631 > 2**1000
    assert 1000**1000 > 2**949*631**631*369**369
    assert 63**4 > 2**3*37**4 and 631**5 < 2**4*369**5
    assert 3**5 < 2**8 and 2*(4*63*37)**10 < 10000**10
    assert 1+F(7,10)+F(49,200)+F(343,6000) > 2
    # Fractions of J, before O(log J) and fixed-Q terms.
    unit = F(1,10**6)
    d, eta, tau = 4*unit, F(6,5)*unit, 1000*unit
    c = [0,4*unit,20*unit,80*unit]
    E, a, B = 100*unit, F(32,100), F(667,2000)
    high = [F('.45')*(y-x)-x for x,y in zip(c,c[1:])]
    light = 2*(tau-d)**2/a-F('.8')*d
    assert min(high+[light]) > eta
    assert E > c[-1]+d and 3*B > 1+c[1]+2*E
    assert 1-a-F('1.6')*tau+B > 1+c[1]+E
    assert F('.949')*a-F('.8')*tau-eta > F('.302')
    mismatch = 3*(B/2 - F('.7')*(B-F('.302')))
    assert mismatch > F('.43') > F('.42')
    assert F('.8')*sum(v+d for v in c[1:]) < E
    pair_saving = (F('.05')*F('.42')-F('.051')*a-F('2.4')*tau
                   -c[1]-2*E-(3*B-1)-E)
    assert pair_saving > 2*eta
    assert F('.6')*F('.8') < F('.5') and F('.6')*F('.949') > F('.5')
    assert F('.949')*d-F('.051')/2**16 > eta > unit
    return dict(high_savings=list(map(str,high)),light_saving=str(light),
                mean_distance_floor=str(mismatch),twice_saving_margin=str(pair_saving),
                raw_saving=str(eta),return_saving=str(unit),cutoff_in_J=20)


def v2(d):
    assert d
    return (d & -d).bit_length()-1


def alternatives(rows, J, tag):
    # At each exact first difference, does the sibling contain a start
    # with a DIFFERENT state at 2J? No tie-breaking between merged paths.
    available = {y:0 for y,*_ in rows}
    for j in range(J):
        first, mask = {}, (1<<(j+1))-1
        for row in rows:
            y,_,t,*_ = row
            key = tag(row), y & mask
            if first.setdefault(key,t) != t:
                first[key] = -1   # more than one endpoint
        for row in rows:
            y,_,t,*_ = row
            sib = tag(row), (y & mask) ^ (1<<j)
            if first.get(sib,t) != t:
                available[y] |= 1<<j
    return available


def record(row):
    y,z,t,n,m = row
    return dict(states=[y,z,t],counts=[n,m])


def audit(J):
    H = 1<<J
    B = (667*J+1999)//2000
    mask = (1<<B)-1
    rows = []
    for y in range(H//4,H+1):
        z,w = word(y,J)
        if not H//4 <= z <= H:
            continue
        t,u = word(z,J)
        if H//4 <= t <= H:
            rows.append((y,z,t,w.bit_count(),u.bit_count()))
    def tag0(r):
        return r[3:]
    def tag1(r):
        return r[3:]+(r[1]&mask,)
    def tag2(r):
        return tag1(r)+(r[2]&mask,)
    trees = [alternatives(rows,J,g) for g in (tag0,tag1,tag2)]
    for y in trees[0]:
        assert trees[0][y] | trees[1][y] == trees[0][y]
        assert trees[1][y] | trees[2][y] == trees[1][y]
    collisions = defaultdict(list)
    for r in rows:
        collisions[tag2(r)+(r[0]&mask,)].append(r)
    failures = []
    for group in collisions.values():
        for r,s in combinations(group,2):
            if r[2]==s[2]:
                continue
            joint = [v2(s[i]-r[i]) for i in range(3)]
            assert min(joint)>=B
            # Inspect the parity words as well as their residue labels.
            for i in range(3):
                assert word(r[i],B)[1] == word(s[i],B)[1]
            failures.append((r,s,joint))
    assert {x[0] for r,s,_ in failures for x in (r,s)} == {
        y for y,u in trees[2].items() if u>>B}
    if J<=14:
        for tag,tree in zip((tag0,tag1,tag2),trees):
            for r in rows:
                expected = {v2(r[0]-s[0]) for s in rows if
                            tag(r)==tag(s) and r[2]!=s[2]}
                assert tree[r[0]] == sum(1<<j for j in expected)
    summary = dict(J=J,B=B,eligible=len(rows),distinct_ends=len({r[2] for r in rows}),
                   open_levels=[sum(t.bit_count() for t in tree.values()) for tree in trees],
                   maximum_open=[max(t.bit_count() for t in tree.values()) for tree in trees],
                   starts_improved=sum(trees[1][y]!=trees[2][y] for y in trees[0]),
                   collisions=len(failures))
    if failures:
        r,s,levels = failures[0]
        summary['example'] = [record(r),record(s),levels]
    # Separate test without future tags or counts. Require one or two
    # earlier visits exactly J apart at height <= H. No caps between them.
    def image(starts):
        return {z for x in starts if (z := word(x,J)[0])<=H}
    past = image(range(1,H+1))
    deeper = image(past)
    assert deeper <= past
    histories = []
    history_stats = []
    for family in (rows,[r for r in rows if r[0] in past],
                   [r for r in rows if r[0] in deeper]):
        open_bits = alternatives(family,J,lambda r: ())
        histories.append(open_bits)
        history_stats.append([len(family),sum(k.bit_count() for k in open_bits.values()),
                              max((k.bit_count() for k in open_bits.values()),default=0)])
    summary['past_size_sum_max'] = history_stats
    for old,new in zip(histories,histories[1:]):
        for y,u in new.items():
            assert old[y] | u == old[y]
    summary['past_improved'] = sum(histories[1][y]!=u for y,u in histories[2].items())
    # A real trajectory, compared with all eligible alternatives in the box.
    y = 77031
    trace = []
    seen = set()
    while y not in seen:
        seen.add(y)
        if y in trees[0]:
            time = len(seen)-1
            recorded = [word(77031,time+i*J)[0] if time+i*J>=0 else None
                        for i in range(-2,3)]
            assert recorded[2] == y
            if all(v is not None and v<=H for v in recorded):
                assert y in deeper
            trace.append(dict(time=time,states=recorded,tags=[tree[y].bit_count() for tree in trees],
                              past=[t[y].bit_count() if y in t else None for t in histories]))
        y = word(y,1)[0]
    summary['trace_77031'] = trace
    return summary


def certificate():
    J = 64
    H = 2**J
    x = 8780560539440286595
    y,w = word(x,J)
    z,u = word(y,J)
    n,m = w.bit_count(),u.bit_count()
    assert (y,z,n,m) == (5786989679856511943,11442065482382244443,40,41)
    low = min(word(x,t)[0] for t in range(2*J))
    assert low >= H//64 and max(x,y,z) <= H
    assert 0 <= H*y-3**n*x <= 1408*H and 0 <= H*z-3**m*y <= 1408*H
    basis = reduce_basis([(1408,3**n,0),(0,-H,3**m),(0,0,-H)])
    B = check_basis(J,n,m,basis)
    tags = [v % (1<<B) for v in (x,y,z)]
    assert B == 30 and tags == [170298243,984804295,1042741851]
    return dict(states=[x,y,z],counts=[n,m],min_input=low,B=B,residues=tags)


if __name__ == '__main__':
    print(json.dumps(dict(constants=constants(),certificate=certificate(),boxes=[audit(j) for j in
                     (10,12,13,14,16,18,19,20)]),indent=2))
