local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  return tostring(value)
end

local function check(c, interval1, interval2, expected)
  local result = solution.intersection(interval1, interval2)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, show(result), show(expected)))
  end
end
