local function check(c, s, expected)
  local result = solution.count_upper(s)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: count_upper(%q) returned %s, expected %s",
      c, s, tostring(result), tostring(expected)))
  end
end
