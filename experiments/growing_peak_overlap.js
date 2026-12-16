function experiment(){
 const A=(b,m)=>{if(!b)throw Error(m)};
 const gcd=(a,b)=>{while(b){let t=a%b;a=b;b=t}return a};
 const lcm=(a,b)=>a/gcd(a,b)*b;
 const step=x=>x%2n?(3n*x+1n)/2n:x/2n;
 const rough=(x,S)=>{for(const p of S)while(x%p===0n)x/=p;return x};
 const C={paths:0,arcs:0,pairs:0,blocks:0,exclusiveChecks:0,cutChecks:0,partitions:0,crtWitnesses:[],replayedWitnessSteps:0};
 function peaks(x,cap){let X=[],t=[],prev=0n;for(let i=0;i<=cap;i++){if(x%2n===0n&&prev%2n){X.push(x+1n);t.push(i)}if(x===1n)break;prev=x;x=step(x)}let h=[],d=[];for(let i=0;i+1<X.length;i++){let z=X[i]-1n,k=0;while(z%2n===0n){z/=2n;k++}h.push(k);d.push(t[i+1]-t[i]-k)}return {X,h,d}}
 function verifyBlock(X,h,d,S){let m=X.length;if(m===0)return;let q=X.map(x=>rough(x,S)),P=q.reduce((a,b)=>a*b,1n),L=q.reduce(lcm,1n),M=P/L,G=1n,D=1n,U=1n,L2=1n;
 let e=0,s=0;for(let i=0;i<m-1;i++){e+=h[i]*(i+1)*(m-i-1);s+=d[i]*(i+1)*(m-i-2)}
 for(let i=0;i<m;i++){let E=0,O=0;for(let j=i+1;j<m;j++){E+=h[j-1];O+=d[j-1];let z=gcd(q[i],q[j]);let carry=(2n**BigInt(E+O)*X[j]-3n**BigInt(O)*X[i]);let den=3n**BigInt(d[j-1]);A(carry>0n&&carry%den===0n,"carry normalization");let B=carry/den;A(B<2n**BigInt(E)*3n**BigInt(O-d[j-1]),"normalized carry bound");A(B%z===0n,"gcd divides normalized carry");if(j===i+1)A(B===2n**BigInt(h[i])-1n,"adjacent Mersenne");G*=z;L2=lcm(L2,z);D*=B;C.pairs++}}
 A(G%M===0n&&D%G===0n,"overlap divisibility");A(D<=2n**BigInt(e)*3n**BigInt(s),"cut exponents");C.cutChecks++;
 for(let i=0;i<m;i++){let other=1n;for(let j=0;j<m;j++)if(i!==j)other=lcm(other,q[j]);let u=q[i]/gcd(q[i],other);A(gcd(U,u)===1n,"exclusive factors pairwise coprime");U*=u;C.exclusiveChecks++}
 A(U*L2===L&&M%L2===0n&&(M*M)%(P/U)===0n,"exclusive identities");C.blocks++;
 return {P,L,U,e,s,M}
 }
 function check(p){if(p.X.length<2)return;C.paths++;C.arcs+=p.h.length;
 for(const r of [2,3,5,8,13])for(const S of [[2n,3n],[2n,3n,5n,7n,11n]]){let e=0,s=0,M=1n,loss=1n,totH=0,totD=0;
 for(let i=0;i<p.X.length;i+=r){let j=Math.min(i+r,p.X.length);let h=p.h.slice(i,j-1),d=p.d.slice(i,j-1);let b=verifyBlock(p.X.slice(i,j),h,d,S);e+=b.e;s+=b.s;M*=b.M;loss*=b.P/b.U;totH+=h.reduce((a,b)=>a+b,0);totD+=d.reduce((a,b)=>a+b,0)}
 A(e<=Math.floor(r*r/4)*totH&&s<=Math.floor((r-1)*(r-1)/4)*totD,"uniform cut bound");A((M*M)%loss===0n,"partition exclusive bound");C.partitions++;
 }}
 for(let x=1n;x<=1200n;x++)check(peaks(x,1000));let z=123456789n,mask=(1n<<160n)-1n;for(let i=0;i<36;i++){z=(z*6364136223846793005n+1442695040888963407n)&mask;check(peaks(z|(1n<<159n),250))}
 // independent exact tests for artificial repetitions of the actual trivial cycle
 for(let r=1;r<=12;r++)verifyBlock(Array(r).fill(3n),Array(r-1).fill(1),Array(r-1).fill(1),[2n,3n]);
 function inv(a,m){let r=m,t=0n,u=1n;while(a){let q=r/a;[r,a]=[a,r%a];[t,u]=[u,t-q*u]}A(r===1n,"inverse");return (t%m+m)%m}
 function prime(d){if(d<2)return false;for(let j=2;j*j<=d;j++)if(d%j===0)return false;return true}
 for(let K of [8,16,32,64,96,128]){
 let M=1n,mods=[];for(let d=2;d<=K/2;d++)if(prime(d)){let m=9n**BigInt(d)-8n**BigInt(d);A(gcd(M,m)===1n,"coprime prime-lag moduli");M*=m;mods.push([d,m])}
 // X0=8^K u-9, u multiple of 54, X0=0 mod M.
 let W=8n**BigInt(K),u=54n*((9n*inv(W*54n%M,M))%M+M),X=[];for(let i=0;i<=K;i++)X.push(9n**BigInt(i)*8n**BigInt(K-i)*u-9n);
 let x=X[0]-1n;for(let i=0;i<K;i++){A(x+1n===X[i]&&x%2n===0n,"witness peak");x=step(x);A(x%2n===1n,"witness first odd");x=step(x);A(x%2n===1n,"witness second odd");x=step(x);A(x+1n===X[i+1]&&x%2n===0n,"witness next peak");C.replayedWitnessSteps+=3}
 let q=X.map(x=>rough(x,[2n,3n])),P=q.reduce((a,b)=>a*b,1n),L=q.reduce(lcm,1n),D=P/L,B=1n;
 for(let [d,m] of mods){for(let i=0;i<=K;i+=d)A(q[i]%m===0n,"repeated lag divisor");B*=m**BigInt(Math.floor(K/d))}
 A(D%B===0n,"constructed overlap budget");for(let i=0;i<K;i++)A(gcd(q[i],q[i+1])===1n,"adjacent overlap zero");
 A(B>=2n**BigInt(Math.floor(3*K*mods.length/4)),"uniform witness lower bound");
 C.crtWitnesses.push({K,primeLags:mods.length,seedBits:X[0].toString(2).length,deficitLowerBits:B.toString(2).length-1,elapsed:3*K,actualDeficitBits:D.toString(2).length-1});
 }
 return C;
}
console.log(JSON.stringify(experiment(),null,2));
