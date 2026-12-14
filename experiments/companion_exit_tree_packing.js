#!/usr/bin/env node
// Exact exit-tree packing and normalized multiplier dynamic program.
function experiment(){
  "use strict";
  const assert=(x,m)=>{if(!x)throw Error(m);};
  const gcd=(a,b)=>{while(b)[a,b]=[b,a%b];return a;};
  const cmp=(x,y)=>{const d=x[0]*y[1]-y[0]*x[1];return d<0n?-1:d>0n?1:0;};
  function rat(n,d){const g=gcd(n,d);return [n/g,d/g];}
  const mul=(x,y)=>rat(x[0]*y[0],x[1]*y[1]), one=[1n,1n];
  const pow=(x,n)=>rat(x[0]**BigInt(n),x[1]**BigInt(n));
  function U(a,r){a=3n*a+r;let e=0;while(a%2n===0n){a/=2n;e++;}return [a,e];}
  function group(d){let G=new Set([1%d]),q=[1%d];for(let i=0;i<q.length;i++)for(const m of [2,3]){const x=q[i]*m%d;if(!G.has(x)){G.add(x);q.push(x);}}return G;}
  function graph(r,d,c,L){
    const R=BigInt(r),LL=BigInt(L),C=new Set([...group(d)].map(x=>x*c%d)),A=[],S=new Set(),F=new Map(),children=new Map();
    for(let a=1;a<=L;a+=2)if(a%3!==0&&C.has(a%d)){A.push(a);S.add(a);children.set(a,[]);}
    for(const a of A){const u=Number(U(BigInt(a),R)[0]);assert(Number.isSafeInteger(u),"safe small graph");F.set(a,u);if(u<=L){assert(S.has(u),"internal image candidate");children.get(u).push(a);}}
    const roots=A.filter(a=>F.get(a)>L),exitImage=new Set(roots.map(a=>F.get(a)));
    assert(exitImage.size===roots.length,"distinct outside images");
    const owner=new Map(),depth=new Map(),products=new Map(),profiles=[];
    const weight=a=>rat(BigInt(L)*(3n*BigInt(a)+R),BigInt(a)*(3n*LL+R));
    for(const root of roots){
      const stack=[[root,1,weight(root)]],profile=[one];let height=0;
      while(stack.length){
        const [a,len,w]=stack.pop();assert(!owner.has(a),"disjoint acyclic exit trees");owner.set(a,root);depth.set(a,len);products.set(a,w);
        assert(cmp(w,one)>=0,"nonnegative normalized weight");
        if(len>height)height=len;
        if(!profile[len]||cmp(w,profile[len])>0)profile[len]=w;
        for(const b of children.get(a))stack.push([b,len+1,mul(w,weight(b))]);
      }
      assert(profile.length===height+1&&profile.every(Boolean),"all lengths feasible");
      profiles.push({root,height,profile});
    }
    for(const a of A)if(!owner.has(a)){assert(F.get(a)<=L&&!owner.has(F.get(a)),"closed nonexit components");}
    const heights=profiles.map(p=>p.height).sort((a,b)=>b-a),prefix=[0];
    for(const h of heights)prefix.push(prefix[prefix.length-1]+h);
    const D=new Set(F.values()).size,I=new Set([...F.values()].filter(u=>u<=L)).size;
    const capacity=q=>prefix[Math.min(q,heights.length)];
    function optimum(m,q){
      const dp=Array.from({length:m+1},()=>Array(q+1).fill(null));dp[0][0]=one;
      for(const {profile,height} of profiles){
        // Descending cardinality means all positive-length transitions use the previous root's row.
        for(let n=m;n>=1;n--)for(let p=q;p>=1;p--)for(let len=1;len<=Math.min(n,height);len++){
          const prev=dp[n-len][p-1];if(!prev)continue;
          const w=mul(prev,profile[len]);if(!dp[n][p]||cmp(w,dp[n][p])>0)dp[n][p]=w;
        }
      }
      let best=null;for(const v of dp[m])if(v&&(!best||cmp(v,best)>0))best=v;
      return best;
    }
    return {A,S,F,roots,owner,depth,products,profiles,heights,D,I,capacity,optimum,weight};
  }
  const direct={graphs:0,vertices:0,exitVertices:0,closedVertices:0,maxHeight:0,capacityComparisons:0,strictImprovements:0,maxImprovement:0,witness:null};
  for(const d of [1,5,7,23,47])for(const mult of [1,5,7,11])for(const c of [...new Set([1%d,(d-1)%d])]){
    const r=d*mult;
    const ls=new Set([1,Math.floor(r/4),Math.floor(r/2),r,2*r,5*r,10*r,22*r]);
    for(let j=1;j<=12;j++)ls.add(Math.floor(j*r/3)+1);
    for(const L of ls){if(L<1||L>5000)continue;
      const g=graph(r,d,c,L);
      direct.graphs++;direct.vertices+=g.A.length;direct.exitVertices+=g.owner.size;direct.closedVertices+=g.A.length-g.owner.size;
      direct.maxHeight=Math.max(direct.maxHeight,g.heights[0]||0);
      for(let t=2;t<=Math.min(100,2*g.A.length+2);t++){
        const old=Math.min(t-1,g.D,Math.floor((t+g.I)/2));
        let fresh=0;
        for(let m=1;m<t&&m<=g.A.length;m++)if(m<=g.capacity(t-m))fresh=m;
        assert(fresh<=old,"packing dominates one-step capacity");
        direct.capacityComparisons++;
        if(fresh<old){direct.strictImprovements++;const delta=old-fresh;if(delta>direct.maxImprovement){direct.maxImprovement=delta;direct.witness={r,d,c,L,t,N:g.A.length,D:g.D,I:g.I,exitRoots:g.roots.length,exitVertices:g.owner.size,old,fresh,heights:g.heights.slice(0,30)};}}
      }
    }
  }
  const brute={graphs:0,subsets:0,feasibleSubsets:0,dpComparisons:0,packingComparisons:0};
  for(const r of [1,5,7,11,13,17,19,23,25,29,31,35])for(const L of [7,12,19,25,31,37]){
    const g=graph(r,1,0,L),N=g.A.length;if(N>13)continue;brute.graphs++;
    const best=Array.from({length:N+1},()=>Array(N+1).fill(null));
    for(let mask=0;mask<(1<<N);mask++){
      brute.subsets++;let B=new Set();for(let i=0;i<N;i++)if(mask&(1<<i))B.add(g.A[i]);
      let p=0,valid=true,w=one,images=new Set();
      for(const a of B){const u=g.F.get(a);if(!g.owner.has(a)||images.has(u)||(u<=L&&!B.has(u))){valid=false;break;}images.add(u);if(u>L)p++;w=mul(w,g.weight(a));}
      if(!valid)continue;brute.feasibleSubsets++;
      if(!best[B.size][p]||cmp(w,best[B.size][p])>0)best[B.size][p]=w;
    }
    for(let m=0;m<=N;m++)for(let q=0;q<=Math.min(N,4);q++){
      let actual=null;for(let p=0;p<=q;p++)if(best[m][p]&&(!actual||cmp(best[m][p],actual)>0))actual=best[m][p];
      const predicted=g.optimum(m,q);
      assert((actual===null)===(predicted===null)&&(!actual||cmp(actual,predicted)===0),"exact DP versus exhaustive subsets");
      assert((m<=g.capacity(q))===(actual!==null),"exact packing feasibility");
      brute.dpComparisons++;brute.packingComparisons++;
    }
  }
  const cycles={seeds:0,capped:0,primitiveCycles:0,nontrivialOddCycles:0,rankChecks:0,strictCapacityImprovement:0,weightedChecks:0,strictWeightedImprovement:0,closedComponentRankChecks:0,largestOddLength:0,witness:null};
  for(let r=1;r<=200;r+=2)if(r%3!==0){
    const R=BigInt(r),found=new Map(),done=new Set();
    for(let a0=1;a0<=r;a0+=2)if(gcd(BigInt(a0),3n*R)===1n){
      cycles.seeds++;let a=BigInt(a0),path=[],loc=new Map(),capped=false;
      while(!loc.has(a)&&!done.has(a)){
        if(path.length>=3000||a>(1n<<80n)){capped=true;break;}
        loc.set(a,path.length);path.push(a);a=U(a,R)[0];
      }
      if(capped){cycles.capped++;continue;}
      if(loc.has(a)){
        const odd=path.slice(loc.get(a)),k=odd.reduce((s,b)=>s+U(b,R)[1],0),sorted=[...odd].sort((a,b)=>a<b?-1:a>b?1:0);
        assert(odd.every(b=>gcd(b,3n*R)===1n),"reduced actual cycle");
        found.set(sorted[0].toString(),{odd:sorted,k});
      }
      for(const b of path)done.add(b);
    }
    for(const {odd,k} of found.values()){
      cycles.primitiveCycles++;const t=odd.length;cycles.largestOddLength=Math.max(cycles.largestOddLength,t);
      if(t<2)continue;cycles.nontrivialOddCycles++;
      for(let i=1;i<t;i++){
        const L=Number(odd[i-1]);if(L>1000||!Number.isSafeInteger(L))continue;
        const q=t-i,g=graph(r,1,0,L),m=i;
        assert(odd.slice(0,i).every(a=>g.owner.has(Number(a))),"actual low nodes in exit trees");
        assert(m<=g.capacity(q),"actual cycle packing");
        assert(m<=g.D&&2*m<=t+g.I,"old actual capacity");
        const old=Math.min(t-1,g.D,Math.floor((t+g.I)/2));
        let fresh=0;for(let n=1;n<t&&n<=g.A.length;n++)if(n<=g.capacity(t-n))fresh=n;
        assert(m<=fresh&&fresh<=old,"actual rank improved bound");
        cycles.rankChecks++;if(fresh<old)cycles.strictCapacityImprovement++;if(g.owner.size<g.A.length)cycles.closedComponentRankChecks++;
        if(m>16||q>16||L>600)continue;
        const opt=g.optimum(m,q);assert(opt!==null,"actual feasible DP");
        let actual=one,naive=one;for(let j=0;j<m;j++){actual=mul(actual,g.weight(Number(odd[j])));naive=mul(naive,g.weight(g.A[j]));}
        assert(cmp(actual,opt)<=0&&cmp(opt,naive)<=0,"weighted optimum bound");
        const upper=mul(pow(rat(3n*BigInt(L)+R,BigInt(L)),t),opt);
        assert(cmp([1n<<BigInt(k),1n],upper)<=0,"exact cycle multiplier inequality");
        cycles.weightedChecks++;
        if(cmp(opt,naive)<0){cycles.strictWeightedImprovement++;if(!cycles.witness)cycles.witness={r,t,k,m,q,L,odd:odd.map(String),weighted:opt.map(String),naive:naive.map(String)};}
      }
    }
  }
  return {direct,brute,cycles};
}
console.log(JSON.stringify(experiment(),null,2));
