local function show(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  return tostring(value)
end

local function check(c, s, chars, expected_result, expected_is_palindrome)
  local result, is_palindrome = solution.reverse_delete(s, chars)
  if result ~= expected_result or is_palindrome ~= expected_is_palindrome then
    error(string.format("case %d: got %s, %s; expected %s, %s", c,
      show(result), show(is_palindrome),
      show(expected_result), show(expected_is_palindrome)))
  end
end
