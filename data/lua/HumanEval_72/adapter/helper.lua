local function check(c, q, w, expected)
  local result = solution.will_it_fly(q, w)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
