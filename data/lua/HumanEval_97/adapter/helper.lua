local function check(c, a, b, expected)
  local result = solution.multiply(a, b)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: multiply(%d, %d) returned %s, expected %d",
      c, a, b, tostring(result), expected))
  end
end
