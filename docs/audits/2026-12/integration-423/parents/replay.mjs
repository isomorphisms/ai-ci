// No branch or index updates. Any merge-tree object writes go to a temporary object database.
import {execFileSync,spawnSync} from 'node:child_process'
import {join,resolve} from 'node:path'
import {mkdtempSync,writeFileSync,mkdirSync,readFileSync,rmSync} from 'node:fs'
import {tmpdir} from 'node:os'
import {createHash} from 'node:crypto'
import assert from 'node:assert/strict'
import {pathToFileURL} from 'node:url'
assert.equal(process.argv.length,7,'node replay.mjs AI_CI KITCHEN ROUGH_FRAMEBUFFER DIRICHLET GREASE')
const [ai,kitchen,rough,dir,grease]=process.argv.slice(2).map(v=>resolve(v))
const sha=data=>createHash('sha256').update(data).digest('hex')
assert.equal(sha(readFileSync(grease)),'f1fd464659172d302f9efc8ce9b86b1a25cc6d1597998f477aec16424fef0f27')
const tmp=mkdtempSync(join(tmpdir(),'parents-423-'))
const git=(repo,...args)=>execFileSync('git',['--no-replace-objects','-C',repo,...args],{encoding:'utf8'})
const get=(repo,ref,file)=>git(repo,'show',ref+':'+file)
const tree=(repo,ref)=>git(repo,'rev-parse',ref+'^{tree}').trim()
const entries=(repo,ref)=>new Set(git(repo,'ls-tree','--name-only','-r',ref).trim().split('\n'))
const line=(...r)=>console.log(r.join('\t'))
const K='52b3c01bc3b10f1c434a76bac6f5081794d36839', F='7a7294ca028a93673196098cbee63e1d0a37f8f8'
const KM='8ced7c5373fa1a38e0a977f3ac9d0ca3c940d3ef', FM='8031a89a8f1a26cab9b642b7feab6897804d38fd'
const sample=[
  ['ai-ci',ai,'43b0ae8a012e1ca7acc7b2f0b14e797d60fa056a',[]],
  ['ai-ci',ai,'f7ad7243d55e0743f2862fd6790b3ebef02bb345',[]],
  ['kitchen',kitchen,'892a1c399886ca250846d28dfce991d505606fed',[]],
  ['kitchen',kitchen,K,['.github/workflows/native-transfer-handoff.yml']],
  ['kitchen',kitchen,KM,[]],
  ['rough.framebuffer',rough,'88268beac562cc2ce697e6ad179f7d82d047d8ad',[]],
  ['rough.framebuffer',rough,F,['Makefile','README.md']],
  ['rough.framebuffer',rough,FM,[]]]
