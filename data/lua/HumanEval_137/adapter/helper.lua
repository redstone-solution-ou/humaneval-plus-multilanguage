local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  if math.type(value) == "float" then
    local text = string.format("%.17g", value)
    if text:find("^-?%d+$") then
      text = text .. ".0"
    end
    return text
  end
  return tostring(value)
end

local function same(result, expected)
  if type(result) ~= type(expected) then
    return false
  end
  if type(expected) == "number" and math.type(result) ~= math.type(expected) then
    return false
  end
  if result == expected then
    return true
  end
  if math.type(expected) == "float" then
    if expected ~= expected then
      return result ~= result
    end
    if expected == math.huge or expected == -math.huge then
      return false
    end
    return math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected)
  end
  return false
end

local function check(c, a, b, expected)
  local result = solution.compare_one(a, b)
  if not same(result, expected) then
    error(string.format("case %d: compare_one(%s, %s) returned %s, expected %s",
      c, show(a), show(b), show(result), show(expected)), 0)
  end
end
