// Exact tests of the classical Christoffel rotation / unit-swap argument.
function check(){
 const A=(p,m)=>{if(!p)throw Error(m)},abs=x=>x<0n?-x:x,gcd=(a,b)=>{a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a},g=(a,b)=>Number(gcd(BigInt(a),BigInt(b)));
 const carry=w=>{let H=0n;for(let j=0;j<w.length;j++)if(w[j])H=3n*H+(1n<<BigInt(j));return H};
 const word=(s,n,i)=>Array.from({length:n},(_,j)=>Math.floor(((j+1)*s+i)/n)-Math.floor((j*s+i)/n));
 let pairs=0,rotations=0,swaps=0,balanced=0,primitive=0,primitiveBalanced=0,positive=0,integer=0,noncoprimeBalanced=0;
 for(let n=2;n<=80;n++)for(let s=1;s<n;s++)if(g(s,n)===1){
   const w=word(s,n,0),D=abs((1n<<BigInt(n))-3n**BigInt(s));let last=null,h0=carry(w);
   A(gcd(h0,D)===1n,"full denominator");pairs++;if((1n<<BigInt(n))>3n**BigInt(s)){positive++;if(D===1n){integer++;A(n===2&&s===1,"nontrivial integer")}}
   const rots=new Set(Array.from({length:n},(_,i)=>w.slice(i).concat(w.slice(0,i)).join("")));
   A(rots.size===n,"primitive mechanical");
   for(let i=0;i<n;i++){
     const v=word(s,n,i),h=carry(v);A(rots.has(v.join(""))&&gcd(h,D)===1n,"rotation");rotations++;
     if(last){const idx=v.map((x,j)=>x!==last[j]?j:-1).filter(j=>j>=0);
       A(idx.length===2&&idx[1]===idx[0]+1&&v[idx[0]]!==v[idx[1]],"adjacent swap");
       let j=idx[0],k=v.slice(j+2).reduce((x,y)=>x+y,0);
       A(abs(h-carry(last))===(1n<<BigInt(j))*3n**BigInt(k)&&gcd(h-carry(last),D)===1n,"unit carry difference");swaps++;}
     last=v;
   }
 }
 for(let n=2;n<=12;n++)for(let b=1;b<(1<<n)-1;b++){
   const w=Array.from({length:n},(_,i)=>(b>>i)&1),s=w.reduce((x,y)=>x+y,0);
   let isPrimitive=true;for(let d=1;d<n;d++)if(n%d===0&&w.every((x,i)=>x===w[i%d])){isPrimitive=false;break;}
   if(isPrimitive)primitive++;
   let ok=true;for(let j=1;j<n&&ok;j++){let counts=w.map((_,i)=>{let z=0;for(let k=0;k<j;k++)z+=w[(i+k)%n];return z});if(Math.max(...counts)-Math.min(...counts)>1)ok=false}
   if(!ok)continue;balanced++;if(!isPrimitive){if(g(s,n)>1)noncoprimeBalanced++;continue;}
   primitiveBalanced++;A(g(s,n)===1,"primitive coprime");
   let sum=0,M=0;for(let i=1;i<n;i++){sum+=w[i-1];M=Math.max(M,n*sum-s*i)}
   A(w.every((x,i)=>x===word(s,n,M)[i]),"mechanical classification");
   A(gcd(carry(w),abs((1n<<BigInt(n))-3n**BigInt(s)))===1n,"balanced denominator");
 }
 return {coprime_clock_pairs:pairs,rotation_checks:rotations,adjacent_swap_checks:swaps,positive_clock_pairs:positive,positive_integer_clock_pairs:integer,primitive_binary_words:primitive,cyclic_balanced_nonconstant_words:balanced,primitive_cyclic_balanced_words:primitiveBalanced,noncoprime_nonprimitive_balanced_words:noncoprimeBalanced};
}
console.log(JSON.stringify(check(),null,2));
