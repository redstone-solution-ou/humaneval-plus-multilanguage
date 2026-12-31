local M = {}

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
  error("not implemented")
end

return M
