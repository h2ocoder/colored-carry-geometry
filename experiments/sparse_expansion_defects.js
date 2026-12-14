#!/usr/bin/env node
// Exact checks for the sparse-defect single-even-run bound.
function experiment(){
 const A=(x,m)=>{if(!x)throw Error(m)};
 const pow=(a,b)=>BigInt(a)**BigInt(b);
 const X=pow(2,71),S0=397560349370386783n,C=4000000000000000n;
 const S1=7941964418702608664581n,tail=10n**21n,scale=10n**68n;
 function bounds(n){n=BigInt(n);let l=0n;for(let j=1n;j<=130n;j++)l+=scale/(j*n**j);return [l,l+130n+scale/(131n*(n-1n)*n**130n)+1n]}
 const [a,Aa]=bounds(3),[b,Bb]=bounds(4),l2=a+b,u2=Aa+Bb,l3=2n*a+b,u3=2n*Aa+Bb;
 A(3n*l2>2n*scale && 10n*u3<11n*scale,"logs");
 A(pow(9,300)<pow(8,317)&&pow(4,500)<pow(3,631)&&pow(3,5)<pow(2,8),"base bounds");
 A(9n**32n*3n**15n<8n**32n*4n**15n,"V coefficient");
 A(3n**16n*3n**30n<2n**16n*4n**30n,"Q coefficient");
 const brackets=[[206745572560704147n,130441933147714940n,423372672964960618n,267118416222671843n,6n*705n,X-1n],[325919355854421968365n,205632218873398596256n,12261796429850908150604n,7736332199829210068325n,6n*164n,pow(3,70)-1n]];
 for(let i=0;i<2;i++){const [p,q,r,t,cn,cd]=brackets[i];A(p*t-r*q===1n&&r*u2-t*l3<0n&& (p*l2-q*u3)*cd>cn*scale,"gap");A(q+t===(i?S1:S0),"gap bound")}
 A(S0*scale>80n*u3*C,"height first");
 A(12n*705n*(pow(3,70)-1n)<6n*164n*pow(3,80),"final cap");
 A(S1>tail&&2n*tail<X&&71n*u2<50n*scale&&8460n<pow(2,14)&&14n*u2<10n*scale&&tail>710n*C&&tail>14n*C,"tail");
 // Exact rational W_b and maximum, common denominator 1500^b.
 const cache=new Map();
 function wm(b){if(cache.has(b))return cache.get(b);const den=pow(1500,b);let l=den,r=pow(1893,b),sum=0n,max=0n;for(let j=0;j<b;j++){const m=l<r?l:r;sum+=m;if(m>max)max=m;if(j+1<b){A((l*317n)%300n===0n&&(r*500n)%631n===0n,"exact recurrence");l=l*317n/300n;r=r*500n/631n}}const ret=[sum,max,den];cache.set(b,ret);return ret}
 function test(b,d){const [w,m,den]=wm(b),gn=317n*pow(317*8,d),gd=300n*pow(300*5,d);return gn*(5n*w+23n*BigInt(d)*m)<4n*gd*den*C}
 const thresholds=[];
 for(const d of [0,1,2,3,5,10,15,20,30,40,50,60]){let l=0,h=706;while(h-l>1){const m=Math.floor((l+h)/2);if(test(m,d))l=m;else h=m}if(l)A(test(l,d),"threshold");if(l<705)A(!test(l+1,d),"next threshold");thresholds.push({d,excluded_b_through:l})}
 let runChecks=0,highChecks=0,chainChecks=0,backChecks=0,defectChecks=0;
 function step(n){return n%2n?(3n*n+1n)/2n:n/2n}
 function run(x){let n=6n*x+1n,a=0;while(n%2n){n=step(n);a++}n=step(n);if(n%2n===0n)return null;A(n%6n===1n,"normalize");return [(n-1n)/6n,a]}
 for(let seed=1n;seed<=20000n;seed++){
  let x=seed,labels=[],states=[x];
  for(let i=0;i<100;i++){const q=run(x);if(!q||q[0]===0n)break;let [y,a]=q;A(pow(2,a+1)*y===pow(3,a)*x+pow(3,a-1)-pow(2,a-1),"run");runChecks++;if(a>=3){A(pow(2,a)<=6n*(x+1n)&&pow(2,a+1)*(y+1n)<=pow(3,a)*(x+1n),"high clock");A(pow(6n*(y+1n),5)<=pow(6n*(x+1n),8),"high height");highChecks++}labels.push(a);states.push(y);x=y}
  for(let i=0;i<labels.length;){let j=i+1,a=labels[i];while(j<labels.length&&labels[j]===a)j++;
   const x=states[i],z=states[j],v=j-i;
   if(a===2){A((x+1n)%pow(8,v)===0n&&pow(8,v)*(z+1n)===pow(9,v)*(x+1n),"B clock");A(pow(6n*(z+1n),300)<pow(6n*(x+1n),317),"B height");chainChecks++}
   if(a===1){A(z%pow(3,v)===0n&&pow(4,v)*z===pow(3,v)*x,"A clock");A(pow(6n*(x+1n),500)<pow(6n*(z+1n),631),"back height");backChecks++}
   i=j
  }
  // Count primary B blocks and extras in each finite expansion.
  for(let i=0;i<labels.length;){if(labels[i]===1){i++;continue}let j=i,d=0,c=0;while(j<labels.length&&labels[j]>1){if(labels[j]>2)d++;else if(j===i||labels[j-1]!==2)c++;j++}A(c<=d+1,"block count");defectChecks++;i=j}
 }
 return {C:C.toString(),S0:S0.toString(),S1:S1.toString(),thresholds,runChecks,highChecks,chainChecks,backChecks,defectChecks};
}
console.log(JSON.stringify(experiment(),null,2));
