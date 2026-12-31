local function check(c, a, expected)
  local result = solution.is_cube(a)
  if result ~= expected then
    error(string.format("case %d: is_cube(%s) returned %s, expected %s",
      c, tostring(a), tostring(result), tostring(expected)))
  end
end
