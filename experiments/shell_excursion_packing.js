// Exact finite checks of excursion-aware shell packing. Counts are not independent samples.
function run(){
 const A=(c,m)=>{if(!c)throw Error(m)},p2=n=>1n<<BigInt(n),p3=n=>3n**BigInt(n),bl=x=>x.toString(2).length,step=x=>x%2n?(3n*x+1n)/2n:x/2n;
 function cfg(L){const m=bl(2n*L),b=(3n*L+1n)**BigInt(m),a=(3n*L)**BigInt(m);A(b*p2(Math.floor(m/2))<a*(p2(Math.floor(m/2))+1n),"ambiguity threshold");return {L,m,a,b}}
 function options(c,x,j){const {L,a,b}=c;let z=[];for(let s=0;s<=j;s++){const M=x*p3(s),D=p2(j);if(M<=3n*L*D&&M*b>=L*D*a)z.push(s)}return z}
 function cap(m,e){let sum=1n,bin=1n;for(let k=1;k<=Math.min(m,e);k++){bin=bin*BigInt(m-k+1)/BigInt(k);sum+=bin*p2(k)}return 4n*BigInt(12*m+1)*sum}
 // Count exact candidate intervals by endpoint sweep, including singleton ties.
 function cmp(x,y){let d=x[0]*y[1]-y[0]*x[1];return d<0n?-1:d>0n?1:0}
 function cells(c){let {L,m,a,b}=c,ends=[[L,1n],[3n*L,1n]],intervals=0;
 for(let j=1;j<=m;j++){let k=0;for(let s=0;s<=j;s++){let lo=[L*p2(j)*a,p3(s)*b],hi=[3n*L*p2(j),p3(s)];if(cmp(lo,[3n*L,1n])>0||cmp(hi,[L,1n])<0)continue;k++;for(let z of [lo,hi])if(cmp(z,[L,1n])>=0&&cmp(z,[3n*L,1n])<=0)ends.push(z);}A(k<=3,"candidate intervals");intervals+=k}
 ends.sort(cmp);ends=ends.filter((z,i)=>!i||cmp(z,ends[i-1])!==0);
 let probes=ends.slice();for(let i=1;i<ends.length;i++){let [u,v]=ends[i-1],[w,z]=ends[i];probes.push([u*z+w*v,2n*v*z])}
 A(probes.length<=12*m+1,"cells");
 let amb=0,checks=0;for(let [x,y] of probes){let prev=-m,ct=0;for(let j=1;j<=m;j++){let n=0;for(let s=0;s<=j;s++){const M=x*p3(s),D=p2(j)*y;if(M<=3n*L*D&&M*b>=L*D*a)n++}A(n<=2,"options");if(n===2){A(j-prev>Math.floor(m/2),"spacing");prev=j;ct++}checks++}A(ct<=2,"ambiguities");amb=Math.max(amb,ct)}
 return {cells:probes.length,intervals,checks,amb}
 }
 let floors=0,survivors=0,highWindows=0,returnWindows=0,stepChecks=0,ambMax=0,cellChecks=0,cellTotal=0,thresholdChecks=0,maxFloorBits=0,firstReturn=null;
 const cfgs=[...Array.from({length:33},(_,i)=>BigInt(1024+i)),2048n,3072n,4096n,8192n,16384n,65536n,192751n];
 for(const L of [...cfgs,...Array.from({length:19},(_,i)=>p2(10+i*3)),p2(128)-1n,p2(256)+1n]){
  const c=cfg(L);thresholdChecks++;maxFloorBits=Math.max(maxFloorBits,bl(L));if(c.m<=66){const q=cells(c);cellTotal+=q.cells;cellChecks+=q.checks;ambMax=Math.max(ambMax,q.amb)}
 }
 function check(c,xs){const {L,m}=c;let s=0,bad=0,amb=0,hasHigh=false,returned=false;A(xs.length===m+1&&xs[0]>=L&&xs[0]<=3n*L,"initial window");
 if(xs.some(x=>x<L))return null;
 for(let j=1;j<=m;j++){s+=Number(xs[j-1]%2n);let os=options(c,xs[0],j);if(os.length===2)amb++;A(os.length<=2,"options on actual path");if(xs[j]>3n*L){bad++;hasHigh=true}else{A(os.includes(s),"actual count included");if(hasHigh)returned=true}stepChecks++}
 A(amb<=2,"actual ambiguity");ambMax=Math.max(ambMax,amb);survivors++;if(bad)highWindows++;if(returned){returnWindows++;if(firstReturn===null)firstReturn={L:String(L),start:String(xs[0]),bad,states:xs.map(String)}}
 return bad}
 let scanRows=[];
 for(const L of cfgs){const c=cfg(L),counts=Array(c.m+1).fill(0);let stride=L<=4096n?1n:((L/2048n)|1n);for(let x=L;x<=3n*L;x+=stride){floors++;let xs=[x];for(let j=0;j<c.m;j++)xs.push(step(xs.at(-1)));const k=check(c,xs);if(k!==null)counts[k]++}
 let cumulative=0;for(let e=0;e<=c.m;e++){cumulative+=counts[e];A(BigInt(cumulative)<=cap(c.m,e),"packing");}
 scanRows.push({L:String(L),m:c.m,survivors:counts.reduce((a,b)=>a+b),zero:counts[0],one:counts[1],two:counts[2]});
 }
 let disjointChecks=0,lowStarts=0,charges=0,allHigh=0,maxDensityNumerator=0,coverageChecks=0;
 // On distinct positive prefixes, partition by floor violations, then test every segment once.
 for(let seed=1024;seed<16384;seed++){let xs=[BigInt(seed)],seen=new Set(xs.map(String));for(let j=0;j<320;j++){let x=step(xs.at(-1));if(seen.has(String(x)))break;seen.add(String(x));xs.push(x)}
 for(let L of [1024n,4096n,16384n]){const c=cfg(L),m=c.m;let j=0;while(j<xs.length){while(j<xs.length&&xs[j]<L)j++;let i=j;while(j<xs.length&&xs[j]>=L)j++;if(j-i<=m)continue;let w=xs.slice(i,j),H=w.filter(x=>x>3n*L).length,V=w.length-H,counts=Array(m+1).fill(0),sumBad=0;
 for(let k=0;k+m<w.length;k++)if(w[k]<=3n*L){let e=0;for(let d=1;d<=m;d++)if(w[k+d]>3n*L)e++;counts[e]++;sumBad+=e}
 A(sumBad<=m*H,"overlap multiplicity");let cumulative=0,eligible=counts.reduce((a,b)=>a+b);A(eligible>=V-m,"boundary");
 for(let e=0;e<=m;e++){cumulative+=counts[e];A(BigInt(cumulative)<=cap(m,e),"actual capacity");A(BigInt(e+1)*BigInt(Math.max(0,V-m))<=BigInt(e+1)*cap(m,e)+BigInt(m*H),"excursion bound");coverageChecks++}
 disjointChecks++;lowStarts+=eligible;charges+=sumBad;allHigh+=H;maxDensityNumerator=Math.max(maxDensityNumerator,Math.floor(1000*V/w.length));
 }}
 }
 // Rational entropy certificate: H_2(1/256)+1/256 < 11/256 follows from ln2>1/2 and -ln(1-p)<=p/(1-p).
 // Check the exponent and one concrete finite e=1 cost.
 A(15*11<256,"asymptotic cycle exponent");A(cap(12,1)===4n*145n*25n,"capacity formula");
 let cycleBoundChecks=0;
 for(let t=36;t<=256;t++){
  const m=16+15*t;
  // Bound 4(12m+1)*2^(3m/128) using a rounded-up exponent.
  A(4n*BigInt(12*m+1)*p2(Math.ceil(3*m/128))<p2(t-2),"cycle half-capacity bound");
  cycleBoundChecks++;
 }
 return {cycle_bound_checks:cycleBoundChecks,threshold_checks:thresholdChecks,largest_floor_bits:maxFloorBits,candidate_cells:cellTotal,cell_position_checks:cellChecks,maximum_ambiguous_positions:ambMax,seed_windows:floors,floor_surviving_windows:survivors,with_high_excursions:highWindows,with_returns:returnWindows,exact_path_count_checks:stepChecks,first_return:firstReturn,distinct_floor_segments:disjointChecks,eligible_low_starts:lowStarts,high_endpoint_window_charges:charges,high_states_counted_per_floor:allHigh,coverage_inequality_checks:coverageChecks,max_sampled_low_fraction_per_mille:maxDensityNumerator,sample_rows:scanRows.filter((_,i)=>i===0||i>=33)};
}
console.log(JSON.stringify(run(),null,2));
