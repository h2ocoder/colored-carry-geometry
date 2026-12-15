function experiment(log){
 const assert=(x)=>{if(!x)throw Error("assertion failed")};
 const N=114208327604n,K=70n,q=16785921n,B=4n*(K+1n)*(54n*K+2n);
 const mass=21162166170186612090535157830541344841990693248738748610408534560935101912102020151n;
 assert(mass**25n < 2n**(256n*25n+437n));
 assert(N**100n>2n**3673n);
 const lnum=(10n**12n-1n)*(385n*N-415n*(B+69n)-6900n);
 const lden=10n**12n*1498n*N;
 assert((18205n*100n*N+2000000n*q)*lden-1000000n*N*lnum<12n*130316n*N*lden);
 let stepchecks=0, products=0, boundary=0;
 for(let seed=1n;seed<=512n;seed++){
   let x=seed, a=0n, num=1n,den=1n;
   const G=[];
   for(let j=0;j<80;j++){
     const bit=x%2n,y=bit?(3n*x+1n)/2n:x/2n;
     assert(2n*(4n*y+1n)==(bit?3n:1n)*(4n*x+2n));
     num*=4n*x+2n;den*=4n*x+1n;a+=bit;
     G.push(x<3n?0:x<9n?2:x<27n?6:x<81n?10:0);
     x=y;stepchecks++;
   }
   assert((4n*x+1n)*2n**80n*den== (4n*seed+1n)*3n**a*num);products++;
   for(let k=2;k<=20;k++){
     let charge=0;
     for(let i=0;i<=G.length-k;i++)charge+=k*G[i]-G.slice(i,i+k).reduce((x,y)=>x+y,0);
     assert(charge<=10*k*(k-1)/2);
     boundary++;
   }
 }
 log("exact mass and period exponent checks: passed");
 log("open non-descent requires m*lambda/N < 0.130316 under stated hypotheses");
 log("step identities:",stepchecks,"product identities:",products,"boundary checks:",boundary);
}
experiment(console.log);
