#!/usr/bin/env node
// Exact finite checks for the single contraction-cluster exclusion.
function experiment(){
 const assert=(b,m)=>{if(!b)throw Error(m)},p2=n=>1n<<BigInt(n),p3=n=>3n**BigInt(n);
 assert(p3(12)>p2(19),"frequency constant");
 assert(p3(100)>1200n**14n,"cutoff constant");
 let pairs=0,positiveDeficits=0,endpointChecks=0,steps=0;
 const survivors=[],seeds=new Map();
 for(let s=3;s<600;s++){
  const N=p3(s);
  for(let k=s+2;k<2*s;k++){
   pairs++;
   const E=p2(k)-N;if(E<=0n)continue;
   positiveDeficits++;
   const u=Math.max(1,2*k-3*s),floor=p3(u);
   if(E*floor>=N)continue;
   const upper=(N-1n)/E;
   survivors.push({s,k,u_min:u,x_max:Number(upper)});
   for(let x=floor;x<=upper;x+=floor){
    endpointChecks++;
    const n=6n*x+1n;
    if(!seeds.has(n.toString()))seeds.set(n.toString(),n);
   }
  }
 }
 const tested=[];
 for(const n of seeds.values()){
  let x=n,i=0;while(x!==1n&&i<10000){x=x%2n===0n?x/2n:(3n*x+1n)/2n;i++}
  assert(x===1n,"candidate did not reach 1");steps+=i;tested.push({n:Number(n),steps:i});
 }
 let normalizedChecks=0;
 for(let x=0n;x<=10000n;x++){
  let n=6n*x+1n,a=0;
  while(n%2n===1n){n=(3n*n+1n)/2n;a++;assert(a<1000,"odd run guard")}
  n/=2n;if(n%2n===0n)continue;
  assert(n%6n===1n,"normalized endpoint");
  const y=(n-1n)/6n,C=p3(a-1)-p2(a-1);
  assert(p2(a+1)*y===p3(a)*x+C,"normalized run formula");
  if(a===1)assert(C===0n,"A homogeneous");
  else assert(C>0n&&C<=p3(a)-p2(a+1),"expanding fixed shift");
  normalizedChecks++;
 }
 let compositionChecks=0;
 function visit(depth,A,B,C){
  if(depth>0){assert(C>0n&&C<=A-B,"composed shift");compositionChecks++}
  if(depth===5)return;
  for(let a=2;a<=5;a++)visit(depth+1,p3(a)*A,p2(a+1)*B,p3(a)*C+(p3(a-1)-p2(a-1))*B);
 }
 visit(0,1n,1n,0n);
 return {pairs,positiveDeficits,survivors,endpointChecks,uniqueSeeds:tested,steps,normalizedChecks,compositionChecks};
}
console.log(JSON.stringify(experiment(),null,2));
