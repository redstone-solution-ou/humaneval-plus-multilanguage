local function check(c, x, y, expected)
  local result = solution.add(x, y)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: add(%d, %d) returned %s, expected %d", c, x, y, tostring(result), expected))
  end
end
