// Offline comparison of declared inputs to historical results. Does not run Grease.
import {readFileSync} from 'node:fs'
import {createHash} from 'node:crypto'
import assert from 'node:assert/strict'
const read=f=>readFileSync(new URL(f,import.meta.url),'utf8')
const cases=JSON.parse(read('cases.json'))
const rows=read('replay.tsv').trim().split('\n').slice(1).map(s=>s.split('\t')).filter(r=>r[0].startsWith('envelope-'))
assert.equal(cases.length,26)
assert.equal(new Set(cases.map(item=>item.name)).size,26)
assert.equal(rows.length,156)
function check({command,expected,mode,lines}){
  if(mode!=='check'||!lines||createHash('sha256').update(command).digest('hex')!==expected.program_sha256)return 'reject'
  for(const k of ['program_sha256','repository_id','destination','upstream']){
    const hits=lines.filter(line=>line.startsWith(k+'='))
    if(hits.length!==1||hits[0]!==k+'='+expected[k])return 'reject'
  }
  return 'accept'
}
console.log('revision\tcases\tinvalid_accepted\tvalid_refused')
for(const revision of new Set(rows.map(r=>r[2]))){
  let escaped=0,refused=0
  for(const item of cases){
    const wanted=check(item)
    assert.equal(wanted,item.decision)
    const matches=rows.filter(row=>row[2]===revision&&row[1]===item.name)
    assert.equal(matches.length,1)
    const [,,,,expected,actual,exit]=matches[0]
    assert.equal(expected,wanted)
    assert.equal(actual,exit==='0'?'accept':'reject')
    if(wanted!==actual){
      if(wanted==='reject')escaped++
      else refused++
    }
  }
  console.log([revision,cases.length,escaped,refused].join('\t'))
}
