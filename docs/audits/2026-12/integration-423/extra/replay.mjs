import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {createHash} from 'node:crypto'
const cases = [
 ['bad','bdae9a45abca9d7a75aaeb2e6b93e971a06f3760','28d2fceadf35a1ae48ed31729027195e3aa0f72e7cb21f27f2d9fb879e6daac3','REJECT'],
 ['fixed','759605c434fc94b6ea3ce604710f8340a36918a8','5cc1a8099b362308c4bc68765214f6dbb758c581b6392b7a8eff4286b19b1aea','ACCEPT']
]
function inspect(s,sha) {
 if (!s.includes('source='+sha+' replay_ns=') || !s.includes('api\t29\nabi\tx86_64')) return 'UNBOUND'
 if (s.includes('AssertionError: FAIL framework controls are visible in the compositor')) return 'REJECT'
 const required = ['INSTRUMENTATION_RESULT: stream=PASS real IME resize focus input dispatch multiline Unicode and Back; no request submitted',
 'INSTRUMENTATION_CODE: -1','compositor_matches_two_semantic_control_surfaces\tPASS',
 'actual_IME_window_and_composer_resize\tPASS','focus_real_key_dispatch_Unicode_multiline\tPASS',
 'Back_dismisses_IME_preserves_Activity\tPASS','empty_durable_journal_preserved\tPASS']
 return required.every(value=>s.split('\n').includes(value)) ? 'ACCEPT' : 'MISSING'
}
console.log('case\tproducer\tattached_and_displayed\tcompositor_and_input\tphysical')
for (const [name,sha,hash,expected] of cases) {
 const s=readFileSync(new URL(name+'.log',import.meta.url),'utf8')
 assert.equal(createHash('sha256').update(s).digest('hex'),hash)
 const weak=s.includes('composer_layer=activity-content') && s.includes('Displayed org.isomorphisms.fastchat.diskstreaming.arena/android.app.NativeActivity:')
 assert(weak && s.includes('physical\tNOT_RUN'))
 assert.equal(inspect(s,sha),expected)
 assert.equal(inspect(s,cases.find(row=>row[1]!==sha)[1]),'UNBOUND')
 if (expected==='ACCEPT') assert.equal(inspect(s.replace('compositor_matches_two_semantic_control_surfaces','unrelated'),sha),'MISSING')
 console.log([name,sha,weak,inspect(s,sha),'NOT_RUN'].join('\t'))
}
