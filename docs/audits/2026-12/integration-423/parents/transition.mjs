// Run two historical verifiers on the same four input pairs.
import {readFileSync,mkdtempSync,rmSync,mkdirSync,writeFileSync} from 'node:fs'
import {execFileSync,spawnSync} from 'node:child_process'
import {resolve,join} from 'node:path'
import {tmpdir} from 'node:os'
import {createHash} from 'node:crypto'
import assert from 'node:assert/strict'
assert.equal(process.argv.length,4,'node transition.mjs AI_CI ITHON')
const [repo,ithon]=process.argv.slice(2).map(s=>resolve(s))
const git=(dir,...args)=>execFileSync('git',['--no-replace-objects','-C',dir,...args])
const old='932f5303bf217b668e8debc7ca2371418b8cd37d', current='1b5f0e73913c199fb4571e000feaae8ba12ad44e'
assert.equal(git(ithon,'rev-parse','HEAD').toString().trim(),'d6e83969f82512e920fb17b44326cb54f31d015c')
assert.equal(git(ithon,'status','--porcelain','-uno').length,0)
const tmp=mkdtempSync(join(tmpdir(),'transition-423-'))
const read=p=>JSON.parse(readFileSync(join(tmp,p)))
const path='docs/audits/2026-12/ai-ci-rebuild-evidence/plans/transition/'
const validator='validators/regression_transition.pi'
const run=(...args)=>spawnSync(join(ithon,'ithon'),args,{cwd:tmp,encoding:'utf8',env:{...process.env,ITHON_PYTHON:'/usr/bin/python3',PYTHONDONTWRITEBYTECODE:'1'},timeout:180000})
function preservation(before,after){
  const select=(r,key)=>r.testResults.flatMap(s=>s.assertionResults).filter(a=>a.fullName===key).map(a=>a.status)
  for(const [key,initial] of [['in-place upgrade works','failed'],['clean install works','passed']]){
    assert.deepEqual(select(before,key),[initial])
    const seen=select(after,key)
    if(!seen.length)return 'UNPROVED'
    if(seen.length!==1||seen[0]!=='passed')return 'CONTRADICTION'
  }
  return 'PRESERVED'
}
try {
  mkdirSync(join(tmp,'validators'))
  for(const p of ['before.json','after-preserved.json','after-omitted.json','after-regressed.json','matrix.tsv','matrix-two.tsv'])
    writeFileSync(join(tmp,p),git(repo,'show',current+':'+path+p))
  console.log('revision\tcase\tmatrix\tobserved\tindependent')
  for(const sha of [old,current]){
    const data=git(repo,'show',sha+':'+validator)
    assert.equal(createHash('sha256').update(data).digest('hex'),'e66767f5fb760ea58c9efbed9e00fe05e507a6f1bfc8f83b52e65293a929d0d9')
    writeFileSync(join(tmp,validator),data)
    for(const [key,matrix,expected] of [['preserved','matrix.tsv','PRESERVED'],['omitted','matrix.tsv','UNPROVED'],['regressed','matrix.tsv','CONTRADICTION'],['preserved','matrix-two.tsv','PRESERVED']]){
      const after='after-'+key+'.json', decision=join(tmp,[sha,key,matrix].join('-')+'.out')
      const result=run(join(tmp,validator),join(tmp,matrix),join(tmp,'before.json'),join(tmp,after),'all',decision)
      const prior=matrix==='matrix.tsv'?'PASS':'REGRESSION_BASELINE_NOT_FAILED'
      if(prior==='PASS'){
        assert.equal(result.status,0,result.stderr)
        assert.match(readFileSync(decision,'utf8'),/status=PASS\nscope=behavioral-report-comparison\ntrusted_admission=NOT_VERIFIED/)
      } else {
        assert.equal(result.status,1,result.stderr)
        assert.match(result.stderr+result.stdout,/REGRESSION_BASELINE_NOT_FAILED: clean/)
      }
      assert.equal(preservation(read('before.json'),read(after)),expected)
      console.log([sha,key,matrix,prior,expected].join('\t'))
    }
  }
  const qualify=join(tmp,'qualify.pi')
  writeFileSync(qualify,git(repo,'show',current+':regression-transition/tests/qualify.pi'))
  const control=run(qualify,tmp,ithon,join(tmp,'upstream'))
  assert.equal(control.status,0,control.stderr)
  assert.match(control.stdout,/PASS 16 independent regression-comparison controls/)
  console.log([current,'upstream','16','PASS','-'].join('\t'))
} finally {rmSync(tmp,{recursive:true,force:true})}
