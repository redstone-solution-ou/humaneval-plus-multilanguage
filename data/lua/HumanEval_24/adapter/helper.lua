local function check(c, n, expected)
  local result = solution.largest_divisor(n)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: largest_divisor(%d) returned %s, expected %d",
      c, n, tostring(result), expected))
  end
end