function topology(){
  for(const [name,repo,revision,expected] of sample){
    const parents=git(repo,'show','-s','--format=%P',revision).trim().split(' ')
    assert.equal(parents.length,2)
    const ancestor=git(repo,'merge-base','--all',...parents).trim()
    assert.match(ancestor,/^[0-9a-f]{40}$/)
    const paths=join(tmp,revision)
    mkdirSync(paths)
    const env={...process.env,GIT_NO_REPLACE_OBJECTS:'1',GIT_OBJECT_DIRECTORY:paths,
      GIT_ALTERNATE_OBJECT_DIRECTORIES:git(repo,'rev-parse','--path-format=absolute','--git-path','objects').trim()}
    const result=spawnSync('git',['-C',repo,'merge-tree','--write-tree','--name-only',...parents],{encoding:'utf8',env})
    assert.equal(result.status,expected.length?1:0,result.stderr)
    const [auto,...conflicts]=result.stdout.trim().split('\n\n')[0].split('\n')
    assert.deepEqual(conflicts,expected)
    if(!expected.length)assert.equal(auto,tree(repo,revision))
    line('graph',name,revision,ancestor,...parents,tree(repo,revision),expected.length?'conflict-resolved':'matches-clean-merge',expected.join(',')||'-')
  }
  assert.equal(tree(kitchen,K),tree(kitchen,KM))
  assert.equal(tree(rough,F),tree(rough,FM))
}
function kitchenMatrix(){
  const A='tasks/holomorphic-gpu-repair/6.grease', B='tasks/emc-arm-long/4.grease'
  const wf='.github/workflows/native-transfer-handoff.yml'
  const accepted=get(kitchen,K+'^2',wf)
  const left=get(kitchen,K+'^1',A),right=get(kitchen,K+'^2',B)
  function check(text,key){
    if(!text)return 'absent'
    const p=join(tmp,key+'.grease')
    writeFileSync(p,text)
    execFileSync(grease,['-n',p])
    const args=key==='A'?['preflight','relative']:['relative','head','/abs','/abs','/abs',grease,'/abs']
    const output=spawnSync(grease,[p,...args],{encoding:'utf8'})
    const reason=key==='A'?'absolute run context required':'absolute paths required'
    if(output.status===2&&output.stderr.trim()===reason)return 'refusal-observed'
    assert.equal(output.status,0,output.stderr)
    return 'accepted-relative'
  }
  for(const [label,ref,expected] of [
    ['ancestor',K+'^2^1','000'],['left',K+'^1','100'],['right',K+'^2','011'],
    ['resolution',K,'111'],['landed',KM,'111'],['lose-A',KM,'011'],['lose-B',KM,'101'],['stale-workflow',KM,'110']]){
    const paths=entries(kitchen,ref)
    let a=paths.has(A)?get(kitchen,ref,A):null,b=paths.has(B)?get(kitchen,ref,B):null
    let workflow=get(kitchen,ref,wf)
    if(label==='lose-A')a=left.replace("echo 'absolute run context required' >&2; exit 2","exit 0")
    if(label==='lose-B')b=right.replace("echo 'absolute paths required' >&2; exit 2","exit 0")
    if(label==='stale-workflow')workflow=get(kitchen,K+'^1',wf)
    const out=[check(a,'A'),check(b,'B'),workflow===accepted?'selected-pair':'different']
    const bits=out.map(v=>['refusal-observed','selected-pair'].includes(v)?1:0).join('')
    line('kitchen',label,git(kitchen,'rev-parse',ref).trim(),...out,expected,bits,sha([a,b,workflow].join('\0')))
    assert.equal(bits,expected)
  }
}
function successor(){
  const old='3314d12f899e290be9ce46d8369aff21fc4bf17f'
  assert.equal(git(rough,'merge-base',old,FM).trim(),old)
  const names=['src/curve_patch_5x5.c','tests/test_curve_patch_5x5.c']
  const mapped=names.map(n=>get(rough,old,'sublixel/'+n).replaceAll('sublixel','subpixel').replaceAll('Sublixel','Subpixel'))
  const dash=['src/framebuffer.c','src/framebuffer.h','tests/test_api.c','tests/test_raster.py']
  for(const [label,ref,want] of [
    ['base', '42e8d1a76c701782eca4139f395b5968098b4484','00'],['path',F+'^1','10'],['depth',F+'^2','01'],
    ['resolution',F,'11'],['successor',FM,'11'],['lost-5x5',FM,'01'],['weakened-raster',FM,'10']]){
    const paths=entries(rough,ref)
    const five=names.every((n,i)=>paths.has('subpixel/'+n)&&
      get(rough,ref,'subpixel/'+n)+(label==='lost-5x5'&&i===0?'changed':'')===mapped[i])
    const intact=dash.every(p=>paths.has(p)&&get(rough,ref,p)===get(rough,F+'^2',p))
    let driver=paths.has('subpixel/qualification/test-ick.sh')?get(rough,ref,'subpixel/qualification/test-ick.sh'):''
    if(label==='weakened-raster')driver=driver.replace('for defect in cull phase','for defect in cull')
    const has5=five&&driver.split('\n').includes('"$out/test_curve_patch_5x5"')
    const hasDash=intact&&(ref===F+'^2'||(driver.includes('for defect in cull phase; do')&&driver.split('\n').includes('"$out/test_api"')))
    const bits=String(+has5)+String(+hasDash)
    line('rough-source',label,git(rough,'rev-parse',ref).trim(),has5,hasDash,paths.has('.github/workflows/rough-dots.yml'),want,bits,'source-only')
    assert.equal(bits,want)
  }
}
async function holdout(){
 const parent='0e0aa307cb8060044236d8003574b4b4f1ebcb49', fix='c9a605d5e282c79e8d948ed703ccd2ea608846f7'
 const revisions=[['parent',parent],['fix',fix],['blocked-native','fe038b93fbab2bd372fcd97db9c9997f4f6f2a7c'],
 ['requalified-source','265442f78f52b2ac4c66aae8611d826b657aa454'],['adapter-reverted',fix],['oracle-removed',fix]]
 const frozen=get(dir,fix,'tests/character-selection.test.mjs')
 assert.equal(git(dir,'rev-parse',fix+'^').trim(),parent)
 for(const [label,ref] of revisions){
  const path=join(tmp,label)
  mkdirSync(join(path,'web'),{recursive:true}); mkdirSync(join(path,'tests'))
  for(const name of ['character-selection','characters','eval']){
    const p='web/'+name+'.mjs', at=label==='adapter-reverted'&&name==='character-selection'?parent:ref
    writeFileSync(join(path,p),get(dir,at,p))
    execFileSync(process.execPath,['--check',join(path,p)])
  }
  const {shaderCharacterPayload:convert}=await import(pathToFileURL(join(path,'web/character-selection.mjs')))
  const {generateCharacter}=await import(pathToFileURL(join(path,'web/characters.mjs')))
  const preset=convert(2)
  assert.equal(preset.generated,0);assert.equal(preset.character,2)
  const c=generateCharacter(5,1)
  assert.deepEqual([...convert(c).phases.slice(0,5)],c.phases)
  let rejected=0
  for(const altered of [{...c,index:-0.25},{...c,phases:c.phases.map((x,i)=>i===2?x+0.25:x)}]){
    try{convert(altered)}catch(e){assert.ok(e instanceof RangeError);rejected++}
  }
  const testfile=join(path,'tests/character-selection.test.mjs')
  writeFileSync(testfile,frozen)
  const run=spawnSync(process.execPath,['--test','--test-reporter=tap',testfile],{encoding:'utf8',cwd:path,timeout:240000})
  const count=k=>Number(run.stdout.match(new RegExp('^# '+k+' (\\d+)$','m'))?.[1])
  assert.ok(count('tests')>0&&count('skipped')===0&&count('cancelled')===0,run.stderr+run.stdout)
  const invalid=label==='parent'||label==='adapter-reverted'
  assert.equal(rejected,invalid?0:2);assert.equal(run.status,invalid?1:0)
  const selected=label==='oracle-removed'?0:count('tests')
  line('dirichlet-js',label,ref,'valid=2','rejected='+rejected+'/2','frozen='+count('pass')+'/'+count('tests'),
   'selected='+selected,invalid?'behavior-lost':selected?'kept':'missing-obligation',sha(frozen))
  if(['parent','fix'].includes(label)){
    for(const size of [8,16,32,64,128]){
      let reads=0
      const value=generateCharacter(size,0)
      const phases=new Proxy(value.phases,{get(target,key,receiver){
        if(typeof key==='string'&&/^\d+$/.test(key))reads++
        return Reflect.get(target,key,receiver)
      }})
      const actual=convert({...value,phases})
      assert.deepEqual(actual,convert(value))
      line('cost',label,ref,'modulus='+size,'indexed-phase-reads='+reads,'valid-payload','-','informational','one JS adapter call')
    }
  }
 }
}
try{
 line('scope','case','revision_or_mutant_base','field_1','field_2','field_3','field_4','field_5','field_6')
 topology();kitchenMatrix();successor();await holdout()
}finally{rmSync(tmp,{recursive:true,force:true})}
