#!/usr/bin/env node
// Exact example and full-modulus subgroup capacity checks.
function periodExperiment(){
  "use strict";
  const A=(x,m)=>{if(!x)throw Error(m)}, B=BigInt, abs=x=>x<0n?-x:x, mod=(x,m)=>(x%m+m)%m;
  const gcd=(x,y)=>{x=abs(x);y=abs(y);while(y)[x,y]=[y,x%y];return x};
  function inv(a,m){let x=m,y=mod(a,m),s=0n,t=1n;while(y){let q=x/y;[x,y]=[y,x-q*y];[s,t]=[t,s-q*t]}A(x===1n,"inverse");return mod(s,m)}
  function step(a,q=1n){return a%2n===0n?a/2n:(3n*a+q)/2n}
  function h(a,q){let j=0;while(abs(a)>q){j++;q*=2n}return j}
  const groups=new Map();
  function group(r){if(groups.has(r))return groups.get(r);const S=new Set([1n%r]),todo=[1n%r];for(let i=0;i<todo.length;i++)for(const m of [2n,3n]){let z=todo[i]*m%r;if(!S.has(z)){S.add(z);todo.push(z)}}groups.set(r,S);return S}
  let x=837799n,N=320;const xs=[];for(let i=0;i<N;i++){xs.push(x);x=step(x)}
  A(new Set(xs).size===N,"actual distinct prefix");
  const lo=xs.reduce((a,b)=>a<b?a:b),hi=xs.reduce((a,b)=>a>b?a:b),s=xs.filter(a=>a%2n===1n).length,bN=(hi-lo).toString(2).length,L=N-1+bN;
  x=xs[0];let C=0n,t=0;
  for(let i=0;i<L;i++){if(x%2n===0n){C=3n*C+(1n<<B(i));t++}x=step(x)}
  const M=1n<<B(L),z=mod(-C*inv(3n**B(t),M),M);
  let boxExclusions=0;
  for(let q=1n;q<=65n;q+=2n){const a=mod(q*z,M),a0=a>M/2n?a-M:a;A(abs(a0)>q,"all q<=65 excluded by direct residue");boxExclusions++}
  const actual={seed:"837799",N,L,min:lo.toString(),max:hi.toString(),odd:s,even:N-s,height_plus_capacity_min:2*s-N,odd_denominators_at_most_65_excluded_for_abs_y_at_most_1:boxExclusions};
  let seeds=0,caps=0,cycles=0,lowDensity=0,symmetric=0,checks=0,minRatio=null,witness=null,maxGroupDeficit=0,maxK=0,allStateChecks=0;
  for(let r=1n;r<=500n;r+=2n){
    if(r%3n===0n)continue;
    const G=group(r),g=G.size,minus=G.has(mod(-1n,r));
    const done=new Set(),cycleKeys=new Set();
    for(let a=1n;a<=r;a+=2n){
      if(gcd(a,r)!==1n || a%3n===0n)continue;
      seeds++;let n=a,path=[],seen=new Map(),resolved=false;
      for(let j=0;j<3000;j++){
        if(done.has(n)){resolved=true;break}
        if(seen.has(n)){
          const cyc=path.slice(seen.get(n)),m=cyc.reduce((a,b)=>a<b?a:b);
          if(!cycleKeys.has(m)){
            cycleKeys.add(m);cycles++;const k=cyc.length,t=cyc.filter(a=>a%2n===1n).length;
            A(k===new Set(cyc).size&&step(cyc.at(-1),r)===cyc[0],"cycle closure");
            const C=new Set([...G].map(a=>a*(m%r)%r));
            let E=0,I=0;
            for(const a of cyc){A(gcd(a,r)===1n&&C.has(a%r),"period coset");const b=step(a,r);if(a%2n===0n){if(h(a,r)===0){E++;A(h(b,r)===0,"small even")}else A(h(b,r)===h(a,r)-1,"large even")}else if(h(b,r)>h(a,r))I++;allStateChecks++}
            const Cpos=[...C].filter(a=>a>0n&&a%2n===0n).length;
            A(k-t-E<=I&&I<=t,"period height account");
            A(E<=Cpos&&Cpos<=g,"period box");
            if(r>1n && minus)A(2*Cpos===g,"minus-one symmetry");
            A(k-2*t<=g,"subgroup order bound");
            if(k>2*t){
              lowDensity++;checks++;if(r>1n&&minus){symmetric++;A(2*(k-2*t)<=g,"symmetric order bound")}
              const delta=k-2*t;
              if(!minRatio || g*minRatio.delta<minRatio.g*delta){minRatio={g,delta};witness={r:r.toString(),k,t,g,small_even:E,positive_coset_even:Cpos,minus_one:minus,minimum:m.toString()}}
              maxGroupDeficit=Math.max(maxGroupDeficit,g-delta);maxK=Math.max(maxK,k);
            }
          }
          resolved=true;break;
        }
        seen.set(n,path.length);path.push(n);n=step(n,r);
      }
      if(resolved)for(const v of path)done.add(v);else caps++;
    }
  }
  // Previous external period premise, NOT independently established here.
  const P=11550000000000n,base=2614n*P/(10000n*53n),symmetricBound=2n*2614n*P/(10000n*53n);
  return {actual_prefix:actual,seed_scan:{r_max:500,eligible_seeds:seeds,unresolved_at_3000_steps:caps,encountered_primitive_cycles:cycles,low_density_cycles:lowDensity,low_density_with_minus_one:symmetric,low_density_bound_checks:checks,cycle_state_checks:allStateChecks,max_low_density_period:maxK,max_group_slack:maxGroupDeficit,smallest_observed_group_to_deficit_ratio:witness},external_conditional_subgroup_order_strictly_above:base.toString(),external_conditional_order_if_minus_one_strictly_above:symmetricBound.toString()};
}
console.log(JSON.stringify(periodExperiment(),null,2));
