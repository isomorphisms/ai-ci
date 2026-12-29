// External analysis only. No checkout, C build, APK, browser or remote service.
import assert from 'node:assert/strict';
import { execFileSync, spawnSync } from 'node:child_process';
import { readFileSync, mkdtempSync, mkdirSync, writeFileSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join, resolve } from 'node:path';

import {gunzipSync} from 'node:zlib'
import {createHash} from 'node:crypto'
const args = process.argv.slice(2);
const bundled=args.length===1 && args[0]==='--bundled'
if (args.length && !bundled && (args.length !== 2 || args[0] !== '--history'))
  throw Error('Usage: node replay_ib.mjs [--bundled | --history /absolute/path/to/ib]');
const oldServer = '86dd1c3a54087b2211a0fc7f7321f886a4b97964';
const readFix = '16ad8eaca71d34608c8f6f9c849f763f2359d5cf';
const hostHead = '6c2b02f23569025d48f934a3b65470c0aa16b3bb';
const combined = '6dab0a070eeffee5eb8a3aded2487ea9fa640179';
const merged = '87bd61ab23b390b7228424e53f98cccea553d7af';
const yes = x => x ? 'ACCEPT' : 'REJECT';
const print = (...fields) => process.stdout.write(fields.join('\t') + '\n');
print('case_family','revision','case','baseline','independent','required','evidence');

function record(family, head, name, baseline, actual, expected, observations) {
  print(family, head, name, baseline, actual, expected, observations);
  assert.equal(actual, expected, family + ' ' + name);
}

// Neither the outcome label nor the workflow conclusion enters this count check.
function single(fetches, posts, effects) {
  if ([fetches, posts, effects].some(x => !/^(0|[1-9][0-9]*)$/.test(x))) return 'UNKNOWN';
  return yes(fetches === '1' && posts === '1' && effects === '1');
}
function archived(head, name) {
  const id = head === hostHead ? '17760203845' : '17773385356';
  const bytes = key => readFileSync(new URL('receipts/'+id+'/'+key+'.tsv', import.meta.url),'utf8');
  assert.equal(bytes('head'), 'candidate_commit\t'+head+'\n');
  return bytes(name);
}
function distinct(value) {
  const facts = new Map();
  for (const row of value.trimEnd().split('\n')) {
    const parts = row.split('\t');
    if (parts.length!==2 || facts.has(parts[0])) return null;
    facts.set(...parts);
  }
  return facts;
}
const rows = readFileSync(new URL('ci_counts.tsv', import.meta.url),'utf8').trimEnd().split('\n').slice(1);
const seen = new Set();
for (const row of rows) {
  const [head, job, scope, time, fault, fetches, posts, effects, expected] = row.split('\t');
  assert([hostHead, combined].includes(head));
  assert(['truncated-body', 'before-headers'].includes(fault));
  assert.equal(scope, fault === 'truncated-body' ? 'HOST_ASSERTIONS' : 'DIAGNOSTIC_ONLY');
  assert(!seen.has(head + fault));
  seen.add(head + fault);
  const facts = distinct(archived(head,fault === 'truncated-body'?'truncated':fault));
  assert(facts);
  for (const [key, value] of Object.entries({scope, reply_loss:fault, ambiguous_fetch_count:fetches,
      ambiguous_post_count:posts, ambiguous_effect_count:effects, additional_post_after_reopen:'0',
      chromium_version:'141.0.7390.37', renderer_relaunch:'new-chromium-process',
      single_post_observation:expected === 'ACCEPT' ? 'ONE_OBSERVED':'FAIL_DUPLICATE_POST'}))
    assert.equal(facts.get(key),value,key);
  record('CI-count-replay', head, fault, yes(effects === '1'), single(fetches, posts, effects),
         expected, [scope,fetches+' fetch',posts+' POST',effects+' effect',time,job].join(' '));
}
assert.equal(seen.size,4);
for (const [name, values, want] of [
  ['one-per-axis',['1','1','1'],'ACCEPT'],
  ['renderer-repeat',['2','1','1'],'REJECT'],
  ['network-repeat',['1','2','1'],'REJECT'],
  ['double-effect',['1','1','2'],'REJECT'],
  ['missing-network-count',['1','','1'],'UNKNOWN']
]) record('synthetic-counts','fixture',name,yes(values[2] === '1'),
          single(...values),want,values.join('/'));

