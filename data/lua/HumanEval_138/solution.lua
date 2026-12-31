local M = {}

--- Evaluate whether the given integer n can be written as the sum of
--- exactly 4 positive even numbers.
---
--- Examples:
---   M.is_equal_to_sum_even(4) --> false
---   M.is_equal_to_sum_even(6) --> false
---   M.is_equal_to_sum_even(8) --> true
---
---@param n integer
---@return boolean
function M.is_equal_to_sum_even(n)
  return n % 2 == 0 and n >= 8
end

return M
