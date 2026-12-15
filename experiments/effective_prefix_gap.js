// Exact finite checks of the effective sparse-prefix gap. Run with Node.js.
function run(){
 const p2=n=>1n<<BigInt(n),p3=n=>3n**BigInt(n),assert=(b,m)=>{if(!b)throw Error(m)},abs=x=>x<0n?-x:x;
 function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}
 function val3(x){let v=0;while(x%3n===0n){v++;x/=3n}return v}
 function data(w){
  let S=w.reduce((a,b)=>a+b,0),K=S+w.length,N=p3(S),D=p2(K),c=0n,d=1n,P=0,cuts=[];
  for(let i=0;i<w.length;i++){let a=w[i];c=p3(a)*c+(p3(a-1)-p2(a-1))*d;d*=p2(a+1);P+=a;if(i+1<w.length)cuts.push([P,i+1]);}
  assert(c>0n&&c<=N-D&&3n*c>N-D,"shift");
  let s=N/3n-D/4n;
  for(const [p,i] of cuts)s+=p2(p+i-2)*p3(S-p-1);
  assert(s===c,"sparse expansion");
  return {S,K,N,D,c,cuts};
 }
 function prefix(x,T,u){
  let den=p3(T+1),a=den/3n;
  for(const [p,i] of x.cuts){if(p>T)break;a+=p2(p+i-2)*p3(T-p)}
  assert(a>=den/3n&&a<den,"prefix range");
  const e=abs(a*x.N-x.c*den);
  assert(e*e*p3(2*u)<=p2(3*u)*den*den*x.N*x.N,"tail envelope");
  return [a,den];
 }
 let words=0,truncations=0,pairs=0,maxS=0,leastPositive=0,small=0,ratioChecks=0,valuationChecks=0;
 function checkPair(x,y){
  assert(x.S===y.S&&x.K===y.K,"same clocks");
  if(x.c===y.c)return;
  pairs++;maxS=Math.max(maxS,x.S);
  const S=x.S,N=x.N,D=x.D,g=gcd(x.c,y.c),k=x.c/g,h=y.c/g;
  let v=1,A=3n,B=4n;
  while(B*D*h<=A*N*k){v++;A*=3n;B*=4n}
  const Delta=B*D*h-A*N*k;
  assert(Delta>0n&&4n*A*N>B*D,"R>1/4");
  assert(x.K+2*v<12*S&&p3(24)*A**6n>N,"v brackets");
  leastPositive++;
  if(5n*Delta<=g)small++;
  let cut=[...new Set([0,S,...x.cuts.map(z=>z[0]),...y.cuts.map(z=>z[0])])].sort((a,b)=>a-b);
  for(let j=0;j+1<cut.length;j++){
   const T=cut[j],u=cut[j+1], [a,den]=prefix(x,T,u),[b,den2]=prefix(y,T,u);
   truncations+=2;assert(den===den2,"common denominator");
   const diff=abs(b*x.c-a*y.c);
   assert(diff**2n*p3(2*u)<=144n*a*a*x.c*x.c*p2(3*u),"ratio tail envelope");
   ratioChecks++;
   assert(abs(BigInt(val3(b)-val3(a)))<=BigInt(T)&&b*B*D!==a*A*N,"ternary nonvanishing");
   valuationChecks++;
  }
 }
 function enumerate(S,r,w=[],out=[]){if(r===1){if(S>=2)out.push([...w,S]);return out}
  for(let a=2;a<=S-2*(r-1);a++)enumerate(S-a,r-1,[...w,a],out);return out}
 for(let S=4;S<=16;S++)for(let r=2;r<=Math.floor(S/2);r++){
  const group=enumerate(S,r).map(data);words+=group.length;
  for(let i=0;i<group.length;i++)for(let j=i+1;j<group.length;j++)checkPair(group[i],group[j]);
 }
 // Seeded bounded-description samples with large labels; not an exhaustive search.
 let seed=127218;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
 for(let i=0;i<250;i++){
  let r=2+rnd(9),w=Array.from({length:r},()=>2+rnd(160)),z=[...w];
  for(let j=r-1;j>0;j--){let k=rnd(j+1);[z[j],z[k]]=[z[k],z[j]]}
  checkPair(data(w),data(z));
 }
 // Bound 1.4*30^6*3^4.5*1*2*2 < 10^12, using 3^4.5<162.
 assert(14n*30n**6n*162n*4n<10n*10n**12n,"Matveev constant");
 assert(3n**12n>2n**19n&&81n<256n,"exponent comparison");
 return {enumerated_words:words,unordered_pairs_tested_one_orientation:pairs,least_positive_determinants:leastPositive,determinants_at_most_g_over_5:small,prefix_tail_checks:truncations,ratio_tail_checks:ratioChecks,ternary_nonvanishing_checks:valuationChecks,largest_S:maxS,seeded_trials:250};
}
console.log(JSON.stringify(run(),null,2));
