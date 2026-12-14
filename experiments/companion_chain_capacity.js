#!/usr/bin/env node
// Exact full odd-successor collision chains, capacity envelopes and rational certificate.
function experiment() {
  "use strict";
  const A=(x,msg)=>{if(!x)throw Error(msg)}, Z=BigInt;
  const gcd=(a,b)=>{while(b)[a,b]=[b,a%b];return a};
  const mod=(a,m)=>((a%m)+m)%m;
  function inv(a,m){let [x,y,s,t]=[m,mod(a,m),0n,1n];while(y){const q=x/y;[x,y]=[y,x-q*y];[s,t]=[t,s-q*t]}A(x===1n,"inverse");return mod(s,m)}
  function group(d){const H=new Set([1%d]),Q=[1%d];for(let i=0;i<Q.length;i++)for(const m of [2,3]){const x=Q[i]*m%d;if(!H.has(x)){H.add(x);Q.push(x)}}return H}
  function maxrat(a,b){return a[0]*b[1]>=b[0]*a[1]?a:b}
  function finv(y,D,old=false){
    if(y<=0n)return [0n,1n];
    if(old){if(12n*y<=D)return [6n*y,D];if(9n*y<=2n*D)return [18n*y+D,5n*D];return [72n*y+D,17n*D]}
    if(48n*y<=D)return [12n*y,D];
    if(72n*y<=5n*D)return [36n*y+D,7n*D];
    if(9n*y<=2n*D)return [36n*y+3n*D,11n*D];
    if(6n*y<=7n*D)return [72n*y+D,17n*D];
    return [288n*y-11n*D,65n*D];
  }
  function ginv(y,D){
    if(3n*y<=D)return [3n*y,D];
    if(2n*y<=3n*D)return [24n*y-D,7n*D];
    return [96n*y-9n*D,27n*D];
  }
  const M=100000n,T=36930n,R=122300n,U=13589n,slack=10n;
  A(1000n*R===1223n*M && 10000n*T===3693n*M && 9n*U>=R,"constants");
  let qn=3n*(U+1n)**(U+1n),qd=U**U, pn=qn,pd=qd,improved=0,usesSecondEdge=0;
  for(let j=1n;j<T;j++){
    const g=ginv(j,R),f=finv(2n*j-T,R),x=maxrat(g,f),old=maxrat(g,finv(2n*j-T,R,true));
    A(x[0]>0n && x[1]>0n,"positive ratio");
    if(x[0]*old[1]>old[0]*x[1])improved++;
    if(x[0]>5n*x[1])usesSecondEdge++;
    qn*=3n*x[0]+x[1];qd*=x[0];
    pn*=3n*old[0]+old[1];pd*=old[0];
  }
  A(qn<(qd<<(M-slack)),"exact block certificate");
  A(pn>(pd<<(M-slack)),"one-valuation certificate lacks slack");
  A(3001n**6307n < (1n<<10000n)*1000n**6307n,"scalar frequency");
  let smallMax=0;
  for(let seed=1;seed<=1000;seed++){
    let a=Z(seed),j=0;while(a!==1n && j<1000){a=(a%2n?3n*a+1n:a)/2n;j++}A(a===1n,"small scalar seeds");smallMax=Math.max(smallMax,j)
  }
  const divisors=[1,5,7,23,47,73,1081],P=11550000000000n;
  const conditional=divisors.map(d=>{
    const g=group(d).size,h=4n*Z(g),K=(R*Z(d)+Z(g)-1n)/Z(g);
    let n0=11000n;while(n0<2n*h || slack*n0-M+1n<0n || (K*n0+3n)**h>(1n<<(slack*n0-M+1n)))n0*=2n;
    const minK=M*(n0-1n)+1n;A(53n*minK<P,"external premise");
    return {d,g,h:Number(h),n0:Number(n0),minK:Number(minK),excluded_through:(1223n*Z(d)*P/(1000n*Z(g)*53n)).toString()}
  });
  const F=(L,r)=>{
    if(4n*L<=r)return [L,12n];
    if(2n*L<=r)return [7n*L-r,36n];
    if(L<=r)return [11n*L-3n*r,36n];
    if(L<=5n*r)return [17n*L-r,72n];
    return [65n*L+11n*r,288n];
  };
  const G=(L,r)=>L<=r?[L,3n]:L<=5n*r?[7n*L+r,24n]:[27n*L+9n*r,96n];
  function data(d,H,c,r){
    const C=new Set([...H].map(x=>x*Number(c%Z(d))%d)),res=[],E1=[],E2=[],oddmod=Z(3*d),modres=[];
    for(let a=1;a<=6*d;a+=2)if(a%3!==0&&C.has(a%d)){
      res.push(Z(a));
      if(Z(a)%3n===r%3n)E1.push(Z(a));else E2.push(Z(a));
    }
    for(let a=1;a<3*d;a++)if(a%3!==0&&C.has(a%d))modres.push(Z(a));
    A(res.length===2*H.size && E1.length===H.size && E2.length===H.size && modres.length===2*H.size,"CRT classes");
    return {C,res,E1,E2,oddmod,modres};
  }
  const prefix=(rs,period,L)=>{if(L<=0n)return 0n;const q=L/period,rem=L%period;let s=q*Z(rs.length);for(const a of rs)if(a<=rem)s++;return s};
  function counts(D,d,r,L,all=true){
    const period=Z(6*d),N=prefix(D.res,period,L),e1=prefix(D.E1,period,L>=r?(L-r)/4n:0n),e2=prefix(D.E2,period,L>=5n*r?(L-5n*r)/16n:0n);
    let B=0n,B12=0n;
    for(let v=1n,base=2n;base*L<3n*L+r;v++,base*=2n){
      if(!all&&v>2n)break;
      const pow=2n*base,iv3=pow%3n===1n?(2n*pow+1n)/3n:(pow+1n)/3n;
      const a0=mod((base-r)*iv3,pow),iv=inv(pow,D.oddmod),rs=D.modres.map(b=>a0+pow*mod((b-a0)*iv,D.oddmod));
      const lower=base*L>r?(base*L-r)/3n:0n;
      const q=prefix(rs,pow*D.oddmod,L)-prefix(rs,pow*D.oddmod,lower);
      B+=q;if(v<=2n)B12+=q;
    }
    return {N,e1,e2,B,B12};
  }
  const Uodd=(a,r)=>{let x=3n*a+r;while(x%2n===0n)x/=2n;return x};
  function capcheck(d,g,r,L,{N,e1,e2,B,B12}){
    const [fn,fd]=F(L,r),[gn,gd]=G(L,r),dd=Z(d),gg=Z(g);
    A((N-e1-e2-4n*gg)*dd*gd<=gg*gn,"total capacity envelope");
    A((N-B12-e1-e2-8n*gg)*dd*fd<=gg*fn,"internal capacity envelope");
    A(B>=B12,"exit count");
  }
  let thresholds=0,edges1=0,edges2=0,classes=0,internal=0,strictExtra=0;
  for(const d of [1,5,7,23,47]){
    const H=group(d),g=H.size;
    for(const mult of [1,5,7,11]){
      const r=Z(d*mult);
      for(const a0 of [1n,Z(d-1)]){
        const D=data(d,H,a0,r);
        for(let L=1n;L<=8n*r;L+=11n){
          const c=counts(D,d,r,L),S=[];
          for(let a=1n;a<=L;a+=2n)if(a%3n&&D.C.has(Number(a%Z(d))))S.push(a);
          const set=new Set(S),im=new Set(),inside=new Set();let E1=0n,E2=0n,B=0n,B12=0n;
          for(const a of S){
            const y=Uodd(a,r);im.add(y);if(y<=L)inside.add(y);else{B++;if(3n*a+r===2n*y||3n*a+r===4n*y)B12++}
            if(a%3n===r%3n&&4n*a+r<=L){
              const b=4n*a+r;A(set.has(b)&&Uodd(b,r)===y&&y<=L,"adjacent edge 1");E1++;
            }
            if(a%3n!==r%3n&&16n*a+5n*r<=L){
              const b=16n*a+5n*r;A(!set.has(4n*a+r)&&set.has(b)&&Uodd(b,r)===y&&y<=L,"adjacent edge 2");E2++;
            }
          }
          A(c.N===Z(S.length)&&c.e1===E1&&c.e2===E2&&c.B===B&&c.B12===B12,"CRT versus enumeration");
          A(Z(im.size)===c.N-E1-E2 && Z(inside.size)===c.N-E1-E2-B,"exact chain capacities");
          capcheck(d,g,r,L,c);
          thresholds++;edges1+=Number(E1);edges2+=Number(E2);classes+=im.size;internal+=inside.size;
          if(E2>0n||B>B12)strictExtra++;
        }
      }
    }
  }
  let rng=20261214;
  const rand=n=>{rng=(Math.imul(rng,1664525)+1013904223)>>>0;return rng%n};
  function word(k,t){const w=Array.from({length:k},(_,i)=>+(i<t));for(let i=k-1;i>0;i--){const j=rand(i+1);[w[i],w[j]]=[w[j],w[i]]}return w}
  function carry(w){let H=0n,t=0;for(let i=0;i<w.length;i++)if(w[i]){H=3n*H+(1n<<Z(i));t++}const D=(1n<<Z(w.length))-3n**Z(t),g=gcd(H,D);return {a:H/g,r:D/g,t}}
  const sampled=[];
  for(const d of divisors){
    const H=group(d),g=H.size,p2=[1%d],p3=[1%d],opts=[];
    for(let i=1;i<=120;i++){p2.push(p2[i-1]*2%d);p3.push(p3[i-1]*3%d)}
    for(let k=3;k<=120;k++)for(let t=1;10000*t<=3693*k;t++)if(p2[k]===p3[t])opts.push([k,t]);
    const stats={d,g,samples:150,cancelled:0,repeated:0,primitive:0,rank_checks:0,thresholds_with_second_edges:0,thresholds_with_exits_above_v2:0};
    for(let sample=0;sample<150;sample++){
      const [k,t]=opts[rand(opts.length)],w=word(k,t),{r,a}=carry(w);
      if(r%Z(d)){stats.cancelled++;continue}
      const D=data(d,H,a,r),seen=new Set(),odds=[];let n=a,repeated=false;
      for(const bit of w){
        A(n>0n&&Number(n%2n)===bit&&gcd(n,3n*r)===1n&&D.C.has(Number(n%Z(d))),"cycle state");
        if(seen.has(n)){repeated=true;break}seen.add(n);if(bit)odds.push(n);n=(bit?3n*n+r:n)/2n;
      }
      if(repeated){stats.repeated++;continue}
      A(n===a&&odds.length===t,"primitive cycle");
      const S=new Set(odds),im=new Set(odds.map(x=>Uodd(x,r)));
      A(im.size===t&&[...im].every(x=>S.has(x)),"successor permutation");
      odds.sort((a,b)=>a<b?-1:a>b?1:0);
      for(let i=0;i<t;i++){
        const L=odds[i],m=Z(i+1),c=counts(D,d,r,L);
        A(m<=c.N-c.e1-c.e2 && 2n*m<=Z(t)+c.N-c.e1-c.e2-c.B,"exact flow and capacity");
        capcheck(d,g,r,L,c);
        if(c.e2>0n)stats.thresholds_with_second_edges++;
        if(c.B>c.B12)stats.thresholds_with_exits_above_v2++;
        stats.rank_checks++;
      }
      stats.primitive++;
    }
    sampled.push(stats);
  }
  return {certificate:{M:Number(M),T:Number(T),R:Number(R),U:Number(U),slack:Number(slack),Q_upper_power:Number(M-slack),factors_improved_by_second_valuation:improved,block_ratios_using_x_above_5:usesSecondEdge,one_valuation_comparison_fails:true,small_scalar_seeds:1000,smallMax},
    conditional,direct:{thresholds,edges1,edges2,classes,internal,thresholds_with_second_edges_or_higher_exits:strictExtra},sampled};
}
console.log(JSON.stringify(experiment(),null,2));
