local M = {}

--- Return the n-th Fibonacci number.
---
--- Examples:
---   M.fib(10) --> 55
---   M.fib(1)  --> 1
---   M.fib(8)  --> 21
---
---@param n integer
---@return integer
function M.fib(n)
  local a, b = 0, 1
  for _ = 1, n do
    a, b = b, a + b
  end
  return a
end

return M
