local M = {}

local UPPERCASE_VOWELS = {
  [utf8.codepoint("A")] = true,
  [utf8.codepoint("E")] = true,
  [utf8.codepoint("I")] = true,
  [utf8.codepoint("O")] = true,
  [utf8.codepoint("U")] = true,
}

--- Given a string s, count the number of uppercase vowels (A, E, I, O, U)
--- in even indices.
---
--- Indices are counted from 0: the first character of s has index 0, the
--- second has index 1, and so on. The string is encoded in UTF-8, and each
--- index refers to a character (code point), not to a byte.
---
--- For example:
---   count_upper("aBCdEf")  --> 1
---   count_upper("abcdefg") --> 0
---   count_upper("dBBE")    --> 0
---
---@param s string
---@return integer
function M.count_upper(s)
  local count = 0
  local even = true
  for _, code in utf8.codes(s) do
    if even and UPPERCASE_VOWELS[code] then
      count = count + 1
    end
    even = not even
  end
  return count
end

return M
