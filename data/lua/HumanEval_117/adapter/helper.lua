local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  if type(value) ~= "table" then
    return tostring(value)
  end
  local parts = {}
  for i = 1, #value do
    parts[i] = show(value[i])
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
  for key in pairs(result) do
    if expected[key] == nil then
      return false
    end
  end
  return true
end

local function check(c, s, n, expected)
  local result = solution.select_words(s, n)
  if not same_list(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)))
  end
end
