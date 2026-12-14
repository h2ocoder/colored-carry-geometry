#!/usr/bin/env node
// Mean-label-sensitive motif bounds. Uses the determinant and tail certificate in terminal_motif_clock.js.
function experiment(){
 const A=(x,m)=>{if(!x)throw Error(m)},pow=(a,b)=>BigInt(a)**BigInt(b),min=(a,b)=>a<b?a:b,max=(a,b)=>a>b?a:b;
 const C=4000000000000000n;
 A(pow(3,5)<pow(2,8)&&pow(3,12)>pow(2,19),"eta bounds");
 let evaluations=0;
 function dp(b,d,qn,qd,bn,bd,hn,hd){
  const den=pow(1500,b)*pow(300n*hd,d),f=[den];
  for(let p=1;p<=d;p++){const n=f[p-1]*317n*hn,div=300n*hd;A(n%div===0n,"initial scale");f.push(n/div)}
  let cap=den*pow(631,b)/pow(500,b);
  const v=Array(d+1).fill(null);v[0]=0n;
  for(let i=1;i<=b;i++){
   for(let p=0;p<=d;p++){
    A(v[p]!==null,"reachable");
    v[p]+=5n*qd*bd*min(f[p],cap);
    if(p<d){
     A(f[p]*317n%300n===0n,"motif scale");
     const n=v[p]+18n*min(qn*bd*min(f[p]*317n/300n,cap),bn*qd*cap);
     v[p+1]=v[p+1]===null?n:max(v[p+1],n);
    }
   }
   if(i<b){for(let p=0;p<=d;p++){A(f[p]*317n%300n===0n,"forward scale");f[p]=f[p]*317n/300n}A(cap*500n%631n===0n,"backward scale");cap=cap*500n/631n}
  }
  evaluations++;return [v[d],4n*qd*bd*den];
 }
 function brute(b,d,qn,qd,bn,bd,hn,hd){
  const den=pow(1500,b)*pow(300n*hd,d);
  function w(i,p,extra){const f=den*pow(317,i-1+p+extra)*pow(hn,p)/(pow(300,i-1+p+extra)*pow(hd,p)),r=den*pow(631,b+1-i)/pow(500,b+1-i);return [min(f,r),r]}
  let best=0n,allocations=0;
  function rec(i,p,value){if(i>b){if(p===d){best=max(best,value);allocations++}return}let n=value;for(let j=p;j<=d;j++){n+=5n*qd*bd*w(i,j,0)[0];rec(i+1,j,n);if(j<d){const [f,r]=w(i,j,1);n+=18n*min(qn*bd*f,bn*qd*r)}}}
  rec(1,0,0n);return [best,allocations];
 }
 // r/S >= 1/m, t>=2, qf=2/(2+2/m-8/5), h=1+(8/5-1-1/m)*qf.
 const types=[["mean3",15n,8n,24n,19n,3n,2n],["mean4",20n,9n,24n,19n,16n,9n],["mean6",30n,11n,24n,19n,24n,11n]];
 // mean3 h=1+(3/5-1/3)*15/8=3/2; mean6 h=1+(3/5-1/6)*30/11=24/11.
 let smallGrids=0,allocations=0;
 for(const [, ...p] of types)for(let b=1;b<=5;b++)for(let d=0;d<=5;d++){const [v]=dp(b,d,...p),[w,n]=brute(b,d,...p);A(v===w,"DP vs enumeration");smallGrids++;allocations+=n}
 const thresholds=[];
 for(const d of [0,1,2,5,10,15,20,30,40]){
  const row={d};for(const [name,...p] of types){
   const test=b=>{const [n,m]=dp(b,d,...p);return n<m*C};
   let l=0,h=706;while(h-l>1){const m=Math.floor((l+h)/2);if(test(m))l=m;else h=m}
   if(l)A(test(l),"threshold");if(l<705)A(!test(l+1),"next threshold");row[name]=l+1;
  }thresholds.push(row)
 }
 return {smallGrids,allocations,evaluations,thresholds};
}
console.log(JSON.stringify(experiment(),null,2));
