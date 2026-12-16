"use strict";
function main(){
  const assert=(p,m)=>{if(!p)throw Error(m||"assertion")};
  const p2=n=>2n**BigInt(n),p3=n=>3n**BigInt(n),H=x=>BigInt(x.toString(2).length);
  const gcd=(a,b)=>{while(b)[a,b]=[b,a%b];return a};
  const lcm=(a,b)=>a/gcd(a,b)*b;
  function val(x,p){let n=0;while(x%p===0n){x/=p;n++}return n}
  function T(x){return x%2n===0n?x/2n:(3n*x+1n)/2n}
  function mod(x,m){return (x%m+m)%m}
  function inv(x,m){let a=m,b=mod(x,m),u=0n,v=1n;while(b){let q=a/b;[a,b]=[b,a-q*b];[u,v]=[v,u-q*v]}assert(a===1n);return mod(u,m)}
  function crt(x,M,z,m){return x+M*mod((z-x)*inv(M,m),m)}
  let replay=0,windows=0,eligible=0,potentialChecks=0,gcdChecks=0,lcmChecks=0,actualPeaks=0,actualSeeds=0,constructed=0,maxBits=0;
  function arc(X){let x=X-1n;assert(x>0n&&x%2n===0n);let h=val(x,2n),v=x/p2(h),d=val(v+1n,2n),Y=p3(d)*(v+1n)/p2(d);
    let z=x;for(let j=0;j<h+d;j++){assert(z%2n===BigInt(j>=h));z=T(z);replay++}assert(z+1n===Y);
    assert(p2(h+d)*Y===p3(d)*(X+p2(h)-1n));return {X,Y,h,d,L:h+d};
  }
  function check(arcs){
    const r=arcs.length,X=arcs[0].X,Y=arcs[r-1].Y;let N=0,s=0,C=0n;
    const xs=arcs.map(a=>a.X).concat(Y);
    for(let a of arcs){C=p3(a.d)*(C+p2(N)*(p2(a.h)-1n));N+=a.L;s+=a.d;}
    assert(C===p2(N)*Y-p3(s)*X&&C>0n&&C<6n**BigInt(N));
    assert(C%gcd(X,Y)===0n);gcdChecks++;
    assert(H(Y)<=H(X)+BigInt(N)&&H(X)<=H(Y)+BigInt(N));
    let prod=1n,ell=1n,pairs=1n;
    for(let i=0;i<xs.length;i++){prod*=xs[i];ell=lcm(ell,xs[i]);for(let j=0;j<i;j++)pairs*=gcd(xs[i],xs[j]);}
    assert(ell<=prod&&ell*pairs>=prod);lcmChecks++;
    let A=BigInt(N),good=true;
    for(let a of arcs){if(A>2n*H(a.X))good=false;A-=BigInt(a.L)}assert(A===0n);
    if(good){
      eligible++;A=BigInt(N);let pn=1n,pd=1n;
      for(let a of arcs){let n=A+H(Y),d=n-BigInt(a.L);assert(n<=5n*H(a.X)&&d>0n);
        assert(BigInt(a.L)*n<=5n*H(a.X)*BigInt(a.L));
        pn*=n;pd*=d;A-=BigInt(a.L);potentialChecks++;
      }
      assert(pn*H(Y)===pd*(BigInt(N)+H(Y)));
      assert(BigInt(N)+H(Y)<=5n*H(X));
    }
    windows++;
  }
  for(let x=2n;x<12002n;x+=6n){let X=x+1n,as=[];for(let r=1;r<=8;r++){let a=arc(X);as.push(a);X=a.Y;check(as)}}
  for(let seed=2n;seed<=4000n;seed++){let x=seed,ps=[],seen=new Set();while(x!==1n){assert(!seen.has(x));seen.add(x);let y=T(x);if(x%2n&&y%2n===0n&&y!==2n)ps.push(y+1n);x=y}
    actualSeeds++;actualPeaks+=ps.length;let as=[];for(let i=0;i+1<ps.length;i++){let a=arc(ps[i]);assert(a.Y===ps[i+1]);as.push(a);}
    for(let i=0;i<as.length;i++)for(let r=1;r<=4&&i+r<=as.length;r++)check(as.slice(i,i+r));
  }
  const S=[5n,7n,11n,13n,17n];
  const samples=[];
  for(let r of [1,2,4,8,16,32,64]){
    let M=p2(3*r+1),B=0n,A=1n,Q=1n;
    for(let i=0;i<r;i++){B=9n*(B+Q);A*=9n;Q*=8n}
    let z=mod((Q-B)*inv(A,M),M);
    z=crt(z,M,3n,9n);M*=9n;
    const caps=[];
    for(let p of S){let m=p,k=1;while(m<=BigInt(r+1)){m*=p;k++}let ip=inv(8n,m),v=0n;
      for(;v<m;v++){let w=v,ok=w!==0n;for(let i=0;i<r&&ok;i++){w=mod(9n*(w+1n)*ip,m);ok=w!==0n}if(ok)break}
      assert(v<m);z=crt(z,M,v,m);M*=m;caps.push([p,k]);
    }
    for(let b of [64,256,1024,4096]){
      let X=z+M*p2(b),xs=[X],as=[];
      for(let i=0;i<r;i++){let a=arc(X);assert(a.h===1&&a.d===2&&a.Y>X);as.push(a);X=a.Y;xs.push(X)}
      for(let i=0;i<xs.length;i++){assert(val(xs[i],3n)===(i===0?1:2));for(let [p,k] of caps)assert(val(xs[i],p)<k)}
      for(let i=1;i<=r;i++)check(as.slice(0,i));
      let largestG=1n;for(let i=0;i<xs.length;i++)for(let j=i+1;j<xs.length;j++){let g=gcd(xs[i],xs[j]);if(g>largestG)largestG=g;assert(g<6n**BigInt(3*(j-i)))}
      maxBits=Math.max(maxBits,Number(H(X)));constructed++;
      if(b===4096)samples.push({r,startBits:Number(H(xs[0])),endBits:Number(H(X)),maxPairGcdBits:Number(H(largestG)),totalSteps:3*r});
    }
  }
  return {windows,eligiblePotentialWindows:eligible,potentialChecks,gcdChecks,lcmChecks,actualSeeds,actualPeaks,constructed,replayedSteps:replay,maxBits,samples,allAssertionsPassed:true}
}
console.log(JSON.stringify(main(),null,2));
