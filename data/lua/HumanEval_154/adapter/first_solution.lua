local M = {}

--- Checks whether the second word, or any of its rotations, is a substring
--- of the first word.
---
--- Examples:
---   cycpattern_check("abcd", "abd")      --> false
---   cycpattern_check("hello", "ell")     --> true
---   cycpattern_check("whassup", "psus")  --> false
---   cycpattern_check("abab", "baa")      --> true
---   cycpattern_check("efef", "eeff")     --> false
---   cycpattern_check("himenss", "simen") --> true
---
---@param a string the word to search in (UTF-8)
---@param b string the word whose rotations are searched for (UTF-8)
---@return boolean
function M.cycpattern_check(a, b)
  -- The empty word is a substring of every word.
  if b == "" then
    return true
  end
  if #b > #a then
    return false
  end
  -- Rotate only at character boundaries, so that no character is split.
  for pos in utf8.codes(b) do
    local rotation = b:sub(pos) .. b:sub(1, pos - 1)
    if a:find(rotation, 1, true) then
      return true
    end
  end
  return false
end

return M
