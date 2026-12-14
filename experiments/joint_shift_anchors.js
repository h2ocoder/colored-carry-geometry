#!/usr/bin/env node
// Exact CRT and orbit checks for joint reduced-shift anchors.
function experiment(){
 const assert=(b,m)=>{if(!b)throw Error(m)},mod=(a,m)=>(a%m+m)%m,pow=(a,n)=>a**BigInt(n);
 function gcd(a,b){while(b)[a,b]=[b,a%b];return a<0n?-a:a}
 function inv(a,m){let s=0n,t=1n,x=m,y=mod(a,m);while(y){let d=x/y;[x,y]=[y,x-d*y];[s,t]=[t,s-d*t]}assert(x===1n,"inverse");return mod(s,m)}
 function motif(w){let N=1n,D=1n,c=0n;for(const a of w){c=pow(3n,a)*c+D*(pow(3n,a-1)-pow(2n,a-1));N*=pow(3n,a);D*=pow(2n,a+1)}let L=N-D;if(L<0n){assert(c===0n,"contraction");return {w,N,D,m:0n,q:1n}}let g=gcd(L,c);return {w,N,D,m:c/g,q:L/g}}
 function apply(x,w,t){for(let j=0;j<t;j++)for(const a of w){let n=6n*x+1n;for(let i=0;i<a;i++){assert(n%2n===1n,"odd");n=(3n*n+1n)/2n;oddSteps++}assert(n%2n===0n,"even");n/=2n;assert(n%6n===1n,"minimum");x=(n-1n)/6n;runChecks++}return x}
 let runChecks=0,oddSteps=0,checks=0,shiftEqual=0,distinct=0,adjusted=0,violations=0,largestViolation=null,best=null;const motifs=[[1],[2],[3],[4],[5],[2,3],[3,2],[2,4,3],[3,3,2]].map(motif);
 for(const A of motifs)for(const B of motifs)for(let t=1;t<=16;t++)for(let u=1;u<=16;u++){
  const U=pow(A.N,t),V=pow(B.D,u),P=U*V,r=mod(-A.m*inv(A.q,U),U),s=mod(-B.m*inv(B.q,V),V);
  let y=r+U*mod((s-r)*inv(U,V),V);if(y===0n)y=P;
  function back(y){const a=pow(A.D,t)*(A.q*y+A.m)/U-A.m;assert(a%A.q===0n,"left quotient");return a/A.q}
  let x=back(y);if(x<=0n){y+=P;x=back(y);adjusted++}assert(x>0n,"positive");
  const qz=pow(B.N,u)*(B.q*y+B.m)/V-B.m;assert(qz%B.q===0n,"right quotient");const z=qz/B.q;assert(z>0n,"positive right");
  assert((A.q*y+A.m)%U===0n&&(B.q*y+B.m)%V===0n,"anchor");
  assert(apply(x,A.w,t)===y&&apply(y,B.w,u)===z,"actual orbit");
  const eq=A.m*B.q===B.m*A.q;if(eq){shiftEqual++;assert((A.q*y+A.m)%P===0n,"common shift product")}else distinct++;
  const item={left:A.w,right:B.w,t,u,x:x.toString(),y:y.toString(),z:z.toString(),product:P.toString(),sameShift:eq};
  if(!eq&&(!best||P*best.y>best.P*y))best={P,y,item};
  if(!eq&&P**4n>y**5n){violations++;if(!largestViolation||y>largestViolation.y)largestViolation={y,item}}
  checks++;
 }
 return {checks,shiftEqual,distinct,adjusted,runChecks,oddSteps,quarterExponentViolations:violations,largestQuarterExponentViolation:largestViolation?.item,largestProductToHeightRatio:best?.item};
}
console.log(JSON.stringify(experiment(),null,2));
