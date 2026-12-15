// Exact integer/BigInt experiments for edit/segmentation and joint congruence budgets.
// Run: node experiments/edit_factor_budget.js
console.log(JSON.stringify((() => {
 const gcd=(a,b)=>{a=Math.abs(a);b=Math.abs(b);while(b){[a,b]=[b,a%b]}return a};
 const lcm=(a,b)=>a/gcd(a,b)*b;
 const mod=(a,m)=>((a%m)+m)%m;
 const inv=(a,m)=>{if(m===1)return 0;for(let i=0;i<m;i++)if(mod(a*i,m)===1)return i;throw Error("inverse")};
 const check=(b,msg)=>{if(!b)throw Error(msg)};
 let state=937451;const rand=n=>{state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n};
 const word=(k,a,b,h)=>Array.from({length:k},(_,i)=>Math.floor(((i+1)*a+h)/b)-Math.floor((i*a+h)/b)).join("");
 const mech=[new Set([""])];
 for(let k=1;k<=10;k++){
  const slopes=new Map();for(let b=1;b<=k;b++)for(let a=0;a<=b;a++){let g=gcd(a,b);slopes.set(`${a/g}/${b/g}`,[a/g,b/g])}
  const sorted=[...slopes.values()].sort((x,y)=>x[0]*y[1]-y[0]*x[1]);let all=[...sorted];
  for(let i=1;i<sorted.length;i++){let [a,b]=sorted[i-1],[c,d]=sorted[i];all.push([a*d+c*b,2*b*d])}
  let out=new Set();for(const [a,b] of all){const cuts=new Set([0]);for(let j=1;j<=k;j++)cuts.add(mod(-j*a,b));for(const h of cuts)out.add(word(k,a,b,h))}
  check(out.size<=4*(k+1)**3,"mechanical count");mech.push(out)
 }
 const pieceMemo=new Map();
 function pieces(k,t){let key=`${k},${t}`;if(pieceMemo.has(key))return pieceMemo.get(key);let out=new Set();if(t===1)out=new Set(mech[k]);else for(let j=1;j<=k-t+1;j++)for(const x of mech[j])for(const y of pieces(k-j,t-1))out.add(x+y);pieceMemo.set(key,out);return out}
 function edits(w){let out=new Set([w]);for(let i=0;i<w.length;i++){out.add(w.slice(0,i)+w.slice(i+1));out.add(w.slice(0,i)+(w[i]==="0"?"1":"0")+w.slice(i+1))}for(let i=0;i<=w.length;i++)for(const b of ["0","1"])out.add(w.slice(0,i)+b+w.slice(i));return out}
 const dict=new Map();const choose=(n,k)=>{let a=1n;for(let j=1;j<=k;j++)a=a*BigInt(n-j+1)/BigInt(j);return a};
 function capacity(l,e){let a=0n,b=0n;for(let j=0;j<=e;j++){a+=choose(l+e,j);b+=choose(2*l+e,j)*2n**BigInt(j)}return BigInt(2*e+1)*a*4n**BigInt(e+1)*BigInt(Math.ceil(1+(l+e)/(e+1)))**BigInt(3*(e+1))*b}
 for(let l=1;l<=8;l++)for(let e=0;e<=Math.min(2,l);e++){
  let out=new Set();for(let k=Math.max(0,l-e);k<=l+e;k++)for(let b=0;b<=e;b++){
    let ss=pieces(k,b+1);for(let j=0;j<e-b;j++){const next=new Set();for(const w of ss)for(const v of edits(w))next.add(v);ss=next}
    for(const w of ss)if(w.length===l)out.add(w)
  }check(BigInt(out.size)<=capacity(l,e),"edit capacity");dict.set(`${l},${e}`,out)
 }
 const prefix=w=>{let N=[1],D=[1],C=[0];for(let i=0;i<w.length;i++){const b=+w[i];N.push(N[i]*(b?3:1));D.push(2*D[i]);C.push((b?3:1)*C[i]+b*D[i])}return {N,D,C}};
 function coeff(p,u,v,q){return [p.D[u]*p.N[v]-p.D[v]*p.N[u],q*(p.D[u]*p.C[v]-p.D[v]*p.C[u])]}
 function solve(A,B,m){const g=gcd(A,m);if(B%g)return null;const d=m/g;return [mod(-B/g*inv(A/g,d),d),d]}
 function merge(x,y){if(!x||!y)return null;let [a,d]=x,[b,f]=y,g=gcd(d,f);if((b-a)%g)return null;let k=mod((b-a)/g*inv(d/g,f/g),f/g);return [mod(a+d*k,lcm(d,f)),lcm(d,f)]}
 let congruenceChecks=0,over=0,under=0,example=null;const tables=new Map();
 for(let l=3;l<=8;l++)for(const [m1,m2] of [[5,5],[5,7],[7,7],[5,35],[11,7]]){
  const M=lcm(m1,m2),obs=[[0,2,m1],[0,l,m2]],counts=new Map();
  for(let j=0;j<2**l;j++){
    const w=j.toString(2).padStart(l,"0"),p=prefix(w);let sys=[0,1],marg=[];
    for(const [u,v,m] of obs){let [A,B]=coeff(p,u,v,1),r=solve(A,B,m);marg.push(r?M/r[1]:0);sys=merge(sys,r)}
    let cnt=sys?M/sys[1]:0,brute=0;
    for(let a=0;a<M;a++)if(obs.every(([u,v,m])=>{let [A,B]=coeff(p,u,v,1);return mod(A*a+B,m)===0}))brute++;
    check(cnt===brute,"joint CRT");congruenceChecks++;if(cnt*M>marg[0]*marg[1]){over++;if(!example)example={w,l,m1,m2,joint:cnt,modulus:M,marg}}if(cnt*M<marg[0]*marg[1])under++;
    counts.set(w,cnt)
  }
  let caps=[0,0,0];for(let e=0;e<=2;e++)for(const w of dict.get(`${l},${e}`))caps[e]+=counts.get(w);
  tables.set(`${l},${m1},${m2}`,{M,obs,counts,caps})
 }
 const step=x=>x%2n?(3n*x+1n)/2n:x/2n;
 const orbit=(x,n)=>{let xs=[],seen=new Set();for(let i=0;i<=n&&!seen.has(x);i++){seen.add(x);xs.push(x);x=step(x)}return xs};
 const bits=xs=>xs.slice(0,-1).map(x=>String(x%2n)).join("");
 let alignmentWindows=0,cheapWindows=0,constructed=0,openCases=0,openChecks=0,eligible=0,cheapEligible=0,nonvacuous=0;
 function checkAlignment(w,cost){for(let l=1;l<=Math.min(8,w.length);l++)for(let i=0;i+l<=w.length;i++){let t=cost.slice(i,i+l).reduce((a,b)=>a+b,0);alignmentWindows++;if(t<=Math.min(2,l)){check(dict.get(`${l},${t}`).has(w.slice(i,i+l)),"alignment dictionary");cheapWindows++}}}
 // Arbitrary legal prefixes, with variable slopes, insertions, deletions and substitutions.
 function biginv(a,m){let b=m,x=1n,y=0n;while(b){let q=a/b;[a,b]=[b,a-q*b];[x,y]=[y,x-q*y]}return ((x%m)+m)%m}
 for(let z=0;z<160;z++){
  let w="",cost=[],pending=0,changes=0;
  const emit=(b,e)=>{w+=b;cost.push(pending+e);pending=0};
  for(let p=0,parts=1+rand(4);p<parts;p++){
    if(p){pending++;changes++}let k=10+rand(20),b=3+rand(15),a=rand(b+1),v=word(k,a,b,rand(b));
    for(const bit of v){let op=rand(20);if(op===0){pending++;changes++;continue}if(op===1){emit(String(rand(2)),1);changes++}if(op===2){emit(bit==="1"?"0":"1",1);changes++}else emit(bit,0)}
  }
  check(cost.reduce((a,b)=>a+b,0)<=changes,"total cost");let C=0n,N=1n,D=1n;for(const b of w){if(b==="1"){C=3n*C+D;N*=3n}D*=2n}
  let x=((-C*biginv(N,D))%D+D)%D+D*D;let xs=orbit(x,w.length);check(xs.length===w.length+1&&bits(xs)===w,"legal lift");checkAlignment(w,cost);constructed++
 }
 for(let seed=3;seed<1500;seed++){
  let xs=orbit(BigInt(seed),100),w=bits(xs),n=w.length;if(n<3)continue;
  let cost=[],E=0;for(let i=0;i<n;){let k=Math.min(n-i,6+rand(12)),s=[...w.slice(i,i+k)].reduce((a,b)=>a+Number(b),0),v=word(k,s,k,rand(k));
   for(let j=0;j<k;j++){let c=Number(v[j]!==w[i+j])+Number(i>0&&j===0);cost.push(c);E+=c}i+=k
  }
  checkAlignment(w,cost);openCases++;
  let l=3+rand(Math.min(8,n)-2),pair=[[5,5],[5,7],[7,7],[5,35],[11,7]][rand(5)],tab=tables.get(`${l},${pair[0]},${pair[1]}`);
  let H=BigInt(tab.M)*2n**BigInt(l),V=0,errs=0,cheap=[0,0,0],seen=new Set();
  for(let i=0;i+l<=n;i++){
   if(xs[i]>H||!tab.obs.every(([u,v,m])=>(xs[i+u]-xs[i+v])%BigInt(m)===0n))continue;
   let f=w.slice(i,i+l),key=f+":"+xs[i]%BigInt(tab.M);check(!seen.has(key),"factor CRT injective");seen.add(key);
   let t=cost.slice(i,i+l).reduce((a,b)=>a+b,0);V++;errs+=t;for(let e=0;e<=2;e++)if(t<=e){cheap[e]++;check(dict.get(`${l},${e}`).has(f),"eligible factor dictionary")}
  }
  check(errs<=l*E,"overlap charge");eligible+=V;
  for(let e=0;e<=2;e++){check(cheap[e]<=tab.caps[e],"joint capacity");check((e+1)*(V-tab.caps[e])<=l*E,"joint budget");openChecks++;cheapEligible+=cheap[e];if(V>tab.caps[e])nonvacuous++}
 }
 // A two-edit phase slip relative to the same alternating reference.
 let v="10".repeat(64),w=v.slice(0,32)+"0"+v.slice(32,96)+v.slice(97);check(w.length===v.length,"phase slip length");
 let hamming=[...w].filter((b,i)=>b!==v[i]).length;
 return {mechanical_language_sizes:mech.map(x=>x.size),dictionary_sizes:[...dict].map(([key,value])=>[key,value.size]),joint_congruence_checks:congruenceChecks,more_than_independence:over,less_than_independence:under,example,constructed_legal_prefixes:constructed,alignment_windows:alignmentWindows,cheap_windows:cheapWindows,open_cases:openCases,open_budget_checks:openChecks,eligible_starts:eligible,cheap_eligible_counts:cheapEligible,nonvacuous_joint_budgets:nonvacuous,phase_slip:{length:v.length,edit_upper_bound:2,hamming}};
})(),null,2));
