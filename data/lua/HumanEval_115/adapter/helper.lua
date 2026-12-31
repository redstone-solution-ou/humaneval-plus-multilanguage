local function check(c, grid, capacity, expected)
  local result = solution.max_fill(grid, capacity)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
