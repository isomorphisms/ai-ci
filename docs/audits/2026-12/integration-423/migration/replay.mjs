// Offline retrospective. Inputs are exact file bytes, never a checkout fetched at run time.
import assert from 'node:assert/strict'
import { spawnSync } from 'node:child_process'
import { createHash } from 'node:crypto'
import { readFileSync, writeFileSync, mkdirSync, mkdtempSync, rmSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { dirname, join } from 'node:path'
import { gunzipSync } from 'node:zlib'

const digest = (bytes, algorithm='sha256') => createHash(algorithm).update(bytes).digest('hex')
const data = name => readFileSync(new URL(name, import.meta.url))
const rows = text => text.trimEnd().split('\n').slice(1).map(line => line.split('\t'))
const index = data('inputs.tsv')
assert.equal(digest(index), '14e1041516f8ac67707ba447dcfc8d965bb4a74cf635ef16394a970ad885d186')
const inputs = new Map()
for (const [label,, ,path,oid,hash] of rows(index.toString())) {
    const blob = gunzipSync(data('blobs/' + hash + '.gz'))
    assert.equal(digest(blob), hash)
    if (!label.startsWith('artifact-')) {
        const header = Buffer.from('blob ' + blob.length + '\0')
        assert.equal(digest(Buffer.concat([header,blob]), 'sha1'), oid)
    }
    if (!inputs.has(label)) inputs.set(label, new Map())
    inputs.get(label).set(path, blob.toString('utf8'))
}
function from(label, path) {
    const source = inputs.get(label).get(path)
    assert(source, label + '/' + path)
    return source
}
const scratch = mkdtempSync(join(tmpdir(), 'migration-423-'))
function put(name, contents) {
    const path = join(scratch, name)
    mkdirSync(dirname(path), {recursive:true})
    writeFileSync(path, contents)
}
const get = name => readFileSync(join(scratch, name), 'utf8')
function run(cmd, args, accepted=[0]) {
    const result = spawnSync(cmd, args, {cwd:scratch, encoding:'utf8', timeout:30000,
        env:{...process.env, LC_ALL:'C', TMPDIR:scratch}})
    if (result.error) throw result.error
    assert(accepted.includes(result.status), cmd + ' ' + result.stdout + result.stderr)
    return result
}
const inventory = 'idric/source-inventory-v1.tsv'
const check = 'idric/check-source-inventory.sh'
const matrix = 'compiler_backends/fp16_probes.tsv'
const expected = 'compiler_backends/fp16_expected.tsv'
const code = 'src/Backend/GLSLES/Codegen.idr'
const metric = 'fp16.emitter_width_selected'
const names = ['prior','failed','fork','p1','p2','combined','main','merged','audited']
const out = ['surface\tcase\tkind\tai_ci_label\texternal_input\ttarget\texisting_exit\texisting_evidence\tindependent']
function record(surface, name, kind, ai, external, target, status, evidence, verdict) {
    assert.equal(verdict, target, name)
    out.push([surface,name,kind,ai,external,target,status,evidence,verdict].join('\t'))
}
function replaceOne(text, before, after) {
    assert.equal(text.split(before).length, 2, before)
    return text.replace(before, after)
}
function table(tsv) {
    const result = new Map()
    for (const [repo,ref,path,policy,role] of rows(tsv)) {
        const key = repo + '\t' + path
        // This migration had one ref per repository. Do not generalize across active lanes.
        assert(!result.has(key), key)
        result.set(key, {ref, policy, role})
    }
    return result
}
const archive = (label,file) => from('artifact-' + label,'idric-' + file + '.tsv')
const fresh = label => archive(label,'discovered-sources')
const original = table(from('original', inventory))
const migrated = table(from('migrated', inventory))
const prior = table(from('prior', inventory))
const observed = table(fresh('prior'))
const seven = data('seven.tsv')
assert.equal(digest(seven),'6054c9d38488dc8b796c67627f4d008c3b213f8bbd6c5f9a452359212360f5f8')
const additions = rows(seven.toString()).map(([repo,ref,commit,tree,path]) => {
    for (const name of ['failed','merged']) {
        const snapshot = archive(name,'source-snapshot')
        assert(snapshot.includes([repo,ref,commit,tree,''].join('\t')))
    }
    return [repo,ref,path].join('\t')
}).sort()
assert.equal(fresh('failed'), fresh('merged'))
const oldKeys = new Set(fresh('prior').split('\n'))
assert.deepEqual(fresh('merged').split('\n').filter(k => !oldKeys.has(k)).sort(), additions)
assert.equal(original.size,395)
assert.equal(migrated.size,395)
assert.equal(prior.size,426)
const changed = [...original].filter(([key,value]) => migrated.get(key).ref !== value.ref)
assert.equal(changed.length,292)
assert.equal(new Set(changed.map(([key])=>key.split('\t')[0])).size,26)
for (const [key, value] of original) {
    const ref = observed.get(key).ref
    assert.deepEqual(migrated.get(key), {...value,ref})
    assert.deepEqual(prior.get(key), {...value,ref})
}
for (const [key, value] of prior) if (!original.has(key)) assert.equal(value.policy,'review-only')
record('inventory','approved-ref-migration','historical','migrated','prior','OK','NA','292-refs/395-carried','OK')

// Additional migration-only invariant. Reclassification requires separate approval.
function policyWitness(candidate, discovery) {
    const actual = table(candidate)
    const selected = table(discovery)
    for (const [key,old] of prior) {
        const next = actual.get(key)
        if (!next || next.ref !== old.ref) return 'IDENTITY'
        if (old.policy !== next.policy || old.role !== next.role) return 'CLASSIFICATION'
    }
    if (actual.size !== selected.size) return 'IDENTITY'
    for (const [key,{ref}] of selected) {
        const next = actual.get(key)
        if (!next || ref !== next.ref) return 'IDENTITY'
        if (!prior.has(key) && next.policy !== 'review-only') return 'UNREVIEWED'
    }
    return 'OK'
}
function compareInventory(ai, input, name, kind, candidate, target, expectedExit) {
    put('candidate.tsv', candidate)
    put('discovery.tsv', fresh(input))
    put('snapshot.tsv', archive(input,'source-snapshot'))
    const result = run('sh',[check,'candidate.tsv','discovery.tsv','receipt.tsv',
        'snapshot.tsv','classified.tsv'],[expectedExit])
    const receipt = get('receipt.tsv')
    if (expectedExit) {
        assert.match(result.stderr, /untracked Idriç source files/)
        assert.equal(receipt,archive('failed','source-inventory.receipt'))
    } else {
        assert.match(result.stdout,/inventory matches/)
        assert.equal(receipt,archive(input,'source-inventory.receipt'))
    }
    if (kind === 'historical') {
        assert.equal(receipt, archive(input,'source-inventory.receipt'))
        if (!result.status) assert.equal(get('classified.tsv'),archive(input,'classified-sources'))
    }
    record('inventory',name,kind,ai,input,target,result.status,rows(receipt)[0].join('/'),
        policyWitness(candidate, fresh(input)))
}

function runInventory() {
    for (const ai of names) {
        const historical = ['prior','failed','merged'].includes(ai)
        const input = historical ? ai : 'merged'
        const missing = ['failed','fork','p1','main'].includes(ai)
        compareInventory(ai,input,ai,historical?'historical':'cross-replay',
            from(ai,inventory),missing?'IDENTITY':'OK',missing?1:0)
    }
    const base = from('merged', inventory)
    const lost = 'src/IB/History.idric\tfollow\tprogram'
    const changed = 'src/IB/History.idric\treview-only\tsource-awaiting-owner-review'
    const swap = replaceOne(replaceOne(base,lost,changed),
        'src/IB/LocalPageScript.idric\treview-only\tsource-awaiting-owner-review',
        'src/IB/LocalPageScript.idric\tfollow\tprogram')
    const altered = replaceOne(base,lost,'src/IB/History.idric\tfollow\ttest-fixture')
    const promoted = replaceOne(base,'pressure-loop/PressureLoop.idric\treview-only',
        'pressure-loop/PressureLoop.idric\tfollow')
    for (const [name,content,verdict] of [['swap-policy-pairs',swap,'CLASSIFICATION'],
        ['change-role',altered,'CLASSIFICATION'],['promote-unreviewed',promoted,'UNREVIEWED']])
        compareInventory('merged','merged',name,'mutant',content,verdict,0)
}

// A bounded source witness for these two Codegen shapes only. No Idris execution or parsing.
function widthWitness(source, baseline) {
    assert.deepEqual(rows(from('prior',expected)).length,19)
    const required = rows(from('prior',expected)).map(r => r.join('\t')).sort()
    if (rows(baseline).map(r => r.join('\t')).sort().join('\n') !== required.join('\n'))
        return 'BASELINE'
    const lines = source.split('\n').map(l=>l.trim()).filter(l=>!l.startsWith('--'))
    const unique = pattern => {
        const matches=lines.map(l=>l.match(pattern)).filter(Boolean)
        return matches.length === 1 ? matches[0] : []
    }
    const [,directives] = unique(/^let (\w+) = directives session$/)
    const [,local,localWidth] = unique(/^writeFragmentOutput (\w+) (\w+) (?:outputDir outfile )?program = do$/)
    if (!directives || !local || !localWidth) return 'UNKNOWN'
    const expectedLines = ['width <- fromEither (selectedFloatWidth '+directives+')',
        'writeRequestedIR '+directives+' width program',
        'precision <- fromEither (selectedFloatPrecision '+localWidth+' '+local+')',
        'source <- fromEither (emitFragmentWithPrecision precision program)']
    if (!expectedLines.every(s=>lines.filter(line=>line===s).length===1)) return 'SELECTOR'
    const [,passedDirectives,passedWidth] =
        unique(/^\w+ <- writeFragmentOutput (\w+) (\w+) (?:outputDir outfile )?program$/)
    if (!passedDirectives) return 'UNKNOWN'
    return passedWidth==='width' && passedDirectives===directives ? 'OK' : 'CALLER'
}
function testWidth(ai, shader, name, kind, source, baseline, target, expectedExit) {
    put(matrix, from(ai,matrix))
    put(expected,baseline)
    for (const [path,text] of inputs.get(shader)) put('backend/'+path,path===code?source:text)
    run('./probe',['--self-test'])
    run('./fp16_baseline',['--self-test'])
    run('./probe',['--matrix',matrix,'--root','idris-shader-backend=backend','--output','observed.tsv'])
    const result=run('./fp16_baseline',['--expected',expected,'--observations','observed.tsv'],[expectedExit])
    if (result.status) {
        assert.equal(result.stdout.trim(),'FAIL  '+metric+': expected present=1, observed present=0')
    } else assert.match(result.stdout,new RegExp('PASS  '+rows(baseline).length+' established'))
    record('fp16',name,kind,ai,shader,target,result.status,result.stdout.trim(),
        widthWitness(source,baseline))
}
function runWidths() {
    for (const file of ['probe','fp16_baseline']) {
        run('cc',['-std=c17','-Wall','-Wextra','-Werror','-pedantic','-O2','-o',file,
            'compiler_backends/'+file+'.c'])
    }
    for (const ai of names) {
        const historical=['prior','failed','merged'].includes(ai)
        const shader=ai==='prior'?'before':'after'
        testWidth(ai,shader,ai,historical?'historical':'cross-replay',from(shader,code),
            from(ai,expected),'OK',['failed','fork','p2','main'].includes(ai)?1:0)
    }
    const baseline = from('merged',expected)
    testWidth('merged','before','new-selector-old-source','cross-replay',from('before',code),
        baseline,'OK',1)
    const source=from('after',code)
    const selector='precision <- fromEither (selectedFloatPrecision width requested)'
    const forced=replaceOne(source,selector,selector.replace('width','F32'))
    const caller=replaceOne(source,'fragmentPath <- writeFragmentOutput requested width program',
        'fragmentPath <- writeFragmentOutput requested F32 program')
    const decoy=replaceOne(forced,selector.replace('width','F32'),
        '-- '+selector+'\n      '+selector.replace('width','F32'))
    const oldBit=metric+'\t1\n'
    for (const [name,text,truth,verdict,exit] of [
        ['rename-binding',source.replace(/\brequested\b/g,'chosenDirectives'),baseline,'OK',1],
        ['force-F32',forced,baseline,'SELECTOR',1],
        ['comment-decoy',decoy,baseline,'SELECTOR',0],
        ['caller-forces-F32',caller,baseline,'CALLER',0],
        ['remove-baseline-row',forced,replaceOne(baseline,oldBit,''),'BASELINE',0],
        ['invert-baseline-bit',forced,replaceOne(baseline,oldBit,metric+'\t0\n'),'BASELINE',0]])
        testWidth('merged','after',name,'mutant',text,truth,verdict,exit)
}
try {
    for (const file of [check,'idric/source-snapshot.awk','compiler_backends/probe.c',
        'compiler_backends/fp16_baseline.c','compiler_backends/fp16_consumers.tsv',expected]) {
        const source = from('merged',file)
        for (const label of names) assert.equal(from(label,file),source)
        put(file,source)
    }
    runInventory()
    runWidths()
    console.log(out.join('\n'))
} finally {
    rmSync(scratch,{recursive:true,force:true})
}
