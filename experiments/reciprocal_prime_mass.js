function main(){
  const assert=(v,msg)=>{if(!v)throw Error(msg||"assertion failed")};
  const B=1n<<48n;
  const C={paths:0,states:0,oddGroups:0,groupWeightChecks:0,primeLayers:0,markGaps:0,weightedLayerChecks:0,weightedMassChecks:0,poorGroupChecks:0,longWitnesses:0,adaptiveLists:0,cyclicChecks:0};
  const primes=[2n,3n,5n,7n,11n,13n,17n,19n,23n,29n,31n,37n,41n,43n,47n];
  const step=x=>x%2n? (3n*x+1n)/2n:x/2n;
  const vp=(x,p)=>{let q=1n;while(x%p===0n){x/=p;q*=p}return q};
  function path(x,N,stop=true){const a=[];for(let t=0;t<N;t++){a.push(x);if(stop&&x===1n)break;x=step(x)}return a}
  function check(xs,cyclic=false){
    const N=xs.length,n=BigInt(N),m=xs.reduce((a,b)=>a<b?a:b),H=BigInt((m+1n).toString(2).length-1);
    let Q=1n,J=0n;while(Q<H){Q*=2n;J++}
    // Use J>=1 to exercise a layer even at H=1.
    if(J===0n){J=1n;Q=2n}
    const groups=[];let a=0;
    for(let i=0;i<N;i++)if(xs[i]%2n===0n||i===N-1){groups.push([a,i]);a=i+1}
    const weights=xs.map(x=>x%2n?(B*m+3n*x-1n)/(3n*x):0n);
    let s=0n;
    for(const [l,r] of groups){let w=0n,k=0n;for(let i=l;i<=r;i++){w+=weights[i];if(xs[i]%2n){k++;s++}if(i<r)assert(2n*xs[i+1]>=3n*xs[i])}
      assert(w<=B+k,"group weight");C.groupWeightChecks++}
    C.paths++;C.states+=N;C.oddGroups+=groups.length;
    // Select the five most frequent prime divisors from the pool AFTER seeing the path.
    const powers=primes.map(p=>xs.map(x=>vp(x+1n,p)));
    const rank=powers.map((v,i)=>[v.filter(x=>x>1n).length,i]).sort((a,b)=>b[0]-a[0]||a[1]-b[1]);
    const chosen=rank.slice(0,5).map(v=>v[1]); C.adaptiveLists++;
    let combined=0n;
    const totalWeight=weights.reduce((a,b)=>a+b,0n);
    for(const p of chosen){
      let U=totalWeight;
      for(let q=2n;q<=Q;q*=2n){
        let reps=[],W=0n,K=0n;
        for(const [l,r] of groups){let last=-1,gw=0n;
          for(let i=l;i<=r;i++)if(xs[i]%2n&&powers[p][i]**q>=xs[i]+1n){last=i;gw+=weights[i];K++}
          if(last>=0){reps.push(last);W+=gw}
        }
        C.primeLayers++;
        const A=8n*q+5n;
        for(let j=1;j<reps.length;j++){assert(A*BigInt(reps[j]-reps[j-1])>5n*H,"gap");C.markGaps++}
        if(cyclic&&reps.length){assert(A*BigInt(N+reps[0]-reps[reps.length-1])>5n*H,"wrap gap");C.markGaps++}
        const end=cyclic?0n:1n;
        assert(5n*H*BigInt(reps.length)<=5n*H*end+A*n,"group count");
        assert(W<=B*BigInt(reps.length)+K,"marked group weights");
        C.weightedLayerChecks++;
        U+=(Q/q)*W;
      }
      // U/(B Q) is an upper dyadic sum for weighted normalized prime mass.
      // Bound with exact rounding allowance N/B, using total odd weight <=s/3 + s/B.
      // Analytic: end + n/H*(8J/5+1) + s/(3Q).
      const end=cyclic?0n:1n;
      const denom=15n*H;
      assert(denom*U <= denom*B*Q*end+B*Q*n*(24n*J+15n)+5n*H*B*s+denom*Q*n,"weighted mass");
      combined+=U; C.weightedMassChecks++;
    }
    // Poor states: theta=1/2, fixed set size five, delta=1/10.
    // Union over primes without counting any odd input twice.
    let W=0n,count=0n;
    for(let i=0;i<N;i++)if(xs[i]%2n){let R=xs[i]+1n;for(const p of chosen)R/=powers[p][i];
      if(R*R<=xs[i]+1n){assert(chosen.some(p=>powers[p][i]**10n>=xs[i]+1n));W+=weights[i];count++}}
    const end=cyclic?0n:1n;
    assert(5n*H*W<=5n*H*B*5n*end+425n*B*n+5n*H*count,"poor aggregate");
    C.poorGroupChecks++;
    if(cyclic)C.cyclicChecks++;
  }
  for(let x=1n;x<=2200n;x++)check(path(x,1000));
  let state=20261216n;const mask=(1n<<192n)-1n;
  for(let i=0;i<80;i++){state=(state*6364136223846793005n+1442695040888963407n)&mask;check(path((1n<<191n)|state,420))}
  for(const d of [5,11,21,41,81,161,321,641,1025]){
    const v=(1n<<BigInt(d))-1n,x=2n*v;
    const xs=path(x,d+2,false);
    assert(xs[1]===v&&xs[d+1]+1n===3n**BigInt(d));
    assert(x%3n===2n);const prev=(2n*x-1n)/3n;assert(prev%2n===1n&&step(prev)===x);
    for(let i=1;i<xs.length;i++)assert(vp(xs[i]+1n,2n)*vp(xs[i]+1n,3n)===xs[i]+1n);
    check(xs);C.longWitnesses++;
  }
  check(path(1n,80,false).slice(1).concat(1n),true);
  return C;
}
console.log(JSON.stringify(main(),null,2));
