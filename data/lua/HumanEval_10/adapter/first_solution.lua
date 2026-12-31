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

--- Reverse the characters (code points) of a UTF-8 string.
---@param text string
---@return string
local function reverse(text)
  local chars = {}
  for _, code in utf8.codes(text) do
    chars[#chars + 1] = utf8.char(code)
  end
  local n = #chars
  for i = 1, n // 2 do
    chars[i], chars[n - i + 1] = chars[n - i + 1], chars[i]
  end
  return table.concat(chars)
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
  for pos in utf8.codes(text) do
    if is_palindrome(text:sub(pos)) then
      return text .. reverse(text:sub(1, pos - 1))
    end
  end
  return text
end

return M
