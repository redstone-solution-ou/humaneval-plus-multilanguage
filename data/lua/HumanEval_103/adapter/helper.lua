local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  return tostring(value)
end

local function check(c, n, m, expected)
  local result = solution.rounded_avg(n, m)
  if result ~= expected then
    error(string.format("case %d: rounded_avg(%d, %d) returned %s, expected %s",
      c, n, m, show(result), show(expected)))
  end
end
