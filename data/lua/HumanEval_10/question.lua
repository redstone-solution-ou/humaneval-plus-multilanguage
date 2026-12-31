local M = {}

--- Test whether the given string is a palindrome.
-- Characters are UTF-8 code points.
---@param text string
---@return boolean
local function is_palindrome(text)
  local codes = {}
  for _, code in utf8.codes(text) do
    codes[#codes + 1] = code
  end
  local n = #codes
  for i = 1, n // 2 do
    if codes[i] ~= codes[n - i + 1] then
      return false
    end
  end
  return true
end

--- Find the shortest palindrome that begins with the supplied string.
-- The string is UTF-8 text, and its characters are code points.
--
-- The idea of the algorithm is simple:
--   * Find the longest suffix of the supplied string that is a palindrome.
--   * Append to the end of the string the reverse of the prefix that comes
--     before the palindromic suffix.
--
-- Examples:
--   make_palindrome("")     --> ""
--   make_palindrome("cat")  --> "catac"
--   make_palindrome("cata") --> "catac"
---@param text string
---@return string
function M.make_palindrome(text)
  error("not implemented")
end

return M
