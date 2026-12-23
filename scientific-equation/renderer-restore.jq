# Independent expected fixture, not loaded from the app or observer.
def expr: "x^4 - x*y^3 - z^4 + z = 0";
def mutant: "x^4 - x*y^3 + z^4 + z = 0";
def sparse: "+1:4,0,0;-1:1,3,0;-1:0,0,4;+1:0,0,1";
def ib: "e45d4cd328aab363b74160e0fe9878e4eb77c504";
def doc: "cb39fd3ab307be7dc6e96d8bd1ec2807935a491360d2a1eb5ac91226ab29ccd8";
def source: "isomorphisms/ib@"+ib+":tests/fixtures/arxiv_site/html/2401.00001";
def payload: ["AVE-EXACT-1",source,"2401.00001","math[1]",doc,"real","W=1",expr,sparse,
 "65x65","height=2","yaw=0","pitch=0","zoom=1","OG_1X1","unit-sphere","default","math-bottom-up"]|join("|");
def settings: {width:65,height:65,height_world:2,yaw:0,pitch:0,zoom:1,aa:"OG_1X1",clip:"unit-sphere",scene:"default",order:"math-bottom-up"};
def positives: ["cold","warm","recreated"];
def negatives: ["wrong-sign","wrong-exponent","wrong-source","wrong-chart","wrong-domain","wrong-settings","bad-version","wrong-sparse","malformed","missing","wrong-type","oversized","stale"];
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
  elif $name=="stale" then payload
  else error("unknown negative control") end;
def nonempty: type=="string" and length>0;
def scalar_id: (type=="string" and length>0) or type=="number";
def allkeys($names): . as $r|all($names[]; . as $k|$r|has($k));
def committed: .committed_payload==payload and .editor_text==expr and .committed_sparse==sparse;
def common:
  allkeys(["case","component","action","extra_key","apk_sha256","observer_sha256","host_receipt_sha256",
    "frame_source","settings_observed","observation_id","frame_sha256","received_payload",
    "committed_payload","editor_text","committed_sparse","result","frame_generation","previous_generation"])
  and .component=="org.algebraicvarietyexplorer.AVEActivity"
  and (if .case=="recreated" then .action==null and .extra_key==null
       else .action=="org.algebraicvarietyexplorer.action.RESTORE_EXACT_SURFACE"
       and .extra_key=="org.algebraicvarietyexplorer.extra.EXACT_SURFACE_V1" end)
  and .apk_sha256==$apk and .observer_sha256==$observer and .host_receipt_sha256==$host_sha
  and .frame_source=="actual-displayed-ImageView" and .settings_observed==settings
  and (.observation_id|nonempty) and .frame_sha256==._actual_frame_sha256
  and (.frame_generation|scalar_id) and (.previous_generation|scalar_id);
def validhost:
  length==1 and (.[0]|
    .kind=="HOST_ENGINE_PIXELS_NOT_RELEASE_MEDIA"
    and .renderer_sha=="1cc2efd1ee6f0435d0622dd3b1864155eefb45a9"
    and .formula==expr and (.fixture|
      .sparse==sparse and .chart=="W=1" and .domain=="real" and .document_sha256==doc
      and .ib_revision==ib and .paper=="2401.00001" and (.ordinal|tostring)=="1"));
($host|validhost)
and (($cases|map(.case))==(positives+negatives))
and (($cases|map(.observation_id)|unique|length)==($cases|length))
and all($cases[]; common and committed)
and ($cases[1].activity_identity|scalar_id)
and all($cases[0:3][];
   .result=="accepted"
   and .received_payload==(if .case=="recreated" then null else payload end)
   and .framework_observation==({"cold":"fresh-activity","warm":"existing-activity-new-intent","recreated":"new-activity-saved-state"}[.case])
   and .frame_generation!=.previous_generation
   and (if .case=="warm" then allkeys(["prior_editor_text","prior_frame_sha256"]) and
       (.prior_editor_text|type=="string") and .prior_editor_text!=expr and
       (.prior_frame_sha256|type=="string" and test("^[0-9a-f]{64}$")) and .prior_frame_sha256!=.frame_sha256
       elif .case=="recreated" then .old_activity_destroyed==true and (.activity_identity|scalar_id) and
           .activity_identity!=$cases[1].activity_identity else true end))
and all($cases[3:][];
   . as $r | .received_payload==bad(.case) and .applied_control==.case
   and .result=="refused" and (.refusal_reason|nonempty)
   and .frame_generation==.previous_generation
   and (if .case=="stale" then .framework_observation=="superseded-render-completion-observed"
       and (.superseded_generation|scalar_id) and .superseded_generation!=.frame_generation else true end))
and all($cases[]; .frame_sha256==$cases[0].frame_sha256)
