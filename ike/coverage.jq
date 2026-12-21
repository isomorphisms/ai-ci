# Read one checked-out contract, independently of the self-test transcript.
def invalid($reason): error($contract + ": " + $reason);

[$source | split("\n")[] | gsub("^\\s+|\\s+$"; "") |
 select(length > 0 and (startswith("#") | not)) | split("\t") |
 if length >= 3 and (.[1] | test("^[A-Z0-9-]+$")) then .[1]
 else invalid("invalid assertion row") end] as $codes |
if ($codes | length) == 0 then invalid("no assertions")
elif ($codes | unique | length) != ($codes | length) then invalid("duplicate diagnostic")
else [$contract, "", "positive fixture"],
     ($codes[] | [$contract, ., "targeted bad fixture"])
end