function git(...args_) {
  return execFileSync('git',['--no-replace-objects','-C',resolve(args[1]),...args_],
                      {encoding:'utf8',timeout:10000});
}
function source(head,path,blob) {
  const index=readFileSync(new URL('sources.tsv',import.meta.url),'utf8')
  const sha=bytes=>createHash('sha256').update(bytes).digest('hex')
  assert.equal(sha(index),'8f2ef085740bb882e40bc33ff27caaf1de09a4d4fef43c1463dc919b17913836')
  const matched=index.trim().split('\n').map(row=>row.split('\t')).filter(r=>r[0]===head&&r[1]===path)
  assert.equal(matched.length,1)
  const [,,objectId,digest]=matched[0]
  if(blob)assert.equal(objectId,blob)
  const data=gunzipSync(readFileSync(new URL('sources/'+objectId+'.gz',import.meta.url)))
  assert.equal(sha(data),digest)
  if(bundled)return data.toString()
  const object = head + ':' + path;
  if (blob) assert.equal(git('rev-parse',object).trim(),blob);
  const actual=git('cat-file','blob',object)
  assert.equal(sha(actual),digest)
  return actual;
}
function predicate(executable, argv, input, env = process.env) {
  const result = spawnSync(executable, argv, {input, encoding:'utf8', timeout:10000,env});
  if (result.error || result.signal || result.stderr || ![0,1].includes(result.status))
    throw Error('Historical predicate could not be exercised: ' + (result.error || result.stderr || result.signal));
  return result.status === 0;
}

// Directly run the old Python HTTP servers. Instrument arrival at entry to
// the inherited handler, before cookie/payload checks. Each trial gets one
// isolated listener and one mutation ID. No credentials are printed or saved.
const pythonExperiment = String.raw`
import http.client as http, json, sys, threading, types
fixture = types.ModuleType("fixture_server")
fixture.__file__ = "tests/admin/fixture_server.py"
exec(compile(sys.stdin.read(),fixture.__file__,"exec"),fixture.__dict__)
has_effect_counter = hasattr(fixture.FixtureState, "effects")
def exercise(fault, case):
    state = fixture.FixtureState(fault) if has_effect_counter else fixture.FixtureState()
    arrivals = []
    class Capture(fixture.FixtureHandler):
        def do_POST(self):
            if self.path == "/api/create":
                arrivals.append(1)
            super().do_POST()
    with fixture.FixtureServer(state) as server:
        server.RequestHandlerClass = Capture
        assert server.server_address[0] == '127.0.0.1'
        thread = threading.Thread(target=server.serve_forever,args=(0.02,),daemon=True)
        thread.start()
        def send(method, path, cookie=True):
            client = http.HTTPConnection(*server.server_address, timeout=3)
            try:
                headers = {"Content-Type":"application/json"}
                if cookie: headers["Cookie"] = "ib_session=" + state.session
                body = json.dumps({"operation":"opAmbiguous","label":"OrdinaryTwo"}) if method=="POST" else None
                client.request(method,path,body,headers)
                response = client.getresponse()
                data = response.read()
                if method == "GET":
                    assert response.status == 200
                    assert json.loads(data)=={"applied":True,"operation":"opAmbiguous"}
                return response.status
            finally:
                client.close()
        try:
            try:
                send("POST", "/api/create")
                raise AssertionError("No reply loss")
            except http.RemoteDisconnected:
                assert fault == "before-headers"
            except http.IncompleteRead:
                assert fault == "truncated-body"
            second = 0
            if case == "same-id":
                second = send("POST","/api/create")
                assert second == 409
            if case == "lost-session":
                second = send("POST","/api/create",False)
                assert second == 401
            before = len(arrivals)
            send("GET","/api/status?operation=opAmbiguous")
            if case == "post-after-status":
                second = send("POST","/api/create")
                assert second == 409
            admitted = state.attempts("opAmbiguous")
            effects = state.effects("opAmbiguous") if has_effect_counter else None
            assert len(state.created) == 1
            if has_effect_counter: assert effects == 1 and state.fault_count == 1
            print(fault,case,len(arrivals),admitted,effects,len(arrivals)-before,second,sep="\t")
        finally:
            server.shutdown()
            thread.join(2)
            assert not thread.is_alive()
for fault in (["before-headers","truncated-body"] if has_effect_counter else ["before-headers"]):
    for case in ["once","same-id","lost-session","post-after-status"]:
        exercise(fault,case)
`;
function arrivals(head) {
  const predecessor = head === oldServer;
  const input = source(head,'tests/admin/fixture_server.py', predecessor ?
          '48be4dadfd034ba0df191be9c4d9ffa9b2175e08' : '52ac0ac48801962a35f0208edb789d28445acb9c');
  const lines = execFileSync('python3',['-I','-B','-c',pythonExperiment],
      {input,encoding:'utf8',timeout:30000}).trimEnd().split('\n');
  assert.equal(lines.length,predecessor ? 4 : 8);
  for (const line of lines) {
    const [fault, name, inbound, admitted, effects, later, second] = line.split('\t');
    const want = name === 'once' ? 'ACCEPT' : 'REJECT';
    assert.equal(inbound,name === 'once' ? '1' : '2');
    assert.equal(admitted, name === 'lost-session' ? '1' : inbound);
    assert.equal(later, name === 'post-after-status' ? '1' : '0');
    assert.equal(effects, predecessor ? 'None' : '1');
    // This is strictly a request-cardinality test. One stored result is
    // not proof of one effect in the earlier server, which lacks a counter.
    record('HTTP-ingress',head,fault+'/'+name,yes(admitted==='1'),yes(inbound==='1' && later==='0'),
      want,'ingress='+inbound+' admitted='+admitted+' effects='+effects+' after_status='+later+' second_status='+second);
  }
}

