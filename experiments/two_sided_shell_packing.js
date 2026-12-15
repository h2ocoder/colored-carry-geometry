// Robust two-sided shell packing and disjoint adaptive endpoint charges.
function run(){
 const A=(c,m)=>{if(!c)throw Error(m)},p2=n=>1n<<BigInt(n),p3=n=>3n**BigInt(n),bl=x=>x.toString(2).length,step=x=>x%2n?(3n*x+1n)/2n:x/2n;
 const cap=(m,e)=>{let sum=1n,bin=1n;for(let k=1;k<=e;k++){bin=bin*BigInt(m-k+1)/BigInt(k);sum+=bin*p2(k)}return 4n*BigInt(12*m+1)*sum};
 function config(L,e){const m=bl(2n*L);A(m>=12&&e<=Math.floor(m/8),"budget");let a=(3n*L)**BigInt(m),b=(3n*L+p2(e))**BigInt(m);A(b*p2(Math.floor(m/2))<a*(p2(Math.floor(m/2))+1n),"robust correction");return {L,m,e,a,b}}
 function counts(c,x,j){let z=[];for(let s=0;s<=j;s++){let v=x*p3(s),d=p2(j);if(v*c.b>=c.L*d*c.a&&v<=3n*c.L*d)z.push(s)}return z}
 let baseChecks=0,thresholdChecks=0,maxBits=0;
 for(let m=12;m<=300;m++){let e=Math.floor(m/8);A(BigInt(m)*p2(e)*(p2(Math.floor(m/2))+1n)<3n*p2(m-2),"threshold arithmetic");baseChecks++}
 for(const L of [1024n,1025n,3071n,...Array.from({length:33},(_,i)=>p2(10+3*i)),p2(255)-1n,p2(256)+1n]){let m=bl(2n*L);config(L,Math.floor(m/8));thresholdChecks++;maxBits=Math.max(maxBits,bl(L))}
 let windows=0,qualified=0,qualifiedBelow=0,qualifiedBoth=0,checks=0,ambMax=0,capacityChecks=0,belowReturn=null;
 const seq=(x,m)=>{let a=[x];for(let i=0;i<m;i++)a.push(step(a.at(-1)));return a};
 function check(c,xs){
  const {L,m,e,a,b}=c;A(xs[0]>=L&&xs[0]<=3n*L&&xs.length===m+1,"window");
  let outside=xs.slice(1).filter(x=>x<L||x>3n*L).length;
  if(outside>e)return outside;
  qualified++;let below=xs.some(x=>x<L),above=xs.some(x=>x>3n*L);
  if(below){qualifiedBelow++;if(above)qualifiedBoth++;if(belowReturn===null&&xs.slice(1).some((x,j)=>x<L&&xs.slice(j+2).some(y=>y>=L&&y<=3n*L)))belowReturn={L:String(L),e,outside,states:xs.map(String)}}
  let s=0,amb=0,prev=-m;
  for(let j=1;j<=m;j++){s+=Number(xs[j-1]%2n);A(xs[j]*p2(e)>=L,"paid lower floor");let v=xs[0]*p3(s),d=p2(j);A(xs[j]*d>=v&&xs[j]*d*a<=v*b,"actual correction product");let os=counts(c,xs[0],j);A(os.length<=2,"candidate counts");if(os.length===2){A(j-prev>Math.floor(m/2),"ambiguity spacing");prev=j;amb++}if(xs[j]>=L&&xs[j]<=3n*L)A(os.includes(s),"prefix inclusion");checks++}
  A(amb<=2,"ambiguity budget");ambMax=Math.max(amb,ambMax);return outside
 }
 let rows=[];
 for(const L of [1024n,1025n,2048n,4096n,8192n,16384n,32768n,65536n,131072n,p2(20),p2(24),p2(30)]){
  let m=bl(2n*L),e=Math.floor(m/8),c=config(L,e),stride=L<=16384n?1n:((L/8192n)|1n),hist=Array(e+1).fill(0),before=qualifiedBelow;
  for(let x=L;x<=3n*L;x+=stride){windows++;let k=check(c,seq(x,m));if(k<=e)hist[k]++}
  let total=0;for(let k=0;k<=e;k++){total+=hist[k];A(BigInt(total)<=cap(m,k),"capacity");capacityChecks++}
  rows.push({L:String(L),m,e,qualified:total,below:qualifiedBelow-before})
 }
 // Construct exact parity lifts for rotation-like words, including perturbed low visits.
 let liftWindows=0;
 function lift(bits){let r=0n,a=1n,c=0n;for(let j=0;j<bits.length;j++){let d=p2(j),y=(a*r+c)/d;A((a*r+c)%d===0n,"partial lift");if(Number(y%2n)!==bits[j])r+=d;if(bits[j]){a*=3n;c=3n*c+d}}return r}
 for(let m=16;m<=96;m+=2){let e=Math.floor(m/8),L=p2(m-2),c=config(L,e);
  for(let phase=0;phase<12;phase++){let n=BigInt(16+phase),d=16n,bits=[];for(let j=0;j<m;j++){let bit=n<2n*d?1:0;bits.push(bit);n*=bit?3n:1n;d*=2n}
   // Try shifting one phase by flipping two nearby bits, and preserve exact lift replay.
   for(let edit=-1;edit<Math.min(8,m-1);edit++){let w=bits.slice();if(edit>=0){w[edit]^=1;w[edit+1]^=1}let r=lift(w);for(let x of [r,r+p2(m)]){if(x<L||x>3n*L)continue;let xs=seq(x,m);A(w.every((b,j)=>b===Number(xs[j]%2n)),"lift replay");check(c,xs);liftWindows++}}
  }
 }
 // The original common-floor correction cannot be used after unrestricted drops.
 {let L=1024n,m=bl(2n*L),xs=seq(L,m),s=xs.slice(0,m).reduce((a,x)=>a+Number(x%2n),0);
  A(xs[m]*p2(m)*(3n*L)**BigInt(m)>L*p3(s)*(3n*L+1n)**BigInt(m),"old floor bound fails")}
 // Adaptive windows, disjoint inclusive time blocks, with one endpoint charge.
 function shell(x){if(x<1280n)return null;let k=bl(x)-1,L=p2(k);if(4n*x<5n*L)L/=2n;A(L>=1024n&&4n*x>=5n*L&&2n*x<5n*L,"central shell");return {L,m:bl(2n*L)}}
 let segments=0,states=0,scans=0,good=0,bad=0,blocks=0,covered=0,charged=0,packingChecks=0,largeWitness=null;
 function packing(xs,Y,X,q){
  let M=bl(2n*X),V=0,B=0,short=0,G=new Map(),byScale=new Map();
  for(let i=0;i<xs.length;i++){let x=xs[i];if(x<Y||x>X||x<1280n)continue;V++;let {L,m}=shell(x);A(m<=M,"horizon");if(i+m>=xs.length){short++;continue}let e=Math.floor(m/q),off=[];for(let j=1;j<=m;j++)if(xs[i+j]<L||xs[i+j]>3n*L)off.push(j);if(off.length<=e){B++;byScale.set(m,(byScale.get(m)||0)+1)}else G.set(i,{m,L,off})}
  let E=0n;for(let m=12;m<=M;m++){let c=cap(m,Math.floor(m/q));A(BigInt(byScale.get(m)||0)<=c,"per shell bad count");E+=c}
  A(BigInt(B)<=E&&short<=M&&V===B+short+G.size,"eligible budget");
  let C=0,F=0,last=-1,endpointSet=new Set(),localBlocks=0;
  for(let [i,{m,L,off}] of G){if(i<=last)continue;last=i+m;localBlocks++;C+=m+1;
   for(let d of off){if(d<=Math.floor(m/(2*q)))continue;let t=i+d;A(!endpointSet.has(t),"disjoint charge");endpointSet.add(t);let x=xs[i],y=xs[t];A(5n*y>6n*x||5n*x>6n*y,"relative displacement");A(2*q*d>m&&d<=M,"long lag");F++}
  }
  A(C>=G.size&&13*q*F>=6*C&&F===endpointSet.size,"disjoint block bound");
  A(13*q*F>=6*(V-B-short),"actual exception budget");
  A(BigInt(13*q*F)>=6n*(BigInt(V-M)-E),"aggregate capacity");
  scans++;good+=G.size;bad+=B;blocks+=localBlocks;covered+=C;charged+=F;packingChecks+=4;
  if(F>0&&(!largeWitness||F>largeWitness.endpoints))largeWitness={seed:String(xs[0]),N:xs.length,Y:String(Y),X:String(X),q,V,B,short,good:G.size,blocks:localBlocks,covered:C,endpoints:F};
 }
 for(let seed=1024;seed<10000;seed++){
  let xs=[BigInt(seed)],seen=new Set(xs);for(let j=0;j<320;j++){let y=step(xs.at(-1));if(seen.has(y))break;seen.add(y);xs.push(y)}segments++;states+=xs.length;
  for(let q of [8,16,64])packing(xs,1280n,131072n,q);
 }
 // Long constructed legal words with small shell excursions and large bit lengths.
 for(let n of [128,256,512]){let bits=[],a=1n,b=1n;for(let j=0;j<n;j++){let bit=a<2n*b?1:0;bits.push(bit);a*=bit?3n:1n;b*=2n}let r=lift(bits),x=r+BigInt(n)*p2(n),xs=seq(x,n);A(new Set(xs).size===xs.length,"distinct critical lift");packing(xs,1280n,4n*x,8);packing(xs,1280n,4n*x,16);segments++;states+=xs.length}
 return {base_threshold_checks:baseChecks,exact_power_threshold_checks:thresholdChecks,largest_floor_bits:maxBits,sampled_windows:windows,constructed_lift_windows:liftWindows,qualified_windows:qualified,qualified_with_below_floor:qualifiedBelow,qualified_with_both_excursions:qualifiedBoth,exact_prefix_checks:checks,maximum_ambiguities:ambMax,capacity_checks:capacityChecks,first_below_return:belowReturn,distinct_segments:segments,replayed_states:states,adaptive_scans:scans,good_starts:good,bad_starts:bad,disjoint_blocks:blocks,covered_states:covered,distinct_endpoint_charges_per_scan:charged,packing_checks:packingChecks,largest_charge_example:largeWitness,sample_rows:rows};
}
console.log(JSON.stringify(run(),null,2));
