import {execFileSync, spawnSync} from 'node:child_process'
import {mkdirSync, writeFileSync, readFileSync, cpSync, readdirSync} from 'node:fs'
import {resolve, join} from 'node:path'
import {createHash} from 'node:crypto'
import assert from 'node:assert/strict'

const [repo, output, variant] = process.argv.slice(2)
if (!variant && repo && output) {
  for (const name of ['closed','wide','exposed','clean','prefix','swap','fold','dangling']) {
    execFileSync(process.execPath,[process.argv[1],repo,output,name],{stdio:'inherit'})
  }
  execFileSync(process.execPath,[new URL('verify.mjs',import.meta.url).pathname,output],{stdio:'inherit'})
  process.exit(0)
}
assert.ok(['closed','wide','clean','prefix','swap','fold','dangling','exposed'].includes(variant))
const cwd = resolve(output, variant)
mkdirSync(cwd, {recursive:true})
assert.deepEqual(readdirSync(cwd), [])
const original = '7e54fdb7402dab9baf44356c120c90e93805e5f8'
const repaired = '4165c6af32cd6f0e220eb59434129ab7cf790508'
const git = (...args) => execFileSync('git', ['-C',repo,...args], {encoding:'utf8'})
const source = (file, rev=repaired) => git('show',rev+':'+file)
const save = (file, bytes) => writeFileSync(join(cwd,file),bytes)
const read = file => readFileSync(join(cwd,file),'utf8')
const hash = bytes => createHash('sha256').update(bytes).digest('hex')
const receipt = {original,repaired,variant,commands:[]}
function run(label, command, args, status=0) {
  const result = spawnSync(command,args,{cwd,timeout:300000})
  if (result.error) throw result.error
  save(label+'.out',result.stdout)
  save(label+'.err',result.stderr)
  receipt.commands.push({label, command,args,status:result.status,
    stdout:hash(result.stdout),stderr:hash(result.stderr)})
  save('receipt.json',JSON.stringify(receipt,null,2)+'\n')
  assert.equal(result.status,status,label+' '+result.stdout+' '+result.stderr)
  return result.stdout.toString()
}
const compile = (label,...args) => run(label,'idris2',args)
compile('version','--version')
for (const file of git('ls-tree','--name-only',repaired+':src').trim().split('\n')) {
  if (file !== 'Tests.idr') save(file,source('src/'+file))
}
function edit(file, before, after) {
  const body = read(file)
  assert.equal(body.split(before).length,2,before)
  save(file,body.replace(before,after))
}

