"use strict";
// Exact CRT and direct shortcut-orbit checks, no floating point.
function experiment(){
 const assert=(b,msg)=>{if(!b)throw Error(msg)};
 const pow=(n,p)=>{let r=1n;while(n%p===0n){n/=p;r*=p}return r};
 const mod=(a,m)=>(a%m+m)%m;
 function inv(a,m){let r=m,s=0n,t=1n;while(a){let k=r/a;[r,a]=[a,r%a];[s,t]=[t,s-k*t]}assert(r===1n,"inverse");return mod(s,m)}
 let stats={bins:0,crtPairs:0,exceptionalPoints:0,restrictedPoints:0,quarterExceptions:0,restrictedQuarterExceptions:0,scanValues:0,actualRuns:0,maxRestrictedQuarterPerBin:0,maxQuarterPerBin:0,maxRestrictedQuarterExample:null,maxQuarterExample:null};
 function anchors(y,peak){return peak?[pow(y+1n,9n),pow(y,4n)]:[pow(y,3n),pow(y+1n,8n)]}
 function replay(y,U,V,peak){
   const q=peak?y/V:y/U;
   let x=peak?(y+1n)/U*(8n**BigInt(exponent(U,9n)))-1n:q*(4n**BigInt(exponent(U,3n)));
   let z=peak?q*(3n**BigInt(exponent(V,4n))):(y+1n)/V*(9n**BigInt(exponent(V,8n)))-1n;
   assert(x>0n&&z>0n,"positive");
   let n=6n*x+1n;
   const counts=peak?[[2,exponent(U,9n)],[1,exponent(V,4n)]]:[[1,exponent(U,3n)],[2,exponent(V,8n)]];
   for(let b=0;b<2;b++){for(let i=0;i<counts[b][1];i++){for(let j=0;j<counts[b][0];j++){assert(n%2n===1n,"odd run");n=(3n*n+1n)/2n}assert(n%2n===0n,"even run");n/=2n;assert(n%2n===1n,"single even");stats.actualRuns++}assert(n===6n*(b===0?y:z)+1n,"endpoint")}
 }
 function exponent(x,b){let e=0;while(x>1n){assert(x%b===0n,"power");x/=b;e++}return e}
 function check(rows,H,restricted,peak,j){
   let r=rows.length,prod=1n,Umax=1n,Vmax=1n;
   rows.sort((a,b)=>a.U<b.U?-1:a.U>b.U?1:0);
   for(let i=0;i<r;i++){
     const {y,U,V}=rows[i];assert(U*V>H,"exception");
     prod*=U*V; if(U>Umax)Umax=U;if(V>Vmax)Vmax=V;
     if(i){let old=rows[i-1],gap=old.y>y?old.y-y:y-old.y;assert(old.U<U&&old.V>V,"antichain");assert(gap%(old.U*V)===0n&&gap<H,"gap")}
   }
   if(r){assert(prod<=H**BigInt(r-1)*Umax*Vmax,"pooled bound");if(restricted)assert(5n*Umax*Vmax<4n*H*H,"cofactor bound")}
   const quarter=rows.filter(({y,U,V})=>(U*V)**4n>y**5n);
   if(restricted){assert(quarter.length<=3,"three exceptional points");stats.restrictedQuarterExceptions+=quarter.length;if(quarter.length>stats.maxRestrictedQuarterPerBin){stats.maxRestrictedQuarterPerBin=quarter.length;stats.maxRestrictedQuarterExample={peak,j,points:quarter.map(x=>x.y.toString())}}}
   else {if(j>=8)assert(quarter.length<=4,"four exceptional points");stats.quarterExceptions+=quarter.length;if(quarter.length>stats.maxQuarterPerBin){stats.maxQuarterPerBin=quarter.length;stats.maxQuarterExample={peak,j,points:quarter.map(x=>x.y.toString())}}}
 }
 for(const peak of [false,true]) for(let j=1;j<=96;j++){
   let H=2n**BigInt(j),end=2n*H,map=new Map();
   let B3=peak?9n:3n,B2=peak?4n:8n;
   for(let U=B3;U<=end;U*=B3)for(let V=B2;V<=end;V*=B2){
     if(U*V<=H)continue;stats.crtPairs++;
     // y=0 (mod V), -1 (mod U) for peaks, reversed at valleys.
     let zero=peak?V:U,minus=peak?U:V,P=U*V;
     let y=zero*mod(-inv(zero,minus),minus);
     y+=((H-y+P-1n)/P)*P;
     if(y>=H&&y<end){let [a,b]=anchors(y,peak);map.set(y.toString(),{y,U:a,V:b})}
   }
   if(j<=14){let scan=new Set();for(let y=H;y<end;y++){stats.scanValues++;let [U,V]=anchors(y,peak);if(U>1n&&V>1n&&U*V>H)scan.add(y.toString())}assert(scan.size===map.size&&[...scan].every(x=>map.has(x)),"independent scan")}
   let rows=[...map.values()], restricted=rows.filter(({y,U,V})=>(peak?y/V:y/U)%6n===5n);
   for(const {y,U,V} of rows)replay(y,U,V,peak);
   stats.bins++;stats.exceptionalPoints+=rows.length;stats.restrictedPoints+=restricted.length;
   check(rows,H,false,peak,j);check(restricted,H,true,peak,j);
 }
 return stats;
}
console.log(JSON.stringify(experiment(), null, 2));
