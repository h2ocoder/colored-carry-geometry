#!/usr/bin/env node
// Exact two-sided run-signature CRT and ranked multiplier sieve.
function experiment() {
  "use strict";
  const assert=(b,m)=>{if(!b)throw Error(m)}, Z=BigInt, p2=n=>1n<<Z(n), p3=n=>3n**Z(n);
  const abs=x=>x<0n?-x:x, mod=(a,m)=>(a%m+m)%m;
  function gcd(a,b){a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a}
  function inv(a,m){let x=m,y=mod(a,m),s=0n,t=1n;while(y){let q=x/y;[x,y]=[y,x-q*y];[s,t]=[t,s-q*t]}assert(x===1n,"inverse");return mod(s,m)}
  function crt(a,m,b,n){return a+m*mod((b-a)*inv(m,n),n)}
  function step(a,q){return a%2n===0n?a/2n:(3n*a+q)/2n}
  const cache=new Map();
  function signature(A,B,a,b,q){
    const key=[A,B,a,b,q].join(",");if(cache.has(key))return cache.get(key);
    const F=p2(a+b+1),g=p2(a),h=p3(a),P=p3(A),P2=3n*P;
    const u=mod((p2(b)+q)*inv(h,p2(b+1)),p2(b+1));
    assert(u%2n===1n,"odd quotient");
    const f=mod(g*u-q,F);
    const prev=mod(-q*inv(p2(B),P),P),both=crt(f,F,prev,P),M=F*P;
    const forbidden=mod(q*inv(p2(A),3n),3n),rs=[];
    for(let j=0n;j<3n;j++)if(j!==forbidden){
      const z=mod((P*j-q)*inv(p2(B),P2),P2);
      rs.push(crt(f,F,z,P2));
    }
    rs.sort((x,y)=>x<y?-1:x>y?1:0);
    assert(rs.length===2&&rs[0]!==rs[1]&&rs.every(z=>z%M===both),"refined CRT");
    const result={key,F,f,M,both,J:F*P2,rs,h,g};cache.set(key,result);return result;
  }
  function least(res,M,lo){return lo+mod(res-lo,M)}
  function firsts(res,M,lo,n){
    let next=res.map(a=>least(a,M,lo)),out=[];
    while(out.length<n){
      let j=0;for(let i=1;i<next.length;i++)if(next[i]<next[j])j=i;
      out.push(next[j]);next[j]+=M;
    }
    return out;
  }
  function signatures(runs,q){return runs.map(([a,b],i)=>{const [A,B]=runs[(i+runs.length-1)%runs.length];return signature(A,B,a,b,q)})}
  function products(runs,q,lo) {
    const sig=signatures(runs,q), groups=new Map(), ranked=new Array(runs.length);
    for(let i=0;i<sig.length;i++){let k=sig[i].key;if(!groups.has(k))groups.set(k,[]);groups.get(k).push(i)}
    for(const is of groups.values()){
      const z=sig[is[0]],xs=firsts(z.rs,z.J,lo,is.length);
      for(let j=0;j<is.length;j++)ranked[is[j]]=xs[j];
    }
    const factors=Array.from({length:5},()=>[1n,1n]);
    for(let i=0;i<sig.length;i++){
      const z=sig[i],m=ranked[i];
      const xs=[lo,least(z.f,z.F,lo),least(z.both,z.M,lo),firsts(z.rs,z.J,lo,1)[0],m];
      assert(xs.every((x,j)=>j===0||x>=xs[j-1]),"individual monotonicity");
      for(let j=0;j<5;j++){
        factors[j][0]*=z.h*xs[j]+q*(z.h-z.g);factors[j][1]*=z.h*xs[j];
      }
    }
    assert(factors.every(([n,d],i)=>i===0||n*factors[i-1][1]<=d*factors[i-1][0]),"product monotonicity");
    return {factors,ranked,sig};
  }
  function lengths(runs){let s=0,t=0;for(const [a,b] of runs){s+=a;t+=b}return [s+t,s]}
  function passTests(runs,q,lo){
    const [k,s]=lengths(runs),{factors}=products(runs,q,lo);
    return factors.map(([n,d])=>n*p3(s)>=d*p2(k));
  }
  function primitive(runs){for(let m=1;m<runs.length;m++)if(runs.length%m===0&&runs.every(([a,b],i)=>a===runs[i%m][0]&&b===runs[i%m][1]))return false;return true}
  function carry(runs){let H=0n,j=0;for(const [a,b] of runs){H=p3(a)*H+p2(j)*(p3(a)-p2(a));j+=a+b}return H}
  function rationalMinima(runs){
    const [k,s]=lengths(runs),H=carry(runs),D=p2(k)-p3(s),g=gcd(H,D),q=D/g;
    let n=H/g,min=n,vals=[];
    for(const [a,b] of runs){vals.push(n);n=(p3(a)*(n+q)/p2(a)-q)/p2(b);if(n<min)min=n}
    assert(n===H/g,"rational block return");return {q,min,vals};
  }
  function runsFromBits(w){
    const runs=[];let j=0;
    while(j<w.length){let a=0,b=0;while(j<w.length&&w[j]){a++;j++}while(j<w.length&&!w[j]){b++;j++}
      assert(a>0&&b>0,"complete run");runs.push([a,b])}
    return runs;
  }
  function checkOrbit(xs,q){
    const k=xs.length;let start=xs.findIndex((x,i)=>x%2n===1n&&xs[(i+k-1)%k]%2n===0n);
    assert(start>=0,"cyclic minimum");
    const X=xs.slice(start).concat(xs.slice(0,start)),runs=runsFromBits(X.map(x=>Number(x%2n)));
    assert(primitive(runs),"primitive cycle word");
    const vals=[];let j=0;for(const [a,b] of runs){vals.push(X[j]);j+=a+b}
    let m=vals.reduce((a,b)=>a<b?a:b),stats={rank:0,crt:0,product:0};
    for(const lo of [1n,m]){
      const {sig,factors}=products(runs,q,lo);
      const [k,s]=lengths(runs);
      for(let i=0;i<sig.length;i++){
        const z=sig[i],v=vals[i];
        assert(v%z.F===z.f&&v%z.M===z.both&&z.rs.includes(v%z.J),"actual CRT residues");stats.crt++;
      }
      const groups=new Map();
      for(let i=0;i<sig.length;i++){let key=sig[i].key;if(!groups.has(key))groups.set(key,[]);groups.get(key).push(vals[i])}
      for(const [key,vs] of groups){const z=cache.get(key);vs.sort((a,b)=>a<b?-1:a>b?1:0);const lower=firsts(z.rs,z.J,lo,vs.length);
        for(let i=0;i<vs.length;i++){assert(vs[i]>=lower[i],"actual ranked residue");stats.rank++}}
      let A=1n,B=1n;for(let i=0;i<sig.length;i++){const z=sig[i],v=vals[i];A*=z.h*v+q*(z.h-z.g);B*=z.h*v}
      assert(A*p3(s)===B*p2(k),"exact run multiplier");stats.product++;
      assert(factors.every(([n,d])=>n*p3(s)>=d*p2(k)),"necessary products hold");
    }
    return stats;
  }
  let orbitCycles=0,eligibleSeeds=0,capped=0,actual={rank:0,crt:0,product:0};
  for(let q=1n;q<=150n;q+=2n){
    if(q%3n===0n)continue;
    const done=new Set(),cycs=new Set();
    for(let a=1n;a<=q;a+=2n){
      if(gcd(a,3n*q)!==1n)continue;
      eligibleSeeds++;let n=a,path=[],seen=new Map(),resolved=false;
      for(let j=0;j<2000;j++){
        if(done.has(n)){resolved=true;break}
        if(seen.has(n)){
          const xs=path.slice(seen.get(n)),m=xs.reduce((a,b)=>a<b?a:b);
          if(!cycs.has(m)){cycs.add(m);orbitCycles++;const c=checkOrbit(xs,q);for(const k of Object.keys(c))actual[k]+=c[k]}
          resolved=true;break;
        }
        seen.set(n,path.length);path.push(n);n=step(n,q);
      }
      if(resolved)for(const x of path)done.add(x);else capped++;
    }
  }
  let randState=20261214;
  const rand=n=>{randState=(Math.imul(randState,1664525)+1013904223)>>>0;return randState%n};
  function compose(total,m,balanced=false){
    if(balanced){const out=Array(m).fill(Math.floor(total/m));for(let i=0;i<total%m;i++)out[i]++;for(let i=m-1;i>0;i--){let j=rand(i+1);[out[i],out[j]]=[out[j],out[i]]}return out}
    const cuts=new Set();while(cuts.size<m-1)cuts.add(1+rand(total-1));
    const ps=[0,...[...cuts].sort((a,b)=>a-b),total];return ps.slice(1).map((x,i)=>x-ps[i]);
  }
  const lower=[1n,101n,1001n];
  function newStats(){return {words:0,primitive:0,repeated:0,integral:0,nonintegral:0,pass:lower.map(lo=>({lo:lo.toString(),counts:[0,0,0,0,0],refuted_rational_min_ge_lo:0})),example:null,rankExample:null}}
  function test(runs,st){
    st.words++;if(!primitive(runs)){st.repeated++;return}st.primitive++;
    const [k,s]=lengths(runs),D=p2(k)-p3(s);assert(D>0n,"positive raw denominator");
    const H=carry(runs),isInteger=H%D===0n;
    if(isInteger)st.integral++;else st.nonintegral++;
    const cyc=rationalMinima(runs);
    assert(isInteger===(cyc.q===1n),"carry integrality");
    for(let j=0;j<lower.length;j++){
      const lo=lower[j],p=passTests(runs,1n,lo);
      for(let i=0;i<5;i++)if(p[i])st.pass[j].counts[i]++;
      assert(p.every((x,i)=>i===0||!x||p[i-1]),"sieve monotonic");
      if(isInteger&&cyc.min>=lo)assert(p.every(x=>x),"no false exclusion");
      if(cyc.q>1n&&cyc.min>=lo*cyc.q&&!p[4])st.pass[j].refuted_rational_min_ge_lo++;
      if(st.example===null&&p[1]&&!p[2])st.example={lo:lo.toString(),k,s,runs:runs.slice(0,40),runs_total:runs.length,original_denominator_bits:cyc.q.toString(2).length};
      if(st.rankExample===null&&p[3]&&!p[4])st.rankExample={lo:lo.toString(),k,s,runs:runs.slice(0,40),runs_total:runs.length};
    }
  }
  const small=newStats();
  for(let k=2;k<=14;k++)for(let mask=1;mask<(1<<k);mask+=2){
    if(mask&(1<<(k-1)))continue;
    const w=Array.from({length:k},(_,i)=>(mask>>i)&1),s=w.reduce((a,b)=>a+b,0);
    if(s===0||p3(s)>=p2(k))continue;
    test(runsFromBits(w),small);
  }
  const cells=[];
  for(const [k,s] of [[27,17],[65,41],[149,94],[317,200],[485,306],[1539,971]]){
    const t=k-s,st=newStats();
    const choices=[1,2,3,Math.max(1,Math.floor(t/8)),Math.max(1,Math.floor(t/4)),Math.max(1,Math.floor(t/2)),t];
    for(let j=0;j<140;j++){
      const m=j<105?choices[j%choices.length]:1+rand(t),balanced=j%3===0;
      const a=compose(s,m,balanced),b=compose(t,m,balanced);
      test(a.map((x,i)=>[x,b[i]]),st);
    }
    cells.push({k,s,...st});
  }
  const stageNames=["minimum_only","exact_forward_run_pair","two_sided_CRT","previous_three_unit","distinct_signature_rank"];
  return {stageNames,actual:{eligibleSeeds,capped,orbitCycles,...actual},small,cells};
}
console.log(JSON.stringify(experiment(),null,2));
