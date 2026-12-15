"""Exact finite graph proof. Python 3 standard library only."""
from collections import Counter
from fractions import Fraction
from math import prod
import json


PRIMES = (5, 7, 11, 13, 17, 19, 23, 31)


def product_graph(base, p):
    """Two columns of partial permutations. Label e is in column e-1."""
    n = len(base[0]) * (p-1)
    forward, reverse = [], []
    for e, col in enumerate(base, start=1):
        nxt, prev = [-1]*n, [-1]*n
        residues = [((3*r+1)*pow(2, -e, p)) % p for r in range(1, p)]
        for u, v in enumerate(col):
            if v == -1:
                continue
            for j, t in enumerate(residues):
                if t:
                    a = u*(p-1)+j
                    b = v*(p-1)+t-1
                    assert prev[b] == -1
                    nxt[a], prev[b] = b, a
        forward.append(nxt)
        reverse.append(prev)
    return forward, reverse


def components(f, rev):
    """Kosaraju, iterative. Also checks an acyclic ordering of all edges."""
    n = len(f[0])
    seen = bytearray(n)
    finish = []
    for start in range(n):
        if seen[start]:
            continue
        stack = [start]
        while stack:
            i = stack.pop()
            if i < 0:
                finish.append(~i)
            elif not seen[i]:
                seen[i] = 1
                stack.append(~i)
                for col in f:
                    if col[i] != -1 and not seen[col[i]]:
                        stack.append(col[i])
    assert len(finish) == n
    label = [-1]*n
    groups = []
    count = 0
    for i in reversed(finish):
        if label[i] != -1:
            continue
        label[i] = count
        ids = [i]
        for j in ids:
            for col in rev:
                a = col[j]
                if a != -1 and label[a] == -1:
                    ids.append(a)
                    label[a] = count
        if len(ids)>1 or f[0][i]==i or f[1][i]==i:
            groups.append((count,ids))
        count += 1
    for col in f:
        assert all(j == -1 or 0 <= label[i] <= label[j] for i,j in enumerate(col))
    return groups, label, count


def restrict(f, ids):
    local = {v:i for i,v in enumerate(ids)}
    return tuple([local.get(col[v],-1) for v in ids] for col in f)


def simple_word(graph):
    n = len(graph[0])
    at, seen, word = 0, set(), ''
    while at not in seen:
        seen.add(at)
        (label,) = [i for i in range(2) if graph[i][at] >= 0]
        word += str(label+1)
        at = graph[label][at]
    assert at == 0 and len(seen) == n
    period = (word+word).find(word,1)
    w = word[:period]
    assert w*(n//period) == word
    return min(w[j:]+w[:j] for j in range(len(w)))


def fixed(word):
    E, C = 0, 0
    for e in word:
        C = 3*C + 2**E
        E += int(e)
    return Fraction(C, 2**E-3**len(word))


def repeated_limit(w, p):
    """Max length of a string read cyclically from w while avoiding p."""
    best = -1
    for j in range(len(w)):
        for r in range(1,p):
            k = 0
            while r:
                e = int(w[(j+k) % len(w)])
                r = (3*r+1)*pow(2,-e,p) % p
                k += 1
                assert k <= p*len(w)  # otherwise a loop is possible
            best = max(best,k-1)
    return best


def main(primes=PRIMES):
    stages = [dict(p=p, vertices_checked=0, simple=0, branching=0,
                   retained_vertices=0) for p in primes]
    words = Counter()
    bounds = {}
    # For each path bound (transient edges, constant stretches, total edges
    # outside constant stretches, runs). Maxima are independent by column.
    def visit(base, depth):
        assert depth < len(primes)
        p = primes[depth]
        f, rev = product_graph(base,p)
        stat = stages[depth]
        stat['vertices_checked'] += len(f[0])
        groups, label, count = components(f,rev)
        succ = [set() for _ in range(count)]
        for col in f:
            for i,j in enumerate(col):
                if j != -1 and label[i] != label[j]:
                    assert label[i] < label[j]
                    succ[label[i]].add(label[j])
        weights = {}
        for k,ids in groups:
            graph = restrict(f,ids)
            ne = sum(j != -1 for col in graph for j in col)
            assert ne >= len(ids)
            if ne == len(ids):
                w = simple_word(graph)
                words[w] += 1
                stat['simple'] += 1
                if w in ('1','2'):
                    weights[k] = (0,1,0,1)
                else:
                    q = {'111122112222':31, '11112222222222':19}[w]
                    assert q in primes
                    length = repeated_limit(w,q)
                    bounds[w] = dict(p=q,limit=length)
                    weights[k] = (0,0,length,length)
            else:
                stat['branching'] += 1
                stat['retained_vertices'] += len(ids)
                weights[k] = visit(graph,depth+1)
        result = []
        for a,step in enumerate([1,0,1,1]):
            cost = [0]*count
            for k in reversed(range(count)):
                tail = max((step+cost[j] for j in succ[k]),default=0)
                cost[k] = tail + weights.get(k,(0,0,0,0))[a]
            result.append(max(cost))
        return tuple(result)

    counts = visit(([0],[0]),0)
    solutions = {}
    for w in sorted(words):
        z = fixed(w)
        for i in range(len(w)):
            t = fixed(w[i:]+w[:i])
            assert t.denominator == z.denominator and (t>0)==(z>0)
        solutions[w] = dict(simple_components=words[w], fixed_point=str(z))
    assert not stages[-1]['branching']
    return dict(modulus=prod(primes), stages=stages, words=solutions, limits=bounds,
                bounds=dict(zip(('transient','constant_pieces','other_steps','runs'),counts)))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    print(json.dumps(main(),indent=2))
