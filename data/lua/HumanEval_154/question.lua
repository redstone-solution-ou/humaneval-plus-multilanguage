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
  error("not implemented")
end

return M
