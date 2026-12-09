def rows($text):
  if ($text | endswith("\n")) then
    $text | split("\n") | .[:-1] | map(split("\t"))
  else
    error("unterminated execution evidence")
  end;

def guard($phase; $repository; $head; $tree):
  [
    ["schema", "aici-tracked-source-snapshot-v1"],
    ["phase", $phase], ["repository", $repository], ["expected_head", $head],
    ["observed_repository", $repository], ["observed_head", $head],
    ["observed_tree", $tree], ["expected_tree", $tree],
    ["index", "clean"], ["worktree", "clean"], ["untracked", "excluded"],
    ["status", "PASS"]
  ];

def digest: test("^[0-9a-f]{64}$");

def command_ok($record):
  rows($record) == [["schema", "aici-source-validation-command-v1"], ["exit", "0"]];

[
  ["schema", "aici-ike-execution-inputs-v1"],
  ["attempt", $attempt], ["repository", $repository], ["source", $head],
  ["ike_source", $ike_source], ["ike_sha256", $ike],
  ["ike_tree", $ike_tree],
  ["bootstrap_before_sha256", $bootstrap_before_hash],
  ["bootstrap_command_sha256", $bootstrap_command_hash],
  ["bootstrap_after_sha256", $bootstrap_after_hash],
  ["ikefile_sha256", $ikefile], ["plan_sha256", $plan],
  ["direct_output_sha256", $direct_output]
] as $expected
| if ($attempt | test("^[A-Za-z0-9._:/-]+$") | not) or
     ($head | test("^[0-9a-f]{40}$") | not) or
     ($tree | test("^[0-9a-f]{40}$") | not) or
     ($ike_source | test("^[0-9a-f]{40}$") | not) or
     ($ike_tree | test("^[0-9a-f]{40}$") | not) or
     ([$ike, $ikefile, $plan, $receipt, $accepted_receipt, $direct_output, $ike_output,
       $inputs_hash, $admitted_hash, $before_hash, $after_hash, $command_hash,
       $bootstrap_before_hash, $bootstrap_after_hash, $bootstrap_command_hash] | any(digest | not))
  then error("invalid execution identity or digest")
  elif $inputs_hash != $admitted_hash or rows($inputs) != $expected
  then error("execution inputs differ from the admitted attempt and material")
  elif rows($bootstrap_before) != guard("before"; "dilapidated-shed/ike"; $ike_source; $ike_tree)
       or rows($bootstrap_after) != guard("after"; "dilapidated-shed/ike"; $ike_source; $ike_tree)
       or (command_ok($bootstrap_command) | not)
  then error("bootstrap guard does not bind the admitted Ike source")
  elif rows($before) != guard("before"; $repository; $head; $tree)
       or rows($after) != guard("after"; $repository; $head; $tree)
  then error("source guard does not bind the admitted source")
  elif (command_ok($command) | not)
  then error("guarded execution did not succeed")
  elif $receipt != $accepted_receipt
  then error("receipt bytes differ from the accepted receipt")
  elif $direct_output != $ike_output
  then error("Ike output differs from independent direct output")
  else (
    [["schema", "aici-ike-execution-evidence-v1"]] + $expected[1:] +
    [["tree", $tree], ["receipt_sha256", $receipt],
     ["inputs_sha256", $inputs_hash], ["output_sha256", $ike_output],
     ["source_before_sha256", $before_hash], ["source_after_sha256", $after_hash],
     ["source_command_sha256", $command_hash]]
  )[] | @tsv
  end
