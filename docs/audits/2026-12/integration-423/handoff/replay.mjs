/* Local read-only historical experiment. Node 20+, Git, retained native Grease.
   Only the historical runner is interpreted by python3. No network required. */
import {mkdtempSync, mkdirSync, writeFileSync, readFileSync, rmSync, existsSync, readdirSync} from 'node:fs';
import {spawnSync} from 'node:child_process';
import {tmpdir} from 'node:os';
import {join, resolve, dirname} from 'node:path';
import {createHash} from 'node:crypto';
import {fileURLToPath} from 'node:url';
import assert from 'node:assert/strict';
const here = dirname(fileURLToPath(import.meta.url));
if (process.argv.length !== 5) throw Error('usage: node replay.mjs AI_CI_CLONE DIRECTORY_WITH_OWNER_CLONES GREASE');
const [ai, root, grease] = process.argv.slice(2).map(v=>resolve(v));
const sha = data => createHash('sha256').update(data).digest('hex');
assert.equal(sha(readFileSync(grease)), 'f1fd464659172d302f9efc8ce9b86b1a25cc6d1597998f477aec16424fef0f27');
const temp = mkdtempSync(join(tmpdir(), 'handoff-423-'));
const environment = {PATH:'/usr/bin:/bin', LC_ALL:'C', GIT_CONFIG_NOSYSTEM:'1',
  GIT_CONFIG_GLOBAL:'/dev/null', GIT_TERMINAL_PROMPT:'0', GIT_NO_REPLACE_OBJECTS:'1'};
