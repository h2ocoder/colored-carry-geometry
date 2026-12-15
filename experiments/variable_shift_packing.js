// Run: node experiments/variable_shift_packing.js
// Exact integer checks; finite evidence, not proof of the asymptotic bound.
function variableAnchorExperiment() {
  const assert=(c,m)=>{if(!c)throw Error(m)};
  const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a};
  const mod=(a,m)=>(a%m+m)%m;
  const inv=(a,m)=>{let x=0n,y=1n,b=m;a=mod(a,m);while(a){let k=b/a;[b,a]=[a,b%a];[x,y]=[y,x-k*y]}assert(b===1n,"inverse");return mod(x,m)};
  const abs=a=>a<0n?-a:a;
  const motifs=[];
  function add(labels){let N=1n,D=1n,c=0n;for(const a of labels){let n=3n**BigInt(a),d=2n**BigInt(a+1),e=3n**BigInt(a-1)-2n**BigInt(a-1);c=n*c+e*D;N*=n;D*=d}let L=N-D,g=gcd(c,L);let m=c/g,q=L/g;assert(m*3n>q&&m<=q&&gcd(m*q,6n)===1n,"shift");motifs.push({labels,N,D,m,q})}
  for(let a=2;a<=5;a++){add([a]);for(let b=2;b<=5;b++){add([a,b]);for(let c=2;c<=5;c++)add([a,b,c])}}
  const A={labels:[1],N:3n,D:4n,m:0n,q:1n};
  function advance(x,M,t){for(let j=0;j<t;j++)for(const a of M.labels){let n=6n*x+1n;for(let i=0;i<a;i++){assert(n%2n===1n,"odd");n=(3n*n+1n)/2n}assert(n%2n===0n,"even");n/=2n;assert(n%6n===1n&&n>0n,"normalized");x=(n-1n)/6n;steps+=a+1;}return x}
  let steps=0,interfaces=0,detChecks=0,packingChecks=0,nonvacuous=0,duplicateClasses=0,distinctValuesCollision=0;
  const shells=new Map(), classes=new Map();
  function build(I,J,t,u,M,peak){
    let U=I.N**BigInt(t),V=J.D**BigInt(u);
    let a=mod(-I.m*inv(I.q,U),U),b=mod(-J.m*inv(J.q,V),V);
    let y=a+U*mod((b-a)*inv(U,V),V);if(!y)y=U*V;
    const reconstruct=()=>{let X=I.D**BigInt(t)*((I.q*y+I.m)/U)-I.m,Z=J.N**BigInt(u)*((J.q*y+J.m)/V)-J.m;assert(X%I.q===0n&&Z%J.q===0n,"integrality");return [X/I.q,Z/J.q]};
    let [x,z]=reconstruct();while(x<=0n||z<=0n){y+=U*V;[x,z]=reconstruct()}
    assert(advance(x,I,t)===y&&advance(y,J,u)===z,"trajectory");
    let num=peak?-M.q*y-M.m:M.q*y,den=M.m,g=gcd(num,den);num/=g;den/=g;
    assert(num%U===0n&&(num+den)%V===0n&&gcd(den,6n)===1n,"transport");
    let p={num,den,U,V,y,peak,labels:M.labels.join(",")},key=num+"/"+den;
    let H=1n<<BigInt(y.toString(2).length-1);
    if(!shells.has(H))shells.set(H,new Map());
    let s=shells.get(H),old=s.get(key);if(!old||old.U*old.V<U*V)s.set(key,p);
    let values=classes.get(key);if(!values){values=new Set();classes.set(key,values)}values.add(y.toString());
    interfaces++;
  }
  for(const M of motifs)for(let t=1;t<=8;t++)for(let u=1;u<=8;u++){build(A,M,t,u,M,false);build(M,A,t,u,M,true)}
  for(const values of classes.values())if(values.size>1){duplicateClasses++;distinctValuesCollision=Math.max(distinctValuesCollision,values.size)}
  function pair(p,q,R){
    let d=abs(p.num*q.den-q.num*p.den);
    let u=p.U<q.U?p.U:q.U,v=p.V<q.V?p.V:q.V;
    assert(d>0n&&d% (u*v)===0n&&d<R*p.den*q.den,"determinant");detChecks++;
  }
  function pack(points,R,B){
    const high=points.filter(p=>p.U*p.V>R*B*B).sort((p,q)=>p.U<q.U?-1:p.U>q.U?1:0);
    if(!high.length)return;
    if(high.length>1)nonvacuous++;
    let lhs=1n,den=1n;for(let i=0;i<high.length;i++){
      let p=high[i];lhs*=p.U*p.V;den*=p.den*p.den;
      if(i){let q=high[i-1];pair(q,p,R);assert(q.U<p.U&&q.V>p.V,"antichain");assert((q.num*p.den-p.num*q.den)%(q.U*p.V)===0n,"adjacent")}
    }
    let first=high[0],last=high.at(-1),h=BigInt(high.length);
    assert(lhs*last.den*first.den<=den*R**(h-1n)*last.U*first.V,"weighted packing");packingChecks++;
  }
  for(const [H,s] of shells){let points=[...s.values()],B=points.reduce((b,p)=>p.den>b?p.den:b,1n),R=14n*H;for(let i=1;i<points.length;i++)pair(points[i-1],points[i],R);pack(points,R,B)}
  // Exhaust a separate integer-anchor model in short intervals.  These
  // are the b=1 special case, with maximal valuations and strict intervals.
  function power(a,p){let v=1n;while(a%(v*p)===0n)v*=p;return v}
  for(let start=1n;start<=4096n;start+=1n)for(const R of [2n,4n,8n,16n,32n]){
    let points=[];for(let a=start;a<start+R;a++)points.push({num:a,den:1n,U:power(a,3n),V:power(a+1n,2n)});
    pack(points,R,1n)
  }
  // Explicit collision across two different motif shifts with the same
  // rational coordinate.  r=0 mod 33 and r=-1 mod 16.
  let r=33n*mod(-inv(33n,16n),16n);let y1=r,y2=5n*r/11n;
  assert(y1!==y2&&r%3n===0n&&(r+1n)%16n===0n,"collision CRT");
  assert(advance(4n*y1/3n,A,1)===y1&&advance(y1,motifs.find(m=>m.labels.join(",")==="2"),1)>0n,"collision B");
  assert(advance(4n*y2/3n,A,1)===y2&&advance(y2,motifs.find(m=>m.labels.join(",")==="3"),1)>0n,"collision C3");
  return {motifs:motifs.length,interfaces,shortenedSteps:steps,shells:shells.size,detChecks,packingChecks,nonvacuous,duplicateClasses,maxDistinctValuesInClass:distinctValuesCollision,collision:{r:String(r),valleyB:String(y1),valleyC3:String(y2)},failures:0};
}
console.log(JSON.stringify(variableAnchorExperiment(), null, 2));
