local M = {}

--- Returns a list of size n, such that the value of the element at index i is
--- the factorial of i if i is even, or the sum of the numbers from 1 to i
--- otherwise.
--- i starts from 1.
--- The factorial of i is the multiplication of the numbers from 1 to i
--- (1 * 2 * ... * i).
--- All the values of the result fit in a 64-bit integer.
---
--- Example:
---   f(5) --> { 1, 2, 6, 24, 15 }
---
---@param n integer
---@return integer[]
function M.f(n)
  local result = {}
  local factorial, sum = 1, 0
  for i = 1, n do
    factorial = factorial * i
    sum = sum + i
    result[i] = i % 2 == 0 and factorial or sum
  end
  return result
end

return M
