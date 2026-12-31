local function check(c, s0, s1, expected)
  local result = solution.same_chars(s0, s1)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