// Replay the original workflow's observation step against archived and mutated
// receipts. This preserves grep/awk semantics and does not run the workflow.
function receipts(head) {
  const workflow = source(head,'.github/workflows/ib-admin-acceptance.yml',
                          'ed72c17a905a9b6d6a177439fd89449cf461ea74');
  const step = workflow.split('      - name: Check all three observations\n        run: |\n')[1]
                       .split('      - uses:')[0];
  assert(step.includes('single_post_observation'));
  const strict = archived(combined,'truncated');
  const diagnostic = archived(combined,'before-headers');
  const direct = archived(combined,'http');
  function valid(value, role) {
    const facts = distinct(value);
    if (!facts) return false;
    const posts=facts.get('ambiguous_post_count');
    if (!/^[1-9][0-9]*$/.test(posts) || facts.get('ambiguous_effect_count')!=='1') return false;
    if (role==='http') return posts==='1';
    const diag = role==='before-headers';
    return facts.get('scope')===(diag?'DIAGNOSTIC_ONLY':'HOST_ASSERTIONS') &&
           facts.get('reply_loss')===(diag?'before-headers':'truncated-body') &&
           facts.get('ambiguous_fetch_count')==='1' && (diag || posts==='1') &&
           facts.get('additional_post_after_reopen')==='0' &&
           facts.get('single_post_observation')===(posts==='1'?'ONE_OBSERVED':'FAIL_DUPLICATE_POST');
  }
  const root = mkdtempSync(join(tmpdir(),'ib-receipt-'));
  mkdirSync(join(root,'admin-proof'));
  try {
    for (const [name, normal, diag, want, prior] of [
      ['labelled-diagnostic',strict,diagnostic,true,true],
      ['contradiction-first','ambiguous_post_count\t2\n'+strict,diagnostic,false,true],
      ['contradiction-last',strict+'ambiguous_post_count\t2\n',diagnostic,false,true],
      ['missing-fetch',strict.replace('ambiguous_fetch_count\t1\n',''),diagnostic,false,true],
      ['unambiguous-duplicate',strict.replace('ambiguous_post_count\t1','ambiguous_post_count\t2'),diagnostic,false,false],
      ['false-diagnostic',strict,diagnostic.replace('FAIL_DUPLICATE_POST','ONE_OBSERVED'),false,false],
      ['conflicting-diagnostic',strict,'ambiguous_post_count\t1\n'+diagnostic,false,true],
      ['scope-swap',diagnostic,strict,false,false]
    ]) {
      const samples = {http:direct,truncated:normal,'before-headers':diag};
      for (const [file,value] of Object.entries(samples)) writeFileSync(join(root,'admin-proof',file+'.tsv'),value);
      const old=predicate('bash',['--noprofile','--norc','-e','-c',step],undefined,
                 {PATH:process.env.PATH,RUNNER_TEMP:root,GITHUB_STEP_SUMMARY:join(root,'summary')});
      assert.equal(old,prior,name);
      const fresh=Object.entries(samples).every(([file,value])=>valid(value,file));
      record('workflow-fields',head,name,yes(old),yes(fresh),yes(want),'receipt consistency only');
    }
  } finally { rmSync(root,{recursive:true,force:true}); }
}

