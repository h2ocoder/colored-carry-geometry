// Exact finite checks of deterministic near-mechanical denominator bounds.
function check(){
const A=(x,m)=>{if(!x)throw Error(m)},abs=x=>x<0n?-x:x,gcd=(x,y)=>{x=abs(x);y=abs(y);while(y)[x,y]=[y,x%y];return x},P2=i=>1n<<BigInt(i),P3=i=>3n**BigInt(i),sum=w=>w.reduce((a,b)=>a+b,0);
const carry=w=>w.reduce((H,b,j)=>b?3n*H+P2(j):H,0n);
const mech=(n,s,i)=>Array.from({length:n},(_,j)=>Math.floor(((j+1)*s+i)/n)-Math.floor((j*s+i)/n));
let words=0,skipped=0,rotationChecks=0,matchChecks=0,endpointChecks=0,denominatorChecks=0,large=0,noncoprime=0,partial=null,maxN=0,smallDefects=0,excluded=0,balanced=0;
function test(w,v){
 const n=w.length,s=sum(w),D=P2(n)-P3(s);if(!s||D<=0n)return;
 if(Array.from({length:n-1},(_,j)=>j+1).some(d=>n%d===0&&w.every((a,j)=>a===w[j%d]))){skipped++;return}
 A(sum(v)===s,"reference clocks");words++;maxN=Math.max(maxN,n);
 const c=Number(gcd(BigInt(n),BigInt(s))),d=c>1?n/c:Array.from({length:n-1},(_,j)=>j+1).find(d=>s*d%n===1);
 if(c>1)noncoprime++;
 let refM=0,M=0,r=0,S=0,lo=0,hi=0;
 for(let i=0;i<n;i++){r+=+(w[i]!==v[i]);refM+=+(v[i]!==v[(i+d)%n]);M+=+(w[i]!==w[(i+d)%n]);S+=w[i];let z=n*S-s*(i+1);lo=Math.min(lo,z);hi=Math.max(hi,z)}
 const b=Math.ceil((hi-lo)/n);
 A(refM===(c>1?0:2)&&M>0&&M<=2*r+refM&&r%2===0&&b<=1+r/2,"defect geometry");
 if(!r)balanced++;
 let H=carry(w),G=gcd(H,D),Q=D/G,hs=[],cap=BigInt(s)*P2(n)*P3(b-1);
 for(let i=0;i<n;i++){A(H>0n&&H<=cap&&gcd(H,D)===G,"rotation cap");hs.push(H);let next=P3(w[i])*H+BigInt(w[i])*D;A(next%2n===0n,"rotate integral");H=next/2n;rotationChecks++}
 A(H===hs[0]&&new Set(hs.map(String)).size===n,"primitive distinct carry");
 let best=0;
 for(let i=0;i<n;i++)if(w[i]!==w[(i+d)%n]){
   let j=(i+1)%n,l=0,k=0;while(w[(j+l)%n]===w[(j+l+d)%n]){k+=w[(j+l)%n];l++}
   best=Math.max(best,l);let diff=abs(hs[j]-hs[(j+d)%n]),end=abs(hs[(j+l)%n]-hs[(j+l+d)%n]);
   A(diff>0n&&diff%(G*P2(l))===0n&&diff<cap,"dyadic paid gap");matchChecks++;
   A(end>0n&&end%(G*P3(k))===0n&&P2(l)*end===P3(k)*diff,"ternary endpoint");endpointChecks++;
 }
 A(M*(best+1)>=n&&G*P2(best)<cap&&Q*cap>D*P2(best),"denominator bound");denominatorChecks++;
 if(D*P2(best)>=cap){A(Q>1n,"integrality exclusion");excluded++}
 if(r<=2){smallDefects++;if(G>1n&&r>0&&!partial)partial={n,s,w:w.join(""),reference:v.join(""),r,b,M,best,D:String(D),G:String(G),Q:String(Q)}}
 if(n>=128)large++;
}
for(let n=2;n<=13;n++)for(let z=1;z<(1<<n)-1;z++){let w=Array.from({length:n},(_,i)=>(z>>i)&1),s=sum(w);test(w,mech(n,s,0))}
let rng=27816431;function rnd(k){rng=(Math.imul(rng,1664525)+1013904223)>>>0;return (rng>>>8)%k}
for(let n of [17,31,65,97,128,257,485,512,1024,2048])for(let t=0;t<24;t++){
 let s=t%3===0?Math.floor(n*0.6309):Math.max(1,Math.floor(n*(0.35+0.27*rnd(1000)/1000))),v=mech(n,s,rnd(n)),w=v.slice();
 let k=t%8;for(let j=0;j<k;j++){let a=rnd(n),b=rnd(n);if(w[a]===w[b]){b=w.findIndex(x=>x!==w[a]);} [w[a],w[b]]=[w[b],w[a]]}
 test(w,v)
}
A(partial!==null,"partial cancellation counterexample missing");
return {primitive_positive_words:words,nonprimitive_skipped:skipped,rotation_checks:rotationChecks,dyadic_gap_checks:matchChecks,ternary_endpoint_checks:endpointChecks,denominator_checks:denominatorChecks,positive_clock_noncoprime_words:noncoprime,large_words:large,max_length:maxN,reference_distance_at_most_two:smallDefects,exact_bound_excludes_integrality:excluded,balanced_reference_words:balanced,partial_cancellation_example:partial}
}
console.log(JSON.stringify(check(),null,2));
