// Exact checks of rotated-window floors and truncated-ratio nonvanishing. No repeated projective record is assumed.
function multi(){
 const p2=n=>1n<<BigInt(n),p3=n=>3n**BigInt(n),assert=(b,m)=>{if(!b)throw Error(m)};
 let seed=720184;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
 function inverse(a,m){let b=m,x=1n,y=0n;while(b){let q=a/b;[a,b]=[b,a-q*b];[x,y]=[y,x-q*y]}assert(a===1n,"inverse");return (x%m+m)%m}
 function affine(w){let N=1n,D=1n,c=0n;for(let a of w){c=p3(a)*c+(p3(a-1)-p2(a-1))*D;N*=p3(a);D*=p2(a+1)}return {N,D,c}}
 function trunc(w,T){let den=p3(T+1),a=den/3n,P=0;for(let i=0;i<w.length-1;i++){P+=w[i];if(P>T)break;a+=p2(P+i-1)*p3(T-P)}assert(a>0n&&a<den,"truncated numerator");return a}
 function cuts(w){let c=[0],s=0;for(let a of w){s+=a;c.push(s)}return c}
 let windows=0,rotated=0,runs=0,divisibility=0,nonzero=0,largestS=0;
 for(let j=0;j<150;j++){
  const b=1+rnd(5),W=[],Wp=[],vs=[];
  for(let i=0;i<b;i++){let r=1+rnd(5),w=Array.from({length:r},()=>2+rnd(12));W.push(w);Wp.push([...w].reverse());vs.push(1+rnd(6))}
  const S=W.flat().reduce((a,b)=>a+b,0),U=vs.reduce((a,b)=>a+b,0),K=S+W.flat().length,X=p3(S+U),Y=p2(K+2*U);
  largestS=Math.max(largestS,S);
  let labels=[2,1],startIndices=[],endIndices=[];
  for(const ww of [W,Wp])for(let i=0;i<b;i++){
    startIndices.push(labels.length);labels.push(...ww[i]);labels.push(...Array(vs[i]).fill(1));endIndices.push(labels.length);
  }
  labels.push(2);
  let {N,D,c}=affine(labels),x=(-c*inverse(N,D)%D+D)%D||D;
  let states=[x];
  for(let a of labels){let num=p3(a)*x+p3(a-1)-p2(a-1),d=p2(a+1);assert(num%d===0n,"integral run");let y=num/d;let raw=6n*x+1n,n=0;while(raw%2n){raw=(3n*raw+1n)/2n;n++}assert(n===a&&raw===2n*(6n*y+1n),"raw replay");x=y;states.push(x);runs++}
  for(let i=0;i<2*b;i++){let y=states[endIndices[i]],v=vs[i%b],u=p3(v);assert(y%u===0n&&y/u%6n===5n&&y>=5n*u,"maximal contraction floor");divisibility++}
  for(let i=0;i<b;i++){
    // No recurrence assumed: endpoint of this actual rotated arc, not lambda times its start.
    let end=states[endIndices[i+b-1]],power=p2(b);assert(end**power>=5n**power*p3(U),"rotated floor");
    rotated++;
    let cw=cuts(W[i]),cp=cuts(Wp[i]);let all=[...new Set([...cw,...cp])].sort((a,b)=>a-b);
    for(let T of all.slice(0,-1)){let a=trunc(W[i],T),a2=trunc(Wp[i],T);assert(Y*a2!==X*a,"total slope nonvanishing");nonzero++}
  }
  windows++;
 }
 return {open_two_window_examples:windows,rotated_floor_checks:rotated,raw_complete_runs:runs,maximal_endpoint_checks:divisibility,total_slope_nonvanishing_checks:nonzero,largest_first_window_expanding_odd_count:largestS};
}
console.log(JSON.stringify(multi(),null,2));
