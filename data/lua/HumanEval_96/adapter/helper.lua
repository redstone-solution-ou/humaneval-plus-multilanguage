local function show(value)
  if type(value) ~= "table" then
    return tostring(value)
  end
  local parts = {}
  for i = 1, #value do
    parts[i] = tostring(value[i])
  end
  return "{" .. table.concat(parts, ", ") .. "}"
end

local function same_list(result, expected)
  if type(result) ~= "table" or #result ~= #expected then
    return false
  end
  for i = 1, #expected do
    if result[i] ~= expected[i] then
      return false
    end
  end
  return true
end

local function check(c, n, expected)
  local result = solution.count_up_to(n)
  if not same_list(result, expected) then
    error(string.format("case %d: count_up_to(%s) returned %s, expected %s",
      c, tostring(n), show(result), show(expected)))
  end
end
