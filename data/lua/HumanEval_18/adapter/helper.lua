local function check(c, str, substring, expected)
  local result = solution.how_many_times(str, substring)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
