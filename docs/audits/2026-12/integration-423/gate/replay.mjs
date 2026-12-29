// Focused experiment only. No live authority. See README for the fixed policy.
import {readFileSync, writeFileSync, mkdtempSync, mkdirSync, rmSync} from 'node:fs'
import {execFileSync,spawnSync} from 'node:child_process'
import {join,resolve} from 'node:path'
import {tmpdir} from 'node:os'
import assert from 'node:assert/strict'
import {createHash} from 'node:crypto'
const repository=process.argv[2] && resolve(process.argv[2])
const revisions=['43b0ae8a012e1ca7acc7b2f0b14e797d60fa056a','1b5f0e73913c199fb4571e000feaae8ba12ad44e']
const probes=readFileSync(new URL('probes.tsv',import.meta.url),'utf8').trim().split('\n').slice(1).map(s=>s.split('\t'))
assert.equal(probes.length,24)
assert.equal(new Set(probes.map(p=>p[0])).size,24)
const tmp=mkdtempSync(join(tmpdir(),'scope423-'))
const hash=buf=>createHash('sha256').update(buf).digest('hex')
const manifest=readFileSync(new URL('sources.tsv',import.meta.url),'utf8').trim().split('\n').slice(1).map(r=>r.split('\t'))
const copy=(row,changes)=>Object.assign([...row],changes)
const variant='4'.repeat(40), artifact='b'.repeat(64)
function mutate(t,k){
  const {state, checks, dependencies:d, receipts:r, consumer:c, scope}=t
  switch(k){
    case 'single': break
    case 'two_roles': d.push(copy(d[1],{0:'compat-compiler',3:variant,4:variant,5:variant}));break
    case 'two_artifacts':
      r.push(copy(r[1],{0:'second-runtime',4:artifact,16:artifact}))
      c.splice(2,0,copy(c[1],{0:artifact}))
      c.push(copy(c[3],{0:artifact})); break
    case 'repeat_dep': d.push([...d[1]]);break
    case 'split_dep': d.push(copy(d[1],{3:variant,4:variant,5:variant}));break
    case 'receipt_source_conflict_first': case 'receipt_source_conflict_last':
      r.splice(k.endsWith('first')?1:2,0,copy(r[1],{0:'other',3:variant,13:variant,15:variant,25:variant}));break
    case 'receipt_id_repeat': r.push([...r[1]]);break
    case 'execute_before_verify': [c[1],c[2]]=[c[2],c[1]];break
    case 'refused_then_pass': c.splice(2,0,copy(c[1],{3:'fail'}));break
    case 'pass_then_failed_execute': c.push(copy(c[2],{3:'fail'}));break
    case 'second_execute': c.push([...c[2]]);break
    case 'verify_only': c.pop();break
    case 'unverified': r[1][1]='NOT_VERIFIED';break
    case 'explicit_anchor_loss': scope[2][2]='missing';break
    case 'missing_required_anchor': scope.splice(2,1);break
    case 'wrong_source': c[1][1]=variant;break
    case 'pin_mismatch': d[1][4]=variant;break
    case 'wrong_target': r[1][23]='physical-phone';break
    case 'stale_head': r[1][2]=variant;break
    case 'fail_receipt': r[1][1]='FAIL';break
    case 'duplicate_state': state.push(['head_sha',variant]);break
    case 'duplicate_check': checks.push([...checks[1]]);break
    case 'substitution': c.push(copy(c[2],{2:'substitute',3:'attempted'}));break
    default: throw Error(k)
  }
}
// This bounded oracle reads the rows, never the case name, candidate status or expected outcome.
function inspect({state, checks, dependencies,receipts,consumer,scope}){
  const unique=(rows,idx)=>new Set(rows.map(r=>r[idx])).size===rows.length
  if(!unique(state,0)) return 'STATE'
  if(!unique(checks.slice(1).map(row=>[row.slice(0,3).join('\t')]),0)) return 'CHECK'
  if(!unique(dependencies.slice(1),0)) return 'DEP_DUP'
  if(dependencies.slice(1).some(d=>d[3]!==d[4]||d[4]!==d[5])) return 'DEP_PIN'
  if(!scope.some(([kind,subject,state])=>kind==='anchor'&&subject==='src/example.c'&&state==='present')) return 'ANCHOR'
  const rows=receipts.slice(1)
  if(!unique(rows,0)) return 'RECEIPT_DUP'
  if(!rows.some(row=>row[0]==='runtime'))return 'MISSING'
  const observed=new Map()
  for(const r of rows){
    if(r[1]!=='PASS') return r[1]==='NOT_VERIFIED'?'NOT_VERIFIED':'RECEIPT_FAIL'
    if(r[2]!==Object.fromEntries(state).head_sha)return 'HEAD'
    if(r[11]!==r[23])return 'TARGET'
    if(observed.has(r[4])&&observed.get(r[4]).source!==r[3])return 'SOURCE_COLLISION'
    observed.set(r[4],{source:r[3],actions:[]})
  }
  for(const [bytes,source,action,outcome] of consumer.slice(1)){
    if(!observed.has(bytes)||['substitute','rebuild'].includes(action))return 'SUBSTITUTION'
    const trace=observed.get(bytes)
    if(source!==trace.source)return 'SOURCE'
    if(outcome!=='pass')return 'UNRESOLVED'
    trace.actions.push(action)
  }
  for(const {actions} of observed.values()){
    if(actions.length!==2)return 'COUNT'
    if(actions.join(',')!=='verify,execute')return 'ORDER'
  }
  return 'ALLOW'
}
function extract(good){
  const fields=Object.fromEntries([...good.matchAll(/^([A-Z][0-9]?)=([0-9a-f]{40,64})$/gm)].map(m=>[m[1],m[2]]))
  const tables={}
  for(const [,name,,body] of good.matchAll(/cat > "\$d\/([a-z]+)\.tsv" <<([A-Z]+)\n([\s\S]*?)\n\2\n/g)){
    const data=body.replace(/\$([A-Z][0-9]?)/g,(_,v)=>{assert.ok(fields[v]);return fields[v]})
    tables[name]=data.split('\n').map(s=>s.split('\t'))
  }
  assert.equal(Object.keys(tables).length,10)
  return tables
}
try{
  mkdirSync(join(tmp,'merge'))
  console.log('revision\tcase\trequired\trecorded_gate\tprobe\tresult')
  for(const rev of revisions){
    const files=manifest.filter(r=>r[0]===rev)
    assert.equal(files.length,4)
    let fixture
    for(const [,path,digest] of files){
      const bytes=repository ? execFileSync('git',['-C',repository,'show',rev+':'+path]) : readFileSync(new URL('source/'+path,import.meta.url))
      assert.equal(hash(bytes),digest,path)
      if(path==='tests/merge-gate.sh')fixture=extract(bytes.toString())
      else writeFileSync(join(tmp,path),bytes)
    }
    for(const [id,expected,baseline] of probes){
      const t=structuredClone(fixture)
      mutate(t,id)
      for(const [name,rows] of Object.entries(t))writeFileSync(join(tmp,name+'.tsv'),rows.map(r=>r.join('\t')+'\n').join(''))
      const run=spawnSync('sh',[join(tmp,'merge/pr-verdict.sh'),tmp],{encoding:'utf8'})
      assert.ok([0,1].includes(run.status),run.error?.message||run.stderr)
      const code=run.status===0 && run.stdout.includes('PASS\tMERGE-AUTHORIZATION')?'PASS':run.stderr.split('\t')[0]
      const proposed=inspect(t)
      console.log([rev,id,expected,code,proposed,code==='PASS'?(expected==='ALLOW'?'admitted':'escape'):(expected==='ALLOW'?'false_rejection':'caught')].join('\t'))
      assert.equal(proposed,expected,id)
      assert.equal(code,baseline,run.stderr||id)
    }
  }
}finally{rmSync(tmp,{recursive:true,force:true})}
