local function check(c, nums, expected)
  local result = solution.min_sub_array_sum(nums)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
