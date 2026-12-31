local function close(result, expected)
  if type(result) ~= "number" then
    return false
  end
  if result == expected then
    return true
  end
  return math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected)
end

local function show(value)
  if math.type(value) == "float" then
    return string.format("%.17g", value)
  end
  return tostring(value)
end

local function check(c, numbers, expected)
  local result = solution.mean_absolute_deviation(numbers)
  if not close(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)))
  end
end
