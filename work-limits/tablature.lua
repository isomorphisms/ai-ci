-- Observe Tablature's application, worker and packaged music adapter in one
-- Lua VM. Android storage, presentation, IB and managed replies are fixtures.
local root = assert(arg[1]).."/contingency/"
local check = dofile(assert(arg[2]))
local mode = assert(arg[3], "specify historical or candidate")
assert(mode == "historical" or mode == "candidate")
local file = assert(io.open(root.."app.lua", "rb"))
local source = assert(file:read("*a"))
assert(file:close())
package.path = root.."?.lua"

-- Construct the expected bytes independently of the producer's serializer.
local function field(s) return assert(utf8.len(s))..":"..s end
local prefix = "ChordReader/Idric/1\nP2:202:246:GuitarA1:1"
local function session(shift)
  return "R1:112:reading_song1:"..shift.."1:01:0"
end
local function library(count, lines, padding)
  local chart = "E\n"..("🪕 verse\r\n"):rep(lines)
  local songs = {"S1:15:First"..field(chart)}
  local index = {"S1:10:0:"}
  for i=2,count do
    local key = "S"..field(tostring(i))
    songs[i] = key..field("Other "..i)..field(("x"):rep(padding))
    index[i] = key.."0:0:"
  end
  local data = prefix..table.concat(songs)
  return {chart=chart, saved=data..session(0), shifted=data..session(1),
          index=prefix..table.concat(index)..session(0)}
end

-- Change the implementation in memory. The same observer sees all versions.
local function application(change)
  local code = source
  if change then
    local first,last = code:find(change[1], 1, true)
    assert(first and not code:find(change[1], last+1, true), "ambiguous or missing edit")
    code = code:sub(1,first-1)..change[2]..code:sub(last+1)
  end
  for _,name in ipairs({"work", "imports", "json"}) do package.loaded[name] = nil end
  package.loaded.music = assert(loadfile(root.."managed-music.lua"))()
  return assert(load(code, "@reader-under-test", "t"))()
end

local function span(note)
  return "0\t1\t0\t1\t0\t1\t"..note.."\t"..note.."\n"
end
local function counts()
  return {calls=0, bytes=0, writes=0, views=0}
