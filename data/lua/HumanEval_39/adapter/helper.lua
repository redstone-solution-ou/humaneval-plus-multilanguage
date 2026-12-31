local function check(c, n, expected)
  local result = solution.prime_fib(n)
  if result ~= expected then
    error(string.format("case %d: prime_fib(%s) returned %s, expected %s",
      c, tostring(n), tostring(result), tostring(expected)))
  end
end
