local function check(c, n, expected)
  local result = solution.is_prime(n)
  if result ~= expected then
    error(string.format("case %d: is_prime(%s) returned %s, expected %s", c, tostring(n), tostring(result), tostring(expected)))
  end
end
