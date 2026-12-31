local function check(c, arr, expected)
  local result = solution.prod_signs(arr)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
