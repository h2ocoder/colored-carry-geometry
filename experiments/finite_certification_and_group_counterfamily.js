#!/usr/bin/env node
// Uniform finite rational-complement certification and packed-cycle counterfamilies.
function experiment() {
  "use strict";
  const assert=(v,msg)=>{if(!v)throw Error(msg)}, abs=x=>x<0n?-x:x;
  const gcd=(a,b)=>{a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a};
  const mod=(x,m)=>(x%m+m)%m;
  function bitlen(x){return x===0n?0:x.toString(2).length}
  function ceilLog2(x){assert(x>=1n,"positive log");return BigInt(bitlen(x-1n))}
  function height(a,q){return abs(a)<=q?0n:ceilLog2((abs(a)+q-1n)/q)}
  function step(a,q=1n){return a%2n===0n?a/2n:(3n*a+q)/2n}
  const groups=new Map();
  function group(r){if(groups.has(r))return groups.get(r);const G=new Set([1n%r]),todo=[1n%r];for(let i=0;i<todo.length;i++)for(const m of [2n,3n]){const z=todo[i]*m%r;if(!G.has(z)){G.add(z);todo.push(z)}}groups.set(r,G);return G}
  function capacity(a,q){assert(gcd(a,q)===1n,"reduced candidate");let d=q;while(d%3n===0n)d/=3n;return (q/d)*BigInt(group(d).size)}
  function bounds(x,a,q){
    const b=ceilLog2(x),h=height(a,q),C=capacity(a,q),cq=ceilLog2(q),N=8n*b+6n*(h+C)+64n;
    const L=2n*N+(b>=h+cq?b:h+cq)+1n;
    const c=ceilLog2(N+1n);
    assert(8n*c<=N,"log estimate");
    assert(7n*N>34n*b+17n*c+27n*(h+C),"strict height contradiction");
    return {N,L,b,h,C};
  }
  function reduce(a,q){const g=gcd(a,q);return [a/g,q/g]}
  function trueCompanion(seed){
    let x=seed,word=[],seen=new Set();
    while(x!==1n&&x!==2n){
      assert(!seen.has(x)&&word.length<2000,"observed trivial basin only");
      seen.add(x);word.push(x%2n===1n);x=step(x);
    }
    let [a,q]=[x===1n?2n:1n,1n];
    for(let i=word.length-1;i>=0;i--){
      if(word[i])a*=2n;
      else [a,q]=reduce(2n*a-q,3n*q);
    }
    let y=seed,z=a;
    for(let i=0;i<word.length+2;i++){
      assert(mod(y,2n)!==mod(z,2n),"true prefix");
      y=step(y);z=step(z,q);
    }
    assert((y===1n&&z===2n*q)||(y===2n&&z===q),"aligned trivial cycle");
    return {a,q,steps:word.length};
  }
  function valuation(a){assert(a!==0n,"nonzero difference");a=abs(a);let n=0;while(a%2n===0n){a/=2n;n++}return n}
  function directMismatch(x,a,q,idx){
    for(let i=0;i<idx;i++){assert(mod(x,2n)!==mod(a,2n),"prior complementary digit");x=step(x);a=step(a,q)}
    assert(mod(x,2n)===mod(a,2n),"first mismatch");
  }
  const seeds=Array.from({length:64},(_,i)=>BigInt(i+1));
  seeds.push(27n,6171n,837799n,670617279n,2n**40n,2n**80n);
  let tested=0,trueCount=0,falseCount=0,directDigits=0,maxMismatch=0,minimumSlack=null,cosetSavings=0,constructed=0;
  let example=null;
  const exactTrue=[];
  function check(x,aRaw,qRaw,truth,doDirect=true){
    const [a,q]=reduce(aRaw,qRaw),{N,L,C,h}=bounds(x,a,q);
    const diff=a*truth.q-truth.a*q;tested++;
    if(C<q)cosetSavings++;
    if(diff===0n){trueCount++;return}
    falseCount++;
    const n=valuation(diff);
    assert(BigInt(n)<L,"uniform finite certification");
    if(doDirect){directMismatch(x,a,q,n);directDigits+=n+1}
    const slack=L-BigInt(n);
    if(minimumSlack===null||slack<minimumSlack)minimumSlack=slack;
    if(n>maxMismatch){maxMismatch=n;example={x:x.toString(),a:a.toString(),q:q.toString(),h:h.toString(),C:C.toString(),N:N.toString(),L:L.toString(),first_mismatch:n}}
  }
  for(const x of seeds){
    const truth=trueCompanion(x);check(x,truth.a,truth.q,truth);
    if(x===837799n||x===2n**80n)exactTrue.push({x:x.toString(),preperiod:truth.steps,denominator_bits:bitlen(truth.q),certificate_length:bounds(x,truth.a,truth.q).L.toString()});
    for(let q=1n;q<=31n;q+=2n)for(let a=-2n*q;a<=2n*q;a++){
      if(gcd(a,q)!==1n)continue;
      check(x,a,q,truth);
    }
    // Construct approximants by adding a power of two to the true numerator.
    // Their exact matching length can be made arbitrarily large as height grows.
    for(const n of [8,32,64,128,256]){
      const a=truth.a+truth.q*(1n<<BigInt(n));
      assert(valuation(a*truth.q-truth.a*truth.q)===n,"prescribed match length");
      check(x,a,truth.q,truth);constructed++;
    }
  }
  assert(3n**17n<2n**27n,"power ratio");
  for(let m=8n;m<=1000n;m++)assert(8n*m+8n<=2n**m,"explicit logarithm inequality");
  // Large-minimum packed rational cycles. All comparisons are exact.
  const targets=[1n,10n,100n,1000n];
  const cases=new Map(targets.map(M=>[M,[]]));
  let pow3=1n,scanned=0,phaseChecks=0;
  function cycle(a,q,ones,zeros){
    const start=a;
    for(let j=0;j<ones+zeros;j++){
      assert(a>0n&&Number(a%2n)===Number(j<ones),"packed orbit parity");
      a=step(a,q);phaseChecks++;
    }
    assert(a===start,"packed orbit return");
  }
  for(let s=1;s<=60000;s++){
    pow3*=3n;const k=bitlen(pow3),t=k-s,D=(1n<<BigInt(k))-pow3;
    scanned=s;
    if(s<12||t<1||10000*t>3693*k)continue;
    const H=pow3-(1n<<BigInt(s));
    for(const M of targets){
      if(cases.get(M).length>=3)continue;
      if(4n*M*D<pow3||2n*M*D>pow3)continue;
      if((1n<<BigInt(s))-1n<=4n*M)continue;
      assert(M*D<H&&H<4n*M*D,"original minimum in bounded large window");
      const [a,q]=reduce(H,D);
      assert(q>1n,"not an integral original");
      const Dt=(1n<<BigInt(k))-3n**BigInt(t),Ht=3n**BigInt(t)-(1n<<BigInt(t));
      const [b,r]=reduce(Ht,Dt);
      assert(r>1n&&gcd(r,6n)===1n,"companion denominator");
      assert(r>=(1n<<BigInt(k-2*t)),"exponential denominator lower bound");
      const I=Math.floor(k/8),J=Math.floor(k/16);
      assert((1n<<BigInt(I))*3n**BigInt(J)<r,"distinct small products below modulus");
      cycle(a,q,s,t);cycle(b,r,t,s);
      cases.get(M).push({k,s,t,original_denominator_bits:bitlen(q),companion_denominator_bits:bitlen(r),group_order_lower_bound:(BigInt(I+1)*BigInt(J+1)).toString()});
    }
    if(targets.every(M=>cases.get(M).length===3))break;
  }
  assert(targets.every(M=>cases.get(M).length===3),"sample targets reached");
  return {uniform_certification:{seed_cases:seeds.length,candidates:tested,true_candidates:trueCount,false_candidates:falseCount,direct_parity_comparisons:directDigits,constructed_long_matches:constructed,coset_savings:cosetSavings,max_false_match:maxMismatch,min_certificate_slack:minimumSlack.toString(),longest_false_match_example:example,true_candidate_examples:exactTrue},packed_family:{searched_s_through:scanned,cycle_step_checks:phaseChecks,examples:targets.map(M=>({minimum_lower_bound:M.toString(),cases:cases.get(M)}))}};
}
console.log(JSON.stringify(experiment(),null,2));
