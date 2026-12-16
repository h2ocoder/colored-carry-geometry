"""Exact peak-core clock classification checks (shifted x+1)."""
import json
from collections import defaultdict
from math import gcd


def v2(n):
    assert n > 0
    return (n & -n).bit_length() - 1


def core(n):
    n >>= v2(n)
    while n % 3 == 0:
        n //= 3
    return n


def T(x):
    return (3*x+1)//2 if x & 1 else x//2


def arc(x):
    assert x > 0 and not x & 1
    h = v2(x)
    v = x >> h
    d = v2(v+1)
    y = 3**d * ((v+1) >> d) - 1
    X, Y = x+1, y+1
    assert 2**(h+d)*Y == 3**d*(X+2**h-1)
    assert 0 < 2**h-1 < X
    return y, h, d, (core(X), core(Y), h+d)


def classify(x, xp, a, ap):
    y,h,d,sig = a
    yp,hp,dp,sigp = ap
    assert sig == sigp and x != xp
    if h > hp:
        return classify(xp,x,ap,a)
    assert h < hp
    assert (2**h-1) % gcd(sig[0],sig[1]) == 0
    assert (hp,h) in ((2,1),(6,3))
    assert (xp+1)*(2**h-1) == (x+1)*(2**hp-1)
    if h == 1:
        assert xp+1 == 3*(x+1) and yp == y
        return 'merge'
    assert xp+1 == 9*(x+1) and 3*(yp+1) == y+1
    assert dp == d-3
    return 'reverse'


def replay(x, a):
    y,h,d,_ = a
    z=x
    for i in range(h+d):
        assert (z & 1) == (i >= h)
        z=T(z)
    assert z == y and not z & 1
    return h+d


def multi_trace(x, r):
    start=x; t=0; clocks=[]
    for _ in range(r):
        y,h,d,_=arc(x)
        clocks.append((t,h,d))
        t+=h+d;x=y
    L=t;s=sum(d for _,_,d in clocks);rem=s
    # Normalize by the magnitude of the first negative run-start term (3^s).
    # Use signed integer terms before dividing, retaining a distinct v2 per term.
    terms=[3**s*(start+1)]
    for j,(t,h,d) in enumerate(clocks):
        if j:terms.append(-3**rem*2**t)
        terms.append(3**rem*2**(t+h))
        rem-=d
    terms.append(-2**L*(x+1))
    assert rem==0 and sum(terms)==3**s and len(terms)==2*r+1
    vals=[v2(abs(a)) for a in terms]
    assert len(set(vals))==len(vals)
    return terms


