// Exact BigInt checks; no logarithm evaluated by floating point.
function check(){
 const assert=(x,m)=>{if(!x)throw Error(m)}, B=1n<<120n,ceil=(a,b)=>(a+b-1n)/b, abs=x=>x<0n?-x:x;
 const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a};
 function logbounds(d){let lo=0n,n=80n;for(let j=0n;j<n;j++)lo+=2n*B/((2n*j+1n)*d**(2n*j+1n));return [lo,lo+n+ceil(2n*B,d**(2n*n-1n)*(d*d-1n))]}
 const [l2,u2]=logbounds(3n),[l3,u3]=logbounds(2n);
 assert(l3>B&&l3*1000n>1098n*B,"log3");assert(2000n*B<1821n*l3,"2/(3 log3)<.607");
 const conv=[[12,19],[41,65],[53,84],[306,485],[665,1054],[15601,24727],[31867,50508],[79335,125743]];
 for(const [a,q] of conv){let A=BigInt(a),Q=BigInt(q);assert(gcd(A,Q)===1n&&(A*Q-1n)*u3<Q*Q*l2&&Q*Q*u2<(A*Q+1n)*l3,"convergent certificate")}
 let segments=0,states=0,arcs=0,discrepancies=0,moment=0,penalty=0,cycles=[],maxlen=0,high=0;
 const R=16n,powers=Array.from({length:17},(_,j)=>3n**BigInt(j));
 function run(xs,end,den=1n){
   const N=BigInt(xs.length);let L=xs.reduce((a,b)=>a<b?a:b);let h=0n,Olo=0n,Ohi=0n,Rlo=0n,Rhi=0n,Flo=0n,Fhi=0n;const bins=Array(16).fill(0);
   for(let i=0;i<xs.length;i++){
     let x=xs[i],y=i+1<xs.length?xs[i+1]:end;assert(x>0n&&2n*y===(x%2n?3n*x+den:x),"legal step");
     let t=L;while(3n*t<=x)t*=3n;
     const z=x**R,w=t**R;let j=0;while(j<15&&w*powers[j+1]<=z)j++;assert(w*powers[j]<=z&&z<w*powers[j+1],"phase bin");bins[j]++;
     const r=B*L/x,f=B*t/x;Rlo+=r;Rhi+=ceil(B*L,x);Flo+=f;Fhi+=ceil(B*t,x);
     if(x%2n){Olo+=r;Ohi+=ceil(B*L,x);assert(3n*(x+den)>=3n*x+den,"reciprocal loss");}
     if(x>=3n*L){h++;assert(9n*(t-L)>=2n*x,"shell penalty");}
   }
   // The minimum is L/den. Normalize reciprocals by L/den.
   const delta=B*L/end-ceil(B*L,xs[0]);
   assert(4n*Olo<=3n*(Rhi-delta),"telescoped reciprocal moment");moment++;
   if(h){assert(9n*(Fhi-Rlo)>=2n*h*B,"aggregate shell penalty");penalty++;}
   for(const [a,q0] of conv.slice(0,5)){
     let q=BigInt(q0);if(q>N)continue;
     // D=4/q+2q/(3N)*sum odd reciprocal + q/N.
     let D=ceil(4n*B,q)+ceil(2n*q*Ohi*den,3n*N*L)+ceil(q*B,N);
     for(let start=0;start<16;start++){let k=0;for(let width=1;width<16;width++){k+=bins[(start+width-1)%16];assert(abs(BigInt(k)*R-N*BigInt(width))*B<=N*R*D,"arc discrepancy");arcs++}}
     assert(3000n*Fhi<=1821n*N*B+2000n*N*D,"phase envelope");
     // O/3 <= .607 N/4+N D/6-h/18-delta/4, all normalized by minimum.
     assert(18000n*Olo<=81945n*N*B/10n+9000n*N*D-3000n*h*B-13500n*delta,"correction budget");
     discrepancies++;
   }
   segments++;states+=xs.length;high+=Number(h);maxlen=Math.max(maxlen,xs.length);
 }
 function orbit(x,n){let xs=[],seen=new Set();while(xs.length<n&&!seen.has(x)){seen.add(x);xs.push(x);x=x%2n?(3n*x+1n)/2n:x/2n}if(xs.length>=19)run(xs,x)}
 for(let i=1;i<=1200;i++)orbit(BigInt(i),256);
 let seed=31771;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
 for(let i=0;i<120;i++)orbit((1n<<BigInt(25+rnd(100)))+BigInt(1+rnd(1000000)),512);
 for(const [a,q] of conv.slice(0,5)){let n=BigInt(q),s=BigInt(a),D=(1n<<n)-3n**s;if(D<=0n)continue;
   let H=0n,w=[];for(let j=0n;j<n;j++){let b=(j+1n)*s/n-j*s/n;w.push(b);if(b)H=3n*H+(1n<<j);}
   let g=gcd(H,D),den=D/g,x=H/g,x0=x,xs=[];for(let j=0;j<q;j++){assert(x%2n===w[j],"rational parity");xs.push(x);x=x%2n?(3n*x+den)/2n:x/2n}
   assert(x===x0&&new Set(xs).size===q,"primitive rational cycle");
   let L=xs.reduce((a,b)=>a<b?a:b),U=xs.reduce((a,b)=>a>b?a:b);
   assert(U*3n**s<3n*L*(1n<<n),"balanced range");assert(den>1n,"nonintegral witness");run(xs,x,den);
   cycles.push({period:q,odd:a,denominator_bits:den.toString(2).length,minimum_floor:(L/den).toString(),range_milli:Number(1000n*U/L)});
 }
 return {convergent_certificates:conv.length,segments,states,largest_segment:maxlen,phase_grid_arc_checks:arcs,discrepancy_and_budget_checks:discrepancies,reciprocal_moment_checks:moment,positive_shell_penalty_checks:penalty,high_states:high,rational_cycles:cycles};
}
console.log(JSON.stringify(check(),null,2));
