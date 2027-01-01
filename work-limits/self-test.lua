local check = dofile(assert(arg[1]))
local function rejects(reason, actual, counts, limits, control)
  local ok, message = pcall(check, "test", "answer", actual, counts, limits, control)
  assert(not ok and tostring(message):find("test "..reason, 1, true), tostring(message))
end

local budget = {calls=1, bytes=8}
check("boundary", "answer", "answer", {calls=1,bytes=8}, budget)
check("cheaper", "answer", "answer", {calls=0,bytes=0}, budget)
rejects("WRONG_ANSWER", "wrong", {calls=2,bytes=8}, budget, "calls")
rejects("WRONG_ANSWER", "wrong", {calls=0,bytes=0}, budget)
rejects("NO_LIMITS", "answer", {}, {})
rejects("BAD_COUNT calls", "answer", {bytes=0}, budget, "calls")
rejects("UNBOUNDED calls", "answer", {calls=3,bytes=0}, {bytes=1})
for _,bad in ipairs({-1, 0.25, "0", math.huge, 0/0}) do
  rejects("BAD_COUNT calls", "answer", {calls=bad,bytes=0}, budget)
  rejects("BAD_LIMIT", "answer", {calls=0}, {calls=bad})
end
rejects("WORK expected=none observed=calls", "answer", {calls=2,bytes=8}, budget)
rejects("WORK expected=calls observed=none", "answer", {calls=1,bytes=8}, budget, "calls")
rejects("WORK expected=calls observed=bytes", "answer", {calls=1,bytes=9}, budget, "calls")
rejects("WORK expected=calls observed=bytes,calls", "answer", {calls=2,bytes=9}, budget, "calls")

-- Both implementations return the same hit flag. Only the file observer
-- knows how often the writer actually runs. Exercise cold and changed inputs
-- so an implementation that never writes cannot pass the reuse test.
local function reuse(previous, wanted, write)
  local hit = previous == wanted
  if not hit then write(wanted) end
  return hit
end

local function rewrite(previous, wanted, write)
  local hit = previous == wanted
  write(wanted)
  return hit
end

local function exercise(name, implementation, overrun)
  local file = assert(io.tmpfile())
  local function read()
    assert(file:seek("set"))
    return assert(file:read("*a"))
  end
  local function step(phase, wanted, expected_hit, write_limit, control)
    local counts = {bytes=0, flushes=0}
    local hit = implementation(read(), wanted, function(data)
      assert(file:seek("set"))
      assert(file:write(data))
      counts.bytes = counts.bytes + #data
      assert(file:flush())
      counts.flushes = counts.flushes + 1
    end)
    check(name.."/"..phase, tostring(expected_hit)..wanted, tostring(hit)..read(),
          counts, {bytes=write_limit * #wanted, flushes=write_limit}, control)
  end
  local payload = ("a"):rep(65535)
  step("cold", payload.."b", false, 1)
  step("unchanged", payload.."b", true, 0, overrun)
  step("last-byte-changed", payload.."c", false, 1)
  assert(file:close())
end

exercise("cache/reuse", reuse)
exercise("cache/rewrite", rewrite, "bytes,flushes")
