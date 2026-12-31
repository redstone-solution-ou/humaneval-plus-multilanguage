local function check(c, n, expected)
  local result = solution.fib(n)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: fib(%s) returned %s, expected %s",
      c, tostring(n), tostring(result), tostring(expected)))
  end
end
