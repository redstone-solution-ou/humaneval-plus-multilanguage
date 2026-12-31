local function check(c, s, n, expected)
  local result = solution.fruit_distribution(s, n)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: fruit_distribution(%q, %d) returned %s, expected %d",
      c, s, n, tostring(result), expected))
  end
end