// Only these two old AWK functions are exercised. The outer Grease,
// acquisition, installed UI and renderer are not run here.
function viewport(head) {
  const initial = head === readFix;
  const path = 'examples/autogenerated/held-investigation/';
  const observer = source(head,path+'observe.grease',initial ?
        '99537f009f84e2730af6cde5b782907a796841f1':'4b03fbf6d36fb4ba7ee21564b291384ea2bb3e45');
  const oldBody = observer.split("proc readable_body(ui) {\n  awk '\n")[1].split("\n  ' \"$ui\"")[0];
  const oldFrame = observer.split("proc first_frame(log, generation, size) {\n")[1]
                   .split("'\n")[1].split("\n  ' \"$log\"")[0];
  assert(oldBody.includes('shown("reader_body")') && oldFrame.includes('2000000'));
  const page = source(head,path+'ordinary.html');
  const words = [...page.matchAll(/<p>([^<]+)<\/p>/g)].map(x=>x[1]).join(' ');
  assert.equal(words, initial ? 'Tram 47 is here.' : 'Tram 47 is here. Board at platform 6.');
  // Fixed external consumer at ai-ci d059e45. Only model its String.length guard.
  record('text-length-model',head,'retained-minimum-32','N/A',yes(words.length>=32),
         yes(!initial),'UTF16_units='+words.length);
  function node(id, label, box, shown=true) {
    return 'node visible-to-user="'+shown+'" text="'+label+'" resource-id="org.isomorphisms.ib.prepaint:id/'+id+
           '" bounds="['+box.slice(0,2)+']['+box.slice(2)+']"\n';
  }
  const scroll = [5,60,315,270], body = [10,70,300,120], display=[0,0,320,480];
  const overlap=(a,b)=>[0,1].every(i=>Math.max(a[i],b[i])<Math.min(a[i+2],b[i+2]));
  for (const [name, text, rect, visible, overlay, want, prior] of [
    ['inside',words,body,true,false,true,true],
    ['hidden',words,body,false,false,false,false],
    ['wrong-sentence',words.replace('47','48'),body,true,false,false,false],
    ['panel-over-reader',words,body,true,true,false,false],
    ['outside-scroll',words,[10,350,300,390],true,false,false,true],
    ['outside-display',words,[10,650,300,700],true,false,false,true]
  ]) {
    const ui = node('reader_title','Depot',[0,0,300,40]) + node('reader_scroll','',scroll)
            + node('reader_body',text,rect,visible) + (overlay?node('visits_panel','',scroll):'');
    const raw = predicate('awk',[oldBody],ui);
    assert.equal(raw,prior,name);
    const check = visible && !overlay && text===words && overlap(rect,scroll) && overlap(rect,display);
    record('UI-evidence',head,name,yes(raw),yes(check),yes(want),'body='+rect+' scroll='+scroll+' display='+display);
  }
  for (const [name,generation,elapsed,want] of [
    ['fresh',8,1999999,true],['stale',7,100000,false],['budget',8,2000000,false]
  ]) {
    const size=Buffer.byteLength(page);
    const trace = 'committed source acquired=1 result=0 bytes='+size+' navigation=8 source_generation=8 rendered_dom=0\n'
      + 'fresh layout navigation=8 pass=1\nreader timing navigation=8 retained=0 callback_us=500\n'
      + 'frame committed navigation='+generation+' request_to_commit_us='+elapsed+' tap_up_to_commit_us=-1\n';
    const raw=predicate('awk',['-v','n=8','-v','size='+size,oldFrame],trace);
    assert.equal(raw,want,name);
    record('frame-evidence',head,name,yes(raw),yes(generation===8 && elapsed>0 && elapsed<2000000),yes(want),
           'navigation='+generation+' elapsed_us='+elapsed);
  }
}

if (args.length) {
  if(!bundled)assert.equal(git('rev-parse',combined+'^{tree}'),git('rev-parse',merged+'^{tree}'));
  for (const head of [oldServer,hostHead,merged]) arrivals(head);
  receipts(merged);
  for (const head of [readFix,merged]) viewport(head);
}
