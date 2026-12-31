local function check(c, num, expected_even, expected_odd)
  local even, odd = solution.even_odd_count(num)
  if even ~= expected_even or odd ~= expected_odd then
    error(string.format("case %d: got (%s, %s), expected (%s, %s)", c,
      tostring(even), tostring(odd), tostring(expected_even), tostring(expected_odd)))
  end
end
