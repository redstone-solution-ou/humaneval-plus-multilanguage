local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  return tostring(value)
end

local function check(c, n, expected)
  local result = solution.largest_prime_factor(n)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: largest_prime_factor(%s) returned %s, expected %s",
      c, show(n), show(result), show(expected)))
  end
end
