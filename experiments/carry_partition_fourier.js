// Exact centered-digit and modular coverage checks; no floating point moments.
function experiment(){
  const stats={block_cases:0,characters:0,digit_injections:0,large_support:0,exact_moment_checks:0,coverage_cases:0,coverage_steps:0,pair_identity_checks:0,balanced_exhaustive:0,max_coverage_steps:{single:0,pair:0},largest_modulus:0};
  const assert=(v,m)=>{if(!v)throw Error(m)};
  let seed=20261215;
  const rand=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed};
  const mod=(x,m)=>((x%m)+m)%m;
  const pow=(a,b)=>BigInt(a)**BigInt(b);
  function ceilLog(m,a){let x=1,k=0;while(x<m){x*=a;k++}return k}
  function centered(x,m){x=mod(x,m);return 2*x>m?x-m:x}
  function params(m,t){const a=2**t,b=3**t,L=ceilLog(m,a),d=(a+b-1)/2,r=t===1?4:30,K=2*r*ceilLog(4*d*L,2),den=(a+b)**2,num=den-4;return {a,b,L,d,r,K,den,num}}
  function checkConstants(m,t){const {L,d,r,K,num,den}=params(m,t);assert(2n*pow(num,r)<=pow(den,r),"r constant");assert(BigInt(4*d*L)*pow(num,K/2)<=pow(den,K/2),"small moment");assert(pow(2*L+1,L)<2n*pow(2*L,L),"binomial cap")}
  function block(m,t){
    const {a,L,d,K,num,den}=params(m,t);
    let u=[1+rand()%(m-1)];while(u[0]%3===0&&m%3===0)u[0]++;
    // Multiplication by a unit preserves distinct characters even for composite M.
    u[0]=1;
    const bs=[];
    for(let j=0;j<L;j++){let b=rand()%(t+1);bs.push(b);let x=mod(3**b*u[j],m);while(x%a)x+=m;u.push(x/a)}
    const seen=new Set();
    let moment=0n; const exact=m<=25; const powers=[];
    if(exact)for(let v=0;v<=L+1;v++)powers.push(pow(num,K*v)*pow(den,K*(L+1-v)));
    for(let k=1;k<m;k++){
      const h=u.map(x=>centered(k*x,m));let digits=[];
      for(let j=0;j<L;j++){const z=a*h[j+1]-3**bs[j]*h[j];assert(z%m===0,"digit integer");const e=z/m;assert(Math.abs(e)<=d,"digit cap");digits.push(e)}
      const nz=digits.filter(x=>x!==0).length;
      const large=h.filter(x=>Math.abs(x)*(a+3**t)>=m).length;
      assert(nz>0&&!seen.has(digits.join(",")),"digit uniqueness");seen.add(digits.join(","));
      assert(nz<=2*large,"support");stats.characters++;stats.digit_injections++;stats.large_support++;
      if(exact)moment+=powers[large];
    }
    if(exact){assert(moment<pow(den,K*(L+1)),"exact power moment");stats.exact_moment_checks++}
    stats.block_cases++;
  }
  for(let m=5;m<=151;m+=2)if(m%3)for(let t of [1,2]){checkConstants(m,t);for(let j=0;j<8;j++)block(m,t)}
  function carryMod(w,m){const c=Array(w.length);let u=1;for(let i=0;i<w.length-1;i++)u=2*u%m;for(let i=w.length-1;i>=0;i--){c[i]=u;if(i){let x=u*(w[i]?3:1);if(x%2)x+=m;u=mod(x/2,m)}}return c}
  function reachable(xs,m){let bits=1n,all=(1n<<BigInt(m))-1n;let j=0;for(let x of xs){let r=BigInt(mod(x,m));bits|=((bits<<r)|(bits>>BigInt(m-Number(r))))&all;j++;if(bits===all)break}return {bits,j,full:bits===all}}
  for(let m of [5,7,11,25,35,49,77,125,169,385,1009,5003,65537]){
    for(let t of [1,2]){
      const {L,K}=params(m,t);
      for(let pattern=0;pattern<3;pattern++){
        let n=t*K*(L+1)+(t===1?2:0);
        let w=Array.from({length:n},()=>pattern===0?0:pattern===1?1:rand()>>>31);
        const c=carryMod(w,m);let xs=[];
        if(t===1)xs=c.slice(1,-1);else for(let j=0;j<n;j+=2)xs.push(c[j+1]-c[j]);
        const result=reachable(xs,m);assert(result.full,"coverage failure");
        stats.coverage_cases++;stats.coverage_steps+=result.j;stats.largest_modulus=Math.max(stats.largest_modulus,m);
        const tag=t===1?"single":"pair";stats.max_coverage_steps[tag]=Math.max(stats.max_coverage_steps[tag],result.j);
      }
    }
  }
  for(let n=2;n<=12;n+=2)for(let k=0;k<2**n;k++){
    const w=Array.from({length:n},(_,i)=>(k>>i)&1);
    let s=w.reduce((a,b)=>a+b,0),c=w.map((x,i)=>{s-=x;return pow(2,i)*pow(3,s)});
    const d=[];let base=0n;
    for(let i=0;i<n;i+=2){
      const b=c[i+1]/2n;assert(c[i+1]-c[i]===BigInt(2-3**w[i+1])*b,"pair difference");
      if(i+2<n)assert(4n*b===pow(3,w[i+2]+w[i+3])*(c[i+3]/2n),"pair ratio");
      stats.pair_identity_checks++;base+=c[i];d.push(c[i+1]-c[i]);
    }
    let sums=new Set();for(let mask=0;mask<2**d.length;mask++){let x=base;for(let i=0;i<d.length;i++)if(mask>>i&1)x+=d[i];sums.add(x.toString())}
    assert(sums.size===2**d.length,"exact paired independence");
    stats.balanced_exhaustive++;
  }
  return stats;
}
console.log(JSON.stringify(experiment(), null, 2));
