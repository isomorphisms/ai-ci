// Compare each replay with its immutable control output. Never overwrite receipts.
import {execFileSync} from 'node:child_process'
import {readFileSync,existsSync,mkdtempSync,copyFileSync,chmodSync,rmSync} from 'node:fs'
import {createHash} from 'node:crypto'
import {tmpdir} from 'node:os'
import {fileURLToPath} from 'node:url'
import {resolve,join,dirname} from 'node:path'
import assert from 'node:assert/strict'
const root=dirname(fileURLToPath(import.meta.url))
const inputs=process.argv.slice(2).map(p=>resolve(p))
assert.ok(inputs.length===0||inputs.length===6,'node check.mjs [AI_CI OWNER_DIRECTORY ROUGH_FRAMEBUFFER DIRICHLET IB GREASE]')
const [ai,owners,rough,dir,ib,grease]=inputs
const path=p=>join(root,p)
const manifest=path('SHA256SUMS')
if(existsSync(manifest)){
  const rows=readFileSync(manifest,'utf8').trim().split('\n')
  for(const row of rows){
    const [digest,name]=row.split('  ')
    assert.ok(name&&!name.includes('..')&&!name.startsWith('/'))
    assert.equal(createHash('sha256').update(readFileSync(path(name))).digest('hex'),digest,name)
  }
  console.log('Matched '+rows.length+' file digests')
}
let total=0
function run(cmd,args,out,prefix=0,cwd=root){
  const got=execFileSync(cmd,args,{cwd,encoding:'utf8',timeout:1200000,maxBuffer:8*1024*1024})
  const saved=readFileSync(path(out),'utf8')
  const want=prefix?saved.split('\n').slice(0,prefix+1).join('\n')+'\n':saved
  assert.equal(got,want,out)
  console.log('MATCH '+out+(prefix?' (first '+prefix+' cases)':''))
  total++
}
const test=(file,out,args=[],prefix=0)=>run(process.execPath,[path(file+'.mjs'),...args],out+'.tsv',prefix)
run('sh',['tests/merge-gate.sh'],'gate/upstream.tsv',0,path('gate/source'))
const tmp=mkdtempSync(join(tmpdir(),'state-423-'))
try{
  const file=join(tmp,'state.sh')
  copyFileSync(path('gate/source/merge/state.sh'),file)
  chmodSync(file,0o700)
  run('sh',['tests/merge-state.sh',file],'gate/state-upstream.tsv',0,path('gate/source'))
}finally{rmSync(tmp,{recursive:true,force:true})}
test('gate/binding','gate/binding')
test('handoff/check-records','handoff/counts')
test('gate/replay','gate/results',ai?[ai]:[])
test('gate/successor','gate/successor',ai?[ai]:[])
test('parents/composition','parents/composition')
test('extra/replay','extra/results')
test('ib/replay_ib','ib/replay',ib?['--history',ib]:['--bundled'])
test('ib/identity','ib/identity')
test('migration/supersession','migration/supersession')
test('migration/replay','migration/results')
if(ai){
  test('ib/polling','ib/polling',[ib,grease])
  test('parents/transition','parents/transition',[ai,join(owners,'ithon')])
  test('handoff/interface','handoff/interface',[ai,owners])
  test('handoff/replay','handoff/replay',[ai,owners,grease])
  test('parents/replay','parents/results',[ai,join(owners,'kitchen'),rough,dir,grease])
}
console.log('Matched '+total+' recorded outputs in '+(ai?'extended':'offline')+' mode. Expected failures are included.')
