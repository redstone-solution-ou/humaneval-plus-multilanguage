local function show(value)
  if type(value) == "number" then
    return string.format("%.17g", value)
  end
  return tostring(value)
end

local function close(result, expected)
  if type(result) ~= "number" then
    return false
  end
  return result == expected
    or math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected)
end

local function check(c, number, expected)
  local result = solution.truncate_number(number)
  if not close(result, expected) then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)), 0)
  end
end
