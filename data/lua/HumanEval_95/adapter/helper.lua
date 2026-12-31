local function check(c, dict, expected)
  local got = solution.check_dict_case(dict)
  if got ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(got), tostring(expected)))
  end
end