def main():
    # Finite independent check of pure-three-power Mersenne quotient pairs.
    mersennes=[2**h-1 for h in range(1,257)]
    ratios=[]; quotient_checks=0
    for h in range(1,257):
        for hp in range(h+1,257):
            a,b=mersennes[h-1],mersennes[hp-1]
            quotient_checks+=1
            if b%a==0 and core(b//a)==1:
                ratios.append((h,hp))
    assert ratios==[(1,2),(3,6)]
    # Enumerate all potential positive even peaks up to 500000 (odd predecessor exists).
    groups=defaultdict(list); reverse_groups=0; merge_groups=0; peak_count=0
    for x in range(2,500001,6):
        a=arc(x); groups[a[-1]].append((x,a)); peak_count+=1
    pair_checks=0; examples={}
    for sig,g in groups.items():
        assert len(g)<=2
        if len(g)==2:
            (x,a),(xp,ap)=g
            k=classify(x,xp,a,ap);pair_checks+=1
            if k=='merge':merge_groups+=1
            else:reverse_groups+=1
            examples.setdefault(k,[x,a[0],xp,ap[0],list(sig)])
            if k=='reverse':
                # A second aligned, matched-core arc with nonmerged endpoints is impossible.
                b,bp=arc(a[0]),arc(ap[0])
                if b[-1]==bp[-1]:
                    assert classify(a[0],ap[0],b,bp)=='merge'
    # Construct the exceptional cases for all d in range, with odd u chosen to make
    # both initial peaks have an odd predecessor. Replay every step independently.
    witnesses=0;steps=0;continuation_matches=0;largest_core=0
    for h,hp,k in ((1,2,3),(3,6,9)):
        for d in range(hp-h+1,129):
            for u in range(1,64,2):
                X=2**(h+d)*u-(2**h-1)
                x,xp=X-1,k*X-1
                if x%3!=2:continue
                a,ap=arc(x),arc(xp)
                assert a[1:3]==(h,d) and ap[1:3]==(hp,d-(hp-h))
                assert classify(x,xp,a,ap)==('merge' if h==1 else 'reverse')
                steps+=replay(x,a)+replay(xp,ap);witnesses+=1
                largest_core=max(largest_core,core(X))
                if h==3:
                    b,bp=arc(a[0]),arc(ap[0])
                    if b[-1]==bp[-1]:
                        assert classify(a[0],ap[0],b,bp)=='merge';continuation_matches+=1
    # Real single-orbit trajectories, not independent peak witnesses. Only the
    # initial prefix before first visit to 1 is used; retain actual peak times.
    seeds=20000; visits=0; repeat_count=0; same_core_returns=0
    examples_actual=[];max_steps=0; triple_signature_checks=0;packing_checks=0
    for seed in range(2,seeds+1):
        x=seed;seen=set();peaks=[];t=0
        while x!=1:
            assert x not in seen and t<10000
            seen.add(x);y=T(x);t+=1
            if x&1 and not y&1 and y!=2:peaks.append((t,y))
            x=y
        max_steps=max(max_steps,t)
        if len(peaks)>1:
            K=len(peaks)-1; Q=len({core(x+1) for _,x in peaks}); n=peaks[-1][0]-peaks[0][0]
            assert 4*Q*Q*n >= K*K+6*Q*Q*K; packing_checks+=1
        seen_sig={};seen_pair={};seen_core=set();prev=None
        for j,(t,x) in enumerate(peaks):
            q=core(x+1);visits+=1
            if q in seen_core:same_core_returns+=1
            seen_core.add(q)
            if j+1==len(peaks):break
            a=arc(x);tn,yn=peaks[j+1];assert a[0]==yn and a[-1][2]==tn-t
            sig=a[-1]
            if sig in seen_sig:
                xp,ap=seen_sig[sig]
                assert classify(xp,x,ap,a)=='reverse';repeat_count+=1
                if len(examples_actual)<5:examples_actual.append([seed,xp,ap[0],x,a[0],list(sig)])
            seen_sig[sig]=(x,a)
            if prev is not None:
                pair=(prev,sig);assert pair not in seen_pair;seen_pair[pair]=j;triple_signature_checks+=1
            prev=sig
    trace_checks=0;subsum_checks=0;trace_terms=0
    for x in range(2,60002,6):
        for r in range(1,5):
            terms=multi_trace(x,r);trace_checks+=1;trace_terms+=len(terms)
            # All nonempty subsets for a prefix of the exact scan. The all-length
            # proof is the distinct dyadic valuations, not this finite check.
            if x<6002:
                sums=[0]
                for term in terms:sums += [a+term for a in sums]
                assert all(sums[1:]);subsum_checks+=len(sums)-1
    print(json.dumps(dict(multi_run_trace_checks=trace_checks,trace_terms=trace_terms,
      nonempty_subsum_checks=subsum_checks,mersenne_quotient_checks=quotient_checks,ratios=ratios,peak_count=peak_count,
      distinct_signatures=len(groups),collision_pair_checks=pair_checks,merging_groups=merge_groups,
      reversing_groups=reverse_groups,collision_examples=examples,constructed_witnesses=witnesses,
      replayed_steps=steps,matching_continuations_that_merge=continuation_matches,
      largest_constructed_core_bits=largest_core.bit_length(),seeds=seeds-1,peak_visits=visits,
      same_core_return_visits=same_core_returns,actual_signature_repeats=repeat_count,
      actual_repeat_examples=examples_actual,consecutive_signature_checks=triple_signature_checks,
      max_steps=max_steps,packing_checks=packing_checks),indent=2))
    print('all assertions passed')

if __name__=='__main__':main()
