local M = {}

--- Return the greatest common divisor of two integers a and b.
---
--- Examples:
---   greatest_common_divisor(3, 5)   --> 1
---   greatest_common_divisor(25, 15) --> 5
---
---@param a integer
---@param b integer
---@return integer
function M.greatest_common_divisor(a, b)
  while b ~= 0 do
    a, b = b, a % b
  end
  return math.abs(a)
end

return M
