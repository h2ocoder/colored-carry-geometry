"use strict";
// Exact shared-lift automaton, zero-state certificates, and independent dyadic scans.
function experiment(){
  const pow3 = n=>3n**BigInt(n), pow2=n=>1n<<BigInt(n);
  const stats={nodes:0,cacheHits:0,zeroPrunes:0,dyadicRows:0,setChecks:0,witnesses:0,replayedSteps:0};
  const memo=new Map();
  const same=a=>a.every(v=>v===a[0]);
  function merged(D,a){return new Set(D.map((v,i)=>`${v}:${a[i]}`)).size<D.length}
  function children(D,a,E){
    const out=[];
    for(const u of [0,1]){
      const us=D.map(d=>u^Number(d&1n)), b=a.map((v,i)=>v+us[i]);
      if(Math.max(...b)>E)continue;
      const f=D.map((d,i)=>{
        const n=3n*d+BigInt(us[i])*pow3(a[i]+1)-BigInt(u)*pow3(a[0]+1);
        if(n%2n!==0n)throw Error("nonintegral determinant");
        return n/2n;
      });
      if(f.every((v,i)=>v===D[i])&&b.every((v,i)=>v===a[i]))continue;
      out.push({f,b,us});
    }
    return out;
  }
  function solve(D,a,E){
    if(merged(D,a))return -1;
    const key=`${E}|${D}|${a}`;
    if(memo.has(key)){stats.cacheHits++;return memo.get(key);}
    stats.nodes++;
    let best=same(a)?0:-1;
    for(const {f,b} of children(D,a,E)){
      const z=solve(f,b,E);
      if(z>=0)best=Math.max(best,z+1);
    }
    memo.set(key,best);
    return best;
  }
  function configs(r,E){
    const out=[];
    function rec(a){if(a.length===r){out.push(a);return;}for(let i=a.at(-1)+1;i<=E;i++)rec([...a,i]);}
    rec([0]);return out;
  }
  function assert(c,m){if(!c)throw Error(m)}
  function path(D,a,E){
    const ans=[];
    while(!same(a)){
      const next=children(D,a,E).find(({f,b})=>solve(f,b,E)>=0);
      assert(next,"no terminal suffix");
      ans.push(next.us);D=next.f;a=next.b;
    }
    return {ans,D,a};
  }
  function liftSuffix(a,k,ans){
    const c=a.at(-1);
    let w=0n,X=a.map(()=>0n),odd=a.map(v=>k+c-v);
    for(let t=0;t<ans.length;t++){
      const j=BigInt(ans[t][0]^Number(X[0]&1n));
      w+=pow2(t)*j;
      X=X.map((v,i)=>v+j*pow3(odd[i]));
      assert(X.every((v,i)=>Number(v&1n)===ans[t][i]),"suffix lift");
      X=X.map((v,i)=>ans[t][i]?(v+1n)/2n:3n*v/2n);
      odd=odd.map((v,i)=>v+1-ans[t][i]);
    }
    // Choose a positive w divisible by 3 without changing the suffix.
    const M=pow2(ans.length);
    while(w===0n||w%3n!==0n)w+=M;
    return w;
  }
  function orbit(x,l){
    let e=0;
    for(let t=0;t<l;t++){if(x%2n===0n){e++;x/=2n;}else{x=(3n*x+1n)/2n;}}
    return [e,x];
  }
  const zeroTable=[];
  for(const [r,low] of [[2,2],[3,5],[4,7],[5,13]]){
    const dead=configs(r,low), live=configs(r,low+1).filter(a=>solve(a.map(()=>0n),a,low+1)>=0);
    assert(dead.every(a=>solve(a.map(()=>0n),a,low)<0),"zero barrier");
    assert(live.length>0,"sharpness missing");
    const a=live[0],{ans,D,a:final}=path(a.map(()=>0n),a,low+1),c=a.at(-1);
    const offsets=a.map(v=>String(pow2(c)-pow2(v))).reverse();
    const gaps=D.map(d=>String(d/pow3(final[0])));
    for(let k=0;k<=128;k++){
      const w=liftSuffix(a,k,ans),l=c+k+ans.length;
      const starts=a.map(v=>pow2(c+k)*w-pow2(v));
      assert(starts.every(x=>x>0n&&x%3n!==0n),"positive three-unit");
      const out=starts.map(x=>orbit(x,l));
      assert(out.every(([e])=>e===final[0]),"common even count");
      assert(out.every(([,x],i)=>String(x-out[0][1])===gaps[i]),"final gaps");
      stats.witnesses++;stats.replayedSteps+=r*l;
    }
    zeroTable.push({r,maxBoundedEvenCount:low,zeroConfigurationsExcluded:dead.length,nextBudgetLive:live.length,liveCounts:live,witnessCounts:a,offsets,suffixLength:ans.length,suffixEvenWords:a.map((_,i)=>ans.map(u=>u[i]).join("")),finalEvenCount:final[0],signedOutputDifferences:gaps});
  }
  // Independent direct dyadic census of triples, including actual shared parity.
  function terminals(D,a,E){
    if(merged(D,a))return new Set();
    if(D.every(x=>x===0n)){stats.zeroPrunes++;return new Set();}
    const out=new Set();
    if(same(a))out.add(`0|${a[0]}|${D.map(d=>d/pow3(a[0]))}`);
    for(const {f,b} of children(D,a,E))
      for(const row of terminals(f,b,E)){const i=row.indexOf("|");out.add(`${Number(row.slice(0,i))+1}${row.slice(i)}`);}
    return out;
  }
  const maxima=[];
  for(const E of [2,3,4,5]){
    let max=-1,example=null,configs=0;
    for(let b=2;b<=32;b++)for(let a=1;a<b;a++){
      if(new Set([0,a%3,b%3]).size===3)continue;
      const z=solve([0n,BigInt(a),BigInt(b)],[0,0,0],E);
      configs++;
      if(z>max){max=z;example=[0,a,b];}
    }
    maxima.push({E,configs,max,example});
  }
  for(let b=2;b<=10;b++)for(let a=1;a<b;a++){
    if(new Set([0,a%3,b%3]).size===3)continue;
    const D=[0n,BigInt(a),BigInt(b)], predicted=terminals(D,[0,0,0],5);
    assert(Math.max(...Array.from(predicted,s=>Number(s.split("|")[0])))===solve(D,[0,0,0],5),"terminal maxima");
    for(let l=0;l<=11;l++){
      const M=1<<l, observed=new Set();
      for(let x=0;x<M;x++){
        // Each admissible offset pattern has a positive three-unit lift by CRT.
        const rows=[x,x+a,x+b].map(z=>{let e=0;for(let t=0;t<l;t++){if(z%2===0){e++;z/=2;}else z=(3*z+1)/2;}return [e,z];});
        stats.dyadicRows++;
        if(rows[0][0]<=5&&rows.every(r=>r[0]===rows[0][0])&&new Set(rows.map(r=>r[1])).size===3)
          observed.add(`${l}|${rows[0][0]}|${rows.map(r=>r[1]-rows[0][1])}`);
      }
      const want=new Set(Array.from(predicted).filter(s=>s.startsWith(`${l}|`)));
      assert(want.size===observed.size&&Array.from(want).every(s=>observed.has(s)),`dyadic mismatch ${a} ${b} ${l}`);
      stats.setChecks++;
    }
  }
  return {stats,zeroTable,maxima};
}
console.log(JSON.stringify(experiment(), null, 2));
