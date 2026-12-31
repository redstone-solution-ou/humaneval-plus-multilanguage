local M = {}

--- Check if two words have the same characters.
--- The number of occurrences and the order of the characters do not matter.
--- The strings are encoded in UTF-8, and a character is a code point.
---
--- Examples:
---   same_chars("eabcdzzzz", "dddzzzzzzzddeddabc") --> true
---   same_chars("abcd", "dddddddabc")              --> true
---   same_chars("dddddddabc", "abcd")              --> true
---   same_chars("eabcd", "dddddddabc")             --> false
---   same_chars("abcd", "dddddddabce")             --> false
---   same_chars("eabcdzzzz", "dddzzzzzzzddddabc")  --> false
---
---@param s0 string
---@param s1 string
---@return boolean
function M.same_chars(s0, s1)
  error("not implemented")
end

return M
