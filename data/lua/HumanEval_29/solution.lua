local M = {}

--- Split a UTF-8 string into the list of its characters (code points).
local function characters(text)
  local chars = {}
  for _, code in utf8.codes(text, true) do
    chars[#chars + 1] = utf8.char(code)
  end
  return chars
end

--- Filter a sequence of strings, keeping only the ones that start with a given prefix.
---
--- The order of the kept strings is preserved, and duplicates are kept.
--- `strings` may also be a single string: it is then treated as the sequence of
--- its characters, each one being a one-character string.
---
--- Strings are encoded in UTF-8 and may hold non-ASCII text. A character is a
--- Unicode code point, not a byte.
---
--- Examples:
---   filter_by_prefix({}, "a")                             --> {}
---   filter_by_prefix({"abc", "bcd", "cde", "array"}, "a") --> {"abc", "array"}
---   filter_by_prefix("été", "é")                          --> {"é", "é"}
---
---@param strings string[]|string
---@param prefix string
---@return string[]
function M.filter_by_prefix(strings, prefix)
  if type(strings) == "string" then
    strings = characters(strings)
  end
  local result = {}
  for _, s in ipairs(strings) do
    -- In valid UTF-8, a prefix in bytes is also a prefix in code points.
    if s:sub(1, #prefix) == prefix then
      result[#result + 1] = s
    end
  end
  return result
end

return M
