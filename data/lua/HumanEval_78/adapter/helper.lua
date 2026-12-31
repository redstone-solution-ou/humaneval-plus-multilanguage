local function check(c, num, expected)
  local result = solution.hex_key(num)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: hex_key(%q) returned %s, expected %s",
      c, num, tostring(result), tostring(expected)))
  end
end
