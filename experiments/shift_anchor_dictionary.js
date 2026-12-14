#!/usr/bin/env node
// Exhaustive reduced affine-shift anchor dictionary through q=10000.
function experiment(){
 const A=(x,m)=>{if(!x)throw Error(m)},pow=(a,b)=>BigInt(a)**BigInt(b),mod=(a,b)=>(a%b+b)%b;
 function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}
 function inv(a,m){let b=m,s=1n,t=0n;while(b){const q=a/b;[a,b]=[b,a-q*b];[s,t]=[t,s-q*t]}A(a===1n,"inverse");return mod(s,m)}
 function v2(n){A(n>0,"positive valuation");let a=0;while(n%2===0){n/=2;a++}return a}
 const cycles=[];let denominators=0,vertices=0,edges=0,marked=0,heterogeneous=0,positiveForwardMargin=0,negativeSteps=0,positiveSteps=0,maxRuns=0;
 for(let q=1;q<=10000;q++){
  if(q%2===0||q%3===0)continue;
  denominators++;
  const adj=new Map(),Q=BigInt(q),J=Math.ceil(q/9);
  for(let j=0;j<J;j++){
   if(gcd(j,q)!==1)continue;
   vertices++;
   const m=q-6*j,a=2+v2(q-9*j),d=pow(2,a+1),n=pow(3,a)*BigInt(m)-Q*(pow(3,a-1)-pow(2,a-1));
   if(n%d)continue;
   const z=Number(n/d);
   if(3*z<=q||z>q||(q-z)%6!==0||gcd(z,q)!==1)continue;
   adj.set(m,[z,a]);edges++;
  }
  const seen=new Set();
  for(const start of adj.keys()){
   if(seen.has(start))continue;
   const path=[],index=new Map();let y=start;
   while(adj.has(y)&&!seen.has(y)&&!index.has(y)){index.set(y,path.length);path.push(y);y=adj.get(y)[0]}
   if(index.has(y)){
    const ms=path.slice(index.get(y)),w=ms.map(m=>adj.get(m)[1]),r=w.length,S=w.reduce((a,b)=>a+b,0),k=S+r;
    marked+=r;maxRuns=Math.max(maxRuns,r);
    A(r<=J,"distinct cycle vertices");
    let cap=2*J;for(let h=1;2**h<=q;h++)cap+=Math.ceil(J/2**h);
    A(S<=cap,"odd count bound");
    for(let d=1;d<r;d++)if(r%d===0)A(w.some((a,i)=>a!==w[i%d]),"primitive word");
    let N=1n,D=1n,c=0n;
    for(const a of w){c=pow(3,a)*c+(pow(3,a-1)-pow(2,a-1))*D;N*=pow(3,a);D*=pow(2,a+1)}
    const m=BigInt(ms[0]);A(Q*c===(N-D)*m&&gcd(Q,m)===1n,"reduced fixed point");
    let z=Q-6n*m;
    for(let i=0;i<r;i++){
     A(z===Q-6n*BigInt(ms[i]),"negative cycle start");
     for(let j=0;j<w[i];j++){A(z%2n!==0n,"negative odd");z=(3n*z+Q)/2n;negativeSteps++}
     A(z%2n===0n,"negative even");z/=2n;negativeSteps++;
    }
    A(z===Q-6n*m,"negative return");
    const x=mod(-m*inv(Q,D),D)||D;
    z=6n*x+1n;
    for(const a of w){for(let j=0;j<a;j++){A(z%2n===1n,"positive odd");z=(3n*z+1n)/2n;positiveSteps++}A(z%2n===0n,"positive even");z/=2n;positiveSteps++;A(z%6n===1n,"positive normalized endpoint")}
    A(Q*((z-1n)/6n)+m===N*((Q*x+m)/D),"anchor replay");
    const het=new Set(w).size>1;
    if(het){heterogeneous++;if(Q<D)positiveForwardMargin++}
    cycles.push({q,m:ms[0],labels:w,oddCount:S,shortenedLength:k,D:D.toString(),N:N.toString(),leastPositiveStart:x.toString(),forwardMargin:Q<D});
   }
   for(const m of path)seen.add(m);
  }
 }
 A(cycles.length===18&&heterogeneous===11&&maxRuns===4&&positiveForwardMargin===3,"independent Python census agreement");
 return {denominators,vertices,edges,cycles:cycles.length,marked,heterogeneous,positiveForwardMargin,maxRuns,negativeSteps,positiveSteps,records:cycles};
}
console.log(JSON.stringify(experiment(),null,2));