end
local function launch(fixture, change)
  local app = application(change)
  local s = {file=fixture.saved, cost=counts(), replies=0, sync=0, sent={}}
  local function observe(request)
    s.cost.calls = s.cost.calls + 1
    s.cost.bytes = s.cost.bytes + #request
  end
  local function reply(request)
    local op, body = request:sub(1,1), request:sub(2)
    if op == "v" then
      if body == fixture.index or body == fixture.saved then
        s.admission = true
        if s.refuse then return "0Rejected index" end
      end
      return "1"..body
    elseif op == "c" then
      assert(body:sub(1,2) == "E\n")
      return "1"..span("E")
    elseif op == "j" then
      local state = app.decode(body)
      assert(state.songs[1].source == "E")
      local note = assert(({[0]="E", [1]="F"})[state.session.shift])
      return "1"..field(note)..span(note)
    elseif op == "u" then
      -- Accept both the compact and the wasteful full-library transition.
      for _,input in ipairs({prefix.."S1:10:0:"..session(0), fixture.saved}) do
        if body == field(input).."2:up0:0:0:" then
          return "1"..input:sub(1,-1-#session(0))..session(1)
        end
      end
    end
    error("unexpected request "..op)
  end
  local function write(name, bytes)
    assert(name == "library.txt")
    s.cost.writes = s.cost.writes + 1
    s.file = bytes
    return true
  end
  s.reader = app.new({
    read=function(name) if name == "library.txt" then return s.file end end,
    library_matches=function(bytes) return s.file == bytes end,
    write=write,
    stage_library=function(bytes)
      assert(not s.staged)
      s.staged = bytes
      s.cost.writes = s.cost.writes + 1
      return true
    end,
    poll_library=function() assert(s.staged); return true end,
    finish_library=function(commit)
      if commit then s.file = assert(s.staged) end
      s.staged = nil
      return commit
    end,
    present=function(model) s.model = model; s.cost.views = s.cost.views + 1 end,
    scroll=function(value) assert(value == 0) end,
    scroll_position=function() return 0 end,
    application_request=function(request)
      observe(request)
      s.sync = s.sync + 1
      return reply(request)
    end,
    request_async=function(request)
      observe(request)
      assert(not s.pending)
      s.pending = request
      return true
    end,
    poll_request=function()
      local request = assert(s.pending)
      s.pending = nil
      s.replies = s.replies + 1
      return reply(request)
    end,
    pick_chart=function(query)
      table.insert(s.sent, query)
      s.at_handoff = {replies=s.replies, sync=s.sync, writes=s.cost.writes}
      return true
    end,
    search_ib=function() error("unexpected text search") end,
  })
  function s:has(id)
    if self.model.heading_action == id then return true end
    for _,action in ipairs(self.model.actions) do
      if action.id == id then return true end
    end
  end
  function s:tap(id, text)
    assert(self:has(id), "missing control "..id)
    self.reader.event(id, text or "", "")
  end
  function s:drain()
    for _=1,12 do
      self.reader.tick(0)
      if not self.pending and not self.staged then return end
    end
    error("reader did not finish")
  end
  s.reader.event("resume", "", "")
  return s
end

local function verify(s, label, body, saved, limits, over)
  assert(s.admission and s:has("up") and s.model.title == "First", "unverified reader")
  local spans = assert(s.model.spans)
  assert(#spans == 1 and spans[1][1] == 0 and spans[1][2] == 1, "wrong chord range")
  assert(s.reader.snapshot() == saved and s.file == saved, "wrong saved state")
  check(label, body, s.model.body, s.cost, limits, over)
  s.cost = counts()
end

local function exercise(label, fixture, change, over)
  local s = launch(fixture, change)
  s:drain()
  verify(s, label.."/restore", fixture.chart, fixture.saved,
         {calls=3, bytes=#fixture.index+#fixture.chart+128, views=3, writes=0}, over.restore)
  s.reader.event("resume","","")
  s:drain()
  verify(s, label.."/resume", fixture.chart, fixture.saved, counts(), over.resume)
  s:tap("up")
  s:drain()
  verify(s, label.."/up", "F"..fixture.chart:sub(2), fixture.shifted,
         {calls=2, bytes=256, views=2, writes=1}, over.up)
end

local large = library(560, 1, 1024)
exercise("one", library(1, 1, 1024), nil, {})
exercise("medium", library(56, 1, 1024), nil, {})
exercise("large", large, nil, {})
exercise("long-active", library(560, 128, 1024), nil, {})
exercise("long-inactive", library(560, 1, 2048), nil, {})
if mode == "historical" then
  exercise("full-index", large, {"encode(input,record_parts(state,true))",
           "encode(input,record_parts(state))"}, {restore="bytes"})
  exercise("full-transition", large, {'input=projection(event == "open" and first)',
           "input=state"}, {up="bytes"})
  exercise("rebuild", large, {'if id == "resume" and resume_ready and saved and notice == previous_notice then',
           "if false then"}, {resume="views"})
  exercise("rewrite", large, {"if raw_checked and encoded == raw then return true end",
           'if raw_checked and encoded == raw then return platform.write("library.txt",encoded) end'},
           {resume="writes"})
  exercise("recognise-again", large, {"layout=same and cached_chart.layout",
           "layout=nil"}, {up="calls"})
end

-- Removing necessary work is a correctness failure, even with lower counts.
local function refused(s, expected)
  s:drain()
  assert(#s.model.actions == 0 and s.file == expected and s.cost.writes == 0, "unsafe admission")
end
local damaged = large.saved:gsub("Other 560", "Other 56\255")
assert(damaged ~= large.saved)
refused(launch({saved=damaged}), damaged)
local stale = launch(large)
stale.file = large.saved.."!"
refused(stale, stale.file)
local rejected = launch(large)
rejected.refuse = true
refused(rejected, large.saved)
print("PASS\tcorrupt, changed and refused libraries stay locked and untouched")

-- Submit through an offered control at the earliest opportunity. Release a
-- worker reply only if the reader still withholds the action. Count until
-- the application actually hands over the query, then test late delivery.
local function search_start(fixture, busy, change)
  local s = launch(fixture, change)
  if fixture.saved then s.pre_input = s.cost.calls end
  if busy and not s.pending then s.reader.tick(0) end
  if busy then assert(s.pending, "no worker to hold") end
  return s
end
local function after_search(s, name, fixture, busy)
  assert(s.admission and s.file == fixture.saved and s.cost.writes == 0, "unsafe search")
  -- Finish index admission, plus at most the recognition already in flight.
  -- Moving a full-library request past the query must still fail.
  check(name.."/drain", fixture.saved, s.file, {calls=s.cost.calls, bytes=s.cost.bytes},
        {calls=busy and 2 or 1, bytes=#fixture.index+#fixture.chart+2})
end
local function search(name, fixture, busy, change, over)
  local s = search_start(fixture, busy, change)
  local direct = s:has("find-online")
  if not s:has("find-online") and not s:has("import") and s:has("library") then s:tap("library") end
  for _=1,8 do
    if s:has("find-online") or s:has("import") then break end
    s.reader.tick(0)
  end
  local online = s:has("find-online")
  s:tap(online and "find-online" or "import")
  assert(s.model.editable, "no query editor")
  if online then assert(s.model.online_search and s.model.title_only, "wrong online editor") end
  local views = s.cost.views
  s:tap("pick-chart", "Göksel 🪕")
  assert(#s.sent == 1, "missing or duplicate handoff")
  local limits = {replies=0, sync=0, writes=0}
  if fixture.saved then
    s.at_handoff.pre_input = s.pre_input
    limits.pre_input = 0
  end
  check(name, "Göksel 🪕 chords", s.sent[1], s.at_handoff, limits, over)
  s:drain()
  assert(#s.sent == 1, "late handoff")
  if fixture.saved and not over then
    assert(direct, "missing direct search on restored chart")
    assert(s.cost.views == views and s.model.editable, "live editor replaced")
    after_search(s, name, fixture, busy)
  end
end
search("first-install", {}, true)
if mode == "historical" then
  search("first-install/recheck", {}, true, {
    'elseif id == "pick-chart" and mode == "import" then',
    'elseif id == "pick-chart" and mode == "import" then platform.application_request("v"..encode(state))'
  }, "sync")
  search("restored/known-delay", large, true, nil, "pre_input,replies,sync,writes")
else
  search("restored/immediate", large, false)
  search("restored/in-flight", large, true)
  for _,busy in ipairs({false, true}) do
    local s = search_start(large, busy)
    s:tap("library")
    s:tap("find-saved")
    assert(s.model.editable and s.model.saved_search and s.model.title_only, "wrong saved editor")
    s:tap("match-titles", " oThEr 560 ")
    local function result()
      assert(#s.sent == 0 and s.model.saved_results)
      local found = {}
      for _,action in ipairs(s.model.actions) do
        if action.id:match("^open:") then found[#found+1] = action.id.."="..action.label end
      end
      return table.concat(found, ",")
    end
    local expected = "open:560=Other 560"
    local name = busy and "saved/in-flight" or "saved/immediate"
    check(name, expected, result(),
          {pre_input=s.pre_input, replies=s.replies, sync=s.sync, writes=s.cost.writes},
          {pre_input=0, replies=0, sync=0, writes=0})
    s:drain()
    assert(result() == expected, "late reply changed the search result")
    after_search(s, name, large, busy)
  end
end
