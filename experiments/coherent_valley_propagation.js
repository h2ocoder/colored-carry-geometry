#!/usr/bin/env node
// Coherent valley propagation, two-cluster certificate and external-size bound.
function experiment(){
 const assert=(b,m)=>{if(!b)throw Error(m)},P2=n=>1n<<BigInt(n),P3=n=>3n**BigInt(n),ceil=(a,b)=>(a+b-1n)/b;
 assert(P3(12)>P2(19),"frequency");
 assert(P3(300)*5n>2n*P2(300)*3600n**14n,"two-cluster cutoff");
 assert(4n**80n<3n**101n,"rational logarithm bound");
 let Cn=0n,Cd=1n;for(let i=0;i<71;i++){Cn=101n*Cn+80n*Cd;Cd*=80n}
 assert(Cn<59000000n*Cd,"geometric constant");
 const s0=137500000000n;
 assert(2n*s0<P2(39)&&10n*s0>3852n*6n*59000000n,"external-size constants");
 assert(s0>84n*59000000n,"monotonicity");
 // e^0.7 > 2, e^3 > 71/5, e < 3 via standard series bounds.
 assert(1000n+700n+245n+57n>2000n,"log2 < .7");
 assert(1n+3n+9n/2n+27n/6n+81n/24n>71n/5n,"log(71/5)<3");
 let pairs=0,positive=0; const survivors=[], seeds=new Set();
 for(let s=6;s<1800;s++){
  const N=P3(s);
  for(let k=s+4;k<=2*s-2;k++){
   pairs++;
   const D=P2(k),E=D-N;if(E<=0n)continue;positive++;
   const U=Math.max(2,2*k-3*s),L=ceil(5n*P3(U),P2(U));
   if(N*(L+1n)**2n<=D*L*L)continue;
   let lo=0n,hi=3n*N/E+1n;
   while(hi-lo>1n){const m=(lo+hi)/2n;if(E*m*m<N*(2n*m+1n))lo=m;else hi=m}
   assert(lo>=L,"nonempty");
   for(let y=L;y<=lo;y++)seeds.add((6n*y+1n).toString());
   survivors.push({s,k,U,L:Number(L),upper:Number(lo)});
  }
 }
 let steps=0,maxSteps=0;
 for(const n of seeds){let x=BigInt(n),i=0;while(x!==1n&&i<10000){x=x%2n===0n?x/2n:(3n*x+1n)/2n;i++}assert(x===1n,"seed failed to reach 1");steps+=i;maxSteps=Math.max(maxSteps,i)}
 // Actual finite single-even segments. A complete run is accepted only when the following odd input exists after exactly one even.
 function run(x){
  let n=6n*x+1n,a=0;while(n%2n===1n){n=(3n*n+1n)/2n;a++}
  n/=2n;if(n%2n===0n)return null;
  assert(n%6n===1n,"normalized endpoint");
  return {a,x:(n-1n)/6n}
 }
 let runChecks=0,valleyChecks=0,propagationChecks=0,maxValleys=0;
 for(let seed=1;seed<=100000;seed++){
  let x=BigInt(seed),u=0,seenExpand=false,valleys=[];
  for(let j=0;j<128;j++){
   const z=run(x);if(!z)break;runChecks++;
   if(z.a>=2){
    assert(x%2n===1n&&z.x%3n===2n,"expanding residue");
    if(u&&seenExpand){
     const q=x/P3(u);assert(x%P3(u)===0n&&q%6n===5n,"exact contraction valley");valleyChecks++;
     // Each earlier valley propagates by ignoring intervening expansions.
     let sum=u;
     for(let i=valleys.length-1;i>=0;i--){const v=valleys[i];assert(x*4n**BigInt(sum)>=5n*P3(v.u+sum),"propagated floor");propagationChecks++;sum+=v.u}
     valleys.push({u,x});maxValleys=Math.max(maxValleys,valleys.length)
    }
    u=0;seenExpand=true;
   }else{assert(4n*z.x===3n*x,"homogeneous");u++}
   x=z.x;
  }
 }
 // Exhaustive short compositions: rational floor propagation and its backwards-sum consequence.
 let compositionChecks=0;
 function visit(us,b){
  if(us.length===b){
   let total=us.reduce((a,b)=>a+b,0),sum=0,loN=0n,loD=1n;
   for(let i=b-1;i>=0;i--){const n=5n*P3(us[i]+sum),d=4n**BigInt(sum);if(n*loD>loN*d){loN=n;loD=d}sum+=us[i]}
   // Using log_3(4/3)<1/3 gives C_b <= sum(4/3)^j. Verify exact geometric power.
   let cn=0,cd=1;for(let j=0;j<b;j++){cn=4*cn+3*cd;cd*=3}
   // For large powers use loN/5loD >= 3^(U/C), checked with conservative integer exponent floor.
   const e=Math.floor(total*cd/cn);
   assert(loN>=5n*loD*P3(e),"global geometric bound");
   if(b===2)assert(loN*P2(total)>=5n*loD*P3(total),"two-cluster bound");
   compositionChecks++;return;
  }
  for(let u=1;u<=7;u++)visit(us.concat(u),b)
 }
 for(let b=1;b<=5;b++)visit([],b);
 return {pairs,positive,survivors,uniqueSeeds:seeds.size,steps,maxSteps,runChecks,valleyChecks,propagationChecks,maxValleys,compositionChecks,externalCertificate:{s0:s0.toString(),excludedClusters:71,C_upper:59000000}};
}
console.log(JSON.stringify(experiment(),null,2));
