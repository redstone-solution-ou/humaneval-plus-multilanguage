local function check(c, lst, expected)
  local result = solution.skjkasdkd(lst)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
