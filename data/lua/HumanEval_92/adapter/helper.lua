local function check(c, x, y, z, expected)
  local result = solution.any_int(x, y, z)
  if result ~= expected then
    error(string.format("case %d: any_int(%s, %s, %s) returned %s, expected %s",
      c, tostring(x), tostring(y), tostring(z), tostring(result), tostring(expected)))
  end
end
