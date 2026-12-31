local function check(c, a, b, expected)
  local result = solution.cycpattern_check(a, b)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
