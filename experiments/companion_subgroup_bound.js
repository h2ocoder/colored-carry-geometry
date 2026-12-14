#!/usr/bin/env node
// Exact finite checks; Node.js, no dependencies. No claim of exhaustive cycle search.
function experiment() {
  "use strict";
  function assert(x, label) { if (!x) throw Error(label); }
  const gcd = (a,b) => { while(b) [a,b]=[b,a%b]; return a; };
  const modPow = (a,n,d) => { let x=1%d; for(let i=0;i<n;i++) x=x*a%d; return x; };
  let state=20261214;
  const next = n => { state=(Math.imul(state,1664525)+1013904223)>>>0; return state%n; };
  function word(k,t) {
    const w=Array.from({length:k},(_,i)=>Number(i<t));
    for(let i=k-1;i>0;i--) { const j=next(i+1); [w[i],w[j]]=[w[j],w[i]]; }
    return w;
  }
  function carry(w) {
    let H=0n,t=0;
    for(let i=0;i<w.length;i++) if(w[i]) { H=3n*H+(1n<<BigInt(i)); t++; }
    const D=(1n<<BigInt(w.length))-3n**BigInt(t);
    const g=gcd(H,D);
    return {H,D,a:H/g,r:D/g,t};
  }
  function subgroup(d) {
    const H=new Set([1%d]), queue=[1%d];
    for(let i=0;i<queue.length;i++) for(const m of [2,3]) {
      const y=queue[i]*m%d;
      if(!H.has(y)) { H.add(y); queue.push(y); }
    }
    return H;
  }
  function checkCycle(w,d,Hset) {
    const k=w.length, c=carry(w), {r,t}=c;
    assert(c.D>0n && c.a>0n, "positive cycle");
    if(r%BigInt(d)) return "cancelled";
    let a=c.a;
    const seen=new Set(), odds=[];
    const coset=new Set([...Hset].map(x=>x*Number(a%BigInt(d))%d));
    for(let i=0;i<k;i++) {
      assert(Number(a%2n)===w[i],"parity");
      assert(gcd(a,6n*r)===1n || (!w[i] && gcd(a,3n*r)===1n),"unit condition");
      assert(coset.has(Number(a%BigInt(d))),"coset");
      if(seen.has(a)) return "nonprimitive";
      seen.add(a);
      if(w[i]) odds.push(a);
      a=(w[i]?3n*a+r:a)/2n;
    }
    assert(a===c.a,"return");
    odds.sort((a,b)=>a<b?-1:a>b?1:0);
    const g=Hset.size,h=2*g,B=6*d;
    const u=(r*BigInt(g)+BigInt(9*d-1))/BigInt(9*d);
    let num=1n,den=1n;
    for(let i=0;i<t;i++) {
      const a=odds[i];
      assert(a>=BigInt(B*Math.floor(i/h)+1),"rank");
      if(i>=h) {
        const j=BigInt(i-h+1);
        assert(BigInt(h)*a>=BigInt(B)*j,"tail rank");
        assert((3n*a+r)*j<=3n*a*(j+u),"tail factor");
      }
      num*=3n*a+r; den*=a;
    }
    assert(num===(den<<BigInt(k)),"multiplier product");
    const e=BigInt(k+8*h);
    assert(8*t<3*k,"frequency");
    assert(8n*u>=e || (1n<<e)<(r+3n)**BigInt(4*h)*(1n<<(8n*u)),"power bound");
    return t>=h?"long":"short";
  }
  const results=[];
  for(const d of [5,7,23,47,73,1081]) {
    const H=subgroup(d), g=H.size, h=2*g, B=6*d;
    const phi=Array.from({length:d},(_,i)=>i).filter(i=>gcd(i,d)===1).length;
    assert(phi%g===0,"subgroup index");
    const options=[];
    for(let k=3;k<=220;k++) for(let t=1;8*t<3*k;t++)
      if(modPow(2,k,d)===modPow(3,t,d)) options.push([k,t]);
    const counts={cancelled:0,nonprimitive:0,long:0,short:0};
    for(let i=0;i<1000;i++) {
      const [k,t]=options[next(options.length)];
      counts[checkCycle(word(k,t),d,H)]++;
    }
    const covered=new Set(); let synthetic=0;
    for(let c=1;c<d;c++) {
      if(gcd(c,d)!==1 || covered.has(c)) continue;
      const C=new Set([...H].map(x=>x*c%d));
      for(const x of C) covered.add(x);
      const A=[];
      for(let a=1;a<=3*B;a++) if(gcd(a,6)===1 && C.has(a%d)) A.push(a);
      assert(A.length===3*h,"block cardinality");
      for(let i=0;i<A.length;i++) {
        assert(A[i]>=B*Math.floor(i/h)+1,"synthetic rank");
        if(i>=h) assert(h*A[i]>=B*(i-h+1),"synthetic tail rank");
        synthetic++;
      }
    }
    results.push({d,g,phi,index:phi/g,admissible_pairs:options.length,samples:1000,...counts,synthetic});
  }
  const witness=[];
  function valuation(n,p) { let e=0; while(n%p===0n){e++;n/=p;} return e; }
  for(const [p,k,s] of [[7,70,44],[23,297,187]]) {
    let found=false;
    for(let j=0;j<1000;j++) {
      const w=word(k,s), x=carry(w), y=carry(w.map(b=>1-b)), P=BigInt(p);
      assert(x.D>0n && y.D>0n && x.D%P===0n && y.D%P===0n,"common raw divisor");
      if(x.r%P===0n || y.r%P!==0n) continue;
      // Verify both exact periodic orbits, including primitive period.
      for(const [v,z] of [[w,x],[w.map(b=>1-b),y]]) {
        let n=z.a; const seen=new Set();
        for(const b of v) {
          assert(!seen.has(n),"witness primitive");
          seen.add(n);
          assert(Number(n%2n)===b,"witness parity");
          n=(b?3n*n+z.r:n)/2n;
        }
        assert(n===z.a,"witness return");
      }
      witness.push({p,k,s,attempt:j+1,word:w.join(""),raw_original_v:valuation(x.D,P),raw_companion_v:valuation(y.D,P),original_carry_v:valuation(x.H,P),companion_carry_v:valuation(y.H,P),original_reduced_denominator:x.r.toString(),companion_reduced_denominator:y.r.toString()});
      found=true; break;
    }
    assert(found,"expected local cancellation counterexample");
  }
  const conditional=[];
  for(const [d,R] of [[23,512000000000n],[47,500000000000n],[1081,1040000000000n]]) {
    const g=BigInt(subgroup(d).size),h=2n*g;
    const u=((R/BigInt(d))*g+8n)/9n;
    const L=BigInt((R+3n).toString(2).length);
    assert(R+3n<(1n<<L),"bit bound");
    const K=8n*u+4n*h*L-8n*h;
    assert(53n*K<11550000000000n,"external conditional comparison");
    conditional.push({d,R:R.toString(),upper_k:K.toString(),upper_53k:(53n*K).toString()});
  }
  return {seed:20261214,results,witness,conditional};
}
console.log(JSON.stringify(experiment(),null,2));
