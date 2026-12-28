# Independent expected fixture, not loaded from the app or observer.
def expr: "x^4 - x*y^3 - z^4 + z = 0";
def mutant: "x^4 - x*y^3 + z^4 + z = 0";
def sparse: "+1:4,0,0;-1:1,3,0;-1:0,0,4;+1:0,0,1";
def ib: "e45d4cd328aab363b74160e0fe9878e4eb77c504";
def doc: "cb39fd3ab307be7dc6e96d8bd1ec2807935a491360d2a1eb5ac91226ab29ccd8";
def source: "isomorphisms/ib@"+ib+":tests/fixtures/arxiv_site/html/2401.00001";
def payload: ["AVE-EXACT-1",source,"2401.00001","math[1]",doc,"real","W=1",expr,sparse,
 "65x65","height=2","yaw=0","pitch=0","zoom=1","OG_1X1","unit-sphere","default","math-bottom-up"]|join("|");

def negatives: ["wrong-sign","wrong-exponent","wrong-source","wrong-chart","wrong-domain","wrong-settings","bad-version","wrong-sparse","malformed","missing","wrong-type","oversized"];
def changed($i;$v): payload|split("|")|.[$i]=$v|join("|");
def bad($name):
  if $name=="wrong-sign" then changed(7;mutant)
  elif $name=="wrong-exponent" then changed(7;"x^4 - x*y^2 - z^4 + z = 0")
  elif $name=="wrong-source" then changed(4;"0"*64)
  elif $name=="wrong-chart" then changed(6;"W=0")
  elif $name=="wrong-domain" then changed(5;"complex")
  elif $name=="wrong-settings" then changed(13;"zoom=1.5")
  elif $name=="bad-version" then changed(0;"AVE-EXACT-2")
  elif $name=="wrong-sparse" then changed(8;sparse|sub("-1:0,0,4";"+1:0,0,4"))
  elif $name=="malformed" then "{not valid JSON"
  elif $name=="missing" then null
  elif $name=="wrong-type" then 1
  elif $name=="oversized" then payload+("x"*1024)
  else error("unknown negative control") end;

def exact_action: "org.algebraicvarietyexplorer.action.RESTORE_EXACT_SURFACE";
def key: "org.algebraicvarietyexplorer.extra.EXACT_SURFACE_V1";
def component: "org.algebraicvarietyexplorer.AVEActivity";
def sphere: "x^2+y^2+z^2-0.64";
def restored: "Exact fixture restored (65x65 OG_1X1)";
def refused: "Exact fixture refused: invalid or unrecognized source binding";
def positive: type=="string" and test("^[1-9][0-9]{0,17}$");
def digest: type=="string" and test("^[0-9a-f]{64}$") and .!=("0"*64);
def settings: ["quality-OG_1X1","65","65","2","0","0","1","unit-sphere-clip","math-bottom-up","default-scene"];
def validhost($hash):
  length==1 and (.[0]|
    .kind=="HOST_ENGINE_PIXELS_NOT_RELEASE_MEDIA"
    and .renderer_sha=="1cc2efd1ee6f0435d0622dd3b1864155eefb45a9"
    and .formula==expr and .settings==settings and .argb_sha256==$hash and ($hash|digest)
    and (.driver_argv|length)==5 and .driver_argv[1:3]==[expr,"1"] and .driver_argv[4]=="exact"
    and (.fixture|.sparse==sparse and .chart=="W=1" and .domain=="real"
      and .document_sha256==doc and .ib_revision==ib and .paper=="2401.00001"
      and (.ordinal|tostring)=="1"));
def require($condition;$why): if $condition==true then . else error($why) end;

# Read the instrumentation transcript independently of the Explorer exporter.
# Status boundaries and the field multiset must agree with the exported samples.
def transcript($raw;$events):
  ($raw|gsub("\r\n";"\n")|split("\n")) as $lines
  | ([$lines[] | select(startswith("INSTRUMENTATION_STATUS"))]) as $status
  | ([$lines[]|select(startswith("INSTRUMENTATION_RESULT: "))|split("=")[0]]) as $keys
  | ($status|length)==31*15
    and all(range(0;31); . as $i |
      $status[15*$i+14]=="INSTRUMENTATION_STATUS_CODE: 2" and
      ($status[15*$i:15*$i+14]|sort)==
        ($events[$i]|to_entries|map("INSTRUMENTATION_STATUS: ave_"+.key+"="+.value)|sort))
    and ([$lines[]|select(startswith("INSTRUMENTATION_CODE:"))]==["INSTRUMENTATION_CODE: -1"])
    and ($keys|length)==($keys|unique|length)
    and all($lines[]; test("^(onError:|INSTRUMENTATION_(FAILED|ABORTED|RESULT: (shortMsg|stack|longMsg)=))")|not)
    and all(["ave_observer_result=PASS Explorer installed checked-DEX Activity","scenarios=9",
      "exact_refusal_count=12","exact_restore=PASS cold warm recreation refusal 65x65 ImageView pixels",
      "exact_stale=PASS held worker callback delivered after refusal with Bitmap unchanged",
      "recreation_new_instance_resumed=true","recreation_new_instance_seen=true",
      "recreation_previous_destroyed=true","exact_argb_base64="+$events[3].argb][];
      . as $field | ($lines|index("INSTRUMENTATION_RESULT: "+$field))!=null);

