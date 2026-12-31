local function check(c, s, expected)
  local result = solution.strlen(s)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: strlen(%q) returned %s, expected %s",
      c, s, tostring(result), tostring(expected)))
  end
end
