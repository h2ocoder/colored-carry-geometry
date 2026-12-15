// Exact finite tests of forward and reverse grammar copy budgets.
function check(){
 const A=(b,m)=>{if(!b)throw Error(m)},abs=x=>x<0n?-x:x,fl2=x=>x>0n?x.toString(2).length-1:0,fl3=x=>{let k=0;while(x>=3n){x/=3n;k++}return k},scale=1n<<24n;
 function replay(x,w){let a=[x];for(const b of w){A(String(x%2n)===b,"legal parity");x=b==="1"?(3n*x+1n)/2n:x/2n;A(x>0n,"positive");a.push(x)}return a}
 function realize(w){let N=1n,D=1n,c=0n;for(const b of w){if(b==="1"){N*=3n;c=3n*c+D}D*=2n}let inv=1n;for(let k=1;k<w.length;k*=2)inv=inv*(2n-N*inv)%D;let r=((-c*inv)%D+D)%D;for(let t=1n;;t++){let a=replay(r+t*D,w);if(new Set(a).size===a.length)return a}}
 function grammar(w){let rules=[],memo=new Map();function add(s){if(memo.has(s))return memo.get(s);let r={w:s};if(s.length>1){let d=1;while(d<=s.length/2&&(s.length%d||s.slice(0,d).repeat(s.length/d)!==s))d++;if(d<=s.length/2){r.u=add(s.slice(0,d));r.t=s.length/d}else{let k=s.length>>1;r.u=add(s.slice(0,k));r.v=add(s.slice(k))}}let i=rules.length;rules.push(r);memo.set(s,i);return i}return {rules,root:add(w)}}
 let rng=935721;function rnd(n){rng=(Math.imul(rng,1664525)+1013904223)>>>0;return (rng>>>8)%n}
 let segments=0,steps=0,forwardCopies=0,reverseCopies=0,forwardEvents=0,reverseEvents=0,overlapCopies=0,rangeChecks=0,lowVisitChecks=0,lowVisitWindows=0,strictImprovement=0,maxWeightedForward=0,maxWeightedReverse=0,maxN=0,maxCopy=0,examples=[];
 function inspect(g,a,tag=""){
  let {rules,root}=g,w=rules[root].w,n=w.length;A(a.length===n+1&&new Set(a.slice(0,n)).size===n,"distinct inputs");
  let mn=a[0],mx=a[0],forward=[],reverse=[],odd=[0];for(let i=0;i<n;i++){if(a[i]<mn)mn=a[i];if(a[i]>mx)mx=a[i];forward.push(Math.max(1,fl2(mx-mn)));odd.push(odd[i]+Number(w[i]))}
  mn=a[n];mx=a[n];for(let j=n-1;j>=0;j--){let x=a[j+1];if(x<mn)mn=x;if(x>mx)mx=x;reverse[j]=Math.max(1,fl3(mx-mn))}
  let vals=[];
  for(let rev of [false,true]){
   let p=0,done=new Map(),reached=new Set(),e=0,lits=0,weight=0n,copyN=0;
   function event(len,source){let cost=0n;if(source===null){A(len===1,"literal");lits++}else{A(source<p,"previous source");let cur=rev?n-p:p,src=rev?n-source:source,L=rev?odd[cur]-odd[cur-len]:len,delta=abs(a[cur]-a[src]);A(delta>0n&&delta%(BigInt(rev?3:2)**BigInt(L))===0n,"copy congruence");A(L<=(rev?reverse[cur-1]:forward[cur]),"range bound");rangeChecks++;copyN++;if(source+len>p)overlapCopies++;maxCopy=Math.max(maxCopy,len)}
    for(let j=p;j<p+len;j++){let i=rev?n-1-j:j;if(!rev||w[i]==="1")cost+=scale/BigInt(rev?reverse[i]:forward[i])}A(cost<=scale,"per-event reciprocal budget");weight+=cost;p+=len;e++;
   }
   function visit(i){reached.add(i);let r=rules[i],start=p;if(done.has(i)){event(r.w.length,done.get(i));return}if(r.u===undefined)event(1,null);else if(r.v!==undefined){visit(rev?r.v:r.u);visit(rev?r.u:r.v)}else{visit(r.u);event((r.t-1)*rules[r.u].w.length,start)}done.set(i,start);A(p-start===r.w.length,"traversal length")}
   visit(root);A(p===n&&e===reached.size-lits+1,"event count");A(weight<=scale*BigInt(e),"weighted budget");
   let maxF=Math.max(...forward),maxR=Math.max(...reverse);if(!rev){A(n<=lits+(e-lits)*maxF,"global range budget");forwardCopies+=copyN;forwardEvents+=e;maxWeightedForward=Math.max(maxWeightedForward,Number(weight)/Number(scale));let h=a[0].toString(2).length;
    // r=log2(3/2)<3/5; h=bit_length(x0)>=log2(x0+1).
    A((3n*BigInt(n)+5n*BigInt(h))*5n**BigInt(e)<=5n*BigInt(h)*8n**BigInt(e),"improved universal bound");
    if(BigInt(n)>0n&&5n*(8n**BigInt(e)-5n**BigInt(e))<3n*(2n**BigInt(e)-1n)*5n**BigInt(e))strictImprovement++;
   }else{A(odd[n]<=lits+(e-lits)*maxR,"reverse global odd budget");reverseCopies+=copyN;reverseEvents+=e;maxWeightedReverse=Math.max(maxWeightedReverse,Number(weight)/Number(scale))}
   vals.push({events:e,weighted_floor:Number(weight/scale),rules:reached.size});
  }
  // Starts in (0,2^m] give pairwise different m-bit words, even with no cap between visits.
  for(let m of [2,3,4,5,6,8,10,12,16,24,32,48,64]){if(m>n)continue;let set=new Set(),V=0;for(let i=0;i+m<=n;i++)if(a[i]<=1n<<BigInt(m)){let f=w.slice(i,i+m);A(!set.has(f),"low visit factor injection");set.add(f);V++}let nonterminal=vals[0].events-1;A(V<=nonterminal*(m-1),"low visit grammar bound");lowVisitChecks++;lowVisitWindows+=V}
  segments++;steps+=n;maxN=Math.max(maxN,n);if(tag)examples.push({tag,n,seed_bits:a[0].toString(2).length,peak_bits:Math.max(...a.map(x=>x.toString(2).length)),forward:vals[0],reverse:vals[1]});
 }
 for(let i=2;i<=1800;i++){let x=BigInt(i),a=[x],s="",seen=new Set(a);for(let j=0;j<512;j++){let b=x%2n,y=b?(3n*x+1n)/2n:x/2n;if(seen.has(y))break;s+=String(b);a.push(y);seen.add(y);x=y}if(s)inspect(grammar(s),a,i===27?"seed 27":i===703?"seed 703":"")}
 for(let j=0;j<180;j++){let rules=[{w:"0"},{w:"1"}];for(let k=0;k<9;k++){let u=rnd(rules.length),v=rnd(rules.length),t=2+rnd(9),r=rnd(2)?{u,v,w:rules[u].w+rules[v].w}:{u,t,w:rules[u].w.repeat(t)};if(r.w.length<=1024)rules.push(r)}let root=rules.length-1;inspect({rules,root},realize(rules[root].w))}
 inspect(grammar("10"),[1n,2n,1n],"primitive cycle");
 for(let k of [32,128,512]){let w="1110".repeat(k);inspect(grammar(w),realize(w),"repeated expanding base")}
 let w="10".repeat(128),a=replay(1n,w);A(new Set(a.slice(0,-1)).size===2&&w.length>4,"nonprimitive exception");
 // Reverse copies charge odd inputs, not length: 0^64 from 2^64.
 let zeros=replay(1n<<64n,"0".repeat(64));A(zeros[63]===2n&&zeros[64]===1n&&fl3(zeros[63]-zeros[64])===0,"reverse length counterexample");
 // On the primitive 10 cycle, the two weighted budgets are 2 and 1, but E=2.
 A(examples.find(e=>e.tag==="primitive cycle").forward.weighted_floor+examples.find(e=>e.tag==="primitive cycle").reverse.weighted_floor>2,"do not add budgets");

 return {segments,steps,forward_copies:forwardCopies,reverse_copies:reverseCopies,forward_events:forwardEvents,reverse_events:reverseEvents,overlapping_copy_events:overlapCopies,range_checks:rangeChecks,low_visit_checks:lowVisitChecks,low_visit_windows:lowVisitWindows,strict_universal_bound_improvements:strictImprovement,max_weighted_forward_approx:maxWeightedForward,max_weighted_reverse_approx:maxWeightedReverse,max_steps:maxN,max_copy_length:maxCopy,examples};
}
console.log(JSON.stringify(check(),null,2));
