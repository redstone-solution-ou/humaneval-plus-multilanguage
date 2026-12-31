local function check(c, s, expected)
  local result = solution.anti_shuffle(s)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
