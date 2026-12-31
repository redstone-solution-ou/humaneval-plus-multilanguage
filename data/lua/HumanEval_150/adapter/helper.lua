local function check(c, n, x, y, expected)
  local result = solution.x_or_y(n, x, y)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: x_or_y(%d, %d, %d) returned %s, expected %d",
      c, n, x, y, tostring(result), expected))
  end
end
