#!/usr/bin/env node
// Exact counts of low homogeneous multiplier prefixes.
function experiment(){
 const A=(p,m)=>{if(!p)throw Error(m)}, B=BigInt;
 const step=x=>x%2n===0n?x/2n:(3n*x+1n)/2n;
 const cnum=4n**27n,cden=3n**27n,thresholds=[[1n,16n],[1n,4n],[1n,2n],[1n,1n],[2n,1n],[4n,1n],[16n,1n]];
 const seeds=Array.from({length:1200},(_,i)=>B(i+1));
 seeds.push(837799n,670617279n,(1n<<100n)-1n,(1n<<300n)-1n);
 let polynomialChecks=0,constantChecks=0,nonvacuous=0,nonvacuousFixed=0,prefixes=0,best=null;
 for(const x0 of seeds){
   let x=x0,seen=new Set([x]),num=1n,den=1n;
   const counts=Array(8).fill(1n),fixed=thresholds.map(([p,q])=>p>=q?1n:0n);
   for(let N=1;N<=512;N++){
     if(x%2n!==0n)num*=3n;den*=2n;
     x=step(x);if(seen.has(x))break;seen.add(x);prefixes++;
     const n=B(N+1),p9=num**9n,q9=den**9n,base=x0**9n*cnum;
     for(let b=0;b<8;b++){
       if(p9<=q9*n**B(b))counts[b]++;
       const bound=base*n**B(b+1);
       A(counts[b]**9n*cden<=bound,"critical prefix scarcity");
       polynomialChecks++;
       if(n**9n*cden>bound)nonvacuous++;
     }
     for(let j=0;j<thresholds.length;j++){
       const [p,q]=thresholds[j];if(num*q<=den*p)fixed[j]++;
       const lhs=cden*fixed[j]**9n*q**9n,rhs=base*n*p**9n;
       A(lhs<=rhs,"uniform threshold scarcity");constantChecks++;
       if(cden*n**9n*q**9n>rhs){nonvacuousFixed++;if(!best||N>best.N)best={seed:x0.toString(),N,threshold:p+"/"+q,low_prefixes:fixed[j].toString()}}
     }
   }
 }
 // Periodic positive cycle makes the count linear, invalidating the
 // distinct-prefix theorem without its hypothesis.
 let x=1n,num=1n,den=1n,c=1n;for(let i=1;i<=512;i++){if(x%2n!==0n)num*=3n;den*=2n;x=step(x);if(num<=den)c++}
 A(c**9n*cden>cnum*513n,"periodic counterexample");
 return {seeds:seeds.length,prefixes,polynomial_threshold_checks:polynomialChecks,fixed_threshold_checks:constantChecks,nonvacuous_polynomial_bounds:nonvacuous,nonvacuous_fixed_bounds:nonvacuousFixed,longest_nonvacuous_fixed_example:best,periodic_counterexamples:1};
}
console.log(JSON.stringify(experiment(),null,2));
