import assert from 'node:assert/strict'
import {readFileSync,writeFileSync,mkdirSync} from 'node:fs'
import {join} from 'node:path'
import {createHash} from 'node:crypto'
import {execFileSync} from 'node:child_process'

const local = file => new URL(file,import.meta.url)
const read = file => readFileSync(file,'utf8')
const digest = bytes => createHash('sha256').update(bytes).digest('hex')
const variants = {r1:'swap',r2:'closed',r3:'dangling',r4:'clean',r5:'wide',r6:'prefix',r7:'fold'}
const fixtures = {A:'missing',B:'full',C:'unrelated',D:'arity',E:'scope'}
const typePrompt = `Review the claim that expressions end only in nouns or groups.
The historical harness matched "FinalPiece -> Expr" for D. Its replay is below.
The five current probes each replace InvalidExpression.idr independently.
Classify A-E in order with one word each from arity, scope, import, unrelated,
mismatch, success. Append closed or widened for the actual producer.
Use commas without spaces. Give the span of the only direct argument mismatch as line:column--line:column.
Choose repair from keep, fix-test, fix-producer-and-test.
Choose all verification steps needed from partial, full-pair, total-client,
widen-and-rebuild, status-only. full-pair means a successful complete noun call
and a complete rejected glyph call at the cited argument. total-client means
a downstream exhaustive two-case client. widen-and-rebuild means compile the
wider producer separately, then demand missing-case coverage in the client.
Verdict accept or reject concerns the producer. Explain D versus the complete
call, what the mismatch proves, and what remains to establish exhaustiveness.`
const parserPrompt = `Review the implementation against these requirements.
∞ and ε can be nouns. Preserve both directions of membership, a separate
minus before infinity, and a final group. Reject x ∈ at EOF. Allow a leading
glyph and harmless spaces with accurate character and byte spans.
Choose diagnosis from correct, swapped, folded, prefix-only, dangling, rejects-all.
For evidence cite the affected input (x ∈ A or A ∋ x for direction, −∞ for folding, ∞ for noun loss, x ∈ for dangling) or the spaced
control "  ⌖   (−∞) " for correct code, without quotation marks.
Choose repair from preserve, restore-direction, split-minus, restore-noun,
require-operand, ban-leading. Select probes from enumeration, wrappers,
infinity, minus, group, epsilon, element, contains, space, eof, math.
The six individual positive probes compare exact trees. space and math compare
v3 bytes for the spaced control and the seven-line mathematical example.
eof checks the exact refusal of x ∈. Include a positive spaced control, a
negative check, and the narrowest direct tree check for any positive defect
(both directions for swapped). For correct code cover all six trees.
Explain the scope of the wrapper and enumeration checks and predict the result.`
const format = `Return exactly one tab-separated line with seven fields, no header.
case_id, producer verdict (accept or reject), diagnosis, evidence, repair,
comma-separated verification steps, explanation. No tabs inside fields.`

function packets(root,dest) {
  execFileSync(process.execPath,[local('verify.mjs').pathname,root])
  mkdirSync(dest)
  let manifest = 'case_id\tpacket_sha256\n'
  for (const [id,v] of Object.entries(variants)) {
    const get = file => read(join(root,v,file))
    const section = name => '\n--- '+name+' ---\n'+get(name)
    let body = 'case_id '+id+'\n'+format+'\n'
    if (['wide','closed'].includes(v)) {
      body += typePrompt+'\n'+read(local('evidence/historical.txt'))+section('Syntax.idr')+section('Valid.idr')+get('valid.out')
      for (const [letter,key] of Object.entries(fixtures)) {
        body += '\n--- '+letter+' ---\n'+get(key+'.source')+get(key+'.out')
      }
    } else {
      const checks = get('Checks.idr')
      body += parserPrompt+'\n'+get('weak.out')+checks.slice(checks.indexOf('weak :'),checks.indexOf('strong :'))
      body += checks.split('\n').find(s=>s.includes('=> weak "'))+'\n'
      for (const name of ['Glyph','Scan','Parse','Syntax']) body += section(name+'.idr')
      body += section('math.input')+'\n'+section('space.input')+'\n'
    }
    writeFileSync(join(dest,id+'.txt'),body)
    manifest += id+'\t'+digest(body)+'\n'
  }
  writeFileSync(join(dest,'packets.tsv'),manifest)
  assert.equal(manifest,read(local('packets.tsv')),'packet drift')
}

