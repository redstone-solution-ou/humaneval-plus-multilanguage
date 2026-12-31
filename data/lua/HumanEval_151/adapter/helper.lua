local function check(c, numbers, expected)
  local result = solution.double_the_difference(numbers)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)), 0)
  end
end
