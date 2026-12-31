local function check(c, numbers, threshold, expected)
  local result = solution.has_close_elements(numbers, threshold)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
