local function check(c, n, expected)
  local result = solution.digits(n)
  if result ~= expected then
    error(string.format("case %d: digits(%s) returned %s, expected %s",
      c, tostring(n), tostring(result), tostring(expected)))
  end
end