function run(args, cwd=temp, allowFailure=false) {
  const result = spawnSync(args[0],args.slice(1),{cwd,env:environment,encoding:'utf8',timeout:180000});
  if (result.error || result.signal || (!allowFailure && result.status !== 0))
    throw result.error || Error(args.join(' ')+' '+result.signal+' '+result.stderr);
  return result;
}
const git = (repo,...args)=>run(['git','-C',repo,...args]).stdout.trimEnd();
const blob = (repo,ref,path)=>run(['git','-C',repo,'show',ref+':'+path]).stdout;
const verifyPath='transfer-handoff/verify.grease', actionPath='transfer-handoff/action.yml';
const oldAi='76983db8e89eba874189baccad90c4aaca5cf6fd', newAi='87efb730cbd6970b111b486715f0c7b069a50f56';
const oldFp='146408ab64fe52c62edaa414126cae5ec952b3ca', newFp='7152333fbae58da8f17eb9768babf23616257aae';
const oldFpCaller='9b608a1c6b6db5e9f293dbb562dd261f4bd6cd64';
const commits = [
  ['introduced','0b74edef1a188c7837fee546f8a94ff68ee7ebf0',true],
  ['old-consumer',oldAi,true], ['repair-parent','43e295b869ce0e004ff7ad245712de228cddf5a9',true],
  ['repair','6c292f1ef6d58cdec53b5071b326ed33bdb4fcf7',false], ['merged',newAi,false],
  ['snapshot','1b5f0e73913c199fb4571e000feaae8ba12ad44e',false]
];
const rows=[['scope','case','aici','owner_or_fp','expected','actual','exit','evidence']];
function row(...fields) { assert.equal(fields.length, 8); rows.push(fields); }
function envelopeTests() {
  // The oracle is the mutation list. Do not parse receipts using the system under test.
  const program=join(temp,'sample.grease'), bytes='echo controlled-input-423\n';
  const wanted={program_sha256:sha(bytes),repository_id:'864201',destination:'museum/fixture',upstream:'origin/fixture'};
  const other={program_sha256:sha(bytes+'!'),repository_id:'864202',destination:'museum/other',upstream:'origin/other'};
  const labels={program_sha256:'program',repository_id:'identity',destination:'destination',upstream:'upstream'};
  const valid=Object.entries(wanted).map(([key,value])=>key+'='+value);
  const cases = [
    ['canonical',valid,''],
    ['reordered-extended',['schema=fp-github-transfer-v1',...valid.slice().reverse(),'runtime=/bin/test','extra=1=2'],''],
    ['nonfork',[...valid.slice(0,3),'upstream=-'],''],
    ['changed-bytes',valid,'differs from tested bytes'],
    ['missing-envelope',null,'missing Flexible Pipes envelope'],
    ['forged-publication',[...valid,'publication=PASS','trusted_admission=PASS','visible_delivery=PASS'],'local records cannot authorize publication']
  ];
  for (const [i,key] of Object.keys(wanted).entries()) {
    const wrong=key+'='+other[key], dup='duplicate FP envelope field: '+key;
    cases.push([key+'-identical',[...valid,valid[i]],dup],
      [key+'-conflict-first',[wrong,...valid],dup], [key+'-conflict-last',[...valid,wrong],dup],
      [key+'-missing',valid.filter((_,j)=>j!==i),labels[key]+' not bound to FP envelope'],
      [key+'-wrong',valid.map((line,j)=>j===i?wrong:line),labels[key]+' not bound to FP envelope']);
  }
  for (const [label,revision,legacy] of commits) {
    const script=join(temp,label+'.grease');
    writeFileSync(script,blob(ai,revision,verifyPath));
    for (const [name,records,refusal] of cases) {
      const state=join(temp,label+'-'+name);
      mkdirSync(state);
      if (records) writeFileSync(join(state,'fp-envelope.tsv'),records.join('\n')+'\n');
      writeFileSync(program,name==='changed-bytes'?bytes+'# changed\n':bytes);
      const mode=name==='forged-publication'?'publication':'check';
      const observed=run([grease,script,mode,program,wanted.program_sha256,state,wanted.destination,
        wanted.repository_id,name==='nonfork'?'-':wanted.upstream],temp,true);
      const expectEscape=legacy && refusal.startsWith('duplicate ');
      const expected=refusal?'reject':'accept';
      const actual=observed.status===0?'accept':observed.status===1?'reject':'unknown';
      const evidence=(observed.stderr||observed.stdout).trim();
      row('envelope-'+label,name,revision,'-',expected,actual,observed.status,evidence);
      assert.equal(actual,expectEscape?'accept':expected,label+' '+name+' '+evidence);
      assert.ok(evidence.includes(actual==='reject'?refusal:'trusted admission NOT_VERIFIED'),evidence);
    }
  }
}
const owners = {
  kitchen:['aa6556f668d49f2b61814107d0399c046b1df790','fccd5e0658abe6e6e6a27a0285db45e1d305a29e','fbb36eaaf1b7ca3197b3d2fafd918c16a43feb5a'],
  catfood:['4aff20c093bad5a6094ac48a9c8052f36e05a0c1','e50518ac0ba9ab6315786103196764a16a9e2f34','2a5c5c2b81884ba77a3426317092f3ba83febce6'],
  'flexible-pipes':['43257f85aa3233d59c63e949f6a4d6eda8a20fb2','50cc179a35bae3a957a3bde831ee1e56c7444c35','dc42c20be6f951f8abc341a6deafc7bc8d14e9ff']
};
const kitchenPin='32c3bf2d7c6268b50f1e48395dc972cfbafec7a9', catPin='c16dcf0ab5057cbfd9cc7b0fedad587300724873';
const workflow='.github/workflows/native-transfer-handoff.yml';
const eventHead='${{ github.event.pull_request.head.sha || github.sha }}';
function one(text,pattern) {
  const matches=[...text.matchAll(pattern)];
  assert.equal(matches.length,1,'unsupported or ambiguous input '+pattern);
  return matches[0][1].trim();
}
function checkOwners() {
  // Exact historical shapes only. The owner commit and its observed pin tuple are separate.
  for(const [owner,refs] of Object.entries(owners)){
    const repo=join(root,owner);
    assert.equal(git(repo,'show','-s','--format=%P',refs[2]),refs[0]+' '+refs[1]);
    for (const [index,ref] of refs.entries()) {
      const input=blob(repo,ref,workflow);
      const action=one(input,/uses: isomorphisms\/ai-ci\/transfer-handoff@(\w+)$/gm);
      const pin=name=>one(input,new RegExp('^ +'+name+'_ref: (.+)$','gm'));
      const fp=owner==='flexible-pipes';
      assert.equal(action,index?newAi:fp?oldFpCaller:oldAi);
      assert.equal(pin('aici'),action);
      assert.equal(pin('fp'),fp?eventHead:index?newFp:oldFp);
      assert.equal(pin('kitchen'),owner==='kitchen'?eventHead:kitchenPin);
      assert.equal(pin('catfood'),owner==='catfood'?eventHead:fp?catPin:'f6a5700e9df33a8f1f31b6029bd691d2c7a6d11f');
      row('source-'+owner,['parent','head','merge'][index],action,ref,'bound','bound','-','fp='+(fp?ref:pin('fp')));
    }
  }
}
function checkout(repo,ref) {
  const target=join(temp,ref);
  if (!existsSync(target)) {
    run(['git','clone','-q','--local','--no-hardlinks','--no-checkout',repo,target]);
    git(target,'checkout','-q','--detach',ref);
    assert.equal(git(target,'rev-parse','HEAD'),ref);
    assert.equal(git(target,'status','--porcelain'),'');
  }
  return target;
}
function testRunner(aiRef,fpRef,expected,label) {
  // Restrict parsing to these frozen invocations. Compare against the independent required argv.
  const action=blob(ai,aiRef,actionPath);
  const runner=one(action,/^ +python3 (scripts\/run-pipeline(?:-legacy\.py)?) catfood-fp-kitchen-merge /gm);
  const ds='$';
  const expectedArgs=['grease='+ds+'FIXTURE_GREASE','aici='+ds+'GITHUB_WORKSPACE/ai-ci/tests/transfer-merge.grease',
    'kitchen='+ds+'GITHUB_WORKSPACE/kitchen','catfood='+ds+'GITHUB_WORKSPACE/catfood','a1='+ds+'RUNNER_TEMP/arm-payloads/a1',
    'c67='+ds+'RUNNER_TEMP/arm-payloads/c67','output='+ds+'RUNNER_TEMP/transfer-evidence'];
  assert.deepEqual([...action.matchAll(/--param "([^"]+)"/g)].map(m=>m[1]),expectedArgs);
  assert.equal(one(action,/--runs-root "([^"]+)"/g),ds+'RUNNER_TEMP/transfer-runs');
  const dir=join(temp,'probe-'+label), fp=checkout(join(root,'flexible-pipes'),fpRef);
  mkdirSync(dir);
  const probe=join(here,'observe.grease'), output=join(dir,'arguments');
  const params={grease,aici:probe,kitchen:join(dir,'kitchen'),catfood:join(dir,'catfood'),
    a1:join(dir,'a1'),c67:join(dir,'c67'),output};
  const args=['python3',runner,'catfood-fp-kitchen-merge',...Object.entries(params).flatMap(([k,v])=>['--param',k+'='+v]),'--runs-root',dir];
  const result=run(args,fp,true);
  let actual='unknown';
  if(result.status===0){
    const receipt=JSON.parse(result.stdout);
    const required=[params.catfood,params.kitchen,'.',grease,params.a1,params.c67,params.output];
    assert.deepEqual(readFileSync(output,'utf8').trimEnd().split('\n'),required);
    assert.equal(receipt.repository_commit,fpRef);
    assert.equal(receipt.status,'PASS');
    assert.deepEqual(receipt.stages.map(s=>[s.name,s.exit_code]),[['job-envelope',0],['independent-merge-checks',0]]);
    assert.deepEqual(receipt.stages[1].argv,[grease,probe,...required]);
    actual='argv-observed';
  } else {
    assert.equal(readdirSync(dir).length,0,'unexpected stage effects');
    if(result.status===2 && !existsSync(join(fp,runner)) && result.stderr.includes('No such file or directory')) actual='missing-script';
    if(result.status===1 && existsSync(join(fp,runner)) && result.stderr.includes('SyntaxError')) actual='wrong-interpreter';
  }
  row('runner',label,aiRef,fpRef,expected,actual,result.status,runner+' exists='+existsSync(join(fp,runner))+
    (result.status?' '+result.stderr.trim().split('\n').at(-1).replaceAll(temp,'<temp>'):' stages=2 argv=7'));
  assert.equal(actual,expected,result.stderr);
}
function fixture(label,aiRef,fpRef,freeze) {
  const source=checkout(ai,aiRef);
  const kitchen=checkout(join(root,'kitchen'),kitchenPin), fp=checkout(join(root,'flexible-pipes'),fpRef);
  const driver=join(source,'tests/transfer-handoff.grease');
  if(freeze) writeFileSync(driver,blob(ai,newAi,'tests/transfer-handoff.grease'));
  const output=join(temp,'driver-'+label);
  const observed=run([grease,driver,kitchen,grease,output,fp],source,true);
  const posts=readFileSync(join(output,'controller/remote/posts'),'utf8').trim().split('\n').length;
  const refusals=observed.stdout.split('\n').filter(line=>line.startsWith('PASS\tduplicate-envelope-')).length;
  assert.equal(posts,1);
  assert.equal(observed.status,freeze?1:0,observed.stderr);
  if(freeze) assert.match(observed.stdout,/FAIL duplicate program_sha256 \(identical\) returned 0/);
  else assert.ok(observed.stdout.includes('FP-session-rerun-and-byte-mutations'));
  assert.equal(refusals,aiRef===newAi?8:0);
  const verdict=freeze?'reject':'accept';
  row('native-suite',label,aiRef,fpRef,verdict,observed.status?'reject':'accept',observed.status,
    'controller_posts='+posts+' duplicate_refusals='+refusals+(freeze?' '+observed.stdout.trim().split('\n').at(-1):''));
}
try {
  envelopeTests();
  checkOwners();
  testRunner(oldAi,oldFp,'argv-observed','old-pair');
  testRunner(newAi,oldFp,'missing-script','ai-ci-first');
  testRunner(oldAi,newFp,'wrong-interpreter','fp-first');
  testRunner(newAi,newFp,'argv-observed','new-pair');
  testRunner(oldFpCaller,owners['flexible-pipes'][0],'argv-observed','fp-parent');
  testRunner(newAi,owners['flexible-pipes'][1],'argv-observed','fp-head');
  testRunner(newAi,owners['flexible-pipes'][2],'argv-observed','fp-merge');
  fixture('original',oldAi,oldFp,false);
  fixture('repaired',newAi,newFp,false);
  fixture('frozen-repaired-tests-on-original',oldAi,oldFp,true);
  for (const fields of rows) console.log(fields.join('\t'));
} finally { rmSync(temp,{recursive:true,force:true}); }
