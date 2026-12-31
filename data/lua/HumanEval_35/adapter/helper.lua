local function matches(result, expected)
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

local function check(c, numbers, expected)
  local result = solution.max_element(numbers)
  if not matches(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
