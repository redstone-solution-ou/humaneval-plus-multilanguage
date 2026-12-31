local function check(c, arr, expected)
  local result = solution.smallest_change(arr)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
