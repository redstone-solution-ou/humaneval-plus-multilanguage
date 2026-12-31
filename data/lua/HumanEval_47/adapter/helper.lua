local function close_to(result, expected)
  if math.type(result) == nil then
    return false
  end
  return result == expected
    or math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected)
end

local function check(c, numbers, expected)
  local result = solution.median(numbers)
  if not close_to(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)), 0)
  end
end
