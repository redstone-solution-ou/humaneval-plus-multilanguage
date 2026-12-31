local function check(c, value, expected)
  local result = solution.closest_integer(value)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: closest_integer(%q) returned %s, expected %s",
      c, value, tostring(result), tostring(expected)))
  end
end
