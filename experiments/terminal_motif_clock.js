#!/usr/bin/env node
// Two-sided affine anchor clocks and exact terminal-sensitive grid DP.
function experiment(){
 const A=(x,m)=>{if(!x)throw Error(m)},pow=(a,b)=>BigInt(a)**BigInt(b),mod=(a,b)=>(a%b+b)%b,min=(a,b)=>a<b?a:b,max=(a,b)=>a>b?a:b;
 function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}
 function inv(a,m){let b=m,s=1n,t=0n;while(b){const q=a/b;[a,b]=[b,a-q*b];[s,t]=[t,s-q*t]}A(a===1n,"inverse");return mod(s,m)}
 function affine(w){let N=1n,D=1n,c=0n,S=0;for(const a of w){const n=pow(3,a),d=pow(2,a+1);c=n*c+(pow(3,a-1)-pow(2,a-1))*D;N*=n;D*=d;S+=a}return {N,D,c,S}}
 let motifs=0,blocks=0,runs=0,oneCopy=0,denominatorCounterexamples=0;
 function check(w){
  motifs++;
  const {N,D,c,S}=affine(w),L=N-D,g=gcd(L,c),q=L/g,m=c/g;
  A(q>0n&&m>0n&&3n*m>q&&m<=q&&gcd(q,6n)===1n,"reduced shift");
  for(let t=1;t<=10;t++){
   const Dt=pow(D,t),Nt=pow(N,t),x=mod(-m*inv(q,Dt),Dt)||Dt;
   let y=x;
   for(let j=0;j<t;j++)for(const a of w){
    let n=6n*y+1n;
    for(let i=0;i<a;i++){A(n%2n===1n,"odd branch");n=(3n*n+1n)/2n}
    A(n%2n===0n,"even branch");n/=2n;A(n%6n===1n,"normalized next run");y=(n-1n)/6n;runs++;
   }
   const r=(q*x+m)/Dt;
   A(r>0n&&q*x+m===Dt*r&&q*y+m===Nt*r,"two-sided quotient");
   A(Dt<=q*(x+1n)&&Nt<=q*(y+1n),"endpoint heights");
   const Z=6n*(y+1n),Q=t*S;
   if(t>=2)A(pow(2,19*Q)<=pow(Z,24),"backward t2");
   if(t>=3)A(pow(2,19*Q)<=pow(Z,18),"backward t3");
   if(t>=8)A(pow(2,133*Q)<=pow(Z,96),"backward t8");
   blocks++;if(t===1)oneCopy++;
  }
 }
 function visit(w){if(w.length>=1)check(w);if(w.length<4)for(let a=2;a<=5;a++)visit(w.concat(a))}
 visit([]);for(const w of [[2,48],[48,2],[3,48],[48,3],[2,14,3,48],[64,2,17],[7,20,7,20]])check(w);
 for(let v=1;v<=100;v++){const {N,D,c}=affine(Array(v).fill(2).concat(3));A(gcd(N-D,c)===1n,"primitive family gcd");if(N-D>D)denominatorCounterexamples++}
 A(pow(3,12)>pow(2,19),"eta lower");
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
 // qf=qn/qd, qb=bn/bd, height multiplier h=hn/hd.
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
  function rec(i,p,value){
   if(i>b){if(p===d){best=max(best,value);allocations++}return}
   let n=value;for(let j=p;j<=d;j++){n+=5n*qd*bd*w(i,j,0)[0];rec(i+1,j,n);if(j<d){const [f,r]=w(i,j,1);n+=18n*min(qn*bd*f,bn*qd*r)}}
  }
  rec(1,0,0n);return [best,allocations];
 }
 const types=[["twice",5n,1n,24n,19n,4n,1n],["thrice",15n,7n,18n,19n,16n,7n],["long",5n,4n,96n,133n,7n,4n],["constant",15n,7n,24n,19n,16n,7n]];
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
 return {motifs,blocks,runs,oneCopy,denominatorCounterexamples,smallGrids,allocations,evaluations,thresholds};
}
console.log(JSON.stringify(experiment(),null,2));
