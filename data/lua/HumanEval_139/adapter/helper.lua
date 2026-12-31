local function check(c, n, expected)
  local result = solution.special_factorial(n)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: special_factorial(%d) returned %s, expected %d", c, n, tostring(result), expected))
  end
end
