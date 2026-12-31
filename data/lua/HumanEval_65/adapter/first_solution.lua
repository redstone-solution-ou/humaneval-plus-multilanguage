local M = {}

--- Circular shift the digits of the integer `x`: shift the digits right by
--- `shift` and return the result as a string.
--- If `shift` is greater than the number of digits, return the digits reversed.
---
--- Examples:
---   circular_shift(12, 1) --> "21"
---   circular_shift(12, 2) --> "12"
---
---@param x integer a non-negative integer
---@param shift integer a non-negative number of positions
---@return string
function M.circular_shift(x, shift)
  local digits = string.format("%d", x)
  if shift > #digits then
    return digits:reverse()
  end
  local split = #digits - shift
  return digits:sub(split + 1) .. digits:sub(1, split)
end

return M
