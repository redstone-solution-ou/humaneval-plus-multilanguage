local function check(c, n, expected)
  local result = solution.fib4(n)
  if result ~= expected then
    error(string.format("case %d: fib4(%s) returned %s, expected %s",
      c, tostring(n), tostring(result), tostring(expected)))
  end
end
