// Exact integer tests of grammar-height bounds and high-complexity finite words.
function check(){
 const A=(b,m)=>{if(!b)throw Error(m)},abs=x=>x<0n?-x:x,bl=x=>x.toString(2).length;
 function affine(w){let N=1n,D=1n,c=0n;for(const b of w){if(b==="1"){N*=3n;c=3n*c+D}D*=2n}return {N,D,c}}
 function replay(x,w){let a=[x];for(const b of w){A((x%2n).toString()===b,"parity");x=b==="1"?(3n*x+1n)/2n:x/2n;A(x>0n,"positive");a.push(x)}return a}
 function realize(w){const {N,D,c}=affine(w);let inv=1n;for(let k=1;k<w.length;k*=2)inv=(inv*(2n-N*inv))%D;let r=((-c*inv)%D+D)%D;for(let t=1n;;t++){let a=replay(r+t*D,w);if(new Set(a).size===a.length)return a}}
 let rng=173925;function rnd(n){rng=(Math.imul(rng,1664525)+1013904223)>>>0;return (rng>>>8)%n}
 function grammar(w){let rules=[],memo=new Map();function add(s){if(memo.has(s))return memo.get(s);let r;if(s.length===1)r={w:s};else{let d=1;while(d<=s.length/2&&(s.length%d||s.slice(0,d).repeat(s.length/d)!==s))d++;if(d<=s.length/2)r={w:s,u:add(s.slice(0,d)),t:s.length/d};else {let k=Math.floor(s.length/2);r={w:s,u:add(s.slice(0,k)),v:add(s.slice(k))}}}let i=rules.length;rules.push(r);memo.set(s,i);return i}let root=add(w);return {rules,root}}
 let segments=0,synthetic=0,cycle=0,powerChecks=0,reuse=0,events=0,totalSteps=0,maxSteps=0,maxGrammar=0,maxSeedBits=0,maxRun=0,maxPower=0,highComplexity=[];
 function inspect(g,a,isCycle=false){let {rules,root}=g,seen=new Set(),reachable=new Set(),p=0,e=0,h=bl(a[0]);function reach(i){if(reachable.has(i))return;reachable.add(i);let r=rules[i];if(r.u!==undefined)reach(r.u);if(r.v!==undefined)reach(r.v)}reach(root);
 function visit(i){let r=rules[i],old=p,start=p;if(seen.has(i)){p+=r.w.length;A(h+p<=2*(h+old),"reuse potential");e++;reuse++;return}
 if(r.u===undefined){p++;A(h+p<=2*(h+old),"terminal potential");e++}
 else if(r.v!==undefined){visit(r.u);visit(r.v)}
 else{visit(r.u);old=p;let l=rules[r.u].w.length,t=r.t;A(t>=2,"power multiplicity");let {N,D,c}=affine(rules[r.u].w),x=a[start],z=a[start+l*t],L=(N-D)*x+c,R=(N-D)*z+c,Dt=D**BigInt(t),Nt=N**BigInt(t);A(L!==0n&&Dt*R===Nt*L&&L%Dt===0n,"nonzero repeat divisibility");A(abs(L)<=3n**BigInt(l)*(x+1n),"height");A(t*l<=bl(x)+2*l,"repeat length");A(bl(x)<=h+start,"prefix height");p=start+l*t;A(h+p<=2*(h+old),"power potential");powerChecks++;maxPower=Math.max(maxPower,t);e++}
 seen.add(i);A(p===start+r.w.length,"length")}
 visit(root);A(p===a.length-1&&e<=reachable.size,"event count");A(BigInt(p)<=(2n**BigInt(reachable.size)-1n)*BigInt(h),"grammar bound");segments++;if(isCycle)cycle++;events+=e;totalSteps+=p;maxSteps=Math.max(maxSteps,p);maxGrammar=Math.max(maxGrammar,reachable.size);maxSeedBits=Math.max(maxSeedBits,h);maxRun=Math.max(maxRun,p/h)}
 for(let i=2;i<=2500;i++){let x=BigInt(i),a=[x],s="",seen=new Set(a);for(let j=0;j<256;j++){let b=x%2n,y=b?(3n*x+1n)/2n:x/2n;if(seen.has(y))break;s+=b.toString();a.push(y);seen.add(y);x=y}if(s)inspect(grammar(s),a)}
 for(let j=0;j<320;j++){let rules=[{w:"0"},{w:"1"}];for(let k=0;k<10;k++){let u=rnd(rules.length),v=rnd(rules.length),t=2+rnd(11),r=rnd(2)?{u,v,w:rules[u].w+rules[v].w}:{u,t,w:rules[u].w.repeat(t)};if(r.w.length<=2048)rules.push(r)}let root=rules.length-1,w=rules[root].w;inspect({rules,root},realize(w));synthetic++}
 inspect(grammar("10"),[1n,2n,1n],true);
 // A fixed short algorithm generates all k-bit strings; encode 0/1 as distinct growing blocks.
 for(let k=2;k<=8;k++){let w="";for(let i=0;i<2**k;i++)for(let b of i.toString(2).padStart(k,"0"))w+=b==="0"?"1110":"1101";let a=realize(w);A(a.slice(1).every(x=>x>a[0]),"strictly above start");let distinct=new Set();for(let i=0;i+4*k<=w.length;i++)distinct.add(w.slice(i,i+4*k));A(distinct.size>=2**k,"distinct factors");let g=grammar(w);A(distinct.size<=(4*k-1)*g.rules.length,"factor bound");inspect(g,a);highComplexity.push({k,steps:w.length,seed_bits:bl(a[0]),distinct_factors:distinct.size,grammar_lower_bound:Math.ceil(distinct.size/(4*k-1)),constructed_rules:g.rules.length})}
 // Endpoint distinctness essential: 1 repeats 10 forever, contradicts any fixed bound.
 let w="10".repeat(64),a=replay(1n,w),g=grammar(w);A(BigInt(w.length)>(2n**BigInt(g.rules.length)-1n)*BigInt(bl(a[0]))&&a.at(-1)===a[0],"cycle counterexample");
 return {segments,synthetic,primitive_cycles:cycle,power_checks:powerChecks,reuse_checks:reuse,event_checks:events,total_steps:totalSteps,max_steps:maxSteps,max_grammar_rules:maxGrammar,max_seed_bits:maxSeedBits,max_repetition_count:maxPower,max_duration_over_seed_bits:Math.round(maxRun*1000)/1000,high_complexity:highComplexity,nonprimitive_cycle_counterexample:{steps:w.length,rules:g.rules.length}}
}
console.log(JSON.stringify(check(),null,2));
