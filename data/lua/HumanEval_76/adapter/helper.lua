local function check(c, x, n, expected)
  local result = solution.is_simple_power(x, n)
  if result ~= expected then
    error(string.format("case %d: is_simple_power(%s, %s) returned %s, expected %s",
      c, tostring(x), tostring(n), tostring(result), tostring(expected)))
  end
end
