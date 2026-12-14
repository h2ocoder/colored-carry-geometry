// Exercise the standalone script with a minimal DOM. Run from the repository root.
const html=require('fs').readFileSync('experiments/visit_explorer.html','utf8');
const script=html.split('<script>')[1].split('</script>')[0];
const assert=require('node:assert/strict');
function stub(value=''){return {value,cs:[],append(n){this.cs.push(n)},replaceChildren(){this.cs=[]},setAttribute(){},checkValidity(){return true}};}
const ids={poolH:stub('0'),poolX:stub('1000'),precision:stub('3'),seed:stub('27'),limit:stub('1'),target:stub('25')};
const document={getElementById(id){return ids[id]??=stub()},createElement(){return stub()}};
eval(script+`
assert.equal(el("grid").cs.length,96);assert.equal(el("bars").cs.length,9);
assert.equal(el("status").textContent,"25 · Excluded forever");
assert.equal(el("remaining").textContent,"433");
assert(el("familyVerdict").textContent.startsWith("Excluded forever"));
assert.equal(el('poolHits').textContent, '1,625');
for(const [X,total] of [[1,2],[27,93],[1000,1625],[10000,15828],[100000,153762],[500000,650491],[1000000,1000000]]){
  assert.equal(pooled(27n,25,X,0).count,total);
}
for(const seed of [1n, 27n, 423n, 869889n, 1000000n]){
  const p=pooled(seed,25,1000000,13);
  assert.equal(p.starts,1);
  const direct=orbit(seed,1000);
  assert.equal(p.count,direct.inside);
  assert.equal(p.witness,direct.seen.has(25n)?Number(seed):0);
}
for(let h=0;h<=6;h++){
  for(const seed of [1n, 27n, 423n, 869889n]){
    const all=new Set();
    let starts=0,first=0;
    for(let n=1n;n<=300n;n++){
      if((n-seed)%(3n**BigInt(h))!==0n)continue;
      starts++;
      for(const x of orbit(n,1000).seen.keys()){
        if(x<=1000000n)all.add(x);
        if(x===25n&&!first)first=Number(n);
      }
    }
    const p=pooled(seed,25,300,h);
    assert.deepEqual([p.count,p.starts,p.witness],[all.size,starts,first]);
  }
}
el('poolH').value='13';el('poolH').oninput();
assert.equal(el('poolVerdict').textContent,'No eligible start ever reaches 25.');
el('poolH').value='0';el('poolH').oninput();
el("witness").onclick();
assert.equal(el("inside").textContent,"128");
assert.equal(el("remaining").textContent,"433");
assert.equal(orbit(854034n,157).last,41);
assert.equal(orbit(1000001n,0).floor,0);
assert.equal(orbit(1n,0).floor,H);
el("left").onclick();assert.equal(el("status").textContent,"16 · Excluded forever");
el("right").onclick();assert.equal(el("status").textContent,"16 · Visited at step 19");
el("early").onclick();assert.equal(el("status").textContent,"16 · Unresolved");
el("grid").cs[53].onclick();assert.equal(el("status").textContent,"54 · Excluded forever");
assert.deepEqual(counts(0n),[1,8,16,0,11,4,0,2,22]);
for(let n=1n;n<=300n;n++){
 const full=orbit(n,1000);
 assert(full.closed);
 for(const k of [0,1,5,full.seen.size]){
  const o=orbit(n,k);
  for(let y=1n;y<=100n;y++){
    const state=check(o,y)[0];
    if(state==='yes')assert(full.seen.has(y));
    if(state==='no')assert(!full.seen.has(y));
    if(state==='maybe')assert(!o.closed&&!o.seen.has(y));
  }
 }
}
el('example').onclick();assert.equal(el('inside').textContent,'49');assert(el('familyVerdict').textContent.startsWith('Excluded forever'));assert.equal(rowsFor(565n,new Map())[5].bound,48);assert.equal(ranks[100],1414);
el('excursion').onclick();assert.equal(el('status').textContent,'32735 · Visited at step 103');assert.equal(el('inside').textContent,'101');
console.log(require('node:crypto').createHash('sha256').update(Buffer.from(depths.buffer).subarray(4)).digest('hex'));
console.log('HTML logic, pooled counts, presets, tile selection and 120000 classifications passed');
`);
