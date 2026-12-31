local function check(c, n, expected)
  local result = solution.is_equal_to_sum_even(n)
  if result ~= expected then
    error(string.format("case %d: is_equal_to_sum_even(%d) returned %s, expected %s",
      c, n, tostring(result), tostring(expected)))
  end
end
