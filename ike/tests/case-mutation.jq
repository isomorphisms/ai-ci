# List the controls without evaluating their edits, or apply the requested
# control to the passing transcript. The runner compares the names it actually
# rejected with this inventory, independently of the TSV used to drive it.
def control($name; edit):
  if $mutation == "list" then $name
  elif $mutation == $name then edit
  else empty end;

def coverage_positions:
  to_entries[] | select(.value.kind == "self-test-coverage");
def positive:
  first(coverage_positions | select(.value.code == "").key);
def targeted:
  first(coverage_positions | select(.value.code != "").key);
def swap_contracts:
  targeted as $a | .[$a] as $one |
  first(coverage_positions |
    select(.value.code != "" and .value.code != $one.code and .value.contract != $one.contract).key) as $b |
  .[$a].contract = .[$b].contract | .[$b].contract = $one.contract;

def controls:
control("missing"; del(.[0])),
control("duplicate"; [.[0]] + .),
control("duplicate-replaces-next"; .[1] = .[0]),
control("wrong-fixture"; .[0].fixture += "-other"),
control("wrong-diagnostic"; .[0].observedCode += "-other"),
control("reordered"; [.[1], .[0]] + .[2:]),
control("failed-case"; .[0].status = "fail"),
control("failed-coverage"; (.[] | select(.kind == "self-test-coverage").status) = "fail"),
control("missing-all-coverage"; map(select(.kind != "self-test-coverage"))),
control("missing-positive"; positive as $i | del(.[$i])),
control("missing-targeted"; targeted as $i | del(.[$i])),
control("duplicate-coverage"; targeted as $i | .[:$i] + [.[$i]] + .[$i:]),
control("coverage-replaces-other"; positive as $p | targeted as $t | .[$t] = .[$p]),
control("wrong-coverage-code"; targeted as $i | .[$i].code += "-SUBSTITUTE"),
control("wrong-coverage-contract"; swap_contracts),
control("wrong-coverage-role"; targeted as $i | .[$i].detail = "positive fixture"),
control("missing-coverage-field"; positive as $i | del(.[$i].code)),
control("extra-coverage"; targeted as $i | .[:$i] + [(.[$i] | .contract += ".other")] + .[$i:]),
control("wrong-count"; .[-1].cases += 1),
control("missing-summary"; .[:-1]),
control("duplicate-summary"; . + [.[-1]]),
control("early-summary"; [.[-1]] + .[:-1]),
control("summary-only"; [.[-1]]);

if $mutation == "list" then controls
else
  [inputs | select(test("^\\s*\\{")) | fromjson] | [controls] |
  if length != 1 then error("unknown or ambiguous mutation: " + $mutation)
  else .[0][] | @json end
end
