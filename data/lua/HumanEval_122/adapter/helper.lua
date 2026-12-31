local function check(c, arr, k, expected)
  local result = solution.add_elements(arr, k)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
