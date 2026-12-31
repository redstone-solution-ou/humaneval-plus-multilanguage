local function show(value)
  if type(value) == "table" then
    local parts = {}
    for i, item in ipairs(value) do
      parts[i] = show(item)
    end
    return "{" .. table.concat(parts, ", ") .. "}"
  elseif type(value) == "string" then
    return string.format("%q", value)
  elseif math.type(value) == "float" then
    return string.format("%.17g", value)
  end
  return tostring(value)
end

local function same_item(result, expected)
  if result == expected then
    return true
  end
  if math.type(expected) == "float" and type(result) == "number" then
    return math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected)
      and math.abs(expected) ~= math.huge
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

local function check(c, list, expected)
  local result = solution.unique(list)
  if not same_list(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)), 0)
  end
end
