local function close(result, expected)
  if type(result) ~= "number" then
    return false
  end
  if result == expected then
    return true
  end
  if expected ~= expected then
    return result ~= result
  end
  if math.abs(expected) == math.huge then
    return false
  end
  return math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected)
end

local function show(value)
  if type(value) == "number" then
    return string.format("%.17g", value)
  end
  return tostring(value)
end

local function check(c, a, h, expected)
  local result = solution.triangle_area(a, h)
  if not close(result, expected) then
    error(string.format("case %d: triangle_area(%s, %s) returned %s, expected %s",
      c, show(a), show(h), show(result), show(expected)))
  end
end
