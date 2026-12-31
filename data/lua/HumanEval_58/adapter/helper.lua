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

local function same_item(result, expected)
  if result == expected then
    return true
  end
  if math.type(expected) == "float" and type(result) == "number" then
    local size = math.abs(expected)
    return size < math.huge and math.abs(result - expected) <= 1e-06 + 1e-7 * size
  end
  return false
end

local function same_list(result, expected)
  if type(result) ~= "table" or #result ~= #expected then
    return false
  end
  for i = 1, #expected do
    if not same_item(result[i], expected[i]) then
      return false
    end
  end
  return true
end

local function check(c, l1, l2, expected)
  local result = solution.common(l1, l2)
  if not same_list(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)))
  end
end
