local function check(c, decimal, expected)
  local result = solution.decimal_to_binary(decimal)
  if result ~= expected then
    error(string.format("case %d: decimal_to_binary(%d) returned %s, expected %s",
      c, decimal, tostring(result), expected))
  end
end
