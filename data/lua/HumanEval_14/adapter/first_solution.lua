local M = {}

--- Return a list of all prefixes of the input string, from shortest to longest.
---
--- The string is encoded in UTF-8. A character is a Unicode code point, not a
--- byte: each prefix ends at a code point boundary. The empty prefix is not
--- included, so the result for the empty string is an empty table.
---
--- Example:
---   all_prefixes("abc") --> {"a", "ab", "abc"}
---
---@param s string
---@return string[]
function M.all_prefixes(s)
  local prefixes = {}
  -- The capture is the byte position just after each character.
  for next_pos in s:gmatch(utf8.charpattern .. "()") do
    prefixes[#prefixes + 1] = s:sub(1, next_pos - 1)
  end
  return prefixes
end

return M
