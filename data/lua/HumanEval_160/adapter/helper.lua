local function check(c, operators, operands, expected)
  local result = solution.do_algebra(operators, operands)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
