local M = {}

--- Concatenate a list of strings into a single string.
---
--- Strings are encoded in UTF-8 and may hold non-ASCII text. A character is a
--- Unicode code point, not a byte or a UTF-16 unit.
---
--- Examples:
---   M.concatenate({})              --> ""
---   M.concatenate({"a", "b", "c"}) --> "abc"
---
---@param strings string[]
---@return string
function M.concatenate(strings)
  return table.concat(strings)
end

return M
