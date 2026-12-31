local function check(c, n, expected)
  local result = solution.fizz_buzz(n)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: fizz_buzz(%d) returned %s, expected %d", c, n, tostring(result), expected))
  end
end
