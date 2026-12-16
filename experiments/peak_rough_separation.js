"use strict";
function main() {
  const assert=(x,msg)=>{if(!x)throw Error(msg||"assertion failed")};
  const p2=n=>2n**BigInt(n),p3=n=>3n**BigInt(n);
  function val(n,p){assert(n!==0n);if(n<0n)n=-n;let k=0;while(n%p===0n){n/=p;k++}return k}
  function rough(n,S){for(let p of S)while(n%p===0n)n/=p;return n}
  function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
  function lg(n){const b=n.toString(2).length,k=Math.max(0,b-53);return Math.log2(Number(n>>BigInt(k)))+k}
  function T(x){return x%2n===0n?x/2n:(3n*x+1n)/2n}
  let replayed=0;
  function arc(x){
    assert(x>0n&&x%2n===0n);const h=val(x,2n),v=x/p2(h),d=val(v+1n,2n),u=(v+1n)/p2(d),y=p3(d)*u-1n;
    assert(p2(h+d)*(y+1n)===p3(d)*(x+p2(h)));let z=x;
    for(let j=0;j<h+d;j++){assert(Number(z%2n)===(j<h?0:1));z=T(z);replayed++}
    assert(z===y&&y%6n===2n);return {x,y,h,v,d,u};
  }
  const sets=[[2n,3n],[2n,3n,5n,7n,11n,13n]];
  let windows=0,termsChecked=0,subsets=0,primeChecks=0;
  const stats=sets.map(()=>Array.from({length:6},()=>({windows:0,equal:0,largestEqualStart:"0",minNoveltyExponent:Infinity,minExample:[]})));
  function check(arcs,r,scanSubsets){
    const X=arcs[0].x+1n,Y=arcs[r-1].y+1n;
    let N=0,s=0;for(let j=0;j<r;j++){N+=arcs[j].h+arcs[j].d;s+=arcs[j].d}
    const last=arcs[r-1].d,U=p2(N)*Y,V=p3(s)*X;
    let t=0,rem=s,ts=[V],iMin=0;
    for(let j=0;j<r;j++){
      const {h,d,v}=arcs[j];if(v<arcs[iMin].v)iMin=j;
      if(j)ts.push(-p3(rem)*p2(t));
      ts.push(p3(rem)*p2(t+h));rem-=d;t+=h+d;
    }
    ts.push(-U);assert(ts.reduce((a,b)=>a+b,0n)===p3(s));assert(ts.length===2*r+1);
    assert(new Set(ts.map(z=>val(z,2n))).size===ts.length);
    assert(Math.min(...ts.map(z=>val(z,3n)))===last);
    const H=ts.reduce((a,b)=>{if(b<0n)b=-b;return a>b?a:b},0n);
    assert(H>=V&&H>=U&&U>V);
    if(scanSubsets){let sums=[0n];for(let z of ts)sums=sums.concat(sums.map(a=>a+z));for(let z of sums.slice(1)){assert(z!==0n);subsets++}}
    const v=arcs[iMin].v;
    assert(v*(U-V)<=BigInt(r)*U);
    let D=0,B=0;for(let j=0;j<r-1;j++){if(j<iMin)B+=arcs[j].d;else D+=arcs[j].d}
    assert(B+D+last===s);
    assert(arcs[r-1].u*p2(last+D)<=(v+1n)*p3(D));
    for(let k=0;k<sets.length;k++){
      const q=rough(X,sets[k]),w=rough(Y,sets[k]),g=gcd(q,w),a=q/g,b=w/g,P=a*b;
      assert(gcd(a,b)===1n&&rough(U/g,sets[k])*rough(V/g,sets[k])===P);
      assert(w*w*p2(2*last+2*D)*p3(B)<=(v+1n)**2n*p3(s-last+D));
      assert(w<=arcs[r-1].u);
      const st=stats[k][r-1];st.windows++;primeChecks++;
      const exponent=lg(P)/lg(X);
      if(exponent<st.minNoveltyExponent){st.minNoveltyExponent=exponent;st.minExample=[String(X),String(Y),String(a),String(b)]}
      if(P===1n){st.equal++;if(X>BigInt(st.largestEqualStart))st.largestEqualStart=String(X)}
    }
    windows++;termsChecked+=ts.length;
  }
  for(let x=2n;x<60002n;x+=6n){
    const arcs=[];let y=x;for(let r=1;r<=6;r++){const a=arc(y);arcs.push(a);y=a.y;check(arcs,r,x<602n&&r<=4)}
  }
  let seeds=0,peakVisits=0,actualGapChecks=0,actualRepeats=Array(6).fill(0);
  for(let seed=2n;seed<=5000n;seed++){
    let x=seed,peaks=[],seen=new Set();while(x!==1n){assert(!seen.has(x));seen.add(x);let y=T(x);if(x%2n===1n&&y%2n===0n&&y!==2n)peaks.push(y+1n);x=y}
    seeds++;peakVisits+=peaks.length;
    const qs=peaks.map(X=>rough(X,sets[0]));
    for(let i=0;i<qs.length;i++)for(let r=1;r<=6&&i+r<qs.length;r++){actualGapChecks++;if(qs[i]===qs[i+r])actualRepeats[r-1]++}
  }
  function inv(a,m){let r=m,n=a%m,s=0n,t=1n;while(n){let q=r/n;[r,n]=[n,r-q*n];[s,t]=[t,s-q*t]}assert(r===1n);return (s%m+m)%m}
  let constructed=0,largestBits=0;const samples=[];
  const lengths=[...Array.from({length:125},(_,i)=>i+4),256,512,1024];
  for(let S of sets){
    for(let d of lengths){
      const a=Math.max(1,Math.round(d/Math.sqrt(Math.log2(3)))),A=p3(a),M=p2(d+2);
      const z=((p2(d+1)-1n)*inv(A,M))%M;
      let j=1n,q;for(;;j++){q=z+j*M;if(S.filter(p=>p!==2n).every(p=>q%p!==0n&&(A*q+1n)%p!==0n))break}
      const X=A*q,one=arc(X-1n),Y=one.y+1n;
      assert(one.h===1&&one.d===d&&rough(X,S)===q&&rough(Y,S)===one.u);
      assert(q>=M&&q<(j+1n)*M);
      constructed++;largestBits=Math.max(largestBits,X.toString(2).length,Y.toString(2).length);
      if(d>=128)samples.push({S:S.map(String),d,a,h:one.h,lift:String(j),startBits:X.toString(2).length,endBits:Y.toString(2).length,startRoughExponent:lg(q)/lg(X),endRoughExponent:lg(one.u)/lg(Y)})
    }
  }
  return {windows,termsChecked,nonemptySubsumChecks:subsets,primeChecks,replayedSteps:replayed,seeds,peakVisits,actualGapChecks,actualSameCoreByGap:actualRepeats,constructed,largestBits,sharpThreshold:1/(1+Math.sqrt(Math.log2(3))),samples,stats,allAssertionsPassed:true};
}
console.log(JSON.stringify(main(),null,2));
