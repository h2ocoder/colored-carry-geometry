// Exact finite checks for stability of the mechanical extremum.
function check(){
 const A=(b,m)=>{if(!b)throw Error(m)},p2=n=>1n<<BigInt(n),p3=n=>3n**BigInt(n),abs=x=>x<0n?-x:x;
 const gcd=(a,b)=>{while(b)[a,b]=[b,a%b];return a},sum=w=>w.reduce((a,b)=>a+b,0),carry=w=>w.reduce((h,b,i)=>b?3n*h+p2(i):h,0n);
 let words=0,skipped=0,order=0,loss=0,goodCaps=0,rotations=0,pairs=0,eligible=0,certificates=0,excluded=0,maxN=0,near=0,defectExample=null,better=0;
 function test(input){
  let n=input.length,s=sum(input),D=p2(n)-p3(s);if(s===0||D<=0n)return;
  if(Array.from({length:n-1},(_,i)=>i+1).some(d=>n%d===0&&input.every((a,i)=>a===input[i%d]))){skipped++;return}
  words++;maxN=Math.max(maxN,n);if(2n*D<=p2(n))near++;
  let t=0,S=0,min=0;for(let i=0;i<n;i++){S+=input[i];let z=n*S-s*(i+1);if(z<min){min=z;t=(i+1)%n}}
  let w=input.slice(t).concat(input.slice(0,t)),v=Array.from({length:n},(_,i)=>Math.ceil((i+1)*s/n)-Math.ceil(i*s/n));
  let J=w.map((a,i)=>a?i:-1).filter(i=>i>=0),K=v.map((a,i)=>a?i:-1).filter(i=>i>=0),m=0,U=new Set();
  for(let k=0;k<s;k++){A(K[k]===Math.floor(k*n/s)&&J[k]<=K[k],"ordered positions");order++;if(J[k]===K[k])U.add(J[k]);else m++}
  let H=carry(w),H0=H,F=carry(v),G=gcd(H,D),Q=D/G,hs=[],cap=BigInt(s)*p2(n);
  A(H<=F&&4n*(F-H)>=BigInt(m)*p3(s-1),"extremal stability");loss++;
  for(let i=0;i<n;i++){hs.push(H);A(gcd(H,D)===G,"rotation gcd");if(U.has(i)){A(H<=cap,"anchored cap");goodCaps++}H=(p3(w[i])*H+BigInt(w[i])*D)/2n;rotations++}
  A(H===H0&&new Set(hs.map(String)).size===n,"primitive distinct");
  A(hs.reduce((a,b)=>a<b?a:b)<=F&&4n*(F-hs.reduce((a,b)=>a<b?a:b))>=BigInt(m)*p3(s-1),"cycle minimum stability");
  let g=Number(gcd(BigInt(n),BigInt(s))),d=g>1?n/g:Array.from({length:n-1},(_,i)=>i+1).find(i=>s*i%n===1);
  let r=0,M=0,R=0,B=[];for(let i=0;i<n;i++){r+=+(w[i]!==v[i]);M+=+(w[i]!==w[(i+d)%n]);R+=+(v[i]!==v[(i+d)%n]);if(U.has(i)&&U.has((i+d)%n))B.push(i)}
  A(r<=2*m&&M>0&&M<=2*r+R&&R===(g>1?0:2)&&B.length>=s-2*m-R/2,"anchors and mismatch budget");
  if(r===2&&m>=5&&!defectExample)defectExample={n,s,w:w.join(""),v:v.join(""),m,r};
  if(s-2*m-2>=0){
   eligible++;
   const ell=Math.floor((s-2*m-2)/M);let best=-1;
   for(const i of B){let l=0;while(w[(i+l)%n]===w[(i+l+d)%n])l++;const diff=abs(hs[i]-hs[(i+d)%n]);A(diff>0n&&diff<cap&&diff%(G*p2(l))===0n,"anchored agreement divisibility");pairs++;best=Math.max(best,l)}
   A(best>=ell&&G*p2(ell)<cap&&Q*cap>D*p2(ell),"anchored certificate");certificates++;
   if(D*p2(ell)>=cap){A(Q>1n,"exclusion");excluded++}
   // compare exact lower bounds on Q against prior global discrepancy bound
   let S=0,hi=0;for(let i=0;i<n;i++){S+=w[i];hi=Math.max(hi,n*S-s*(i+1))}
   let b=Math.ceil(hi/n),old=0;
   for(let i=0;i<n;i++)if(w[i]!==w[(i+d)%n]){let l=0;while(w[(i+1+l)%n]===w[(i+1+l+d)%n])l++;old=Math.max(old,l)}
   if(p2(best)*p3(Math.max(0,b-1))>p2(old))better++;
  }
 }
 for(let n=2;n<=13;n++)for(let z=1;z<(1<<n)-1;z++)test(Array.from({length:n},(_,i)=>(z>>i)&1));
 let rng=193701;function rnd(k){rng=(Math.imul(rng,1664525)+1013904223)>>>0;return (rng>>>8)%k}
 for(let n of [17,31,65,97,128,257,485,512,1024,2048])for(let t=0;t<32;t++){
  let s=t%2?Math.floor(n*.6309):Math.floor(n*(.35+.27*rnd(1000)/1000)),w=Array.from({length:n},(_,i)=>Math.ceil((i+1)*s/n)-Math.ceil(i*s/n));
  for(let j=0;j<t%8;j++){let a=rnd(n),b=rnd(n);if(w[a]===w[b])b=w.findIndex(x=>x!==w[a]);[w[a],w[b]]=[w[b],w[a]]}
  test(w)
 }
 return {words,nonprimitive_skipped:skipped,ordered_position_checks:order,loss_checks:loss,anchored_carry_caps:goodCaps,rotation_checks:rotations,anchored_agreement_checks:pairs,eligible,certificates,exact_exclusions:excluded,max_length:maxN,near_resonant_words:near,anchored_best_improves_global_bound:better,small_hamming_large_index_displacement:defectExample};
}
console.log(JSON.stringify(check(),null,2));
