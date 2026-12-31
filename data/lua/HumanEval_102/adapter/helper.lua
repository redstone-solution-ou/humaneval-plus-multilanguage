local function check(c, x, y, expected)
  local result = solution.choose_num(x, y)
  if result ~= expected then
    error(string.format("case %d: choose_num(%d, %d) returned %s, expected %s",
      c, x, y, tostring(result), tostring(expected)))
  end
end
