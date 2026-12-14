#!/usr/bin/env node
// Exact constants and finite local checks for the dimer bidirectional cluster bound.
function experiment(){
 const assert=(b,m)=>{if(!b)throw Error(m)},P=(a,n)=>BigInt(a)**BigInt(n);
 const s0=137500000000n,b=370,Q=1500n,mu=1585n,nu=1893n,C=325200000n;
 assert(P(9,300)<P(8,317),"mu");
 assert(P(4,500)<P(3,631),"nu");
 assert(P(9,16*41)*P(3,15*18)<P(8,16*41)*P(4,15*18),"ratio");
 let W=0n,D=Q**BigInt(b);
 for(let i=0;i<b;i++){let a=mu**BigInt(i)*Q**BigInt(b-i),z=nu**BigInt(b-i)*Q**BigInt(i);W+=a<z?a:z}
 assert(W<C*D,"W bound");
 assert(163n*100n>271n*60n,"e lower");
 assert(P(27,26)>s0*P(10,26),"log s0");
 assert(P(271,6)*15n>16n*BigInt(b)*P(100,6),"log b");
 assert(56n*100n>69n*81n,"log2 lower");
 assert(41n*207n*s0>C*(133n*26461n+60000n),"endpoint");
 assert(41n*207n*s0>133000n*C,"derivative");
 let starts=0,circuits=0,forward=0,backward=0,endpoint=0,maxU=0,maxV=0;
 for(let x=15n;x<1000000n;x+=24n){
  starts++;let z=x,v=0,u=0;
  while(z%8n===7n){z=(9n*z+1n)/8n;v++}
  if(z%4n!==0n)continue;
  let y=z;
  while(y%4n===0n){y=3n*y/4n;u++}
  if(y%24n!==15n)continue;
  circuits++;maxU=Math.max(maxU,u);maxV=Math.max(maxV,v);
  const q=y/P(3,u);
  assert((x+1n)%P(8,v)===0n&&P(8,v)*(z+1n)===P(9,v)*(x+1n),"B run");
  assert(z===P(4,u)*q&&y===P(3,u)*q&&q%6n===5n,"A endpoint");endpoint++;
  assert(P(8,v)*(y+1n)<P(9,v)*(x+1n),"forward identity");
  assert(P(3,u)*(x+1n)<P(4,u)*y,"backward identity");
  assert(P(y+1n,300)<P(x+1n,317),"forward height");forward++;
  assert(P(x+1n,500)<P(y+1n,631),"backward height");backward++;
 }
 return {b_excluded_through:b,W_floor:(W/D).toString(),W_upper:C.toString(),s0:s0.toString(),starts,circuits,endpoint,forward,backward,maxU,maxV};
}
console.log(JSON.stringify(experiment(),null,2));
