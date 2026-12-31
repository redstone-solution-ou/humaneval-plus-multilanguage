local function check(c, n, expected)
  local result = solution.car_race_collision(n)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
