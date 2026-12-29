// Historical fix for a receipt-resolved digest, crossed with a different source.
// The source and byte pair uniquely identify each obligation in this bounded fixture.
import {readFileSync,writeFileSync,mkdtempSync,rmSync} from 'node:fs'
import {tmpdir} from 'node:os'
import {join} from 'node:path'
import {fileURLToPath} from 'node:url'
import {spawnSync} from 'node:child_process'
import assert from 'node:assert/strict'
const tmp=mkdtempSync(join(tmpdir(),'consumer-423-'))
const old='8b9202c66815cdfcc16d93a7a2bb2e759695c245',fixed='6254bd3c2b3b961d101564d237055b6237dbfb6f'
const early=file=>fileURLToPath(new URL('early/'+file,import.meta.url))
const key=(digest,source)=>digest+'/'+source
function witness(t){
  const needs=t.receipts.slice(1).map(r=>key(r[4],r[3]))
  assert.equal(new Set(needs).size,needs.length)
  const actions=new Map(needs.map(k=>[k,[]]))
  for(const [bytes,source,event,result] of t.consumer.slice(1)){
    const row=actions.get(key(bytes,source))
    if(!row || result!=='pass')return 'DENY'
    row.push(event)
  }
  return [...actions.values()].every(seq=>seq.join(',')==='verify,execute')?'ALLOW':'DENY'
}
const current='1b5f0e73913c199fb4571e000feaae8ba12ad44e'
try{
console.log('revision\tcase\tsource_order\ttrace_order\tobserved\tindependent')
for(const rev of [old,fixed,current]){
const modern=rev===current
const tests=readFileSync(modern?fileURLToPath(new URL('source/tests/merge-gate.sh',import.meta.url)):early('fixed-tests.sh'),'utf8')
const fields=Object.fromEntries([...tests.matchAll(/^([A-Z][0-9]?)=([0-9a-f]{40,64})$/gm)].map(m=>[m[1],m[2]]))
const tables={}
for(const [,name,,body] of tests.matchAll(/cat > "\$d\/([a-z]+)\.tsv" <<([A-Z]+)\n([\s\S]*?)\n\2\n/g))
  tables[name]=body.replace(/\$([A-Z][0-9]?)/g,(_,key)=>fields[key]).split('\n').map(v=>v.split('\t'))
assert.equal(Object.keys(tables).length,modern?10:6)
const s=fields.S,v=fields.O
  for(const [label,sources,observations,required,expected] of [
   ['single','s','s','ALLOW','PASS'],
   ['receipt-resolved','s','s','ALLOW',rev===old?'RUNTIME-ARTIFACT-SUBSTITUTION':'PASS'],
   ['receipt-resolved-missing','s','','DENY',rev===old?'PASS':'RUNTIME-EXACT-ARTIFACT-NOT-EXECUTED'],
   ['incomplete-1','vs','s','DENY','PASS'],
   ['incomplete-2','sv','s','DENY','RUNTIME-SOURCE-MISMATCH'],
   ['fully-attributed-1','vs','sv','ALLOW','RUNTIME-SOURCE-MISMATCH'],
   ['fully-attributed-2','sv','sv','ALLOW','RUNTIME-SOURCE-MISMATCH']]){
    const t=structuredClone(tables)
    t.receipts=[t.receipts[0],...[...sources].map(letter=>{
      const r=[...tables.receipts[1]]
      if(letter==='v'){r[0]='other';for(const n of (modern?[3,13,15,25]:[3,11]))r[n]=v}
      if(label.startsWith('receipt-resolved'))r[modern?16:12]='-'
      return r
    })]
    t.consumer=[t.consumer[0],...[...observations].flatMap(letter=>tables.consumer.slice(1).map(r=>[r[0],letter==='s'?s:v,...r.slice(2)]))]
    const args=['state','checks','dependencies','receipts','scope','consumer',...modern?['approval','blockers','schedules','completion']:[]].map(name=>{
      const p=join(tmp,name+'.tsv')
      writeFileSync(p,t[name].map(r=>r.join('\t')+'\n').join(''))
      return p
    })
    const run=spawnSync('sh',[modern?fileURLToPath(new URL('source/merge/verify.sh',import.meta.url)):early(rev+'.sh'),'verify',...args],{encoding:'utf8'})
    const got=run.status===0&&run.stdout.includes('PASS\tMERGE-AUTHORIZATION')?'PASS':run.stderr.split('\t')[0]
    const actual=witness(t)
    console.log([rev,label,sources,observations||'-',got,actual].join('\t'))
    assert.equal(got,expected,run.stderr||label)
    assert.equal(actual,required)
  }
}
}finally{rmSync(tmp,{recursive:true,force:true})}
