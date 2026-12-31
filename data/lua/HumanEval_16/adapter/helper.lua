local function check(c, s, expected)
  local result = solution.count_distinct_characters(s)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
