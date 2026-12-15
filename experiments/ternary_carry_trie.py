"""Exact finite checks of the same-clock ternary carry tree.
Run with Python 3; no floating-point arithmetic, no seed-height cutoff.
This verifies finite identities, not the all-scale proof.
"""
from collections import defaultdict
from math import gcd
import json
import sys


def words(s, r):
    if r == 1:
        if s >= 2:
            yield (s,)
        return
    for a in range(2, s - 2*(r-1) + 1):
        for w in words(s-a, r-1):
            yield (a,) + w


def carry(w):
    c, D = 0, 1
    for a in w:
        c = 3**a*c + D*(3**(a-1)-2**(a-1))
        D *= 2**(a+1)
    return c


def v3(n):
    assert n != 0
    t = 0
    while n % 3 == 0:
        n //= 3
        t += 1
    return t


def suffix_prediction(w, v):
    tail = 0
    for a, b in zip(reversed(w), reversed(v)):
        if a != b:
            return tail + min(a,b) - 1
        tail += a
    raise ValueError('equal words')


def run(cutoff=20, pair_cutoff=17):
    groups = total = vertices = pairs = progression_pairs = 0
    max_children = max_group = 0
    for S in range(2, cutoff+1):
        for r in range(1, S//2+1):
            entries = [(carry(w), w) for w in words(S,r)]
            N, D = 3**S, 2**(S+r)
            assert entries
            groups += 1
            total += len(entries)
            max_group = max(max_group,len(entries))
            assert len(set(c for c,w in entries)) == len(entries)
            for c,w in entries:
                assert c % 3 == (-D)%3 and gcd(c,6)==1
                pref=0; terms=[]
                for i,a in enumerate(w[:-1],1):
                    pref+=a
                    terms.append(2**(pref+i-2)*3**(S-pref-1))
                assert c == N//3-D//4+sum(terms)
            # A ternary digit trie: map each occupied parent to its child digits.
            # At depth S, carries are distinct because 0<c<N.
            p=1
            for t in range(S):
                masks=defaultdict(int)
                for c,_ in entries:
                    masks[c%p] |= 1 << ((c//p)%3)
                for mask in masks.values():
                    children=mask.bit_count()
                    assert children <= 2
                    max_children=max(max_children,children)
                vertices += len(masks)
                p*=3
            if S <= pair_cutoff:
                for i,(c,w) in enumerate(entries):
                    for cp,v in entries[i+1:]:
                        assert v3(c-cp)==suffix_prediction(w,v)
                        pairs += 1
            # Independent AP/GP search: use each increasing pair as the
            # first two elements, and look up a possible larger third.
            vals=sorted(c for c,w in entries); lookup=set(vals)
            for i,c in enumerate(vals):
                for cp in vals[i+1:]:
                    progression_pairs += 1
                    assert 2*cp-c not in lookup
                    q,rem=divmod(cp*cp,c)
                    assert rem or q not in lookup
    return dict(odd_count_cutoff=cutoff,pair_valuation_cutoff=pair_cutoff,
                clock_groups=groups,carry_words=total,max_group=max_group,
                occupied_trie_vertices=vertices,max_children=max_children,
                pair_valuation_checks=pairs,ap_gp_pair_checks=progression_pairs,
                ap_witnesses=0,gp_witnesses=0)


if __name__=='__main__':
    print(json.dumps(run(int(sys.argv[1]) if len(sys.argv)>1 else 20,
                         int(sys.argv[2]) if len(sys.argv)>2 else 17),indent=2))
