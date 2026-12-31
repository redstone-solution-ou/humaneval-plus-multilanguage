local function check(c, lst, expected)
  local result = solution.sum_squares(lst)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
