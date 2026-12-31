local function check(c, nums, expected)
  local result = solution.special_filter(nums)
  if math.type(result) ~= "integer" or result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
