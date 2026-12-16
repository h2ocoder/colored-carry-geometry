// Exact sparse-clock output and CRT barrier checks.
function main(){
  let ternaryRows=0,ternaryResidueChecks=0,repeatBlocks=0,maxBits=0;
  function ok(v,m){if(!v)throw Error(m)}
  for(let s=1;s<=96;s++){
    const M=3n**BigInt(s),inv2=(M+1n)/2n,r=3n*inv2%M,powers=[1n];
    for(let i=0;i<s;i++)powers.push(powers.at(-1)*r%M);
    for(let e=0;e<=2;e++){
      const out=new Set();
      if(e===0){out.add(M-1n);ternaryRows++}
      if(e===1)for(let u=0;u<=s;u++){out.add((powers[u]*inv2+M-1n)%M);ternaryRows++}
      if(e===2)for(let u=0;u<=s;u++)for(let v=0;v<=u;v++){out.add(((powers[u]+2n*powers[v])*inv2*inv2+M-1n)%M);ternaryRows++}
      if((e===0)||(e===1&&s>=2)||(e===2&&s>=3)){
        for(const y of out){ok(!out.has((y+1n)%M),"adjacent output residues");ternaryResidueChecks++}
      }
    }
  }
  function f6(x){let s=0;for(let i=0;i<6;i++){if(x&1n){s++;x=(3n*x+1n)/2n}else x/=2n}return [s,x]}
  let a=112n,P=192n,inc=27n;
  const witnesses=[];
  for(let k=1;k<=128;k++){
    let x=a;
    for(let j=0;j<k;j++){
      ok(x%192n===112n,"inversion class");
      const [s,y]=f6(x),[t,z]=f6(x+1n);
      ok(s===2&&t===2&&y===z+1n&&64n*z===9n*x+16n,"inversion step");
      x=z;repeatBlocks++;
    }
    ok(x>=16n,"end floor");
    ok(9n**BigInt(k)*(a-1n)>=64n**BigInt(k)*(x-1n),"contraction lower bound");
    const bits=a.toString(2).length;maxBits=Math.max(maxBits,bits);
    if(k<=3||k===16||k===128)witnesses.push({k,start:a.toString(),end:x.toString(),bits});
    if(k===128)break;
    let t=0n;
    while(t<64n&&(x+inc*t)%192n!==112n)t++;
    ok(t<64n,"CRT extension");
    a+=P*t;P*=64n;inc*=9n;
  }
  return {ternaryRows,ternaryResidueChecks,repeatBlocks,maxBits,witnesses,allAssertionsPassed:true}
}
console.log(JSON.stringify(main(),null,2));
