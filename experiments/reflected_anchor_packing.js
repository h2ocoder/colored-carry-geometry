"use strict";
function reflectedExperiment(){
 const assert=(b,m)=>{if(!b)throw Error(m)};
 const mod=(a,m)=>(a%m+m)%m;
 function inverse(a,m){let r=m,s=0n,t=1n;while(a){let k=r/a;[r,a]=[a,r%a];[s,t]=[t,s-k*t]}assert(r===1n,"inverse");return mod(s,m)}
 function power(n,p){let r=1n;while(n%p===0n){n/=p;r*=p}return r}
 let result={shells:0,checkedExponentPairs:0,quarterEndpoints:0,maxPerShell:0,maxBelow40:0,examples:[]};
 for(let j=0;j<=96;j++){
   let H=2n**BigInt(j),rows=new Map();
   for(let peak of [false,true]){
     for(let U=peak?9n:3n;U<=2n*H;U*=peak?9n:3n)for(let V=peak?4n:8n;V<=2n*H;V*=peak?4n:8n){
       let P=U*V;if(P**4n<=H**5n)continue;result.checkedExponentPairs++;
       let zero=peak?V:U,minus=peak?U:V;
       let y=zero*mod(-inverse(zero,minus),minus);
       y+=((H-y+P-1n)/P)*P;
       if(y<H||y>=2n*H)continue;
       let a=peak?power(y+1n,9n):power(y,3n),b=peak?power(y,4n):power(y+1n,8n);
       if((a*b)**4n<=y**5n)continue;
       let w=peak?-y-1n:y;
       rows.set(w.toString(),{y,w,U:a,V:b,peak});
     }
   }
   let arr=[...rows.values()];
   for(let i=0;i<arr.length;i++)for(let k=i+1;k<arr.length;k++){
     let a=arr[i],b=arr[k],gap=a.w>b.w?a.w-b.w:b.w-a.w;
     let gcd=(a.U<b.U?a.U:b.U)*(a.V<b.V?a.V:b.V);
     assert(gap>0n&&gap<4n*H&&gap%gcd===0n,"reflected common residue");
   }
   if(j>=40&&arr.length>=5)throw Error("analytic bound failed");
   if(j<40&&arr.length>4)throw Error("finite certificate failed");
   result.shells++;result.quarterEndpoints+=arr.length;
   result.maxPerShell=Math.max(result.maxPerShell,arr.length);
   if(j<40)result.maxBelow40=Math.max(result.maxBelow40,arr.length);
   if(arr.length)result.examples.push({j,points:arr.map(({y,U,V,peak})=>({y:y.toString(),U:U.toString(),V:V.toString(),peak}))});
 }
 return result
}
console.log(JSON.stringify(reflectedExperiment(), null, 2));
