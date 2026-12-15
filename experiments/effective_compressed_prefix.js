// Exact finite tests for compressed carry truncations; no recurrence or external theorem assumed.
function check(){
 const A=(b,m)=>{if(!b)throw Error(m)},p2=n=>1n<<BigInt(n),p3=n=>3n**BigInt(n),abs=x=>x<0n?-x:x;
 const sum=w=>w.reduce((a,b)=>a+b,0);
 function affine(w){let N=1n,D=1n,c=0n;for(const a of w){c=p3(a)*c+(p3(a-1)-p2(a-1))*D;N*=p3(a);D*=p2(a+1)}return {N,D,c,S:sum(w),K:sum(w)+w.length}}
 function combine(x,y){return {N:x.N*y.N,D:x.D*y.D,c:x.c*y.N+x.D*y.c,S:x.S+y.S,K:x.K+y.K}}
 function power(x,t){let N=x.N**BigInt(t),D=x.D**BigInt(t);let num=x.c*(N-D);A(num%(x.N-x.D)===0n,"repeat carry");return {N,D,c:num/(x.N-x.D),S:x.S*t,K:x.K*t}}
 function prep(blocks){let prev={N:1n,D:1n,c:0n,S:0,K:0},events=[0],list=[];for(const [w,t] of blocks){let f=affine(w),q=power(f,t),s=prev.S;for(const a of w){s+=a;events.push(s)}events.push(prev.S+q.S);list.push({w,t,f,q,prev});prev=combine(prev,q)}return {events,list,full:prev}}
 function approx(z,T){for(const {w,f,q,prev} of z.list){let L=prev.S;if(T>=L+q.S)continue;let n,d,mode;
 if(T<L+f.S){let m=T-L,P=0;d=p3(m+1);n=d/3n;for(let i=0;i<w.length-1;i++){P+=w[i];if(P>m)break;n+=p2(P+i-1)*p3(m-P)}mode="prefix"}
 else{n=f.c;d=f.N-f.D;mode="infinite"}
 n=prev.c*d+prev.D*n;d=prev.N*d;A(3n*n>=d&&n<=d&&d<=p3(T+1),"height and range");return {n,d,mode}}
 throw Error("terminal approximation")}
 let rng=381721;function rnd(n){rng=(Math.imul(rng,1664525)+1013904223)>>>0;return (rng>>>8)%n}
 let pairs=0,gaps=0,prefix=0,infinite=0,ratio=0,nonzero=0,large=0,maxS=0,maxBudget=0,maxExpanded=0,saved=0,identical=0,equality=0;
 function pair(b,c){let x=prep(b),y=prep(c),S=x.full.S;A(S===y.full.S&&x.full.K===y.full.K,"same clocks");maxS=Math.max(maxS,S);let J=b.concat(c).reduce((n,z)=>n+z[0].length,0);maxBudget=Math.max(maxBudget,J);maxExpanded=Math.max(maxExpanded,x.full.K-S);let es=[...new Set([...x.events,...y.events])].sort((a,b)=>a-b);A(es.length-1<=2*J,"event count");saved+=2*(x.full.K-S)-es.length+1;if(x.full.c===y.full.c)identical++;pairs++;
 for(let i=0;i<es.length-1;i++){let T=es[i],u=es[i+1],a=approx(x,T),b=approx(y,T);gaps++;for(const [z,f] of [[x,a],[y,b]]){if(f.mode==="prefix")prefix++;else infinite++;if(f.n===f.d)equality++;const e=abs(f.n*z.full.N-f.d*z.full.c);A(e*e*p3(2*u)<=4n*f.d*f.d*z.full.N*z.full.N*p2(3*u),"compressed tail");}
 let n=b.n*a.d,d=b.d*a.n;A(n<=p3(2*(T+1))&&d<=p3(2*(T+1)),"ratio height");const e=abs(n*x.full.c-d*y.full.c);A(e*e*p3(2*u)<=576n*d*d*x.full.c*x.full.c*p2(3*u),"ratio tail");ratio++;
 if(S>=6&&3*T<S){let U=1+rnd(2*S+1),X=p3(S+U),Y=p2(x.full.K+2*U);A(n*Y!==d*X,"nonvanishing");nonzero++;}
 if(u-T>=100)large++;
 }
 }
 for(let j=0;j<180;j++){let b=Array.from({length:1+rnd(4)},()=>[Array.from({length:1+rnd(4)},()=>2+rnd(15)),1+rnd(24)]);let c=b.map(([w,t])=>[[...w].reverse(),t]).reverse();pair(b,c)}
 pair([[[2,3],1000],[[4],700]],[[[4],700],[[3,2],1000]]);
 pair([[[2],2000],[[3],1]],[[[3],1],[[2],2000]]);
 A(14n*30n**6n*162n*6n<10n*2n*10n**12n,"constant");
 return {pairs,identical_carry_pairs:identical,event_intervals:gaps,first_base_prefix_checks:prefix,infinite_base_checks:infinite,unit_approximation_checks:equality,ratio_tail_checks:ratio,nonvanishing_checks:nonzero,gaps_at_least_100:large,largest_S:maxS,largest_combined_budget:maxBudget,largest_expanded_label_count:maxExpanded,expanded_cut_savings:saved};
}
console.log(JSON.stringify(check(),null,2));
