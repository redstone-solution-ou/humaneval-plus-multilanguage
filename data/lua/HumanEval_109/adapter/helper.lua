local function check(c, arr, expected)
  local result = solution.move_one_ball(arr)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
