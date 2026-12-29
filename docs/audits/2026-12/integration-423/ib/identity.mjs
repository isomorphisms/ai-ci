// Offline replay over independently extracted archive facts. This program
// never downloads artifacts or claims to verify signatures or live devices.
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
function readTable(file) {
  const [first,...lines] = readFileSync(new URL(file,import.meta.url),'utf8').trimEnd().split('\n');
  const keys = first.split('\t');
  assert.equal(keys.length,new Set(keys).size);
  return lines.map(line=>{
    const cols=line.split('\t');
    assert.equal(cols.length,keys.length);
    return Object.fromEntries(keys.map((key,i)=>[key,cols[i]]));
  });
}
const builds=readTable('artifacts.tsv').filter(r=>r.kind==='signed-candidate');
const trials=readTable('installed.tsv');
function unique(items,predicate) {
  const selected=items.filter(predicate);
  assert.equal(selected.length,1);
  return selected[0];
}
function candidate(sha) {return unique(builds,b=>b.source===sha)}
const trigger='2fc21a5a8df9344ff84903a942f0e8fbcdf9f1e2';
const host='6c2b02f23569025d48f934a3b65470c0aa16b3bb';
const repaired='6dab0a070eeffee5eb8a3aded2487ea9fa640179';
const intermediate='16ad8eaca71d34608c8f6f9c849f763f2359d5cf';
const expected='Tram 47 is here. Board at platform 6.';
const page='66bd7b3f3fcbacd89fa06fe59c9d62a1f1c07a0e7a9a98bddee85e623f992740';
function trial(sha,api) {return unique(trials,t=>t.source===sha && t.api===api)}
function identify(build,t,api) {
  if (t.source!==build.source || t.api!==api || t.installed_apk_sha256!==build.apk_sha256)
    return 'REJECT';
  return 'MATCH';
}
function ordinary(t) {
  if (identify(candidate(repaired),t,t.api)!=='MATCH') return 'REJECT';
  if (![t.requests,t.last_recovered_phase,t.navigation,t.request_to_frame_us,t.page_sha256,
        t.ordinary_png_sha256,t.visible_body].every(x=>x && x!=='NA')) return 'UNKNOWN';
  return t.requests==='1' && t.last_recovered_phase==='presented' && t.page_sha256===page &&
      t.visible_body===expected && /^[1-9][0-9]*$/.test(t.request_to_frame_us) &&
      Number(t.request_to_frame_us)<2000000 && /^[0-9a-f]{64}$/.test(t.ordinary_png_sha256)
         ? 'MATCH' : 'REJECT';
}
console.log('family\ttrial\tapi\tactual\texpected');
function record(key,name,api,actual,want) {
  console.log([key,name,api,actual,want].join('\t'));
  assert.equal(actual,want,name);
}
for (const t of trials) record('identity',t.source,t.api,identify(candidate(t.source),t,t.api),'MATCH');
assert.equal(candidate(trigger).classes_dex_sha256,candidate(host).classes_dex_sha256);
assert.notEqual(candidate(trigger).apk_sha256,candidate(host).apk_sha256);
record('identity','substitute-APK-with-same-classes.dex','34',
       identify(candidate(trigger),{...trial(trigger,'34'),installed_apk_sha256:candidate(host).apk_sha256},'34'),'REJECT');
record('identity','wrong-api','29',identify(candidate(repaired),trial(repaired,'34'),'29'),'REJECT');
record('identity','stale-head','34',identify(candidate(intermediate),trial(repaired,'34'),'34'),'REJECT');
for (const api of ['29','34']) {
  const t=trial(repaired,api);
  for (const [name,change,want] of [
    ['actual-archive',{},'MATCH'],
    ['replayed-request',{requests:'2'},'REJECT'],
    ['stale-visible-text',{visible_body:trial(intermediate,'34').visible_body},'REJECT'],
    ['missing-frame',{request_to_frame_us:'NA'},'UNKNOWN'],
    ['wrong-page',{page_sha256:trial(intermediate,'34').page_sha256},'REJECT']
  ]) record('ordinary',name,api,ordinary({...t,...change}),want);
}

