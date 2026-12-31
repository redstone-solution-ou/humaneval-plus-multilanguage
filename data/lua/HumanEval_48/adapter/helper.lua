local function check(c, text, expected)
  local result = solution.is_palindrome(text)
  if result ~= expected then
    error(string.format("case %d: got %s, expected %s", c, tostring(result), tostring(expected)))
  end
end
