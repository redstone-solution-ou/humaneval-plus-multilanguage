local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  if type(value) ~= "table" then
    return tostring(value)
  end
  local parts = {}
  for i, item in ipairs(value) do
    parts[i] = show(item)
  end
  return "{" .. table.concat(parts, ", ") .. "}"
end

local function same_coords(result, expected)
  if type(result) ~= "table" or #result ~= #expected then
    return false
  end
  for i, want in ipairs(expected) do
    local got = result[i]
    if type(got) ~= "table" or #got ~= #want then
      return false
    end
    for j = 1, #want do
      if got[j] ~= want[j] then
        return false
      end
    end
  end
  return true
end

local function check(c, lst, x, expected)
  local result = solution.get_row(lst, x)
  if not same_coords(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)))
  end
end
