local M = {}

--- Find how many times a given substring can be found in the original string.
--- Count overlapping cases. An empty substring is found once before each
--- character (UTF-8 code point) and once at the end of the string.
---
--- Examples:
---   how_many_times("", "a")      --> 0
---   how_many_times("aaa", "a")   --> 3
---   how_many_times("aaaa", "aa") --> 3
---
---@param str string
---@param substring string
---@return integer
function M.how_many_times(str, substring)
  error("not implemented")
end

return M
