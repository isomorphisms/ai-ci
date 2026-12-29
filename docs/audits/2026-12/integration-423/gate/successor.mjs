// Compare the historical #167 classifier with a bounded independent successor policy.
import {readFileSync,writeFileSync,mkdtempSync,rmSync} from 'node:fs'
import {tmpdir} from 'node:os'
import {join,resolve} from 'node:path'
import {execFileSync,spawnSync} from 'node:child_process'
import {createHash} from 'node:crypto'
import assert from 'node:assert/strict'
const dest=mkdtempSync(join(tmpdir(),'succ423-'))
const load=(rev,path,digest)=>{
  const bytes=process.argv[2]?execFileSync('git',['-C',resolve(process.argv[2]),'show',rev+':'+path]):readFileSync(new URL('source/'+path,import.meta.url))
  assert.equal(createHash('sha256').update(bytes).digest('hex'),digest)
  return bytes.toString()
}
function assess(t){
  if(t.authorization.authority_kind!=='task-context'||t.authorization.scope_state!=='same')return 'CONTEXT'
  if(t.extra)return 'UNKNOWN_FIELD'
  const key=new Map(t.rows.map(r=>[r[0],r]))
  let row=t.rows[0]
  if(row[1]==='no')return 'ALLOW'
  const visited=new Set()
  while(row){
    if(visited.has(row[0]))return 'CYCLE'
    visited.add(row[0])
    if(row[1]!=='yes'||row[4]!=='physical-device'||row[2]!==row[3]||row[3]!==t.rows[0][3])return 'SCOPE'
    if(row[5]==='accepted')return 'ALLOW'
    if(row[5]!=='superseded')return 'PENDING'
    row=key.get(row[6])
  }
  return 'NO_SUCCESSOR'
}
try{
console.log('revision\tcase\tcriterion\tstate\tindependent')
for(const rev of ['b3af13b3ab2bac9dd7c72bf9dd855ed5a17609b5','1b5f0e73913c199fb4571e000feaae8ba12ad44e']){
  const script=join(dest,'state.sh')
  writeFileSync(script,load(rev,'merge/state.sh','53a555438192860c0e86293192ee9d847a1d7143e94b0e27f2f6ae66f5f05837'))
  const good=load(rev,'tests/merge-state.sh','3449d29d601be92f89a7b3003d3baf400adb36bbf42296b99038c7bb987f146d')
  const vars=Object.fromEntries([...good.matchAll(/^([A-Z])=([0-9a-f]+)$/gm)].map(m=>[m[1],m[2]]))
  const tables={}
  for(const [,block,name] of good.split('write_good() {')[1].split('\n}')[0].matchAll(/printf '%b\\n' ([\s\S]*?)> "\$destination\/([a-z]+)\.tsv"/g)){
    tables[name]=[...block.matchAll(/['"]([^'"]+)['"]/g)].map(m=>m[1].replaceAll('\\t','\t').replace(/\$([A-Z])/g,(_,k)=>vars[k]).split('\t'))
  }
  assert.equal(Object.keys(tables).length,6)
  for(const [name,expect,verdict] of [
    ['optional','ALLOW','READY'],['accepted','ALLOW','READY'],['successor','ALLOW','READY'],
    ['pending','PENDING','PHYSICAL_EXECUTION_REQUIRED'],['missing','NO_SUCCESSOR','FOLLOWER_STALE'],
    ['dangling','NO_SUCCESSOR','READY'],['self','CYCLE','READY'],['cycle','CYCLE','READY'],
    ['other-kind','SCOPE','READY'],['contradictory','CONTEXT','READY'],['extra','UNKNOWN_FIELD','READY']]){
    const t=structuredClone(tables)
    const r=t.followers[1],auth=Object.fromEntries(t.authorization)
    if(name==='contradictory'){auth.authority_kind='acknowledgement';auth.scope_state='changed'}
    else if(name==='extra')t.pr.push(['required_new_gate','FAIL'])
    else if(name!=='optional'){
      r[1]='yes'
      if(name==='accepted')r[5]='accepted'
      else if(name!=='pending'){
        r[5]='superseded'
        r[6]=name==='missing'?'-':name==='self'?'phone':'new'
        if(['other-kind','cycle','successor'].includes(name))
          t.followers.push(['new','yes',r[2],r[3],name==='other-kind'?'host':'physical-device',
            name==='cycle'?'superseded':'accepted',name==='cycle'?'phone':'-','followers/jobs/new.tsv','run-follower'])
      }
    }
    t.authorization=Object.entries(auth)
    for(const [k,v] of Object.entries(t))writeFileSync(join(dest,k+'.tsv'),v.map(r=>r.join('\t')+'\n').join(''))
    const run=spawnSync('sh',[script,dest],{encoding:'utf8'})
    const actual=run.stdout.split('\n')[1]?.split('\t')[1]
    const result=assess({rows:t.followers.slice(1),authorization:auth,extra:t.pr.some(r=>r[0]==='required_new_gate')})
    console.log([rev,name,expect,actual,result].join('\t'))
    assert.equal(actual,verdict,run.stderr+run.stdout)
    assert.equal(run.status,verdict==='READY'?0:1)
    assert.equal(result,expect)
  }
}
}finally{rmSync(dest,{recursive:true,force:true})}
