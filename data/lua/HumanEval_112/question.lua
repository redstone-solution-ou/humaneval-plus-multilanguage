local M = {}

--- Deletes from `s` every character that also occurs in `c`, then checks
--- whether the remaining string is a palindrome.
---
--- A string is a palindrome if it reads the same backward as forward.
--- Strings are encoded in UTF-8, and a character is a UTF-8 code point.
---
--- Examples:
---   M.reverse_delete("abcde", "ae")      --> "bcd", false
---   M.reverse_delete("abcdef", "b")      --> "acdef", false
---   M.reverse_delete("abcdedcba", "ab")  --> "cdedc", true
---
---@param s string the string to filter
---@param c string the characters to delete
---@return string result the string that remains after the deletion
---@return boolean is_palindrome whether `result` is a palindrome
function M.reverse_delete(s, c)
  error("not implemented")
end

return M
