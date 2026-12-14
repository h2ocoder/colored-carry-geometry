#!/usr/bin/env node
// Exact finite prefix height obstruction and tests (Node.js, no dependencies).
function experiment(){
  "use strict";
  const assert=(a,m)=>{if(!a)throw Error(m)}, B=BigInt;
  const abs=a=>a<0n?-a:a;
  const gcd=(a,b)=>{a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a};
  const mod=(a,m)=>(a%m+m)%m;
  function inv(a,m){let x=m,y=mod(a,m),s=0n,t=1n;while(y){let q=x/y;[x,y]=[y,x-q*y];[s,t]=[t,s-q*t]}assert(x===1n,"inverse");return mod(s,m)}
  const step=(a,q=1n)=>a%2n===0n?a/2n:(3n*a+q)/2n;
  function height(a,q){let z=abs(a),h=0;while(z>q){q*=2n;h++}return h}
  const groups=new Map();
  function subgroup(d){if(groups.has(d))return groups.get(d);const H=new Set([1n%d]),todo=[1n%d];for(let i=0;i<todo.length;i++)for(const m of [2n,3n]){let z=todo[i]*m%d;if(!H.has(z)){H.add(z);todo.push(z)}}groups.set(d,H);return H}
  function core(a,q){let d=q;while(d%3n===0n)d/=3n;assert(gcd(a,d)===1n,"reduced core");const g=subgroup(d).size;return {d,C:q/d*B(g),g}}
  let local=0;
  for(let q=1n;q<=31n;q+=2n)for(let a=-400n;a<=400n;a++){
    const h=height(a,q),h1=height(step(a,q),q);
    if(a%2n===0n)assert(h1===Math.max(0,h-1),"even potential");
    else assert(h1<=h+1,"odd potential");
    local++;
  }
  let rank=0;
  for(let i=1n;i<=10000n;i++){
    const u=2n*i-1n;
    assert(i*(3n*u+1n)**2n<=(i+1n)*(3n*u)**2n,"rank factor");
    rank++;
  }
  assert(3n**17n<2n**27n,"power ratio");
  let cosetBoxes=0;
  for(let q=1n;q<=201n;q+=2n)for(let c=0n;c<q;c++)if(gcd(c,q)===1n){
    const {d,C}=core(c,q),H=subgroup(d),coset=new Set([...H].map(z=>z*c%d));let count=0n;
    for(let a=-q+1n;a<=q-1n;a+=2n)if(coset.has(mod(a,d)))count++;
    assert(count===C,"coset box cardinality");cosetBoxes++;
  }
  function prefix(x,N){
    let states=[x],seen=new Set([x]),i=1;
    while(i<N){x=step(x);if(seen.has(x))break;states.push(x);seen.add(x);i++}
    let lo=states.reduce((a,b)=>a<b?a:b),hi=states.reduce((a,b)=>a>b?a:b);
    const width=hi-lo,bN=Math.max(1,width.toString(2).length),L=states.length-1+bN;
    const full=[...states];while(full.length<=L)full.push(step(full.at(-1)));
    const w=full.slice(0,L).map(z=>z%2n===0n?1:0);
    let carry=0n,t=0;for(let j=0;j<L;j++)if(w[j]){carry=3n*carry+(1n<<B(j));t++}
    let M=1n<<B(L),res=mod(-carry*inv(3n**B(t),M),M);
    return {states,full,w,L,M,res,bN};
  }
  let candidates=0,rankProducts=0,clockChecks=0,strictCosetSavings=0,positive=0,negative=0,exactGapExclusions=0,maxN=0,maxL=0,maxWidthBits=0,seenActual=0,best=null;
  let byN={short:0,medium:0,long:0};
  const sampleSeeds=Array.from({length:800},(_,i)=>B(i+1));
  for(const x0 of [27n,6171n,837799n,670617279n,(1n<<40n)-1n,(1n<<100n)-1n,(1n<<300n)-1n])sampleSeeds.push(x0);
  for(const x of sampleSeeds){
    const p=prefix(x,320),N=p.states.length,L=p.L;
    maxN=Math.max(maxN,N);maxL=Math.max(maxL,L);maxWidthBits=Math.max(maxWidthBits,p.bN);
    if(N<=10)byN.short++;else if(N<=100)byN.medium++;else byN.long++;
    const s=p.states.filter(z=>z%2n!==0n).length;
    const lhs=1n<<B(2*N);
    assert(lhs<=x*x*(3n**B(2*s))*B(s+1),"distinct original odd factors");
    rankProducts++;
    const b=height(x,1n),c=height(B(N+1),1n);
    for(let q0=1n;q0<=31n;q0+=2n){
      const S0=Math.min(N,Math.floor((N+Number(q0))/2));
      const excluded=lhs>x*x*3n**B(2*S0)*B(S0+1);
      const aResidue=mod(q0*p.res,p.M),nearest=aResidue>p.M/2n?aResidue-p.M:aResidue;
      if(excluded){assert(abs(nearest)>q0,"uniform bounded-height exclusion");exactGapExclusions++}
      for(const aRaw of [nearest,nearest+p.M,nearest-p.M]){
        const f=gcd(aRaw,q0),q=q0/f,a0=aRaw/f;
        const {d,C}=core(a0,q);if(C<q)strictCosetSavings++;
        const h=height(a0,q);
        let a=a0,first=new Set(),evenSmall=0,clockExp=0,e=q;while(e%3n===0n){e/=3n;clockExp++}
        let origEven=0;
        const coset=new Set([...subgroup(d)].map(z=>z*mod(a0,d)%d));
        for(let i=0;i<L;i++){
          assert(Number(mod(a,2n))===p.w[i],"reconstructed prefix");
          if(i<N){
            assert(!first.has(a),"distinctness transferred");first.add(a);
            if(a%2n===0n&&abs(a)<=q)evenSmall++;
          }
          assert(coset.has(mod(a,d)),"coset preserved");
          const a1=step(a,q);
          if(p.w[i])origEven++;
          const newDen=q/gcd(a1,q);
          assert(newDen===e*3n**B(Math.max(0,clockExp-origEven)),"clock during finite prefix");
          clockChecks++;
          a=a1;
        }
        assert(B(evenSmall)<=C,"small even count");
        assert(2n*B(s)<=B(N+h)+C,"height accounting");
        const S=Math.min(N,Math.floor((N+h+Number(C))/2));
        assert(lhs<=x*x*3n**B(2*S)*B(S+1),"joint finite exclusion");
        assert(7n*B(N)<=34n*B(b)+17n*B(c)+27n*(C+B(h)),"explicit height tradeoff");
        candidates++;if(a0>0n)positive++;if(a0<0n)negative++;
        let y=a0;
        for(let i=0;i<L;i++){
          if((p.full[i]===1n&&y===2n*q)||(p.full[i]===2n&&y===q)){seenActual++;break}
          y=step(y,q);
        }
      }
      if(excluded&&q0===1n && (!best || N>best.N)){
        const S=Math.min(N,Math.floor((N+1)/2));
        best={x:x.toString(),N,L,bN:p.bN,smallest_abs_integral_candidate:abs(nearest).toString(),S,comparison:true};
      }
    }
  }
  const shortPadding=[];
  for(const h of [2,8,32,128]){
    let x=(1n<<B(h))-1n,a=0n,seen=new Set();
    for(let i=0;i<h;i++){assert(x%2n===1n&&a===0n&&!seen.has(x),"padding counterexample");seen.add(x);x=step(x)}
    assert(x%2n===0n,"first odd-block exit");
    shortPadding.push({h,distinct_original_states:seen.size,companion_state:"0",next_original:x.toString()});
  }
  let x=1n,y=2n;
  for(let i=0;i<100;i++){assert(x%2n!==y%2n,"trivial companion");x=step(x);y=step(y)}
  function uniform(x,N,Q,H){const S=Math.min(N,Math.floor((N+Q+H)/2));return (1n<<B(2*N))>x*x*3n**B(2*S)*B(S+1)}
  const examples=[];
  for(const [x,Q,H] of [[27n,1,0],[27n,101,10],[837799n,101,10],[837799n,1001,20]]){
    let n=1;while(!uniform(x,n,Q,H))n++;
    const b=height(x,1n);
    examples.push({x:x.toString(),Q,H,N:n,sufficient_L:2*n+b});
  }
  return {local_potential_checks:local,rank_factor_checks:rank,coset_box_checks:cosetBoxes,seed_count:sampleSeeds.length,seed_prefix_lengths:byN,max_distinct_prefix_tested:maxN,max_parity_digits:maxL,max_width_bits:maxWidthBits,
    distinct_rank_products:rankProducts,candidate_checks:candidates,positive_candidates:positive,negative_candidates:negative,finite_denominator_clock_checks:clockChecks,strict_coset_savings:strictCosetSavings,uniform_exclusions_real_height_at_most_one:exactGapExclusions,confirmed_true_companion_candidates:seenActual,best_integral_exclusion:best,short_padding_counterexamples:shortPadding,example_uniform_certificates:examples};
}
console.log(JSON.stringify(experiment(),null,2));
