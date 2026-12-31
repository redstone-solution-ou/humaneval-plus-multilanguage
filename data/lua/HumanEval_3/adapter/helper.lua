local function check(c, operations, expected)
  local result = solution.below_zero(operations)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
