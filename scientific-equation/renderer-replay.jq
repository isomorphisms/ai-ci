include "renderer-restore";

def blank_control:
  gsub("\r\n";"\n")|split("\n")|
  (index("INSTRUMENTATION_RESULT: observer_cleanup=destroyed")!=null)
  and any(.[];startswith("INSTRUMENTATION_RESULT: stack=java.lang.AssertionError: actual ImageView Bitmap must contain more than one opaque pixel color"))
  and [ .[] | select(test("^INSTRUMENTATION_(RESULT: (ave_|scenarios=)|CODE:)")) ] ==
  ["INSTRUMENTATION_RESULT: ave_negative_control=blank_bitmap",
   "INSTRUMENTATION_RESULT: ave_negative_control_applied=true",
   "INSTRUMENTATION_RESULT: ave_observer_result=FAIL Explorer installed checked-DEX Activity",
   "INSTRUMENTATION_RESULT: scenarios=0","INSTRUMENTATION_CODE: 0"];

# Exercise the same predicates used for acceptance, including real engine
# controls paired with their own (correct) digests. No corrupt hash shortcut.
def reject($killed;$label):
  if $killed==true then .+[$label] else error($label+" escaped") end;
def controls($e):
  [] | reject(($zoom|length)==1 and $zoom[0].argb_sha256==$zoom_hash and $zoom_hash!=$frame
    and $zoom[0].settings[6]=="1.5" and ($zoom|validhost($zoom_hash)|not); "zoom 1.5")
  | reject(($sign|length)==1 and $sign[0].argb_sha256==$sign_hash and $sign_hash!=$frame
    and $sign[0].formula==mutant and ($sign|validhost($sign_hash)|not); "wrong sign")
  | reject(($host|.[0].settings[6]="1.5"|validhost($frame)|not); "changed settings")
  | reject(($host|.[0].driver_argv[2]="1.5"|validhost($frame)|not); "changed driver arguments")
  | reject(($host|validhost($zoom_hash)|not); "different host frame")
  | reject(($host|del(.[0].settings)|validhost($frame)|not); "missing settings")
  | reject(($host|.[0].fixture.document_sha256=("0"*64)|validhost($frame)|not); "wrong IB document")
  | reject(($e|del(.[5])|chain|not); "missing recovery")
  | reject(($e|.[2].activity=.[0].activity|chain|not); "unrelated prior Activity")
  | reject(($e|.[3].activity=.[2].activity|chain|not); "no recreation")
  | reject(($e|.[4].bitmap=.[5].bitmap|chain|not); "replacement after refusal")
  | reject(($e|.[5].bitmap=.[4].bitmap|chain|not); "reused recovery")
  | reject(($e|.[6].time=.[5].time|chain|not); "replayed observation")
  | reject(($e|.[14].payload=payload|chain|not); "unapplied zoom control")
  | reject(($e|.[29].payload=payload|chain|not); "missing superseding refusal")
  | reject(($e|.[30].callback="0"|chain|not); "missing delayed callback")
  | reject(($e|.[1].argb=$android|pixels($android;$encoded)|not); "same prior pixels")
  | reject(($e|.[5].argb=""|pixels($android;$encoded)|not); "missing frame")
  | reject((transcript($raw;($e|.[2].bitmap="9999999999999"))|not); "rewritten observation")
  | reject((transcript(($raw|sub("INSTRUMENTATION_STATUS_CODE: 2";""));$e)|not); "missing status")
  | reject((transcript($raw+"\nINSTRUMENTATION_RESULT: exact_stale=FAIL\n";$e)|not); "conflicting results")
  | reject(($launches|.[0].start+="\nStatus: timeout\n"|external|not); "conflicting launch")
  | reject(($launches|.[3].xml+=.[3].xml|external|not); "duplicate UI nodes")
  | reject(($launches|.[1].shot=""|external|not); "wrong screenshot")
  | reject(($blank|sub("control_applied=true";"control_applied=false")|blank_control|not); "unapplied blank control")
  | reject(($launches|.[24].argv[9]="--es"|external|not); "untyped extra");

$samples[0] as $e
| require(($host|validhost($frame)); "wrong native renderer, settings, input or output")
| require(($samples|length)==1 and ($e|chain); "invalid Activity, Bitmap, request or callback sequence")
| require(transcript($raw;$e); "events disagree with raw instrumentation")
| require(($blank|blank_control); "blank Bitmap control did not fail as expected")
| require(($e|pixels($android;$encoded)); "wrong ImageView pixels")
| require(($launches|external); "external launch, screenshot or UI disagrees")
| controls($e) as $rejected
| {scope:"Android 14 x86_64 emulator, test-only signing", producer:$pin[0],
   native:{renderer:$host[0].renderer_sha,formula:expr,settings:$host[0].settings,
     receipt_sha256:$receipt,math_argb_sha256:$frame,android_argb_sha256:$android},
   prior_sphere_sha256:$e[1].argb,
   observations:($e|map(del(.argb,.payload))),external_launches:($launches|map({name,shot})),
   matched_frames:([$e[]|select(.case!="baseline")]|length),pixels_per_frame:4225,
   mutation_controls:"PASS",rejected:$rejected,physical_C67:"NOT_RUN",production_update:"NOT_RUN"}