def sent($value):
  .action==exact_action and
  (if $value==null then .extra_type=="missing" and .payload==""
   elif ($value|type)=="number" then .extra_type=="int" and .payload==($value|tostring)
   else .extra_type=="string" and .payload==$value end);
def no_launch: .action=="" and .extra_type=="none" and .payload=="";
def order:
  ["cold","baseline","warm","recreated"] +
  [range(0;12)|"refuse-\(.)","recover-\(.)"] + ["held","superseded","stale"];
def ids: [.activity,.bitmap,.time]|all(positive);
def frame: .width=="65" and .height=="65" and .editor==expr;
def exact: frame and .status==restored and sent(payload);
def pixels($android;$b64):
  .[1].argb!=$android and all(.[]|select(.case!="baseline"); .argb==$b64);
def chain:
  . as $e
  | (map(.case)==order)
    and all(.[]; .component==component and ids)
    and all(range(1;31); . as $i |
      ($e[$i-1].time | [length,.]) < ($e[$i].time | [length,.]))
    and all(.[0:28][]; .callback=="0")
    and (.[0]|exact)
    and (.[1]|.action=="android.intent.action.MAIN" and .extra_type=="missing"
      and .payload=="" and .editor==sphere and (.status|startswith("Degree 2 "))
      and (.argb|digest) and (.width|positive) and (.height|positive))
    and (.[2]|exact)
    and (.[3]|frame and no_launch and .status==restored)
    and (.[0].activity!=.[1].activity and .[1].activity==.[2].activity)
    and ([.[0].activity,.[1].activity,.[3].activity]|unique|length)==3
    and all(.[3:][]; .activity==$e[3].activity)
    # One new Bitmap on each successful render. The observer also compares
    # live object references, independent of these exported identity hashes.
    and ([.[0,1,2,3].bitmap, (range(5;28;2) as $i | .[$i].bitmap)]|unique|length)==16
    and all(range(0;12); . as $i | (4+2*$i) as $n |
      ($e[$n]|frame and sent(bad(negatives[$i])) and .status==refused
        and .bitmap==$e[$n-1].bitmap) and ($e[$n+1]|exact))
    # A valid in-flight request was superseded by a wrong-sign intent.
    # Delivering the same held callback is a third event, not a new launch.
    and (.[28]|frame and sent(payload) and (.status|startswith("Rendering 65 × 65"))
      and (.callback|positive))
    and (.[29]|frame and sent(bad("wrong-sign")) and .status==refused)
    and (.[30]|frame and no_launch and .status==refused)
    and all(.[28:][]; .bitmap==$e[27].bitmap and .callback==$e[28].callback);

# Independent external process launches. Confirm typed argv, delivery to the
# existing Activity, and the editor and status in the actual hierarchy.
def extnames: ["cold-invalid","cold-exact","ordinary-baseline","warm-exact"] +
  [negatives[] | ., "recover-"+.];
def args($value):
  if $value==null then [] elif ($value|type)=="number" then ["--ei",key,($value|tostring)]
  else ["--es",key,$value] end;
def node($id;$value):
  ("resource-id=\"org.algebraicvarietyexplorer:id/"+$id+"\"") as $attr
  | (split($attr)|length)==2 and contains("text=\""+$value+"\" "+$attr);
def launched($warm):
  (split("\n")|map(rtrimstr("\r"))) as $lines
  | ([$lines[]|select(test("^(Error|Status|Activity):"))]==
     ["Status: ok","Activity: org.algebraicvarietyexplorer/.AVEActivity"])
    and ([$lines[]|select(startswith("LaunchState: "))] ==
       [if $warm then "LaunchState: UNKNOWN (0)" else "LaunchState: COLD" end])
    and (contains("intent has been delivered")==$warm)
    and ($lines|index("Complete"))!=null;
def external:
  . as $a | (map(.name)==extnames) and
  all(range(0;28); . as $i | $a[$i] |
    ($i>=3) as $warm | ($i==0 or ($i>=4 and $i%2==0)) as $reject |
    (if $i==0 then "invalid" elif $i==2 then null elif $reject then bad(.name) else payload end) as $value
    | .argv==(["am","start","-W","-n","org.algebraicvarietyexplorer/.AVEActivity","-a",
        (if $i==2 then "android.intent.action.MAIN" else exact_action end)]
        + (if $warm then ["-f","0x20000000"] else [] end) + args($value))
      and (.start|launched($warm))
      and .ui.editor==(if ($i==0 or $i==2) then sphere else expr end)
      and (if $i==2 then (.ui.status|startswith("Degree 2 "))
           elif $reject then .ui.status==refused else .ui.status==restored end)
      and .ui.screenshot_sha256==.shot
      and (.xml|node("formula";$a[$i].ui.editor) and node("status";$a[$i].ui.status)));
