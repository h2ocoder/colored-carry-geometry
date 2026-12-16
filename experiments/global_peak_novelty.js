function experiment(){
 const assert=(v,msg)=>{if(!v)throw Error(msg)};
 const C={paths:0,arcs:0,steps:0,primeLayers:0,markedGaps:0,layerChecks:0,dyadicChecks:0,mersenneGcdChecks:0,pooledNoveltyChecks:0,expandingWitnesses:0,cyclicChecks:0,largestWitnessBits:0};
 const ps=[2n,3n,5n,7n,11n,13n,17n,19n,23n,29n,31n];
 const gcd=(a,b)=>{while(b){let r=a%b;a=b;b=r}return a};
 const step=x=>x%2n?(3n*x+1n)/2n:x/2n;
 const b=x=>BigInt(x.toString(2).length);
 const power=(x,p)=>{let z=1n;while(x%p===0n){x/=p;z*=p}return z};
 function arcs(seed,limit){
   let x=seed,prev=0n,peaks=[],t=[];
   for(let i=0;i<=limit;i++){
     if(x%2n===0n&&prev%2n===1n){peaks.push(x+1n);t.push(i)}
     if(x===1n)break;
     prev=x;x=step(x);
   }
   return {peaks,t:t.map(v=>v-t[0])};
 }
 function check(X,t,cyclic=false){
   const K=X.length-1;if(K<1)return;
   const N=BigInt(t[K]),K1=BigInt(K),H=X.slice(0,K).map(b),A=H.reduce((a,c)=>a+c,0n),H0=cyclic?0n:H[0];
   C.paths++;C.arcs+=K;C.steps+=Number(N);
   let Q=1n,J=0n;while(Q*N<A&&J<8n){Q*=2n;J++}
   const powers=ps.map(p=>X.map(x=>power(x,p)));
   const rank=ps.map((p,j)=>({j,c:powers[j].slice(0,K).filter(v=>v>1n).length})).sort((a,c)=>c.c-a.c||a.j-c.j);
   const sel=[...new Set([0,1,...rank.slice(0,4).map(o=>o.j)])];
   for(const j of sel){
     const vp=powers[j],exponents=Array(K).fill(1n);let W=A;
     for(let q=2n;q<=Q;q*=2n){
       let marks=[],sum=0n;
       for(let i=0;i<K;i++)if(vp[i]**q>=X[i]){marks.push(i);sum+=H[i];exponents[i]+=Q/q}
       C.primeLayers++;
       function gap(i,j,g){assert(5n*(H[j]-1n)<(8n*q+3n)*BigInt(g),"backward marked gap");C.markedGaps++}
       for(let l=1;l<marks.length;l++)gap(marks[l-1],marks[l],t[marks[l]]-t[marks[l-1]]);
       if(cyclic&&marks.length)gap(marks.at(-1),marks[0],Number(N)+t[marks[0]]-t[marks.at(-1)]);
       if(!cyclic&&marks.length)assert(5n*(H[marks[0]]-H[0]-1n)<=3n*BigInt(t[marks[0]]),"initial height");
       assert(5n*sum<=5n*(H0+K1)+(8n*q+3n)*N,"layer sum");
       W+=(Q/q)*sum; C.layerChecks++;
     }
     for(let i=0;i<K;i++){assert(vp[i]**Q<=X[i]**exponents[i],"dyadic mass");C.dyadicChecks++}
     assert(5n*(W-A)<=(Q-1n)*(5n*(H0+K1)+3n*N)+8n*Q*N*J,"pooled layers");
   }
   const rough=X.map((x,i)=>{for(const j of sel)x/=powers[j][i];return x});
   let E=0n,G=1n,V=1n,P=1n;
   for(let i=0;i<K;i++){
     let x=X[i]-1n,h=0n;
     while(x%2n===0n){x/=2n;h++}
     let d=BigInt(t[i+1]-t[i])-h;
     assert(d>=1n,"complete arc");
     assert((2n**(h+d))*X[i+1]===3n**d*(X[i]+2n**h-1n),"peak identity");
     let g=gcd(rough[i],rough[i+1]),z=gcd(X[i],2n**h-1n);
     for(const j of sel)z/=power(z,ps[j]);
     assert(g===z,"exact shared rough divisor");
     E+=h;G*=g;V*=rough[i]*rough[i+1]/(g*g);P*=rough[i];
     C.mersenneGcdChecks++;
   }
   assert(G<2n**E,"even budget");
   assert(V*G*G*rough[0]===P*P*rough[K],"exact product novelty");
   assert(V*(2n**(2n*E))*rough[0]>=P*P,"pooled lower bound");
   C.pooledNoveltyChecks++;
   if(cyclic)C.cyclicChecks++;
 }
 for(let x=1n;x<=1500n;x++){let a=arcs(x,1000);check(a.peaks,a.t)}
 let z=123456789n,mask=(1n<<192n)-1n;
 for(let i=0;i<48;i++){z=(z*6364136223846793005n+1442695040888963407n)&mask;let a=arcs(z|(1n<<191n),350);check(a.peaks,a.t)}
 check([3n,3n],[0,2],true);
 for(let K of [4,8,16,32,64])for(let extra of [0,16,64]){
   let u=27n*(2n**BigInt(extra+1)),X=[],t=[];
   for(let i=0;i<=K;i++){X.push(9n**BigInt(i)*8n**BigInt(K-i)*u-9n);t.push(3*i)}
   for(let i=0;i<K;i++){
     let x=X[i]-1n;assert(x%4n===2n&&x%3n===2n,"actual incoming peak");
     x=step(x);assert(x%2n===1n);x=step(x);assert(x%2n===1n);x=step(x);assert(x===X[i+1]-1n&&x%2n===0n);
     assert(X[i]%27n===18n,"exact 3 valuation");
   }
   check(X,t);C.expandingWitnesses++;C.largestWitnessBits=Math.max(C.largestWitnessBits,Number(b(X.at(-1))));
 }
 return C;
}
console.log(JSON.stringify(experiment(),null,2));
