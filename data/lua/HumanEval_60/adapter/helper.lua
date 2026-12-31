local function check(c, n, expected)
  local result = solution.sum_to_n(n)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: sum_to_n(%d) returned %s, expected %d", c, n, tostring(result), expected))
  end
end
