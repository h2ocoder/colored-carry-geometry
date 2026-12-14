#!/usr/bin/env node
// Exact fixed-depth counterfamily certificates. Exponents chosen by a floating-point rotation search, checked exactly here.
function experiment(){
 const assert=(x,m)=>{if(!x)throw Error(m)},mod=(a,m)=>(a%m+m)%m,p2=n=>1n<<BigInt(n),p3=n=>3n**BigInt(n);
 function inv(a,m){let x=m,y=mod(a,m),s=0n,t=1n;while(y){const d=x/y;[x,y]=[y,x-d*y];[s,t]=[t,s-d*t]}assert(x===1n,"inverse");return mod(s,m)}
 function window(w){let K=0,S=0,H=0n;for(const a of w){H=p3(a)*H+p2(K)*(p3(a)-p2(a));K+=a+1;S+=a}return {K,S,H}}
 function residues(past,future){const x=window(past),y=window(future),F=p2(y.K+1),P=p3(x.S+1),f=mod((p2(y.K)-y.H)*inv(p3(y.S),F),F);return {J:F*P,r:[1n,2n].map(j=>{const g=mod((x.H+j*p3(x.S))*inv(p2(x.K),P),P);return f+F*mod((g-f)*inv(F,P),P)})}}
 let homogeneousChecks=0,assignmentChecks=0,orbitChecks=0;
 for(let h=1;h<=9;h++){const A=Array(h).fill(1),{J,r}=residues(A,A),B=6n*12n**BigInt(h);assert(J===B&&r.includes(1n),"homogeneous CRT");for(let j=0n;j<100n;j++){assert(r.includes((1n+B*j)%J),"progression");homogeneousChecks++}}
 const cases=[];
 for(const [h,M,u,v] of [[1,1000,165,403],[2,10000,2538,6199],[3,100000,26962,65854],[4,1000000,259016,632640]]){
  const m=BigInt(M),B=6n*12n**BigInt(h),k=2*u+3*v,s=u+2*v,D=p2(k),N=p3(s),E=D-N;
  assert(E>0n&&2n*m*E>D&&m*E<D,"exact multiplier interval");
  const H=D+5n*N-6n*p3(u)*p2(3*v);
  assert(H>m*E&&H<(12n*m+1n)*E&&H<(p3(u)+1n)*E&&H%E!==0n,"exact minimum and nonintegrality");
  assert(10000*(k-s)<3693*k,"frequency");
  const n=u-2*h+1,j0=(m-1n+B-1n)/B,max=1n+B*(j0+BigInt(n-1));
  assert(N*(3n*max+BigInt(n))>D*3n*max,"lower bound exceeds multiplier");
  // Verify full globally distinct assignment on the two smaller examples.
  if(h<=2){
   const runs=Array(v).fill(2).concat(Array(u).fill(1)),used=new Set(),cache=new Map(),next=new Map();
   for(let i=v+h;i<=v+u-h;i++){const x=1n+B*(j0+BigInt(i-v-h));assert(x>=m&&!used.has(x),"interior assignment");used.add(x);assignmentChecks++}
   for(let i=0;i<runs.length;i++){
    if(i>=v+h&&i<=v+u-h)continue;
    const past=[],future=[];for(let j=0;j<h;j++){past.push(runs[(i-h+j+runs.length)%runs.length]);future.push(runs[(i+j)%runs.length])}
    const key=past.join("")+"|"+future.join("");if(!cache.has(key))cache.set(key,residues(past,future));
    const {J,r}=cache.get(key);let x=next.get(key)??(m+mod(r[0]-m,J));while(used.has(x))x+=J;
    assert(x>=m&&r.includes(x%J),"extension");used.add(x);next.set(key,x+J);assignmentChecks++;
   }assert(used.size===u+v,"global distinct assignment");
  }
  if(h===1){let z=H;for(const a of Array(v).fill(2).concat(Array(u).fill(1))){for(let j=0;j<a;j++){assert(z%2n===1n,"odd");z=(3n*z+E)/2n;orbitChecks++}assert(z%2n===0n,"even");z/=2n;orbitChecks++;assert(z>=H,"minimum")}assert(z===H,"return")}
  cases.push({h,M,u,v,k,s,interior_count:n,progression_modulus:B.toString(),max_assigned_interior:max.toString(),raw_denominator_bits:E.toString(2).length,min_floor:(H/E).toString(),explicit_global_assignment:h<=2,direct_orbit_checked:h===1});
 }
 return {homogeneousChecks,assignmentChecks,orbitChecks,cases};
}
console.log(JSON.stringify(experiment(),null,2));
