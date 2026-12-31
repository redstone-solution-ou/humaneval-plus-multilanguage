local function check(c, brackets, expected)
  local result = solution.is_nested(brackets)
  if result ~= expected then
    error(string.format("case %d: is_nested(%q) returned %s, expected %s",
      c, brackets, tostring(result), tostring(expected)))
  end
end
