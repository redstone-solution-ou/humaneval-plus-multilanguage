local function check(c, date, expected)
  local result = solution.valid_date(date)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
