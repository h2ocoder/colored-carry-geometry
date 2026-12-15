// Exact varying-modulus sparse gap census. Run with Node.js.
function mixed(){
  const assert=(p,msg)=>{if(!p)throw Error(msg)};
  const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a};
  const lcm=(a,b)=>a/gcd(a,b)*b;
  let grids=0,states=0,pairs=0,zeroOverlap=0;
  const specs=[
    [5,7],[5,25],[25,5],[25,25],[35,5],[5,13],[13,1,1,13],
    [5,1,5],[5,1,25],[25,1,25],[1,5,5],[1,5,1,5],
    [35,5,7],[5,7,35],[35,1,35],[5,25,5,25],
    [5,1,5,1,5],[13,1,1,13,13],[25,5,1,25,5],
    [7,5,7,5],[1,1,35,1,1,35],[35,1,1,5,7,35],
    [5,7,1,1,5,7],[25,1,5,1,25,5]
  ];
  for(const q of [1,5,23])for(const k of [3,4])for(const ms of specs){
    const L=ms.length,N=2**(k+L),M=ms.reduce(lcm,1),P=N*M;
    let K0=1,K1=1;
    for(let i=0;i<L;i++)for(let j=i+1;j<L;j++){
      const g=gcd(ms[i],ms[j]);
      K0=lcm(K0,g/gcd(g,3**(j-i)-1));
      if((j-i)%2)K1=lcm(K1,g);
    }
    if(K0===1&&K1===1)zeroOverlap++;
    const map=new Map();
    for(let x=1;x<=P;x++){
      let y=x,word=0;const obs=[];
      for(let i=0;i<L;i++){
        const z=y%2?(3*y+q)/2:y/2,d=Math.abs(z-y);
        word=word*2**k+d%2**k;obs.push(d%ms[i]);y=z;
      }
      const key=word+"|"+obs.join(",");
      if(!map.has(key))map.set(key,x);
      else {const a=map.get(key);assert(typeof a==="number","third member");map.set(key,[a,x]);}
    }
    let p0=0,p1=0;
    for(const v of map.values())if(Array.isArray(v)){
      const [x,y]=v,a=x%2?y:x,b=x%2?x:y,c=(a/2)%2?q:0;
      assert(a%2===0&&b%2===1,"parity");
      assert((a-2*c)%(N/4)===0,"dyadic");
      assert((a-2*c)%(c?K1:K0)===0,"CRT kernel");
      if(c===0)p0++;else p1++;
    }
    assert(p0===4*M/K0&&p1===4*M/K1,JSON.stringify({q,k,ms,M,K0,K1,p0,p1}));
    grids++;states+=P;pairs+=p0+p1;
  }
  return {grids,states,pairs,zeroOverlap};
}
console.log(JSON.stringify(mixed(),null,2));
