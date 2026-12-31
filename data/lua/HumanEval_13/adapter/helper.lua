local function check(c, a, b, expected)
  local result = solution.greatest_common_divisor(a, b)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
