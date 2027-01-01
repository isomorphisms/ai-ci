-- Replay the host DEX interpreter's sample.tsv. Never read its verdicts.
local check = dofile(assert(arg[2]))
local lanes = {"closure-dispatch", "closure-indexed", "closure-specialized"}
local variants = {"known", "dynamic", "repeated", "specialized", "direct"}
local sizes = {0, 8, 32, 136}
local columns = {}
for name in ([[
    lane extra variant mode scalars answer target rank hits misses all_string_tests
    switches copies slots new_instances nodes branches executed_instructions apply_instructions
]]):gmatch("%S+") do columns[#columns + 1] = name end

-- Field.idric, mode zero. Fold Unicode scalars with signed Int32 arithmetic.
local input = ("A𝄞BC"):rep(8)
local scalars = utf8.len(input)
local value = 1
for _, scalar in utf8.codes(input) do
    value = (3 * value + scalar + 0x80000000) % 0x100000000 - 0x80000000
end
local expected = tostring(value)

local function fields(line)
    local row = {}
    for field in (line .. "\t"):gmatch("([^\t]*)\t") do row[#row + 1] = field end
    assert(#row == #columns, "wrong field count")
    return row
end

local function index(lines)
    assert(lines[1] == table.concat(columns, "\t"), "wrong header")
    local samples = {}
    for i = 2, #lines do
        local raw, row = fields(lines[i]), {}
        for j, name in ipairs(columns) do
            local field = raw[j]
            if name ~= "lane" and name ~= "variant" and name ~= "target" and
               name ~= "answer" and not (name == "rank" and field == "-") then
                local number = tonumber(field)
                assert(math.type(number) == "integer" and number >= 0 and number <= 0x7fffffff
                       and tostring(number) == field, "bad counter " .. name)
                field = number
            end
            row[name] = field
        end
        local id = row.lane .. "/" .. row.variant .. "/" .. row.extra
        assert(not samples[id], "duplicate sample " .. id)
        assert(row.mode == 0 and row.scalars == scalars, "wrong input " .. id)
        assert(row.answer == expected, "wrong answer " .. id)
        local calls = row.hits + row.switches
        assert((calls == 0 and row.target == "-") or
               (calls > 0 and row.target:match("^__idricManaged%d+$")), "bad target " .. id)
        if row.rank == "-" then
            assert(row.hits + row.misses == 0, "unranked search " .. id)
        else
            assert(row.rank > row.extra and row.hits > 0 and row.switches == 0 and
                   row.misses == row.hits * (row.rank - 1), "bad search rank " .. id)
        end
        assert(row.executed_instructions > row.apply_instructions and row.apply_instructions >= calls and
               row.new_instances >= row.nodes and row.nodes > 0 and
               row.slots == 2 * row.copies and
               row.all_string_tests >= row.hits + row.misses, "inconsistent counters " .. id)
        samples[id] = row
    end
    for _, lane in ipairs(lanes) do
        for _, variant in ipairs(variants) do
            for _, extra in ipairs(sizes) do
                local id = lane .. "/" .. variant .. "/" .. extra
                assert(samples[id], "missing sample " .. id)
            end
        end
    end
    assert(#lines == 1 + #lanes * #variants * #sizes, "unexpected sample")
    return samples
end

local lines = {}
for line in io.lines(assert(arg[1])) do lines[#lines + 1] = line end
local samples = index(lines)

-- Each damaged replay must fail for its own reason, before any work verdict.
local function reject(reason, replacement, position)
    local damaged = {table.unpack(lines)}
    damaged[position or #damaged] = replacement
    local ok, err = pcall(index, damaged)
    assert(not ok and tostring(err):find(reason, 1, true), "missed " .. reason)
end
reject("wrong header", lines[1] .. "\t", 1)
reject("missing sample", nil)
reject("duplicate sample", lines[2])
reject("wrong field count", lines[#lines] .. "\t")
reject("unexpected sample", "other" .. lines[2], #lines + 1)
local direct, indexed
for i, line in ipairs(lines) do
    if line:find("\tdirect\t", 1, true) then direct = i end
    if line:find("^closure%-indexed\t0\tknown\t") then indexed = i end
end
local function corrupt(name, value, reason, position)
    local row = fields(lines[position or direct])
    for i, key in ipairs(columns) do if name == key then row[i] = value end end
    reject(reason, table.concat(row, "\t"), position or direct)
end
corrupt("answer", "0", "wrong answer")
corrupt("mode", "1", "wrong input")
corrupt("target", "?", "bad target")
corrupt("rank", "0", "bad search rank")
corrupt("misses", "1", "unranked search")
corrupt("copies", "-1", "bad counter copies")
corrupt("executed_instructions", "0", "inconsistent counters")
corrupt("apply_instructions", "0", "inconsistent counters", assert(indexed))

-- Per scalar, allow one dispatch and one extra object above the direct loop.
-- Unrelated exports must leave executed work unchanged at the same input.
local function measure(row, direct, base)
    return {
        calls = row.hits + row.switches,
        copies = row.copies,
        new_instances = row.new_instances,
        allocation_delta = math.abs(row.new_instances - base.new_instances),
        instruction_delta = math.abs(row.executed_instructions - base.executed_instructions),
        string_test_delta = math.abs(row.all_string_tests - base.all_string_tests),
    }, {
        calls = scalars, copies = 0, new_instances = direct.new_instances + scalars,
        allocation_delta = 0, instruction_delta = 0, string_test_delta = 0,
    }
end

for _, lane in ipairs(lanes) do
    for _, variant in ipairs(variants) do
        local series = lane .. "/" .. variant .. "/"
        for _, extra in ipairs(sizes) do
            local id = series .. extra
            local row = samples[id]
            local counts, limits = measure(row, samples[lane .. "/direct/" .. extra], samples[series .. "0"])
            local overruns
            if lane == "closure-dispatch" and variant ~= "direct" and variant ~= "specialized" then
                overruns = extra == 0 and "copies,new_instances" or
                           "copies,instruction_delta,new_instances,string_test_delta"
                if variant == "repeated" then overruns = "calls," .. overruns end
            elseif variant == "repeated" then
                overruns = "calls,new_instances"
            end
            check(id, expected, row.answer, counts, limits, overruns)
        end
    end
end
