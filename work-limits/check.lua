-- A result check always precedes a work check. Only the test driver names
-- an expected overrun. Missing evidence and broken answers are never controls.
local function integer(value)
  return math.type(value) == "integer" and value >= 0
end

return function(label, expected, actual, counts, limits, expected_overruns)
  assert(type(label) == "string" and label ~= "" and not label:find("[%c]"), "invalid case")
  assert(type(expected) == "string" and actual == expected, label.." WRONG_ANSWER")
  assert(type(counts) == "table" and type(limits) == "table" and next(limits),
         label.." NO_LIMITS")
  local keys, over, observations = {}, {}, {}
  for name, limit in pairs(limits) do
    assert(type(name) == "string" and name:match("^[a-z][a-z0-9_]*$") and integer(limit),
           label.." BAD_LIMIT")
    assert(integer(rawget(counts, name)), label.." BAD_COUNT "..name)
    keys[#keys+1] = name
  end
  for name in pairs(counts) do
    assert(rawget(limits, name) ~= nil, label.." UNBOUNDED "..tostring(name))
  end
  table.sort(keys)
  for _,name in ipairs(keys) do
    local count, limit = counts[name], limits[name]
    observations[#observations+1] = name.."="..count.."/"..limit
    if count > limit then over[#over+1] = name end
  end

  local exceeded = #over > 0 and table.concat(over, ",") or nil
  local evidence = table.concat(observations, "\t")
  assert(exceeded == expected_overruns,
    label.." WORK expected="..(expected_overruns or "none")..
    " observed="..(exceeded or "none").."\t"..evidence)
  print(table.concat({label, "ANSWER_OK", exceeded and "REJECT" or "ACCEPT",
                      exceeded or "-", evidence}, "\t"))
end
