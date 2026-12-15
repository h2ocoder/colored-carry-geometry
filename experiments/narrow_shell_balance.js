// Exact deterministic shell tests. All arithmetic height comparisons are BigInt.
function run(){
 const A=(c,m)=>{if(!c)throw Error(m)}, p2=n=>1n<<BigInt(n), pow=(x,n)=>x**BigInt(n), bl=x=>x===0n?0:x.toString(2).length;
 const step=x=>x%2n?(3n*x+1n)/2n:x/2n;
 function scanWord(w,m){const pref=[0];for(const a of w)pref.push(pref.at(-1)+a);let balanced=true,checks=0;for(let k=1;k<=Math.min(m,w.length);k++){let lo=k,hi=0,fac=new Set();for(let i=0;i+k<=w.length;i++){let c=pref[i+k]-pref[i];lo=Math.min(lo,c);hi=Math.max(hi,c);fac.add(w.slice(i,i+k).join(""));}if(hi-lo>1)balanced=false;if(balanced)A(fac.size<=k+1,"factor complexity");checks++}return {balanced,checks}}
 let words=0,balancedWords=0,factorChecks=0;
 for(let n=1;n<=12;n++)for(let j=0;j<2**n;j++){const w=Array.from({length:n},(_,i)=>(j>>i)&1);let f=scanWord(w,n);words++;factorChecks+=f.checks;if(f.balanced)balancedWords++}
 let windows=0,criterion=0,balancedChecks=0,coreRuns=0,nontrivialLength=0,unbalancedShell=0,forcedRepeats=0,maxSteps=0,maxExample=null,wideCounterexample=null,distinctSegments=0,allStateSteps=0;
 function check(xs,w,lo,hi){
  windows++;let n=w.length,m=Math.max(1,bl(hi-lo)),d=BigInt(Math.ceil(m/3)),distinct=new Set(xs.map(String)).size===xs.length;
  if(distinct){distinctSegments++;allStateSteps+=n;}
  if(n>maxSteps){maxSteps=n;maxExample={start:String(xs[0]),end:String(xs.at(-1)),minimum:String(lo),maximum:String(hi),m};}
  const cond=hi*hi*pow(3n*lo+1n,m)<9n*lo*lo*pow(3n*lo,m);
  let f=scanWord(w,m);balancedChecks+=f.checks;
  if(!f.balanced)unbalancedShell++;
  if(cond){criterion++;A(f.balanced,"shell balance");if(n>=m)nontrivialLength++;if(n>=2*m+1){A(!distinct,"dyadic repeat");forcedRepeats++;}}
  if(distinct){let core=0,low=0;for(const x of xs){if(x<lo+d){low++;if(core){A(core<=2*m+1,"core run");coreRuns++;core=0}}else core++}if(core){A(core<=2*m+1,"terminal core run");coreRuns++}A(BigInt(low)<=d,"low state packing");A(BigInt(xs.length)<=d+(d+1n)*BigInt(2*m+1),"whole shell");}
 }
 for(let seed=1;seed<=8192;seed++){
  let xs=[BigInt(seed)], seen=new Set([String(seed)]);for(let i=0;i<256;i++){let y=step(xs.at(-1));if(seen.has(String(y)))break;seen.add(String(y));xs.push(y)}
  for(let i=0;i+1<xs.length;i++){let lo=xs[i],hi=lo,w=[];for(let j=i+1;j<xs.length;j++){let x=xs[j];if(x<lo)lo=x;if(x>hi)hi=x;w.push(Number(xs[j-1]%2n));if(hi>3n*lo){if(wideCounterexample===null&&w.length>=4&&!scanWord(w,w.length).balanced)wideCounterexample={states:xs.slice(i,j+1).map(String),word:w.join("")};break;}check(xs.slice(i,j+1),w,lo,hi);}}
 }
 for(let n=1;n<=64;n++){const xs=[1n];let w=[];for(let i=0;i<n;i++){w.push(Number(xs.at(-1)%2n));xs.push(step(xs.at(-1)))}check(xs,w,1n,2n)}
 let witnesses=[];
 for(const n of [8,16,32,64,128,256,512,1024]){
  let N=1n,D=1n,w=[],r=0n,z=0n,P=1n;
  for(let i=0;i<n;i++){let a=N<2n*D?1:0;w.push(a);if(z%2n!==BigInt(a)){r+=p2(i);z+=P;}z=step(z);if(a){N*=3n;P*=3n;}D*=2n;A(N>=D&&N<3n*D,"homogeneous shell");}
  const x=r+BigInt(n)*p2(n);let xs=[x];for(const a of w){A(xs.at(-1)%2n===BigInt(a),"lift replay");xs.push(step(xs.at(-1)))}
  let hi=xs.reduce((a,b)=>a>b?a:b);A(xs.every(y=>y>=x&&y<3n*x),"lift shell");A(new Set(xs.map(String)).size===n+1,"lift distinct");A(bl(x)<=n+bl(BigInt(n)+1n),"height");
  witnesses.push({n,seed_bits:bl(x),max_bits:bl(hi),range_ratio_floor_1e6:Number(hi*1000000n/x),word_balanced:scanWord(w,Math.min(n,64)).balanced});
 }
 // Deliberate counterexample to dropping the range hypothesis.
 const xs=[3n,5n,8n,4n,2n];A(xs.slice(1).every((x,i)=>step(xs[i])===x),"wide replay");A(!scanWord([1,1,0,0],4).balanced,"wide unbalanced");
 return {binary_words:words,balanced_words:balancedWords,binary_factor_length_checks:factorChecks,shell_windows:windows,distinct_shell_windows:distinctSegments,distinct_window_step_charges:allStateSteps,criterion_windows:criterion,criterion_windows_at_least_m_steps:nontrivialLength,actual_factor_length_checks:balancedChecks,unbalanced_shell_windows:unbalancedShell,core_runs:coreRuns,forced_repeat_checks:forcedRepeats,longest_sampled_distinct_or_periodic_steps:maxSteps,longest_example:maxExample,first_wide_unbalanced:wideCounterexample,constructed_witnesses:witnesses};
}
console.log(JSON.stringify(run(),null,2));
