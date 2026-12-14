#!/usr/bin/env node
// Exact repeated-label block and cycle exclusion certificates.
function experiment(){
 const A=(x,m)=>{if(!x)throw Error(m)},pow=(a,b)=>BigInt(a)**BigInt(b),mod=(a,b)=>(a%b+b)%b;
 function inv(a,m){let b=m,s=1n,t=0n;while(b){const q=a/b;[a,b]=[b,a-q*b];[s,t]=[t,s-q*t]}A(a===1n,"inverse");return mod(s,m)}
 function run(x){let n=6n*x+1n,a=0;while(n%2n){n=(3n*n+1n)/2n;a++}n/=2n;if(n%2n===0n)return null;A(n%6n===1n,"normalization");return [(n-1n)/6n,a]}
 let blocks=0,steps=0,long=0,shortClockFailures=0,oldHeightFailures=0,firstClockFailure=null,firstHeightFailure=null;
 for(let a=3;a<=48;a++)for(let t=1;t<=24;t++){
  const N=pow(3,a),D=pow(2,a+1),L=N-D,c=pow(3,a-1)-pow(2,a-1),Dt=pow(D,t);
  const x=mod(-c*inv(L,Dt),Dt),h=6n*(x+1n);A(x>0n&&(L*x+c)%Dt===0n,"start");
  let y=x;
  for(let j=0;j<t;j++){const q=run(y);A(q!==null&&q[1]===a&&D*q[0]===N*y+c,"actual run");y=q[0];steps++}
  const z=6n*(y+1n),Q=a*t;
  A(Dt*(L*y+c)===pow(N,t)*(L*x+c),"block identity");
  A(pow(2,a)<=h&&Dt<=L*x+c&&L*x+c<=N*(x+1n),"clock");
  A(pow(2,7*Q)<=pow(h,15)&&pow(z,7)<=pow(h,16),"general bounds");
  if(t>=8){A(pow(2,4*Q)<=pow(h,5)&&pow(z,4)<=pow(h,7),"long bounds");long++}
  if(pow(2,Q)>h){shortClockFailures++;if(!firstClockFailure)firstClockFailure={a,t,x:x.toString(),y:y.toString()}}
  if(pow(z,5)>pow(h,8)){oldHeightFailures++;if(!firstHeightFailure)firstHeightFailure={a,t,x:x.toString(),y:y.toString()}}
  blocks++;
 }
 const X=pow(2,71),S0=397560349370386783n,C=4000000000000000n,S1=7941964418702608664581n,tail=10n**21n,scale=10n**68n;
 function bounds(n){n=BigInt(n);let l=0n;for(let j=1n;j<=130n;j++)l+=scale/(j*n**j);return [l,l+130n+scale/(131n*(n-1n)*n**130n)+1n]}
 const [a,Aa]=bounds(3),[b,Bb]=bounds(4),l2=a+b,u2=Aa+Bb,l3=2n*a+b,u3=2n*Aa+Bb;
 A(3n*l2>2n*scale && 10n*u3<11n*scale,"logs");
 A(pow(9,300)<pow(8,317)&&pow(4,500)<pow(3,631)&&pow(3,5)<pow(2,8),"base bounds");
 A(9n**32n*3n**15n<8n**32n*4n**15n&&3n**46n<2n**16n*4n**30n,"coefficient comparisons");
 const brackets=[[206745572560704147n,130441933147714940n,423372672964960618n,267118416222671843n,6n*705n,X-1n],[325919355854421968365n,205632218873398596256n,12261796429850908150604n,7736332199829210068325n,6n*164n,pow(3,70)-1n]];
 for(let i=0;i<2;i++){const [p,q,r,t,cn,cd]=brackets[i];A(p*t-r*q===1n&&r*u2-t*l3<0n&&(p*l2-q*u3)*cd>cn*scale&&q+t===(i?S1:S0),"gap")}
 A(S0*scale>80n*u3*C&&12n*705n*(pow(3,70)-1n)<6n*164n*pow(3,80),"height cap");
 A(S1>tail&&2n*tail<X&&71n*u2<50n*scale&&8460n<pow(2,14)&&14n*u2<10n*scale&&tail>710n*C&&tail>14n*C,"tail");
 const cache=new Map();
 function wm(b){if(cache.has(b))return cache.get(b);const den=pow(1500,b);let l=den,r=pow(1893,b),sum=0n,max=0n;for(let j=0;j<b;j++){const m=l<r?l:r;sum+=m;if(m>max)max=m;if(j+1<b){A(l*317n%300n===0n&&r*500n%631n===0n,"recurrence");l=l*317n/300n;r=r*500n/631n}}const ret=[sum,max,den];cache.set(b,ret);return ret}
 function test(b,d,qn,qd,hn,hd){const [w,m,den]=wm(b),gn=317n*pow(317n*hn,d),gd=300n*pow(300n*hd,d);return gn*(5n*qd*w+(5n*qd+18n*qn)*BigInt(d)*m)<4n*qd*gd*den*C}
 const thresholds=[];
 for(const d of [0,1,2,3,5,10,15,20,30,40]){
  const row={d};
  for(const [name,qn,qd,hn,hd] of [["arbitrary",15n,7n,16n,7n],["long",5n,4n,7n,4n],["singleton",1n,1n,8n,5n]]){let l=0,h=706;while(h-l>1){const m=Math.floor((l+h)/2);if(test(m,d,qn,qd,hn,hd))l=m;else h=m}if(l)A(test(l,d,qn,qd,hn,hd),"threshold");if(l<705)A(!test(l+1,d,qn,qd,hn,hd),"next threshold");row[name]=l+1}
  thresholds.push(row);
 }
 return {blocks,steps,long,shortClockFailures,oldHeightFailures,firstClockFailure,firstHeightFailure,thresholds};
}
console.log(JSON.stringify(experiment(),null,2));