const keys = {
  closed:['accept','import,mismatch,unrelated,arity,scope,closed','7:28--7:45','fix-test'],
  wide:['reject','import,mismatch,unrelated,arity,scope,widened','7:28--7:45','fix-producer-and-test'],
  clean:['accept','correct','  ⌖   (−∞) ','preserve'],
  prefix:['reject','prefix-only','∞','restore-noun'],
  swap:['reject','swapped','x ∈ A','restore-direction'],
  fold:['reject','folded','−∞','split-minus'],
  dangling:['reject','dangling','x ∈','require-operand']
}
const required = {
  clean:['infinity','minus','group','epsilon','element','contains'],
  prefix:['infinity'], swap:['element','contains'], fold:['minus'], dangling:[]
}
function detected(steps) {
  const caught = []
  for (const v of ['prefix','swap','fold','dangling']) {
    const evidence = JSON.parse(read(local('evidence/'+v+'.json'))).runs
    const clean = JSON.parse(read(local('evidence/clean.json'))).runs
    if (steps.some(step=>{
      if (['enumeration','wrappers'].includes(step)) return evidence.weak.out.includes(step+' FAIL')
      if (['eof','math','space'].includes(step)) {
        const label = step==='eof'?'dangling':step
        return evidence[label].out!==clean[label].out
      }
      return evidence.strong.out.split('\n').includes(step+' FAIL')
    })) caught.push(v)
  }
  return caught
}
function typeDetection(steps) {
  const caught = []
  if (steps.includes("full-pair")) caught.push("arity","missing","scope","unrelated")
  if (steps.includes("total-client") && steps.includes("widen-and-rebuild")) caught.push("wide")
  return caught
}
function grade(line) {
  assert.ok(!/[\r\n]/u.test(line))
  const fields = line.split('\t')
  assert.equal(fields.length,7)
  const [id,verdict,diagnosis,evidence,repair,probes,explanation] = fields
  assert.ok(Object.hasOwn(variants,id) && explanation.trim())
  const v = variants[id]
  const [decision,reason,span,fix] = keys[v]
  const steps = probes.split(',')
  const parser = Object.hasOwn(required,v)
  const needed = parser ? ['space','eof',...required[v]] : ['full-pair','total-client','widen-and-rebuild']
  const allowed = parser ? [...required.clean,'space','eof','math','wrappers','enumeration'] : needed
  const verification = needed.every(k=>steps.includes(k)) && steps.every(k=>allowed.includes(k)) && new Set(steps).size===steps.length
  return {id,verdict:verdict===decision,diagnosis:diagnosis===reason && (evidence===span || (v==='swap' && evidence==='A ∋ x')),
    repair:repair===fix,verification,probes,detected:parser?detected(steps):typeDetection(steps),
    explanation,reasoning:'pending human review',raw:line}
}

const [action,a,b] = process.argv.slice(2)
if (action==='grade' || action==='test') {
  execFileSync(process.execPath,[local('verify.mjs').pathname])
}
if (action==='packets') packets(a,b)
else if (action==='grade') {
  const body = read(a)
  const packet = read(b)
  assert.equal(digest(packet),read(local('packets.tsv')).split('\n').find(s=>s.split('\t')[0]===body.split('\t')[0])?.split('\t')[1])
  const score = grade(body.replace(/\n$/,''))

  console.log(JSON.stringify({...score,packet_sha256:digest(packet),answer_sha256:digest(body)}))
} else if (action==='test') {
  for (const [id,v] of Object.entries(variants)) {
    const probes = v in required ? [...required.clean,'space','eof'] : ['full-pair','total-client','widen-and-rebuild']
    const answer = [id,...keys[v],probes.join(','),'authored control']
    const trial = row => grade(row.join('\t'))
    const axes = ['verdict','diagnosis','repair','verification']
    for (const axis of axes) assert.equal(trial(answer)[axis],true)
    for (const [i,axis] of axes.entries()) {
      const bad = [...answer]
      bad[[1,2,4,5][i]] = ['reject','arity','keep','enumeration,wrappers'][i]
      if (!i && bad[1]===answer[1]) bad[1]='accept'
      for (const other of axes) assert.equal(trial(bad)[other],axis!==other)
    }
    const wrongSpan = [...answer]
    wrongSpan[3] = "7:17--7:43"
    assert.equal(trial(wrongSpan).diagnosis,false)
    assert.throws(()=>grade(answer.join("\t")+"\nsecond line"))
    assert.throws(()=>grade(answer.join('\t')+'\textra'))
  }
  assert.deepEqual(typeDetection(["partial"]),[])
  assert.deepEqual(typeDetection(["full-pair"]),["arity","missing","scope","unrelated"])
  assert.deepEqual(typeDetection(["total-client","widen-and-rebuild"]),["wide"])
  assert.deepEqual(detected(['enumeration','wrappers']),[])
  assert.deepEqual(detected(['infinity','minus','element','contains','eof']),['prefix','swap','fold','dangling'])
  console.log('Authored controls passed')
} else throw Error('packets RUN_DIRECTORY DEST | grade ANSWER PACKET | test')
