local function check(c, txt, expected)
  local result = solution.check_if_last_char_is_a_letter(txt)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
