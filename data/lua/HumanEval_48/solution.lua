local M = {}

--- Checks if the given string is a palindrome.
--
-- The string is encoded in UTF-8 and is compared character by character
-- (by code points, not by bytes).
--
--     M.is_palindrome("")      --> true
--     M.is_palindrome("aba")   --> true
--     M.is_palindrome("aaaaa") --> true
--     M.is_palindrome("zbcd")  --> false
--
-- @param text string
-- @return boolean
function M.is_palindrome(text)
  local chars = {}
  for _, code in utf8.codes(text, true) do
    chars[#chars + 1] = code
  end
  local i, j = 1, #chars
  while i < j do
    if chars[i] ~= chars[j] then
      return false
    end
    i = i + 1
    j = j - 1
  end
  return true
end

return M