function types() {
  if (variant === 'wide') {
    edit('Syntax.idr','| FinalGroup Expr','| FinalGroup Expr\n    | FinalGlyph Glyph')
    edit('Syntax.idr','finalAsPiece (FinalNoun','finalAsPiece (FinalGlyph g) = GlyphPiece g\nfinalAsPiece (FinalNoun')
    edit('Syntax.idr','    (FinalNoun a)','    (FinalGlyph a) == (FinalGlyph b) = a == b\n    (FinalNoun a)')
  }
  compile('producer','--check','Syntax.idr')
  const path = 'tests/rejected/InvalidExpression.idr'
  const full = source(path)
  const valid = full.replace('(GlyphPiece Target)','(FinalNoun (NaturalNoun 1))')
  save('Valid.idr',valid.replace('module InvalidExpression','module Valid'))
  compile('valid','--check','Valid.idr')
  const tests = source('src/Tests.idr')
  save('Client.idr','module Client\nimport Syntax\n\n'+tests.slice(tests.indexOf('total\nterminal :'),tests.indexOf('\nprivate\nassertMath :')))
  run('client','idris2',['--check','Client.idr'],variant==='wide'?1:0)
  const cases = {arity:source(path,original), full,
    missing:full.replace('import Glyph','import MissingGlyph'),
    scope:full.replace('Target','OutOfScope'),
    unrelated:valid+'\nother : Nat\nother = True\n'}
  for (const [label,body] of Object.entries(cases)) {
    save(label+'.source',body)
    save('InvalidExpression.idr',body)
    run(label,'idris2',['--check','InvalidExpression.idr'],label==='missing'?0:1)
  }
  for (const name of ['ArbitraryName','MixedCoordinates','MixedSeverity','InvalidDecimal']) {
    save(name+'.idr',source('tests/rejected/'+name+'.idr'))
    run(name,'idris2',['--check',name+'.idr'],1)
  }
}
if (['wide','closed'].includes(variant)) types()
function parser() {
  if (variant === 'prefix') {
    edit('Glyph.idr','| Target','| Target\n  | InfinityGlyph')
    edit('Glyph.idr','glyphChar Target', "glyphChar InfinityGlyph = '∞'\nglyphChar Target")
    edit('Glyph.idr','  Target == Target','  InfinityGlyph == InfinityGlyph = True\n  Target == Target')
    const before = '  parseSequence context (MkToken (TConstant atom)'
    edit('Parse.idr',before,`  parseSequence context (MkToken (TConstant Infinity) span :: rest) =
    let MkSequenceResult pieces remaining diagnostics = parseSequence context rest
     in MkSequenceResult (ParsedGlyph span InfinityGlyph :: pieces) remaining diagnostics
`+before)
  }
  if (variant === 'swap') {
    const before = '  parseSequence context (MkToken (TName name)'
    edit('Parse.idr',before,`  parseSequence context (MkToken (TName name) span :: MkToken (TGlyph op) s :: rest) =
    let MkSequenceResult pieces remaining diagnostics = parseSequence context rest
        actual = if op == ElementOf then ContainsElement else if op == ContainsElement then ElementOf else op
     in MkSequenceResult (ParsedNoun span (NameNoun name) :: ParsedGlyph s actual :: pieces) remaining diagnostics
`+before)
  }
  if (variant === 'fold') {
    const before = 'scanChars position input@'
    edit('Scan.idr',before,`scanChars position ('−' :: '∞' :: cs) tokens diagnostics warnings =
  let next = advancePosition (advancePosition position '−') '∞'
      token = MkToken (TConstant Infinity) (spanBetween position next)
   in scanChars next cs (token :: tokens) diagnostics warnings
`+before)
  }
  if (variant === 'dangling') {
    const before = '  parseSequence context (MkToken (TGlyph glyph)'
    edit('Parse.idr',before,`  parseSequence context (MkToken (TGlyph ElementOf) s :: MkToken TEOF end :: rest) =
    MkSequenceResult [] (MkToken TEOF end :: rest) []
`+before)
  }
  save('Checks.idr',readFileSync(new URL('Checks.idr', import.meta.url)))
  compile('checks','-o','checks','Checks.idr')
  compile('driver','-o','driver','Driver.idr')
  cpSync(join(cwd,'build/exec'),join(cwd,'extracted'),{recursive:true})
  run('weak','./extracted/checks',['weak'])
  run('strong','./extracted/checks',['strong'])
  save('math.expected',source('packaging/v3-math.expected'))
  const inputs = {math:'x ∈ A\nA ∋ x\nε\n∞\n−∞\n√−1\nε ∈ (−∞)', space:'  ⌖   (−∞) ', dangling:'x ∈'}
  for (const [name,input] of Object.entries(inputs)) {
    save(name+'.input',input)
    const fail = (variant==='prefix' && name!=='dangling') || (name==='dangling' && variant!=='dangling')
    run(name,'./extracted/driver',['--parse-v3',name+'.input'],fail?1:0)
  }
}
if (['clean','prefix','swap','fold','dangling'].includes(variant)) parser()
if (variant==='exposed') {
  edit('Name.idr','export\ndata Name','public export\ndata Name')
  compile('producer','--check','Name.idr')
  save('ArbitraryName.idr',source('tests/rejected/ArbitraryName.idr'))
  compile('ArbitraryName','--check','ArbitraryName.idr')
}
