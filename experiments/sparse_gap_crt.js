// Exact finite census of mixed sparse gap observations. Run with Node.js.
function main(){
  const assert=(p,msg)=>{if(!p)throw Error(msg)};
  const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a};
  const mod=(x,m)=>((x%m)+m)%m;
  let grids=0, inputs=0, schedules=0, comparisons=0, paired=0, large=0;
  for(const q of [1,3,5,23])for(const k of [3,4])for(let L=2;L<=6;L++)for(const M of [5,7,13,35,65]){
    const N=2**(k+L), P=N*M,R=P/4;
    const ss=[[0],[0,1],...Array.from({length:L-2},(_,j)=>[0,j+2]),Array.from({length:L},(_,j)=>j)];
    if(L>=5)ss.push([0,2,4]);
    const maps=ss.map(()=>new Map());
    for(let x=1;x<=P;x++){
      let y=x,word=0;const gaps=[];
      for(let i=0;i<L;i++){
        const z=y%2?(3*y+q)/2:y/2;const d=Math.abs(z-y);
        word=word*2**k+d%2**k;gaps.push(d%M);y=z;
      }
      for(let j=0;j<ss.length;j++){
        const key=word+"|"+ss[j].map(t=>gaps[t]).join(",");
        const entry=maps[j].get(key);
        if(entry===undefined)maps[j].set(key,x);
        else {assert(typeof entry==="number","third member"); maps[j].set(key,[entry,x]);}
      }
    }
    for(let j=0;j<ss.length;j++){
      const times=ss[j];let g0=M;for(const t of times)g0=gcd(g0,3**t-1);
      const g1=times.some(t=>t%2)?1:M;let count0=0,count1=0;
      for(const v of maps[j].values())if(Array.isArray(v)){
        const [x,y]=v;const a=x%2?y:x,b=x%2?x:y;
        assert(a%2===0&&b%2===1,"parity");
        const c=(a/2)%2?q:0;
        const g=c===0?g0:g1;
        assert(mod(a-2*c,M/g)===0,"odd kernel");
        assert(mod(a-b-q,M)===0,"anchor");
        assert(mod(a-2*c, N/4)===0&&mod(b-(2*c-q),N/4)===0,"dyadic kernel");
        if(c===0)count0++;else count1++;
        if(g0===1&&g1===1){
          const u=mod(a-2*c,P);
          assert(u%R===0 && mod(b-(2*c-q)-(L%2?1:-1)*u,P)===0,"full joint pair formula");
        }
      }
      assert(count0===4*g0&&count1===4*g1,JSON.stringify({q,k,L,M,times,count0,count1,g0,g1}));
      comparisons+=P;paired+=count0+count1;schedules++;
    }
    grids++;inputs+=P;
  }
  // Large exact witnesses: every predicted pair passes two adjacent mixed samples.
  for(const q of [1n,23n])for(const M of [5n,13n,35n,1000000007n])for(const L of [20,65,128,1000]){
    const P=(1n<<BigInt(L+3))*M,R=P/4n;
    const rep=x=>((x%P+P)%P)||P;
    for(const c of [0n,q])for(let j=0n;j<4n;j++){
      let x=rep(2n*c+j*R),y=rep(2n*c-q+(L%2?1n:-1n)*j*R);
      for(let i=0;i<L;i++){
        const a=x%2n?(3n*x+q)/2n:x/2n,b=y%2n?(3n*y+q)/2n:y/2n;
        const dx=a>x?a-x:x-a,dy=b>y?b-y:y-b;
        assert(dx%8n===dy%8n,"large dyadic");
        assert(dx%M===dy%M,"large odd");
        x=a;y=b;large++;
      }
    }
  }
  return {grids,inputs,schedules,comparisons,paired,large};
}
console.log(JSON.stringify(main(),null,2));
