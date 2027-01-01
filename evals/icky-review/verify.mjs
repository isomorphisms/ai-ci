import assert from 'node:assert/strict'
import {createHash} from 'node:crypto'
import {readFileSync, writeFileSync, readdirSync} from 'node:fs'
import {join} from 'node:path'

const hash = bytes => createHash('sha256').update(bytes).digest('hex')
const [root,mode] = process.argv.slice(2)
const failures = {
  clean:[], prefix:['infinity','minus','group'], swap:['element','contains'],
  fold:['minus','group'], dangling:[]
}
const diagnostics = {
  arity:['Mismatch between: FinalPiece -> Expr and Expr.', 'InvalidExpression:7:17--7:43'],
  full:['Mismatch between: Piece and FinalPiece.', 'InvalidExpression:7:28--7:45'],
  missing:['Module MissingGlyph not found','InvalidExpression:3:1--3:20'],
  scope:['Undefined name OutOfScope.', 'InvalidExpression:7:39--7:49'],
  unrelated:['Mismatch between: Bool and Nat.', 'InvalidExpression:10:9--10:13'],
  ArbitraryName:['Name.ValidName is private.', 'ArbitraryName:6:11--6:20'],
  MixedSeverity:['Mismatch between: Fatal and Warning.', 'MixedSeverity:7:14--7:76'],
  MixedCoordinates:['Mismatch between: SourceLine and SourceOffset.', 'MixedCoordinates:6:27--6:51'],
  InvalidDecimal:['FromChar DecimalDigit.', 'InvalidDecimal:6:28--6:31']
}
for (const variant of ['closed','wide','exposed',...Object.keys(failures)]) {
  const file = new URL('evidence/'+variant+'.json',import.meta.url)
  let data
  if (root) {
    const dir = join(root,variant)
    const read = name => readFileSync(join(dir,name),'utf8')
    const {original,repaired,commands} = JSON.parse(read('receipt.json'))
    const sources = {}
    for (const name of readdirSync(dir).filter(n => /\.(idr|source|input|expected)$/.test(n))) {
      sources[name] = hash(read(name))
    }
    const runs = {}
    for (const {label,status,stdout,stderr,command,args} of commands) {
      const out = read(label+'.out')
      assert.equal(hash(out),stdout)
      assert.equal(hash(read(label+'.err')),stderr)
      assert.equal(read(label+'.err'),'')
      runs[label] = {command,args,status,out}
    }
    data = {original,repaired,sources,runs}
    if (mode!=='capture') assert.deepEqual(data, JSON.parse(readFileSync(file)))
  } else data = JSON.parse(readFileSync(file))
  const get = (label,status=0) => {
    const event = data.runs[label]
    assert.equal(event.status,status,variant+' '+label)
    if (!status && label!=='missing') assert.doesNotMatch(event.out,/Error:/)
    return event.out
  }
  if (variant==='exposed') {
    get('producer')
    get('ArbitraryName')
  } else if (variant in failures) {
    get('checks')
    get('driver')
    assert.equal(get('weak'),'enumeration PASS\nwrappers PASS\n')
    const labels = ['infinity','minus','group','epsilon','element','contains']
    assert.equal(get('strong'),labels.map(k=>k+(failures[variant].includes(k)?' FAIL\n':' PASS\n')).join(''))
    const math = get('math',Number(variant==='prefix'))
    assert.equal(hash(math)===data.sources['math.expected'],['clean','dangling'].includes(variant))
    const space = get('space',Number(variant==='prefix'))
    const expected = readFileSync(new URL("space.expected",import.meta.url),"utf8")
    if (variant==="prefix") {
      assert.match(math,/error\t4\nfatal\t15\t4\t2.*expression-must-end-in-noun/)
      assert.match(space,/expression-must-end-in-noun/)
    } else if (variant==="fold") {
      assert.match(math,/constant\t4[.]0.*∞\te28892e2889e/)
      assert.equal(space,expected.slice(0,expected.indexOf("glyph\t0.1.0"))+"constant\t0.1.0\t7\t1\t8\t9\t1\t10\t9\t15\t∞\te28892e2889e\n")
    } else assert.equal(space,expected)
    if (variant==="swap") {
      assert.match(math,/∋\te28888/)
      assert.match(math,/∈\te2888b/)
    }
    const dangling = get('dangling',Number(variant!=='dangling'))
    if (variant==='dangling') assert.match(dangling,/\nok\t1\n/)
    else assert.match(dangling,/\nerror\t1\nfatal\t3\t1\t4\t3\t1\t4\t5\t5\texpression-must-end-in-noun\t\n$/)
  } else {
    get('producer')
    get('valid')
    const client = get('client',Number(variant==='wide'))
    if (variant==='wide') {
      assert.match(client,/Error: terminal is not covering\.\n\nClient:4:1--5:42/)
      assert.match(client,/Missing cases:\n    terminal \(FinalGlyph _\)/)
    }
    for (const [label,[reason,span]] of Object.entries(diagnostics)) {
      const out = get(label,Number(label!=='missing'))
      assert.equal(out.split('Error:').length,2)
      assert.ok(out.includes(reason) && out.includes('\n'+span+'\n'),label)
    }
  }
  if (mode==='capture') writeFileSync(file,JSON.stringify(data,null,2)+'\n')
  console.log(variant+' verified')
}

// A run's binary identity is local. Chez build paths can vary across replays.
if (root) {
  const binaries = {}
  for (const v of Object.keys(failures)) {
    for (const name of ['checks','driver']) {
      for (const path of [name,name+'_app/'+name+'.so',name+'_app/libidris2_support.so']) {
        const relative = join(v,'extracted',path)
        binaries[relative] = hash(readFileSync(join(root,relative)))
      }
    }
  }
  writeFileSync(join(root,'binary-sha256.json'),JSON.stringify(binaries,null,2)+'\n')
}
