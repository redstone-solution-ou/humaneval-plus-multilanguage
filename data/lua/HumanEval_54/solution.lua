local M = {}

-- Returns the set of the code points of a UTF-8 string.
local function char_set(s)
  local set = {}
  for _, code in utf8.codes(s, true) do
    set[code] = true
  end
  return set
end

-- Tells whether each key of the set a is also in the set b.
local function is_subset(a, b)
  for key in pairs(a) do
    if not b[key] then
      return false
    end
  end
  return true
end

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
  local set0, set1 = char_set(s0), char_set(s1)
  return is_subset(set0, set1) and is_subset(set1, set0)
end

return M
