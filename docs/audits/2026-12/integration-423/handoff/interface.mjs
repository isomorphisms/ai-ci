// Reuse the existing source verifier at the inspected default. Isolated local clones only.
import {spawnSync,execFileSync} from 'node:child_process'
import {resolve,join} from 'node:path'
import {mkdtempSync,rmSync} from 'node:fs'
import {tmpdir} from 'node:os'
import assert from 'node:assert/strict'
assert.equal(process.argv.length,4,'node interface.mjs AI_CI_CLONE OWNER_DIRECTORY (including ithon)')
const ai=resolve(process.argv[2]), root=resolve(process.argv[3]), tmp=mkdtempSync(join(tmpdir(),'aici-if-'))
const git=(repo,...args)=>execFileSync('git',['--no-replace-objects','-C',repo,...args],{encoding:'utf8'}).trim()
function snapshot(name,ref){
  const dest=join(tmp,ref)
  execFileSync('git',['clone','--no-hardlinks','--local','-q','-n',name==='ai-ci'?ai:join(root,name),dest])
  git(dest,'checkout','--quiet','--detach',ref)
  assert.equal(git(dest,'rev-parse','HEAD'),ref)
  return dest
}
try{
  const ithon=snapshot('ithon','d6e83969f82512e920fb17b44326cb54f31d015c')
  const source=snapshot('ai-ci','1b5f0e73913c199fb4571e000feaae8ba12ad44e')
  const test=join(source,'tests/branch-migration/transfer.pi')
  const fp=join(root,'flexible-pipes')
  const pairs=[
   ['pinned-in-ci','acdf68bb5ba85a48215d65baed11966400480c41','391955c54bc960aa203534b77f8b78f3c47d3ed3',true],
   ['pre-repair','4aff20c093bad5a6094ac48a9c8052f36e05a0c1','aa6556f668d49f2b61814107d0399c046b1df790',true],
   ['merged','2a5c5c2b81884ba77a3426317092f3ba83febce6','fbb36eaaf1b7ca3197b3d2fafd918c16a43feb5a',false]]
  console.log('owners\tmode\tcatfood\tkitchen\texit\tresult')
  for(const [label,c,k,broken] of pairs){
    const cat=snapshot('catfood',c),kit=snapshot('kitchen',k)
    for(const candidate of [false,true]){
      const args=[test,source,cat,kit,fp,...candidate?['--candidate']:[]]
      const run=spawnSync(join(ithon,'ithon'),args,{cwd:source,encoding:'utf8',env:{PATH:'/usr/bin:/bin',ITHON_PYTHON:'/usr/bin/python3',LANG:'C.UTF-8'}})
      const bad=candidate&&broken
      assert.equal(run.status,bad?1:0,run.stderr+run.stdout)
      const verdicts=run.stdout.split('\n').filter(l=>/^(PASS|FAIL) /.test(l))
      assert.equal(verdicts.length,2,run.stdout)
      for(const owner of ['catfood','kitchen']){
        const v=verdicts.find(l=>l.startsWith((bad?'FAIL ':'PASS ')+owner+' '))
        assert.ok(v,run.stdout)
        assert.match(v,bad?/run-pipeline-legacy\.py.*does not exist|exists on disk.*run-pipeline-legacy\.py|run-pipeline-legacy\.py.*exists on disk/:/transfer interface \(source only\)/)
      }
      console.log([label,candidate?'candidate':'as-pinned',c,k,run.status,verdicts.join(' | ').replaceAll(fp,'<flexible-pipes>')].join('\t'))
    }
  }
}finally{rmSync(tmp,{recursive:true,force:true})}
