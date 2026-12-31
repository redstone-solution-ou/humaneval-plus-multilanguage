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
  local deleted = {}
  for ch in c:gmatch(utf8.charpattern) do
    deleted[ch] = true
  end

  local kept = {}
  for ch in s:gmatch(utf8.charpattern) do
    if not deleted[ch] then
      kept[#kept + 1] = ch
    end
  end

  local is_palindrome = true
  local n = #kept
  for i = 1, n // 2 do
    if kept[i] ~= kept[n - i + 1] then
      is_palindrome = false
      break
    end
  end

  return table.concat(kept), is_palindrome
end

return M
