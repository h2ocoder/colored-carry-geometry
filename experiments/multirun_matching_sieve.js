#!/usr/bin/env node
// Two-sided multiwindow matching sieve, exact integer arithmetic.
function experiment(){
"use strict";
const Z=BigInt, p2=n=>1n<<Z(n), p3=n=>3n**Z(n), assert=(v,m)=>{if(!v)throw Error(m)}, mod=(a,m)=>(a%m+m)%m, cmp=(a,b)=>a<b?-1:a>b?1:0;
function gcd(a,b){while(b)[a,b]=[b,a%b];return a<0n?-a:a}
function inv(a,m){let x=m,y=mod(a,m),s=0n,t=1n;while(y){let q=x/y;[x,y]=[y,x-q*y];[s,t]=[t,s-q*t]}assert(x===1n,"inverse");return mod(s,m)}
function carry(runs,i,h){let K=0,S=0,H=0n;for(let j=0;j<h;j++){let [a,b]=runs[(i+j+runs.length)%runs.length];H=p3(a)*H+p2(K)*(p3(a)-p2(a));K+=a+b;S+=a}return {K,S,H}}
function classes(runs,i,h,q){
 const f=carry(runs,i,h),p=carry(runs,i-h,h);
 const F=p2(f.K+1),P=p3(p.S+1),a=mod((p2(f.K)-q*f.H)*inv(p3(f.S),F),F),J=F*P;
 const rs=[1n,2n].map(j=>{let b=mod((q*p.H+(P/3n)*j)*inv(p2(p.K),P),P);return a+F*mod((b-a)*inv(F,P),P)}).sort(cmp);
 assert(rs[0]!==rs[1],"two classes");
 return {J,rs};
}
function firsts(z,lo,n){let x=z.rs.map(a=>lo+mod(a-lo,z.J)),out=[];while(out.length<n){let j=x[0]<x[1]?0:1;out.push(x[j]);x[j]+=z.J}return out}
function greedy(lists){
 const edges=new Map(),m=lists.length;
 for(let i=0;i<m;i++)for(const v of lists[i]){if(!edges.has(v))edges.set(v,[]);edges.get(v).push(i)}
 const chosen=[],assigned=Array(m).fill(null);
 function augment(v,seen){for(const i of edges.get(v)){if(seen.has(i))continue;seen.add(i);if(assigned[i]===null||augment(assigned[i],seen)){assigned[i]=v;return true}}return false}
 for(const v of [...edges.keys()].sort(cmp)){if(augment(v,new Set()))chosen.push(v);if(chosen.length===m)break}
 return chosen;
}
function product(runs,q,lo,depth,old=false){
 const h=Math.min(depth,runs.length),zs=runs.map((_,i)=>classes(runs,i,h,q)),groups=new Map();
 for(let i=0;i<runs.length;i++){let [a,b]=runs[i], [A,B]=runs[(i+runs.length-1)%runs.length];let key=old?[A,B,a,b].join(","):a;if(!groups.has(key))groups.set(key,[]);groups.get(key).push(i)}
 let num=1n,den=1n,rank=[];
 for(const ids of groups.values()){
  const a=runs[ids[0]][0],v=old?firsts(zs[ids[0]],lo,ids.length):greedy(ids.map(i=>firsts(zs[i],lo,ids.length)));
  assert(v.length===ids.length,"matching full");
  for(const x of v){num*=p3(a)*x+q*(p3(a)-p2(a));den*=p3(a)*x}
  rank.push({ids,v});
 }
 return {num,den,rank,zs};
}
function primitive(r){return !r.some((_,d)=>d>0&&r.length%d===0&&r.every(([a,b],i)=>a===r[i%d][0]&&b===r[i%d][1]))}
function bitsRuns(w){let r=[],i=0;while(i<w.length){let a=0,b=0;while(w[i]===1){a++;i++}while(i<w.length&&w[i]===0){b++;i++}assert(a&&b,"runs");r.push([a,b])}return r}
function step(x,q){return x%2n===0n?x/2n:(3n*x+q)/2n}
let graphChecks=0;
for(let m=1;m<=3;m++){const size=4;for(let mask=0;mask<2**(m*size);mask++){
 let ls=Array.from({length:m},(_,i)=>Array.from({length:size},(_,j)=>Z(j)).filter(j=>mask&(1<<(i*size+Number(j)))));
 const got=greedy(ls);let best=[];
 function walk(i,used){if(i===m){let v=[...used].sort(cmp);if(v.length>best.length||v.length===best.length&&v.some((x,j)=>x!==best[j]&&v.slice(0,j).every((y,l)=>y===best[l])&&x<best[j]))best=v;return}walk(i+1,used);for(const x of ls[i])if(!used.has(x)){used.add(x);walk(i+1,used);used.delete(x)}}
 walk(0,new Set());assert(got.join(",")===best.join(","),"exhaustive matching");graphChecks++;
}}
let actual={seeds:0,cycles:0,crt:0,rank:0,products:0,capped:0};
for(let q=1n;q<=150n;q+=2n){if(q%3n===0n)continue;let done=new Set(),cycles=new Set();for(let x=1n;x<=q;x+=2n){if(gcd(x,3n*q)!==1n)continue;actual.seeds++;let y=x,path=[],seen=new Map(),resolved=false;for(let j=0;j<2000;j++){
 if(done.has(y)){resolved=true;break}
 if(seen.has(y)){let xs=path.slice(seen.get(y)),min=xs.reduce((a,b)=>a<b?a:b);if(!cycles.has(min)){cycles.add(min);actual.cycles++;
 let start=xs.findIndex((x,i)=>x%2n===1n&&xs[(i+xs.length-1)%xs.length]%2n===0n);xs=xs.slice(start).concat(xs.slice(0,start));let runs=bitsRuns(xs.map(x=>Number(x%2n))),vals=[],offset=0;
 for(const [a,b] of runs){vals.push(xs[offset]);offset+=a+b}
 const {K,S}=carry(runs,0,runs.length);
 for(const lo of [1n,min])for(let h=1;h<=3;h++){
 const P=product(runs,q,lo,h);
 for(let i=0;i<vals.length;i++){assert(P.zs[i].rs.includes(vals[i]%P.zs[i].J),"actual window");actual.crt++}
 for(const {ids,v} of P.rank){const r=ids.map(i=>vals[i]).sort(cmp);assert(v.every((x,j)=>x<=r[j]),"actual rank domination");actual.rank+=v.length}
 assert(P.num*p3(S)>=P.den*p2(K),"actual multiplier");actual.products++;
 }}resolved=true;break}
 seen.set(y,path.length);path.push(y);y=step(y,q)
 }if(resolved)for(const v of path)done.add(v);else actual.capped++;
}}
let st=20261214;const rand=n=>{st=(Math.imul(st,1664525)+1013904223)>>>0;return st%n};
function compose(total,m,balanced){if(balanced){const a=Array(m).fill(Math.floor(total/m));for(let i=0;i<total%m;i++)a[i]++;for(let i=m-1;i>0;i--){const j=rand(i+1);[a[i],a[j]]=[a[j],a[i]]}return a}const c=new Set();while(c.size<m-1)c.add(1+rand(total-1));const p=[0,...[...c].sort((a,b)=>a-b),total];return p.slice(1).map((v,i)=>v-p[i])}
function stats(){return {primitive:0,repeated:0,integral:0,counts:[1,101,1001].map(lo=>({lo,pass:[0,0,0,0],strict:[0,0,0]})),examples:[null,null,null]}}
function test(runs,out){
 if(!primitive(runs)){out.repeated++;return}
 out.primitive++;const {K,S,H}=carry(runs,0,runs.length),D=p2(K)-p3(S);assert(D>0n,"positive");
 const integral=H%D===0n;if(integral)out.integral++;
 for(const row of out.counts){
  const lo=Z(row.lo),a=[product(runs,1n,lo,1,true),...Array.from({length:3},(_,j)=>product(runs,1n,lo,j+1))];
  const pass=a.map(P=>P.num*p3(S)>=P.den*p2(K));
  for(let j=0;j<4;j++){if(pass[j])row.pass[j]++;if(j){assert(a[j].num*a[j-1].den<=a[j-1].num*a[j].den,"nested product");if(a[j].num*a[j-1].den<a[j-1].num*a[j].den)row.strict[j-1]++;if(pass[j-1]&&!pass[j]&&!out.examples[j-1])out.examples[j-1]={K,S,lo:row.lo,runs};}}
  if(integral&&H/D>=lo){let x=H/D,min=x;for(let i=0;i<K;i++){x=step(x,1n);if(x<min)min=x}if(min>=lo)assert(pass.every(Boolean),"integral cannot exclude")}
 }
}
const small=stats();
for(let k=2;k<=12;k++)for(let m=1;m<1<<k;m+=2){if(m&(1<<(k-1)))continue;const w=Array.from({length:k},(_,i)=>(m>>i)&1),s=w.reduce((a,b)=>a+b,0);if(p3(s)<p2(k))test(bitsRuns(w),small)}
const cells=[];
for(const [k,s] of [[27,17],[65,41],[149,94],[317,200],[485,306],[1539,971]]){
 const t=k-s,o=stats(),choices=[1,2,3,Math.max(1,Math.floor(t/8)),Math.max(1,Math.floor(t/4)),Math.max(1,Math.floor(t/2)),t];
 for(let j=0;j<70;j++){const m=j<56?choices[j%choices.length]:1+rand(t),a=compose(s,m,j%3===0),b=compose(t,m,j%3===0);test(a.map((v,i)=>[v,b[i]]),o)}
 cells.push({k,s,...o});
}
return {graphChecks,actual,small,cells};
}
console.log(JSON.stringify(experiment(),null,2));
