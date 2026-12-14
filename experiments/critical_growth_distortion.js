#!/usr/bin/env node
// Exact finite checks of lattice norm distortion and scalar critical surplus.
function experiment(){
  const A=(p,m)=>{if(!p)throw Error(m)}, B=BigInt, abs=x=>x<0n?-x:x, max=(a,b)=>a>b?a:b;
  const step=x=>x%2n===0n?x/2n:(3n*x+1n)/2n;
  const pow=(a,n)=>a**B(n);
  const Cnum=4n**27n,Cden=3n**27n;
  let rankChecks=0;
  for(let i=3n;i<=10002n;i++){
    const u=3n*i-2n;
    A((i-2n)*(3n*u+1n)**9n<=(i-1n)*(3n*u)**9n,"ninth rank factor");rankChecks++;
  }
  let scalarChecks=0,peakChecks=0,threeUnitChecks=0,maxN=0;
  let seeds=Array.from({length:750},(_,i)=>B(i+1));
  seeds.push(837799n,670617279n,(1n<<100n)-1n,(1n<<300n)-1n);
  const scalarExamples=[];
  for(const x0 of seeds){
    let x=x0,seen=new Set([x]),s=0,three=1n,two=1n,bestNum=1n,bestDen=1n,N=0,hi=x,oddOccurred=false;
    for(let i=1;i<=512;i++){
      if(x%2n!==0n){s++;three*=3n;oddOccurred=true;}
      const next=step(x);two*=2n;
      if(oddOccurred){A(next%3n!==0n,"three-unit tail");threeUnitChecks++}
      if(seen.has(next))break;
      x=next;seen.add(x);N=i;hi=max(hi,x);
      A((two*x)**9n*Cden<=x0**9n*three**9n*Cnum*B(s+1),"scalar ninth power upper bound");
      A(two*x>=x0*three,"scalar lower bound");
      scalarChecks++;
      if(three*bestDen>bestNum*two){bestNum=three;bestDen=two;}
      A(bestNum**9n*Cnum*x0**9n>=bestDen**9n*Cden*B(i+1)**8n,"running maximum homogeneous multiplier");
      A(hi>=B(i+1),"distinct positive state count");
      peakChecks++;
    }
    maxN=Math.max(maxN,N);
    if([27n,837799n,(1n<<300n)-1n].includes(x0))scalarExamples.push({seed:x0.toString(),distinct_steps:N,largest_state:hi.toString(),odd_steps_if_no_terminating_repeat:s,best_multiplier_numerator:bestNum.toString(),best_multiplier_denominator:bestDen.toString()})
  }
  function norm(a,b){return max(abs(a),abs(b))}
  function colorStep(a,b,q){
    const ap=a%2n!==0n,bp=b%2n!==0n;
    if(!ap&&!bp)return [a/2n,b/2n,0];
    if(ap&&!bp)return [(3n*a+q)/2n,3n*b/2n,1];
    if(!ap&&bp)return [3n*a/2n,(3n*b+q)/2n,2];
    return [(3n*a-q)/2n,(3n*b-q)/2n,3];
  }
  const ceilLog2=n=>(n-1n).toString(2).length;
  let latticeSeeds=0,latticeSteps=0,local=0,rankPacking=0,envelopes=0,zeroEnds=0,repeatEnds=0,caps=0,negativeCoords=0,smallSteps=0,maxLatticeN=0;
  const examples=[];
  function lattice(q,a0,b0,cap=256,record=false){
    let a=a0,b=b0,R0=norm(a,b),R=R0;if(R0===0n)return;
    latticeSeeds++;let seen=new Set([a+","+b]),radii=[],s=0,three=1n,two=1n,N=0,small=0;
    for(let i=1;i<=cap;i++){
      const [c,d,col]=colorStep(a,b,q),R1=norm(c,d),key=c+","+d;
      if(col){A(2n*R1<=3n*R+q && 2n*R1>=3n*R-q,"odd local norm");}else A(2n*R1===R,"even local norm");
      local++;
      if(R1===0n){zeroEnds++;break}
      if(seen.has(key)){repeatEnds++;break}
      if(a<0n||b<0n)negativeCoords++;
      if(R<q){small++;smallSteps++;}
      radii.push(R);a=c;b=d;R=R1;seen.add(key);N=i;latticeSteps++;
      if(col){s++;three*=3n}two*=2n;
      if((i&(i-1))===0||i===cap){
        let sr=[...radii].sort((x,y)=>x<y?-1:x>y?1:0);
        for(let j=0;j<sr.length;j++){A(B(j+1)<=8n*sr[j]*sr[j],"rank shell packing");rankPacking++;}
        const H=6n*q*B(Math.ceil(Math.sqrt(i)))+B(small*ceilLog2(3n*q));
        let num=two*R,den=three*R0;
        A(num<=den<<H && den<=num<<H,"dyadic distortion envelope");envelopes++;
      }
      if(i===cap)caps++;
    }
    maxLatticeN=Math.max(maxLatticeN,N);
    if(record)examples.push({q:q.toString(),a0:a0.toString(),b0:b0.toString(),distinct_steps:N,odd_steps:s,final_max_norm:R.toString(),small_inputs:small})
  }
  for(const q of [1n,3n,5n,7n,11n,25n])for(let a=-8;a<=8;a++)for(let b=-8;b<=8;b++)lattice(q,B(a),B(b),128);
  for(const q of [1n,3n,5n,11n])for(const a of [1n,17n,100n])lattice(q,a,-q-a,512,true);
  // Without distinctness, both new finite bounds fail.
  let x=1n,s=0,Mnum=1n,Mden=1n;for(let i=1;i<=512;i++){if(x%2n!==0n){s++;if(3n**B(s)*Mden>Mnum*(1n<<B(i))){Mnum=3n**B(s);Mden=1n<<B(i)}}x=step(x)}
  A(Mnum**9n*Cnum < Mden**9n*Cden*513n**8n,"scalar repeated cycle counterexample");
  // -1 fixed, all odd, homogeneous multiplier grows; finite envelope for distinct states fails at N=1024.
  A(3n**1024n > (1n<<B(1024+6*32)),"lattice repeated fixed-point counterexample");
  return {rank_factor_checks:rankChecks,scalar_seeds:seeds.length,scalar_prefix_checks:scalarChecks,scalar_peak_checks:peakChecks,three_unit_tail_checks:threeUnitChecks,max_scalar_distinct_steps:maxN,scalar_examples:scalarExamples,
  lattice_seeds:latticeSeeds,distinct_lattice_steps:latticeSteps,local_norm_checks:local,rank_packing_checks:rankPacking,exact_dyadic_envelopes:envelopes,zero_ends:zeroEnds,repeat_ends:repeatEnds,at_step_cap:caps,negative_coordinate_steps:negativeCoords,small_input_steps:smallSteps,max_lattice_distinct_steps:maxLatticeN,lattice_examples:examples,repeated_counterexamples:2};
}
console.log(JSON.stringify(experiment(),null,2));
