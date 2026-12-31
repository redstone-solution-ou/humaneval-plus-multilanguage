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
  error("not implemented")
end

return M
