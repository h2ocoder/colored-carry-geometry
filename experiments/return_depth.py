"""Exact visit deadlines. Run without arguments for the recorded audit."""
from array import array
from collections import Counter, deque
from hashlib import sha256
import json
import sys

from residue_operator import T

if not __debug__:
    raise RuntimeError("This experiment requires Python assertions.")

BOX = 10**6
LEVELS = (1, 5, 10, 20, 30, 60, 100, 128, 150, 200, 220, 221, 222)
MODS = (9, 81, 729, 6561, 59049)


def return_graph(H):
    graph = array('I', [0])
    max_delay, peak, outings = 0, 0, 0
    for n in range(1, H+1):
        x = T(n)
        delay = 1
        while x > H:
            assert delay < 1000, 'unverified excursion'
            peak = max(peak, x)
            x = T(x)
            delay += 1
        outings += delay > 1
        max_delay = max(max_delay, delay)
        graph.append(x)
    return graph, dict(outings=outings, longest_first_return=max_delay, peak=peak)


def depths(graph):
    """Maximal number of prior visits, sentinel H for a cycle. Zero edges stop."""
    H = len(graph)-1
    indegree = array('I', [0])*(H+1)
    depth = array('I', [0])*(H+1)
    for y in graph:
        if y:
            indegree[y] += 1
    todo = deque(x for x in range(1,H+1) if indegree[x] == 0)
    while todo:
        x = todo.popleft()
        y = graph[x]
        if y:
            depth[y] = max(depth[y], depth[x]+1)
            indegree[y] -= 1
            if not indegree[y]:
                todo.append(y)
    for x in range(1,H+1):
        if indegree[x]:
            depth[x] = H
    return depth


def profile(H):
    graph, diagnostics = return_graph(H)
    depth = depths(graph)
    clipped = depths(array('I', (T(x) if T(x) <= H else 0 for x in range(H+1))))
    assert [x for x,d in enumerate(depth) if d == H] == [1,2]
    assert all(c<=d for c,d in zip(clipped,depth))
    assert H < 2**32
    encoded = array('I', depth[1:])
    # Portable digest of ordered 32-bit little-endian depths (cycles encoded H).
    if sys.byteorder != 'little':
        encoded.byteswap()
    assert encoded.itemsize == 4
    stats = Counter(depth[1:])
    ranks = {}
    active = list(range(1,H+1))
    for k in LEVELS:
        active = [x for x in active if depth[x] >= k]
        assert len(active) == sum(v for d,v in stats.items() if d>=k)
        assert all(x%3 or x*2**k<=H for x in active)
        ranks[k] = dict(targets=len(active), multiples_of_3=sum(y%3==0 for y in active), clipped=sum(clipped[y]>=k for y in active),
                        residues={m:len({y%m for y in active}) for m in MODS})
    # A concrete refinement ladder at one target. Compare to a deliberately
    # incomplete seed prefix, including its initial visit.
    seed = 869889
    sample = []
    x = seed
    for i in range(100):
        sample.append(x)
        x = T(x)
    assert len(set(sample)) == 100 and x not in sample
    prior = [x for x in sample if x <= H]
    examples = {}
    for r in (565,10001,123457):
        levels = []
        for m in (3,9,27,81,243,729,2187,6561,19683,59049,177147,531441,1594323):
            a = r%m or m
            d = max(depth[a::m])
            hits = sum(x%m == r%m for x in prior)
            levels.append([m, len(depth[a::m]), d if d<H else None,hits])
        examples[r] = levels
    # A certificate for seed 27 after just 49 recorded values.
    group = depth[565::729]
    assert len(group)==1371 and max(group)==48
    x = 27
    for _ in range(49):
        assert 1<=x<=H and x%729 != 565
        x = T(x)
    # A different incoming history can be continued by exactly the same tail.
    assert all(depth[graph[v]] >= min(H,depth[v]+1) for v in range(1,H+1))
    w, count = 854034, 0
    for _ in range(157):
        count += w <= H
        w = T(w)
    assert (w,count) == (T(27),127) == (41,depth[41])
    assert depth[27]==15 and ranks[128]['targets']==433
    assert all(z%27 != 25 for z in (27,w))
    family = depth[25::27]
    assert (len(family),max(family)) == (37037,123)
    # Disproves using the clipped image to exclude arbitrary late hits.
    y, earlier = 869889, 0
    for _ in range(103):
        earlier += y<=H
        y = T(y)
    assert (y,earlier,depth[y],clipped[y]) == (32735,100,100,95)
    assert ranks[100]['targets']==1414 and ranks[100]['clipped']==679
    return dict(box=H, **diagnostics,
                certificate=dict(seed=27, last_step_checked=48, modulus=729,
                                 residue=565, excluded=len(group), max_prior_visits=max(group)),
                shared_tail=dict(seed=27, last_step_checked=1, common_state=w,
                                 witness=854034, witness_time=157, witness_prior_visits=count,
                                 possible_later_targets=ranks[count+1]['targets'],
                                 modulus=27, residue=25, excluded=len(family), max_prior_visits=max(family)),
                excursion_example=dict(seed=869889, time=103, value=y, earlier_visits=earlier,
                                       depth=depth[y], clipped_depth=clipped[y]), depth_sha256=sha256(encoded.tobytes()).hexdigest(),
                max_transient_depth=max(d for d in stats if d < H),
                profiles=ranks, seed=seed, steps=len(sample)-1, visits=len(prior),
                ladders=examples)


if __name__ == '__main__':
    print(json.dumps(profile(BOX),indent=2))
