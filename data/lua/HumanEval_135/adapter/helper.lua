local function check(c, arr, expected)
  local result = solution.can_arrange(arr)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
