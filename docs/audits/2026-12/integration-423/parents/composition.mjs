// Synthetic installation state. Save a note after first launch, then migrate it.
import {compileFunction} from 'node:vm'
import {createHash} from 'node:crypto'
import assert from 'node:assert/strict'
const left='if(!store)return {format:1,theme:"dark",notes:[]}'
const right='if(store)return {format:2,theme:store.theme,notes:store.notes.slice()}'
const corrupt='if(store?.theme==="dark")return {format:2,theme:store.theme,notes:[]}'
const good=left+'\n'+right
const programs=[
 ['ancestor','return undefined','000'],
 ['first-parent',left,'100'],
 ['second-parent',right,'010'],
 ['clean-merge',good,'111'],
 ['clobber-first',right+'\nreturn {format:1,theme:"light",notes:[]}','010'],
 ['clobber-second',left+'\nreturn {format:2,theme:"light",notes:[]}','100'],
 ['joint-only',corrupt+'\n'+good,'110'],
 ['renamed',good.replaceAll('store','previous'),'111']]
function check(fn){
  const seed={format:1,theme:'light',notes:['a']}
  const a=fn(null)
  const fresh=a?.format===1&&a.theme==='dark'&&a.notes?.length===0
  const preserved=(after,theme,text)=>after?.format===2&&after.theme===theme&&after.notes?.length===1&&after.notes[0]===text
  const separate=preserved(fn(seed),'light','a')
  if(fresh)a.notes.push('b')
  const joint=fresh&&preserved(fn(a),'dark','b')
  return [fresh,separate,joint].map(Number).join('')
}
console.log('synthetic\tcompile\tfresh\tupgrade\tsequence\tbody_sha256')
for(const [label,body,expected] of programs){
  const fn=compileFunction(body,[label==='renamed'?'previous':'store'])
  const seen=check(fn)
  assert.equal(seen,expected,label)
  console.log([label,'PASS',...seen,createHash('sha256').update(body).digest('hex')].join('\t'))
}
