local M = {}

--- Return a string containing space-delimited numbers starting from 0 up to n inclusive.
---
--- Examples:
---   string_sequence(0) --> "0"
---   string_sequence(5) --> "0 1 2 3 4 5"
---
---@param n integer
---@return string
function M.string_sequence(n)
  local parts = {}
  for i = 0, n do
    parts[#parts + 1] = tostring(i)
  end
  return table.concat(parts, " ")
end

return M
