local function check(c, numbers, expected)
  local result = solution.monotonic(numbers)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
