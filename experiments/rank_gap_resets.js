// Exact rank-gap reset certificates; run with node.
function main(){
  const stats={localRows:0,nineRows:0,nineSurvivors:0,shortInversionCandidates:0,largeLiftChecks:0,resetResidueChecks:0,phaseSets:0,phasePairs:0,adjacentChecks:0,resetGrowths:0,rankSwaps:0,openContractions:0,longSparseRows:0};
  function f(x,l){let s=0;for(let i=0;i<l;i++){if(x%2n===1n){s++;x=(3n*x+1n)/2n}else x/=2n}return [s,x]}
  function ok(a,msg){if(!a)throw Error(msg)}
  function eq(a,b){return JSON.stringify(a)===JSON.stringify(b)}
  const rows=[];
  for(let l=1;l<=8;l++){const B=2n**BigInt(l);for(let x=1n;x<3n*B;x+=3n){const [s,y]=f(x,l),[t,z]=f(x+1n,l);stats.localRows++;if(s===t&&y!==z&&(l<=6||s<=1||l-s<=2))rows.push([l,s,Number(x),Number(y<z?y:z),Number(z-y)])}}
  const expected=[[2,1,1,1,1],[4,2,1,1,1],[5,2,67,19,1],[6,3,1,1,1],[6,2,112,16,-1],[6,4,187,238,4],[7,5,379,722,6],[8,6,763,2177,9]];
  ok(eq(rows,expected),"adjacency table");
  const nine=[];
  for(let a=0n;a<512n;a++){const [s,y]=f(a,9),[t,z]=f(a+1n,9);stats.nineRows++;if(s>=7&&t>=7)nine.push([Number(a),9-s,9-t,Number(y),Number(z)])}
  ok(eq(nine,[[54,2,2,242,242],[206,2,2,890,890],[254,2,1,1093,3280],[318,2,2,1367,1367],[338,2,2,1457,1457],[382,2,2,1640,1640],[478,2,2,2051,2051],[508,2,2,2186,2186],[509,2,1,2186,6560],[510,1,0,6560,19682]]),"nine-step table");stats.nineSurvivors=nine.length;
  for(const [a,e,d,y,z] of nine){for(const k of [0n,1n,17n,2n**127n+1n]){const [s,Y]=f(BigInt(a)+512n*k,9),[t,Z]=f(BigInt(a+1)+512n*k,9);ok(s===9-e&&t===9-d&&Y===BigInt(y)+3n**BigInt(s)*k&&Z===BigInt(z)+3n**BigInt(t)*k,"nine lift");if(e===d)ok(Y===Z,"merge");else ok(Z+1n===3n*(Y+1n)-(a===254?1n:0n),"shifted relation");stats.largeLiftChecks++}}
  const inversions=[];
  for(let l=1;l<=6;l++){const B=2n**BigInt(l);for(let s=0;s<=l;s++){const A=3n**BigInt(s),H=(2n**BigInt(l-s)-1n)*(A-2n**BigInt(s));for(let a=0n;a<B;a++){const [t,y]=f(a,l);if(t!==s)continue;for(let d=1n;B+A*d<=H;d++){const [v,z]=f(a+d,l);stats.shortInversionCandidates++;if(v===s&&y>z)inversions.push([l,s,Number(a),Number(d),Number(y),Number(z)])}}}}
  ok(eq(inversions,[[6,2,48,1,8,7]]),"short inversions");
  for(const [l,s,a,y,delta] of rows){const B=2n**BigInt(l),A=3n**BigInt(s);for(const k of [0n,1n,7n,2n**128n+123n]){const x=BigInt(a)+3n*B*k;const [ss,u]=f(x,l),[tt,v]=f(x+1n,l);ok(ss===s&&tt===s&&v-u===BigInt(delta)&& (u<v?u:v)===BigInt(y)+3n*A*k,"adjacent lift");if(Math.abs(delta)===1){const m=u<v?u:v;ok(B*(m-1n)<=A*(x-1n),"shifted contraction");ok(4n**BigInt(l)*(m-1n)**2n<=3n**BigInt(l)*(x-1n)**2n,"squared contraction");stats.openContractions++}stats.largeLiftChecks++}}
  for(const l of [6,7,8]){const s=l-2,B=2n**BigInt(l),A=3n**BigInt(s),out=new Set();for(let a=0n;a<B;a++){const [t,y]=f(a,l);if(t===s)out.add(y%A)}for(const y of out){ok(!out.has((y+1n)%A),"reset output adjacency");stats.resetResidueChecks++}}
  // Independent longer sparse-word check using the two even positions and modular inversion.
  function inv(a,m){let x=1n;for(let k=1n;k<m;k*=2n){x=(x*(2n-a*x))%m;if(x<0n)x+=m}return x}
  for(let l=9;l<=90;l++){const B=2n**BigInt(l);for(let e=0;e<=2;e++){const s=l-e,A=3n**BigInt(s),ai=inv(A,B);ok((A*ai)%B===1n,"inverse");const map=new Map();for(let i=-1;i<l;i++){if(e===0&&i!==-1)continue;if(e>0&&i<0)continue;for(let j=-1;j<l;j++){if(e<2&&j!==-1)continue;if(e===2&&j<=i)continue;let c=0n,t=s;for(let k=0;k<l;k++){if(k===i||k===j)continue;t--;c+=2n**BigInt(k)*3n**BigInt(t)}let x=(-ai*c)%B;if(x<0n)x+=B;const [ss,y]=f(x,l);ok(ss===s&&B*y===A*x+c,"sparse affine");map.set(x,y);stats.longSparseRows++}}
  for(const [x,y] of map){const z=(x+1n)%B;if(map.has(z))ok(y===map.get(z)+(x+1n===B?A:0n),"long adjacent nonmerge")}
  }}
  // Local phase sets with distinct images (no assumption they extend to a cycle).
  let seed=91215;function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
  for(let k=0;k<5000;k++){const l=1+rand(8),s=rand(l+1);if(!(l<=6||s<=1||l-s<=2))continue;const lo=1+rand(200000),seen=new Set(),xs=[],ys=[];for(let x=lo;x<lo+400;x++){if(x%3===0)continue;const [t,y]=f(BigInt(x),l);if(t!==s||seen.has(y))continue;seen.add(y);xs.push(BigInt(x));ys.push(y)}
  const out=ys.slice().sort((a,b)=>a<b?-1:1);stats.phaseSets++;
  for(let i=0;i<xs.length;i++){for(let j=i+1;j<xs.length;j++){const pred=l===6&&s===2&&xs[i]%192n===112n&&xs[j]===xs[i]+1n;ok((ys[i]>ys[j])===pred,"rank inversion");stats.phasePairs++;if(pred)stats.rankSwaps++}
  if(i+1===xs.length||xs[i+1]-xs[i]!==1n)continue;
  stats.adjacentChecks++;const a=ys[i]<ys[i+1]?ys[i]:ys[i+1],b=ys[i]<ys[i+1]?ys[i+1]:ys[i];
  ok(a===out[i]&&b===out[i+1],"same rank boundary");
  if(b-a>1n){ok(l>=6&&l<=8&&s===l-2,"growth clock");stats.resetGrowths++}else ok(2n**BigInt(l)*(a-1n)<=3n**BigInt(s)*(xs[i]-1n),"phase contraction")}
  if(l>=6&&s===l-2)for(let i=1;i<out.length;i++)ok(out[i]-out[i-1]>1n,"full reset")
  }
  return {stats,rows,nine,inversions,allAssertionsPassed:true};
}
console.log(JSON.stringify(main(),null,2));
