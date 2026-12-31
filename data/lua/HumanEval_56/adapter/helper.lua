local function check(c, brackets, expected)
  local result = solution.correct_bracketing(brackets)
  if result ~= expected then
    error(string.format("case %d: correct_bracketing(%q) returned %s, expected %s",
      c, brackets, tostring(result), tostring(expected)))
  end
end
