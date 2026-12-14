#!/usr/bin/env node
// Exact motif clocks and position-sensitive cycle exclusion certificates.
function experiment(){
 const A=(x,m)=>{if(!x)throw Error(m)},pow=(a,b)=>BigInt(a)**BigInt(b),mod=(a,b)=>(a%b+b)%b,min=(a,b)=>a<b?a:b,max=(a,b)=>a>b?a:b;
 function inv(a,m){let b=m,s=1n,t=0n;while(b){const q=a/b;[a,b]=[b,a-q*b];[s,t]=[t,s-q*t]}A(a===1n,"inverse");return mod(s,m)}
 function run(x){let n=6n*x+1n,a=0;while(n%2n){n=(3n*n+1n)/2n;a++}n/=2n;A(n%2n===1n&&n%6n===1n,"single even run");return [(n-1n)/6n,a]}
 function affine(w){let N=1n,D=1n,c=0n,S=0;for(const a of w){const n=pow(3,a),d=pow(2,a+1);c=n*c+(pow(3,a-1)-pow(2,a-1))*D;N*=n;D*=d;S+=a}return {N,D,c,S}}
 let motifs=0,blocks=0,steps=0,long=0,oldClockFailures=0,oldHeightFailures=0,firstClockFailure=null,firstHeightFailure=null;
 function check(w){
  motifs++;
  const {N,D,c,S}=affine(w),L=N-D;A(L>0n&&c>0n&&c<=L,"motif shift");
  for(let t=2;t<=10;t++){
   const Dt=pow(D,t),x=mod(-c*inv(L,Dt),Dt),H=6n*(x+1n);
   A(x>0n&&(L*x+c)%Dt===0n,"residue");
   let y=x;for(let j=0;j<t;j++)for(const a of w){const [z,label]=run(y);A(label===a&&pow(2,a+1)*z===pow(3,a)*y+pow(3,a-1)-pow(2,a-1),"run formula");y=z;steps++}
   const Z=6n*(y+1n),Q=t*S;
   A(Dt*(L*y+c)===pow(N,t)*(L*x+c)&&Dt<=L*x+c&&L*x+c<=N*(x+1n),"motif clock");
   A(pow(2,Q)<=pow(H,5)&&Z<=pow(H,4),"two-repeat bounds");
   if(t>=3)A(pow(2,7*Q)<=pow(H,15)&&pow(Z,7)<=pow(H,16),"three-repeat bounds");
   if(t>=8){A(pow(2,4*Q)<=pow(H,5)&&pow(Z,4)<=pow(H,7),"long bounds");long++}
   if(pow(2,7*Q)>pow(H,15)){oldClockFailures++;if(!firstClockFailure)firstClockFailure={w:w.slice(),t,x:x.toString(),y:y.toString()}}
   if(pow(Z,7)>pow(H,16)){oldHeightFailures++;if(!firstHeightFailure)firstHeightFailure={w:w.slice(),t,x:x.toString(),y:y.toString()}}
   blocks++;
  }
 }
 function visit(w){if(w.length>=2&&new Set(w).size>=2)check(w);if(w.length<4)for(let a=2;a<=5;a++)visit(w.concat(a))}
 visit([]);
 for(const w of [[2,48],[48,2],[3,48],[48,3],[2,14,3,48],[64,2,17],[7,20,7,20]])check(w);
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

 let evaluations=0;
 function dp(b,d,qn,qd,hn,hd){
  const den=pow(1500,b)*pow(300n*hd,d),f=[den];
  for(let p=1;p<=d;p++){const n=f[p-1]*317n*hn,div=300n*hd;A(n%div===0n,"initial scale");f.push(n/div)}
  let cap=den*pow(631,b)/pow(500,b);
  const v=Array(d+1).fill(null);v[0]=0n;
  for(let i=1;i<=b;i++){
   for(let p=0;p<=d;p++){
    A(v[p]!==null,"reachable");
    v[p]+=5n*qd*min(f[p],cap);
    if(p<d){
     A(f[p]*317n%300n===0n,"motif scale");
     const n=v[p]+18n*qn*min(f[p]*317n/300n,cap);
     v[p+1]=v[p+1]===null?n:max(v[p+1],n);
    }
   }
   if(i<b){for(let p=0;p<=d;p++){A(f[p]*317n%300n===0n,"forward scale");f[p]=f[p]*317n/300n}A(cap*500n%631n===0n,"backward scale");cap=cap*500n/631n}
  }
  evaluations++;return [v[d],4n*qd*den];
 }
 // Independent enumeration of all allocations for small grids, with exact rational common denominator.
 function brute(b,d,qn,qd,hn,hd){
  const den=pow(1500,b)*pow(300n*hd,d);
  function w(i,p,extra){const f=den*pow(317,i-1+p+extra)*pow(hn,p)/(pow(300,i-1+p+extra)*pow(hd,p)),r=den*pow(631,b+1-i)/pow(500,b+1-i);return min(f,r)}
  let best=0n,allocations=0;
  function rec(i,p,value){
   if(i>b){if(p===d){best=max(best,value);allocations++}return}
   let n=value;for(let j=p;j<=d;j++){n+=5n*qd*w(i,j,0);rec(i+1,j,n);if(j<d)n+=18n*qn*w(i,j,1)}
  }
  rec(1,0,0n);return [best,allocations];
 }
 const types=[["twice",5n,1n,4n,1n],["thrice_or_constant",15n,7n,16n,7n],["long",5n,4n,7n,4n],["singleton",1n,1n,8n,5n]];
 let smallGrids=0,allocations=0;
 for(const [,qn,qd,hn,hd] of types)for(let b=1;b<=5;b++)for(let d=0;d<=5;d++){const [v]=dp(b,d,qn,qd,hn,hd),[w,n]=brute(b,d,qn,qd,hn,hd);A(v===w,"DP vs enumeration");smallGrids++;allocations+=n}
 const thresholds=[];
 for(const d of [0,1,2,5,10,15,20,30,40]){
  const row={d};for(const [name,qn,qd,hn,hd] of types){
   const test=b=>{const [n,m]=dp(b,d,qn,qd,hn,hd);return n<m*C};
   let l=0,h=706;while(h-l>1){const m=Math.floor((l+h)/2);if(test(m))l=m;else h=m}
   if(l)A(test(l),"threshold");if(l<705)A(!test(l+1),"next threshold");row[name]=l+1;
  }thresholds.push(row)
 }
 return {motifs,blocks,steps,long,oldClockFailures,oldHeightFailures,firstClockFailure,firstHeightFailure,smallGrids,allocations,evaluations,thresholds};
}
console.log(JSON.stringify(experiment(),null,2));
