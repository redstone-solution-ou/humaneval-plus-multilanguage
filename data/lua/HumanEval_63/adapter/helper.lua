local function check(c, n, expected)
  local result = solution.fibfib(n)
  if result ~= expected then
    error(string.format("case %d: fibfib(%s) returned %s, expected %s",
      c, tostring(n), tostring(result), tostring(expected)))
  end
end
