'use strict';
// Exact scalar run enumeration; all affine arithmetic uses BigInt.
const assert=require('node:assert/strict');
const limit=Number(process.argv[2]||100000);
const cap=10000;
function gcd(a,b){while(b){[a,b]=[b,a%b]}return a<0n?-a:a;}
function val(n,p){assert(n!==0n);let k=0;while(n%p===0n){n/=p;k++;}return k;}
function motif(labels){let N=1n,D=1n,c=0n,S=0,K=0;for(const j of labels){const n=3n**BigInt(j),d=2n**BigInt(j+1),e=3n**BigInt(j-1)-2n**BigInt(j-1);c=n*c+e*D;N*=n;D*=d;S+=j;K+=j+1;}const g=gcd(c,N-D);return {N,D,c,m:c/g,q:(N-D)/g,S,K};}
function* runs(seed){let n=BigInt(seed),steps=0,index=0;while(n>1n&&n%2n===0n){n/=2n;steps++;}while(n>1n&&steps<cap){let start=n,a=0,e=0;while(n%2n){n=(3n*n+1n)/2n;a++;steps++;if(steps>=cap)throw Error('step cap: '+seed);}while(n%2n===0n){n/=2n;e++;steps++;}yield {start,end:n,a,e,index:index++};}if(n!==1n)throw Error('step cap: '+seed);}
const out={seeds:limit,runs:0,interfaces:0,exactValuations:0,orbitCollisionSeeds:0,distinctCollisionPairs:0,first:[],maxMultiplicity:0};const pairs=new Set(),global=new Map(),globalPairs=new Set();out.globalCollisionExamples=[];out.globalMaxMultiplicity=0;out.pairedEdges=0;out.pairedClasses=0;out.pairedDistinctCollisions=0;const paired=new Map();
for(let seed=1;seed<=limit;seed++){
 const groups=[],seen=new Map();let blocks=[];
 function flush(){if(blocks.length)groups.push(blocks);blocks=[];}
 for(const r of runs(seed)){out.runs++;if(r.e!==1||r.start%6n!==1n||r.end%6n!==1n){flush();continue;}const x=(r.start-1n)/6n,z=(r.end-1n)/6n;if(x<=0n||z<=0n){flush();continue;}const A=r.a===1;const last=blocks.at(-1);if(last&&last.A===A){assert.equal(last.z,x);last.z=z;last.labels.push(r.a);}else blocks.push({A,x,z,labels:[r.a],index:r.index});}flush();
 let collided=false;
 function add(type,y,M,u,index){let a=type==='valley'?M.q*y:-(M.q*y+M.m),b=M.m;const g=gcd(a,b);a/=g;b/=g;const U=type==='valley'?u:M.S,V=type==='valley'?M.K:2*u;
 assert.equal(val(a,3n),U);assert.equal(val(a+b,2n),V);out.exactValuations+=2;out.interfaces++;
 const key=a+'/'+b,entry={type,y:String(y),r:key,u,S:M.S,K:M.K,m:String(M.m),q:String(M.q),index};const prev=seen.get(key)||[];
 const all=global.get(key)||[];for(const p of all)if(p.y!==entry.y){const pk=[p.type+':'+p.y,entry.type+':'+entry.y].sort().join('|')+'@'+key;if(!globalPairs.has(pk)){globalPairs.add(pk);if(out.globalCollisionExamples.length<8)out.globalCollisionExamples.push({first:p,second:entry});}}if(!all.some(p=>p.y===entry.y))all.push(entry);global.set(key,all);out.globalMaxMultiplicity=Math.max(out.globalMaxMultiplicity,all.length);
 for(const p of prev)if(p.y!==entry.y){collided=true;const pk=[p.type+':'+p.y,entry.type+':'+entry.y].sort().join('|')+'@'+key;if(!pairs.has(pk)){pairs.add(pk);if(out.first.length<12)out.first.push({seed,first:p,second:entry});}}
 if(!prev.some(p=>p.y===entry.y))prev.push(entry);seen.set(key,prev);out.maxMultiplicity=Math.max(out.maxMultiplicity,prev.length);
 }
 for(const g of groups)for(let i=2;i+2<g.length;i++){
 const [l,a,b,c,r]=g.slice(i-2,i+3);if(l.A||!a.A||b.A||!c.A||r.A)continue;
 const M=motif(b.labels),Y=b.x,Z=b.z;assert.equal(M.D*Z,M.N*Y+M.c);assert.equal(gcd(M.c,6n),1n);
 const v=M.q*Y,p=-(M.q*Z+M.m),d=M.m;assert.equal(M.D*p,-M.N*(v+d));
 const gv=gcd(v,d),gp=gcd(p,d),key=(v/gv)+'/'+(d/gv)+';'+(p/gp)+'/'+(d/gp);
 const old=paired.get(key);if(old){assert.equal(old.S,M.S);assert.equal(old.K,M.K);assert.equal(old.Y*Z,Y*old.Z);assert.equal(old.Y*M.c,Y*old.c);if(old.Y!==Y){out.pairedDistinctCollisions++;assert.notEqual(old.c,1n);assert.notEqual(M.c,1n);}}else paired.set(key,{Y,Z,S:M.S,K:M.K,c:M.c});out.pairedEdges++;
 }
 for(const g of groups)for(let i=1;i+2<g.length;i++){
 const p=g[i-1],a=g[i],b=g[i+1],c=g[i+2];
 if(!p.A&&a.A&&!b.A&&c.A){const M=motif(b.labels);add('valley',a.z,M,a.labels.length,b.index);}
 if(p.A&&!a.A&&b.A&&!c.A){const M=motif(a.labels);add('peak',a.z,M,b.labels.length,b.index);}
 }
 if(collided)out.orbitCollisionSeeds++;
}
// Explicit collision at both endpoints of a fully flanked maximal motif.
const witness=[];
for(const [x,labels] of [[10915367n,[2,1,3,2,1,2]],[7992673n,[3,1,2,3,1,3]]]){
 const rr=[...runs(6n*x+1n)].slice(0,6);assert.deepEqual(rr.map(r=>r.a),labels);assert(rr.every(r=>r.e===1));
 const M=motif(labels.slice(2,4)),Y=(rr[2].start-1n)/6n,Z=(rr[3].end-1n)/6n;
 assert.equal(M.q*Y%M.m,0n);assert.equal(M.q*Z%M.m,0n);assert.equal(M.D*Z,M.N*Y+M.c);
 witness.push({seed:String(6n*x+1n),labels,Y:String(Y),Z:String(Z),rv:String(M.q*Y/M.m),rp:String(-M.q*Z/M.m-1n),c:String(M.c)});
}
assert.equal(witness[0].rv,witness[1].rv);assert.equal(witness[0].rp,witness[1].rp);assert.notEqual(witness[0].Y,witness[1].Y);
out.explicitPairedCollision=witness;out.pairedClasses=paired.size;
out.distinctCollisionPairs=pairs.size;out.globalDistinctCollisionPairs=globalPairs.size;out.globalClasses=global.size;console.log(JSON.stringify(out,null,2));
