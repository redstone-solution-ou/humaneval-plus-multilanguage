local M = {}

--- The Brazilian factorial is defined as:
---   brazilian_factorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
--- where n > 0.
---
--- For example:
---   special_factorial(4) --> 288
---
--- The function receives an integer as input and returns the special
--- factorial of this integer. The result is an integer, and the inputs are
--- such that it fits in a 64-bit integer.
---
---@param n integer
---@return integer
function M.special_factorial(n)
  local factorial = 1
  local result = 1
  for i = 1, n do
    factorial = factorial * i
    result = result * factorial
  end
  return result
end

return M
