local function check(c, lst, expected_a, expected_b)
  local a, b = solution.largest_smallest_integers(lst)
  if a ~= expected_a or b ~= expected_b then
    error(string.format("case %d: got (%s, %s), expected (%s, %s)", c,
      tostring(a), tostring(b), tostring(expected_a), tostring(expected_b)))
  end
end
