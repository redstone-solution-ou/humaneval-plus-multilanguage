local function show(value)
  if type(value) == "table" then
    local parts = {}
    for i = 1, #value do
      parts[i] = show(value[i])
    end
    return "{" .. table.concat(parts, ", ") .. "}"
  elseif math.type(value) == "float" then
    return string.format("%.17g", value)
  elseif type(value) == "string" then
    return string.format("%q", value)
  end
  return tostring(value)
end

local function same_number(result, expected)
  if type(result) ~= "number" then
    return false
  end
  if result == expected then
    return true
  end
  if math.type(expected) == "float" then
    return math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected)
  end
  return false
end

local function same_list(result, expected)
  if type(result) ~= "table" then
    return false
  end
  local count = 0
  for _ in pairs(result) do
    count = count + 1
  end
  if count ~= #expected then
    return false
  end
  for i = 1, #expected do
    if not same_number(result[i], expected[i]) then
      return false
    end
  end
  return true
end

local function check(c, numbers, expected)
  local result = solution.incr_list(numbers)
  if not same_list(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)))
  end
end
