local function check(c, x, y, z, expected)
  local result = solution.right_angle_triangle(x, y, z)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
