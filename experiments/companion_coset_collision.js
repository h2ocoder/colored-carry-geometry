#!/usr/bin/env node
// Exact checks of coset flow, collision rank and fixed rational certificate.
function experiment() {
  "use strict";
  const assert = (x,label) => { if(!x) throw Error(label); };
  const gcd = (a,b) => { while(b) [a,b]=[b,a%b]; return a; };
  const big = BigInt;
  const M=10000, T=3693, R=12150, U=1350, slack=4;
  assert(9*U===R && 200*R===243*M && T===3693,"certificate constants");
  let qn=3n*big(U+1)**big(U+1), qd=big(U)**big(U);
  let pn=qn,pd=qd,collisionBlocks=0;
  function minrat(x,y) { return x[0]*y[1]<=y[0]*x[1]?x:y; }
  for(let j=1;j<T;j++){
    let z=[big(R),big(3*j)];
    const d1=36*j-18*T;
    if(6*j>=R && d1>0) z=minrat(z,[big(5*R),big(d1+R)]);
    pn*=3n*z[1]+z[0]; pd*=z[1];
    if(6*j>=R && d1>=4*R){
      let nz=minrat(z,[big(17*R),big(4*d1+R)]);
      if(nz[0]*z[1]<z[0]*nz[1])collisionBlocks++;
      z=nz;
    }
    qn*=3n*z[1]+z[0]; qd*=z[1];
  }
  assert(qn<(qd<<big(M-slack)),"fixed rational Q upper bound");
  assert(pn>(pd<<big(M-slack)),"same certificate without collision does not pass");
  assert(3001n**6307n < (1n<<10000n)*1000n**6307n,"frequency comparison");
  let smallMax=0;
  for(let seed=1;seed<=1000;seed++){
    let a=big(seed),i=0;
    while(a!==1n && i<1000){ a=(a%2n?3n*a+1n:a)/2n;i++; }
    assert(a===1n,"small seed resolved");smallMax=Math.max(i,smallMax);
  }
  function group(d){
    const H=new Set([1%d]), queue=[1%d];
    for(let i=0;i<queue.length;i++)for(const m of [2,3]){
      const a=queue[i]*m%d;
      if(!H.has(a)){H.add(a);queue.push(a);}
    }
    return H;
  }
  const divisors=[1,5,7,23,47,73,1081], P=11550000000000n;
  const conditional=divisors.map(d=>{
    const g=group(d).size,h=3*g,K=Math.ceil(R*d/g);
    let n0=Math.max(3000,2*h);
    while((big(K)*big(n0)+3n)**big(h) > (1n<<big(slack*n0-M+1))) n0*=2;
    assert(n0>=2*h && slack*n0-M+1>=0,"prefix monotonicity premise");
    assert((big(K)*big(n0)+3n)**big(h)<=(1n<<big(slack*n0-M+1)),"prefix base certificate");
    const minK=M*(n0-1)+1;
    assert(P>53n*big(minK),"external period premise enough");
    return {d,g,h,K,n0,minK,conditional_bound:(243n*big(d)*P/(200n*big(g)*53n)).toString()};
  });
  const cache=new Map();
  function residueData(d,H,a,r){
    const c=Number(a%big(d)),r3=Number(r%3n),r4=Number(r%4n),key=[d,c,r3,r4].join(",");
    if(cache.has(key))return cache.get(key);
    const C=new Set([...H].map(v=>v*c%d)),N=[],B=[],J=[];
    for(let x=1;x<=12*d;x+=2)if(x%3!==0 && C.has(x%d)){
      if(x<=6*d){N.push(x);if(x%3===r3)J.push(x);}
      if((3*x+r4)%4===2)B.push(x);
    }
    assert(N.length===2*H.size && B.length===2*H.size && J.length===H.size,"CRT block counts");
    const data={N,B,J,C};cache.set(key,data);return data;
  }
  function count(xs,mod,L){
    if(L<=0n)return 0n;
    const rem=Number(L%big(mod));
    let lo=0,hi=xs.length;
    while(lo<hi){const mid=(lo+hi)>>1;if(xs[mid]<=rem)lo=mid+1;else hi=mid;}
    return L/big(mod)*big(xs.length)+big(lo);
  }
  function counts(d,H,a,r,L){
    const {N,B,J}=residueData(d,H,a,r);
    const lower=2n*L>=r?(2n*L-r)/3n:0n;
    return [count(N,6*d,L),count(B,12*d,L)-count(B,12*d,lower),
      L>=r?count(J,6*d,(L-r)/4n):0n];
  }
  function bounds(d,g,r,L,N,B,J){
    d=big(d);g=big(g);
    assert(3n*d*N<=g*L+6n*d*g,"N bound");
    if(2n*L>=r)assert(18n*d*B>=g*(L+r)-36n*d*g,"B bound");
    if(L>=r)assert(24n*d*J>=g*(L-r)-24n*d*g,"J bound");
  }
  const successor=(a,r)=>{a=3n*a+r;while(a%2n===0n)a/=2n;return a;};
  let bruteThresholds=0,brutePairs=0;
  for(const d of [1,5,7,23,47]) {
    const H=group(d),g=H.size;
    for(const multiplier of [1,5,7,11]){
      const r=big(d*multiplier);
      for(const a0 of [1n,big(d-1)||1n]){
        const {C}=residueData(d,H,a0,r);
        for(let L=1n;L<=3n*r;L+=7n){
          const [N,B,J]=counts(d,H,a0,r,L);
          let nn=0n,bb=0n,jj=0n;
          const ends=new Set();
          for(let a=1n;a<=L;a+=2n)if(a%3n && C.has(Number(a%big(d)))){
            nn++;
            if((3n*a+r)%4n===2n && 3n*a+r>2n*L)bb++;
            if(a%3n===r%3n && 4n*a+r<=L){
              const b=4n*a+r;
              assert(b%3n!==0n && C.has(Number(b%big(d))),"paired admissibility");
              assert(!ends.has(a)&&!ends.has(b),"disjoint pairs");ends.add(a);ends.add(b);
              assert(successor(a,r)===successor(b,r),"same odd successor");
              assert(successor(a,r)<=L,"paired nonexit");
              jj++;brutePairs++;
            }
          }
          assert(nn===N && bb===B && jj===J,"exact count versus direct enumeration");
          bounds(d,g,r,L,N,B,J);bruteThresholds++;
        }
      }
    }
  }
  let seed=20261214;
  const next=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;};
  function word(k,t){
    const w=Array.from({length:k},(_,i)=>Number(i<t));
    for(let i=k-1;i>0;i--){const j=next(i+1);[w[i],w[j]]=[w[j],w[i]];}
    return w;
  }
  function carry(w){
    let H=0n,t=0;
    for(let i=0;i<w.length;i++)if(w[i]){H=3n*H+(1n<<big(i));t++;}
    const D=(1n<<big(w.length))-3n**big(t),g=gcd(D,H);
    return {a:H/g,r:D/g,t};
  }
  const samples=[];
  for(const d of divisors){
    const H=group(d),g=H.size;
    const pow2=[1%d],pow3=[1%d];
    for(let k=1;k<=160;k++){pow2.push(pow2[k-1]*2%d);pow3.push(pow3[k-1]*3%d);}
    const options=[];
    for(let k=3;k<=160;k++)for(let t=1;10000*t<=3693*k;t++)
      if(pow2[k]===pow3[t])options.push([k,t]);
    const stats={d,g,samples:400,cancelled:0,repeated:0,primitive:0,ranks:0,flow:0,collision:0,
      nonempty_pair_thresholds:0,strict_collision_rank_improvements:0,small_ratio_counterexamples:0};
    for(let z=0;z<400;z++){
      const [k,t]=options[next(options.length)],w=word(k,t),c=carry(w),r=c.r;
      if(r%big(d)){stats.cancelled++;continue;}
      const {C}=residueData(d,H,c.a,r),seen=new Set(),odds=[];
      let a=c.a,repeated=false;
      for(const bit of w){
        assert(Number(a%2n)===bit && a>0n && gcd(a,3n*r)===1n && C.has(Number(a%big(d))),"state and coset");
        if(seen.has(a)){repeated=true;break;}
        seen.add(a);if(bit)odds.push(a);
        a=(bit?3n*a+r:a)/2n;
      }
      if(repeated){stats.repeated++;continue;}
      assert(a===c.a && odds.length===t,"primitive return");
      const oddset=new Set(odds),image=new Set(odds.map(a=>successor(a,r)));
      assert(image.size===t && [...image].every(a=>oddset.has(a)),"odd permutation");
      odds.sort((a,b)=>a<b?-1:a>b?1:0);
      if(200n*big(g)*r<=243n*big(d*k))stats.small_ratio_counterexamples++;
      for(let j=0;j<t;j++){
        const L=odds[j],i=big(j+1),tt=big(t),dd=big(d),gg=big(g);
        const [N,B,J]=counts(d,H,c.a,r,L);
        bounds(d,g,r,L,N,B,J);
        assert(i<=N && gg*L>=3n*dd*(i-2n*gg),"base rank");
        assert(2n*i<=tt+N-B-J,"exact flow with disjoint collisions");
        if(2n*L>=r){
          assert(5n*gg*L>=36n*dd*i-18n*dd*tt+gg*r-72n*dd*gg,"flow rank");stats.flow++;
        }
        if(L>=r){
          assert(17n*gg*L>=144n*dd*i-72n*dd*tt+gg*r-360n*dd*gg,"collision rank");stats.collision++;
          if(J>0n)stats.nonempty_pair_thresholds++;
          const newBound=144n*dd*i-72n*dd*tt+gg*r-360n*dd*gg;
          const oldBound=36n*dd*i-18n*dd*tt+gg*r-72n*dd*gg;
          if(5n*newBound>17n*oldBound && newBound>51n*dd*(i-2n*gg))stats.strict_collision_rank_improvements++;
        }
        stats.ranks++;
      }
      stats.primitive++;
    }
    samples.push(stats);
  }
  assert(successor(5n,23n)===19n && successor(43n,23n)===19n,"explicit collision example");
  return {certificate:{M,T,R,U,slack,collisionBlocks,Q_upper_power:M-slack,Q_without_collisions_above_same_power:true,small_scalar_seeds:1000,smallMax},
    conditional,bruteThresholds,brutePairs,samples};
}
console.log(JSON.stringify(experiment(),null,2));
